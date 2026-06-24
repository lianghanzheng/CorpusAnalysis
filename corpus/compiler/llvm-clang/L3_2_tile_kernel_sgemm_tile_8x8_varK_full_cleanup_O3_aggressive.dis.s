
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_8x8_varK_full_cleanup>:
       0: d10743ff     	sub	sp, sp, #0x1d0
       4: 6d153bef     	stp	d15, d14, [sp, #0x150]
       8: 6d1633ed     	stp	d13, d12, [sp, #0x160]
       c: 6d172beb     	stp	d11, d10, [sp, #0x170]
      10: 6d1823e9     	stp	d9, d8, [sp, #0x180]
      14: a9197bfd     	stp	x29, x30, [sp, #0x190]
      18: a91a5ffc     	stp	x28, x23, [sp, #0x1a0]
      1c: a91b57f6     	stp	x22, x21, [sp, #0x1b0]
      20: a91c4ff4     	stp	x20, x19, [sp, #0x1c0]
      24: 910643fd     	add	x29, sp, #0x190
      28: 6f00e40e     	movi	v14.2d, #0000000000000000
      2c: 6f00e401     	movi	v1.2d, #0000000000000000
      30: aa0503f3     	mov	x19, x5
      34: 6f00e402     	movi	v2.2d, #0000000000000000
      38: 6f00e403     	movi	v3.2d, #0000000000000000
      3c: 7100105f     	cmp	w2, #0x4
      40: 6f00e404     	movi	v4.2d, #0000000000000000
      44: 6f00e405     	movi	v5.2d, #0000000000000000
      48: 6f00e406     	movi	v6.2d, #0000000000000000
      4c: 6f00e407     	movi	v7.2d, #0000000000000000
      50: 6f00e410     	movi	v16.2d, #0000000000000000
      54: 6f00e411     	movi	v17.2d, #0000000000000000
      58: ad02bbee     	stp	q14, q14, [sp, #0x50]
      5c: 6f00e412     	movi	v18.2d, #0000000000000000
      60: 6f00e413     	movi	v19.2d, #0000000000000000
      64: ad03bbee     	stp	q14, q14, [sp, #0x70]
      68: 6f00e414     	movi	v20.2d, #0000000000000000
      6c: 6f00e415     	movi	v21.2d, #0000000000000000
      70: ad04bbee     	stp	q14, q14, [sp, #0x90]
      74: 6f00e416     	movi	v22.2d, #0000000000000000
      78: 6f00e417     	movi	v23.2d, #0000000000000000
      7c: ad05bbee     	stp	q14, q14, [sp, #0xb0]
      80: ad06bbee     	stp	q14, q14, [sp, #0xd0]
      84: ad07bbee     	stp	q14, q14, [sp, #0xf0]
      88: ad08bbee     	stp	q14, q14, [sp, #0x110]
      8c: ad09bbee     	stp	q14, q14, [sp, #0x130]
      90: 54000ecb     	b.lt	0x268 <sgemm_tile_8x8_varK_full_cleanup+0x268>
      94: 2a0203e8     	mov	w8, w2
      98: 91010069     	add	x9, x3, #0x40
      9c: 9101008a     	add	x10, x4, #0x40
      a0: 5280006b     	mov	w11, #0x3               // =3
      a4: 2d7b252d     	ldp	s13, s9, [x9, #-0x28]
      a8: aa0903ec     	mov	x12, x9
      ac: 2d7c013b     	ldp	s27, s0, [x9, #-0x20]
      b0: 9100116b     	add	x11, x11, #0x4
      b4: 2d78293e     	ldp	s30, s10, [x9, #-0x40]
      b8: eb08017f     	cmp	x11, x8
      bc: 2d79752c     	ldp	s12, s29, [x9, #-0x38]
      c0: bc5fc12f     	ldur	s15, [x9, #-0x4]
      c4: ad0003e9     	stp	q9, q0, [sp]
      c8: bc5e8120     	ldur	s0, [x9, #-0x18]
      cc: 2d7a613c     	ldp	s28, s24, [x9, #-0x30]
      d0: 3d800be0     	str	q0, [sp, #0x20]
      d4: 2d7dfd20     	ldp	s0, s31, [x9, #-0x14]
      d8: 2d7ead28     	ldp	s8, s11, [x9, #-0xc]
      dc: 3d800fe0     	str	q0, [sp, #0x30]
      e0: 4ddfc980     	ld1r	{ v0.4s }, [x12], #4
      e4: 3d8013e0     	str	q0, [sp, #0x40]
      e8: ad7e6540     	ldp	q0, q25, [x10, #-0x40]
      ec: 4f9e100e     	fmla	v14.4s, v0.4s, v30.s[0]
      f0: 4f8a1002     	fmla	v2.4s, v0.4s, v10.s[0]
      f4: 4f8c1004     	fmla	v4.4s, v0.4s, v12.s[0]
      f8: 4f9d1006     	fmla	v6.4s, v0.4s, v29.s[0]
      fc: 4f9c1010     	fmla	v16.4s, v0.4s, v28.s[0]
     100: 4f981012     	fmla	v18.4s, v0.4s, v24.s[0]
     104: 4f8d1014     	fmla	v20.4s, v0.4s, v13.s[0]
     108: 4f891016     	fmla	v22.4s, v0.4s, v9.s[0]
     10c: 4f8a1323     	fmla	v3.4s, v25.4s, v10.s[0]
     110: ad7f015a     	ldp	q26, q0, [x10, #-0x20]
     114: ad40abe9     	ldp	q9, q10, [sp, #0x10]
     118: 4f9e1321     	fmla	v1.4s, v25.4s, v30.s[0]
     11c: 3dc00ffe     	ldr	q30, [sp, #0x30]
     120: 4f8c1325     	fmla	v5.4s, v25.4s, v12.s[0]
     124: 4f9d1327     	fmla	v7.4s, v25.4s, v29.s[0]
     128: 4f9b134e     	fmla	v14.4s, v26.4s, v27.s[0]
     12c: 4f9f1350     	fmla	v16.4s, v26.4s, v31.s[0]
     130: 4f891342     	fmla	v2.4s, v26.4s, v9.s[0]
     134: 4f8a1344     	fmla	v4.4s, v26.4s, v10.s[0]
     138: 4f9e1346     	fmla	v6.4s, v26.4s, v30.s[0]
     13c: 4f881352     	fmla	v18.4s, v26.4s, v8.s[0]
     140: 4f8b1354     	fmla	v20.4s, v26.4s, v11.s[0]
     144: 4f8f1356     	fmla	v22.4s, v26.4s, v15.s[0]
     148: 3dc003fa     	ldr	q26, [sp]
     14c: 4f9c1331     	fmla	v17.4s, v25.4s, v28.s[0]
     150: 4f8d1335     	fmla	v21.4s, v25.4s, v13.s[0]
     154: 4f981333     	fmla	v19.4s, v25.4s, v24.s[0]
     158: 4f9a1337     	fmla	v23.4s, v25.4s, v26.s[0]
     15c: bd400198     	ldr	s24, [x12]
     160: 4f9b1001     	fmla	v1.4s, v0.4s, v27.s[0]
     164: 4f891003     	fmla	v3.4s, v0.4s, v9.s[0]
     168: 3dc013e9     	ldr	q9, [sp, #0x40]
     16c: 4f8a1005     	fmla	v5.4s, v0.4s, v10.s[0]
     170: 4f9e1007     	fmla	v7.4s, v0.4s, v30.s[0]
     174: 4f9f1011     	fmla	v17.4s, v0.4s, v31.s[0]
     178: 4f8b1015     	fmla	v21.4s, v0.4s, v11.s[0]
     17c: ad407d5d     	ldp	q29, q31, [x10]
     180: 4f881013     	fmla	v19.4s, v0.4s, v8.s[0]
     184: 2d416939     	ldp	s25, s26, [x9, #0x8]
     188: 4f8f1017     	fmla	v23.4s, v0.4s, v15.s[0]
     18c: 2d432120     	ldp	s0, s8, [x9, #0x18]
     190: 4e29cfae     	fmla	v14.4s, v29.4s, v9.4s
     194: 4f9813a2     	fmla	v2.4s, v29.4s, v24.s[0]
     198: 4e29cfe1     	fmla	v1.4s, v31.4s, v9.4s
     19c: 4f9813e3     	fmla	v3.4s, v31.4s, v24.s[0]
     1a0: 4f9913a4     	fmla	v4.4s, v29.4s, v25.s[0]
     1a4: 4f9a13a6     	fmla	v6.4s, v29.4s, v26.s[0]
     1a8: 4f8013b4     	fmla	v20.4s, v29.4s, v0.s[0]
     1ac: 4f9913e5     	fmla	v5.4s, v31.4s, v25.s[0]
     1b0: 4f9a13e7     	fmla	v7.4s, v31.4s, v26.s[0]
     1b4: ad416959     	ldp	q25, q26, [x10, #0x20]
     1b8: 4f8013f5     	fmla	v21.4s, v31.4s, v0.s[0]
     1bc: 2d440138     	ldp	s24, s0, [x9, #0x20]
     1c0: 2d42793c     	ldp	s28, s30, [x9, #0x10]
     1c4: 4f8813b6     	fmla	v22.4s, v29.4s, v8.s[0]
     1c8: 4f8813f7     	fmla	v23.4s, v31.4s, v8.s[0]
     1cc: 9102014a     	add	x10, x10, #0x80
     1d0: 4f98132e     	fmla	v14.4s, v25.4s, v24.s[0]
     1d4: 4f981341     	fmla	v1.4s, v26.4s, v24.s[0]
     1d8: 4f801322     	fmla	v2.4s, v25.4s, v0.s[0]
     1dc: 4f801343     	fmla	v3.4s, v26.4s, v0.s[0]
     1e0: 2d450138     	ldp	s24, s0, [x9, #0x28]
     1e4: 4f9c13b0     	fmla	v16.4s, v29.4s, v28.s[0]
     1e8: 4f9e13b2     	fmla	v18.4s, v29.4s, v30.s[0]
     1ec: 4f9c13f1     	fmla	v17.4s, v31.4s, v28.s[0]
     1f0: 4f9e13f3     	fmla	v19.4s, v31.4s, v30.s[0]
     1f4: 4f981324     	fmla	v4.4s, v25.4s, v24.s[0]
     1f8: 4f981345     	fmla	v5.4s, v26.4s, v24.s[0]
     1fc: 4f801326     	fmla	v6.4s, v25.4s, v0.s[0]
     200: 4f801347     	fmla	v7.4s, v26.4s, v0.s[0]
     204: 2d460138     	ldp	s24, s0, [x9, #0x30]
     208: 4f981330     	fmla	v16.4s, v25.4s, v24.s[0]
     20c: 4f981351     	fmla	v17.4s, v26.4s, v24.s[0]
     210: 4f801332     	fmla	v18.4s, v25.4s, v0.s[0]
     214: 4f801353     	fmla	v19.4s, v26.4s, v0.s[0]
     218: 2d470138     	ldp	s24, s0, [x9, #0x38]
     21c: 91020129     	add	x9, x9, #0x80
     220: 4f981334     	fmla	v20.4s, v25.4s, v24.s[0]
     224: 4f981355     	fmla	v21.4s, v26.4s, v24.s[0]
     228: 4f801336     	fmla	v22.4s, v25.4s, v0.s[0]
     22c: 4f801357     	fmla	v23.4s, v26.4s, v0.s[0]
     230: 54fff3a3     	b.lo	0xa4 <sgemm_tile_8x8_varK_full_cleanup+0xa4>
     234: 121e7048     	and	w8, w2, #0x7ffffffc
     238: ad030be1     	stp	q1, q2, [sp, #0x60]
     23c: ad0413e3     	stp	q3, q4, [sp, #0x80]
     240: ad051be5     	stp	q5, q6, [sp, #0xa0]
     244: ad0643e7     	stp	q7, q16, [sp, #0xc0]
     248: ad074bf1     	stp	q17, q18, [sp, #0xe0]
     24c: ad0853f3     	stp	q19, q20, [sp, #0x100]
     250: ad095bf5     	stp	q21, q22, [sp, #0x120]
     254: 3d8053f7     	str	q23, [sp, #0x140]
     258: 3d8017ee     	str	q14, [sp, #0x50]
     25c: 6b02011f     	cmp	w8, w2
     260: 540000ab     	b.lt	0x274 <sgemm_tile_8x8_varK_full_cleanup+0x274>
     264: 14000045     	b	0x378 <sgemm_tile_8x8_varK_full_cleanup+0x378>
     268: 2a1f03e8     	mov	w8, wzr
     26c: 6b0203ff     	cmp	wzr, w2
     270: 5400084a     	b.ge	0x378 <sgemm_tile_8x8_varK_full_cleanup+0x378>
     274: 528000e9     	mov	w9, #0x7                // =7
     278: 2a080d29     	orr	w9, w9, w8, lsl #3
     27c: 5100192b     	sub	w11, w9, #0x6
     280: 5100092e     	sub	w14, w9, #0x2
     284: 51001d2a     	sub	w10, w9, #0x7
     288: 51000d2c     	sub	w12, w9, #0x3
     28c: d37e7d6f     	ubfiz	x15, x11, #2, #32
     290: d37e7dcb     	ubfiz	x11, x14, #2, #32
     294: bc6a5880     	ldr	s0, [x4, w10, uxtw #2]
     298: bc6c5898     	ldr	s24, [x4, w12, uxtw #2]
     29c: 5100152d     	sub	w13, w9, #0x5
     2a0: 5100052e     	sub	w14, w9, #0x1
     2a4: 8b0f0090     	add	x16, x4, x15
     2a8: 8b0b0091     	add	x17, x4, x11
     2ac: d37e7dad     	ubfiz	x13, x13, #2, #32
     2b0: d37e7dce     	ubfiz	x14, x14, #2, #32
     2b4: 0d409200     	ld1	{ v0.s }[1], [x16]
     2b8: 0d409238     	ld1	{ v24.s }[1], [x17]
     2bc: 51001130     	sub	w16, w9, #0x4
     2c0: d37e7d31     	ubfiz	x17, x9, #2, #32
     2c4: 8b0d0092     	add	x18, x4, x13
     2c8: 8b0e0085     	add	x5, x4, x14
     2cc: d37e7e10     	ubfiz	x16, x16, #2, #32
     2d0: 4d408240     	ld1	{ v0.s }[2], [x18]
     2d4: 8b110092     	add	x18, x4, x17
     2d8: bc6a5879     	ldr	s25, [x3, w10, uxtw #2]
     2dc: 4d4080b8     	ld1	{ v24.s }[2], [x5]
     2e0: 8b100085     	add	x5, x4, x16
     2e4: bc6f687a     	ldr	s26, [x3, x15]
     2e8: bc6d687c     	ldr	s28, [x3, x13]
     2ec: 11000508     	add	w8, w8, #0x1
     2f0: 11002129     	add	w9, w9, #0x8
     2f4: 4d4090a0     	ld1	{ v0.s }[3], [x5]
     2f8: 6b08005f     	cmp	w2, w8
     2fc: 4d409258     	ld1	{ v24.s }[3], [x18]
     300: 4f99100e     	fmla	v14.4s, v0.4s, v25.s[0]
     304: 4f9a1002     	fmla	v2.4s, v0.4s, v26.s[0]
     308: 4f991301     	fmla	v1.4s, v24.4s, v25.s[0]
     30c: bc706879     	ldr	s25, [x3, x16]
     310: 4f9a1303     	fmla	v3.4s, v24.4s, v26.s[0]
     314: bc6c587a     	ldr	s26, [x3, w12, uxtw #2]
     318: 4f9c1004     	fmla	v4.4s, v0.4s, v28.s[0]
     31c: 4f9c1305     	fmla	v5.4s, v24.4s, v28.s[0]
     320: bc6b687c     	ldr	s28, [x3, x11]
     324: 4f991006     	fmla	v6.4s, v0.4s, v25.s[0]
     328: 4f991307     	fmla	v7.4s, v24.4s, v25.s[0]
     32c: bc6e6879     	ldr	s25, [x3, x14]
     330: 4f9a1010     	fmla	v16.4s, v0.4s, v26.s[0]
     334: 4f9a1311     	fmla	v17.4s, v24.4s, v26.s[0]
     338: bc71687a     	ldr	s26, [x3, x17]
     33c: 4f9c1012     	fmla	v18.4s, v0.4s, v28.s[0]
     340: 4f9c1313     	fmla	v19.4s, v24.4s, v28.s[0]
     344: 4f991014     	fmla	v20.4s, v0.4s, v25.s[0]
     348: 4f991315     	fmla	v21.4s, v24.4s, v25.s[0]
     34c: 4f9a1016     	fmla	v22.4s, v0.4s, v26.s[0]
     350: 4f9a1317     	fmla	v23.4s, v24.4s, v26.s[0]
     354: 54fff94c     	b.gt	0x27c <sgemm_tile_8x8_varK_full_cleanup+0x27c>
     358: ad0287ee     	stp	q14, q1, [sp, #0x50]
     35c: ad038fe2     	stp	q2, q3, [sp, #0x70]
     360: ad0497e4     	stp	q4, q5, [sp, #0x90]
     364: ad059fe6     	stp	q6, q7, [sp, #0xb0]
     368: ad06c7f0     	stp	q16, q17, [sp, #0xd0]
     36c: ad07cff2     	stp	q18, q19, [sp, #0xf0]
     370: ad08d7f4     	stp	q20, q21, [sp, #0x110]
     374: ad09dff6     	stp	q22, q23, [sp, #0x130]
     378: 7100041f     	cmp	w0, #0x1
     37c: 540001eb     	b.lt	0x3b8 <sgemm_tile_8x8_varK_full_cleanup+0x3b8>
     380: 7100043f     	cmp	w1, #0x1
     384: 540001ab     	b.lt	0x3b8 <sgemm_tile_8x8_varK_full_cleanup+0x3b8>
     388: 937e7cd6     	sbfiz	x22, x6, #2, #32
     38c: d37e7c34     	ubfiz	x20, x1, #2, #32
     390: 2a0003f7     	mov	w23, w0
     394: 910143f5     	add	x21, sp, #0x50
     398: aa1303e0     	mov	x0, x19
     39c: aa1503e1     	mov	x1, x21
     3a0: aa1403e2     	mov	x2, x20
     3a4: 94000000     	bl	0x3a4 <sgemm_tile_8x8_varK_full_cleanup+0x3a4>
     3a8: f10006f7     	subs	x23, x23, #0x1
     3ac: 910082b5     	add	x21, x21, #0x20
     3b0: 8b160273     	add	x19, x19, x22
     3b4: 54ffff21     	b.ne	0x398 <sgemm_tile_8x8_varK_full_cleanup+0x398>
     3b8: a95c4ff4     	ldp	x20, x19, [sp, #0x1c0]
     3bc: a95b57f6     	ldp	x22, x21, [sp, #0x1b0]
     3c0: a95a5ffc     	ldp	x28, x23, [sp, #0x1a0]
     3c4: a9597bfd     	ldp	x29, x30, [sp, #0x190]
     3c8: 6d5823e9     	ldp	d9, d8, [sp, #0x180]
     3cc: 6d572beb     	ldp	d11, d10, [sp, #0x170]
     3d0: 6d5633ed     	ldp	d13, d12, [sp, #0x160]
     3d4: 6d553bef     	ldp	d15, d14, [sp, #0x150]
     3d8: 910743ff     	add	sp, sp, #0x1d0
     3dc: d65f03c0     	ret
