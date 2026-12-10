; ============================================================================
; SHADER: postfx_aces:CS_BakeACESWithGamutCompressLUT_PQShaper_f65c9ea6_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x33d8 (12912B, header) | INSNS: 2294 | BAD: 0 | CONST_POOL: 48B
; ----------------------------------------------------------------------------
; USED RESOURCES (3 entries):
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 72 stride=376 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=  6 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=  5 stride=0 dw=4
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
;   slot= 0 type=table          sgpr=s4..s4 base_reg=73 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=74 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=75 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=76 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=77 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=5 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=72 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=6 tbl_off=0x008
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s4, s5
  0008: s_mov_b32 s5, 0
  000c: v_lshl_add_u32 v18, s6, 4, v0
  0014: s_load_dwordx4 s[0:3], s[4:5], 64
  001c: v_lshl_add_u32 v19, s7, 4, v1
  0024: v_cvt_f32_u32_e32 v4, s8
  0028: s_mov_b32 s6, 0x4196d000                             ; 0x4196d000=18.85156f
  0030: v_cvt_f32_u32_e32 v2, v18
  0034: s_load_dwordx4 s[32:35], s[4:5], null
  003c: v_cvt_f32_u32_e32 v3, v19
  0040: s_load_dwordx8 s[12:19], s[4:5], 32
  0048: s_waitcnt lgkmcnt(0)
  004c: s_buffer_load_dwordx8 s[24:31], s[0:3], null
  0054: s_mov_b64 s[4:5], exec
  0058: s_buffer_load_dwordx4 s[40:43], s[32:35], 0x13c
  0060: s_buffer_load_dwordx4 s[36:39], s[32:35], 0x12c
  0068: s_buffer_load_dwordx2 s[10:11], s[32:35], 0x10c
  0070: s_waitcnt lgkmcnt(0)
  0074: v_mul_legacy_f32_e32 v2, s24, v2
  0078: v_mul_legacy_f32_e32 v3, s24, v3
  007c: v_mul_legacy_f32_e32 v4, s24, v4
  0080: v_log_f32_e32 v2, v2
  0084: v_log_f32_e32 v3, v3
  0088: v_log_f32_e32 v4, v4
  008c: v_mul_legacy_f32_e32 v2, 0x3c4fcdac, v2              ; 0x3c4fcdac=0.01268331f
  0094: v_mul_legacy_f32_e32 v3, 0x3c4fcdac, v3              ; 0x3c4fcdac=0.01268331f
  009c: v_exp_f32_e32 v2, v2
  00a0: v_mul_legacy_f32_e32 v4, 0x3c4fcdac, v4              ; 0x3c4fcdac=0.01268331f
  00a8: v_exp_f32_e32 v3, v3
  00ac: v_fma_f32 v5, 0xc1958000, v2, s6                     ; 0xc1958000=-18.6875f
  00b8: v_exp_f32_e32 v4, v4
  00bc: v_add_f32_e32 v2, 0xbf560000, v2                     ; 0xbf560000=-0.8359375f
  00c4: v_fma_f32 v6, 0xc1958000, v3, s6                     ; 0xc1958000=-18.6875f
  00d0: v_rcp_f32_e32 v5, v5
  00d4: v_add_f32_e32 v3, 0xbf560000, v3                     ; 0xbf560000=-0.8359375f
  00dc: v_max_f32_e32 v2, 0, v2
  00e0: v_fma_f32 v7, 0xc1958000, v4, s6                     ; 0xc1958000=-18.6875f
  00ec: v_rcp_f32_e32 v6, v6
  00f0: v_add_f32_e32 v4, 0xbf560000, v4                     ; 0xbf560000=-0.8359375f
  00f8: v_max_f32_e32 v3, 0, v3
  00fc: v_mul_legacy_f32_e32 v2, v2, v5
  0100: v_rcp_f32_e32 v7, v7
  0104: v_max_f32_e32 v4, 0, v4
  0108: v_log_f32_e32 v2, v2
  010c: v_mul_legacy_f32_e32 v3, v3, v6
  0110: v_mul_legacy_f32_e32 v4, v4, v7
  0114: v_log_f32_e32 v3, v3
  0118: v_mul_legacy_f32_e32 v2, 0x40c8e06b, v2              ; 0x40c8e06b=6.277395f
  0120: v_log_f32_e32 v4, v4
  0124: v_exp_f32_e32 v2, v2
  0128: v_mul_legacy_f32_e32 v3, 0x40c8e06b, v3              ; 0x40c8e06b=6.277395f
  0130: v_mul_legacy_f32_e32 v4, 0x40c8e06b, v4              ; 0x40c8e06b=6.277395f
  0138: v_exp_f32_e32 v3, v3
  013c: v_fma_f32 v2, 0x461c4000, v2, -s27                   ; 0x461c4000=10000f
  0148: v_rcp_f32_e32 v5, s26
  014c: v_exp_f32_e32 v4, v4
  0150: v_fma_f32 v3, 0x461c4000, v3, -s27                   ; 0x461c4000=10000f
  015c: v_mul_legacy_f32_e32 v2, v2, v5
  0160: v_mul_legacy_f32_e32 v3, v3, v5
  0164: v_fma_f32 v4, 0x461c4000, v4, -s27                   ; 0x461c4000=10000f
  0170: v_mul_legacy_f32_e32 v6, 0x3ed324e6, v2              ; 0x3ed324e6=0.4123909f
  0178: v_mul_legacy_f32_e32 v10, 0x3e59be0e, v2             ; 0x3e59be0e=0.2126391f
  0180: v_mul_legacy_f32_e32 v2, 0x3c9e5bab, v2              ; 0x3c9e5bab=0.01933082f
  0188: s_buffer_load_dword s9, s[32:35], 0xe4
  0190: v_mul_legacy_f32_e32 v4, v4, v5
  0194: v_fmac_f32_e32 v6, 0x3eb7154a, v3                    ; 0x3eb7154a=0.3575843f
  019c: v_fmac_f32_e32 v10, 0x3f37154a, v3                   ; 0x3f37154a=0.7151686f
  01a4: v_fmac_f32_e32 v2, 0x3df41c5d, v3                    ; 0x3df41c5d=0.1191947f
  01ac: s_buffer_load_dwordx8 s[20:27], s[32:35], 0xc4
  01b4: s_buffer_load_dwordx4 s[0:3], s[0:3], 32
  01bc: v_fmac_f32_e32 v6, 0x3e38cff8, v4                    ; 0x3e38cff8=0.1804808f
  01c4: v_fmac_f32_e32 v10, 0x3d93d993, v4                   ; 0x3d93d993=0.07219233f
  01cc: v_fmac_f32_e32 v2, 0x3f735616, v4                    ; 0x3f735616=0.9505323f
  01d4: v_mul_legacy_f32_e32 v3, 0x3f81aaf8, v6              ; 0x3f81aaf8=1.01303f
  01dc: v_mul_legacy_f32_e32 v4, 0x3bfc416f, v6              ; 0x3bfc416f=0.00769823f
  01e4: v_mul_legacy_f32_e32 v9, 0xbb3a3546, v6              ; 0xbb3a3546=-0.00284131f
  01ec: v_fmac_f32_e32 v3, 0x3bc80f0d, v10                   ; 0x3bc80f0d=0.00610531f
  01f4: v_fmac_f32_e32 v4, 0x3f7f87be, v10                   ; 0x3f7f87be=0.998165f
  01fc: v_fmac_f32_e32 v9, 0x3b9985f8, v10                   ; 0x3b9985f8=0.00468516f
  0204: v_fmac_f32_e32 v3, 0xbc7548ed, v2                    ; 0xbc7548ed=-0.014971f
  020c: v_fmac_f32_e32 v4, 0xbba4e3ba, v2                    ; 0xbba4e3ba=-0.00503203f
  0214: v_fmac_f32_e32 v9, 0x3f6cac7e, v2                    ; 0x3f6cac7e=0.924507f
  021c: v_mul_legacy_f32_e32 v2, 0xbefde6fe, v3              ; 0xbefde6fe=-0.495903f
  0224: v_mul_legacy_f32_e32 v11, 0x3f866035, v3             ; 0x3f866035=1.049811f
  022c: v_mul_legacy_f32_e32 v6, 0x332bcc77, v3              ; 0x332bcc77=f16(-17.859,0.224)
  0234: v_mov_b32_e32 v3, 0
  0238: v_fmac_f32_e32 v2, 0x3fafc8b8, v4                    ; 0x3fafc8b8=1.373313f
  0240: v_fmac_f32_e32 v11, 0xb8cc6e2d, v9                   ; 0xb8cc6e2d=-9.748e-05f
  0248: v_fmac_f32_e32 v6, 0x3f7dc2b3, v9                    ; 0x3f7dc2b3=0.9912521f
  0250: v_mov_b32_e32 v5, v3
  0254: v_mov_b32_e32 v4, v3
  0258: v_fmac_f32_e32 v2, 0x3dc93212, v9                    ; 0x3dc93212=0.09824003f
  0260: v_mul_legacy_f32_e32 v1, 0x3c084061, v11             ; 0x3c084061=0.00831613f
  0268: v_mul_legacy_f32_e32 v7, 0xbd9cc848, v11             ; 0xbd9cc848=-0.07655388f
  0270: v_mul_legacy_f32_e32 v8, 0x3fb9c8c5, v11             ; 0x3fb9c8c5=1.451439f
  0278: v_fmac_f32_e32 v1, 0xbbc5abdc, v2                    ; 0xbbc5abdc=-0.00603245f
  0280: v_fmac_f32_e32 v7, 0x3f968eb5, v2                    ; 0x3f968eb5=1.17623f
  0288: v_fmac_f32_e32 v8, 0xbe722fe4, v2                    ; 0xbe722fe4=-0.2365108f
  0290: v_fmac_f32_e32 v1, 0x3f7f6a55, v6                    ; 0x3f7f6a55=0.9977162f
  0298: v_fmac_f32_e32 v7, 0xbdcc22e6, v6                    ; 0xbdcc22e6=-0.09967594f
  02a0: v_fmac_f32_e32 v8, 0xbe5c163b, v6                    ; 0xbe5c163b=-0.2149286f
  02a8: v_max3_f32 v2, v8, v7, v1
  02b0: v_cmpx_lg_f32_e32 0, v2
  02b4: v_rcp_f32_e64 v3, |v2|
  02bc: v_sub_f32_e32 v4, v2, v8
  02c0: v_sub_f32_e32 v10, v2, v7
  02c4: v_sub_f32_e32 v6, v2, v1
  02c8: v_mul_legacy_f32_e32 v5, v4, v3
  02cc: v_mul_legacy_f32_e32 v4, v10, v3
  02d0: v_mul_legacy_f32_e32 v3, v6, v3
  02d4: s_mov_b64 exec, s[4:5]
  02d8: s_mov_b64 s[4:5], exec
  02dc: v_cmpx_le_f32_e32 s31, v5
  02e0: s_cbranch_execz 32                                   ; -> L_0364
  02e4: v_sub_f32_e64 v6, s28, s31
  02ec: v_sub_f32_e64 v8, 1.0, s31
  02f4: v_subrev_f32_e32 v5, s31, v5
  02f8: v_rcp_f32_e32 v7, v6
  02fc: v_mul_legacy_f32_e32 v7, v8, v7
  0300: s_waitcnt lgkmcnt(0)
  0304: v_rcp_f32_e32 v8, s2
  0308: v_log_f32_e32 v7, v7
  030c: v_mul_legacy_f32_e64 v7, s2, -v7
  0314: v_exp_f32_e32 v7, v7
  0318: v_add_f32_e32 v7, -1.0, v7
  031c: v_log_f32_e32 v7, v7
  0320: v_mul_legacy_f32_e32 v7, v7, v8
  0324: v_exp_f32_e32 v7, v7
  0328: v_rcp_f32_e32 v7, v7
  032c: v_mul_legacy_f32_e32 v6, v6, v7
  0330: v_rcp_f32_e32 v7, v6
  0334: v_mul_legacy_f32_e32 v5, v5, v7
  0338: v_log_f32_e32 v7, v5
  033c: v_mul_legacy_f32_e32 v5, v5, v6
  0340: v_mul_legacy_f32_e32 v7, s2, v7
  0344: v_exp_f32_e32 v7, v7
  0348: v_add_f32_e32 v7, 1.0, v7
  034c: v_log_f32_e32 v7, v7
  0350: v_mul_legacy_f32_e32 v7, v7, v8
  0354: v_exp_f32_e32 v7, v7
  0358: v_rcp_f32_e32 v7, v7
  035c: v_fma_f32 v5, v5, v7, s31
L_0364:
  0364: s_mov_b64 exec, s[4:5]
  0368: s_mov_b64 s[4:5], exec
  036c: s_waitcnt lgkmcnt(0)
  0370: v_cmpx_le_f32_e32 s0, v4
  0374: s_cbranch_execz 31                                   ; -> L_03f4
  0378: v_sub_f32_e64 v6, s29, s0
  0380: v_sub_f32_e64 v8, 1.0, s0
  0388: v_subrev_f32_e32 v4, s0, v4
  038c: v_rcp_f32_e32 v7, v6
  0390: v_mul_legacy_f32_e32 v7, v8, v7
  0394: v_rcp_f32_e32 v8, s2
  0398: v_log_f32_e32 v7, v7
  039c: v_mul_legacy_f32_e64 v7, s2, -v7
  03a4: v_exp_f32_e32 v7, v7
  03a8: v_add_f32_e32 v7, -1.0, v7
  03ac: v_log_f32_e32 v7, v7
  03b0: v_mul_legacy_f32_e32 v7, v7, v8
  03b4: v_exp_f32_e32 v7, v7
  03b8: v_rcp_f32_e32 v7, v7
  03bc: v_mul_legacy_f32_e32 v6, v6, v7
  03c0: v_rcp_f32_e32 v7, v6
  03c4: v_mul_legacy_f32_e32 v4, v4, v7
  03c8: v_log_f32_e32 v7, v4
  03cc: v_mul_legacy_f32_e32 v4, v4, v6
  03d0: v_mul_legacy_f32_e32 v7, s2, v7
  03d4: v_exp_f32_e32 v7, v7
  03d8: v_add_f32_e32 v7, 1.0, v7
  03dc: v_log_f32_e32 v7, v7
  03e0: v_mul_legacy_f32_e32 v7, v7, v8
  03e4: v_exp_f32_e32 v7, v7
  03e8: v_rcp_f32_e32 v7, v7
  03ec: v_fma_f32 v4, v4, v7, s0
L_03f4:
  03f4: s_mov_b64 exec, s[4:5]
  03f8: s_mov_b64 s[4:5], exec
  03fc: v_cmpx_le_f32_e32 s1, v3
  0400: s_cbranch_execz 31                                   ; -> L_0480
  0404: v_sub_f32_e64 v6, s30, s1
  040c: v_sub_f32_e64 v8, 1.0, s1
  0414: v_subrev_f32_e32 v3, s1, v3
  0418: v_rcp_f32_e32 v7, v6
  041c: v_mul_legacy_f32_e32 v7, v8, v7
  0420: v_rcp_f32_e32 v8, s2
  0424: v_log_f32_e32 v7, v7
  0428: v_mul_legacy_f32_e64 v7, s2, -v7
  0430: v_exp_f32_e32 v7, v7
  0434: v_add_f32_e32 v7, -1.0, v7
  0438: v_log_f32_e32 v7, v7
  043c: v_mul_legacy_f32_e32 v7, v7, v8
  0440: v_exp_f32_e32 v7, v7
  0444: v_rcp_f32_e32 v7, v7
  0448: v_mul_legacy_f32_e32 v6, v6, v7
  044c: v_rcp_f32_e32 v10, v6
  0450: v_mul_legacy_f32_e32 v3, v3, v10
  0454: v_log_f32_e32 v7, v3
  0458: v_mul_legacy_f32_e32 v3, v3, v6
  045c: v_mul_legacy_f32_e32 v7, s2, v7
  0460: v_exp_f32_e32 v7, v7
  0464: v_add_f32_e32 v7, 1.0, v7
  0468: v_log_f32_e32 v7, v7
  046c: v_mul_legacy_f32_e32 v7, v7, v8
  0470: v_exp_f32_e32 v7, v7
  0474: v_rcp_f32_e32 v10, v7
  0478: v_fma_f32 v3, v3, v10, s1
L_0480:
  0480: s_mov_b64 exec, s[4:5]
  0484: v_fma_f32 v5, v5, -|v2|, v2
  048c: v_fma_f32 v4, v4, -|v2|, v2
  0494: v_fma_f32 v0, v3, -|v2|, v2
  049c: v_mul_legacy_f32_e32 v6, 0xbbb5125b, v5              ; 0xbbb5125b=-0.00552587f
  04a4: v_mul_legacy_f32_e32 v7, 0x3d377a8e, v5              ; 0x3d377a8e=0.04479461f
  04ac: v_mul_legacy_f32_e32 v5, 0x3f320927, v5              ; 0x3f320927=0.6954522f
  04b4: v_fmac_f32_e32 v6, 0x3b83e5e9, v4                    ; 0x3b83e5e9=0.00402521f
  04bc: v_fmac_f32_e32 v7, 0x3f5c1365, v4                    ; 0x3f5c1365=0.8596709f
  04c4: v_fmac_f32_e32 v5, 0x3e100e13, v4                    ; 0x3e100e13=0.1406787f
  04cc: v_fmac_f32_e32 v6, 0x3f80312d, v0                    ; 0x3f80312d=1.001501f
  04d4: v_fmac_f32_e32 v7, 0x3dc3a77f, v0                    ; 0x3dc3a77f=0.09553432f
  04dc: v_fmac_f32_e32 v5, 0x3e27cd4a, v0                    ; 0x3e27cd4a=0.1638691f
  04e4: v_sub_f32_e32 v9, v6, v7
  04e8: v_max3_f32 v2, v5, v7, v6
  04f0: v_sub_f32_e32 v10, v7, v5
  04f4: v_min3_f32 v4, v5, v7, v6
  04fc: v_sub_f32_e32 v14, v5, v6
  0500: v_add_f32_e32 v15, v7, v5
  0504: v_max_f32_e32 v8, 0x3c23d70a, v2                     ; 0x3c23d70a=0.01f
  050c: v_mul_legacy_f32_e32 v3, v10, v7
  0510: v_max_f32_e32 v4, 0x2edbe6ff, v4                     ; 0x2edbe6ff=f16(-1791,0.10712)
  0518: v_max_f32_e32 v2, 0x2edbe6ff, v2                     ; 0x2edbe6ff=f16(-1791,0.10712)
  0520: v_rcp_f32_e32 v10, v8
  0524: v_fmac_f32_e32 v3, v9, v6
  0528: v_sub_f32_e32 v11, v2, v4
  052c: v_add_f32_e32 v2, v15, v6
  0530: v_fmac_f32_e32 v3, v14, v5
  0534: v_fmaak_f32 v4, v11, v10, 0xbecccccd                 ; 0xbecccccd=-0.4f
  053c: v_sqrt_f32_e32 v3, v3
  0540: v_mul_legacy_f32_e32 v8, 0x40a00000, v4              ; 0x40a00000=5f
  0548: v_fma_f32 v4, 0xc0200000, |v4|, 1.0                  ; 0xc0200000=-2.5f
  0554: v_bfi_b32 v9, 0x7fffffff, 1.0, v8
  0560: v_max_f32_e32 v4, 0, v4
  0564: v_fmac_f32_e32 v2, 0x3fe00000, v3                    ; 0x3fe00000=1.75f
  056c: v_cmp_lg_f32_e32 vcc, 0, v8
  0570: v_fma_f32 v4, -v4, v4, 1.0
  0578: v_rcp_f32_e32 v8, v2
  057c: v_cndmask_b32_e32 v3, 0, v9, vcc
  0580: v_mul_legacy_f32_e32 v2, 0x3eaaaaab, v2              ; 0x3eaaaaab=0.3333333f
  0588: v_mov_b32_e32 v9, 0
  058c: v_fma_f32 v3, v3, v4, 1.0
  0594: v_cmp_gt_f32_e32 vcc, 0x3e23d70a, v2                 ; 0x3e23d70a=0.16f
  059c: v_fma_f32 v4, 0x3e75c28f, v8, -0.5                   ; 0x3e75c28f=0.24f
  05a8: v_mul_legacy_f32_e32 v3, 0x3ccccccd, v3              ; 0x3ccccccd=0.025f
  05b0: v_mul_legacy_f32_e32 v4, v4, v3
  05b4: v_cndmask_b32_e32 v4, 0, v4, vcc
  05b8: v_cmp_lt_f32_e32 vcc, 0x3d5a740e, v2                 ; 0x3d5a740e=0.05333333f
  05c0: v_cndmask_b32_e32 v2, v3, v4, vcc
  05c4: v_fma_f32 v8, v2, s42, 1.0
  05cc: v_mul_legacy_f32_e32 v14, v8, v5
  05d0: v_mul_legacy_f32_e32 v4, v8, v7
  05d4: v_mul_legacy_f32_e32 v2, v8, v6
  05d8: v_mul_legacy_f32_e32 v5, v11, v10
  05dc: v_cmp_eq_f32_e64 s[0:1], v14, v4
  05e4: v_cmp_eq_f32_e32 vcc, v4, v2
  05e8: s_and_b64 s[0:1], s[0:1], vcc
  05ec: s_xor_b64 s[0:1], s[0:1], -1
  05f0: s_and_saveexec_b64 s[6:7], s[0:1]
  05f4: s_cbranch_execz 63                                   ; -> L_06f4
  05f8: v_fma_f32 v9, v14, 2.0, -v4
  0600: v_sub_f32_e32 v6, v7, v6
  0604: s_mov_b32 s0, 0x3caaae5f                             ; 0x3caaae5f=0.0208351f
  060c: v_sub_f32_e32 v7, v9, v2
  0610: v_mul_legacy_f32_e32 v6, 0x3fddb3d7, v6              ; 0x3fddb3d7=1.732051f
  0618: v_rcp_f32_e32 v9, v7
  061c: v_mul_legacy_f32_e32 v6, v6, v8
  0620: v_cmp_gt_f32_e64 s[2:3], 0, v6
  0628: v_mul_legacy_f32_e32 v8, v6, v9
  062c: v_rcp_f32_e64 v9, |v8|
  0634: v_and_b32_e32 v10, 0x7fffffff, v8
  063c: v_cmp_nle_f32_e64 vcc, |v8|, 1.0
  0644: v_cndmask_b32_e32 v9, v10, v9, vcc
  0648: v_mul_f32_e32 v10, v9, v9
  064c: v_fma_f32 v11, v10, s0, 0xbdae5a36                   ; 0xbdae5a36=-0.085133f
  0658: v_cmp_gt_f32_e64 s[0:1], 0, v7
  0660: v_fmaak_f32 v11, v11, v10, 0x3e3876e2                ; 0x3e3876e2=0.180141f
  0668: v_fmaak_f32 v11, v11, v10, 0xbea91d04                ; 0xbea91d04=-0.3302995f
  0670: v_fmaak_f32 v10, v11, v10, 0x3f7ff738                ; 0x3f7ff738=0.999866f
  0678: v_mul_f32_e32 v11, v9, v10
  067c: v_fma_f32 v9, -v9, v10, 0x3fc90fdb                   ; 0x3fc90fdb=1.570796f
  0688: v_cndmask_b32_e32 v9, v11, v9, vcc
  068c: v_cmp_nle_f32_e32 vcc, 0, v8
  0690: v_cndmask_b32_e64 v8, v9, -v9, vcc
  0698: v_cmp_le_f32_e32 vcc, 0, v6
  069c: v_add_f32_e32 v9, 0x40490fdb, v8                     ; 0x40490fdb=3.141593f
  06a4: s_and_b64 s[4:5], vcc, s[0:1]
  06a8: v_add_f32_e32 v10, 0xc0490fdb, v8                    ; 0xc0490fdb=-3.141593f
  06b0: s_and_b64 s[0:1], s[2:3], s[0:1]
  06b4: v_cndmask_b32_e64 v11, v8, v9, s[4:5]
  06bc: v_cndmask_b32_e64 v6, v11, v10, s[0:1]
  06c4: v_cmp_eq_f32_e64 s[0:1], 0, v7
  06cc: v_mul_legacy_f32_e32 v6, 0x42652ee0, v6              ; 0x42652ee0=57.29578f
  06d4: s_and_b64 s[2:3], s[2:3], s[0:1]
  06d8: s_and_b64 s[0:1], vcc, s[0:1]
  06dc: v_cndmask_b32_e64 v6, v6, 0xc2b40000, s[2:3]         ; 0xc2b40000=-90f
  06e8: v_cndmask_b32_e64 v9, v6, 0x42b40000, s[0:1]         ; 0x42b40000=90f
