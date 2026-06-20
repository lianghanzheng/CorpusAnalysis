
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_prefetch>:
       0: 7100041f     	cmp	w0, #0x1
       4: 54000f8b     	b.lt	0x1f4 <sgemm_full_blocked_8x8_prefetch+0x1f4>
       8: f81d0ff7     	str	x23, [sp, #-0x30]!
       c: a90157f6     	stp	x22, x21, [sp, #0x10]
      10: a9024ff4     	stp	x20, x19, [sp, #0x20]
      14: 93407c2a     	sxtw	x10, w1
      18: 2a0003eb     	mov	w11, w0
      1c: d37e7c2c     	ubfiz	x12, x1, #2, #32
      20: d37b7c4d     	ubfiz	x13, x2, #5, #32
      24: d37e7c4e     	ubfiz	x14, x2, #2, #32
      28: 937b7c4f     	sbfiz	x15, x2, #5, #32
      2c: aa1f03e8     	mov	x8, xzr
      30: 2a0203e9     	mov	w9, w2
      34: d1001d70     	sub	x16, x11, #0x7
      38: d1001d51     	sub	x17, x10, #0x7
      3c: 91004072     	add	x18, x3, #0x10
      40: 14000006     	b	0x58 <sgemm_full_blocked_8x8_prefetch+0x58>
      44: 91002108     	add	x8, x8, #0x8
      48: 8b0d0063     	add	x3, x3, x13
      4c: 8b0f0252     	add	x18, x18, x15
      50: eb0b011f     	cmp	x8, x11
      54: 54000ca2     	b.hs	0x1e8 <sgemm_full_blocked_8x8_prefetch+0x1e8>
      58: 7100043f     	cmp	w1, #0x1
      5c: 54ffff4b     	b.lt	0x44 <sgemm_full_blocked_8x8_prefetch+0x44>
      60: 1b087c26     	mul	w6, w1, w8
      64: aa1f03e0     	mov	x0, xzr
      68: 91004087     	add	x7, x4, #0x10
      6c: aa0403f3     	mov	x19, x4
      70: 8b2648a6     	add	x6, x5, w6, uxtw #2
      74: 1400001f     	b	0xf0 <sgemm_full_blocked_8x8_prefetch+0xf0>
      78: 6f00e400     	movi	v0.2d, #0000000000000000
      7c: 6f00e401     	movi	v1.2d, #0000000000000000
      80: 6f00e402     	movi	v2.2d, #0000000000000000
      84: 6f00e403     	movi	v3.2d, #0000000000000000
      88: 6f00e404     	movi	v4.2d, #0000000000000000
      8c: 6f00e405     	movi	v5.2d, #0000000000000000
      90: 6f00e406     	movi	v6.2d, #0000000000000000
      94: 6f00e407     	movi	v7.2d, #0000000000000000
      98: 6f00e410     	movi	v16.2d, #0000000000000000
      9c: 6f00e411     	movi	v17.2d, #0000000000000000
      a0: 6f00e412     	movi	v18.2d, #0000000000000000
      a4: 6f00e413     	movi	v19.2d, #0000000000000000
      a8: 6f00e414     	movi	v20.2d, #0000000000000000
      ac: 6f00e415     	movi	v21.2d, #0000000000000000
      b0: 6f00e416     	movi	v22.2d, #0000000000000000
      b4: 6f00e417     	movi	v23.2d, #0000000000000000
      b8: 8b0008d4     	add	x20, x6, x0, lsl #2
      bc: ad000680     	stp	q0, q1, [x20]
      c0: ad010e82     	stp	q2, q3, [x20, #0x20]
      c4: ad021684     	stp	q4, q5, [x20, #0x40]
      c8: ad031e86     	stp	q6, q7, [x20, #0x60]
      cc: ad044690     	stp	q16, q17, [x20, #0x80]
      d0: ad054e92     	stp	q18, q19, [x20, #0xa0]
      d4: ad065694     	stp	q20, q21, [x20, #0xc0]
      d8: ad075e96     	stp	q22, q23, [x20, #0xe0]
      dc: 91002000     	add	x0, x0, #0x8
      e0: 91008273     	add	x19, x19, #0x20
      e4: 910080e7     	add	x7, x7, #0x20
      e8: eb0a001f     	cmp	x0, x10
      ec: 54fffaca     	b.ge	0x44 <sgemm_full_blocked_8x8_prefetch+0x44>
      f0: eb10011f     	cmp	x8, x16
      f4: 54ffff4a     	b.ge	0xdc <sgemm_full_blocked_8x8_prefetch+0xdc>
      f8: eb11001f     	cmp	x0, x17
      fc: 54ffff0a     	b.ge	0xdc <sgemm_full_blocked_8x8_prefetch+0xdc>
     100: 7100045f     	cmp	w2, #0x1
     104: aa0903f4     	mov	x20, x9
     108: aa0303f5     	mov	x21, x3
     10c: aa1303f6     	mov	x22, x19
     110: 54fffb4b     	b.lt	0x78 <sgemm_full_blocked_8x8_prefetch+0x78>
     114: f98002a0     	prfm	pldl1keep, [x21]
     118: f1000694     	subs	x20, x20, #0x1
     11c: f98002c0     	prfm	pldl1keep, [x22]
     120: 8b0c02d6     	add	x22, x22, x12
     124: 8b0e02b5     	add	x21, x21, x14
     128: 54ffff61     	b.ne	0x114 <sgemm_full_blocked_8x8_prefetch+0x114>
     12c: 6f00e400     	movi	v0.2d, #0000000000000000
     130: 6f00e401     	movi	v1.2d, #0000000000000000
     134: aa0703f4     	mov	x20, x7
     138: 6f00e402     	movi	v2.2d, #0000000000000000
     13c: 6f00e403     	movi	v3.2d, #0000000000000000
     140: aa1203f5     	mov	x21, x18
     144: 6f00e404     	movi	v4.2d, #0000000000000000
     148: 6f00e405     	movi	v5.2d, #0000000000000000
     14c: aa0903f6     	mov	x22, x9
     150: 6f00e406     	movi	v6.2d, #0000000000000000
     154: 6f00e407     	movi	v7.2d, #0000000000000000
     158: 6f00e410     	movi	v16.2d, #0000000000000000
     15c: 6f00e411     	movi	v17.2d, #0000000000000000
     160: 6f00e412     	movi	v18.2d, #0000000000000000
     164: 6f00e413     	movi	v19.2d, #0000000000000000
     168: 6f00e414     	movi	v20.2d, #0000000000000000
     16c: 6f00e415     	movi	v21.2d, #0000000000000000
     170: 6f00e416     	movi	v22.2d, #0000000000000000
     174: 6f00e417     	movi	v23.2d, #0000000000000000
     178: aa1503f7     	mov	x23, x21
     17c: 2d7e66b8     	ldp	s24, s25, [x21, #-0x10]
     180: 2d7f6eba     	ldp	s26, s27, [x21, #-0x8]
     184: f10006d6     	subs	x22, x22, #0x1
     188: 4ddfcafc     	ld1r	{ v28.4s }, [x23], #4
     18c: ad7ffa9d     	ldp	q29, q30, [x20, #-0x10]
     190: 91008294     	add	x20, x20, #0x20
     194: 4f9913a2     	fmla	v2.4s, v29.4s, v25.s[0]
     198: 4f9913c3     	fmla	v3.4s, v30.4s, v25.s[0]
     19c: 4f9a13a4     	fmla	v4.4s, v29.4s, v26.s[0]
     1a0: 4f9a13c5     	fmla	v5.4s, v30.4s, v26.s[0]
     1a4: 2d416ab9     	ldp	s25, s26, [x21, #0x8]
     1a8: 4f9813a0     	fmla	v0.4s, v29.4s, v24.s[0]
     1ac: 4f9813c1     	fmla	v1.4s, v30.4s, v24.s[0]
     1b0: bd4002f8     	ldr	s24, [x23]
     1b4: 4f9b13a6     	fmla	v6.4s, v29.4s, v27.s[0]
     1b8: 4f9b13c7     	fmla	v7.4s, v30.4s, v27.s[0]
     1bc: 4e3ccfb0     	fmla	v16.4s, v29.4s, v28.4s
     1c0: 910082b5     	add	x21, x21, #0x20
     1c4: 4e3ccfd1     	fmla	v17.4s, v30.4s, v28.4s
     1c8: 4f9813b2     	fmla	v18.4s, v29.4s, v24.s[0]
     1cc: 4f9813d3     	fmla	v19.4s, v30.4s, v24.s[0]
     1d0: 4f9913b4     	fmla	v20.4s, v29.4s, v25.s[0]
     1d4: 4f9913d5     	fmla	v21.4s, v30.4s, v25.s[0]
     1d8: 4f9a13b6     	fmla	v22.4s, v29.4s, v26.s[0]
     1dc: 4f9a13d7     	fmla	v23.4s, v30.4s, v26.s[0]
     1e0: 54fffcc1     	b.ne	0x178 <sgemm_full_blocked_8x8_prefetch+0x178>
     1e4: 17ffffb5     	b	0xb8 <sgemm_full_blocked_8x8_prefetch+0xb8>
     1e8: a9424ff4     	ldp	x20, x19, [sp, #0x20]
     1ec: a94157f6     	ldp	x22, x21, [sp, #0x10]
     1f0: f84307f7     	ldr	x23, [sp], #0x30
     1f4: d65f03c0     	ret
