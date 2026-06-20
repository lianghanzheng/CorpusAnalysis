
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_8x8_varK_cleanup>:
       0: 6f00e400     	movi	v0.2d, #0000000000000000
       4: 6f00e401     	movi	v1.2d, #0000000000000000
       8: 7100101f     	cmp	w0, #0x4
       c: 6f00e402     	movi	v2.2d, #0000000000000000
      10: 6f00e403     	movi	v3.2d, #0000000000000000
      14: 6f00e404     	movi	v4.2d, #0000000000000000
      18: 6f00e405     	movi	v5.2d, #0000000000000000
      1c: 6f00e406     	movi	v6.2d, #0000000000000000
      20: 6f00e407     	movi	v7.2d, #0000000000000000
      24: 6f00e410     	movi	v16.2d, #0000000000000000
      28: 6f00e411     	movi	v17.2d, #0000000000000000
      2c: 6f00e412     	movi	v18.2d, #0000000000000000
      30: 6f00e413     	movi	v19.2d, #0000000000000000
      34: 6f00e414     	movi	v20.2d, #0000000000000000
      38: 6f00e415     	movi	v21.2d, #0000000000000000
      3c: 6f00e416     	movi	v22.2d, #0000000000000000
      40: 6f00e417     	movi	v23.2d, #0000000000000000
      44: 54000c8b     	b.lt	0x1d4 <sgemm_tile_8x8_varK_cleanup+0x1d4>
      48: 2a0003e8     	mov	w8, w0
      4c: 91010049     	add	x9, x2, #0x40
      50: 9101002a     	add	x10, x1, #0x40
      54: 5280006b     	mov	w11, #0x3               // =3
      58: ad7e6d38     	ldp	q24, q27, [x9, #-0x40]
      5c: aa0a03ec     	mov	x12, x10
      60: 2d786959     	ldp	s25, s26, [x10, #-0x40]
      64: 9100116b     	add	x11, x11, #0x4
      68: 2d79755c     	ldp	s28, s29, [x10, #-0x38]
      6c: eb08017f     	cmp	x11, x8
      70: 4f991300     	fmla	v0.4s, v24.4s, v25.s[0]
      74: 4f991361     	fmla	v1.4s, v27.4s, v25.s[0]
      78: 4f9a1302     	fmla	v2.4s, v24.4s, v26.s[0]
      7c: 4f9a1363     	fmla	v3.4s, v27.4s, v26.s[0]
      80: 4f9c1304     	fmla	v4.4s, v24.4s, v28.s[0]
      84: 2d7a6959     	ldp	s25, s26, [x10, #-0x30]
      88: 4f9c1365     	fmla	v5.4s, v27.4s, v28.s[0]
      8c: 4f9d1306     	fmla	v6.4s, v24.4s, v29.s[0]
      90: 4f9d1367     	fmla	v7.4s, v27.4s, v29.s[0]
      94: 2d7b755c     	ldp	s28, s29, [x10, #-0x28]
      98: 4f991310     	fmla	v16.4s, v24.4s, v25.s[0]
      9c: 4f991371     	fmla	v17.4s, v27.4s, v25.s[0]
      a0: 4f9a1312     	fmla	v18.4s, v24.4s, v26.s[0]
      a4: 4f9a1373     	fmla	v19.4s, v27.4s, v26.s[0]
      a8: 4f9c1314     	fmla	v20.4s, v24.4s, v28.s[0]
      ac: 4f9c1375     	fmla	v21.4s, v27.4s, v28.s[0]
      b0: 4f9d1316     	fmla	v22.4s, v24.4s, v29.s[0]
      b4: ad7f6939     	ldp	q25, q26, [x9, #-0x20]
      b8: 4f9d1377     	fmla	v23.4s, v27.4s, v29.s[0]
      bc: 2d7c6d58     	ldp	s24, s27, [x10, #-0x20]
      c0: 2d7d755c     	ldp	s28, s29, [x10, #-0x18]
      c4: 4f981320     	fmla	v0.4s, v25.4s, v24.s[0]
      c8: 4f981341     	fmla	v1.4s, v26.4s, v24.s[0]
      cc: 4f9b1322     	fmla	v2.4s, v25.4s, v27.s[0]
      d0: 4f9b1343     	fmla	v3.4s, v26.4s, v27.s[0]
      d4: 2d7e6d58     	ldp	s24, s27, [x10, #-0x10]
      d8: 4f9c1324     	fmla	v4.4s, v25.4s, v28.s[0]
      dc: 4f9c1345     	fmla	v5.4s, v26.4s, v28.s[0]
      e0: 4f9d1326     	fmla	v6.4s, v25.4s, v29.s[0]
      e4: 4f9d1347     	fmla	v7.4s, v26.4s, v29.s[0]
      e8: 2d7f755c     	ldp	s28, s29, [x10, #-0x8]
      ec: 4f981330     	fmla	v16.4s, v25.4s, v24.s[0]
      f0: 4f981351     	fmla	v17.4s, v26.4s, v24.s[0]
      f4: 4f9b1332     	fmla	v18.4s, v25.4s, v27.s[0]
      f8: 4f9b1353     	fmla	v19.4s, v26.4s, v27.s[0]
      fc: 4f9c1334     	fmla	v20.4s, v25.4s, v28.s[0]
     100: 4ddfc998     	ld1r	{ v24.4s }, [x12], #4
     104: 4f9c1355     	fmla	v21.4s, v26.4s, v28.s[0]
     108: ad40713b     	ldp	q27, q28, [x9]
     10c: 4f9d1357     	fmla	v23.4s, v26.4s, v29.s[0]
     110: 4f9d1336     	fmla	v22.4s, v25.4s, v29.s[0]
     114: bd400199     	ldr	s25, [x12]
     118: 4e38cf60     	fmla	v0.4s, v27.4s, v24.4s
     11c: 4e38cf81     	fmla	v1.4s, v28.4s, v24.4s
     120: 2d416958     	ldp	s24, s26, [x10, #0x8]
     124: 4f991362     	fmla	v2.4s, v27.4s, v25.s[0]
     128: 4f991383     	fmla	v3.4s, v28.4s, v25.s[0]
     12c: 4f981364     	fmla	v4.4s, v27.4s, v24.s[0]
     130: 4f981385     	fmla	v5.4s, v28.4s, v24.s[0]
     134: 2d426558     	ldp	s24, s25, [x10, #0x10]
     138: 4f9a1366     	fmla	v6.4s, v27.4s, v26.s[0]
     13c: 4f9a1387     	fmla	v7.4s, v28.4s, v26.s[0]
     140: 4f981370     	fmla	v16.4s, v27.4s, v24.s[0]
     144: 4f981391     	fmla	v17.4s, v28.4s, v24.s[0]
     148: 2d43615a     	ldp	s26, s24, [x10, #0x18]
     14c: 4f991372     	fmla	v18.4s, v27.4s, v25.s[0]
     150: 4f991393     	fmla	v19.4s, v28.4s, v25.s[0]
     154: 4f9a1374     	fmla	v20.4s, v27.4s, v26.s[0]
     158: 4f9a1395     	fmla	v21.4s, v28.4s, v26.s[0]
     15c: ad41753a     	ldp	q26, q29, [x9, #0x20]
     160: 4f981376     	fmla	v22.4s, v27.4s, v24.s[0]
     164: 4f981397     	fmla	v23.4s, v28.4s, v24.s[0]
     168: 2d446159     	ldp	s25, s24, [x10, #0x20]
     16c: 91020129     	add	x9, x9, #0x80
     170: 4f991340     	fmla	v0.4s, v26.4s, v25.s[0]
     174: 4f9913a1     	fmla	v1.4s, v29.4s, v25.s[0]
     178: 2d456d59     	ldp	s25, s27, [x10, #0x28]
     17c: 4f981342     	fmla	v2.4s, v26.4s, v24.s[0]
     180: 4f9813a3     	fmla	v3.4s, v29.4s, v24.s[0]
     184: 4f991344     	fmla	v4.4s, v26.4s, v25.s[0]
     188: 4f9913a5     	fmla	v5.4s, v29.4s, v25.s[0]
     18c: 2d466558     	ldp	s24, s25, [x10, #0x30]
     190: 4f9b1346     	fmla	v6.4s, v26.4s, v27.s[0]
     194: 4f9b13a7     	fmla	v7.4s, v29.4s, v27.s[0]
     198: 4f981350     	fmla	v16.4s, v26.4s, v24.s[0]
     19c: 4f9813b1     	fmla	v17.4s, v29.4s, v24.s[0]
     1a0: 2d476d58     	ldp	s24, s27, [x10, #0x38]
     1a4: 4f991352     	fmla	v18.4s, v26.4s, v25.s[0]
     1a8: 4f9913b3     	fmla	v19.4s, v29.4s, v25.s[0]
     1ac: 9102014a     	add	x10, x10, #0x80
     1b0: 4f981354     	fmla	v20.4s, v26.4s, v24.s[0]
     1b4: 4f9813b5     	fmla	v21.4s, v29.4s, v24.s[0]
     1b8: 4f9b1356     	fmla	v22.4s, v26.4s, v27.s[0]
     1bc: 4f9b13b7     	fmla	v23.4s, v29.4s, v27.s[0]
     1c0: 54fff4c3     	b.lo	0x58 <sgemm_tile_8x8_varK_cleanup+0x58>
     1c4: 121e7008     	and	w8, w0, #0x7ffffffc
     1c8: 6b00011f     	cmp	w8, w0
     1cc: 540000ab     	b.lt	0x1e0 <sgemm_tile_8x8_varK_cleanup+0x1e0>
     1d0: 1400003d     	b	0x2c4 <sgemm_tile_8x8_varK_cleanup+0x2c4>
     1d4: 2a1f03e8     	mov	w8, wzr
     1d8: 6b0003ff     	cmp	wzr, w0
     1dc: 5400074a     	b.ge	0x2c4 <sgemm_tile_8x8_varK_cleanup+0x2c4>
     1e0: 528000e9     	mov	w9, #0x7                // =7
     1e4: 2a080d29     	orr	w9, w9, w8, lsl #3
     1e8: 5100192b     	sub	w11, w9, #0x6
     1ec: 5100092e     	sub	w14, w9, #0x2
     1f0: 51001d2a     	sub	w10, w9, #0x7
     1f4: 51000d2c     	sub	w12, w9, #0x3
     1f8: d37e7d6f     	ubfiz	x15, x11, #2, #32
     1fc: d37e7dcb     	ubfiz	x11, x14, #2, #32
     200: bc6a5858     	ldr	s24, [x2, w10, uxtw #2]
     204: bc6c5859     	ldr	s25, [x2, w12, uxtw #2]
     208: 5100152d     	sub	w13, w9, #0x5
     20c: 5100052e     	sub	w14, w9, #0x1
     210: 8b0f0050     	add	x16, x2, x15
     214: 8b0b0051     	add	x17, x2, x11
     218: d37e7dad     	ubfiz	x13, x13, #2, #32
     21c: d37e7dce     	ubfiz	x14, x14, #2, #32
     220: 0d409218     	ld1	{ v24.s }[1], [x16]
     224: 0d409239     	ld1	{ v25.s }[1], [x17]
     228: 51001130     	sub	w16, w9, #0x4
     22c: d37e7d31     	ubfiz	x17, x9, #2, #32
     230: 8b0d0052     	add	x18, x2, x13
     234: 8b0e0044     	add	x4, x2, x14
     238: d37e7e10     	ubfiz	x16, x16, #2, #32
     23c: 4d408258     	ld1	{ v24.s }[2], [x18]
     240: 8b110052     	add	x18, x2, x17
     244: bc6a583a     	ldr	s26, [x1, w10, uxtw #2]
     248: 4d408099     	ld1	{ v25.s }[2], [x4]
     24c: 8b100044     	add	x4, x2, x16
     250: bc6f683b     	ldr	s27, [x1, x15]
     254: bc6d683c     	ldr	s28, [x1, x13]
     258: 11000508     	add	w8, w8, #0x1
     25c: 11002129     	add	w9, w9, #0x8
     260: 4d409098     	ld1	{ v24.s }[3], [x4]
     264: 6b08001f     	cmp	w0, w8
     268: 4d409259     	ld1	{ v25.s }[3], [x18]
     26c: 4f9a1300     	fmla	v0.4s, v24.4s, v26.s[0]
     270: 4f9b1302     	fmla	v2.4s, v24.4s, v27.s[0]
     274: 4f9a1321     	fmla	v1.4s, v25.4s, v26.s[0]
     278: bc70683a     	ldr	s26, [x1, x16]
     27c: 4f9b1323     	fmla	v3.4s, v25.4s, v27.s[0]
     280: bc6c583b     	ldr	s27, [x1, w12, uxtw #2]
     284: 4f9c1304     	fmla	v4.4s, v24.4s, v28.s[0]
     288: 4f9c1325     	fmla	v5.4s, v25.4s, v28.s[0]
     28c: bc6b683c     	ldr	s28, [x1, x11]
     290: 4f9a1306     	fmla	v6.4s, v24.4s, v26.s[0]
     294: 4f9a1327     	fmla	v7.4s, v25.4s, v26.s[0]
     298: bc6e683a     	ldr	s26, [x1, x14]
     29c: 4f9b1310     	fmla	v16.4s, v24.4s, v27.s[0]
     2a0: 4f9b1331     	fmla	v17.4s, v25.4s, v27.s[0]
     2a4: bc71683b     	ldr	s27, [x1, x17]
     2a8: 4f9c1312     	fmla	v18.4s, v24.4s, v28.s[0]
     2ac: 4f9c1333     	fmla	v19.4s, v25.4s, v28.s[0]
     2b0: 4f9a1314     	fmla	v20.4s, v24.4s, v26.s[0]
     2b4: 4f9a1335     	fmla	v21.4s, v25.4s, v26.s[0]
     2b8: 4f9b1316     	fmla	v22.4s, v24.4s, v27.s[0]
     2bc: 4f9b1337     	fmla	v23.4s, v25.4s, v27.s[0]
     2c0: 54fff94c     	b.gt	0x1e8 <sgemm_tile_8x8_varK_cleanup+0x1e8>
     2c4: ad000460     	stp	q0, q1, [x3]
     2c8: ad010c62     	stp	q2, q3, [x3, #0x20]
     2cc: ad021464     	stp	q4, q5, [x3, #0x40]
     2d0: ad031c66     	stp	q6, q7, [x3, #0x60]
     2d4: ad044470     	stp	q16, q17, [x3, #0x80]
     2d8: ad054c72     	stp	q18, q19, [x3, #0xa0]
     2dc: ad065474     	stp	q20, q21, [x3, #0xc0]
     2e0: ad075c76     	stp	q22, q23, [x3, #0xe0]
     2e4: d65f03c0     	ret