L_06f4:
  06f4: s_mov_b64 exec, s[6:7]
  06f8: v_add_f32_e32 v6, 0x43b40000, v9                     ; 0x43b40000=360f
  0700: v_cmp_gt_f32_e32 vcc, 0, v9
  0704: s_mov_b64 s[0:1], exec
  0708: v_cndmask_b32_e32 v6, v9, v6, vcc
  070c: v_cmpx_gt_f32_e32 0xc3340000, v6                     ; 0xc3340000=-180f
  0714: v_add_f32_e32 v6, 0x43b40000, v6                     ; 0x43b40000=360f
  071c: s_andn2_b64 exec, s[0:1], exec
  0720: v_add_f32_e32 v7, 0xc3b40000, v6                     ; 0xc3b40000=-360f
  0728: v_cmp_lt_f32_e32 vcc, 0x43340000, v6                 ; 0x43340000=180f
  0730: v_cndmask_b32_e32 v6, v6, v7, vcc
  0734: s_mov_b64 exec, s[0:1]
  0738: v_cmp_lt_f32_e32 vcc, 0xc2870000, v6                 ; 0xc2870000=-67.5f
  0740: v_cmp_gt_f32_e64 s[0:1], 0x42870000, v6              ; 0x42870000=67.5f
  074c: v_mov_b32_e32 v7, 0
  0750: s_and_b64 s[0:1], vcc, s[0:1]
  0754: s_and_saveexec_b64 s[0:1], s[0:1]
  0758: s_cbranch_execz 38                                   ; -> L_07f4
  075c: v_add_f32_e32 v6, 0x42870000, v6                     ; 0x42870000=67.5f
  0764: s_mov_b64 s[2:3], exec
  0768: v_mul_legacy_f32_e32 v7, 0x3cf2b9d6, v6              ; 0x3cf2b9d6=0.02962963f
  0770: v_cvt_i32_f32_e32 v7, v7
  0774: v_cvt_f32_i32_e32 v8, v7
  0778: v_fma_f32 v9, 0x3cf2b9d6, v6, -v8                    ; 0x3cf2b9d6=0.02962963f
  0784: v_mul_legacy_f32_e32 v8, v9, v9
  0788: v_mul_legacy_f32_e32 v6, v8, v9
  078c: v_cmpx_eq_u32_e32 3, v7
  0790: v_fmaak_f32 v7, -0.5, v9, 0x3e2aaaab                 ; 0x3e2aaaab=0.1666667f
  0798: v_fmac_f32_e32 v7, 0.5, v8
  079c: v_fmac_f32_e32 v7, 0xbe2aaaab, v6                    ; 0xbe2aaaab=-0.1666667f
  07a4: s_andn2_b64 exec, s[2:3], exec
  07a8: s_cbranch_execz 18                                   ; -> L_07f4
  07ac: s_mov_b64 s[4:5], exec
  07b0: v_cmpx_eq_u32_e32 2, v7
  07b4: v_sub_f32_e32 v7, 0x3f2aaaab, v8                     ; 0x3f2aaaab=0.6666667f
  07bc: v_fmac_f32_e32 v7, 0.5, v6
  07c0: s_andn2_b64 exec, s[4:5], exec
  07c4: s_cbranch_execz 11                                   ; -> L_07f4
  07c8: s_mov_b64 s[6:7], exec
  07cc: v_cmpx_eq_u32_e32 1, v7
  07d0: v_add_f32_e32 v8, v8, v9
  07d4: v_fmaak_f32 v7, -0.5, v6, 0x3e2aaaab                 ; 0x3e2aaaab=0.1666667f
  07dc: v_fmac_f32_e32 v7, 0.5, v8
  07e0: s_andn2_b64 exec, s[6:7], exec
  07e4: v_mul_legacy_f32_e32 v6, 0x3e2aaaab, v6              ; 0x3e2aaaab=0.1666667f
  07ec: v_cmp_eq_u32_e32 vcc, 0, v7
  07f0: v_cndmask_b32_e32 v7, 0, v6, vcc
L_07f4:
  07f4: s_mov_b64 exec, s[0:1]
  07f8: v_mul_legacy_f32_e64 v6, 0x3e8a3d71, s41             ; 0x3e8a3d71=0.27f
  0804: v_sub_f32_e32 v8, 0x3cf5c28f, v14                    ; 0x3cf5c28f=0.03f
  080c: v_max_f32_e32 v4, 0, v4
  0810: v_max_f32_e32 v0, 0, v2
  0814: s_mov_b64 s[2:3], exec
  0818: v_mul_legacy_f32_e32 v5, v6, v5
  081c: v_mul_legacy_f32_e32 v5, v5, v8
  0820: v_fmac_f32_e32 v14, v5, v7
  0824: v_max_f32_e32 v3, 0, v14
  0828: v_mul_legacy_f32_e32 v5, 0x3fb9c8c5, v3              ; 0x3fb9c8c5=1.451439f
  0830: v_mul_legacy_f32_e32 v6, 0xbd9cc848, v3              ; 0xbd9cc848=-0.07655388f
  0838: v_mul_legacy_f32_e32 v3, 0x3c084061, v3              ; 0x3c084061=0.00831613f
  0840: v_fmac_f32_e32 v5, 0xbe722fe4, v4                    ; 0xbe722fe4=-0.2365108f
  0848: v_fmac_f32_e32 v6, 0x3f968eb5, v4                    ; 0x3f968eb5=1.17623f
  0850: v_fmac_f32_e32 v3, 0xbbc5abdc, v4                    ; 0xbbc5abdc=-0.00603245f
  0858: v_fmac_f32_e32 v5, 0xbe5c163b, v0                    ; 0xbe5c163b=-0.2149286f
  0860: v_fmac_f32_e32 v6, 0xbdcc22e6, v0                    ; 0xbdcc22e6=-0.09967594f
  0868: v_fmac_f32_e32 v3, 0x3f7f6a55, v0                    ; 0x3f7f6a55=0.9977162f
  0870: v_med3_f32 v4, v5, 0, 0x477fe000                     ; 0x477fe000=65504f
  087c: v_med3_f32 v0, v6, 0, 0x477fe000                     ; 0x477fe000=65504f
  0888: v_med3_f32 v8, v3, 0, 0x477fe000                     ; 0x477fe000=65504f
  0894: v_mul_legacy_f32_e32 v5, 0x3f788c31, v4              ; 0x3f788c31=0.9708892f
  089c: v_mul_legacy_f32_e32 v2, 0x3c32686d, v4              ; 0x3c32686d=0.01088915f
  08a4: v_fmac_f32_e32 v5, 0x3cdce21a, v0                    ; 0x3cdce21a=0.02696328f
  08ac: v_mov_b32_e32 v3, v2
  08b0: v_fmac_f32_e32 v2, 0x3cdce21a, v0                    ; 0x3cdce21a=0.02696328f
  08b8: v_fmac_f32_e32 v5, 0x3b0cbe72, v8                    ; 0x3b0cbe72=0.002147582f
  08c0: v_fmac_f32_e32 v3, 0x3f7ca9a0, v0                    ; 0x3f7ca9a0=0.9869633f
  08c8: v_fmac_f32_e32 v2, 0x3f764f4d, v8                    ; 0x3f764f4d=0.9621475f
  08d0: v_cmp_lt_f32_e32 vcc, 0, v5
  08d4: v_fmac_f32_e32 v3, 0x3b0cbe72, v8                    ; 0x3b0cbe72=0.002147582f
  08dc: v_cndmask_b32_e32 v4, 0x38800000, v5, vcc            ; 0x38800000=6.103516e-05f
  08e4: v_log_f32_e32 v5, v4
  08e8: v_mov_b32_e32 v4, -4.0
  08ec: v_mul_legacy_f32_e32 v6, 0x3e9a209b, v5              ; 0x3e9a209b=0.30103f
  08f4: v_cmpx_lt_f32_e32 0xc0a85360, v6                     ; 0xc0a85360=-5.260178f
  08fc: s_cbranch_execz 79                                   ; -> L_0a3c
  0900: v_cmp_lt_f32_e32 vcc, 0xc0a85360, v6                 ; 0xc0a85360=-5.260178f
  0908: v_cmp_gt_f32_e64 s[0:1], 0xbf3ea676, v6              ; 0xbf3ea676=-0.7447275f
  0914: s_and_b64 s[0:1], vcc, s[0:1]
  0918: s_and_saveexec_b64 s[4:5], s[0:1]
  091c: s_cbranch_execz 30                                   ; -> L_0998
  0920: s_mov_b32 s0, 0x3e4ccccc                             ; 0x3e4ccccc=0.2f
  0928: v_fma_f32 v8, v5, s0, 0x405faa94                     ; 0x405faa94=3.494786f
  0934: s_getpc_b64 s[0:1]
  0938: s_add_u32 s0, s0, 0x293c
  0940: s_addc_u32 s1, s1, 0
  0944: v_cvt_i32_f32_e32 v4, v8
  0948: v_ashrrev_i32_e32 v5, 31, v4
  094c: v_cvt_f32_i32_e32 v9, v4
  0950: v_lshlrev_b64 v[5:6], 2, v[4:5]
  0958: v_sub_f32_e32 v11, v8, v9
  095c: v_add_co_u32 v5, vcc, v5, s0
  0964: v_add_co_ci_u32_e32 v6, vcc, s1, v6, vcc
  0968: global_load_dwordx3 v[5:7], v[5:6], off
  0970: s_waitcnt vmcnt(0)
  0974: v_mul_legacy_f32_e32 v4, 0.5, v5
  0978: v_mad_legacy_f32 v9, v5, 0.5, -v6
  0980: v_sub_f32_e32 v5, v6, v5
  0984: v_fmac_f32_e32 v4, 0.5, v6
  0988: v_mul_legacy_f32_e32 v6, v11, v11
  098c: v_fmac_f32_e32 v9, 0.5, v7
  0990: v_fmac_f32_e32 v4, v11, v5
  0994: v_fmac_f32_e32 v4, v6, v9
L_0998:
  0998: s_andn2_b64 exec, s[4:5], exec
  099c: s_cbranch_execz 39                                   ; -> L_0a3c
  09a0: v_cmp_le_f32_e32 vcc, 0xbf3ea676, v6                 ; 0xbf3ea676=-0.7447275f
  09a8: v_cmp_gt_f32_e64 s[0:1], 0x40958fdf, v6              ; 0x40958fdf=4.673812f
  09b4: v_mov_b32_e32 v4, 4.0
  09b8: s_and_b64 s[0:1], vcc, s[0:1]
  09bc: s_and_saveexec_b64 s[0:1], s[0:1]
  09c0: s_cbranch_execz 30                                   ; -> L_0a3c
  09c4: s_mov_b32 s6, 0x3e2aaaaa                             ; 0x3e2aaaaa=0.1666667f
  09cc: v_fma_f32 v8, v5, s6, 0x3ed31bd9                     ; 0x3ed31bd9=0.4123218f
  09d8: s_getpc_b64 s[6:7]
  09dc: s_add_u32 s6, s6, 0x28b0
  09e4: s_addc_u32 s7, s7, 0
  09e8: v_cvt_i32_f32_e32 v4, v8
  09ec: v_ashrrev_i32_e32 v5, 31, v4
  09f0: v_cvt_f32_i32_e32 v9, v4
  09f4: v_lshlrev_b64 v[5:6], 2, v[4:5]
  09fc: v_sub_f32_e32 v11, v8, v9
  0a00: v_add_co_u32 v5, vcc, v5, s6
  0a08: v_add_co_ci_u32_e32 v6, vcc, s7, v6, vcc
  0a0c: global_load_dwordx3 v[5:7], v[5:6], off
  0a14: s_waitcnt vmcnt(0)
  0a18: v_mul_legacy_f32_e32 v4, 0.5, v5
  0a1c: v_mad_legacy_f32 v9, v5, 0.5, -v6
  0a24: v_sub_f32_e32 v5, v6, v5
  0a28: v_fmac_f32_e32 v4, 0.5, v6
  0a2c: v_mul_legacy_f32_e32 v6, v11, v11
  0a30: v_fmac_f32_e32 v9, 0.5, v7
  0a34: v_fmac_f32_e32 v4, v11, v5
  0a38: v_fmac_f32_e32 v4, v6, v9
L_0a3c:
  0a3c: s_mov_b64 exec, s[2:3]
  0a40: v_cmp_lt_f32_e32 vcc, 0, v3
  0a44: s_mov_b64 s[2:3], exec
  0a48: v_cndmask_b32_e32 v3, 0x38800000, v3, vcc            ; 0x38800000=6.103516e-05f
  0a50: v_log_f32_e32 v5, v3
  0a54: v_mul_legacy_f32_e32 v3, 0x40549a78, v4              ; 0x40549a78=3.321928f
  0a5c: v_mov_b32_e32 v4, -4.0
  0a60: v_exp_f32_e32 v3, v3
  0a64: v_mul_legacy_f32_e32 v6, 0x3e9a209b, v5              ; 0x3e9a209b=0.30103f
  0a6c: v_cmpx_lt_f32_e32 0xc0a85360, v6                     ; 0xc0a85360=-5.260178f
  0a74: s_cbranch_execz 79                                   ; -> L_0bb4
  0a78: v_cmp_lt_f32_e32 vcc, 0xc0a85360, v6                 ; 0xc0a85360=-5.260178f
  0a80: v_cmp_gt_f32_e64 s[0:1], 0xbf3ea676, v6              ; 0xbf3ea676=-0.7447275f
  0a8c: s_and_b64 s[0:1], vcc, s[0:1]
  0a90: s_and_saveexec_b64 s[4:5], s[0:1]
  0a94: s_cbranch_execz 30                                   ; -> L_0b10
  0a98: s_mov_b32 s0, 0x3e4ccccc                             ; 0x3e4ccccc=0.2f
  0aa0: v_fma_f32 v8, v5, s0, 0x405faa94                     ; 0x405faa94=3.494786f
  0aac: s_getpc_b64 s[0:1]
  0ab0: s_add_u32 s0, s0, 0x27c4
  0ab8: s_addc_u32 s1, s1, 0
  0abc: v_cvt_i32_f32_e32 v4, v8
  0ac0: v_ashrrev_i32_e32 v5, 31, v4
  0ac4: v_cvt_f32_i32_e32 v9, v4
  0ac8: v_lshlrev_b64 v[5:6], 2, v[4:5]
  0ad0: v_sub_f32_e32 v11, v8, v9
  0ad4: v_add_co_u32 v5, vcc, v5, s0
  0adc: v_add_co_ci_u32_e32 v6, vcc, s1, v6, vcc
  0ae0: global_load_dwordx3 v[5:7], v[5:6], off
  0ae8: s_waitcnt vmcnt(0)
  0aec: v_mul_legacy_f32_e32 v4, 0.5, v5
  0af0: v_mad_legacy_f32 v9, v5, 0.5, -v6
  0af8: v_sub_f32_e32 v5, v6, v5
  0afc: v_fmac_f32_e32 v4, 0.5, v6
  0b00: v_mul_legacy_f32_e32 v6, v11, v11
  0b04: v_fmac_f32_e32 v9, 0.5, v7
  0b08: v_fmac_f32_e32 v4, v11, v5
  0b0c: v_fmac_f32_e32 v4, v6, v9
L_0b10:
  0b10: s_andn2_b64 exec, s[4:5], exec
  0b14: s_cbranch_execz 39                                   ; -> L_0bb4
  0b18: v_cmp_le_f32_e32 vcc, 0xbf3ea676, v6                 ; 0xbf3ea676=-0.7447275f
  0b20: v_cmp_gt_f32_e64 s[0:1], 0x40958fdf, v6              ; 0x40958fdf=4.673812f
  0b2c: v_mov_b32_e32 v4, 4.0
  0b30: s_and_b64 s[0:1], vcc, s[0:1]
  0b34: s_and_saveexec_b64 s[0:1], s[0:1]
  0b38: s_cbranch_execz 30                                   ; -> L_0bb4
  0b3c: s_mov_b32 s6, 0x3e2aaaaa                             ; 0x3e2aaaaa=0.1666667f
  0b44: v_fma_f32 v8, v5, s6, 0x3ed31bd9                     ; 0x3ed31bd9=0.4123218f
  0b50: s_getpc_b64 s[6:7]
  0b54: s_add_u32 s6, s6, 0x2738
  0b5c: s_addc_u32 s7, s7, 0
  0b60: v_cvt_i32_f32_e32 v4, v8
  0b64: v_ashrrev_i32_e32 v5, 31, v4
  0b68: v_cvt_f32_i32_e32 v9, v4
  0b6c: v_lshlrev_b64 v[5:6], 2, v[4:5]
  0b74: v_sub_f32_e32 v11, v8, v9
  0b78: v_add_co_u32 v5, vcc, v5, s6
  0b80: v_add_co_ci_u32_e32 v6, vcc, s7, v6, vcc
  0b84: global_load_dwordx3 v[5:7], v[5:6], off
  0b8c: s_waitcnt vmcnt(0)
  0b90: v_mul_legacy_f32_e32 v4, 0.5, v5
  0b94: v_mad_legacy_f32 v9, v5, 0.5, -v6
  0b9c: v_sub_f32_e32 v5, v6, v5
  0ba0: v_fmac_f32_e32 v4, 0.5, v6
  0ba4: v_mul_legacy_f32_e32 v6, v11, v11
  0ba8: v_fmac_f32_e32 v9, 0.5, v7
  0bac: v_fmac_f32_e32 v4, v11, v5
  0bb0: v_fmac_f32_e32 v4, v6, v9
L_0bb4:
  0bb4: s_mov_b64 exec, s[2:3]
  0bb8: v_cmp_lt_f32_e32 vcc, 0, v2
  0bbc: s_mov_b64 s[2:3], exec
  0bc0: v_cndmask_b32_e32 v2, 0x38800000, v2, vcc            ; 0x38800000=6.103516e-05f
  0bc8: v_log_f32_e32 v5, v2
  0bcc: v_mul_legacy_f32_e32 v2, 0x40549a78, v4              ; 0x40549a78=3.321928f
  0bd4: v_mov_b32_e32 v4, -4.0
  0bd8: v_exp_f32_e32 v2, v2
  0bdc: v_mul_legacy_f32_e32 v6, 0x3e9a209b, v5              ; 0x3e9a209b=0.30103f
  0be4: v_cmpx_lt_f32_e32 0xc0a85360, v6                     ; 0xc0a85360=-5.260178f
  0bec: s_cbranch_execz 79                                   ; -> L_0d2c
  0bf0: v_cmp_lt_f32_e32 vcc, 0xc0a85360, v6                 ; 0xc0a85360=-5.260178f
  0bf8: v_cmp_gt_f32_e64 s[0:1], 0xbf3ea676, v6              ; 0xbf3ea676=-0.7447275f
  0c04: s_and_b64 s[0:1], vcc, s[0:1]
  0c08: s_and_saveexec_b64 s[4:5], s[0:1]
  0c0c: s_cbranch_execz 30                                   ; -> L_0c88
  0c10: s_mov_b32 s0, 0x3e4ccccc                             ; 0x3e4ccccc=0.2f
  0c18: v_fma_f32 v8, v5, s0, 0x405faa94                     ; 0x405faa94=3.494786f
  0c24: s_getpc_b64 s[0:1]
  0c28: s_add_u32 s0, s0, 0x264c
  0c30: s_addc_u32 s1, s1, 0
  0c34: v_cvt_i32_f32_e32 v4, v8
  0c38: v_ashrrev_i32_e32 v5, 31, v4
  0c3c: v_cvt_f32_i32_e32 v9, v4
  0c40: v_lshlrev_b64 v[5:6], 2, v[4:5]
  0c48: v_sub_f32_e32 v11, v8, v9
  0c4c: v_add_co_u32 v5, vcc, v5, s0
  0c54: v_add_co_ci_u32_e32 v6, vcc, s1, v6, vcc
  0c58: global_load_dwordx3 v[5:7], v[5:6], off
  0c60: s_waitcnt vmcnt(0)
  0c64: v_mul_legacy_f32_e32 v4, 0.5, v5
  0c68: v_mad_legacy_f32 v9, v5, 0.5, -v6
  0c70: v_sub_f32_e32 v5, v6, v5
  0c74: v_fmac_f32_e32 v4, 0.5, v6
  0c78: v_mul_legacy_f32_e32 v6, v11, v11
  0c7c: v_fmac_f32_e32 v9, 0.5, v7
  0c80: v_fmac_f32_e32 v4, v11, v5
  0c84: v_fmac_f32_e32 v4, v6, v9
