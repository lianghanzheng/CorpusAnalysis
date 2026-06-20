
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_prefetch>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400100b     	b.lt	0x204 <sgemm_full_blocked_8x8_prefetch+0x204>
       8: 7100043f     	cmp	w1, #0x1
       c: 54000fcb     	b.lt	0x204 <sgemm_full_blocked_8x8_prefetch+0x204>
      10: f81c0ff9     	str	x25, [sp, #-0x40]!
      14: a9015ff8     	stp	x24, x23, [sp, #0x10]
      18: a90257f6     	stp	x22, x21, [sp, #0x20]
      1c: a9034ff4     	stp	x20, x19, [sp, #0x30]
      20: 2a0103eb     	mov	w11, w1
      24: d37e7c2c     	ubfiz	x12, x1, #2, #32
      28: 937e7c4d     	sbfiz	x13, x2, #2, #32
      2c: 531d704e     	lsl	w14, w2, #3
      30: 2a1f03e8     	mov	w8, wzr
      34: 2a1f03e9     	mov	w9, wzr
      38: 2a0203ea     	mov	w10, w2
      3c: d1001d6f     	sub	x15, x11, #0x7
      40: 91004090     	add	x16, x4, #0x10
      44: 91004071     	add	x17, x3, #0x10
      48: 14000005     	b	0x5c <sgemm_full_blocked_8x8_prefetch+0x5c>
      4c: 11002129     	add	w9, w9, #0x8
      50: 0b0e0108     	add	w8, w8, w14
      54: 6b00013f     	cmp	w9, w0
      58: 54000cea     	b.ge	0x1f4 <sgemm_full_blocked_8x8_prefetch+0x1f4>
      5c: 4b090012     	sub	w18, w0, w9
      60: 7100225f     	cmp	w18, #0x8
      64: 54ffff4b     	b.lt	0x4c <sgemm_full_blocked_8x8_prefetch+0x4c>
      68: 93407d26     	sxtw	x6, w9
      6c: 1b017d33     	mul	w19, w9, w1
      70: 8b28ca27     	add	x7, x17, w8, sxtw #2
      74: aa1f03f2     	mov	x18, xzr
      78: aa1003f4     	mov	x20, x16
      7c: aa0403f5     	mov	x21, x4
      80: 9b060da6     	madd	x6, x13, x6, x3
      84: 8b33c8b3     	add	x19, x5, w19, sxtw #2
      88: 1400001f     	b	0x104 <sgemm_full_blocked_8x8_prefetch+0x104>
      8c: 6f00e400     	movi	v0.2d, #0000000000000000
      90: 6f00e401     	movi	v1.2d, #0000000000000000
      94: 6f00e402     	movi	v2.2d, #0000000000000000
      98: 6f00e403     	movi	v3.2d, #0000000000000000
      9c: 6f00e404     	movi	v4.2d, #0000000000000000
      a0: 6f00e405     	movi	v5.2d, #0000000000000000
      a4: 6f00e406     	movi	v6.2d, #0000000000000000
      a8: 6f00e407     	movi	v7.2d, #0000000000000000
      ac: 6f00e410     	movi	v16.2d, #0000000000000000
      b0: 6f00e411     	movi	v17.2d, #0000000000000000
      b4: 6f00e412     	movi	v18.2d, #0000000000000000
      b8: 6f00e413     	movi	v19.2d, #0000000000000000
      bc: 6f00e414     	movi	v20.2d, #0000000000000000
      c0: 6f00e415     	movi	v21.2d, #0000000000000000
      c4: 6f00e416     	movi	v22.2d, #0000000000000000
      c8: 6f00e417     	movi	v23.2d, #0000000000000000
      cc: 8b120a76     	add	x22, x19, x18, lsl #2
      d0: ad0006c0     	stp	q0, q1, [x22]
      d4: ad010ec2     	stp	q2, q3, [x22, #0x20]
      d8: ad0216c4     	stp	q4, q5, [x22, #0x40]
      dc: ad031ec6     	stp	q6, q7, [x22, #0x60]
      e0: ad0446d0     	stp	q16, q17, [x22, #0x80]
      e4: ad054ed2     	stp	q18, q19, [x22, #0xa0]
      e8: ad0656d4     	stp	q20, q21, [x22, #0xc0]
      ec: ad075ed6     	stp	q22, q23, [x22, #0xe0]
      f0: 91002252     	add	x18, x18, #0x8
      f4: 910082b5     	add	x21, x21, #0x20
      f8: 91008294     	add	x20, x20, #0x20
      fc: eb0b025f     	cmp	x18, x11
     100: 54fffa62     	b.hs	0x4c <sgemm_full_blocked_8x8_prefetch+0x4c>
     104: eb0f025f     	cmp	x18, x15
     108: 54ffff4a     	b.ge	0xf0 <sgemm_full_blocked_8x8_prefetch+0xf0>
     10c: 7100045f     	cmp	w2, #0x1
     110: aa0a03f6     	mov	x22, x10
     114: aa0603f7     	mov	x23, x6
     118: aa1503f8     	mov	x24, x21
     11c: 54fffb8b     	b.lt	0x8c <sgemm_full_blocked_8x8_prefetch+0x8c>
     120: f98002e0     	prfm	pldl1keep, [x23]
     124: f10006d6     	subs	x22, x22, #0x1
     128: f9800300     	prfm	pldl1keep, [x24]
     12c: 8b0c0318     	add	x24, x24, x12
     130: 8b0d02f7     	add	x23, x23, x13
     134: 54ffff61     	b.ne	0x120 <sgemm_full_blocked_8x8_prefetch+0x120>
     138: 6f00e400     	movi	v0.2d, #0000000000000000
     13c: 6f00e401     	movi	v1.2d, #0000000000000000
     140: aa0703f6     	mov	x22, x7
     144: 6f00e402     	movi	v2.2d, #0000000000000000
     148: 6f00e403     	movi	v3.2d, #0000000000000000
     14c: aa1403f7     	mov	x23, x20
     150: 6f00e404     	movi	v4.2d, #0000000000000000
     154: 6f00e405     	movi	v5.2d, #0000000000000000
     158: aa0a03f8     	mov	x24, x10
     15c: 6f00e406     	movi	v6.2d, #0000000000000000
     160: 6f00e407     	movi	v7.2d, #0000000000000000
     164: 6f00e410     	movi	v16.2d, #0000000000000000
     168: 6f00e411     	movi	v17.2d, #0000000000000000
     16c: 6f00e412     	movi	v18.2d, #0000000000000000
     170: 6f00e413     	movi	v19.2d, #0000000000000000
     174: 6f00e414     	movi	v20.2d, #0000000000000000
     178: 6f00e415     	movi	v21.2d, #0000000000000000
     17c: 6f00e416     	movi	v22.2d, #0000000000000000
     180: 6f00e417     	movi	v23.2d, #0000000000000000
     184: aa1603f9     	mov	x25, x22
     188: 2d7e66d8     	ldp	s24, s25, [x22, #-0x10]
     18c: 2d7f6eda     	ldp	s26, s27, [x22, #-0x8]
     190: f1000718     	subs	x24, x24, #0x1
     194: 4ddfcb3c     	ld1r	{ v28.4s }, [x25], #4
     198: ad7ffafd     	ldp	q29, q30, [x23, #-0x10]
     19c: 910082f7     	add	x23, x23, #0x20
     1a0: 4f9913a2     	fmla	v2.4s, v29.4s, v25.s[0]
     1a4: 4f9913c3     	fmla	v3.4s, v30.4s, v25.s[0]
     1a8: 4f9a13a4     	fmla	v4.4s, v29.4s, v26.s[0]
     1ac: 4f9a13c5     	fmla	v5.4s, v30.4s, v26.s[0]
     1b0: 2d416ad9     	ldp	s25, s26, [x22, #0x8]
     1b4: 4f9813a0     	fmla	v0.4s, v29.4s, v24.s[0]
     1b8: 4f9813c1     	fmla	v1.4s, v30.4s, v24.s[0]
     1bc: bd400338     	ldr	s24, [x25]
     1c0: 4f9b13a6     	fmla	v6.4s, v29.4s, v27.s[0]
     1c4: 4f9b13c7     	fmla	v7.4s, v30.4s, v27.s[0]
     1c8: 4e3ccfb0     	fmla	v16.4s, v29.4s, v28.4s
     1cc: 910082d6     	add	x22, x22, #0x20
     1d0: 4e3ccfd1     	fmla	v17.4s, v30.4s, v28.4s
     1d4: 4f9813b2     	fmla	v18.4s, v29.4s, v24.s[0]
     1d8: 4f9813d3     	fmla	v19.4s, v30.4s, v24.s[0]
     1dc: 4f9913b4     	fmla	v20.4s, v29.4s, v25.s[0]
     1e0: 4f9913d5     	fmla	v21.4s, v30.4s, v25.s[0]
     1e4: 4f9a13b6     	fmla	v22.4s, v29.4s, v26.s[0]
     1e8: 4f9a13d7     	fmla	v23.4s, v30.4s, v26.s[0]
     1ec: 54fffcc1     	b.ne	0x184 <sgemm_full_blocked_8x8_prefetch+0x184>
     1f0: 17ffffb7     	b	0xcc <sgemm_full_blocked_8x8_prefetch+0xcc>
     1f4: a9434ff4     	ldp	x20, x19, [sp, #0x30]
     1f8: a94257f6     	ldp	x22, x21, [sp, #0x20]
     1fc: a9415ff8     	ldp	x24, x23, [sp, #0x10]
     200: f84407f9     	ldr	x25, [sp], #0x40
     204: d65f03c0     	ret
