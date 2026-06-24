
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_6x16_varK_cleanup>:
       0: d10343ff     	sub	sp, sp, #0xd0
       4: 6d093bef     	stp	d15, d14, [sp, #0x90]
       8: 6d0a33ed     	stp	d13, d12, [sp, #0xa0]
       c: 6d0b2beb     	stp	d11, d10, [sp, #0xb0]
      10: 6d0c23e9     	stp	d9, d8, [sp, #0xc0]
      14: 6f00e40e     	movi	v14.2d, #0000000000000000
      18: 6f00e401     	movi	v1.2d, #0000000000000000
      1c: 7100101f     	cmp	w0, #0x4
      20: 6f00e402     	movi	v2.2d, #0000000000000000
      24: 6f00e403     	movi	v3.2d, #0000000000000000
      28: 6f00e404     	movi	v4.2d, #0000000000000000
      2c: 6f00e405     	movi	v5.2d, #0000000000000000
      30: 6f00e406     	movi	v6.2d, #0000000000000000
      34: 6f00e407     	movi	v7.2d, #0000000000000000
      38: 6f00e410     	movi	v16.2d, #0000000000000000
      3c: 6f00e411     	movi	v17.2d, #0000000000000000
      40: 6f00e412     	movi	v18.2d, #0000000000000000
      44: 6f00e413     	movi	v19.2d, #0000000000000000
      48: 6f00e414     	movi	v20.2d, #0000000000000000
      4c: 6f00e415     	movi	v21.2d, #0000000000000000
      50: 6f00e416     	movi	v22.2d, #0000000000000000
      54: 6f00e417     	movi	v23.2d, #0000000000000000
      58: 6f00e418     	movi	v24.2d, #0000000000000000
      5c: 6f00e419     	movi	v25.2d, #0000000000000000
      60: 6f00e41a     	movi	v26.2d, #0000000000000000
      64: 6f00e41b     	movi	v27.2d, #0000000000000000
      68: 6f00e41c     	movi	v28.2d, #0000000000000000
      6c: 6f00e41d     	movi	v29.2d, #0000000000000000
      70: 6f00e41e     	movi	v30.2d, #0000000000000000
      74: 6f00e41f     	movi	v31.2d, #0000000000000000
      78: 540016cb     	b.lt	0x350 <sgemm_tile_6x16_varK_cleanup+0x350>
      7c: 2a0003e8     	mov	w8, w0
      80: 91020049     	add	x9, x2, #0x80
      84: 9100c02a     	add	x10, x1, #0x30
      88: 5280006b     	mov	w11, #0x3               // =3
      8c: bc5e8140     	ldur	s0, [x10, #-0x18]
      90: aa0a03ec     	mov	x12, x10
      94: 9100116b     	add	x11, x11, #0x4
      98: 2d7a2d48     	ldp	s8, s11, [x10, #-0x30]
      9c: eb08017f     	cmp	x11, x8
      a0: 3d8003e0     	str	q0, [sp]
      a4: bc5ec140     	ldur	s0, [x10, #-0x14]
      a8: 2d7b2949     	ldp	s9, s10, [x10, #-0x28]
      ac: 3d800be0     	str	q0, [sp, #0x20]
      b0: bc5f0140     	ldur	s0, [x10, #-0x10]
      b4: 2d7c3d4c     	ldp	s12, s15, [x10, #-0x20]
      b8: 3d8007e0     	str	q0, [sp, #0x10]
      bc: bc5f4140     	ldur	s0, [x10, #-0xc]
      c0: 3d800fe0     	str	q0, [sp, #0x30]
      c4: bc5f8140     	ldur	s0, [x10, #-0x8]
      c8: 3d8013e0     	str	q0, [sp, #0x40]
      cc: bc5fc140     	ldur	s0, [x10, #-0x4]
      d0: 3d8017e0     	str	q0, [sp, #0x50]
      d4: 4ddfc980     	ld1r	{ v0.4s }, [x12], #4
      d8: 3d8023e0     	str	q0, [sp, #0x80]
      dc: ad7c3520     	ldp	q0, q13, [x9, #-0x80]
      e0: 4f88100e     	fmla	v14.4s, v0.4s, v8.s[0]
      e4: 4f8b1004     	fmla	v4.4s, v0.4s, v11.s[0]
      e8: 4f891010     	fmla	v16.4s, v0.4s, v9.s[0]
      ec: 4f8a1014     	fmla	v20.4s, v0.4s, v10.s[0]
      f0: 4f8c1018     	fmla	v24.4s, v0.4s, v12.s[0]
      f4: 4f8f101c     	fmla	v28.4s, v0.4s, v15.s[0]
      f8: 4f8811a1     	fmla	v1.4s, v13.4s, v8.s[0]
      fc: 4f8b11a5     	fmla	v5.4s, v13.4s, v11.s[0]
     100: 4f8911b1     	fmla	v17.4s, v13.4s, v9.s[0]
     104: 4f8a11b5     	fmla	v21.4s, v13.4s, v10.s[0]
     108: 4f8c11b9     	fmla	v25.4s, v13.4s, v12.s[0]
     10c: 4f8f11bd     	fmla	v29.4s, v13.4s, v15.s[0]
     110: ad7d3520     	ldp	q0, q13, [x9, #-0x60]
     114: 4f8f11bf     	fmla	v31.4s, v13.4s, v15.s[0]
     118: 4f881002     	fmla	v2.4s, v0.4s, v8.s[0]
     11c: 4f8b1006     	fmla	v6.4s, v0.4s, v11.s[0]
     120: 4f891012     	fmla	v18.4s, v0.4s, v9.s[0]
     124: 4f8a1016     	fmla	v22.4s, v0.4s, v10.s[0]
     128: 4f8c101a     	fmla	v26.4s, v0.4s, v12.s[0]
     12c: 4f8f101e     	fmla	v30.4s, v0.4s, v15.s[0]
     130: 4f8811a3     	fmla	v3.4s, v13.4s, v8.s[0]
     134: 4f8b11a7     	fmla	v7.4s, v13.4s, v11.s[0]
     138: 4f8911b3     	fmla	v19.4s, v13.4s, v9.s[0]
     13c: 3d801fff     	str	q31, [sp, #0x70]
     140: 4f8a11b7     	fmla	v23.4s, v13.4s, v10.s[0]
     144: ad7e2120     	ldp	q0, q8, [x9, #-0x40]
     148: 4f8c11bb     	fmla	v27.4s, v13.4s, v12.s[0]
     14c: ad4037ff     	ldp	q31, q13, [sp]
     150: ad412fef     	ldp	q15, q11, [sp, #0x20]
     154: ad4233ea     	ldp	q10, q12, [sp, #0x40]
     158: 4f9f100e     	fmla	v14.4s, v0.4s, v31.s[0]
     15c: 4f8d1010     	fmla	v16.4s, v0.4s, v13.s[0]
     160: 4f8f1004     	fmla	v4.4s, v0.4s, v15.s[0]
     164: 4f8b1014     	fmla	v20.4s, v0.4s, v11.s[0]
     168: 4f8a1018     	fmla	v24.4s, v0.4s, v10.s[0]
     16c: 4f8c101c     	fmla	v28.4s, v0.4s, v12.s[0]
     170: 4f9f1101     	fmla	v1.4s, v8.4s, v31.s[0]
     174: 4f8f1105     	fmla	v5.4s, v8.4s, v15.s[0]
     178: 4f8d1111     	fmla	v17.4s, v8.4s, v13.s[0]
     17c: 4f8b1115     	fmla	v21.4s, v8.4s, v11.s[0]
     180: 4f8a1119     	fmla	v25.4s, v8.4s, v10.s[0]
     184: 4f8c111d     	fmla	v29.4s, v8.4s, v12.s[0]
     188: ad7f2120     	ldp	q0, q8, [x9, #-0x20]
     18c: 4f9f1002     	fmla	v2.4s, v0.4s, v31.s[0]
     190: 4f8f1006     	fmla	v6.4s, v0.4s, v15.s[0]
     194: 3d801bfd     	str	q29, [sp, #0x60]
     198: 4f8d1012     	fmla	v18.4s, v0.4s, v13.s[0]
     19c: 4f8b1016     	fmla	v22.4s, v0.4s, v11.s[0]
     1a0: 4ebc1f9d     	mov	v29.16b, v28.16b
     1a4: 4f8a101a     	fmla	v26.4s, v0.4s, v10.s[0]
     1a8: 4f9f1103     	fmla	v3.4s, v8.4s, v31.s[0]
     1ac: 4f8c101e     	fmla	v30.4s, v0.4s, v12.s[0]
     1b0: 4f8f1107     	fmla	v7.4s, v8.4s, v15.s[0]
     1b4: bd400180     	ldr	s0, [x12]
     1b8: 4f8d1113     	fmla	v19.4s, v8.4s, v13.s[0]
     1bc: 4f8b1117     	fmla	v23.4s, v8.4s, v11.s[0]
     1c0: ad40352b     	ldp	q11, q13, [x9]
     1c4: 3dc023ef     	ldr	q15, [sp, #0x80]
     1c8: 4eba1f5c     	mov	v28.16b, v26.16b
     1cc: 4eb91f3a     	mov	v26.16b, v25.16b
     1d0: 4eb81f19     	mov	v25.16b, v24.16b
     1d4: 4eb61ed8     	mov	v24.16b, v22.16b
     1d8: 4eb51eb6     	mov	v22.16b, v21.16b
     1dc: 4eb41e95     	mov	v21.16b, v20.16b
     1e0: 4eb21e54     	mov	v20.16b, v18.16b
     1e4: 4eb11e32     	mov	v18.16b, v17.16b
     1e8: 4eb01e11     	mov	v17.16b, v16.16b
     1ec: 4ea61cd0     	mov	v16.16b, v6.16b
     1f0: 4ea51ca6     	mov	v6.16b, v5.16b
     1f4: 4ea41c85     	mov	v5.16b, v4.16b
     1f8: 4ea21c44     	mov	v4.16b, v2.16b
     1fc: 4ea11c22     	mov	v2.16b, v1.16b
     200: 4eae1dc1     	mov	v1.16b, v14.16b
     204: 4eaa1d4e     	mov	v14.16b, v10.16b
     208: 2d412949     	ldp	s9, s10, [x10, #0x8]
     20c: 4f8e111b     	fmla	v27.4s, v8.4s, v14.s[0]
     210: 4ea11c2e     	mov	v14.16b, v1.16b
     214: 4ea21c41     	mov	v1.16b, v2.16b
     218: 4ea41c82     	mov	v2.16b, v4.16b
     21c: 4ea51ca4     	mov	v4.16b, v5.16b
     220: 4ea61cc5     	mov	v5.16b, v6.16b
     224: 4eb01e06     	mov	v6.16b, v16.16b
     228: 4eb11e30     	mov	v16.16b, v17.16b
     22c: 4eb21e51     	mov	v17.16b, v18.16b
     230: 4eb41e92     	mov	v18.16b, v20.16b
     234: 4eb51eb4     	mov	v20.16b, v21.16b
     238: 4eb61ed5     	mov	v21.16b, v22.16b
     23c: 4eb81f16     	mov	v22.16b, v24.16b
     240: 4eb91f38     	mov	v24.16b, v25.16b
     244: 4eba1f59     	mov	v25.16b, v26.16b
     248: 4ebc1f9a     	mov	v26.16b, v28.16b
     24c: 4ebd1fbc     	mov	v28.16b, v29.16b
     250: 4e2fcd6e     	fmla	v14.4s, v11.4s, v15.4s
     254: ad437ffd     	ldp	q29, q31, [sp, #0x60]
     258: 4f801164     	fmla	v4.4s, v11.4s, v0.s[0]
     25c: 4f891170     	fmla	v16.4s, v11.4s, v9.s[0]
     260: 4f8a1174     	fmla	v20.4s, v11.4s, v10.s[0]
     264: 4e2fcda1     	fmla	v1.4s, v13.4s, v15.4s
     268: 4f8011a5     	fmla	v5.4s, v13.4s, v0.s[0]
     26c: 4f8c111f     	fmla	v31.4s, v8.4s, v12.s[0]
     270: 2d423148     	ldp	s8, s12, [x10, #0x10]
     274: 4f8911b1     	fmla	v17.4s, v13.4s, v9.s[0]
     278: 4f8a11b5     	fmla	v21.4s, v13.4s, v10.s[0]
     27c: 4f881178     	fmla	v24.4s, v11.4s, v8.s[0]
     280: 4f8c117c     	fmla	v28.4s, v11.4s, v12.s[0]
     284: 4f8811b9     	fmla	v25.4s, v13.4s, v8.s[0]
     288: 4f8c11bd     	fmla	v29.4s, v13.4s, v12.s[0]
     28c: ad41352b     	ldp	q11, q13, [x9, #0x20]
     290: 4e2fcd62     	fmla	v2.4s, v11.4s, v15.4s
     294: 4f801166     	fmla	v6.4s, v11.4s, v0.s[0]
     298: 4e2fcda3     	fmla	v3.4s, v13.4s, v15.4s
     29c: 4f8011a7     	fmla	v7.4s, v13.4s, v0.s[0]
     2a0: 4f891172     	fmla	v18.4s, v11.4s, v9.s[0]
     2a4: 4f8a1176     	fmla	v22.4s, v11.4s, v10.s[0]
     2a8: 4f88117a     	fmla	v26.4s, v11.4s, v8.s[0]
     2ac: 4f8c117e     	fmla	v30.4s, v11.4s, v12.s[0]
     2b0: 4f8911b3     	fmla	v19.4s, v13.4s, v9.s[0]
     2b4: 4f8a11b7     	fmla	v23.4s, v13.4s, v10.s[0]
     2b8: ad422929     	ldp	q9, q10, [x9, #0x40]
     2bc: 4f8811bb     	fmla	v27.4s, v13.4s, v8.s[0]
     2c0: 4f8c11bf     	fmla	v31.4s, v13.4s, v12.s[0]
     2c4: ad432d28     	ldp	q8, q11, [x9, #0x60]
     2c8: 2d433140     	ldp	s0, s12, [x10, #0x18]
     2cc: 91040129     	add	x9, x9, #0x100
     2d0: 4f80112e     	fmla	v14.4s, v9.4s, v0.s[0]
     2d4: 4f801141     	fmla	v1.4s, v10.4s, v0.s[0]
     2d8: 4f801102     	fmla	v2.4s, v8.4s, v0.s[0]
     2dc: 4f801163     	fmla	v3.4s, v11.4s, v0.s[0]
     2e0: 4f8c1124     	fmla	v4.4s, v9.4s, v12.s[0]
     2e4: 4f8c1145     	fmla	v5.4s, v10.4s, v12.s[0]
     2e8: 4f8c1106     	fmla	v6.4s, v8.4s, v12.s[0]
     2ec: 4f8c1167     	fmla	v7.4s, v11.4s, v12.s[0]
     2f0: 2d443140     	ldp	s0, s12, [x10, #0x20]
     2f4: 4f801130     	fmla	v16.4s, v9.4s, v0.s[0]
     2f8: 4f801151     	fmla	v17.4s, v10.4s, v0.s[0]
     2fc: 4f801112     	fmla	v18.4s, v8.4s, v0.s[0]
     300: 4f801173     	fmla	v19.4s, v11.4s, v0.s[0]
     304: 4f8c1134     	fmla	v20.4s, v9.4s, v12.s[0]
     308: 4f8c1155     	fmla	v21.4s, v10.4s, v12.s[0]
     30c: 4f8c1116     	fmla	v22.4s, v8.4s, v12.s[0]
     310: 4f8c1177     	fmla	v23.4s, v11.4s, v12.s[0]
     314: 2d453140     	ldp	s0, s12, [x10, #0x28]
     318: 9101814a     	add	x10, x10, #0x60
     31c: 4f801138     	fmla	v24.4s, v9.4s, v0.s[0]
     320: 4f801159     	fmla	v25.4s, v10.4s, v0.s[0]
     324: 4f80111a     	fmla	v26.4s, v8.4s, v0.s[0]
     328: 4f80117b     	fmla	v27.4s, v11.4s, v0.s[0]
     32c: 4f8c113c     	fmla	v28.4s, v9.4s, v12.s[0]
     330: 4f8c115d     	fmla	v29.4s, v10.4s, v12.s[0]
     334: 4f8c111e     	fmla	v30.4s, v8.4s, v12.s[0]
     338: 4f8c117f     	fmla	v31.4s, v11.4s, v12.s[0]
     33c: 54ffea83     	b.lo	0x8c <sgemm_tile_6x16_varK_cleanup+0x8c>
     340: 121e7008     	and	w8, w0, #0x7ffffffc
     344: 6b00011f     	cmp	w8, w0
     348: 540000ab     	b.lt	0x35c <sgemm_tile_6x16_varK_cleanup+0x35c>
     34c: 1400002f     	b	0x408 <sgemm_tile_6x16_varK_cleanup+0x408>
     350: 2a1f03e8     	mov	w8, wzr
     354: 6b00011f     	cmp	w8, w0
     358: 5400058a     	b.ge	0x408 <sgemm_tile_6x16_varK_cleanup+0x408>
     35c: 52800309     	mov	w9, #0x18               // =24
     360: 9ba9050a     	umaddl	x10, w8, w9, x1
     364: d37c7d09     	ubfiz	x9, x8, #4, #32
     368: 9100314a     	add	x10, x10, #0xc
     36c: 927c6d2b     	and	x11, x9, #0xfffffff0
     370: aa0a03ec     	mov	x12, x10
     374: bc5fc149     	ldur	s9, [x10, #-0x4]
     378: 8b0b084b     	add	x11, x2, x11, lsl #2
     37c: 2d7ea140     	ldp	s0, s8, [x10, #-0xc]
     380: 4ddfc98a     	ld1r	{ v10.4s }, [x12], #4
     384: 11000508     	add	w8, w8, #0x1
     388: ad40316b     	ldp	q11, q12, [x11]
     38c: 6b08001f     	cmp	w0, w8
     390: ad413d6d     	ldp	q13, q15, [x11, #0x20]
     394: 91004129     	add	x9, x9, #0x10
     398: 4f80116e     	fmla	v14.4s, v11.4s, v0.s[0]
     39c: 4f801181     	fmla	v1.4s, v12.4s, v0.s[0]
     3a0: 4f8011a2     	fmla	v2.4s, v13.4s, v0.s[0]
     3a4: 4f8011e3     	fmla	v3.4s, v15.4s, v0.s[0]
     3a8: bd400180     	ldr	s0, [x12]
     3ac: 4f881164     	fmla	v4.4s, v11.4s, v8.s[0]
     3b0: 4f881185     	fmla	v5.4s, v12.4s, v8.s[0]
     3b4: 4f8811a6     	fmla	v6.4s, v13.4s, v8.s[0]
     3b8: 4f8811e7     	fmla	v7.4s, v15.4s, v8.s[0]
     3bc: bd400948     	ldr	s8, [x10, #0x8]
     3c0: 4f891170     	fmla	v16.4s, v11.4s, v9.s[0]
     3c4: 4f891191     	fmla	v17.4s, v12.4s, v9.s[0]
     3c8: 9100614a     	add	x10, x10, #0x18
     3cc: 4f8911b2     	fmla	v18.4s, v13.4s, v9.s[0]
     3d0: 4f8911f3     	fmla	v19.4s, v15.4s, v9.s[0]
     3d4: 4e2acd74     	fmla	v20.4s, v11.4s, v10.4s
     3d8: 4e2acd95     	fmla	v21.4s, v12.4s, v10.4s
     3dc: 4e2acdb6     	fmla	v22.4s, v13.4s, v10.4s
     3e0: 4e2acdf7     	fmla	v23.4s, v15.4s, v10.4s
     3e4: 4f801178     	fmla	v24.4s, v11.4s, v0.s[0]
     3e8: 4f801199     	fmla	v25.4s, v12.4s, v0.s[0]
     3ec: 4f8011ba     	fmla	v26.4s, v13.4s, v0.s[0]
     3f0: 4f8011fb     	fmla	v27.4s, v15.4s, v0.s[0]
     3f4: 4f88117c     	fmla	v28.4s, v11.4s, v8.s[0]
     3f8: 4f88119d     	fmla	v29.4s, v12.4s, v8.s[0]
     3fc: 4f8811be     	fmla	v30.4s, v13.4s, v8.s[0]
     400: 4f8811ff     	fmla	v31.4s, v15.4s, v8.s[0]
     404: 54fffb4c     	b.gt	0x36c <sgemm_tile_6x16_varK_cleanup+0x36c>
     408: ad00046e     	stp	q14, q1, [x3]
     40c: 6d4c23e9     	ldp	d9, d8, [sp, #0xc0]
     410: 6d4b2beb     	ldp	d11, d10, [sp, #0xb0]
     414: ad010c62     	stp	q2, q3, [x3, #0x20]
     418: ad021464     	stp	q4, q5, [x3, #0x40]
     41c: 6d4a33ed     	ldp	d13, d12, [sp, #0xa0]
     420: ad031c66     	stp	q6, q7, [x3, #0x60]
     424: 6d493bef     	ldp	d15, d14, [sp, #0x90]
     428: ad044470     	stp	q16, q17, [x3, #0x80]
     42c: ad054c72     	stp	q18, q19, [x3, #0xa0]
     430: ad065474     	stp	q20, q21, [x3, #0xc0]
     434: ad075c76     	stp	q22, q23, [x3, #0xe0]
     438: ad086478     	stp	q24, q25, [x3, #0x100]
     43c: ad096c7a     	stp	q26, q27, [x3, #0x120]
     440: ad0a747c     	stp	q28, q29, [x3, #0x140]
     444: ad0b7c7e     	stp	q30, q31, [x3, #0x160]
     448: 910343ff     	add	sp, sp, #0xd0
     44c: d65f03c0     	ret