L_0c88:
  0c88: s_andn2_b64 exec, s[4:5], exec
  0c8c: s_cbranch_execz 39                                   ; -> L_0d2c
  0c90: v_cmp_le_f32_e32 vcc, 0xbf3ea676, v6                 ; 0xbf3ea676=-0.7447275f
  0c98: v_cmp_gt_f32_e64 s[0:1], 0x40958fdf, v6              ; 0x40958fdf=4.673812f
  0ca4: v_mov_b32_e32 v4, 4.0
  0ca8: s_and_b64 s[0:1], vcc, s[0:1]
  0cac: s_and_saveexec_b64 s[0:1], s[0:1]
  0cb0: s_cbranch_execz 30                                   ; -> L_0d2c
  0cb4: s_mov_b32 s6, 0x3e2aaaaa                             ; 0x3e2aaaaa=0.1666667f
  0cbc: v_fma_f32 v8, v5, s6, 0x3ed31bd9                     ; 0x3ed31bd9=0.4123218f
  0cc8: s_getpc_b64 s[6:7]
  0ccc: s_add_u32 s6, s6, 0x25c0
  0cd4: s_addc_u32 s7, s7, 0
  0cd8: v_cvt_i32_f32_e32 v4, v8
  0cdc: v_ashrrev_i32_e32 v5, 31, v4
  0ce0: v_cvt_f32_i32_e32 v9, v4
  0ce4: v_lshlrev_b64 v[5:6], 2, v[4:5]
  0cec: v_sub_f32_e32 v11, v8, v9
  0cf0: v_add_co_u32 v5, vcc, v5, s6
  0cf8: v_add_co_ci_u32_e32 v6, vcc, s7, v6, vcc
  0cfc: global_load_dwordx3 v[5:7], v[5:6], off
  0d04: s_waitcnt vmcnt(0)
  0d08: v_mul_legacy_f32_e32 v4, 0.5, v5
  0d0c: v_mad_legacy_f32 v9, v5, 0.5, -v6
  0d14: v_sub_f32_e32 v5, v6, v5
  0d18: v_fmac_f32_e32 v4, 0.5, v6
  0d1c: v_mul_legacy_f32_e32 v6, v11, v11
  0d20: v_fmac_f32_e32 v9, 0.5, v7
  0d24: v_fmac_f32_e32 v4, v11, v5
  0d28: v_fmac_f32_e32 v4, v6, v9
L_0d2c:
  0d2c: s_mov_b64 exec, s[2:3]
  0d30: v_mul_legacy_f32_e32 v4, 0x40549a78, v4              ; 0x40549a78=3.321928f
  0d38: v_mul_legacy_f32_e32 v5, 0x3f320927, v3              ; 0x3f320927=0.6954522f
  0d40: v_mul_legacy_f32_e32 v1, 0x3d377a8e, v3              ; 0x3d377a8e=0.04479461f
  0d48: v_mul_legacy_f32_e32 v9, 0xbbb5125b, v3              ; 0xbbb5125b=-0.00552587f
  0d50: s_cmp_eq_u32 s40, 0
  0d54: v_exp_f32_e32 v6, v4
  0d58: v_fmac_f32_e32 v5, 0x3e100e13, v2                    ; 0x3e100e13=0.1406787f
  0d60: v_fmac_f32_e32 v1, 0x3f5c1365, v2                    ; 0x3f5c1365=0.8596709f
  0d68: v_fmac_f32_e32 v9, 0x3b83e5e9, v2                    ; 0x3b83e5e9=0.00402521f
  0d70: v_fmac_f32_e32 v5, 0x3e27cd4a, v6                    ; 0x3e27cd4a=0.1638691f
  0d78: v_fmac_f32_e32 v1, 0x3dc3a77f, v6                    ; 0x3dc3a77f=0.09553432f
  0d80: v_fmac_f32_e32 v9, 0x3f80312d, v6                    ; 0x3f80312d=1.001501f
  0d88: v_mul_legacy_f32_e32 v4, 0x3fb9c8c5, v5              ; 0x3fb9c8c5=1.451439f
  0d90: v_mul_legacy_f32_e32 v3, 0xbd9cc848, v5              ; 0xbd9cc848=-0.07655388f
  0d98: v_mul_legacy_f32_e32 v2, 0x3c084061, v5              ; 0x3c084061=0.00831613f
  0da0: v_fmac_f32_e32 v4, 0xbe722fe4, v1                    ; 0xbe722fe4=-0.2365108f
  0da8: v_fmac_f32_e32 v3, 0x3f968eb5, v1                    ; 0x3f968eb5=1.17623f
  0db0: v_fmac_f32_e32 v2, 0xbbc5abdc, v1                    ; 0xbbc5abdc=-0.00603245f
  0db8: v_fmac_f32_e32 v4, 0xbe5c163b, v9                    ; 0xbe5c163b=-0.2149286f
  0dc0: v_fmac_f32_e32 v3, 0xbdcc22e6, v9                    ; 0xbdcc22e6=-0.09967594f
  0dc8: v_fmac_f32_e32 v2, 0x3f7f6a55, v9                    ; 0x3f7f6a55=0.9977162f
  0dd0: s_cbranch_scc1 0x39e                                 ; -> L_1c4c
  0dd4: v_mul_legacy_f32_e32 v7, 0x3f2c909e, v3              ; 0x3f2c909e=0.6740817f
  0ddc: s_buffer_load_dwordx2 s[0:1], s[32:35], 80
  0de4: s_mov_b64 s[2:3], exec
  0de8: v_fmac_f32_e32 v7, 0x3e8b6190, v4                    ; 0x3e8b6190=0.2722287f
  0df0: v_fmac_f32_e32 v7, 0x3d5be98b, v2                    ; 0x3d5be98b=0.05368952f
  0df8: v_cmp_lt_f32_e32 vcc, 0, v7
  0dfc: v_cndmask_b32_e32 v5, 0x38800000, v7, vcc            ; 0x38800000=6.103516e-05f
  0e04: v_log_f32_e32 v23, v5
  0e08: s_waitcnt lgkmcnt(0)
  0e0c: v_log_f32_e32 v5, s0
  0e10: v_mul_legacy_f32_e32 v17, 0x3e9a209b, v23            ; 0x3e9a209b=0.30103f
  0e18: v_mul_legacy_f32_e32 v6, 0x3e9a209b, v5              ; 0x3e9a209b=0.30103f
  0e20: v_cmpx_gt_f32_e32 v17, v6
  0e24: s_cbranch_execz 0xc5                                 ; -> L_113c
  0e28: s_mov_b64 s[4:5], exec
  0e2c: v_cmpx_gt_f32_e32 v17, v6
  0e30: s_cbranch_execz 0x72                                 ; -> L_0ffc
  0e34: s_buffer_load_dword s0, s[32:35], 88
  0e3c: s_mov_b64 s[6:7], exec
  0e40: s_waitcnt lgkmcnt(0)
  0e44: v_log_f32_e32 v10, s0
  0e48: v_mul_legacy_f32_e32 v11, 0x3e9a209b, v10            ; 0x3e9a209b=0.30103f
  0e50: v_cmpx_lt_f32_e32 v17, v11
  0e54: s_cbranch_execz 25                                   ; -> L_0ebc
  0e58: v_sub_f32_e32 v10, v10, v5
  0e5c: v_sub_f32_e32 v11, v23, v5
  0e60: v_mul_legacy_f32_e32 v10, 0x3e9a209b, v10            ; 0x3e9a209b=0.30103f
  0e68: v_mul_legacy_f32_e32 v15, 0x4006dc88, v11            ; 0x4006dc88=2.10721f
  0e70: v_rcp_f32_e32 v14, v10
  0e74: v_mul_legacy_f32_e32 v10, v15, v14
  0e78: v_cvt_i32_f32_e32 v10, v10
  0e7c: v_lshlrev_b32_e32 v11, 2, v10
  0e80: v_cvt_f32_i32_e32 v16, v10
  0e84: buffer_load_dwordx3 v[11:13], v11, s[32:35], 0 offen
  0e8c: v_fma_f32 v1, v15, v14, -v16
  0e94: s_waitcnt vmcnt(0)
  0e98: v_mul_legacy_f32_e32 v10, 0.5, v11
  0e9c: v_mad_legacy_f32 v15, v11, 0.5, -v12
  0ea4: v_sub_f32_e32 v11, v12, v11
  0ea8: v_fmac_f32_e32 v10, 0.5, v12
  0eac: v_mul_legacy_f32_e32 v12, v1, v1
  0eb0: v_fmac_f32_e32 v15, 0.5, v13
  0eb4: v_fmac_f32_e32 v10, v1, v11
  0eb8: v_fmac_f32_e32 v10, v12, v15
L_0ebc:
  0ebc: s_andn2_b64 exec, s[6:7], exec
  0ec0: s_cbranch_execz 77                                   ; -> L_0ff8
  0ec4: s_buffer_load_dword s0, s[32:35], 88
  0ecc: s_mov_b64 s[28:29], exec
  0ed0: s_waitcnt lgkmcnt(0)
  0ed4: v_log_f32_e32 v10, s0
  0ed8: v_mul_legacy_f32_e32 v11, 0x3e9a209b, v10            ; 0x3e9a209b=0.30103f
  0ee0: v_cmpx_lt_f32_e32 v17, v11
  0ee4: s_cbranch_execz 15                                   ; -> L_0f24
  0ee8: s_buffer_load_dwordx2 s[30:31], s[32:35], 96
  0ef0: s_buffer_load_dword s0, s[32:35], 0x6c
  0ef8: s_waitcnt lgkmcnt(0)
  0efc: v_log_f32_e32 v11, s31
  0f00: v_mul_legacy_f32_e32 v10, s0, v17
  0f04: v_mul_legacy_f32_e64 v13, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  0f10: v_log_f32_e32 v12, s30
  0f14: v_fmac_f32_e32 v10, 0x3e9a209b, v11                  ; 0x3e9a209b=0.30103f
  0f1c: v_fmac_f32_e64 v10, -v13, v12
L_0f24:
  0f24: s_andn2_b64 exec, s[28:29], exec
  0f28: s_cbranch_execz 51                                   ; -> L_0ff8
  0f2c: s_buffer_load_dword s0, s[32:35], 96
  0f34: s_mov_b64 s[30:31], exec
  0f38: s_waitcnt lgkmcnt(0)
  0f3c: v_log_f32_e32 v11, s0
  0f40: v_mul_legacy_f32_e32 v12, 0x3e9a209b, v11            ; 0x3e9a209b=0.30103f
  0f48: v_cmpx_lt_f32_e32 v17, v12
  0f4c: s_cbranch_execz 25                                   ; -> L_0fb4
  0f50: v_sub_f32_e32 v11, v11, v10
  0f54: v_sub_f32_e32 v9, v23, v10
  0f58: v_mul_legacy_f32_e32 v11, 0x3e9a209b, v11            ; 0x3e9a209b=0.30103f
  0f60: v_mul_legacy_f32_e32 v9, 0x4006dc88, v9              ; 0x4006dc88=2.10721f
  0f68: v_rcp_f32_e32 v14, v11
  0f6c: v_mul_legacy_f32_e32 v10, v9, v14
  0f70: v_cvt_i32_f32_e32 v10, v10
  0f74: v_lshlrev_b32_e32 v11, 2, v10
  0f78: v_cvt_f32_i32_e32 v15, v10
  0f7c: buffer_load_dwordx3 v[11:13], v11, s[32:35], 0 offen offset:40
  0f84: v_fma_f32 v9, v9, v14, -v15
  0f8c: s_waitcnt vmcnt(0)
  0f90: v_mul_legacy_f32_e32 v10, 0.5, v11
  0f94: v_mad_legacy_f32 v15, v11, 0.5, -v12
  0f9c: v_sub_f32_e32 v11, v12, v11
  0fa0: v_fmac_f32_e32 v10, 0.5, v12
  0fa4: v_mul_legacy_f32_e32 v12, v9, v9
  0fa8: v_fmac_f32_e32 v15, 0.5, v13
  0fac: v_fmac_f32_e32 v10, v9, v11
  0fb0: v_fmac_f32_e32 v10, v12, v15
L_0fb4:
  0fb4: s_andn2_b64 exec, s[30:31], exec
  0fb8: s_cbranch_execz 15                                   ; -> L_0ff8
  0fbc: s_buffer_load_dwordx2 s[40:41], s[32:35], 96
  0fc4: s_buffer_load_dword s0, s[32:35], 0x6c
  0fcc: s_waitcnt lgkmcnt(0)
  0fd0: v_log_f32_e32 v9, s41
  0fd4: v_mul_legacy_f32_e32 v10, s0, v17
  0fd8: v_mul_legacy_f32_e64 v12, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  0fe4: v_log_f32_e32 v11, s40
  0fe8: v_fmac_f32_e32 v10, 0x3e9a209b, v9                   ; 0x3e9a209b=0.30103f
  0ff0: v_fmac_f32_e64 v10, -v12, v11
L_0ff8:
  0ff8: s_mov_b64 exec, s[6:7]
L_0ffc:
  0ffc: s_andn2_b64 exec, s[4:5], exec
  1000: s_cbranch_execz 77                                   ; -> L_1138
  1004: s_buffer_load_dword s0, s[32:35], 88
  100c: s_mov_b64 s[6:7], exec
  1010: s_waitcnt lgkmcnt(0)
  1014: v_log_f32_e32 v10, s0
  1018: v_mul_legacy_f32_e32 v11, 0x3e9a209b, v10            ; 0x3e9a209b=0.30103f
  1020: v_cmpx_lt_f32_e32 v17, v11
  1024: s_cbranch_execz 15                                   ; -> L_1064
  1028: s_buffer_load_dwordx2 s[28:29], s[32:35], 96
  1030: s_buffer_load_dword s0, s[32:35], 0x6c
  1038: s_waitcnt lgkmcnt(0)
  103c: v_log_f32_e32 v9, s29
  1040: v_mul_legacy_f32_e32 v10, s0, v17
  1044: v_mul_legacy_f32_e64 v12, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  1050: v_log_f32_e32 v11, s28
  1054: v_fmac_f32_e32 v10, 0x3e9a209b, v9                   ; 0x3e9a209b=0.30103f
  105c: v_fmac_f32_e64 v10, -v12, v11
L_1064:
  1064: s_andn2_b64 exec, s[6:7], exec
  1068: s_cbranch_execz 51                                   ; -> L_1138
  106c: s_buffer_load_dword s0, s[32:35], 96
  1074: s_mov_b64 s[28:29], exec
  1078: s_waitcnt lgkmcnt(0)
  107c: v_log_f32_e32 v11, s0
  1080: v_mul_legacy_f32_e32 v12, 0x3e9a209b, v11            ; 0x3e9a209b=0.30103f
  1088: v_cmpx_lt_f32_e32 v17, v12
  108c: s_cbranch_execz 25                                   ; -> L_10f4
  1090: v_sub_f32_e32 v11, v11, v10
  1094: v_sub_f32_e32 v9, v23, v10
  1098: v_mul_legacy_f32_e32 v11, 0x3e9a209b, v11            ; 0x3e9a209b=0.30103f
  10a0: v_mul_legacy_f32_e32 v9, 0x4006dc88, v9              ; 0x4006dc88=2.10721f
  10a8: v_rcp_f32_e32 v14, v11
  10ac: v_mul_legacy_f32_e32 v10, v9, v14
  10b0: v_cvt_i32_f32_e32 v10, v10
  10b4: v_lshlrev_b32_e32 v11, 2, v10
  10b8: v_cvt_f32_i32_e32 v15, v10
  10bc: buffer_load_dwordx3 v[11:13], v11, s[32:35], 0 offen offset:40
  10c4: v_fma_f32 v9, v9, v14, -v15
  10cc: s_waitcnt vmcnt(0)
  10d0: v_mul_legacy_f32_e32 v10, 0.5, v11
  10d4: v_mad_legacy_f32 v15, v11, 0.5, -v12
  10dc: v_sub_f32_e32 v11, v12, v11
  10e0: v_fmac_f32_e32 v10, 0.5, v12
  10e4: v_mul_legacy_f32_e32 v12, v9, v9
  10e8: v_fmac_f32_e32 v15, 0.5, v13
  10ec: v_fmac_f32_e32 v10, v9, v11
  10f0: v_fmac_f32_e32 v10, v12, v15
L_10f4:
  10f4: s_andn2_b64 exec, s[28:29], exec
  10f8: s_cbranch_execz 15                                   ; -> L_1138
  10fc: s_buffer_load_dwordx2 s[30:31], s[32:35], 96
  1104: s_buffer_load_dword s0, s[32:35], 0x6c
  110c: s_waitcnt lgkmcnt(0)
  1110: v_log_f32_e32 v9, s31
  1114: v_mul_legacy_f32_e32 v10, s0, v17
  1118: v_mul_legacy_f32_e64 v8, 0x3e9a209b, s0              ; 0x3e9a209b=0.30103f
  1124: v_log_f32_e32 v11, s30
  1128: v_fmac_f32_e32 v10, 0x3e9a209b, v9                   ; 0x3e9a209b=0.30103f
  1130: v_fmac_f32_e64 v10, -v8, v11
L_1138:
  1138: s_mov_b64 exec, s[4:5]
L_113c:
  113c: s_andn2_b64 exec, s[2:3], exec
  1140: s_cbranch_execz 12                                   ; -> L_1174
  1144: s_buffer_load_dword s0, s[32:35], 0x68
  114c: v_log_f32_e32 v9, s1
  1150: s_waitcnt lgkmcnt(0)
  1154: v_mul_legacy_f32_e32 v10, s0, v17
  1158: v_mul_legacy_f32_e64 v8, 0x3e9a209b, s0              ; 0x3e9a209b=0.30103f
  1164: v_fmac_f32_e32 v10, 0x3e9a209b, v9                   ; 0x3e9a209b=0.30103f
  116c: v_fmac_f32_e64 v10, -v8, v5
L_1174:
  1174: s_mov_b64 exec, s[2:3]
  1178: v_cmp_lt_f32_e32 vcc, 0, v4
  117c: v_mul_legacy_f32_e32 v8, 0x40549a78, v10             ; 0x40549a78=3.321928f
  1184: v_rcp_f32_e32 v7, v7
  1188: s_mov_b64 s[2:3], exec
  118c: v_cndmask_b32_e32 v9, 0x38800000, v4, vcc            ; 0x38800000=6.103516e-05f
  1194: v_exp_f32_e32 v10, v8
  1198: v_log_f32_e32 v23, v9
  119c: v_mul_legacy_f32_e32 v7, v10, v7
  11a0: v_mul_legacy_f32_e32 v1, 0x3e9a209b, v23             ; 0x3e9a209b=0.30103f
  11a8: v_cmpx_gt_f32_e32 v1, v6
  11ac: s_cbranch_execz 0xc5                                 ; -> L_14c4
  11b0: s_mov_b64 s[4:5], exec
  11b4: v_cmpx_gt_f32_e32 v1, v6
  11b8: s_cbranch_execz 0x72                                 ; -> L_1384
  11bc: s_buffer_load_dword s0, s[32:35], 88
  11c4: s_mov_b64 s[6:7], exec
  11c8: s_waitcnt lgkmcnt(0)
  11cc: v_log_f32_e32 v10, s0
  11d0: v_mul_legacy_f32_e32 v11, 0x3e9a209b, v10            ; 0x3e9a209b=0.30103f
  11d8: v_cmpx_lt_f32_e32 v1, v11
  11dc: s_cbranch_execz 25                                   ; -> L_1244
  11e0: v_sub_f32_e32 v10, v10, v5
  11e4: v_sub_f32_e32 v11, v23, v5
  11e8: v_mul_legacy_f32_e32 v10, 0x3e9a209b, v10            ; 0x3e9a209b=0.30103f
  11f0: v_mul_legacy_f32_e32 v15, 0x4006dc88, v11            ; 0x4006dc88=2.10721f
  11f8: v_rcp_f32_e32 v10, v10
  11fc: v_mul_legacy_f32_e32 v11, v15, v10
  1200: v_cvt_i32_f32_e32 v11, v11
  1204: v_lshlrev_b32_e32 v12, 2, v11
  1208: v_cvt_f32_i32_e32 v16, v11
  120c: buffer_load_dwordx3 v[12:14], v12, s[32:35], 0 offen
  1214: v_fma_f32 v10, v15, v10, -v16
  121c: s_waitcnt vmcnt(0)
  1220: v_mul_legacy_f32_e32 v11, 0.5, v12
  1224: v_mad_legacy_f32 v0, v12, 0.5, -v13
  122c: v_sub_f32_e32 v12, v13, v12
  1230: v_fmac_f32_e32 v11, 0.5, v13
  1234: v_mul_legacy_f32_e32 v13, v10, v10
  1238: v_fmac_f32_e32 v0, 0.5, v14
  123c: v_fmac_f32_e32 v11, v10, v12
  1240: v_fmac_f32_e32 v11, v13, v0
L_1244:
  1244: s_andn2_b64 exec, s[6:7], exec
  1248: s_cbranch_execz 77                                   ; -> L_1380
  124c: s_buffer_load_dword s0, s[32:35], 88
  1254: s_mov_b64 s[28:29], exec
  1258: s_waitcnt lgkmcnt(0)
  125c: v_log_f32_e32 v10, s0
  1260: v_mul_legacy_f32_e32 v11, 0x3e9a209b, v10            ; 0x3e9a209b=0.30103f
  1268: v_cmpx_lt_f32_e32 v1, v11
  126c: s_cbranch_execz 15                                   ; -> L_12ac
  1270: s_buffer_load_dwordx2 s[30:31], s[32:35], 96
  1278: s_buffer_load_dword s0, s[32:35], 0x6c
  1280: s_waitcnt lgkmcnt(0)
  1284: v_log_f32_e32 v10, s31
  1288: v_mul_legacy_f32_e32 v11, s0, v1
  128c: v_mul_legacy_f32_e64 v13, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  1298: v_log_f32_e32 v12, s30
  129c: v_fmac_f32_e32 v11, 0x3e9a209b, v10                  ; 0x3e9a209b=0.30103f
  12a4: v_fmac_f32_e64 v11, -v13, v12
