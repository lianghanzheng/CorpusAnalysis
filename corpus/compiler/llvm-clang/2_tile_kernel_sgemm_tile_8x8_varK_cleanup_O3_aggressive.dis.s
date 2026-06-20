
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_8x8_varK_cleanup>:
       0: d10243ff     	sub	sp, sp, #0x90
       4: 6d053bef     	stp	d15, d14, [sp, #0x50]
       8: 6d0633ed     	stp	d13, d12, [sp, #0x60]
       c: 6d072beb     	stp	d11, d10, [sp, #0x70]
      10: 6d0823e9     	stp	d9, d8, [sp, #0x80]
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
      58: 54000dab     	b.lt	0x20c <sgemm_tile_8x8_varK_cleanup+0x20c>
      5c: 2a0003e8     	mov	w8, w0
      60: 91010029     	add	x9, x1, #0x40
      64: 9101004a     	add	x10, x2, #0x40
      68: 5280006b     	mov	w11, #0x3               // =3
      6c: 2d7b252d     	ldp	s13, s9, [x9, #-0x28]
      70: aa0903ec     	mov	x12, x9
      74: 2d7c013b     	ldp	s27, s0, [x9, #-0x20]
      78: 9100116b     	add	x11, x11, #0x4
      7c: 2d78293e     	ldp	s30, s10, [x9, #-0x40]
      80: eb08017f     	cmp	x11, x8
      84: 2d79752c     	ldp	s12, s29, [x9, #-0x38]
      88: bc5fc12f     	ldur	s15, [x9, #-0x4]
      8c: ad0003e9     	stp	q9, q0, [sp]
      90: bc5e8120     	ldur	s0, [x9, #-0x18]
      94: 2d7a613c     	ldp	s28, s24, [x9, #-0x30]
      98: 3d800be0     	str	q0, [sp, #0x20]
      9c: 2d7dfd20     	ldp	s0, s31, [x9, #-0x14]
      a0: 2d7ead28     	ldp	s8, s11, [x9, #-0xc]
      a4: 3d800fe0     	str	q0, [sp, #0x30]
      a8: 4ddfc980     	ld1r	{ v0.4s }, [x12], #4
      ac: 3d8013e0     	str	q0, [sp, #0x40]
      b0: ad7e6540     	ldp	q0, q25, [x10, #-0x40]
      b4: 4f9e100e     	fmla	v14.4s, v0.4s, v30.s[0]
      b8: 4f8a1002     	fmla	v2.4s, v0.4s, v10.s[0]
      bc: 4f8c1004     	fmla	v4.4s, v0.4s, v12.s[0]
      c0: 4f9d1006     	fmla	v6.4s, v0.4s, v29.s[0]
      c4: 4f9c1010     	fmla	v16.4s, v0.4s, v28.s[0]
      c8: 4f981012     	fmla	v18.4s, v0.4s, v24.s[0]
      cc: 4f8d1014     	fmla	v20.4s, v0.4s, v13.s[0]
      d0: 4f891016     	fmla	v22.4s, v0.4s, v9.s[0]
      d4: 4f8a1323     	fmla	v3.4s, v25.4s, v10.s[0]
      d8: ad7f015a     	ldp	q26, q0, [x10, #-0x20]
      dc: ad40abe9     	ldp	q9, q10, [sp, #0x10]
      e0: 4f9e1321     	fmla	v1.4s, v25.4s, v30.s[0]
      e4: 3dc00ffe     	ldr	q30, [sp, #0x30]
      e8: 4f8c1325     	fmla	v5.4s, v25.4s, v12.s[0]
      ec: 4f9d1327     	fmla	v7.4s, v25.4s, v29.s[0]
      f0: 4f9b134e     	fmla	v14.4s, v26.4s, v27.s[0]
      f4: 4f9f1350     	fmla	v16.4s, v26.4s, v31.s[0]
      f8: 4f891342     	fmla	v2.4s, v26.4s, v9.s[0]
      fc: 4f8a1344     	fmla	v4.4s, v26.4s, v10.s[0]
     100: 4f9e1346     	fmla	v6.4s, v26.4s, v30.s[0]
     104: 4f881352     	fmla	v18.4s, v26.4s, v8.s[0]
     108: 4f8b1354     	fmla	v20.4s, v26.4s, v11.s[0]
     10c: 4f8f1356     	fmla	v22.4s, v26.4s, v15.s[0]
     110: 3dc003fa     	ldr	q26, [sp]
     114: 4f9c1331     	fmla	v17.4s, v25.4s, v28.s[0]
     118: 4f8d1335     	fmla	v21.4s, v25.4s, v13.s[0]
     11c: 4f981333     	fmla	v19.4s, v25.4s, v24.s[0]
     120: 4f9a1337     	fmla	v23.4s, v25.4s, v26.s[0]
     124: bd400198     	ldr	s24, [x12]
     128: 4f9b1001     	fmla	v1.4s, v0.4s, v27.s[0]
     12c: 4f891003     	fmla	v3.4s, v0.4s, v9.s[0]
     130: 3dc013e9     	ldr	q9, [sp, #0x40]
     134: 4f8a1005     	fmla	v5.4s, v0.4s, v10.s[0]
     138: 4f9e1007     	fmla	v7.4s, v0.4s, v30.s[0]
     13c: 4f9f1011     	fmla	v17.4s, v0.4s, v31.s[0]
     140: 4f8b1015     	fmla	v21.4s, v0.4s, v11.s[0]
     144: ad407d5d     	ldp	q29, q31, [x10]
     148: 4f881013     	fmla	v19.4s, v0.4s, v8.s[0]
     14c: 2d416939     	ldp	s25, s26, [x9, #0x8]
     150: 4f8f1017     	fmla	v23.4s, v0.4s, v15.s[0]
     154: 2d432120     	ldp	s0, s8, [x9, #0x18]
     158: 4e29cfae     	fmla	v14.4s, v29.4s, v9.4s
     15c: 4f9813a2     	fmla	v2.4s, v29.4s, v24.s[0]
     160: 4e29cfe1     	fmla	v1.4s, v31.4s, v9.4s
     164: 4f9813e3     	fmla	v3.4s, v31.4s, v24.s[0]
     168: 4f9913a4     	fmla	v4.4s, v29.4s, v25.s[0]
     16c: 4f9a13a6     	fmla	v6.4s, v29.4s, v26.s[0]
     170: 4f8013b4     	fmla	v20.4s, v29.4s, v0.s[0]
     174: 4f9913e5     	fmla	v5.4s, v31.4s, v25.s[0]
     178: 4f9a13e7     	fmla	v7.4s, v31.4s, v26.s[0]
     17c: ad416959     	ldp	q25, q26, [x10, #0x20]
     180: 4f8013f5     	fmla	v21.4s, v31.4s, v0.s[0]
     184: 2d440138     	ldp	s24, s0, [x9, #0x20]
     188: 2d42793c     	ldp	s28, s30, [x9, #0x10]
     18c: 4f8813b6     	fmla	v22.4s, v29.4s, v8.s[0]
     190: 4f8813f7     	fmla	v23.4s, v31.4s, v8.s[0]
     194: 9102014a     	add	x10, x10, #0x80
     198: 4f98132e     	fmla	v14.4s, v25.4s, v24.s[0]
     19c: 4f981341     	fmla	v1.4s, v26.4s, v24.s[0]
     1a0: 4f801322     	fmla	v2.4s, v25.4s, v0.s[0]
     1a4: 4f801343     	fmla	v3.4s, v26.4s, v0.s[0]
     1a8: 2d450138     	ldp	s24, s0, [x9, #0x28]
     1ac: 4f9c13b0     	fmla	v16.4s, v29.4s, v28.s[0]
     1b0: 4f9e13b2     	fmla	v18.4s, v29.4s, v30.s[0]
     1b4: 4f9c13f1     	fmla	v17.4s, v31.4s, v28.s[0]
     1b8: 4f9e13f3     	fmla	v19.4s, v31.4s, v30.s[0]
     1bc: 4f981324     	fmla	v4.4s, v25.4s, v24.s[0]
     1c0: 4f981345     	fmla	v5.4s, v26.4s, v24.s[0]
     1c4: 4f801326     	fmla	v6.4s, v25.4s, v0.s[0]
     1c8: 4f801347     	fmla	v7.4s, v26.4s, v0.s[0]
     1cc: 2d460138     	ldp	s24, s0, [x9, #0x30]
     1d0: 4f981330     	fmla	v16.4s, v25.4s, v24.s[0]
     1d4: 4f981351     	fmla	v17.4s, v26.4s, v24.s[0]
     1d8: 4f801332     	fmla	v18.4s, v25.4s, v0.s[0]
     1dc: 4f801353     	fmla	v19.4s, v26.4s, v0.s[0]
     1e0: 2d470138     	ldp	s24, s0, [x9, #0x38]
     1e4: 91020129     	add	x9, x9, #0x80
     1e8: 4f981334     	fmla	v20.4s, v25.4s, v24.s[0]
     1ec: 4f981355     	fmla	v21.4s, v26.4s, v24.s[0]
     1f0: 4f801336     	fmla	v22.4s, v25.4s, v0.s[0]
     1f4: 4f801357     	fmla	v23.4s, v26.4s, v0.s[0]
     1f8: 54fff3a3     	b.lo	0x6c <sgemm_tile_8x8_varK_cleanup+0x6c>
     1fc: 121e7008     	and	w8, w0, #0x7ffffffc
     200: 6b00011f     	cmp	w8, w0
     204: 540000ab     	b.lt	0x218 <sgemm_tile_8x8_varK_cleanup+0x218>
     208: 1400003d     	b	0x2fc <sgemm_tile_8x8_varK_cleanup+0x2fc>
     20c: 2a1f03e8     	mov	w8, wzr
     210: 6b0003ff     	cmp	wzr, w0
     214: 5400074a     	b.ge	0x2fc <sgemm_tile_8x8_varK_cleanup+0x2fc>
     218: 528000e9     	mov	w9, #0x7                // =7
     21c: 2a080d29     	orr	w9, w9, w8, lsl #3
     220: 5100192b     	sub	w11, w9, #0x6
     224: 5100092e     	sub	w14, w9, #0x2
     228: 51001d2a     	sub	w10, w9, #0x7
     22c: 51000d2c     	sub	w12, w9, #0x3
     230: d37e7d6f     	ubfiz	x15, x11, #2, #32
     234: d37e7dcb     	ubfiz	x11, x14, #2, #32
     238: bc6a5840     	ldr	s0, [x2, w10, uxtw #2]
     23c: bc6c5858     	ldr	s24, [x2, w12, uxtw #2]
     240: 5100152d     	sub	w13, w9, #0x5
     244: 5100052e     	sub	w14, w9, #0x1
     248: 8b0f0050     	add	x16, x2, x15
     24c: 8b0b0051     	add	x17, x2, x11
     250: d37e7dad     	ubfiz	x13, x13, #2, #32
     254: d37e7dce     	ubfiz	x14, x14, #2, #32
     258: 0d409200     	ld1	{ v0.s }[1], [x16]
     25c: 0d409238     	ld1	{ v24.s }[1], [x17]
     260: 51001130     	sub	w16, w9, #0x4
     264: d37e7d31     	ubfiz	x17, x9, #2, #32
     268: 8b0d0052     	add	x18, x2, x13
     26c: 8b0e0044     	add	x4, x2, x14
     270: d37e7e10     	ubfiz	x16, x16, #2, #32
     274: 4d408240     	ld1	{ v0.s }[2], [x18]
     278: 8b110052     	add	x18, x2, x17
     27c: bc6a5839     	ldr	s25, [x1, w10, uxtw #2]
     280: 4d408098     	ld1	{ v24.s }[2], [x4]
     284: 8b100044     	add	x4, x2, x16
     288: bc6f683a     	ldr	s26, [x1, x15]
     28c: bc6d683c     	ldr	s28, [x1, x13]
     290: 11000508     	add	w8, w8, #0x1
     294: 11002129     	add	w9, w9, #0x8
     298: 4d409080     	ld1	{ v0.s }[3], [x4]
     29c: 6b08001f     	cmp	w0, w8
     2a0: 4d409258     	ld1	{ v24.s }[3], [x18]
     2a4: 4f99100e     	fmla	v14.4s, v0.4s, v25.s[0]
     2a8: 4f9a1002     	fmla	v2.4s, v0.4s, v26.s[0]
     2ac: 4f991301     	fmla	v1.4s, v24.4s, v25.s[0]
     2b0: bc706839     	ldr	s25, [x1, x16]
     2b4: 4f9a1303     	fmla	v3.4s, v24.4s, v26.s[0]
     2b8: bc6c583a     	ldr	s26, [x1, w12, uxtw #2]
     2bc: 4f9c1004     	fmla	v4.4s, v0.4s, v28.s[0]
     2c0: 4f9c1305     	fmla	v5.4s, v24.4s, v28.s[0]
     2c4: bc6b683c     	ldr	s28, [x1, x11]
     2c8: 4f991006     	fmla	v6.4s, v0.4s, v25.s[0]
     2cc: 4f991307     	fmla	v7.4s, v24.4s, v25.s[0]
     2d0: bc6e6839     	ldr	s25, [x1, x14]
     2d4: 4f9a1010     	fmla	v16.4s, v0.4s, v26.s[0]
     2d8: 4f9a1311     	fmla	v17.4s, v24.4s, v26.s[0]
     2dc: bc71683a     	ldr	s26, [x1, x17]
     2e0: 4f9c1012     	fmla	v18.4s, v0.4s, v28.s[0]
     2e4: 4f9c1313     	fmla	v19.4s, v24.4s, v28.s[0]
     2e8: 4f991014     	fmla	v20.4s, v0.4s, v25.s[0]
     2ec: 4f991315     	fmla	v21.4s, v24.4s, v25.s[0]
     2f0: 4f9a1016     	fmla	v22.4s, v0.4s, v26.s[0]
     2f4: 4f9a1317     	fmla	v23.4s, v24.4s, v26.s[0]
     2f8: 54fff94c     	b.gt	0x220 <sgemm_tile_8x8_varK_cleanup+0x220>
     2fc: ad00046e     	stp	q14, q1, [x3]
     300: 6d4823e9     	ldp	d9, d8, [sp, #0x80]
     304: 6d472beb     	ldp	d11, d10, [sp, #0x70]
     308: ad010c62     	stp	q2, q3, [x3, #0x20]
     30c: ad021464     	stp	q4, q5, [x3, #0x40]
     310: 6d4633ed     	ldp	d13, d12, [sp, #0x60]
     314: ad031c66     	stp	q6, q7, [x3, #0x60]
     318: 6d453bef     	ldp	d15, d14, [sp, #0x50]
     31c: ad044470     	stp	q16, q17, [x3, #0x80]
     320: ad054c72     	stp	q18, q19, [x3, #0xa0]
     324: ad065474     	stp	q20, q21, [x3, #0xc0]
     328: ad075c76     	stp	q22, q23, [x3, #0xe0]
     32c: 910243ff     	add	sp, sp, #0x90
     330: d65f03c0     	ret
