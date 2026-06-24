
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_8x8_varK_full_cleanup>:
       0: d10583ff     	sub	sp, sp, #0x160
       4: a9107bfd     	stp	x29, x30, [sp, #0x100]
       8: f9008bfc     	str	x28, [sp, #0x110]
       c: a91267fa     	stp	x26, x25, [sp, #0x120]
      10: a9135ff8     	stp	x24, x23, [sp, #0x130]
      14: a91457f6     	stp	x22, x21, [sp, #0x140]
      18: a9154ff4     	stp	x20, x19, [sp, #0x150]
      1c: 910403fd     	add	x29, sp, #0x100
      20: 6f00e400     	movi	v0.2d, #0000000000000000
      24: 6f00e401     	movi	v1.2d, #0000000000000000
      28: 2a0603f3     	mov	w19, w6
      2c: 6f00e402     	movi	v2.2d, #0000000000000000
      30: 6f00e403     	movi	v3.2d, #0000000000000000
      34: aa0503f4     	mov	x20, x5
      38: 6f00e404     	movi	v4.2d, #0000000000000000
      3c: 6f00e405     	movi	v5.2d, #0000000000000000
      40: 2a0103f5     	mov	w21, w1
      44: 6f00e406     	movi	v6.2d, #0000000000000000
      48: 6f00e407     	movi	v7.2d, #0000000000000000
      4c: 7100105f     	cmp	w2, #0x4
      50: 6f00e410     	movi	v16.2d, #0000000000000000
      54: 6f00e411     	movi	v17.2d, #0000000000000000
      58: ad0003e0     	stp	q0, q0, [sp]
      5c: 6f00e412     	movi	v18.2d, #0000000000000000
      60: 6f00e413     	movi	v19.2d, #0000000000000000
      64: ad0103e0     	stp	q0, q0, [sp, #0x20]
      68: 6f00e414     	movi	v20.2d, #0000000000000000
      6c: 6f00e415     	movi	v21.2d, #0000000000000000
      70: ad0203e0     	stp	q0, q0, [sp, #0x40]
      74: 6f00e416     	movi	v22.2d, #0000000000000000
      78: 6f00e417     	movi	v23.2d, #0000000000000000
      7c: ad0303e0     	stp	q0, q0, [sp, #0x60]
      80: ad0403e0     	stp	q0, q0, [sp, #0x80]
      84: ad0503e0     	stp	q0, q0, [sp, #0xa0]
      88: ad0603e0     	stp	q0, q0, [sp, #0xc0]
      8c: ad0703e0     	stp	q0, q0, [sp, #0xe0]
      90: 54000dab     	b.lt	0x244 <sgemm_tile_8x8_varK_full_cleanup+0x244>
      94: 2a0203e8     	mov	w8, w2
      98: 91010089     	add	x9, x4, #0x40
      9c: 9101006a     	add	x10, x3, #0x40
      a0: 5280006b     	mov	w11, #0x3               // =3
      a4: 2d786d58     	ldp	s24, s27, [x10, #-0x40]
      a8: aa0a03ec     	mov	x12, x10
      ac: ad7e6939     	ldp	q25, q26, [x9, #-0x40]
      b0: 9100116b     	add	x11, x11, #0x4
      b4: 2d79755c     	ldp	s28, s29, [x10, #-0x38]
      b8: eb08017f     	cmp	x11, x8
      bc: 4f981320     	fmla	v0.4s, v25.4s, v24.s[0]
      c0: 4f981341     	fmla	v1.4s, v26.4s, v24.s[0]
      c4: 4f9b1322     	fmla	v2.4s, v25.4s, v27.s[0]
      c8: 4f9b1343     	fmla	v3.4s, v26.4s, v27.s[0]
      cc: 4f9c1324     	fmla	v4.4s, v25.4s, v28.s[0]
      d0: 2d7a6d58     	ldp	s24, s27, [x10, #-0x30]
      d4: 4f9c1345     	fmla	v5.4s, v26.4s, v28.s[0]
      d8: 4f9d1326     	fmla	v6.4s, v25.4s, v29.s[0]
      dc: 4f9d1347     	fmla	v7.4s, v26.4s, v29.s[0]
      e0: 2d7b755c     	ldp	s28, s29, [x10, #-0x28]
      e4: 4f981330     	fmla	v16.4s, v25.4s, v24.s[0]
      e8: 4f981351     	fmla	v17.4s, v26.4s, v24.s[0]
      ec: 4f9b1332     	fmla	v18.4s, v25.4s, v27.s[0]
      f0: 4f9b1353     	fmla	v19.4s, v26.4s, v27.s[0]
      f4: 4f9c1334     	fmla	v20.4s, v25.4s, v28.s[0]
      f8: 4f9c1355     	fmla	v21.4s, v26.4s, v28.s[0]
      fc: 4f9d1336     	fmla	v22.4s, v25.4s, v29.s[0]
     100: ad7f6d39     	ldp	q25, q27, [x9, #-0x20]
     104: 4f9d1357     	fmla	v23.4s, v26.4s, v29.s[0]
     108: 2d7c6958     	ldp	s24, s26, [x10, #-0x20]
     10c: 2d7d755c     	ldp	s28, s29, [x10, #-0x18]
     110: 4f981361     	fmla	v1.4s, v27.4s, v24.s[0]
     114: 4f981320     	fmla	v0.4s, v25.4s, v24.s[0]
     118: 4f9a1363     	fmla	v3.4s, v27.4s, v26.s[0]
     11c: 4f9a1322     	fmla	v2.4s, v25.4s, v26.s[0]
     120: 2d7e6958     	ldp	s24, s26, [x10, #-0x10]
     124: 4f9c1365     	fmla	v5.4s, v27.4s, v28.s[0]
     128: 4f9c1324     	fmla	v4.4s, v25.4s, v28.s[0]
     12c: 4f9d1367     	fmla	v7.4s, v27.4s, v29.s[0]
     130: 4f9d1326     	fmla	v6.4s, v25.4s, v29.s[0]
     134: 2d7f755c     	ldp	s28, s29, [x10, #-0x8]
     138: 4f981371     	fmla	v17.4s, v27.4s, v24.s[0]
     13c: 4f981330     	fmla	v16.4s, v25.4s, v24.s[0]
     140: 4f9a1373     	fmla	v19.4s, v27.4s, v26.s[0]
     144: 4f9a1332     	fmla	v18.4s, v25.4s, v26.s[0]
     148: 4f9c1375     	fmla	v21.4s, v27.4s, v28.s[0]
     14c: 4ddfc998     	ld1r	{ v24.4s }, [x12], #4
     150: 4f9c1334     	fmla	v20.4s, v25.4s, v28.s[0]
     154: ad40693c     	ldp	q28, q26, [x9]
     158: 4f9d1377     	fmla	v23.4s, v27.4s, v29.s[0]
     15c: 4f9d1336     	fmla	v22.4s, v25.4s, v29.s[0]
     160: bd400199     	ldr	s25, [x12]
     164: 4e38cf80     	fmla	v0.4s, v28.4s, v24.4s
     168: 4e38cf41     	fmla	v1.4s, v26.4s, v24.4s
     16c: 2d416d58     	ldp	s24, s27, [x10, #0x8]
     170: 4f991382     	fmla	v2.4s, v28.4s, v25.s[0]
     174: 4f991343     	fmla	v3.4s, v26.4s, v25.s[0]
     178: 4f981384     	fmla	v4.4s, v28.4s, v24.s[0]
     17c: 4f981345     	fmla	v5.4s, v26.4s, v24.s[0]
     180: 2d426558     	ldp	s24, s25, [x10, #0x10]
     184: 4f9b1386     	fmla	v6.4s, v28.4s, v27.s[0]
     188: 4f9b1347     	fmla	v7.4s, v26.4s, v27.s[0]
     18c: 4f981390     	fmla	v16.4s, v28.4s, v24.s[0]
     190: 4f981351     	fmla	v17.4s, v26.4s, v24.s[0]
     194: 2d43615b     	ldp	s27, s24, [x10, #0x18]
     198: 4f991392     	fmla	v18.4s, v28.4s, v25.s[0]
     19c: 4f991353     	fmla	v19.4s, v26.4s, v25.s[0]
     1a0: 4f9b1394     	fmla	v20.4s, v28.4s, v27.s[0]
     1a4: 4f9b1355     	fmla	v21.4s, v26.4s, v27.s[0]
     1a8: ad41753b     	ldp	q27, q29, [x9, #0x20]
     1ac: 4f981396     	fmla	v22.4s, v28.4s, v24.s[0]
     1b0: 4f981357     	fmla	v23.4s, v26.4s, v24.s[0]
     1b4: 2d446159     	ldp	s25, s24, [x10, #0x20]
     1b8: 91020129     	add	x9, x9, #0x80
     1bc: 4f9913a1     	fmla	v1.4s, v29.4s, v25.s[0]
     1c0: 4f991360     	fmla	v0.4s, v27.4s, v25.s[0]
     1c4: 2d456959     	ldp	s25, s26, [x10, #0x28]
     1c8: 4f9813a3     	fmla	v3.4s, v29.4s, v24.s[0]
     1cc: 4f981362     	fmla	v2.4s, v27.4s, v24.s[0]
     1d0: 4f9913a5     	fmla	v5.4s, v29.4s, v25.s[0]
     1d4: 4f991364     	fmla	v4.4s, v27.4s, v25.s[0]
     1d8: 2d466558     	ldp	s24, s25, [x10, #0x30]
     1dc: 4f9a13a7     	fmla	v7.4s, v29.4s, v26.s[0]
     1e0: 4f9a1366     	fmla	v6.4s, v27.4s, v26.s[0]
     1e4: 4f9813b1     	fmla	v17.4s, v29.4s, v24.s[0]
     1e8: 4f981370     	fmla	v16.4s, v27.4s, v24.s[0]
     1ec: 2d476958     	ldp	s24, s26, [x10, #0x38]
     1f0: 4f9913b3     	fmla	v19.4s, v29.4s, v25.s[0]
     1f4: 4f991372     	fmla	v18.4s, v27.4s, v25.s[0]
     1f8: 9102014a     	add	x10, x10, #0x80
     1fc: 4f9813b5     	fmla	v21.4s, v29.4s, v24.s[0]
     200: 4f981374     	fmla	v20.4s, v27.4s, v24.s[0]
     204: 4f9a13b7     	fmla	v23.4s, v29.4s, v26.s[0]
     208: 4f9a1376     	fmla	v22.4s, v27.4s, v26.s[0]
     20c: 54fff4c3     	b.lo	0xa4 <sgemm_tile_8x8_varK_full_cleanup+0xa4>
     210: 121e7048     	and	w8, w2, #0x7ffffffc
     214: ad008be1     	stp	q1, q2, [sp, #0x10]
     218: ad0193e3     	stp	q3, q4, [sp, #0x30]
     21c: ad029be5     	stp	q5, q6, [sp, #0x50]
     220: ad03c3e7     	stp	q7, q16, [sp, #0x70]
     224: ad04cbf1     	stp	q17, q18, [sp, #0x90]
     228: ad05d3f3     	stp	q19, q20, [sp, #0xb0]
     22c: ad06dbf5     	stp	q21, q22, [sp, #0xd0]
     230: 3d803ff7     	str	q23, [sp, #0xf0]
     234: 3d8003e0     	str	q0, [sp]
     238: 6b02011f     	cmp	w8, w2
     23c: 540000ab     	b.lt	0x250 <sgemm_tile_8x8_varK_full_cleanup+0x250>
     240: 14000045     	b	0x354 <sgemm_tile_8x8_varK_full_cleanup+0x354>
     244: 2a1f03e8     	mov	w8, wzr
     248: 6b02011f     	cmp	w8, w2
     24c: 5400084a     	b.ge	0x354 <sgemm_tile_8x8_varK_full_cleanup+0x354>
     250: 528000e9     	mov	w9, #0x7                // =7
     254: 2a080d29     	orr	w9, w9, w8, lsl #3
     258: 5100192b     	sub	w11, w9, #0x6
     25c: 5100092e     	sub	w14, w9, #0x2
     260: 51001d2a     	sub	w10, w9, #0x7
     264: 51000d2c     	sub	w12, w9, #0x3
     268: d37e7d6f     	ubfiz	x15, x11, #2, #32
     26c: d37e7dcb     	ubfiz	x11, x14, #2, #32
     270: bc6a5898     	ldr	s24, [x4, w10, uxtw #2]
     274: bc6c5899     	ldr	s25, [x4, w12, uxtw #2]
     278: 5100152d     	sub	w13, w9, #0x5
     27c: 5100052e     	sub	w14, w9, #0x1
     280: 8b0f0090     	add	x16, x4, x15
     284: 8b0b0091     	add	x17, x4, x11
     288: d37e7dad     	ubfiz	x13, x13, #2, #32
     28c: d37e7dce     	ubfiz	x14, x14, #2, #32
     290: 0d409218     	ld1	{ v24.s }[1], [x16]
     294: 0d409239     	ld1	{ v25.s }[1], [x17]
     298: 51001130     	sub	w16, w9, #0x4
     29c: d37e7d31     	ubfiz	x17, x9, #2, #32
     2a0: 8b0d0092     	add	x18, x4, x13
     2a4: 8b0e0081     	add	x1, x4, x14
     2a8: d37e7e10     	ubfiz	x16, x16, #2, #32
     2ac: 4d408258     	ld1	{ v24.s }[2], [x18]
     2b0: 8b110092     	add	x18, x4, x17
     2b4: bc6a587a     	ldr	s26, [x3, w10, uxtw #2]
     2b8: 4d408039     	ld1	{ v25.s }[2], [x1]
     2bc: 8b100081     	add	x1, x4, x16
     2c0: bc6f687b     	ldr	s27, [x3, x15]
     2c4: bc6d687c     	ldr	s28, [x3, x13]
     2c8: 11000508     	add	w8, w8, #0x1
     2cc: 11002129     	add	w9, w9, #0x8
     2d0: 4d409038     	ld1	{ v24.s }[3], [x1]
     2d4: 6b08005f     	cmp	w2, w8
     2d8: 4d409259     	ld1	{ v25.s }[3], [x18]
     2dc: 4f9a1300     	fmla	v0.4s, v24.4s, v26.s[0]
     2e0: 4f9b1302     	fmla	v2.4s, v24.4s, v27.s[0]
     2e4: 4f9a1321     	fmla	v1.4s, v25.4s, v26.s[0]
     2e8: bc70687a     	ldr	s26, [x3, x16]
     2ec: 4f9b1323     	fmla	v3.4s, v25.4s, v27.s[0]
     2f0: bc6c587b     	ldr	s27, [x3, w12, uxtw #2]
     2f4: 4f9c1325     	fmla	v5.4s, v25.4s, v28.s[0]
     2f8: 4f9c1304     	fmla	v4.4s, v24.4s, v28.s[0]
     2fc: bc6b687c     	ldr	s28, [x3, x11]
     300: 4f9a1327     	fmla	v7.4s, v25.4s, v26.s[0]
     304: 4f9a1306     	fmla	v6.4s, v24.4s, v26.s[0]
     308: bc6e687a     	ldr	s26, [x3, x14]
     30c: 4f9b1331     	fmla	v17.4s, v25.4s, v27.s[0]
     310: 4f9b1310     	fmla	v16.4s, v24.4s, v27.s[0]
     314: bc71687b     	ldr	s27, [x3, x17]
     318: 4f9c1333     	fmla	v19.4s, v25.4s, v28.s[0]
     31c: 4f9c1312     	fmla	v18.4s, v24.4s, v28.s[0]
     320: 4f9a1335     	fmla	v21.4s, v25.4s, v26.s[0]
     324: 4f9a1314     	fmla	v20.4s, v24.4s, v26.s[0]
     328: 4f9b1337     	fmla	v23.4s, v25.4s, v27.s[0]
     32c: 4f9b1316     	fmla	v22.4s, v24.4s, v27.s[0]
     330: 54fff94c     	b.gt	0x258 <sgemm_tile_8x8_varK_full_cleanup+0x258>
     334: ad0007e0     	stp	q0, q1, [sp]
     338: ad010fe2     	stp	q2, q3, [sp, #0x20]
     33c: ad0217e4     	stp	q4, q5, [sp, #0x40]
     340: ad031fe6     	stp	q6, q7, [sp, #0x60]
     344: ad0447f0     	stp	q16, q17, [sp, #0x80]
     348: ad054ff2     	stp	q18, q19, [sp, #0xa0]
     34c: ad0657f4     	stp	q20, q21, [sp, #0xc0]
     350: ad075ff6     	stp	q22, q23, [sp, #0xe0]
     354: 7100041f     	cmp	w0, #0x1
     358: 5400026b     	b.lt	0x3a4 <sgemm_tile_8x8_varK_full_cleanup+0x3a4>
     35c: d37e7eb6     	ubfiz	x22, x21, #2, #32
     360: d37b7c19     	ubfiz	x25, x0, #5, #32
     364: 2a1f03f7     	mov	w23, wzr
     368: aa1f03f8     	mov	x24, xzr
     36c: 910003fa     	mov	x26, sp
     370: 14000005     	b	0x384 <sgemm_tile_8x8_varK_full_cleanup+0x384>
     374: 91008318     	add	x24, x24, #0x20
     378: 0b1302f7     	add	w23, w23, w19
     37c: eb18033f     	cmp	x25, x24
     380: 54000120     	b.eq	0x3a4 <sgemm_tile_8x8_varK_full_cleanup+0x3a4>
     384: 710006bf     	cmp	w21, #0x1
     388: 54ffff6b     	b.lt	0x374 <sgemm_tile_8x8_varK_full_cleanup+0x374>
     38c: 8b37ca80     	add	x0, x20, w23, sxtw #2
     390: 927b7308     	and	x8, x24, #0x3ffffffe0
     394: aa1603e2     	mov	x2, x22
     398: 8b080341     	add	x1, x26, x8
     39c: 94000000     	bl	0x39c <sgemm_tile_8x8_varK_full_cleanup+0x39c>
     3a0: 17fffff5     	b	0x374 <sgemm_tile_8x8_varK_full_cleanup+0x374>
     3a4: a9554ff4     	ldp	x20, x19, [sp, #0x150]
     3a8: f9408bfc     	ldr	x28, [sp, #0x110]
     3ac: a95457f6     	ldp	x22, x21, [sp, #0x140]
     3b0: a9535ff8     	ldp	x24, x23, [sp, #0x130]
     3b4: a95267fa     	ldp	x26, x25, [sp, #0x120]
     3b8: a9507bfd     	ldp	x29, x30, [sp, #0x100]
     3bc: 910583ff     	add	sp, sp, #0x160
     3c0: d65f03c0     	ret