L_12ac:
  12ac: s_andn2_b64 exec, s[28:29], exec
  12b0: s_cbranch_execz 51                                   ; -> L_1380
  12b4: s_buffer_load_dword s0, s[32:35], 96
  12bc: s_mov_b64 s[30:31], exec
  12c0: s_waitcnt lgkmcnt(0)
  12c4: v_log_f32_e32 v11, s0
  12c8: v_mul_legacy_f32_e32 v12, 0x3e9a209b, v11            ; 0x3e9a209b=0.30103f
  12d0: v_cmpx_lt_f32_e32 v1, v12
  12d4: s_cbranch_execz 25                                   ; -> L_133c
  12d8: v_sub_f32_e32 v11, v11, v10
  12dc: v_sub_f32_e32 v9, v23, v10
  12e0: v_mul_legacy_f32_e32 v11, 0x3e9a209b, v11            ; 0x3e9a209b=0.30103f
  12e8: v_mul_legacy_f32_e32 v9, 0x4006dc88, v9              ; 0x4006dc88=2.10721f
  12f0: v_rcp_f32_e32 v10, v11
  12f4: v_mul_legacy_f32_e32 v11, v9, v10
  12f8: v_cvt_i32_f32_e32 v11, v11
  12fc: v_lshlrev_b32_e32 v12, 2, v11
  1300: v_cvt_f32_i32_e32 v15, v11
  1304: buffer_load_dwordx3 v[21:23], v12, s[32:35], 0 offen offset:40
  130c: v_fma_f32 v9, v9, v10, -v15
  1314: v_mul_legacy_f32_e32 v13, v9, v9
  1318: s_waitcnt vmcnt(0)
  131c: v_mul_legacy_f32_e32 v11, 0.5, v21
  1320: v_mad_legacy_f32 v10, v21, 0.5, -v22
  1328: v_sub_f32_e32 v12, v22, v21
  132c: v_fmac_f32_e32 v11, 0.5, v22
  1330: v_fmac_f32_e32 v10, 0.5, v23
  1334: v_fmac_f32_e32 v11, v9, v12
  1338: v_fmac_f32_e32 v11, v13, v10
L_133c:
  133c: s_andn2_b64 exec, s[30:31], exec
  1340: s_cbranch_execz 15                                   ; -> L_1380
  1344: s_buffer_load_dwordx2 s[40:41], s[32:35], 96
  134c: s_buffer_load_dword s0, s[32:35], 0x6c
  1354: s_waitcnt lgkmcnt(0)
  1358: v_log_f32_e32 v9, s41
  135c: v_mul_legacy_f32_e32 v11, s0, v1
  1360: v_mul_legacy_f32_e64 v12, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  136c: v_log_f32_e32 v10, s40
  1370: v_fmac_f32_e32 v11, 0x3e9a209b, v9                   ; 0x3e9a209b=0.30103f
  1378: v_fmac_f32_e64 v11, -v12, v10
L_1380:
  1380: s_mov_b64 exec, s[6:7]
L_1384:
  1384: s_andn2_b64 exec, s[4:5], exec
  1388: s_cbranch_execz 77                                   ; -> L_14c0
  138c: s_buffer_load_dword s0, s[32:35], 88
  1394: s_mov_b64 s[6:7], exec
  1398: s_waitcnt lgkmcnt(0)
  139c: v_log_f32_e32 v10, s0
  13a0: v_mul_legacy_f32_e32 v11, 0x3e9a209b, v10            ; 0x3e9a209b=0.30103f
  13a8: v_cmpx_lt_f32_e32 v1, v11
  13ac: s_cbranch_execz 15                                   ; -> L_13ec
  13b0: s_buffer_load_dwordx2 s[28:29], s[32:35], 96
  13b8: s_buffer_load_dword s0, s[32:35], 0x6c
  13c0: s_waitcnt lgkmcnt(0)
  13c4: v_log_f32_e32 v9, s29
  13c8: v_mul_legacy_f32_e32 v11, s0, v1
  13cc: v_mul_legacy_f32_e64 v12, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  13d8: v_log_f32_e32 v10, s28
  13dc: v_fmac_f32_e32 v11, 0x3e9a209b, v9                   ; 0x3e9a209b=0.30103f
  13e4: v_fmac_f32_e64 v11, -v12, v10
L_13ec:
  13ec: s_andn2_b64 exec, s[6:7], exec
  13f0: s_cbranch_execz 51                                   ; -> L_14c0
  13f4: s_buffer_load_dword s0, s[32:35], 96
  13fc: s_mov_b64 s[28:29], exec
  1400: s_waitcnt lgkmcnt(0)
  1404: v_log_f32_e32 v11, s0
  1408: v_mul_legacy_f32_e32 v12, 0x3e9a209b, v11            ; 0x3e9a209b=0.30103f
  1410: v_cmpx_lt_f32_e32 v1, v12
  1414: s_cbranch_execz 25                                   ; -> L_147c
  1418: v_sub_f32_e32 v11, v11, v10
  141c: v_sub_f32_e32 v9, v23, v10
  1420: v_mul_legacy_f32_e32 v11, 0x3e9a209b, v11            ; 0x3e9a209b=0.30103f
  1428: v_mul_legacy_f32_e32 v9, 0x4006dc88, v9              ; 0x4006dc88=2.10721f
  1430: v_rcp_f32_e32 v10, v11
  1434: v_mul_legacy_f32_e32 v11, v9, v10
  1438: v_cvt_i32_f32_e32 v11, v11
  143c: v_lshlrev_b32_e32 v12, 2, v11
  1440: v_cvt_f32_i32_e32 v15, v11
  1444: buffer_load_dwordx3 v[21:23], v12, s[32:35], 0 offen offset:40
  144c: v_fma_f32 v9, v9, v10, -v15
  1454: v_mul_legacy_f32_e32 v13, v9, v9
  1458: s_waitcnt vmcnt(0)
  145c: v_mul_legacy_f32_e32 v11, 0.5, v21
  1460: v_mad_legacy_f32 v10, v21, 0.5, -v22
  1468: v_sub_f32_e32 v12, v22, v21
  146c: v_fmac_f32_e32 v11, 0.5, v22
  1470: v_fmac_f32_e32 v10, 0.5, v23
  1474: v_fmac_f32_e32 v11, v9, v12
  1478: v_fmac_f32_e32 v11, v13, v10
L_147c:
  147c: s_andn2_b64 exec, s[28:29], exec
  1480: s_cbranch_execz 15                                   ; -> L_14c0
  1484: s_buffer_load_dwordx2 s[30:31], s[32:35], 96
  148c: s_buffer_load_dword s0, s[32:35], 0x6c
  1494: s_waitcnt lgkmcnt(0)
  1498: v_log_f32_e32 v9, s31
  149c: v_mul_legacy_f32_e32 v11, s0, v1
  14a0: v_mul_legacy_f32_e64 v8, 0x3e9a209b, s0              ; 0x3e9a209b=0.30103f
  14ac: v_log_f32_e32 v10, s30
  14b0: v_fmac_f32_e32 v11, 0x3e9a209b, v9                   ; 0x3e9a209b=0.30103f
  14b8: v_fmac_f32_e64 v11, -v8, v10
L_14c0:
  14c0: s_mov_b64 exec, s[4:5]
L_14c4:
  14c4: s_andn2_b64 exec, s[2:3], exec
  14c8: s_cbranch_execz 12                                   ; -> L_14fc
  14cc: s_buffer_load_dword s0, s[32:35], 0x68
  14d4: v_log_f32_e32 v9, s1
  14d8: s_waitcnt lgkmcnt(0)
  14dc: v_mul_legacy_f32_e32 v11, s0, v1
  14e0: v_mul_legacy_f32_e64 v8, 0x3e9a209b, s0              ; 0x3e9a209b=0.30103f
  14ec: v_fmac_f32_e32 v11, 0x3e9a209b, v9                   ; 0x3e9a209b=0.30103f
  14f4: v_fmac_f32_e64 v11, -v8, v5
L_14fc:
  14fc: s_mov_b64 exec, s[2:3]
  1500: v_cmp_lt_f32_e32 vcc, 0, v3
  1504: s_mov_b64 s[2:3], exec
  1508: v_cndmask_b32_e32 v8, 0x38800000, v3, vcc            ; 0x38800000=6.103516e-05f
  1510: v_log_f32_e32 v10, v8
  1514: v_mul_legacy_f32_e32 v8, 0x40549a78, v11             ; 0x40549a78=3.321928f
  151c: v_exp_f32_e32 v8, v8
  1520: v_mul_legacy_f32_e32 v23, 0x3e9a209b, v10            ; 0x3e9a209b=0.30103f
  1528: v_cmpx_gt_f32_e32 v23, v6
  152c: s_cbranch_execz 0xc5                                 ; -> L_1844
  1530: s_mov_b64 s[4:5], exec
  1534: v_cmpx_gt_f32_e32 v23, v6
  1538: s_cbranch_execz 0x72                                 ; -> L_1704
  153c: s_buffer_load_dword s0, s[32:35], 88
  1544: s_mov_b64 s[6:7], exec
  1548: s_waitcnt lgkmcnt(0)
  154c: v_log_f32_e32 v11, s0
  1550: v_mul_legacy_f32_e32 v12, 0x3e9a209b, v11            ; 0x3e9a209b=0.30103f
  1558: v_cmpx_lt_f32_e32 v23, v12
  155c: s_cbranch_execz 25                                   ; -> L_15c4
  1560: v_sub_f32_e32 v11, v11, v5
  1564: v_sub_f32_e32 v12, v10, v5
  1568: v_mul_legacy_f32_e32 v11, 0x3e9a209b, v11            ; 0x3e9a209b=0.30103f
  1570: v_mul_legacy_f32_e32 v16, 0x4006dc88, v12            ; 0x4006dc88=2.10721f
  1578: v_rcp_f32_e32 v11, v11
  157c: v_mul_legacy_f32_e32 v12, v16, v11
  1580: v_cvt_i32_f32_e32 v12, v12
  1584: v_lshlrev_b32_e32 v13, 2, v12
  1588: v_cvt_f32_i32_e32 v17, v12
  158c: buffer_load_dwordx3 v[13:15], v13, s[32:35], 0 offen
  1594: v_fma_f32 v11, v16, v11, -v17
  159c: s_waitcnt vmcnt(0)
  15a0: v_mul_legacy_f32_e32 v12, 0.5, v13
  15a4: v_mad_legacy_f32 v1, v13, 0.5, -v14
  15ac: v_sub_f32_e32 v13, v14, v13
  15b0: v_fmac_f32_e32 v12, 0.5, v14
  15b4: v_mul_legacy_f32_e32 v14, v11, v11
  15b8: v_fmac_f32_e32 v1, 0.5, v15
  15bc: v_fmac_f32_e32 v12, v11, v13
  15c0: v_fmac_f32_e32 v12, v14, v1
L_15c4:
  15c4: s_andn2_b64 exec, s[6:7], exec
  15c8: s_cbranch_execz 77                                   ; -> L_1700
  15cc: s_buffer_load_dword s0, s[32:35], 88
  15d4: s_mov_b64 s[28:29], exec
  15d8: s_waitcnt lgkmcnt(0)
  15dc: v_log_f32_e32 v11, s0
  15e0: v_mul_legacy_f32_e32 v12, 0x3e9a209b, v11            ; 0x3e9a209b=0.30103f
  15e8: v_cmpx_lt_f32_e32 v23, v12
  15ec: s_cbranch_execz 15                                   ; -> L_162c
  15f0: s_buffer_load_dwordx2 s[30:31], s[32:35], 96
  15f8: s_buffer_load_dword s0, s[32:35], 0x6c
  1600: s_waitcnt lgkmcnt(0)
  1604: v_log_f32_e32 v11, s31
  1608: v_mul_legacy_f32_e32 v12, s0, v23
  160c: v_mul_legacy_f32_e64 v14, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  1618: v_log_f32_e32 v13, s30
  161c: v_fmac_f32_e32 v12, 0x3e9a209b, v11                  ; 0x3e9a209b=0.30103f
  1624: v_fmac_f32_e64 v12, -v14, v13
L_162c:
  162c: s_andn2_b64 exec, s[28:29], exec
  1630: s_cbranch_execz 51                                   ; -> L_1700
  1634: s_buffer_load_dword s0, s[32:35], 96
  163c: s_mov_b64 s[30:31], exec
  1640: s_waitcnt lgkmcnt(0)
  1644: v_log_f32_e32 v12, s0
  1648: v_mul_legacy_f32_e32 v13, 0x3e9a209b, v12            ; 0x3e9a209b=0.30103f
  1650: v_cmpx_lt_f32_e32 v23, v13
  1654: s_cbranch_execz 25                                   ; -> L_16bc
  1658: v_sub_f32_e32 v12, v12, v11
  165c: v_sub_f32_e32 v10, v10, v11
  1660: v_mul_legacy_f32_e32 v12, 0x3e9a209b, v12            ; 0x3e9a209b=0.30103f
  1668: v_mul_legacy_f32_e32 v10, 0x4006dc88, v10            ; 0x4006dc88=2.10721f
  1670: v_rcp_f32_e32 v11, v12
  1674: v_mul_legacy_f32_e32 v12, v10, v11
  1678: v_cvt_i32_f32_e32 v12, v12
  167c: v_lshlrev_b32_e32 v13, 2, v12
  1680: v_cvt_f32_i32_e32 v16, v12
  1684: buffer_load_dwordx3 v[20:22], v13, s[32:35], 0 offen offset:40
  168c: v_fma_f32 v10, v10, v11, -v16
  1694: v_mul_legacy_f32_e32 v14, v10, v10
  1698: s_waitcnt vmcnt(0)
  169c: v_mul_legacy_f32_e32 v12, 0.5, v20
  16a0: v_mad_legacy_f32 v11, v20, 0.5, -v21
  16a8: v_sub_f32_e32 v13, v21, v20
  16ac: v_fmac_f32_e32 v12, 0.5, v21
  16b0: v_fmac_f32_e32 v11, 0.5, v22
  16b4: v_fmac_f32_e32 v12, v10, v13
  16b8: v_fmac_f32_e32 v12, v14, v11
L_16bc:
  16bc: s_andn2_b64 exec, s[30:31], exec
  16c0: s_cbranch_execz 15                                   ; -> L_1700
  16c4: s_buffer_load_dwordx2 s[40:41], s[32:35], 96
  16cc: s_buffer_load_dword s0, s[32:35], 0x6c
  16d4: s_waitcnt lgkmcnt(0)
  16d8: v_log_f32_e32 v10, s41
  16dc: v_mul_legacy_f32_e32 v12, s0, v23
  16e0: v_mul_legacy_f32_e64 v13, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  16ec: v_log_f32_e32 v11, s40
  16f0: v_fmac_f32_e32 v12, 0x3e9a209b, v10                  ; 0x3e9a209b=0.30103f
  16f8: v_fmac_f32_e64 v12, -v13, v11
L_1700:
  1700: s_mov_b64 exec, s[6:7]
L_1704:
  1704: s_andn2_b64 exec, s[4:5], exec
  1708: s_cbranch_execz 77                                   ; -> L_1840
  170c: s_buffer_load_dword s0, s[32:35], 88
  1714: s_mov_b64 s[6:7], exec
  1718: s_waitcnt lgkmcnt(0)
  171c: v_log_f32_e32 v11, s0
  1720: v_mul_legacy_f32_e32 v12, 0x3e9a209b, v11            ; 0x3e9a209b=0.30103f
  1728: v_cmpx_lt_f32_e32 v23, v12
  172c: s_cbranch_execz 15                                   ; -> L_176c
  1730: s_buffer_load_dwordx2 s[28:29], s[32:35], 96
  1738: s_buffer_load_dword s0, s[32:35], 0x6c
  1740: s_waitcnt lgkmcnt(0)
  1744: v_log_f32_e32 v10, s29
  1748: v_mul_legacy_f32_e32 v12, s0, v23
  174c: v_mul_legacy_f32_e64 v13, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  1758: v_log_f32_e32 v11, s28
  175c: v_fmac_f32_e32 v12, 0x3e9a209b, v10                  ; 0x3e9a209b=0.30103f
  1764: v_fmac_f32_e64 v12, -v13, v11
L_176c:
  176c: s_andn2_b64 exec, s[6:7], exec
  1770: s_cbranch_execz 51                                   ; -> L_1840
  1774: s_buffer_load_dword s0, s[32:35], 96
  177c: s_mov_b64 s[28:29], exec
  1780: s_waitcnt lgkmcnt(0)
  1784: v_log_f32_e32 v12, s0
  1788: v_mul_legacy_f32_e32 v13, 0x3e9a209b, v12            ; 0x3e9a209b=0.30103f
  1790: v_cmpx_lt_f32_e32 v23, v13
  1794: s_cbranch_execz 25                                   ; -> L_17fc
  1798: v_sub_f32_e32 v12, v12, v11
  179c: v_sub_f32_e32 v10, v10, v11
  17a0: v_mul_legacy_f32_e32 v12, 0x3e9a209b, v12            ; 0x3e9a209b=0.30103f
  17a8: v_mul_legacy_f32_e32 v10, 0x4006dc88, v10            ; 0x4006dc88=2.10721f
  17b0: v_rcp_f32_e32 v11, v12
  17b4: v_mul_legacy_f32_e32 v12, v10, v11
  17b8: v_cvt_i32_f32_e32 v12, v12
  17bc: v_lshlrev_b32_e32 v13, 2, v12
  17c0: v_cvt_f32_i32_e32 v16, v12
  17c4: buffer_load_dwordx3 v[20:22], v13, s[32:35], 0 offen offset:40
  17cc: v_fma_f32 v10, v10, v11, -v16
  17d4: v_mul_legacy_f32_e32 v14, v10, v10
  17d8: s_waitcnt vmcnt(0)
  17dc: v_mul_legacy_f32_e32 v12, 0.5, v20
  17e0: v_mad_legacy_f32 v11, v20, 0.5, -v21
  17e8: v_sub_f32_e32 v13, v21, v20
  17ec: v_fmac_f32_e32 v12, 0.5, v21
  17f0: v_fmac_f32_e32 v11, 0.5, v22
  17f4: v_fmac_f32_e32 v12, v10, v13
  17f8: v_fmac_f32_e32 v12, v14, v11
L_17fc:
  17fc: s_andn2_b64 exec, s[28:29], exec
  1800: s_cbranch_execz 15                                   ; -> L_1840
  1804: s_buffer_load_dwordx2 s[30:31], s[32:35], 96
  180c: s_buffer_load_dword s0, s[32:35], 0x6c
  1814: s_waitcnt lgkmcnt(0)
  1818: v_log_f32_e32 v10, s31
  181c: v_mul_legacy_f32_e32 v12, s0, v23
  1820: v_mul_legacy_f32_e64 v9, 0x3e9a209b, s0              ; 0x3e9a209b=0.30103f
  182c: v_log_f32_e32 v11, s30
  1830: v_fmac_f32_e32 v12, 0x3e9a209b, v10                  ; 0x3e9a209b=0.30103f
  1838: v_fmac_f32_e64 v12, -v9, v11
L_1840:
  1840: s_mov_b64 exec, s[4:5]
L_1844:
  1844: s_andn2_b64 exec, s[2:3], exec
  1848: s_cbranch_execz 12                                   ; -> L_187c
  184c: s_buffer_load_dword s0, s[32:35], 0x68
  1854: v_log_f32_e32 v10, s1
  1858: s_waitcnt lgkmcnt(0)
  185c: v_mul_legacy_f32_e32 v12, s0, v23
  1860: v_mul_legacy_f32_e64 v11, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  186c: v_fmac_f32_e32 v12, 0x3e9a209b, v10                  ; 0x3e9a209b=0.30103f
  1874: v_fmac_f32_e64 v12, -v11, v5
L_187c:
  187c: s_mov_b64 exec, s[2:3]
  1880: v_cmp_lt_f32_e32 vcc, 0, v2
  1884: s_mov_b64 s[2:3], exec
  1888: v_cndmask_b32_e32 v9, 0x38800000, v2, vcc            ; 0x38800000=6.103516e-05f
  1890: v_log_f32_e32 v11, v9
  1894: v_mul_legacy_f32_e32 v9, 0x40549a78, v12             ; 0x40549a78=3.321928f
  189c: v_exp_f32_e32 v9, v9
  18a0: v_mul_legacy_f32_e32 v23, 0x3e9a209b, v11            ; 0x3e9a209b=0.30103f
  18a8: v_cmpx_gt_f32_e32 v23, v6
  18ac: s_cbranch_execz 0xc5                                 ; -> L_1bc4
  18b0: s_mov_b64 s[4:5], exec
  18b4: v_cmpx_gt_f32_e32 v23, v6
  18b8: s_cbranch_execz 0x72                                 ; -> L_1a84
  18bc: s_buffer_load_dword s0, s[32:35], 88
  18c4: s_mov_b64 s[6:7], exec
  18c8: s_waitcnt lgkmcnt(0)
  18cc: v_log_f32_e32 v6, s0
  18d0: v_mul_legacy_f32_e32 v12, 0x3e9a209b, v6             ; 0x3e9a209b=0.30103f
  18d8: v_cmpx_lt_f32_e32 v23, v12
  18dc: s_cbranch_execz 25                                   ; -> L_1944
  18e0: v_sub_f32_e32 v6, v6, v5
  18e4: v_sub_f32_e32 v5, v11, v5
  18e8: v_mul_legacy_f32_e32 v6, 0x3e9a209b, v6              ; 0x3e9a209b=0.30103f
  18f0: v_mul_legacy_f32_e32 v5, 0x4006dc88, v5              ; 0x4006dc88=2.10721f
  18f8: v_rcp_f32_e32 v15, v6
  18fc: v_mul_legacy_f32_e32 v6, v5, v15
  1900: v_cvt_i32_f32_e32 v6, v6
  1904: v_lshlrev_b32_e32 v12, 2, v6
  1908: v_cvt_f32_i32_e32 v16, v6
  190c: buffer_load_dwordx3 v[12:14], v12, s[32:35], 0 offen
  1914: v_fma_f32 v5, v5, v15, -v16
  191c: s_waitcnt vmcnt(0)
  1920: v_mul_legacy_f32_e32 v6, 0.5, v12
  1924: v_mad_legacy_f32 v15, v12, 0.5, -v13
  192c: v_sub_f32_e32 v12, v13, v12
  1930: v_fmac_f32_e32 v6, 0.5, v13
  1934: v_mul_legacy_f32_e32 v13, v5, v5
  1938: v_fmac_f32_e32 v15, 0.5, v14
  193c: v_fmac_f32_e32 v6, v5, v12
  1940: v_fmac_f32_e32 v6, v13, v15
