
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_6x16>:
       0: d10303ff     	sub	sp, sp, #0xc0
       4: 6d023bef     	stp	d15, d14, [sp, #0x20]
       8: 6d0333ed     	stp	d13, d12, [sp, #0x30]
       c: 6d042beb     	stp	d11, d10, [sp, #0x40]
      10: 6d0523e9     	stp	d9, d8, [sp, #0x50]
      14: a9067bfd     	stp	x29, x30, [sp, #0x60]
      18: a9076ffc     	stp	x28, x27, [sp, #0x70]
      1c: a90867fa     	stp	x26, x25, [sp, #0x80]
      20: a9095ff8     	stp	x24, x23, [sp, #0x90]
      24: a90a57f6     	stp	x22, x21, [sp, #0xa0]
      28: a90b4ff4     	stp	x20, x19, [sp, #0xb0]
      2c: 7100041f     	cmp	w0, #0x1
      30: f9000fe5     	str	x5, [sp, #0x18]
      34: 5400146b     	b.lt	0x2c0 <sgemm_full_blocked_6x16+0x2c0>
      38: 7100043f     	cmp	w1, #0x1
      3c: 5400142b     	b.lt	0x2c0 <sgemm_full_blocked_6x16+0x2c0>
      40: 531e7445     	lsl	w5, w2, #2
      44: 531f7852     	lsl	w18, w2, #1
      48: 93407c2a     	sxtw	x10, w1
      4c: 2a0203ef     	mov	w15, w2
      50: 0b020450     	add	w16, w2, w2, lsl #1
      54: 937f7c2b     	sbfiz	x11, x1, #1, #32
      58: 0b0200a6     	add	w6, w5, w2
      5c: 0b020253     	add	w19, w18, w2
      60: 8b120867     	add	x7, x3, x18, lsl #2
      64: 8b060872     	add	x18, x3, x6, lsl #2
      68: 937e7c2c     	sbfiz	x12, x1, #2, #32
      6c: d37ef5ef     	lsl	x15, x15, #2
      70: 531f7a10     	lsl	w16, w16, #1
      74: d37ef551     	lsl	x17, x10, #2
      78: 8b130873     	add	x19, x3, x19, lsl #2
      7c: a9009ff2     	stp	x18, x7, [sp, #0x8]
      80: 8b050867     	add	x7, x3, x5, lsl #2
      84: 2a1f03e8     	mov	w8, wzr
      88: 2a1f03e9     	mov	w9, wzr
      8c: 8b0a016d     	add	x13, x11, x10
      90: 8b0a018e     	add	x14, x12, x10
      94: d1003d54     	sub	x20, x10, #0xf
      98: 8b0f0075     	add	x21, x3, x15
      9c: 91008085     	add	x5, x4, #0x20
      a0: 14000005     	b	0xb4 <sgemm_full_blocked_6x16+0xb4>
      a4: 11001929     	add	w9, w9, #0x6
      a8: 0b100108     	add	w8, w8, w16
      ac: 6b00013f     	cmp	w9, w0
      b0: 5400108a     	b.ge	0x2c0 <sgemm_full_blocked_6x16+0x2c0>
      b4: 4b090012     	sub	w18, w0, w9
      b8: 71001a5f     	cmp	w18, #0x6
      bc: 54ffff4b     	b.lt	0xa4 <sgemm_full_blocked_6x16+0xa4>
      c0: 937e7d12     	sbfiz	x18, x8, #2, #32
      c4: f9400be6     	ldr	x6, [sp, #0x10]
      c8: 1b017d24     	mul	w4, w9, w1
      cc: aa1f03f6     	mov	x22, xzr
      d0: 8b1200d9     	add	x25, x6, x18
      d4: f94007e6     	ldr	x6, [sp, #0x8]
      d8: 8b120077     	add	x23, x3, x18
      dc: 8b1202b8     	add	x24, x21, x18
      e0: 8b1200fc     	add	x28, x7, x18
      e4: 8b12027d     	add	x29, x19, x18
      e8: 8b1200da     	add	x26, x6, x18
      ec: f9400fe6     	ldr	x6, [sp, #0x18]
      f0: 8b24c8db     	add	x27, x6, w4, sxtw #2
      f4: aa0503e4     	mov	x4, x5
      f8: 1400002f     	b	0x1b4 <sgemm_full_blocked_6x16+0x1b4>
      fc: 6f00e400     	movi	v0.2d, #0000000000000000
     100: 6f00e401     	movi	v1.2d, #0000000000000000
     104: 6f00e402     	movi	v2.2d, #0000000000000000
     108: 6f00e403     	movi	v3.2d, #0000000000000000
     10c: 6f00e405     	movi	v5.2d, #0000000000000000
     110: 6f00e407     	movi	v7.2d, #0000000000000000
     114: 6f00e404     	movi	v4.2d, #0000000000000000
     118: 6f00e406     	movi	v6.2d, #0000000000000000
     11c: 6f00e411     	movi	v17.2d, #0000000000000000
     120: 6f00e413     	movi	v19.2d, #0000000000000000
     124: 6f00e410     	movi	v16.2d, #0000000000000000
     128: 6f00e412     	movi	v18.2d, #0000000000000000
     12c: 6f00e415     	movi	v21.2d, #0000000000000000
     130: 6f00e417     	movi	v23.2d, #0000000000000000
     134: 6f00e414     	movi	v20.2d, #0000000000000000
     138: 6f00e416     	movi	v22.2d, #0000000000000000
     13c: 6f00e419     	movi	v25.2d, #0000000000000000
     140: 6f00e41b     	movi	v27.2d, #0000000000000000
     144: 6f00e418     	movi	v24.2d, #0000000000000000
     148: 6f00e41a     	movi	v26.2d, #0000000000000000
     14c: 6f00e41d     	movi	v29.2d, #0000000000000000
     150: 6f00e41f     	movi	v31.2d, #0000000000000000
     154: 6f00e41c     	movi	v28.2d, #0000000000000000
     158: 6f00e41e     	movi	v30.2d, #0000000000000000
     15c: 8b160b72     	add	x18, x27, x22, lsl #2
     160: 8b0a0a5e     	add	x30, x18, x10, lsl #2
     164: 8b0b0a46     	add	x6, x18, x11, lsl #2
     168: ad007e5d     	stp	q29, q31, [x18]
     16c: ad017a5c     	stp	q28, q30, [x18, #0x20]
     170: ad006fd9     	stp	q25, q27, [x30]
     174: ad016bd8     	stp	q24, q26, [x30, #0x20]
     178: 8b0d0a5e     	add	x30, x18, x13, lsl #2
     17c: ad005cd5     	stp	q21, q23, [x6]
     180: ad0158d4     	stp	q20, q22, [x6, #0x20]
     184: 8b0c0a46     	add	x6, x18, x12, lsl #2
     188: 8b0e0a52     	add	x18, x18, x14, lsl #2
     18c: ad004fd1     	stp	q17, q19, [x30]
     190: ad014bd0     	stp	q16, q18, [x30, #0x20]
     194: ad001cc5     	stp	q5, q7, [x6]
     198: ad0118c4     	stp	q4, q6, [x6, #0x20]
     19c: ad000640     	stp	q0, q1, [x18]
     1a0: ad010e42     	stp	q2, q3, [x18, #0x20]
     1a4: 910042d6     	add	x22, x22, #0x10
     1a8: 91010084     	add	x4, x4, #0x40
     1ac: eb0a02df     	cmp	x22, x10
     1b0: 54fff7aa     	b.ge	0xa4 <sgemm_full_blocked_6x16+0xa4>
     1b4: eb1402df     	cmp	x22, x20
     1b8: 54ffff6a     	b.ge	0x1a4 <sgemm_full_blocked_6x16+0x1a4>
     1bc: 7100045f     	cmp	w2, #0x1
     1c0: 54fff9eb     	b.lt	0xfc <sgemm_full_blocked_6x16+0xfc>
     1c4: 6f00e400     	movi	v0.2d, #0000000000000000
     1c8: 6f00e401     	movi	v1.2d, #0000000000000000
     1cc: aa1f03f2     	mov	x18, xzr
     1d0: 6f00e402     	movi	v2.2d, #0000000000000000
     1d4: 6f00e403     	movi	v3.2d, #0000000000000000
     1d8: aa0403fe     	mov	x30, x4
     1dc: 6f00e405     	movi	v5.2d, #0000000000000000
     1e0: 6f00e407     	movi	v7.2d, #0000000000000000
     1e4: 6f00e404     	movi	v4.2d, #0000000000000000
     1e8: 6f00e406     	movi	v6.2d, #0000000000000000
     1ec: 6f00e411     	movi	v17.2d, #0000000000000000
     1f0: 6f00e413     	movi	v19.2d, #0000000000000000
     1f4: 6f00e410     	movi	v16.2d, #0000000000000000
     1f8: 6f00e412     	movi	v18.2d, #0000000000000000
     1fc: 6f00e415     	movi	v21.2d, #0000000000000000
     200: 6f00e417     	movi	v23.2d, #0000000000000000
     204: 6f00e414     	movi	v20.2d, #0000000000000000
     208: 6f00e416     	movi	v22.2d, #0000000000000000
     20c: 6f00e419     	movi	v25.2d, #0000000000000000
     210: 6f00e41b     	movi	v27.2d, #0000000000000000
     214: 6f00e418     	movi	v24.2d, #0000000000000000
     218: 6f00e41a     	movi	v26.2d, #0000000000000000
     21c: 6f00e41d     	movi	v29.2d, #0000000000000000
     220: 6f00e41f     	movi	v31.2d, #0000000000000000
     224: 6f00e41c     	movi	v28.2d, #0000000000000000
     228: 6f00e41e     	movi	v30.2d, #0000000000000000
     22c: ad7f37cc     	ldp	q12, q13, [x30, #-0x20]
     230: bc726ae8     	ldr	s8, [x23, x18]
     234: bc726b0b     	ldr	s11, [x24, x18]
     238: bc726b2a     	ldr	s10, [x25, x18]
     23c: bc726ba9     	ldr	s9, [x29, x18]
     240: bc726b8e     	ldr	s14, [x28, x18]
     244: bc726b4f     	ldr	s15, [x26, x18]
     248: 91001252     	add	x18, x18, #0x4
     24c: 4f88119d     	fmla	v29.4s, v12.4s, v8.s[0]
     250: 4f8b1199     	fmla	v25.4s, v12.4s, v11.s[0]
     254: eb1201ff     	cmp	x15, x18
     258: 4f8a1195     	fmla	v21.4s, v12.4s, v10.s[0]
     25c: 4f891191     	fmla	v17.4s, v12.4s, v9.s[0]
     260: 4f8e1185     	fmla	v5.4s, v12.4s, v14.s[0]
     264: 4f8f1180     	fmla	v0.4s, v12.4s, v15.s[0]
     268: 4f8811bf     	fmla	v31.4s, v13.4s, v8.s[0]
     26c: 4f8b11bb     	fmla	v27.4s, v13.4s, v11.s[0]
     270: 4f8a11b7     	fmla	v23.4s, v13.4s, v10.s[0]
     274: 4f8911b3     	fmla	v19.4s, v13.4s, v9.s[0]
     278: 4f8e11a7     	fmla	v7.4s, v13.4s, v14.s[0]
     27c: 4f8f11a1     	fmla	v1.4s, v13.4s, v15.s[0]
     280: ad4037cc     	ldp	q12, q13, [x30]
     284: 8b1103de     	add	x30, x30, x17
     288: 4f88119c     	fmla	v28.4s, v12.4s, v8.s[0]
     28c: 4f8b1198     	fmla	v24.4s, v12.4s, v11.s[0]
     290: 4f8a1194     	fmla	v20.4s, v12.4s, v10.s[0]
     294: 4f891190     	fmla	v16.4s, v12.4s, v9.s[0]
     298: 4f8e1184     	fmla	v4.4s, v12.4s, v14.s[0]
     29c: 4f8f1182     	fmla	v2.4s, v12.4s, v15.s[0]
     2a0: 4f8811be     	fmla	v30.4s, v13.4s, v8.s[0]
     2a4: 4f8b11ba     	fmla	v26.4s, v13.4s, v11.s[0]
     2a8: 4f8a11b6     	fmla	v22.4s, v13.4s, v10.s[0]
     2ac: 4f8911b2     	fmla	v18.4s, v13.4s, v9.s[0]
     2b0: 4f8e11a6     	fmla	v6.4s, v13.4s, v14.s[0]
     2b4: 4f8f11a3     	fmla	v3.4s, v13.4s, v15.s[0]
     2b8: 54fffba1     	b.ne	0x22c <sgemm_full_blocked_6x16+0x22c>
     2bc: 17ffffa8     	b	0x15c <sgemm_full_blocked_6x16+0x15c>
     2c0: a94b4ff4     	ldp	x20, x19, [sp, #0xb0]
     2c4: a94a57f6     	ldp	x22, x21, [sp, #0xa0]
     2c8: a9495ff8     	ldp	x24, x23, [sp, #0x90]
     2cc: a94867fa     	ldp	x26, x25, [sp, #0x80]
     2d0: a9476ffc     	ldp	x28, x27, [sp, #0x70]
     2d4: a9467bfd     	ldp	x29, x30, [sp, #0x60]
     2d8: 6d4523e9     	ldp	d9, d8, [sp, #0x50]
     2dc: 6d442beb     	ldp	d11, d10, [sp, #0x40]
     2e0: 6d4333ed     	ldp	d13, d12, [sp, #0x30]
     2e4: 6d423bef     	ldp	d15, d14, [sp, #0x20]
     2e8: 910303ff     	add	sp, sp, #0xc0
     2ec: d65f03c0     	ret
