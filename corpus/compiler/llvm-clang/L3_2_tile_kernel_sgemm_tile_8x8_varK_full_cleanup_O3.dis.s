
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_8x8_varK_full_cleanup>:
       0: d10503ff     	sub	sp, sp, #0x140
       4: a9107bfd     	stp	x29, x30, [sp, #0x100]
       8: a9115ffc     	stp	x28, x23, [sp, #0x110]
       c: a91257f6     	stp	x22, x21, [sp, #0x120]
      10: a9134ff4     	stp	x20, x19, [sp, #0x130]
      14: 910403fd     	add	x29, sp, #0x100
      18: 6f00e400     	movi	v0.2d, #0000000000000000
      1c: 6f00e401     	movi	v1.2d, #0000000000000000
      20: aa0503f3     	mov	x19, x5
      24: 6f00e402     	movi	v2.2d, #0000000000000000
      28: 6f00e403     	movi	v3.2d, #0000000000000000
      2c: 7100105f     	cmp	w2, #0x4
      30: 6f00e404     	movi	v4.2d, #0000000000000000
      34: 6f00e405     	movi	v5.2d, #0000000000000000
      38: 6f00e406     	movi	v6.2d, #0000000000000000
      3c: 6f00e407     	movi	v7.2d, #0000000000000000
      40: 6f00e410     	movi	v16.2d, #0000000000000000
      44: 6f00e411     	movi	v17.2d, #0000000000000000
      48: ad0003e0     	stp	q0, q0, [sp]
      4c: 6f00e412     	movi	v18.2d, #0000000000000000
      50: 6f00e413     	movi	v19.2d, #0000000000000000
      54: ad0103e0     	stp	q0, q0, [sp, #0x20]
      58: 6f00e414     	movi	v20.2d, #0000000000000000
      5c: 6f00e415     	movi	v21.2d, #0000000000000000
      60: ad0203e0     	stp	q0, q0, [sp, #0x40]
      64: 6f00e416     	movi	v22.2d, #0000000000000000
      68: 6f00e417     	movi	v23.2d, #0000000000000000
      6c: ad0303e0     	stp	q0, q0, [sp, #0x60]
      70: ad0403e0     	stp	q0, q0, [sp, #0x80]
      74: ad0503e0     	stp	q0, q0, [sp, #0xa0]
      78: ad0603e0     	stp	q0, q0, [sp, #0xc0]
      7c: ad0703e0     	stp	q0, q0, [sp, #0xe0]
      80: 54000dab     	b.lt	0x234 <sgemm_tile_8x8_varK_full_cleanup+0x234>
      84: 2a0203e8     	mov	w8, w2
      88: 91010089     	add	x9, x4, #0x40
      8c: 9101006a     	add	x10, x3, #0x40
      90: 5280006b     	mov	w11, #0x3               // =3
      94: 2d786d58     	ldp	s24, s27, [x10, #-0x40]
      98: aa0a03ec     	mov	x12, x10
      9c: ad7e6939     	ldp	q25, q26, [x9, #-0x40]
      a0: 9100116b     	add	x11, x11, #0x4
      a4: 2d79755c     	ldp	s28, s29, [x10, #-0x38]
      a8: eb08017f     	cmp	x11, x8
      ac: 4f981320     	fmla	v0.4s, v25.4s, v24.s[0]
      b0: 4f981341     	fmla	v1.4s, v26.4s, v24.s[0]
      b4: 4f9b1322     	fmla	v2.4s, v25.4s, v27.s[0]
      b8: 4f9b1343     	fmla	v3.4s, v26.4s, v27.s[0]
      bc: 4f9c1324     	fmla	v4.4s, v25.4s, v28.s[0]
      c0: 2d7a6d58     	ldp	s24, s27, [x10, #-0x30]
      c4: 4f9c1345     	fmla	v5.4s, v26.4s, v28.s[0]
      c8: 4f9d1326     	fmla	v6.4s, v25.4s, v29.s[0]
      cc: 4f9d1347     	fmla	v7.4s, v26.4s, v29.s[0]
      d0: 2d7b755c     	ldp	s28, s29, [x10, #-0x28]
      d4: 4f981330     	fmla	v16.4s, v25.4s, v24.s[0]
      d8: 4f981351     	fmla	v17.4s, v26.4s, v24.s[0]
      dc: 4f9b1332     	fmla	v18.4s, v25.4s, v27.s[0]
      e0: 4f9b1353     	fmla	v19.4s, v26.4s, v27.s[0]
      e4: 4f9c1334     	fmla	v20.4s, v25.4s, v28.s[0]
      e8: 4f9c1355     	fmla	v21.4s, v26.4s, v28.s[0]
      ec: 4f9d1336     	fmla	v22.4s, v25.4s, v29.s[0]
      f0: ad7f6d39     	ldp	q25, q27, [x9, #-0x20]
      f4: 4f9d1357     	fmla	v23.4s, v26.4s, v29.s[0]
      f8: 2d7c6958     	ldp	s24, s26, [x10, #-0x20]
      fc: 2d7d755c     	ldp	s28, s29, [x10, #-0x18]
     100: 4f981361     	fmla	v1.4s, v27.4s, v24.s[0]
     104: 4f981320     	fmla	v0.4s, v25.4s, v24.s[0]
     108: 4f9a1363     	fmla	v3.4s, v27.4s, v26.s[0]
     10c: 4f9a1322     	fmla	v2.4s, v25.4s, v26.s[0]
     110: 2d7e6958     	ldp	s24, s26, [x10, #-0x10]
     114: 4f9c1365     	fmla	v5.4s, v27.4s, v28.s[0]
     118: 4f9c1324     	fmla	v4.4s, v25.4s, v28.s[0]
     11c: 4f9d1367     	fmla	v7.4s, v27.4s, v29.s[0]
     120: 4f9d1326     	fmla	v6.4s, v25.4s, v29.s[0]
     124: 2d7f755c     	ldp	s28, s29, [x10, #-0x8]
     128: 4f981371     	fmla	v17.4s, v27.4s, v24.s[0]
     12c: 4f981330     	fmla	v16.4s, v25.4s, v24.s[0]
     130: 4f9a1373     	fmla	v19.4s, v27.4s, v26.s[0]
     134: 4f9a1332     	fmla	v18.4s, v25.4s, v26.s[0]
     138: 4f9c1375     	fmla	v21.4s, v27.4s, v28.s[0]
     13c: 4ddfc998     	ld1r	{ v24.4s }, [x12], #4
     140: 4f9c1334     	fmla	v20.4s, v25.4s, v28.s[0]
     144: ad40693c     	ldp	q28, q26, [x9]
     148: 4f9d1377     	fmla	v23.4s, v27.4s, v29.s[0]
     14c: 4f9d1336     	fmla	v22.4s, v25.4s, v29.s[0]
     150: bd400199     	ldr	s25, [x12]
     154: 4e38cf80     	fmla	v0.4s, v28.4s, v24.4s
     158: 4e38cf41     	fmla	v1.4s, v26.4s, v24.4s
     15c: 2d416d58     	ldp	s24, s27, [x10, #0x8]
     160: 4f991382     	fmla	v2.4s, v28.4s, v25.s[0]
     164: 4f991343     	fmla	v3.4s, v26.4s, v25.s[0]
     168: 4f981384     	fmla	v4.4s, v28.4s, v24.s[0]
     16c: 4f981345     	fmla	v5.4s, v26.4s, v24.s[0]
     170: 2d426558     	ldp	s24, s25, [x10, #0x10]
     174: 4f9b1386     	fmla	v6.4s, v28.4s, v27.s[0]
     178: 4f9b1347     	fmla	v7.4s, v26.4s, v27.s[0]
     17c: 4f981390     	fmla	v16.4s, v28.4s, v24.s[0]
     180: 4f981351     	fmla	v17.4s, v26.4s, v24.s[0]
     184: 2d43615b     	ldp	s27, s24, [x10, #0x18]
     188: 4f991392     	fmla	v18.4s, v28.4s, v25.s[0]
     18c: 4f991353     	fmla	v19.4s, v26.4s, v25.s[0]
     190: 4f9b1394     	fmla	v20.4s, v28.4s, v27.s[0]
     194: 4f9b1355     	fmla	v21.4s, v26.4s, v27.s[0]
     198: ad41753b     	ldp	q27, q29, [x9, #0x20]
     19c: 4f981396     	fmla	v22.4s, v28.4s, v24.s[0]
     1a0: 4f981357     	fmla	v23.4s, v26.4s, v24.s[0]
     1a4: 2d446159     	ldp	s25, s24, [x10, #0x20]
     1a8: 91020129     	add	x9, x9, #0x80
     1ac: 4f9913a1     	fmla	v1.4s, v29.4s, v25.s[0]
     1b0: 4f991360     	fmla	v0.4s, v27.4s, v25.s[0]
     1b4: 2d456959     	ldp	s25, s26, [x10, #0x28]
     1b8: 4f9813a3     	fmla	v3.4s, v29.4s, v24.s[0]
     1bc: 4f981362     	fmla	v2.4s, v27.4s, v24.s[0]
     1c0: 4f9913a5     	fmla	v5.4s, v29.4s, v25.s[0]
     1c4: 4f991364     	fmla	v4.4s, v27.4s, v25.s[0]
     1c8: 2d466558     	ldp	s24, s25, [x10, #0x30]
     1cc: 4f9a13a7     	fmla	v7.4s, v29.4s, v26.s[0]
     1d0: 4f9a1366     	fmla	v6.4s, v27.4s, v26.s[0]
     1d4: 4f9813b1     	fmla	v17.4s, v29.4s, v24.s[0]
     1d8: 4f981370     	fmla	v16.4s, v27.4s, v24.s[0]
     1dc: 2d476958     	ldp	s24, s26, [x10, #0x38]
     1e0: 4f9913b3     	fmla	v19.4s, v29.4s, v25.s[0]
     1e4: 4f991372     	fmla	v18.4s, v27.4s, v25.s[0]
     1e8: 9102014a     	add	x10, x10, #0x80
     1ec: 4f9813b5     	fmla	v21.4s, v29.4s, v24.s[0]
     1f0: 4f981374     	fmla	v20.4s, v27.4s, v24.s[0]
     1f4: 4f9a13b7     	fmla	v23.4s, v29.4s, v26.s[0]
     1f8: 4f9a1376     	fmla	v22.4s, v27.4s, v26.s[0]
     1fc: 54fff4c3     	b.lo	0x94 <sgemm_tile_8x8_varK_full_cleanup+0x94>
     200: 121e7048     	and	w8, w2, #0x7ffffffc
     204: ad008be1     	stp	q1, q2, [sp, #0x10]
     208: ad0193e3     	stp	q3, q4, [sp, #0x30]
     20c: ad029be5     	stp	q5, q6, [sp, #0x50]
     210: ad03c3e7     	stp	q7, q16, [sp, #0x70]
     214: ad04cbf1     	stp	q17, q18, [sp, #0x90]
     218: ad05d3f3     	stp	q19, q20, [sp, #0xb0]
     21c: ad06dbf5     	stp	q21, q22, [sp, #0xd0]
     220: 3d803ff7     	str	q23, [sp, #0xf0]
     224: 3d8003e0     	str	q0, [sp]
     228: 6b02011f     	cmp	w8, w2
     22c: 540000ab     	b.lt	0x240 <sgemm_tile_8x8_varK_full_cleanup+0x240>
     230: 14000045     	b	0x344 <sgemm_tile_8x8_varK_full_cleanup+0x344>
     234: 2a1f03e8     	mov	w8, wzr
     238: 6b0203ff     	cmp	wzr, w2
     23c: 5400084a     	b.ge	0x344 <sgemm_tile_8x8_varK_full_cleanup+0x344>
     240: 528000e9     	mov	w9, #0x7                // =7
     244: 2a080d29     	orr	w9, w9, w8, lsl #3
     248: 5100192b     	sub	w11, w9, #0x6
     24c: 5100092e     	sub	w14, w9, #0x2
     250: 51001d2a     	sub	w10, w9, #0x7
     254: 51000d2c     	sub	w12, w9, #0x3
     258: d37e7d6f     	ubfiz	x15, x11, #2, #32
     25c: d37e7dcb     	ubfiz	x11, x14, #2, #32
     260: bc6a5898     	ldr	s24, [x4, w10, uxtw #2]
     264: bc6c5899     	ldr	s25, [x4, w12, uxtw #2]
     268: 5100152d     	sub	w13, w9, #0x5
     26c: 5100052e     	sub	w14, w9, #0x1
     270: 8b0f0090     	add	x16, x4, x15
     274: 8b0b0091     	add	x17, x4, x11
     278: d37e7dad     	ubfiz	x13, x13, #2, #32
     27c: d37e7dce     	ubfiz	x14, x14, #2, #32
     280: 0d409218     	ld1	{ v24.s }[1], [x16]
     284: 0d409239     	ld1	{ v25.s }[1], [x17]
     288: 51001130     	sub	w16, w9, #0x4
     28c: d37e7d31     	ubfiz	x17, x9, #2, #32
     290: 8b0d0092     	add	x18, x4, x13
     294: 8b0e0085     	add	x5, x4, x14
     298: d37e7e10     	ubfiz	x16, x16, #2, #32
     29c: 4d408258     	ld1	{ v24.s }[2], [x18]
     2a0: 8b110092     	add	x18, x4, x17
     2a4: bc6a587a     	ldr	s26, [x3, w10, uxtw #2]
     2a8: 4d4080b9     	ld1	{ v25.s }[2], [x5]
     2ac: 8b100085     	add	x5, x4, x16
     2b0: bc6f687b     	ldr	s27, [x3, x15]
     2b4: bc6d687c     	ldr	s28, [x3, x13]
     2b8: 11000508     	add	w8, w8, #0x1
     2bc: 11002129     	add	w9, w9, #0x8
     2c0: 4d4090b8     	ld1	{ v24.s }[3], [x5]
     2c4: 6b08005f     	cmp	w2, w8
     2c8: 4d409259     	ld1	{ v25.s }[3], [x18]
     2cc: 4f9a1300     	fmla	v0.4s, v24.4s, v26.s[0]
     2d0: 4f9b1302     	fmla	v2.4s, v24.4s, v27.s[0]
     2d4: 4f9a1321     	fmla	v1.4s, v25.4s, v26.s[0]
     2d8: bc70687a     	ldr	s26, [x3, x16]
     2dc: 4f9b1323     	fmla	v3.4s, v25.4s, v27.s[0]
     2e0: bc6c587b     	ldr	s27, [x3, w12, uxtw #2]
     2e4: 4f9c1325     	fmla	v5.4s, v25.4s, v28.s[0]
     2e8: 4f9c1304     	fmla	v4.4s, v24.4s, v28.s[0]
     2ec: bc6b687c     	ldr	s28, [x3, x11]
     2f0: 4f9a1327     	fmla	v7.4s, v25.4s, v26.s[0]
     2f4: 4f9a1306     	fmla	v6.4s, v24.4s, v26.s[0]
     2f8: bc6e687a     	ldr	s26, [x3, x14]
     2fc: 4f9b1331     	fmla	v17.4s, v25.4s, v27.s[0]
     300: 4f9b1310     	fmla	v16.4s, v24.4s, v27.s[0]
     304: bc71687b     	ldr	s27, [x3, x17]
     308: 4f9c1333     	fmla	v19.4s, v25.4s, v28.s[0]
     30c: 4f9c1312     	fmla	v18.4s, v24.4s, v28.s[0]
     310: 4f9a1335     	fmla	v21.4s, v25.4s, v26.s[0]
     314: 4f9a1314     	fmla	v20.4s, v24.4s, v26.s[0]
     318: 4f9b1337     	fmla	v23.4s, v25.4s, v27.s[0]
     31c: 4f9b1316     	fmla	v22.4s, v24.4s, v27.s[0]
     320: 54fff94c     	b.gt	0x248 <sgemm_tile_8x8_varK_full_cleanup+0x248>
     324: ad0007e0     	stp	q0, q1, [sp]
     328: ad010fe2     	stp	q2, q3, [sp, #0x20]
     32c: ad0217e4     	stp	q4, q5, [sp, #0x40]
     330: ad031fe6     	stp	q6, q7, [sp, #0x60]
     334: ad0447f0     	stp	q16, q17, [sp, #0x80]
     338: ad054ff2     	stp	q18, q19, [sp, #0xa0]
     33c: ad0657f4     	stp	q20, q21, [sp, #0xc0]
     340: ad075ff6     	stp	q22, q23, [sp, #0xe0]
     344: 7100041f     	cmp	w0, #0x1
     348: 540001eb     	b.lt	0x384 <sgemm_tile_8x8_varK_full_cleanup+0x384>
     34c: 7100043f     	cmp	w1, #0x1
     350: 540001ab     	b.lt	0x384 <sgemm_tile_8x8_varK_full_cleanup+0x384>
     354: 937e7cd6     	sbfiz	x22, x6, #2, #32
     358: d37e7c34     	ubfiz	x20, x1, #2, #32
     35c: 2a0003f7     	mov	w23, w0
     360: 910003f5     	mov	x21, sp
     364: aa1303e0     	mov	x0, x19
     368: aa1503e1     	mov	x1, x21
     36c: aa1403e2     	mov	x2, x20
     370: 94000000     	bl	0x370 <sgemm_tile_8x8_varK_full_cleanup+0x370>
     374: f10006f7     	subs	x23, x23, #0x1
     378: 910082b5     	add	x21, x21, #0x20
     37c: 8b160273     	add	x19, x19, x22
     380: 54ffff21     	b.ne	0x364 <sgemm_tile_8x8_varK_full_cleanup+0x364>
     384: a9534ff4     	ldp	x20, x19, [sp, #0x130]
     388: a95257f6     	ldp	x22, x21, [sp, #0x120]
     38c: a9515ffc     	ldp	x28, x23, [sp, #0x110]
     390: a9507bfd     	ldp	x29, x30, [sp, #0x100]
     394: 910503ff     	add	sp, sp, #0x140
     398: d65f03c0     	ret