L_1944:
  1944: s_andn2_b64 exec, s[6:7], exec
  1948: s_cbranch_execz 77                                   ; -> L_1a80
  194c: s_buffer_load_dword s0, s[32:35], 88
  1954: s_mov_b64 s[28:29], exec
  1958: s_waitcnt lgkmcnt(0)
  195c: v_log_f32_e32 v5, s0
  1960: v_mul_legacy_f32_e32 v6, 0x3e9a209b, v5              ; 0x3e9a209b=0.30103f
  1968: v_cmpx_lt_f32_e32 v23, v6
  196c: s_cbranch_execz 15                                   ; -> L_19ac
  1970: s_buffer_load_dwordx2 s[30:31], s[32:35], 96
  1978: s_buffer_load_dword s0, s[32:35], 0x6c
  1980: s_waitcnt lgkmcnt(0)
  1984: v_log_f32_e32 v5, s31
  1988: v_mul_legacy_f32_e32 v6, s0, v23
  198c: v_mul_legacy_f32_e64 v13, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  1998: v_log_f32_e32 v12, s30
  199c: v_fmac_f32_e32 v6, 0x3e9a209b, v5                    ; 0x3e9a209b=0.30103f
  19a4: v_fmac_f32_e64 v6, -v13, v12
L_19ac:
  19ac: s_andn2_b64 exec, s[28:29], exec
  19b0: s_cbranch_execz 51                                   ; -> L_1a80
  19b4: s_buffer_load_dword s0, s[32:35], 96
  19bc: s_mov_b64 s[30:31], exec
  19c0: s_waitcnt lgkmcnt(0)
  19c4: v_log_f32_e32 v6, s0
  19c8: v_mul_legacy_f32_e32 v12, 0x3e9a209b, v6             ; 0x3e9a209b=0.30103f
  19d0: v_cmpx_lt_f32_e32 v23, v12
  19d4: s_cbranch_execz 25                                   ; -> L_1a3c
  19d8: v_sub_f32_e32 v6, v6, v5
  19dc: v_sub_f32_e32 v5, v11, v5
  19e0: v_mul_legacy_f32_e32 v6, 0x3e9a209b, v6              ; 0x3e9a209b=0.30103f
  19e8: v_mul_legacy_f32_e32 v5, 0x4006dc88, v5              ; 0x4006dc88=2.10721f
  19f0: v_rcp_f32_e32 v14, v6
  19f4: v_mul_legacy_f32_e32 v6, v5, v14
  19f8: v_cvt_i32_f32_e32 v6, v6
  19fc: v_lshlrev_b32_e32 v11, 2, v6
  1a00: v_cvt_f32_i32_e32 v15, v6
  1a04: buffer_load_dwordx3 v[11:13], v11, s[32:35], 0 offen offset:40
  1a0c: v_fma_f32 v5, v5, v14, -v15
  1a14: s_waitcnt vmcnt(0)
  1a18: v_mul_legacy_f32_e32 v6, 0.5, v11
  1a1c: v_mad_legacy_f32 v15, v11, 0.5, -v12
  1a24: v_sub_f32_e32 v11, v12, v11
  1a28: v_fmac_f32_e32 v6, 0.5, v12
  1a2c: v_mul_legacy_f32_e32 v12, v5, v5
  1a30: v_fmac_f32_e32 v15, 0.5, v13
  1a34: v_fmac_f32_e32 v6, v5, v11
  1a38: v_fmac_f32_e32 v6, v12, v15
L_1a3c:
  1a3c: s_andn2_b64 exec, s[30:31], exec
  1a40: s_cbranch_execz 15                                   ; -> L_1a80
  1a44: s_buffer_load_dwordx2 s[40:41], s[32:35], 96
  1a4c: s_buffer_load_dword s0, s[32:35], 0x6c
  1a54: s_waitcnt lgkmcnt(0)
  1a58: v_log_f32_e32 v5, s41
  1a5c: v_mul_legacy_f32_e32 v6, s0, v23
  1a60: v_mul_legacy_f32_e64 v12, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  1a6c: v_log_f32_e32 v11, s40
  1a70: v_fmac_f32_e32 v6, 0x3e9a209b, v5                    ; 0x3e9a209b=0.30103f
  1a78: v_fmac_f32_e64 v6, -v12, v11
L_1a80:
  1a80: s_mov_b64 exec, s[6:7]
L_1a84:
  1a84: s_andn2_b64 exec, s[4:5], exec
  1a88: s_cbranch_execz 77                                   ; -> L_1bc0
  1a8c: s_buffer_load_dword s0, s[32:35], 88
  1a94: s_mov_b64 s[6:7], exec
  1a98: s_waitcnt lgkmcnt(0)
  1a9c: v_log_f32_e32 v5, s0
  1aa0: v_mul_legacy_f32_e32 v6, 0x3e9a209b, v5              ; 0x3e9a209b=0.30103f
  1aa8: v_cmpx_lt_f32_e32 v23, v6
  1aac: s_cbranch_execz 15                                   ; -> L_1aec
  1ab0: s_buffer_load_dwordx2 s[28:29], s[32:35], 96
  1ab8: s_buffer_load_dword s0, s[32:35], 0x6c
  1ac0: s_waitcnt lgkmcnt(0)
  1ac4: v_log_f32_e32 v5, s29
  1ac8: v_mul_legacy_f32_e32 v6, s0, v23
  1acc: v_mul_legacy_f32_e64 v12, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  1ad8: v_log_f32_e32 v11, s28
  1adc: v_fmac_f32_e32 v6, 0x3e9a209b, v5                    ; 0x3e9a209b=0.30103f
  1ae4: v_fmac_f32_e64 v6, -v12, v11
L_1aec:
  1aec: s_andn2_b64 exec, s[6:7], exec
  1af0: s_cbranch_execz 51                                   ; -> L_1bc0
  1af4: s_buffer_load_dword s0, s[32:35], 96
  1afc: s_mov_b64 s[28:29], exec
  1b00: s_waitcnt lgkmcnt(0)
  1b04: v_log_f32_e32 v6, s0
  1b08: v_mul_legacy_f32_e32 v12, 0x3e9a209b, v6             ; 0x3e9a209b=0.30103f
  1b10: v_cmpx_lt_f32_e32 v23, v12
  1b14: s_cbranch_execz 25                                   ; -> L_1b7c
  1b18: v_sub_f32_e32 v6, v6, v5
  1b1c: v_sub_f32_e32 v5, v11, v5
  1b20: v_mul_legacy_f32_e32 v6, 0x3e9a209b, v6              ; 0x3e9a209b=0.30103f
  1b28: v_mul_legacy_f32_e32 v5, 0x4006dc88, v5              ; 0x4006dc88=2.10721f
  1b30: v_rcp_f32_e32 v14, v6
  1b34: v_mul_legacy_f32_e32 v6, v5, v14
  1b38: v_cvt_i32_f32_e32 v6, v6
  1b3c: v_lshlrev_b32_e32 v11, 2, v6
  1b40: v_cvt_f32_i32_e32 v15, v6
  1b44: buffer_load_dwordx3 v[11:13], v11, s[32:35], 0 offen offset:40
  1b4c: v_fma_f32 v5, v5, v14, -v15
  1b54: s_waitcnt vmcnt(0)
  1b58: v_mul_legacy_f32_e32 v6, 0.5, v11
  1b5c: v_mad_legacy_f32 v15, v11, 0.5, -v12
  1b64: v_sub_f32_e32 v11, v12, v11
  1b68: v_fmac_f32_e32 v6, 0.5, v12
  1b6c: v_mul_legacy_f32_e32 v12, v5, v5
  1b70: v_fmac_f32_e32 v15, 0.5, v13
  1b74: v_fmac_f32_e32 v6, v5, v11
  1b78: v_fmac_f32_e32 v6, v12, v15
L_1b7c:
  1b7c: s_andn2_b64 exec, s[28:29], exec
  1b80: s_cbranch_execz 15                                   ; -> L_1bc0
  1b84: s_buffer_load_dwordx2 s[30:31], s[32:35], 96
  1b8c: s_buffer_load_dword s0, s[32:35], 0x6c
  1b94: s_waitcnt lgkmcnt(0)
  1b98: v_log_f32_e32 v5, s31
  1b9c: v_mul_legacy_f32_e32 v6, s0, v23
  1ba0: v_mul_legacy_f32_e64 v1, 0x3e9a209b, s0              ; 0x3e9a209b=0.30103f
  1bac: v_log_f32_e32 v11, s30
  1bb0: v_fmac_f32_e32 v6, 0x3e9a209b, v5                    ; 0x3e9a209b=0.30103f
  1bb8: v_fmac_f32_e64 v6, -v1, v11
L_1bc0:
  1bc0: s_mov_b64 exec, s[4:5]
L_1bc4:
  1bc4: s_andn2_b64 exec, s[2:3], exec
  1bc8: s_cbranch_execz 12                                   ; -> L_1bfc
  1bcc: s_buffer_load_dword s0, s[32:35], 0x68
  1bd4: v_log_f32_e32 v11, s1
  1bd8: s_waitcnt lgkmcnt(0)
  1bdc: v_mul_legacy_f32_e32 v6, s0, v23
  1be0: v_mul_legacy_f32_e64 v15, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  1bec: v_fmac_f32_e32 v6, 0x3e9a209b, v11                   ; 0x3e9a209b=0.30103f
  1bf4: v_fmac_f32_e64 v6, -v15, v5
L_1bfc:
  1bfc: s_mov_b64 exec, s[2:3]
  1c00: v_mul_legacy_f32_e32 v5, 0x40549a78, v6              ; 0x40549a78=3.321928f
  1c08: s_buffer_load_dword s0, s[32:35], 0x11c
  1c10: v_fma_f32 v11, v7, v4, -v8
  1c18: v_fma_f32 v3, v7, v3, -v9
  1c20: v_exp_f32_e32 v5, v5
  1c24: v_fma_f32 v2, v7, v2, -v5
  1c2c: s_waitcnt lgkmcnt(0)
  1c30: v_fmac_f32_e32 v5, s0, v2
  1c34: v_fmac_f32_e32 v9, s0, v3
  1c38: v_fmac_f32_e32 v8, s0, v11
  1c3c: v_max_f32_e32 v5, s10, v5
  1c40: v_max_f32_e32 v1, s10, v9
  1c44: v_max_f32_e32 v3, s10, v8
  1c48: s_branch 0x2a7                                       ; -> L_26e8
L_1c4c:
  1c4c: s_buffer_load_dwordx2 s[0:1], s[32:35], 80
  1c54: v_cmp_lt_f32_e32 vcc, 0, v4
  1c58: s_mov_b64 s[2:3], exec
  1c5c: v_cndmask_b32_e32 v4, 0x38800000, v4, vcc            ; 0x38800000=6.103516e-05f
  1c64: v_log_f32_e32 v7, v4
  1c68: s_waitcnt lgkmcnt(0)
  1c6c: v_log_f32_e32 v17, s0
  1c70: v_mul_legacy_f32_e32 v23, 0x3e9a209b, v7             ; 0x3e9a209b=0.30103f
  1c78: v_mul_legacy_f32_e32 v5, 0x3e9a209b, v17             ; 0x3e9a209b=0.30103f
  1c80: v_cmpx_gt_f32_e32 v23, v5
  1c84: s_cbranch_execz 0xc5                                 ; -> L_1f9c
  1c88: s_mov_b64 s[4:5], exec
  1c8c: v_cmpx_gt_f32_e32 v23, v5
  1c90: s_cbranch_execz 0x72                                 ; -> L_1e5c
  1c94: s_buffer_load_dword s0, s[32:35], 88
  1c9c: s_mov_b64 s[6:7], exec
  1ca0: s_waitcnt lgkmcnt(0)
  1ca4: v_log_f32_e32 v8, s0
  1ca8: v_mul_legacy_f32_e32 v9, 0x3e9a209b, v8              ; 0x3e9a209b=0.30103f
  1cb0: v_cmpx_lt_f32_e32 v23, v9
  1cb4: s_cbranch_execz 25                                   ; -> L_1d1c
  1cb8: v_sub_f32_e32 v8, v8, v17
  1cbc: v_sub_f32_e32 v9, v7, v17
  1cc0: v_mul_legacy_f32_e32 v8, 0x3e9a209b, v8              ; 0x3e9a209b=0.30103f
  1cc8: v_mul_legacy_f32_e32 v13, 0x4006dc88, v9             ; 0x4006dc88=2.10721f
  1cd0: v_rcp_f32_e32 v12, v8
  1cd4: v_mul_legacy_f32_e32 v8, v13, v12
  1cd8: v_cvt_i32_f32_e32 v8, v8
  1cdc: v_lshlrev_b32_e32 v9, 2, v8
  1ce0: v_cvt_f32_i32_e32 v14, v8
  1ce4: buffer_load_dwordx3 v[9:11], v9, s[32:35], 0 offen
  1cec: v_fma_f32 v15, v13, v12, -v14
  1cf4: s_waitcnt vmcnt(0)
  1cf8: v_mul_legacy_f32_e32 v8, 0.5, v9
  1cfc: v_mad_legacy_f32 v13, v9, 0.5, -v10
  1d04: v_sub_f32_e32 v9, v10, v9
  1d08: v_fmac_f32_e32 v8, 0.5, v10
  1d0c: v_mul_legacy_f32_e32 v10, v15, v15
  1d10: v_fmac_f32_e32 v13, 0.5, v11
  1d14: v_fmac_f32_e32 v8, v15, v9
  1d18: v_fmac_f32_e32 v8, v10, v13
L_1d1c:
  1d1c: s_andn2_b64 exec, s[6:7], exec
  1d20: s_cbranch_execz 77                                   ; -> L_1e58
  1d24: s_buffer_load_dword s0, s[32:35], 88
  1d2c: s_mov_b64 s[28:29], exec
  1d30: s_waitcnt lgkmcnt(0)
  1d34: v_log_f32_e32 v8, s0
  1d38: v_mul_legacy_f32_e32 v9, 0x3e9a209b, v8              ; 0x3e9a209b=0.30103f
  1d40: v_cmpx_lt_f32_e32 v23, v9
  1d44: s_cbranch_execz 15                                   ; -> L_1d84
  1d48: s_buffer_load_dwordx2 s[30:31], s[32:35], 96
  1d50: s_buffer_load_dword s0, s[32:35], 0x6c
  1d58: s_waitcnt lgkmcnt(0)
  1d5c: v_log_f32_e32 v9, s31
  1d60: v_mul_legacy_f32_e32 v8, s0, v23
  1d64: v_mul_legacy_f32_e64 v11, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  1d70: v_log_f32_e32 v10, s30
  1d74: v_fmac_f32_e32 v8, 0x3e9a209b, v9                    ; 0x3e9a209b=0.30103f
  1d7c: v_fmac_f32_e64 v8, -v11, v10
L_1d84:
  1d84: s_andn2_b64 exec, s[28:29], exec
  1d88: s_cbranch_execz 51                                   ; -> L_1e58
  1d8c: s_buffer_load_dword s0, s[32:35], 96
  1d94: s_mov_b64 s[30:31], exec
  1d98: s_waitcnt lgkmcnt(0)
  1d9c: v_log_f32_e32 v9, s0
  1da0: v_mul_legacy_f32_e32 v10, 0x3e9a209b, v9             ; 0x3e9a209b=0.30103f
  1da8: v_cmpx_lt_f32_e32 v23, v10
  1dac: s_cbranch_execz 25                                   ; -> L_1e14
  1db0: v_sub_f32_e32 v9, v9, v8
  1db4: v_sub_f32_e32 v7, v7, v8
  1db8: v_mul_legacy_f32_e32 v9, 0x3e9a209b, v9              ; 0x3e9a209b=0.30103f
  1dc0: v_mul_legacy_f32_e32 v7, 0x4006dc88, v7              ; 0x4006dc88=2.10721f
  1dc8: v_rcp_f32_e32 v12, v9
  1dcc: v_mul_legacy_f32_e32 v8, v7, v12
  1dd0: v_cvt_i32_f32_e32 v8, v8
  1dd4: v_lshlrev_b32_e32 v9, 2, v8
  1dd8: v_cvt_f32_i32_e32 v13, v8
  1ddc: buffer_load_dwordx3 v[9:11], v9, s[32:35], 0 offen offset:40
  1de4: v_fma_f32 v7, v7, v12, -v13
  1dec: s_waitcnt vmcnt(0)
  1df0: v_mul_legacy_f32_e32 v8, 0.5, v9
  1df4: v_mad_legacy_f32 v1, v9, 0.5, -v10
  1dfc: v_sub_f32_e32 v9, v10, v9
  1e00: v_fmac_f32_e32 v8, 0.5, v10
  1e04: v_mul_legacy_f32_e32 v10, v7, v7
  1e08: v_fmac_f32_e32 v1, 0.5, v11
  1e0c: v_fmac_f32_e32 v8, v7, v9
  1e10: v_fmac_f32_e32 v8, v10, v1
L_1e14:
  1e14: s_andn2_b64 exec, s[30:31], exec
  1e18: s_cbranch_execz 15                                   ; -> L_1e58
  1e1c: s_buffer_load_dwordx2 s[40:41], s[32:35], 96
  1e24: s_buffer_load_dword s0, s[32:35], 0x6c
  1e2c: s_waitcnt lgkmcnt(0)
  1e30: v_log_f32_e32 v7, s41
  1e34: v_mul_legacy_f32_e32 v8, s0, v23
  1e38: v_mul_legacy_f32_e64 v10, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  1e44: v_log_f32_e32 v9, s40
  1e48: v_fmac_f32_e32 v8, 0x3e9a209b, v7                    ; 0x3e9a209b=0.30103f
  1e50: v_fmac_f32_e64 v8, -v10, v9
L_1e58:
  1e58: s_mov_b64 exec, s[6:7]
L_1e5c:
  1e5c: s_andn2_b64 exec, s[4:5], exec
  1e60: s_cbranch_execz 77                                   ; -> L_1f98
  1e64: s_buffer_load_dword s0, s[32:35], 88
  1e6c: s_mov_b64 s[6:7], exec
  1e70: s_waitcnt lgkmcnt(0)
  1e74: v_log_f32_e32 v8, s0
  1e78: v_mul_legacy_f32_e32 v9, 0x3e9a209b, v8              ; 0x3e9a209b=0.30103f
  1e80: v_cmpx_lt_f32_e32 v23, v9
  1e84: s_cbranch_execz 15                                   ; -> L_1ec4
  1e88: s_buffer_load_dwordx2 s[28:29], s[32:35], 96
  1e90: s_buffer_load_dword s0, s[32:35], 0x6c
  1e98: s_waitcnt lgkmcnt(0)
  1e9c: v_log_f32_e32 v7, s29
  1ea0: v_mul_legacy_f32_e32 v8, s0, v23
  1ea4: v_mul_legacy_f32_e64 v10, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  1eb0: v_log_f32_e32 v9, s28
  1eb4: v_fmac_f32_e32 v8, 0x3e9a209b, v7                    ; 0x3e9a209b=0.30103f
  1ebc: v_fmac_f32_e64 v8, -v10, v9
L_1ec4:
  1ec4: s_andn2_b64 exec, s[6:7], exec
  1ec8: s_cbranch_execz 51                                   ; -> L_1f98
  1ecc: s_buffer_load_dword s0, s[32:35], 96
  1ed4: s_mov_b64 s[28:29], exec
  1ed8: s_waitcnt lgkmcnt(0)
  1edc: v_log_f32_e32 v9, s0
  1ee0: v_mul_legacy_f32_e32 v10, 0x3e9a209b, v9             ; 0x3e9a209b=0.30103f
  1ee8: v_cmpx_lt_f32_e32 v23, v10
  1eec: s_cbranch_execz 25                                   ; -> L_1f54
  1ef0: v_sub_f32_e32 v9, v9, v8
  1ef4: v_sub_f32_e32 v7, v7, v8
  1ef8: v_mul_legacy_f32_e32 v9, 0x3e9a209b, v9              ; 0x3e9a209b=0.30103f
  1f00: v_mul_legacy_f32_e32 v7, 0x4006dc88, v7              ; 0x4006dc88=2.10721f
  1f08: v_rcp_f32_e32 v12, v9
  1f0c: v_mul_legacy_f32_e32 v8, v7, v12
  1f10: v_cvt_i32_f32_e32 v8, v8
  1f14: v_lshlrev_b32_e32 v9, 2, v8
  1f18: v_cvt_f32_i32_e32 v13, v8
  1f1c: buffer_load_dwordx3 v[9:11], v9, s[32:35], 0 offen offset:40
  1f24: v_fma_f32 v7, v7, v12, -v13
  1f2c: s_waitcnt vmcnt(0)
  1f30: v_mul_legacy_f32_e32 v8, 0.5, v9
  1f34: v_mad_legacy_f32 v1, v9, 0.5, -v10
  1f3c: v_sub_f32_e32 v9, v10, v9
  1f40: v_fmac_f32_e32 v8, 0.5, v10
  1f44: v_mul_legacy_f32_e32 v10, v7, v7
  1f48: v_fmac_f32_e32 v1, 0.5, v11
  1f4c: v_fmac_f32_e32 v8, v7, v9
  1f50: v_fmac_f32_e32 v8, v10, v1
L_1f54:
  1f54: s_andn2_b64 exec, s[28:29], exec
  1f58: s_cbranch_execz 15                                   ; -> L_1f98
  1f5c: s_buffer_load_dwordx2 s[30:31], s[32:35], 96
  1f64: s_buffer_load_dword s0, s[32:35], 0x6c
  1f6c: s_waitcnt lgkmcnt(0)
  1f70: v_log_f32_e32 v7, s31
  1f74: v_mul_legacy_f32_e32 v8, s0, v23
  1f78: v_mul_legacy_f32_e64 v6, 0x3e9a209b, s0              ; 0x3e9a209b=0.30103f
  1f84: v_log_f32_e32 v9, s30
  1f88: v_fmac_f32_e32 v8, 0x3e9a209b, v7                    ; 0x3e9a209b=0.30103f
  1f90: v_fmac_f32_e64 v8, -v6, v9
L_1f98:
  1f98: s_mov_b64 exec, s[4:5]
