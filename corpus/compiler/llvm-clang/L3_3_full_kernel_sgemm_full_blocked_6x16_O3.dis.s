
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_6x16>:
       0: d10283ff     	sub	sp, sp, #0xa0
       4: 6d0133ed     	stp	d13, d12, [sp, #0x10]
       8: 6d022beb     	stp	d11, d10, [sp, #0x20]
       c: 6d0323e9     	stp	d9, d8, [sp, #0x30]
      10: a9047bfd     	stp	x29, x30, [sp, #0x40]
      14: a9056ffc     	stp	x28, x27, [sp, #0x50]
      18: a90667fa     	stp	x26, x25, [sp, #0x60]
      1c: a9075ff8     	stp	x24, x23, [sp, #0x70]
      20: a90857f6     	stp	x22, x21, [sp, #0x80]
      24: a9094ff4     	stp	x20, x19, [sp, #0x90]
      28: 7100041f     	cmp	w0, #0x1
      2c: f90007e5     	str	x5, [sp, #0x8]
      30: 5400144b     	b.lt	0x2b8 <sgemm_full_blocked_6x16+0x2b8>
      34: 7100043f     	cmp	w1, #0x1
      38: 5400140b     	b.lt	0x2b8 <sgemm_full_blocked_6x16+0x2b8>
      3c: 531f7852     	lsl	w18, w2, #1
      40: 531e7447     	lsl	w7, w2, #2
      44: 93407c2a     	sxtw	x10, w1
      48: 0b020450     	add	w16, w2, w2, lsl #1
      4c: 937f7c2b     	sbfiz	x11, x1, #1, #32
      50: 937e7c2c     	sbfiz	x12, x1, #2, #32
      54: 0b020253     	add	w19, w18, w2
      58: 0b0200e6     	add	w6, w7, w2
      5c: 2a0203ef     	mov	w15, w2
      60: 8b120872     	add	x18, x3, x18, lsl #2
      64: d37ef5ef     	lsl	x15, x15, #2
      68: 531f7a10     	lsl	w16, w16, #1
      6c: d37ef551     	lsl	x17, x10, #2
      70: 8b060866     	add	x6, x3, x6, lsl #2
      74: 8b070867     	add	x7, x3, x7, lsl #2
      78: 8b130873     	add	x19, x3, x19, lsl #2
      7c: 2a1f03e8     	mov	w8, wzr
      80: 2a1f03e9     	mov	w9, wzr
      84: 8b0a016d     	add	x13, x11, x10
      88: 8b0a018e     	add	x14, x12, x10
      8c: f90003f2     	str	x18, [sp]
      90: d1003d54     	sub	x20, x10, #0xf
      94: 91008092     	add	x18, x4, #0x20
      98: 14000005     	b	0xac <sgemm_full_blocked_6x16+0xac>
      9c: 11001929     	add	w9, w9, #0x6
      a0: 0b100108     	add	w8, w8, w16
      a4: 6b00013f     	cmp	w9, w0
      a8: 5400108a     	b.ge	0x2b8 <sgemm_full_blocked_6x16+0x2b8>
      ac: 4b090004     	sub	w4, w0, w9
      b0: 7100189f     	cmp	w4, #0x6
      b4: 54ffff4b     	b.lt	0x9c <sgemm_full_blocked_6x16+0x9c>
      b8: 937e7d04     	sbfiz	x4, x8, #2, #32
      bc: 8b0f0065     	add	x5, x3, x15
      c0: 1b017d35     	mul	w21, w9, w1
      c4: aa1f03f6     	mov	x22, xzr
      c8: 8b0400b8     	add	x24, x5, x4
      cc: f94003e5     	ldr	x5, [sp]
      d0: 8b040077     	add	x23, x3, x4
      d4: 8b0400da     	add	x26, x6, x4
      d8: 8b0400fc     	add	x28, x7, x4
      dc: 8b04027d     	add	x29, x19, x4
      e0: 8b0400b9     	add	x25, x5, x4
      e4: f94007e5     	ldr	x5, [sp, #0x8]
      e8: aa1203e4     	mov	x4, x18
      ec: 8b35c8bb     	add	x27, x5, w21, sxtw #2
      f0: 1400002f     	b	0x1ac <sgemm_full_blocked_6x16+0x1ac>
      f4: 6f00e400     	movi	v0.2d, #0000000000000000
      f8: 6f00e401     	movi	v1.2d, #0000000000000000
      fc: 6f00e402     	movi	v2.2d, #0000000000000000
     100: 6f00e403     	movi	v3.2d, #0000000000000000
     104: 6f00e405     	movi	v5.2d, #0000000000000000
     108: 6f00e407     	movi	v7.2d, #0000000000000000
     10c: 6f00e404     	movi	v4.2d, #0000000000000000
     110: 6f00e406     	movi	v6.2d, #0000000000000000
     114: 6f00e411     	movi	v17.2d, #0000000000000000
     118: 6f00e413     	movi	v19.2d, #0000000000000000
     11c: 6f00e410     	movi	v16.2d, #0000000000000000
     120: 6f00e412     	movi	v18.2d, #0000000000000000
     124: 6f00e415     	movi	v21.2d, #0000000000000000
     128: 6f00e417     	movi	v23.2d, #0000000000000000
     12c: 6f00e414     	movi	v20.2d, #0000000000000000
     130: 6f00e416     	movi	v22.2d, #0000000000000000
     134: 6f00e419     	movi	v25.2d, #0000000000000000
     138: 6f00e41b     	movi	v27.2d, #0000000000000000
     13c: 6f00e418     	movi	v24.2d, #0000000000000000
     140: 6f00e41a     	movi	v26.2d, #0000000000000000
     144: 6f00e41d     	movi	v29.2d, #0000000000000000
     148: 6f00e41f     	movi	v31.2d, #0000000000000000
     14c: 6f00e41c     	movi	v28.2d, #0000000000000000
     150: 6f00e41e     	movi	v30.2d, #0000000000000000
     154: 8b160b75     	add	x21, x27, x22, lsl #2
     158: 8b0a0abe     	add	x30, x21, x10, lsl #2
     15c: 8b0b0aa5     	add	x5, x21, x11, lsl #2
     160: ad007ebd     	stp	q29, q31, [x21]
     164: ad017abc     	stp	q28, q30, [x21, #0x20]
     168: ad006fd9     	stp	q25, q27, [x30]
     16c: ad016bd8     	stp	q24, q26, [x30, #0x20]
     170: 8b0d0abe     	add	x30, x21, x13, lsl #2
     174: ad005cb5     	stp	q21, q23, [x5]
     178: ad0158b4     	stp	q20, q22, [x5, #0x20]
     17c: 8b0c0aa5     	add	x5, x21, x12, lsl #2
     180: 8b0e0ab5     	add	x21, x21, x14, lsl #2
     184: ad004fd1     	stp	q17, q19, [x30]
     188: ad014bd0     	stp	q16, q18, [x30, #0x20]
     18c: ad001ca5     	stp	q5, q7, [x5]
     190: ad0118a4     	stp	q4, q6, [x5, #0x20]
     194: ad0006a0     	stp	q0, q1, [x21]
     198: ad010ea2     	stp	q2, q3, [x21, #0x20]
     19c: 910042d6     	add	x22, x22, #0x10
     1a0: 91010084     	add	x4, x4, #0x40
     1a4: eb0a02df     	cmp	x22, x10
     1a8: 54fff7aa     	b.ge	0x9c <sgemm_full_blocked_6x16+0x9c>
     1ac: eb1402df     	cmp	x22, x20
     1b0: 54ffff6a     	b.ge	0x19c <sgemm_full_blocked_6x16+0x19c>
     1b4: 7100045f     	cmp	w2, #0x1
     1b8: 54fff9eb     	b.lt	0xf4 <sgemm_full_blocked_6x16+0xf4>
     1bc: 6f00e400     	movi	v0.2d, #0000000000000000
     1c0: 6f00e401     	movi	v1.2d, #0000000000000000
     1c4: aa1f03f5     	mov	x21, xzr
     1c8: 6f00e402     	movi	v2.2d, #0000000000000000
     1cc: 6f00e403     	movi	v3.2d, #0000000000000000
     1d0: aa0403fe     	mov	x30, x4
     1d4: 6f00e405     	movi	v5.2d, #0000000000000000
     1d8: 6f00e407     	movi	v7.2d, #0000000000000000
     1dc: 6f00e404     	movi	v4.2d, #0000000000000000
     1e0: 6f00e406     	movi	v6.2d, #0000000000000000
     1e4: 6f00e411     	movi	v17.2d, #0000000000000000
     1e8: 6f00e413     	movi	v19.2d, #0000000000000000
     1ec: 6f00e410     	movi	v16.2d, #0000000000000000
     1f0: 6f00e412     	movi	v18.2d, #0000000000000000
     1f4: 6f00e415     	movi	v21.2d, #0000000000000000
     1f8: 6f00e417     	movi	v23.2d, #0000000000000000
     1fc: 6f00e414     	movi	v20.2d, #0000000000000000
     200: 6f00e416     	movi	v22.2d, #0000000000000000
     204: 6f00e419     	movi	v25.2d, #0000000000000000
     208: 6f00e41b     	movi	v27.2d, #0000000000000000
     20c: 6f00e418     	movi	v24.2d, #0000000000000000
     210: 6f00e41a     	movi	v26.2d, #0000000000000000
     214: 6f00e41d     	movi	v29.2d, #0000000000000000
     218: 6f00e41f     	movi	v31.2d, #0000000000000000
     21c: 6f00e41c     	movi	v28.2d, #0000000000000000
     220: 6f00e41e     	movi	v30.2d, #0000000000000000
     224: ad7f2bc9     	ldp	q9, q10, [x30, #-0x20]
     228: bc756ae8     	ldr	s8, [x23, x21]
     22c: ad4033cb     	ldp	q11, q12, [x30]
     230: 8b1103de     	add	x30, x30, x17
     234: bc756b0d     	ldr	s13, [x24, x21]
     238: 4f88113d     	fmla	v29.4s, v9.4s, v8.s[0]
     23c: 4f88115f     	fmla	v31.4s, v10.4s, v8.s[0]
     240: 4f88117c     	fmla	v28.4s, v11.4s, v8.s[0]
     244: 4f88119e     	fmla	v30.4s, v12.4s, v8.s[0]
     248: bc756b28     	ldr	s8, [x25, x21]
     24c: 4f8d1139     	fmla	v25.4s, v9.4s, v13.s[0]
     250: 4f8d115b     	fmla	v27.4s, v10.4s, v13.s[0]
     254: 4f8d1178     	fmla	v24.4s, v11.4s, v13.s[0]
     258: 4f8d119a     	fmla	v26.4s, v12.4s, v13.s[0]
     25c: bc756bad     	ldr	s13, [x29, x21]
     260: 4f881135     	fmla	v21.4s, v9.4s, v8.s[0]
     264: 4f881157     	fmla	v23.4s, v10.4s, v8.s[0]
     268: 4f881174     	fmla	v20.4s, v11.4s, v8.s[0]
     26c: 4f881196     	fmla	v22.4s, v12.4s, v8.s[0]
     270: bc756b88     	ldr	s8, [x28, x21]
     274: 4f8d1131     	fmla	v17.4s, v9.4s, v13.s[0]
     278: 4f8d1153     	fmla	v19.4s, v10.4s, v13.s[0]
     27c: 4f8d1170     	fmla	v16.4s, v11.4s, v13.s[0]
     280: 4f8d1192     	fmla	v18.4s, v12.4s, v13.s[0]
     284: bc756b4d     	ldr	s13, [x26, x21]
     288: 4f881125     	fmla	v5.4s, v9.4s, v8.s[0]
     28c: 4f881147     	fmla	v7.4s, v10.4s, v8.s[0]
     290: 910012b5     	add	x21, x21, #0x4
     294: 4f881164     	fmla	v4.4s, v11.4s, v8.s[0]
     298: 4f881186     	fmla	v6.4s, v12.4s, v8.s[0]
     29c: eb1501ff     	cmp	x15, x21
     2a0: 4f8d1120     	fmla	v0.4s, v9.4s, v13.s[0]
     2a4: 4f8d1141     	fmla	v1.4s, v10.4s, v13.s[0]
     2a8: 4f8d1162     	fmla	v2.4s, v11.4s, v13.s[0]
     2ac: 4f8d1183     	fmla	v3.4s, v12.4s, v13.s[0]
     2b0: 54fffba1     	b.ne	0x224 <sgemm_full_blocked_6x16+0x224>
     2b4: 17ffffa8     	b	0x154 <sgemm_full_blocked_6x16+0x154>
     2b8: a9494ff4     	ldp	x20, x19, [sp, #0x90]
     2bc: a94857f6     	ldp	x22, x21, [sp, #0x80]
     2c0: a9475ff8     	ldp	x24, x23, [sp, #0x70]
     2c4: a94667fa     	ldp	x26, x25, [sp, #0x60]
     2c8: a9456ffc     	ldp	x28, x27, [sp, #0x50]
     2cc: a9447bfd     	ldp	x29, x30, [sp, #0x40]
     2d0: 6d4323e9     	ldp	d9, d8, [sp, #0x30]
     2d4: 6d422beb     	ldp	d11, d10, [sp, #0x20]
     2d8: 6d4133ed     	ldp	d13, d12, [sp, #0x10]
     2dc: 910283ff     	add	sp, sp, #0xa0
     2e0: d65f03c0     	ret