L_1f9c:
  1f9c: s_andn2_b64 exec, s[2:3], exec
  1fa0: s_cbranch_execz 12                                   ; -> L_1fd4
  1fa4: s_buffer_load_dword s0, s[32:35], 0x68
  1fac: v_log_f32_e32 v7, s1
  1fb0: s_waitcnt lgkmcnt(0)
  1fb4: v_mul_legacy_f32_e32 v8, s0, v23
  1fb8: v_mul_legacy_f32_e64 v6, 0x3e9a209b, s0              ; 0x3e9a209b=0.30103f
  1fc4: v_fmac_f32_e32 v8, 0x3e9a209b, v7                    ; 0x3e9a209b=0.30103f
  1fcc: v_fmac_f32_e64 v8, -v6, v17
L_1fd4:
  1fd4: s_mov_b64 exec, s[2:3]
  1fd8: v_cmp_lt_f32_e32 vcc, 0, v3
  1fdc: s_mov_b64 s[2:3], exec
  1fe0: v_cndmask_b32_e32 v3, 0x38800000, v3, vcc            ; 0x38800000=6.103516e-05f
  1fe8: v_log_f32_e32 v7, v3
  1fec: v_mul_legacy_f32_e32 v3, 0x40549a78, v8              ; 0x40549a78=3.321928f
  1ff4: v_exp_f32_e32 v3, v3
  1ff8: v_mul_legacy_f32_e32 v23, 0x3e9a209b, v7             ; 0x3e9a209b=0.30103f
  2000: v_cmpx_gt_f32_e32 v23, v5
  2004: s_cbranch_execz 0xc5                                 ; -> L_231c
  2008: s_mov_b64 s[4:5], exec
  200c: v_cmpx_gt_f32_e32 v23, v5
  2010: s_cbranch_execz 0x72                                 ; -> L_21dc
  2014: s_buffer_load_dword s0, s[32:35], 88
  201c: s_mov_b64 s[6:7], exec
  2020: s_waitcnt lgkmcnt(0)
  2024: v_log_f32_e32 v8, s0
  2028: v_mul_legacy_f32_e32 v9, 0x3e9a209b, v8              ; 0x3e9a209b=0.30103f
  2030: v_cmpx_lt_f32_e32 v23, v9
  2034: s_cbranch_execz 25                                   ; -> L_209c
  2038: v_sub_f32_e32 v8, v8, v17
  203c: v_sub_f32_e32 v9, v7, v17
  2040: v_mul_legacy_f32_e32 v8, 0x3e9a209b, v8              ; 0x3e9a209b=0.30103f
  2048: v_mul_legacy_f32_e32 v13, 0x4006dc88, v9             ; 0x4006dc88=2.10721f
  2050: v_rcp_f32_e32 v12, v8
  2054: v_mul_legacy_f32_e32 v8, v13, v12
  2058: v_cvt_i32_f32_e32 v8, v8
  205c: v_lshlrev_b32_e32 v9, 2, v8
  2060: v_cvt_f32_i32_e32 v14, v8
  2064: buffer_load_dwordx3 v[9:11], v9, s[32:35], 0 offen
  206c: v_fma_f32 v15, v13, v12, -v14
  2074: s_waitcnt vmcnt(0)
  2078: v_mul_legacy_f32_e32 v8, 0.5, v9
  207c: v_mad_legacy_f32 v13, v9, 0.5, -v10
  2084: v_sub_f32_e32 v9, v10, v9
  2088: v_fmac_f32_e32 v8, 0.5, v10
  208c: v_mul_legacy_f32_e32 v10, v15, v15
  2090: v_fmac_f32_e32 v13, 0.5, v11
  2094: v_fmac_f32_e32 v8, v15, v9
  2098: v_fmac_f32_e32 v8, v10, v13
L_209c:
  209c: s_andn2_b64 exec, s[6:7], exec
  20a0: s_cbranch_execz 77                                   ; -> L_21d8
  20a4: s_buffer_load_dword s0, s[32:35], 88
  20ac: s_mov_b64 s[28:29], exec
  20b0: s_waitcnt lgkmcnt(0)
  20b4: v_log_f32_e32 v8, s0
  20b8: v_mul_legacy_f32_e32 v9, 0x3e9a209b, v8              ; 0x3e9a209b=0.30103f
  20c0: v_cmpx_lt_f32_e32 v23, v9
  20c4: s_cbranch_execz 15                                   ; -> L_2104
  20c8: s_buffer_load_dwordx2 s[30:31], s[32:35], 96
  20d0: s_buffer_load_dword s0, s[32:35], 0x6c
  20d8: s_waitcnt lgkmcnt(0)
  20dc: v_log_f32_e32 v9, s31
  20e0: v_mul_legacy_f32_e32 v8, s0, v23
  20e4: v_mul_legacy_f32_e64 v11, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  20f0: v_log_f32_e32 v10, s30
  20f4: v_fmac_f32_e32 v8, 0x3e9a209b, v9                    ; 0x3e9a209b=0.30103f
  20fc: v_fmac_f32_e64 v8, -v11, v10
L_2104:
  2104: s_andn2_b64 exec, s[28:29], exec
  2108: s_cbranch_execz 51                                   ; -> L_21d8
  210c: s_buffer_load_dword s0, s[32:35], 96
  2114: s_mov_b64 s[30:31], exec
  2118: s_waitcnt lgkmcnt(0)
  211c: v_log_f32_e32 v9, s0
  2120: v_mul_legacy_f32_e32 v10, 0x3e9a209b, v9             ; 0x3e9a209b=0.30103f
  2128: v_cmpx_lt_f32_e32 v23, v10
  212c: s_cbranch_execz 25                                   ; -> L_2194
  2130: v_sub_f32_e32 v9, v9, v8
  2134: v_sub_f32_e32 v7, v7, v8
  2138: v_mul_legacy_f32_e32 v9, 0x3e9a209b, v9              ; 0x3e9a209b=0.30103f
  2140: v_mul_legacy_f32_e32 v7, 0x4006dc88, v7              ; 0x4006dc88=2.10721f
  2148: v_rcp_f32_e32 v12, v9
  214c: v_mul_legacy_f32_e32 v8, v7, v12
  2150: v_cvt_i32_f32_e32 v8, v8
  2154: v_lshlrev_b32_e32 v9, 2, v8
  2158: v_cvt_f32_i32_e32 v13, v8
  215c: buffer_load_dwordx3 v[9:11], v9, s[32:35], 0 offen offset:40
  2164: v_fma_f32 v7, v7, v12, -v13
  216c: s_waitcnt vmcnt(0)
  2170: v_mul_legacy_f32_e32 v8, 0.5, v9
  2174: v_mad_legacy_f32 v1, v9, 0.5, -v10
  217c: v_sub_f32_e32 v9, v10, v9
  2180: v_fmac_f32_e32 v8, 0.5, v10
  2184: v_mul_legacy_f32_e32 v10, v7, v7
  2188: v_fmac_f32_e32 v1, 0.5, v11
  218c: v_fmac_f32_e32 v8, v7, v9
  2190: v_fmac_f32_e32 v8, v10, v1
L_2194:
  2194: s_andn2_b64 exec, s[30:31], exec
  2198: s_cbranch_execz 15                                   ; -> L_21d8
  219c: s_buffer_load_dwordx2 s[40:41], s[32:35], 96
  21a4: s_buffer_load_dword s0, s[32:35], 0x6c
  21ac: s_waitcnt lgkmcnt(0)
  21b0: v_log_f32_e32 v7, s41
  21b4: v_mul_legacy_f32_e32 v8, s0, v23
  21b8: v_mul_legacy_f32_e64 v10, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  21c4: v_log_f32_e32 v9, s40
  21c8: v_fmac_f32_e32 v8, 0x3e9a209b, v7                    ; 0x3e9a209b=0.30103f
  21d0: v_fmac_f32_e64 v8, -v10, v9
L_21d8:
  21d8: s_mov_b64 exec, s[6:7]
L_21dc:
  21dc: s_andn2_b64 exec, s[4:5], exec
  21e0: s_cbranch_execz 77                                   ; -> L_2318
  21e4: s_buffer_load_dword s0, s[32:35], 88
  21ec: s_mov_b64 s[6:7], exec
  21f0: s_waitcnt lgkmcnt(0)
  21f4: v_log_f32_e32 v8, s0
  21f8: v_mul_legacy_f32_e32 v9, 0x3e9a209b, v8              ; 0x3e9a209b=0.30103f
  2200: v_cmpx_lt_f32_e32 v23, v9
  2204: s_cbranch_execz 15                                   ; -> L_2244
  2208: s_buffer_load_dwordx2 s[28:29], s[32:35], 96
  2210: s_buffer_load_dword s0, s[32:35], 0x6c
  2218: s_waitcnt lgkmcnt(0)
  221c: v_log_f32_e32 v7, s29
  2220: v_mul_legacy_f32_e32 v8, s0, v23
  2224: v_mul_legacy_f32_e64 v10, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  2230: v_log_f32_e32 v9, s28
  2234: v_fmac_f32_e32 v8, 0x3e9a209b, v7                    ; 0x3e9a209b=0.30103f
  223c: v_fmac_f32_e64 v8, -v10, v9
L_2244:
  2244: s_andn2_b64 exec, s[6:7], exec
  2248: s_cbranch_execz 51                                   ; -> L_2318
  224c: s_buffer_load_dword s0, s[32:35], 96
  2254: s_mov_b64 s[28:29], exec
  2258: s_waitcnt lgkmcnt(0)
  225c: v_log_f32_e32 v9, s0
  2260: v_mul_legacy_f32_e32 v10, 0x3e9a209b, v9             ; 0x3e9a209b=0.30103f
  2268: v_cmpx_lt_f32_e32 v23, v10
  226c: s_cbranch_execz 25                                   ; -> L_22d4
  2270: v_sub_f32_e32 v9, v9, v8
  2274: v_sub_f32_e32 v7, v7, v8
  2278: v_mul_legacy_f32_e32 v9, 0x3e9a209b, v9              ; 0x3e9a209b=0.30103f
  2280: v_mul_legacy_f32_e32 v7, 0x4006dc88, v7              ; 0x4006dc88=2.10721f
  2288: v_rcp_f32_e32 v12, v9
  228c: v_mul_legacy_f32_e32 v8, v7, v12
  2290: v_cvt_i32_f32_e32 v8, v8
  2294: v_lshlrev_b32_e32 v9, 2, v8
  2298: v_cvt_f32_i32_e32 v13, v8
  229c: buffer_load_dwordx3 v[9:11], v9, s[32:35], 0 offen offset:40
  22a4: v_fma_f32 v7, v7, v12, -v13
  22ac: s_waitcnt vmcnt(0)
  22b0: v_mul_legacy_f32_e32 v8, 0.5, v9
  22b4: v_mad_legacy_f32 v1, v9, 0.5, -v10
  22bc: v_sub_f32_e32 v9, v10, v9
  22c0: v_fmac_f32_e32 v8, 0.5, v10
  22c4: v_mul_legacy_f32_e32 v10, v7, v7
  22c8: v_fmac_f32_e32 v1, 0.5, v11
  22cc: v_fmac_f32_e32 v8, v7, v9
  22d0: v_fmac_f32_e32 v8, v10, v1
L_22d4:
  22d4: s_andn2_b64 exec, s[28:29], exec
  22d8: s_cbranch_execz 15                                   ; -> L_2318
  22dc: s_buffer_load_dwordx2 s[30:31], s[32:35], 96
  22e4: s_buffer_load_dword s0, s[32:35], 0x6c
  22ec: s_waitcnt lgkmcnt(0)
  22f0: v_log_f32_e32 v7, s31
  22f4: v_mul_legacy_f32_e32 v8, s0, v23
  22f8: v_mul_legacy_f32_e64 v6, 0x3e9a209b, s0              ; 0x3e9a209b=0.30103f
  2304: v_log_f32_e32 v9, s30
  2308: v_fmac_f32_e32 v8, 0x3e9a209b, v7                    ; 0x3e9a209b=0.30103f
  2310: v_fmac_f32_e64 v8, -v6, v9
L_2318:
  2318: s_mov_b64 exec, s[4:5]
L_231c:
  231c: s_andn2_b64 exec, s[2:3], exec
  2320: s_cbranch_execz 12                                   ; -> L_2354
  2324: s_buffer_load_dword s0, s[32:35], 0x68
  232c: v_log_f32_e32 v7, s1
  2330: s_waitcnt lgkmcnt(0)
  2334: v_mul_legacy_f32_e32 v8, s0, v23
  2338: v_mul_legacy_f32_e64 v6, 0x3e9a209b, s0              ; 0x3e9a209b=0.30103f
  2344: v_fmac_f32_e32 v8, 0x3e9a209b, v7                    ; 0x3e9a209b=0.30103f
  234c: v_fmac_f32_e64 v8, -v6, v17
L_2354:
  2354: s_mov_b64 exec, s[2:3]
  2358: v_cmp_lt_f32_e32 vcc, 0, v2
  235c: s_mov_b64 s[2:3], exec
  2360: v_cndmask_b32_e32 v2, 0x38800000, v2, vcc            ; 0x38800000=6.103516e-05f
  2368: v_log_f32_e32 v7, v2
  236c: v_mul_legacy_f32_e32 v2, 0x40549a78, v8              ; 0x40549a78=3.321928f
  2374: v_exp_f32_e32 v1, v2
  2378: v_mul_legacy_f32_e32 v6, 0x3e9a209b, v7              ; 0x3e9a209b=0.30103f
  2380: v_cmpx_gt_f32_e32 v6, v5
  2384: s_cbranch_execz 0xc5                                 ; -> L_269c
  2388: s_mov_b64 s[4:5], exec
  238c: v_cmpx_gt_f32_e32 v6, v5
  2390: s_cbranch_execz 0x72                                 ; -> L_255c
  2394: s_buffer_load_dword s0, s[32:35], 88
  239c: s_mov_b64 s[6:7], exec
  23a0: s_waitcnt lgkmcnt(0)
  23a4: v_log_f32_e32 v11, s0
  23a8: v_mul_legacy_f32_e32 v8, 0x3e9a209b, v11             ; 0x3e9a209b=0.30103f
  23b0: v_cmpx_lt_f32_e32 v6, v8
  23b4: s_cbranch_execz 25                                   ; -> L_241c
  23b8: v_sub_f32_e32 v5, v11, v17
  23bc: v_sub_f32_e32 v4, v7, v17
  23c0: v_mul_legacy_f32_e32 v5, 0x3e9a209b, v5              ; 0x3e9a209b=0.30103f
  23c8: v_mul_legacy_f32_e32 v14, 0x4006dc88, v4             ; 0x4006dc88=2.10721f
  23d0: v_rcp_f32_e32 v11, v5
  23d4: v_mul_legacy_f32_e32 v5, v14, v11
  23d8: v_cvt_i32_f32_e32 v5, v5
  23dc: v_lshlrev_b32_e32 v8, 2, v5
  23e0: v_cvt_f32_i32_e32 v12, v5
  23e4: buffer_load_dwordx3 v[8:10], v8, s[32:35], 0 offen
  23ec: v_fma_f32 v15, v14, v11, -v12
  23f4: v_mul_legacy_f32_e32 v14, v15, v15
  23f8: s_waitcnt vmcnt(0)
  23fc: v_mul_legacy_f32_e32 v5, 0.5, v8
  2400: v_mad_legacy_f32 v11, v8, 0.5, -v9
  2408: v_sub_f32_e32 v8, v9, v8
  240c: v_fmac_f32_e32 v5, 0.5, v9
  2410: v_fmac_f32_e32 v11, 0.5, v10
  2414: v_fmac_f32_e32 v5, v15, v8
  2418: v_fmac_f32_e32 v5, v14, v11
L_241c:
  241c: s_andn2_b64 exec, s[6:7], exec
  2420: s_cbranch_execz 77                                   ; -> L_2558
  2424: s_buffer_load_dword s0, s[32:35], 88
  242c: s_mov_b64 s[28:29], exec
  2430: s_waitcnt lgkmcnt(0)
  2434: v_log_f32_e32 v4, s0
  2438: v_mul_legacy_f32_e32 v5, 0x3e9a209b, v4              ; 0x3e9a209b=0.30103f
  2440: v_cmpx_lt_f32_e32 v6, v5
  2444: s_cbranch_execz 15                                   ; -> L_2484
  2448: s_buffer_load_dwordx2 s[30:31], s[32:35], 96
  2450: s_buffer_load_dword s0, s[32:35], 0x6c
  2458: s_waitcnt lgkmcnt(0)
  245c: v_log_f32_e32 v4, s31
  2460: v_mul_legacy_f32_e32 v5, s0, v6
  2464: v_mul_legacy_f32_e64 v11, 0x3e9a209b, s0             ; 0x3e9a209b=0.30103f
  2470: v_log_f32_e32 v8, s30
  2474: v_fmac_f32_e32 v5, 0x3e9a209b, v4                    ; 0x3e9a209b=0.30103f
  247c: v_fmac_f32_e64 v5, -v11, v8
L_2484:
  2484: s_andn2_b64 exec, s[28:29], exec
  2488: s_cbranch_execz 51                                   ; -> L_2558
  248c: s_buffer_load_dword s0, s[32:35], 96
  2494: s_mov_b64 s[30:31], exec
  2498: s_waitcnt lgkmcnt(0)
  249c: v_log_f32_e32 v5, s0
  24a0: v_mul_legacy_f32_e32 v8, 0x3e9a209b, v5              ; 0x3e9a209b=0.30103f
  24a8: v_cmpx_lt_f32_e32 v6, v8
  24ac: s_cbranch_execz 25                                   ; -> L_2514
  24b0: v_sub_f32_e32 v5, v5, v4
  24b4: v_sub_f32_e32 v4, v7, v4
  24b8: v_mul_legacy_f32_e32 v5, 0x3e9a209b, v5              ; 0x3e9a209b=0.30103f
  24c0: v_mul_legacy_f32_e32 v4, 0x4006dc88, v4              ; 0x4006dc88=2.10721f
  24c8: v_rcp_f32_e32 v10, v5
  24cc: v_mul_legacy_f32_e32 v5, v4, v10
  24d0: v_cvt_i32_f32_e32 v5, v5
  24d4: v_lshlrev_b32_e32 v7, 2, v5
  24d8: v_cvt_f32_i32_e32 v11, v5
  24dc: buffer_load_dwordx3 v[7:9], v7, s[32:35], 0 offen offset:40
  24e4: v_fma_f32 v4, v4, v10, -v11
  24ec: s_waitcnt vmcnt(0)
  24f0: v_mul_legacy_f32_e32 v5, 0.5, v7
  24f4: v_mad_legacy_f32 v10, v7, 0.5, -v8
  24fc: v_sub_f32_e32 v7, v8, v7
  2500: v_fmac_f32_e32 v5, 0.5, v8
  2504: v_mul_legacy_f32_e32 v8, v4, v4
  2508: v_fmac_f32_e32 v10, 0.5, v9
  250c: v_fmac_f32_e32 v5, v4, v7
  2510: v_fmac_f32_e32 v5, v8, v10
L_2514:
  2514: s_andn2_b64 exec, s[30:31], exec
  2518: s_cbranch_execz 15                                   ; -> L_2558
  251c: s_buffer_load_dwordx2 s[40:41], s[32:35], 96
  2524: s_buffer_load_dword s0, s[32:35], 0x6c
  252c: s_waitcnt lgkmcnt(0)
  2530: v_log_f32_e32 v4, s41
  2534: v_mul_legacy_f32_e32 v5, s0, v6
  2538: v_mul_legacy_f32_e64 v8, 0x3e9a209b, s0              ; 0x3e9a209b=0.30103f
  2544: v_log_f32_e32 v7, s40
  2548: v_fmac_f32_e32 v5, 0x3e9a209b, v4                    ; 0x3e9a209b=0.30103f
  2550: v_fmac_f32_e64 v5, -v8, v7
L_2558:
  2558: s_mov_b64 exec, s[6:7]
L_255c:
  255c: s_andn2_b64 exec, s[4:5], exec
  2560: s_cbranch_execz 77                                   ; -> L_2698
  2564: s_buffer_load_dword s0, s[32:35], 88
  256c: s_mov_b64 s[6:7], exec
  2570: s_waitcnt lgkmcnt(0)
  2574: v_log_f32_e32 v4, s0
  2578: v_mul_legacy_f32_e32 v5, 0x3e9a209b, v4              ; 0x3e9a209b=0.30103f
  2580: v_cmpx_lt_f32_e32 v6, v5
  2584: s_cbranch_execz 15                                   ; -> L_25c4
  2588: s_buffer_load_dwordx2 s[28:29], s[32:35], 96
  2590: s_buffer_load_dword s0, s[32:35], 0x6c
  2598: s_waitcnt lgkmcnt(0)
  259c: v_log_f32_e32 v4, s29
  25a0: v_mul_legacy_f32_e32 v5, s0, v6
  25a4: v_mul_legacy_f32_e64 v8, 0x3e9a209b, s0              ; 0x3e9a209b=0.30103f
  25b0: v_log_f32_e32 v7, s28
  25b4: v_fmac_f32_e32 v5, 0x3e9a209b, v4                    ; 0x3e9a209b=0.30103f
  25bc: v_fmac_f32_e64 v5, -v8, v7
L_25c4:
  25c4: s_andn2_b64 exec, s[6:7], exec
  25c8: s_cbranch_execz 51                                   ; -> L_2698
  25cc: s_buffer_load_dword s0, s[32:35], 96
  25d4: s_mov_b64 s[28:29], exec
  25d8: s_waitcnt lgkmcnt(0)
  25dc: v_log_f32_e32 v5, s0
  25e0: v_mul_legacy_f32_e32 v8, 0x3e9a209b, v5              ; 0x3e9a209b=0.30103f
  25e8: v_cmpx_lt_f32_e32 v6, v8
  25ec: s_cbranch_execz 25                                   ; -> L_2654
  25f0: v_sub_f32_e32 v5, v5, v4
  25f4: v_sub_f32_e32 v4, v7, v4
  25f8: v_mul_legacy_f32_e32 v5, 0x3e9a209b, v5              ; 0x3e9a209b=0.30103f
  2600: v_mul_legacy_f32_e32 v4, 0x4006dc88, v4              ; 0x4006dc88=2.10721f
  2608: v_rcp_f32_e32 v10, v5
  260c: v_mul_legacy_f32_e32 v5, v4, v10
  2610: v_cvt_i32_f32_e32 v5, v5
  2614: v_lshlrev_b32_e32 v7, 2, v5
  2618: v_cvt_f32_i32_e32 v11, v5
  261c: buffer_load_dwordx3 v[7:9], v7, s[32:35], 0 offen offset:40
  2624: v_fma_f32 v4, v4, v10, -v11
  262c: s_waitcnt vmcnt(0)
  2630: v_mul_legacy_f32_e32 v5, 0.5, v7
  2634: v_mad_legacy_f32 v10, v7, 0.5, -v8
  263c: v_sub_f32_e32 v7, v8, v7
  2640: v_fmac_f32_e32 v5, 0.5, v8
  2644: v_mul_legacy_f32_e32 v8, v4, v4
  2648: v_fmac_f32_e32 v10, 0.5, v9
  264c: v_fmac_f32_e32 v5, v4, v7
  2650: v_fmac_f32_e32 v5, v8, v10
L_2654:
  2654: s_andn2_b64 exec, s[28:29], exec
  2658: s_cbranch_execz 15                                   ; -> L_2698
  265c: s_buffer_load_dwordx2 s[30:31], s[32:35], 96
  2664: s_buffer_load_dword s0, s[32:35], 0x6c
  266c: s_waitcnt lgkmcnt(0)
  2670: v_log_f32_e32 v4, s31
  2674: v_mul_legacy_f32_e32 v5, s0, v6
  2678: v_mul_legacy_f32_e64 v6, 0x3e9a209b, s0              ; 0x3e9a209b=0.30103f
  2684: v_log_f32_e32 v7, s30
  2688: v_fmac_f32_e32 v5, 0x3e9a209b, v4                    ; 0x3e9a209b=0.30103f
  2690: v_fmac_f32_e64 v5, -v6, v7
L_2698:
  2698: s_mov_b64 exec, s[4:5]
L_269c:
  269c: s_andn2_b64 exec, s[2:3], exec
  26a0: s_cbranch_execz 12                                   ; -> L_26d4
  26a4: s_buffer_load_dword s0, s[32:35], 0x68
  26ac: v_log_f32_e32 v7, s1
  26b0: s_waitcnt lgkmcnt(0)
  26b4: v_mul_legacy_f32_e32 v5, s0, v6
  26b8: v_mul_legacy_f32_e64 v6, 0x3e9a209b, s0              ; 0x3e9a209b=0.30103f
  26c4: v_fmac_f32_e32 v5, 0x3e9a209b, v7                    ; 0x3e9a209b=0.30103f
  26cc: v_fmac_f32_e64 v5, -v6, v17
L_26d4:
  26d4: s_mov_b64 exec, s[2:3]
  26d8: v_mul_legacy_f32_e32 v4, 0x40549a78, v5              ; 0x40549a78=3.321928f
  26e0: v_exp_f32_e32 v5, v4
  26e4: s_nop 0
L_26e8:
  26e8: s_buffer_load_dword s28, s[32:35], 0x14c
  26f0: s_waitcnt lgkmcnt(0)
  26f4: v_cmp_le_f32_e64 s[0:1], s28, 0
  26fc: s_and_b64 vcc, exec, s[0:1]
  2700: s_cbranch_vccnz 0x14e                                ; -> L_2c3c
  2704: v_mul_legacy_f32_e32 v4, 0x3f834e3a, v3              ; 0x3f834e3a=1.025825f
  270c: s_buffer_load_dwordx8 s[0:7], s[32:35], 0x150
  2714: v_mul_legacy_f32_e32 v6, 0xbb126e82, v3              ; 0xbb126e82=-0.00223437f
  271c: v_mul_legacy_f32_e32 v7, 0xbba44707, v3              ; 0xbba44707=-0.00501335f
  2724: s_mov_b32 s29, 0x3f560000                            ; 0x3f560000=0.8359375f
  272c: v_fmac_f32_e32 v4, 0xbca44696, v1                    ; 0xbca44696=-0.02005319f
  2734: v_fmac_f32_e32 v6, 0x3f80964a, v1                    ; 0x3f80964a=1.004586f
  273c: v_fmac_f32_e32 v7, 0xbccf2d1f, v1                    ; 0xbccf2d1f=-0.02529007f
  2744: v_fmac_f32_e32 v4, 0xbbbd1f5b, v5                    ; 0xbbbd1f5b=-0.00577156f
  274c: v_fmac_f32_e32 v6, 0xbb1a2631, v5                    ; 0xbb1a2631=-0.00235213f
  2754: v_fmac_f32_e32 v7, 0x3f83e0fc, v5                    ; 0x3f83e0fc=1.030303f
  275c: v_mul_legacy_f32_e32 v8, 0x3f5bcaaa, v4              ; 0x3f5bcaaa=0.8585612f
  2764: v_mul_legacy_f32_e32 v9, 0x3eb1dd55, v4              ; 0x3eb1dd55=0.3473918f
  276c: v_mul_legacy_f32_e32 v4, 0x3d4e3fff, v4              ; 0x3d4e3fff=0.050354f
  2774: v_fmac_f32_e32 v8, 0x3f8bb6aa, v6                    ; 0x3f8bb6aa=1.091512f
  277c: v_fmac_f32_e32 v9, 0x3fc01f55, v6                    ; 0x3fc01f55=1.500956f
  2784: s_waitcnt lgkmcnt(0)
  2788: v_mul_legacy_f32_e64 v10, 0x3f5bcaac, s6             ; 0x3f5bcaac=0.8585613f
  2794: v_mul_legacy_f32_e64 v11, 0x3eb1dd56, s6             ; 0x3eb1dd56=0.3473918f
  27a0: v_fmac_f32_e32 v4, 0x3e20f000, v6                    ; 0x3e20f000=0.1571655f
  27a8: v_fmac_f32_e32 v8, 0x3e087555, v7                    ; 0x3e087555=0.1332601f
  27b0: v_fmac_f32_e32 v9, 0x3e709fff, v7                    ; 0x3e709fff=0.2349853f
  27b8: v_fmac_f32_e64 v10, 0x3f8bb6aa, s6                   ; 0x3f8bb6aa=1.091512f
  27c4: v_fmac_f32_e64 v11, 0x3fc01f55, s6                   ; 0x3fc01f55=1.500956f
  27d0: v_fmac_f32_e32 v4, 0x3ff01aaa, v7                    ; 0x3ff01aaa=1.875814f
  27d8: v_max_f32_e32 v6, 0, v8
  27dc: v_max_f32_e32 v7, 0, v9
  27e0: v_fmac_f32_e64 v10, 0x3e087555, s6                   ; 0x3e087555=0.1332601f
  27ec: v_fmac_f32_e64 v11, 0x3e709fff, s6                   ; 0x3e709fff=0.2349853f
  27f8: v_max_f32_e32 v4, 0, v4
  27fc: v_mul_legacy_f32_e32 v6, 0x38d1b717, v6              ; 0x38d1b717=0.0001f
  2804: v_mul_legacy_f32_e32 v7, 0x38d1b717, v7              ; 0x38d1b717=0.0001f
  280c: v_max_f32_e32 v8, 0, v10
  2810: v_max_f32_e32 v9, 0, v11
  2814: v_mul_legacy_f32_e32 v4, 0x38d1b717, v4              ; 0x38d1b717=0.0001f
  281c: v_log_f32_e32 v6, v6
  2820: v_mul_legacy_f32_e32 v8, 0x38d1b717, v8              ; 0x38d1b717=0.0001f
  2828: v_mul_legacy_f32_e32 v9, 0x38d1b717, v9              ; 0x38d1b717=0.0001f
  2830: v_log_f32_e32 v7, v7
  2834: v_log_f32_e32 v4, v4
  2838: v_mul_legacy_f32_e32 v6, 0x3e232000, v6              ; 0x3e232000=0.1593018f
  2840: v_log_f32_e32 v8, v8
  2844: v_mul_legacy_f32_e32 v7, 0x3e232000, v7              ; 0x3e232000=0.1593018f
  284c: v_log_f32_e32 v9, v9
  2850: v_mul_legacy_f32_e32 v4, 0x3e232000, v4              ; 0x3e232000=0.1593018f
  2858: v_exp_f32_e32 v6, v6
  285c: v_mul_legacy_f32_e32 v8, 0x3e232000, v8              ; 0x3e232000=0.1593018f
  2864: v_exp_f32_e32 v7, v7
  2868: v_mul_legacy_f32_e32 v9, 0x3e232000, v9              ; 0x3e232000=0.1593018f
  2870: v_fma_f32 v10, 0x41958000, v6, 1.0                   ; 0x41958000=18.6875f
  287c: v_exp_f32_e32 v4, v4
  2880: v_fma_f32 v15, 0x4196d000, v6, s29                   ; 0x4196d000=18.85156f
  288c: v_fma_f32 v11, 0x41958000, v7, 1.0                   ; 0x41958000=18.6875f
  2898: v_exp_f32_e32 v8, v8
  289c: v_fma_f32 v2, 0x4196d000, v7, s29                    ; 0x4196d000=18.85156f
  28a8: v_exp_f32_e32 v9, v9
  28ac: v_fma_f32 v12, 0x41958000, v4, 1.0                   ; 0x41958000=18.6875f
  28b8: v_rcp_f32_e32 v10, v10
  28bc: v_fma_f32 v13, 0x41958000, v8, 1.0                   ; 0x41958000=18.6875f
  28c8: v_fma_f32 v8, 0x4196d000, v8, s29                    ; 0x4196d000=18.85156f
  28d4: v_fma_f32 v14, 0x41958000, v9, 1.0                   ; 0x41958000=18.6875f
  28e0: v_rcp_f32_e32 v11, v11
  28e4: v_fma_f32 v9, 0x4196d000, v9, s29                    ; 0x4196d000=18.85156f
  28f0: v_mul_legacy_f32_e32 v6, v15, v10
  28f4: v_rcp_f32_e32 v13, v13
  28f8: v_fma_f32 v15, 0x4196d000, v4, s29                   ; 0x4196d000=18.85156f
  2904: v_sub_f32_e64 v10, s3, s2
  290c: v_rcp_f32_e32 v12, v12
  2910: v_mul_legacy_f32_e32 v7, v2, v11
  2914: v_mul_legacy_f32_e32 v2, 0x3f2c909f, v1              ; 0x3f2c909f=0.6740817f
  291c: v_rcp_f32_e32 v14, v14
  2920: v_mul_legacy_f32_e32 v8, v8, v13
  2924: v_fmac_f32_e32 v2, 0x3e8b6190, v3                    ; 0x3e8b6190=0.2722287f
  292c: v_log_f32_e32 v6, v6
  2930: v_mul_legacy_f32_e32 v4, v15, v12
  2934: v_fmac_f32_e32 v2, 0x3d5be98a, v5                    ; 0x3d5be98a=0.05368952f
  293c: v_sub_f32_e64 v12, s5, s4
  2944: v_mul_legacy_f32_e32 v9, v9, v14
  2948: v_log_f32_e32 v7, v7
  294c: v_max_f32_e32 v2, 0x322bcc77, v2                     ; 0x322bcc77=f16(-17.859,0.19275)
  2954: v_mul_legacy_f32_e32 v6, 0x429db000, v6              ; 0x429db000=78.84375f
  295c: v_log_f32_e32 v4, v4
  2960: v_log_f32_e32 v8, v8
  2964: v_mul_legacy_f32_e32 v3, 0x429db000, v7              ; 0x429db000=78.84375f
  296c: v_log_f32_e32 v9, v9
  2970: v_mul_legacy_f32_e32 v4, 0x429db000, v4              ; 0x429db000=78.84375f
  2978: v_exp_f32_e32 v6, v6
  297c: v_mul_legacy_f32_e32 v5, 0x429db000, v8              ; 0x429db000=78.84375f
  2984: v_mul_legacy_f32_e32 v7, 0x429db000, v9              ; 0x429db000=78.84375f
  298c: v_exp_f32_e32 v0, v3
  2990: v_mul_legacy_f32_e32 v9, 0x3fce9000, v6              ; 0x3fce9000=1.61377f
  2998: v_rcp_f32_e32 v8, s6
  299c: v_mul_legacy_f32_e32 v11, 0x408c1a00, v6             ; 0x408c1a00=4.378174f
  29a4: v_mul_legacy_f32_e32 v6, 0.5, v6
  29a8: v_exp_f32_e32 v4, v4
  29ac: v_fmac_f32_e32 v9, 0xc054b400, v0                    ; 0xc054b400=-3.323486f
  29b4: v_fmac_f32_e32 v11, 0xc087dc00, v0                   ; 0xc087dc00=-4.245605f
  29bc: v_fmac_f32_e32 v6, 0.5, v0
  29c0: v_exp_f32_e64 v5, v5 div:2
  29c8: v_mul_legacy_f32_e32 v2, v2, v8
  29cc: v_mov_b32_e32 v8, 0x40400000                         ; 0x40400000=3f
  29d4: v_exp_f32_e32 v7, v7
  29d8: v_fmac_f32_e32 v9, 0x3fdad800, v4                    ; 0x3fdad800=1.709717f
  29e0: v_fmac_f32_e32 v11, 0xbe07c000, v4                   ; 0xbe07c000=-0.1325684f
  29e8: v_log_f32_e32 v2, v2
  29ec: v_mul_legacy_f32_e32 v4, v9, v9
  29f0: v_fmac_f32_e32 v5, 0.5, v7
  29f4: v_fmac_f32_e32 v4, v11, v11
  29f8: v_rcp_f32_e32 v7, v12
  29fc: v_sub_f32_e64 v12, s1, s0
  2a04: v_mul_legacy_f32_e32 v3, s7, v5
  2a08: v_rcp_f32_e32 v5, v10
  2a0c: v_subrev_f32_e32 v10, s2, v2
  2a10: v_subrev_f32_e32 v2, s4, v2
  2a14: v_max3_f32 v3, v6, v3, 0x38d1b717                    ; 0x38d1b717=0.0001f
  2a20: v_sqrt_f32_e32 v4, v4
  2a24: v_mul_legacy_f32_e64 v2, v2, v7 clamp
  2a2c: v_rcp_f32_e32 v3, v3
  2a30: v_mul_legacy_f32_e64 v5, v10, v5 clamp
  2a38: v_fma_f32 v10, v2, -2.0, 0x40400000                  ; 0x40400000=3f
  2a44: v_mul_legacy_f32_e32 v15, v2, v2
  2a48: v_rcp_f32_e32 v14, v12
  2a4c: v_mac_f32_e32 v8, -2.0, v5
  2a50: v_mul_legacy_f32_e32 v5, v5, v5
  2a54: v_fma_f32 v2, -v15, v10, 1.0
  2a5c: v_fma_f32 v3, v4, v3, -s0
  2a64: s_mov_b32 s0, 0x4196d000                             ; 0x4196d000=18.85156f
  2a6c: v_mul_legacy_f32_e32 v4, v5, v8
  2a70: v_mov_b32_e32 v5, v6
  2a74: v_mul_legacy_f32_e64 v3, v3, v14 clamp
  2a7c: v_mul_legacy_f32_e32 v2, v4, v2
  2a80: v_fma_f32 v4, v3, -2.0, 0x40400000                   ; 0x40400000=3f
  2a8c: v_mul_legacy_f32_e32 v3, v3, v3
  2a90: v_mul_legacy_f32_e32 v2, s28, v2
  2a94: v_fma_f32 v3, -v3, v4, 1.0
  2a9c: v_fma_f32 v2, v2, v3, 1.0
  2aa4: v_mov_b32_e32 v3, v6
  2aa8: v_mul_legacy_f32_e32 v4, v2, v9
  2aac: v_mul_legacy_f32_e32 v0, v2, v11
  2ab0: v_fmac_f32_e32 v3, 0x3c0d0cee, v4                    ; 0x3c0d0cee=0.00860904f
  2ab8: v_fmac_f32_e32 v5, 0xbc0d0cee, v4                    ; 0xbc0d0cee=-0.00860904f
  2ac0: v_fmac_f32_e32 v6, 0x3f0f5e37, v4                    ; 0x3f0f5e37=0.5600314f
  2ac8: v_fmac_f32_e64 v3, 0x3de36381, v0 clamp              ; 0x3de36381=0.1110296f
  2ad4: v_fmac_f32_e64 v5, 0xbde36381, v0 clamp              ; 0xbde36381=-0.1110296f
  2ae0: v_fmac_f32_e64 v6, 0xbea4293f, v0 clamp              ; 0xbea4293f=-0.3206272f
  2aec: v_log_f32_e32 v3, v3
  2af0: v_log_f32_e32 v2, v5
  2af4: v_log_f32_e32 v4, v6
  2af8: v_mul_legacy_f32_e32 v3, 0x3c4fcdac, v3              ; 0x3c4fcdac=0.01268331f
  2b00: v_mul_legacy_f32_e32 v2, 0x3c4fcdac, v2              ; 0x3c4fcdac=0.01268331f
  2b08: v_exp_f32_e32 v3, v3
  2b0c: v_mul_legacy_f32_e32 v4, 0x3c4fcdac, v4              ; 0x3c4fcdac=0.01268331f
  2b14: v_exp_f32_e32 v2, v2
  2b18: v_fma_f32 v5, 0xc1958000, v3, s0                     ; 0xc1958000=-18.6875f
  2b24: v_exp_f32_e32 v4, v4
  2b28: v_add_f32_e32 v3, 0xbf560000, v3                     ; 0xbf560000=-0.8359375f
  2b30: v_fma_f32 v6, 0xc1958000, v2, s0                     ; 0xc1958000=-18.6875f
  2b3c: v_rcp_f32_e32 v5, v5
  2b40: v_max_f32_e32 v3, 0, v3
  2b44: v_add_f32_e32 v2, 0xbf560000, v2                     ; 0xbf560000=-0.8359375f
  2b4c: v_fma_f32 v7, 0xc1958000, v4, s0                     ; 0xc1958000=-18.6875f
  2b58: v_rcp_f32_e32 v6, v6
  2b5c: v_add_f32_e32 v4, 0xbf560000, v4                     ; 0xbf560000=-0.8359375f
  2b64: v_max_f32_e32 v11, 0, v2
  2b68: v_mul_legacy_f32_e32 v3, v3, v5
  2b6c: v_rcp_f32_e32 v7, v7
  2b70: v_max_f32_e32 v4, 0, v4
  2b74: v_mul_legacy_f32_e32 v2, v11, v6
  2b78: v_log_f32_e32 v3, v3
  2b7c: v_mul_legacy_f32_e32 v4, v4, v7
  2b80: v_log_f32_e32 v2, v2
  2b84: v_log_f32_e32 v4, v4
  2b88: v_mul_legacy_f32_e32 v3, 0x40c8e06b, v3              ; 0x40c8e06b=6.277395f
  2b90: v_mul_legacy_f32_e32 v2, 0x40c8e06b, v2              ; 0x40c8e06b=6.277395f
  2b98: v_exp_f32_e32 v3, v3
  2b9c: v_mul_legacy_f32_e32 v4, 0x40c8e06b, v4              ; 0x40c8e06b=6.277395f
  2ba4: v_exp_f32_e32 v0, v2
  2ba8: v_mul_legacy_f32_e32 v5, 0x47063e11, v3              ; 0x47063e11=34366.07f
  2bb0: v_exp_f32_e32 v4, v4
  2bb4: v_mul_legacy_f32_e32 v6, 0xc5f74a5d, v3              ; 0xc5f74a5d=-7913.295f
  2bbc: v_mul_legacy_f32_e32 v2, 0xc381bfdf, v3              ; 0xc381bfdf=-259.499f
  2bc4: v_fmac_f32_e32 v5, 0xc6c3d10b, v0                    ; 0xc6c3d10b=-25064.52f
  2bcc: v_fmac_f32_e32 v6, 0x469af803, v0                    ; 0x469af803=19836.01f
  2bd4: v_fmac_f32_e32 v2, 0xc47748c6, v0                    ; 0xc47748c6=-989.1371f
  2bdc: v_fmac_f32_e32 v5, 0x442e9d12, v4                    ; 0x442e9d12=698.4542f
  2be4: v_fmac_f32_e32 v6, 0xc4f056b1, v4                    ; 0xc4f056b1=-1922.709f
  2bec: v_fmac_f32_e32 v2, 0x462fc28c, v4                    ; 0x462fc28c=11248.64f
  2bf4: v_mul_legacy_f32_e32 v3, 0x3eef9718, v5              ; 0x3eef9718=0.4679496f
  2bfc: v_mul_legacy_f32_e32 v1, 0x3a892046, v5              ; 0x3a892046=0.001046189f
  2c04: v_mul_legacy_f32_e32 v5, 0x3b16e87b, v5              ; 0x3b16e87b=0.002302675f
  2c0c: v_fmac_f32_e32 v3, 0x3c1a2239, v6                    ; 0x3c1a2239=0.009407573f
  2c14: v_fmac_f32_e32 v1, 0x3ef4a9ae, v6                    ; 0x3ef4a9ae=0.4778571f
  2c1c: v_fmac_f32_e32 v5, 0x3c40ed7b, v6                    ; 0x3c40ed7b=0.01177537f
  2c24: v_fmac_f32_e32 v3, 0x3b2d3372, v2                    ; 0x3b2d3372=0.002642837f
  2c2c: v_fmac_f32_e32 v1, 0x3a8fc205, v2                    ; 0x3a8fc205=0.001096786f
  2c34: v_fmac_f32_e32 v5, 0x3eee8d54, v2                    ; 0x3eee8d54=0.465922f
L_2c3c:
  2c3c: v_sub_f32_e64 v4, s11, s10
  2c44: v_subrev_f32_e32 v3, s10, v3
  2c48: v_subrev_f32_e32 v11, s10, v1
  2c4c: v_subrev_f32_e32 v7, s10, v5
  2c50: s_cmp_eq_u32 s39, 0
  2c54: v_rcp_f32_e32 v6, v4
  2c58: v_mul_legacy_f32_e32 v5, v3, v6
  2c5c: v_mul_legacy_f32_e32 v3, v11, v6
  2c60: v_mul_legacy_f32_e32 v15, v7, v6
  2c64: s_cbranch_scc1 61                                    ; -> L_2d5c
  2c68: v_mul_legacy_f32_e32 v0, 0x3f299698, v5              ; 0x3f299698=0.6624541f
  2c70: v_mul_legacy_f32_e32 v1, 0x3e8b6190, v5              ; 0x3e8b6190=0.2722287f
  2c78: v_mul_legacy_f32_e32 v5, 0xbbb6aba3, v5              ; 0xbbb6aba3=-0.00557466f
  2c80: s_buffer_load_dword s0, s[32:35], 0x120
  2c88: v_fmac_f32_e32 v0, 0x3e093866, v3                    ; 0x3e093866=0.1340042f
  2c90: v_fmac_f32_e32 v1, 0x3f2c909e, v3                    ; 0x3f2c909e=0.6740817f
  2c98: v_fmac_f32_e32 v5, 0x3b850fdf, v3                    ; 0x3b850fdf=0.00406073f
  2ca0: v_fmac_f32_e32 v0, 0x3e1fefaa, v15                   ; 0x3e1fefaa=0.1561877f
  2ca8: v_fmac_f32_e32 v1, 0x3d5be98b, v15                   ; 0x3d5be98b=0.05368952f
  2cb0: v_fmac_f32_e32 v5, 0x3f8152ca, v15                   ; 0x3f8152ca=1.010339f
  2cb8: v_add_f32_e32 v2, v1, v0
  2cbc: v_max_f32_e32 v3, 0, v1
  2cc0: v_add_f32_e32 v2, v2, v5
  2cc4: v_log_f32_e32 v3, v3
  2cc8: v_max_f32_e32 v2, 0x2edbe6ff, v2                     ; 0x2edbe6ff=f16(-1791,0.10712)
  2cd0: v_rcp_f32_e32 v2, v2
  2cd4: s_waitcnt lgkmcnt(0)
  2cd8: v_mul_legacy_f32_e32 v3, s0, v3
  2cdc: v_exp_f32_e32 v8, v3
  2ce0: v_mul_legacy_f32_e32 v5, v1, v2
  2ce4: v_max_f32_e32 v3, 0x2edbe6ff, v5                     ; 0x2edbe6ff=f16(-1791,0.10712)
  2cec: v_mul_legacy_f32_e32 v5, v0, v2
  2cf0: v_rcp_f32_e32 v9, v3
  2cf4: v_fma_f32 v3, -v0, v2, 1.0
  2cfc: v_mul_legacy_f32_e32 v7, v8, v5
  2d00: v_fmac_f32_e64 v3, -v1, v2
  2d08: v_mul_legacy_f32_e32 v2, v7, v9
  2d0c: v_mul_legacy_f32_e32 v6, v8, v3
  2d10: v_mul_legacy_f32_e32 v5, 0x3fd20d0f, v2              ; 0x3fd20d0f=1.641024f
  2d18: v_mul_legacy_f32_e32 v3, 0xbf29e5d3, v2              ; 0xbf29e5d3=-0.6636631f
  2d20: v_mul_legacy_f32_e32 v15, 0x3c400d41, v2             ; 0x3c400d41=0.01172191f
  2d28: v_mul_legacy_f32_e32 v6, v6, v9
  2d2c: v_fmac_f32_e32 v5, 0xbea64ca0, v8                    ; 0xbea64ca0=-0.3248034f
  2d34: v_fmac_f32_e32 v3, 0x3fcec332, v8                    ; 0x3fcec332=1.615332f
  2d3c: v_fmac_f32_e32 v15, 0xbc07bb76, v8                   ; 0xbc07bb76=-0.00828444f
  2d44: v_fmac_f32_e32 v5, 0xbe721952, v6                    ; 0xbe721952=-0.2364247f
  2d4c: v_fmac_f32_e32 v3, 0x3c89449d, v6                    ; 0x3c89449d=0.01675635f
  2d54: v_fmac_f32_e32 v15, 0x3f7d0773, v6                   ; 0x3f7d0773=0.9883949f
L_2d5c:
  2d5c: v_sub_f32_e64 v7, 1.0, s38
  2d64: v_mov_b32_e32 v6, s38
  2d68: v_mov_b32_e32 v9, s38
  2d6c: v_mov_b32_e32 v12, s38
  2d70: s_cmp_eq_u32 s37, 0
  2d74: v_mul_legacy_f32_e32 v10, 0x3e8b6190, v7             ; 0x3e8b6190=0.2722287f
  2d7c: v_fmac_f32_e32 v6, 0x3e8b6190, v7                    ; 0x3e8b6190=0.2722287f
  2d84: v_mul_legacy_f32_e32 v8, 0x3f2c909e, v7              ; 0x3f2c909e=0.6740817f
  2d8c: v_fmac_f32_e32 v9, 0x3f2c909e, v7                    ; 0x3f2c909e=0.6740817f
  2d94: v_mul_legacy_f32_e32 v1, 0x3d5be98b, v7              ; 0x3d5be98b=0.05368952f
  2d9c: v_mul_legacy_f32_e32 v10, v10, v5
  2da0: v_mul_legacy_f32_e32 v6, v5, v6
  2da4: v_fmac_f32_e32 v12, 0x3d5be98b, v7                   ; 0x3d5be98b=0.05368952f
  2dac: v_fma_f32 v2, v9, v3, v10
  2db4: v_fmac_f32_e32 v6, v8, v3
  2db8: v_fmac_f32_e32 v10, v8, v3
  2dbc: v_fmac_f32_e32 v2, v1, v15
  2dc0: v_fmac_f32_e32 v6, v1, v15
  2dc4: v_fmac_f32_e32 v10, v12, v15
  2dc8: v_mul_legacy_f32_e32 v3, 0xbbb6aba3, v6              ; 0xbbb6aba3=-0.00557466f
  2dd0: v_mul_legacy_f32_e32 v7, 0x3e8b6190, v6              ; 0x3e8b6190=0.2722287f
  2dd8: v_mul_legacy_f32_e32 v5, 0x3f299698, v6              ; 0x3f299698=0.6624541f
  2de0: v_fmac_f32_e32 v3, 0x3b850fdf, v2                    ; 0x3b850fdf=0.00406073f
  2de8: v_fmac_f32_e32 v7, 0x3f2c909e, v2                    ; 0x3f2c909e=0.6740817f
  2df0: v_fmac_f32_e32 v5, 0x3e093866, v2                    ; 0x3e093866=0.1340042f
  2df8: v_fmac_f32_e32 v3, 0x3f8152ca, v10                   ; 0x3f8152ca=1.010339f
  2e00: v_fmac_f32_e32 v7, 0x3d5be98b, v10                   ; 0x3d5be98b=0.05368952f
  2e08: v_fmac_f32_e32 v5, 0x3e1fefaa, v10                   ; 0x3e1fefaa=0.1561877f
  2e10: s_cbranch_scc1 20                                    ; -> L_2e64
  2e14: v_mul_legacy_f32_e32 v2, 0x3b495d2c, v5              ; 0x3b495d2c=0.00307257f
  2e1c: v_mul_legacy_f32_e32 v6, 0xbbf8fbaa, v5              ; 0xbbf8fbaa=-0.00759836f
  2e24: v_mul_legacy_f32_e32 v5, 0x3f7cbab6, v5              ; 0x3f7cbab6=0.987224f
  2e2c: v_fmac_f32_e32 v2, 0xbba6fbed, v7                    ; 0xbba6fbed=-0.00509595f
  2e34: v_fmac_f32_e32 v6, 0x3f803cf3, v7                    ; 0x3f803cf3=1.00186f
  2e3c: v_fmac_f32_e32 v5, 0xbbc851d3, v7                    ; 0xbbc851d3=-0.00611327f
  2e44: v_fmac_f32_e32 v2, 0x3f8a747e, v3                    ; 0x3f8a747e=1.08168f
  2e4c: v_fmac_f32_e32 v6, 0x3baea773, v3                    ; 0x3baea773=0.00533002f
  2e54: v_fmac_f32_e32 v5, 0x3c82b07f, v3                    ; 0x3c82b07f=0.0159533f
  2e5c: v_mov_b32_e32 v3, v2
  2e60: v_mov_b32_e32 v7, v6
L_2e64:
  2e64: v_mul_legacy_f32_e32 v2, s20, v5
  2e68: v_mul_legacy_f32_e32 v6, s23, v5
  2e6c: v_mul_legacy_f32_e32 v5, s26, v5
  2e70: s_cmp_gt_u32 s36, 1
  2e74: v_fmac_f32_e32 v2, s21, v7
  2e78: v_fmac_f32_e32 v6, s24, v7
  2e7c: v_fmac_f32_e32 v5, s27, v7
  2e80: v_fmac_f32_e32 v2, s22, v3
  2e84: v_fmac_f32_e32 v6, s25, v3
  2e88: v_fmac_f32_e32 v5, s9, v3
  2e8c: s_cbranch_scc1 95                                    ; -> L_300c
  2e90: s_buffer_load_dword s2, s[32:35], 0x124
  2e98: v_med3_f32 v2, v2, 0, 1.0
  2ea0: v_med3_f32 v6, v6, 0, 1.0
  2ea8: v_med3_f32 v10, v5, 0, 1.0
  2eb0: s_cmp_lg_u32 s36, 0
  2eb4: s_cbranch_scc0 0xc6                                  ; -> L_31d0
  2eb8: s_buffer_load_dword s3, s[32:35], 0x128
  2ec0: s_waitcnt lgkmcnt(0)
  2ec4: v_add_f32_e64 v5, s2, -1.0
  2ecc: s_mov_b64 s[0:1], exec
  2ed0: v_add_f32_e64 v4, s3, 1.0
  2ed8: v_mul_legacy_f32_e64 v8, s3, s2
  2ee0: v_mul_legacy_f32_e32 v7, v4, v5
  2ee4: v_rcp_f32_e32 v7, v7
  2ee8: v_mul_legacy_f32_e32 v7, v8, v7
  2eec: v_log_f32_e32 v7, v7
  2ef0: v_mul_legacy_f32_e32 v7, s2, v7
  2ef4: v_exp_f32_e32 v7, v7
  2ef8: v_cmpx_lt_f32_e32 v2, v7
  2efc: s_cbranch_execz 12                                   ; -> L_2f30
  2f00: v_rcp_f32_e32 v8, s3
  2f04: v_rcp_f32_e32 v9, s2
  2f08: v_mul_legacy_f32_e32 v8, v5, v8
  2f0c: v_log_f32_e32 v8, v8
  2f10: v_mul_legacy_f32_e32 v9, v4, v9
  2f14: v_log_f32_e32 v9, v9
  2f18: v_mul_legacy_f32_e32 v8, v8, v5
  2f1c: v_exp_f32_e32 v8, v8
  2f20: v_mul_legacy_f32_e32 v9, s2, v9
  2f24: v_exp_f32_e32 v9, v9
  2f28: v_mul_legacy_f32_e32 v2, v8, v2
  2f2c: v_mul_legacy_f32_e32 v2, v2, v9
L_2f30:
  2f30: s_andn2_b64 exec, s[0:1], exec
  2f34: v_rcp_f32_e32 v8, s2
  2f38: v_log_f32_e32 v2, v2
  2f3c: v_mul_legacy_f32_e32 v2, v2, v8
  2f40: v_exp_f32_e32 v2, v2
  2f44: v_fma_f32 v2, v2, v4, -s3
  2f4c: s_mov_b64 exec, s[0:1]
  2f50: s_mov_b64 s[0:1], exec
  2f54: v_cmpx_lt_f32_e32 v6, v7
  2f58: s_cbranch_execz 12                                   ; -> L_2f8c
  2f5c: v_rcp_f32_e32 v8, s3
  2f60: v_rcp_f32_e32 v9, s2
  2f64: v_mul_legacy_f32_e32 v8, v5, v8
  2f68: v_log_f32_e32 v8, v8
  2f6c: v_mul_legacy_f32_e32 v9, v4, v9
  2f70: v_log_f32_e32 v9, v9
  2f74: v_mul_legacy_f32_e32 v8, v8, v5
  2f78: v_exp_f32_e32 v8, v8
  2f7c: v_mul_legacy_f32_e32 v9, s2, v9
  2f80: v_exp_f32_e32 v9, v9
  2f84: v_mul_legacy_f32_e32 v6, v8, v6
  2f88: v_mul_legacy_f32_e32 v6, v6, v9
L_2f8c:
  2f8c: s_andn2_b64 exec, s[0:1], exec
  2f90: v_rcp_f32_e32 v8, s2
  2f94: v_log_f32_e32 v6, v6
  2f98: v_mul_legacy_f32_e32 v6, v6, v8
  2f9c: v_exp_f32_e32 v6, v6
  2fa0: v_fma_f32 v6, v6, v4, -s3
  2fa8: s_mov_b64 exec, s[0:1]
  2fac: s_mov_b64 s[0:1], exec
  2fb0: v_cmpx_lt_f32_e32 v10, v7
  2fb4: s_cbranch_execz 12                                   ; -> L_2fe8
  2fb8: v_rcp_f32_e32 v7, s3
  2fbc: v_rcp_f32_e32 v3, s2
  2fc0: v_mul_legacy_f32_e32 v7, v5, v7
  2fc4: v_mul_legacy_f32_e32 v4, v4, v3
  2fc8: v_log_f32_e32 v7, v7
  2fcc: v_log_f32_e32 v4, v4
  2fd0: v_mul_legacy_f32_e32 v5, v7, v5
  2fd4: v_mul_legacy_f32_e32 v4, s2, v4
  2fd8: v_exp_f32_e32 v5, v5
  2fdc: v_exp_f32_e32 v4, v4
  2fe0: v_mul_legacy_f32_e32 v3, v5, v10
  2fe4: v_mul_legacy_f32_e32 v5, v3, v4
L_2fe8:
  2fe8: s_andn2_b64 exec, s[0:1], exec
  2fec: v_rcp_f32_e32 v5, s2
  2ff0: v_log_f32_e32 v3, v10
  2ff4: v_mul_legacy_f32_e32 v3, v3, v5
  2ff8: v_exp_f32_e32 v3, v3
  2ffc: v_fma_f32 v5, v3, v4, -s3
  3004: s_mov_b64 exec, s[0:1]
  3008: s_branch 0x91                                        ; -> L_3250
L_300c:
  300c: s_cmp_lg_u32 s36, 2
  3010: s_cbranch_scc1 49                                    ; -> L_30d8
  3014: s_buffer_load_dwordx8 s[0:7], s[32:35], 0xe8
  301c: v_fma_f32 v2, v2, v4, s10
  3024: v_fma_f32 v3, v6, v4, s10
  302c: v_fma_f32 v4, v5, v4, s10
  3034: s_buffer_load_dword s9, s[32:35], 0x108
  303c: v_min_f32_e64 v7, 0x42a00000, s11                    ; 0x42a00000=80f
  3048: v_max_f32_e32 v2, 0, v2
  304c: v_max_f32_e32 v3, 0, v3
  3050: v_max_f32_e32 v4, 0, v4
  3054: v_rcp_f32_e32 v7, v7
  3058: s_waitcnt lgkmcnt(0)
  305c: v_mul_legacy_f32_e32 v5, s0, v2
  3060: v_mul_legacy_f32_e32 v6, s3, v2
  3064: v_mul_legacy_f32_e32 v2, s6, v2
  3068: v_fmac_f32_e32 v5, s1, v3
  306c: v_fmac_f32_e32 v6, s4, v3
  3070: v_fmac_f32_e32 v2, s7, v3
  3074: v_fmac_f32_e32 v5, s2, v4
  3078: v_fmac_f32_e32 v6, s5, v4
  307c: v_fmac_f32_e32 v2, s9, v4
  3080: v_mul_legacy_f32_e32 v1, 0x404f6c0b, v5              ; 0x404f6c0b=3.240969f
  3088: v_mul_legacy_f32_e32 v8, 0xbf78205e, v5              ; 0xbf78205e=-0.9692439f
  3090: v_mul_legacy_f32_e32 v5, 0x3d63dc4e, v5              ; 0x3d63dc4e=0.05563002f
  3098: v_fmac_f32_e32 v1, 0xbfc4c8f7, v6                    ; 0xbfc4c8f7=-1.537383f
  30a0: v_fmac_f32_e32 v8, 0x3ff01fb7, v6                    ; 0x3ff01fb7=1.875968f
  30a8: v_fmac_f32_e32 v5, 0xbe50df4e, v6                    ; 0xbe50df4e=-0.2039768f
  30b0: v_fmac_f32_e32 v1, 0xbeff49e9, v2                    ; 0xbeff49e9=-0.4986108f
  30b8: v_fmac_f32_e32 v8, 0x3d2a35ae, v2                    ; 0x3d2a35ae=0.0415551f
  30c0: v_fmac_f32_e32 v5, 0x3f874ad6, v2                    ; 0x3f874ad6=1.056971f
  30c8: v_mul_legacy_f32_e32 v2, v1, v7
  30cc: v_mul_legacy_f32_e32 v6, v8, v7
  30d0: v_mul_legacy_f32_e32 v5, v5, v7
  30d4: s_branch 94                                          ; -> L_3250
L_30d8:
  30d8: s_cmp_lg_u32 s36, 3
  30dc: s_cbranch_scc1 92                                    ; -> L_3250
  30e0: v_max_f32_e32 v2, 0, v2
  30e4: v_max_f32_e32 v3, 0, v6
  30e8: v_max_f32_e32 v4, 0, v5
  30ec: s_mov_b32 s0, 0x3f560000                             ; 0x3f560000=0.8359375f
  30f4: v_mul_legacy_f32_e32 v2, 0x38d1b717, v2              ; 0x38d1b717=0.0001f
  30fc: v_mul_legacy_f32_e32 v3, 0x38d1b717, v3              ; 0x38d1b717=0.0001f
  3104: v_mul_legacy_f32_e32 v4, 0x38d1b717, v4              ; 0x38d1b717=0.0001f
  310c: v_log_f32_e32 v2, v2
  3110: v_log_f32_e32 v3, v3
  3114: v_log_f32_e32 v4, v4
  3118: v_mul_legacy_f32_e32 v2, 0x3e232000, v2              ; 0x3e232000=0.1593018f
  3120: v_mul_legacy_f32_e32 v3, 0x3e232000, v3              ; 0x3e232000=0.1593018f
  3128: v_exp_f32_e32 v2, v2
  312c: v_mul_legacy_f32_e32 v4, 0x3e232000, v4              ; 0x3e232000=0.1593018f
  3134: v_exp_f32_e32 v3, v3
  3138: v_exp_f32_e32 v4, v4
  313c: v_fma_f32 v5, 0x41958000, v2, 1.0                    ; 0x41958000=18.6875f
  3148: v_fma_f32 v2, 0x4196d000, v2, s0                     ; 0x4196d000=18.85156f
  3154: v_fma_f32 v6, 0x41958000, v3, 1.0                    ; 0x41958000=18.6875f
  3160: v_rcp_f32_e32 v5, v5
  3164: v_fma_f32 v3, 0x4196d000, v3, s0                     ; 0x4196d000=18.85156f
  3170: v_fma_f32 v7, 0x41958000, v4, 1.0                    ; 0x41958000=18.6875f
  317c: v_rcp_f32_e32 v6, v6
  3180: v_fma_f32 v4, 0x4196d000, v4, s0                     ; 0x4196d000=18.85156f
  318c: v_rcp_f32_e32 v7, v7
  3190: v_mul_legacy_f32_e32 v2, v2, v5
  3194: v_mul_legacy_f32_e32 v3, v3, v6
  3198: v_log_f32_e32 v2, v2
  319c: v_mul_legacy_f32_e32 v4, v4, v7
  31a0: v_log_f32_e32 v3, v3
  31a4: v_log_f32_e32 v4, v4
  31a8: v_mul_legacy_f32_e32 v2, 0x429db000, v2              ; 0x429db000=78.84375f
  31b0: v_mul_legacy_f32_e32 v3, 0x429db000, v3              ; 0x429db000=78.84375f
  31b8: v_exp_f32_e32 v2, v2
  31bc: v_mul_legacy_f32_e32 v4, 0x429db000, v4              ; 0x429db000=78.84375f
  31c4: v_exp_f32_e32 v6, v3
  31c8: v_exp_f32_e32 v5, v4
  31cc: s_branch 32                                          ; -> L_3250
L_31d0:
  31d0: s_waitcnt lgkmcnt(0)
  31d4: v_rcp_f32_e32 v4, s2
  31d8: v_log_f32_e32 v5, 0
  31dc: v_mul_legacy_f32_e32 v5, v5, v4
  31e0: v_exp_f32_e32 v7, v5
  31e4: v_sub_f32_e32 v5, 1.0, v7
  31e8: v_log_f32_e32 v8, v5
  31ec: v_mul_legacy_f32_e32 v8, s2, v8
  31f0: v_exp_f32_e32 v8, v8
  31f4: v_rcp_f32_e32 v8, v8
  31f8: v_mul_legacy_f32_e32 v2, v2, v8
  31fc: v_mul_legacy_f32_e32 v6, v6, v8
  3200: v_mul_legacy_f32_e32 v3, v10, v8
  3204: v_max_f32_e32 v2, 0, v2
  3208: v_max_f32_e32 v6, 0, v6
  320c: v_max_f32_e32 v3, 0, v3
  3210: v_log_f32_e32 v2, v2
  3214: v_log_f32_e32 v6, v6
  3218: v_log_f32_e32 v3, v3
  321c: v_mul_legacy_f32_e32 v2, v2, v4
  3220: v_mul_legacy_f32_e32 v6, v6, v4
  3224: v_exp_f32_e32 v2, v2
  3228: v_mul_legacy_f32_e32 v3, v3, v4
  322c: v_rcp_f32_e32 v4, v5
  3230: v_exp_f32_e32 v6, v6
  3234: v_exp_f32_e32 v5, v3
  3238: v_fmac_f32_e64 v2, -v7, v4
  3240: v_fmac_f32_e64 v6, -v7, v4
  3248: v_fmac_f32_e64 v5, -v7, v4
L_3250:
  3250: v_mov_b32_e32 v4, v5
  3254: v_mov_b32_e32 v3, v6
  3258: v_mov_b32_e32 v5, 1.0
  325c: v_mov_b32_e32 v20, s8
  3260: image_store v[2:5], v[18:20], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  3268: s_endpgm
  326c: s_endpgm

; === EMBEDDED CONSTANT POOL (48 bytes / 12 dwords) ===
;   +0000: 0xc0800000 0xc0800000 0xc04a1275 0xbef872b0  | f32:         -4         -4   -3.15738   -0.48525
;   +0010: 0x3fec827f 0x3fec827f 0xbf37f2c7 0x40052f9b  | f32:    1.84773    1.84773  -0.718548    2.08103
;   +0020: 0x406ac28c 0x40800000 0x40800000 0x40800000  | f32:    3.66812          4          4          4
