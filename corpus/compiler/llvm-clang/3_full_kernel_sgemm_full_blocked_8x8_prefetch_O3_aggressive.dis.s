
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_prefetch>:
       0: 7100041f     	cmp	w0, #0x1
       4: 54000fab     	b.lt	0x1f8 <sgemm_full_blocked_8x8_prefetch+0x1f8>
       8: 7100043f     	cmp	w1, #0x1
       c: 54000f6b     	b.lt	0x1f8 <sgemm_full_blocked_8x8_prefetch+0x1f8>
      10: a9bd5ff8     	stp	x24, x23, [sp, #-0x30]!
      14: a90157f6     	stp	x22, x21, [sp, #0x10]
      18: a9024ff4     	stp	x20, x19, [sp, #0x20]
      1c: 2a0103ea     	mov	w10, w1
      20: d37e7c2b     	ubfiz	x11, x1, #2, #32
      24: 937e7c4c     	sbfiz	x12, x2, #2, #32
      28: 531d704d     	lsl	w13, w2, #3
      2c: 2a1f03e8     	mov	w8, wzr
      30: 2a1f03e9     	mov	w9, wzr
      34: 2a0203ee     	mov	w14, w2
      38: d1001d4f     	sub	x15, x10, #0x7
      3c: 91004070     	add	x16, x3, #0x10
      40: 14000005     	b	0x54 <sgemm_full_blocked_8x8_prefetch+0x54>
      44: 11002129     	add	w9, w9, #0x8
      48: 0b0d0108     	add	w8, w8, w13
      4c: 6b00013f     	cmp	w9, w0
      50: 54000cea     	b.ge	0x1ec <sgemm_full_blocked_8x8_prefetch+0x1ec>
      54: 4b090011     	sub	w17, w0, w9
      58: 7100223f     	cmp	w17, #0x8
      5c: 54ffff4b     	b.lt	0x44 <sgemm_full_blocked_8x8_prefetch+0x44>
      60: 93407d32     	sxtw	x18, w9
      64: 1b017d27     	mul	w7, w9, w1
      68: 8b28ca06     	add	x6, x16, w8, sxtw #2
      6c: aa1f03f1     	mov	x17, xzr
      70: 91004093     	add	x19, x4, #0x10
      74: aa0403f4     	mov	x20, x4
      78: 9b120d92     	madd	x18, x12, x18, x3
      7c: 8b27c8a7     	add	x7, x5, w7, sxtw #2
      80: 1400001f     	b	0xfc <sgemm_full_blocked_8x8_prefetch+0xfc>
      84: 6f00e400     	movi	v0.2d, #0000000000000000
      88: 6f00e401     	movi	v1.2d, #0000000000000000
      8c: 6f00e402     	movi	v2.2d, #0000000000000000
      90: 6f00e403     	movi	v3.2d, #0000000000000000
      94: 6f00e404     	movi	v4.2d, #0000000000000000
      98: 6f00e405     	movi	v5.2d, #0000000000000000
      9c: 6f00e406     	movi	v6.2d, #0000000000000000
      a0: 6f00e407     	movi	v7.2d, #0000000000000000
      a4: 6f00e410     	movi	v16.2d, #0000000000000000
      a8: 6f00e411     	movi	v17.2d, #0000000000000000
      ac: 6f00e412     	movi	v18.2d, #0000000000000000
      b0: 6f00e413     	movi	v19.2d, #0000000000000000
      b4: 6f00e414     	movi	v20.2d, #0000000000000000
      b8: 6f00e415     	movi	v21.2d, #0000000000000000
      bc: 6f00e416     	movi	v22.2d, #0000000000000000
      c0: 6f00e417     	movi	v23.2d, #0000000000000000
      c4: 8b1108f5     	add	x21, x7, x17, lsl #2
      c8: ad0006a0     	stp	q0, q1, [x21]
      cc: ad010ea2     	stp	q2, q3, [x21, #0x20]
      d0: ad0216a4     	stp	q4, q5, [x21, #0x40]
      d4: ad031ea6     	stp	q6, q7, [x21, #0x60]
      d8: ad0446b0     	stp	q16, q17, [x21, #0x80]
      dc: ad054eb2     	stp	q18, q19, [x21, #0xa0]
      e0: ad0656b4     	stp	q20, q21, [x21, #0xc0]
      e4: ad075eb6     	stp	q22, q23, [x21, #0xe0]
      e8: 91002231     	add	x17, x17, #0x8
      ec: 91008294     	add	x20, x20, #0x20
      f0: 91008273     	add	x19, x19, #0x20
      f4: eb0a023f     	cmp	x17, x10
      f8: 54fffa62     	b.hs	0x44 <sgemm_full_blocked_8x8_prefetch+0x44>
      fc: eb0f023f     	cmp	x17, x15
     100: 54ffff4a     	b.ge	0xe8 <sgemm_full_blocked_8x8_prefetch+0xe8>
     104: 7100045f     	cmp	w2, #0x1
     108: aa0e03f5     	mov	x21, x14
     10c: aa1203f6     	mov	x22, x18
     110: aa1403f7     	mov	x23, x20
     114: 54fffb8b     	b.lt	0x84 <sgemm_full_blocked_8x8_prefetch+0x84>
     118: f98002c0     	prfm	pldl1keep, [x22]
     11c: f10006b5     	subs	x21, x21, #0x1
     120: f98002e0     	prfm	pldl1keep, [x23]
     124: 8b0b02f7     	add	x23, x23, x11
     128: 8b0c02d6     	add	x22, x22, x12
     12c: 54ffff61     	b.ne	0x118 <sgemm_full_blocked_8x8_prefetch+0x118>
     130: 6f00e400     	movi	v0.2d, #0000000000000000
     134: 6f00e401     	movi	v1.2d, #0000000000000000
     138: aa1303f5     	mov	x21, x19
     13c: 6f00e402     	movi	v2.2d, #0000000000000000
     140: 6f00e403     	movi	v3.2d, #0000000000000000
     144: aa0603f6     	mov	x22, x6
     148: 6f00e404     	movi	v4.2d, #0000000000000000
     14c: 6f00e405     	movi	v5.2d, #0000000000000000
     150: aa0e03f7     	mov	x23, x14
     154: 6f00e406     	movi	v6.2d, #0000000000000000
     158: 6f00e407     	movi	v7.2d, #0000000000000000
     15c: 6f00e410     	movi	v16.2d, #0000000000000000
     160: 6f00e411     	movi	v17.2d, #0000000000000000
     164: 6f00e412     	movi	v18.2d, #0000000000000000
     168: 6f00e413     	movi	v19.2d, #0000000000000000
     16c: 6f00e414     	movi	v20.2d, #0000000000000000
     170: 6f00e415     	movi	v21.2d, #0000000000000000
     174: 6f00e416     	movi	v22.2d, #0000000000000000
     178: 6f00e417     	movi	v23.2d, #0000000000000000
     17c: aa1603f8     	mov	x24, x22
     180: 2d7e66d8     	ldp	s24, s25, [x22, #-0x10]
     184: 2d7f6eda     	ldp	s26, s27, [x22, #-0x8]
     188: f10006f7     	subs	x23, x23, #0x1
     18c: 4ddfcb1c     	ld1r	{ v28.4s }, [x24], #4
     190: ad7ffabd     	ldp	q29, q30, [x21, #-0x10]
     194: 910082b5     	add	x21, x21, #0x20
     198: 4f9913a2     	fmla	v2.4s, v29.4s, v25.s[0]
     19c: 4f9913c3     	fmla	v3.4s, v30.4s, v25.s[0]
     1a0: 4f9a13a4     	fmla	v4.4s, v29.4s, v26.s[0]
     1a4: 4f9a13c5     	fmla	v5.4s, v30.4s, v26.s[0]
     1a8: 2d416ad9     	ldp	s25, s26, [x22, #0x8]
     1ac: 4f9813a0     	fmla	v0.4s, v29.4s, v24.s[0]
     1b0: 4f9813c1     	fmla	v1.4s, v30.4s, v24.s[0]
     1b4: bd400318     	ldr	s24, [x24]
     1b8: 4f9b13a6     	fmla	v6.4s, v29.4s, v27.s[0]
     1bc: 4f9b13c7     	fmla	v7.4s, v30.4s, v27.s[0]
     1c0: 4e3ccfb0     	fmla	v16.4s, v29.4s, v28.4s
     1c4: 910082d6     	add	x22, x22, #0x20
     1c8: 4e3ccfd1     	fmla	v17.4s, v30.4s, v28.4s
     1cc: 4f9813b2     	fmla	v18.4s, v29.4s, v24.s[0]
     1d0: 4f9813d3     	fmla	v19.4s, v30.4s, v24.s[0]
     1d4: 4f9913b4     	fmla	v20.4s, v29.4s, v25.s[0]
     1d8: 4f9913d5     	fmla	v21.4s, v30.4s, v25.s[0]
     1dc: 4f9a13b6     	fmla	v22.4s, v29.4s, v26.s[0]
     1e0: 4f9a13d7     	fmla	v23.4s, v30.4s, v26.s[0]
     1e4: 54fffcc1     	b.ne	0x17c <sgemm_full_blocked_8x8_prefetch+0x17c>
     1e8: 17ffffb7     	b	0xc4 <sgemm_full_blocked_8x8_prefetch+0xc4>
     1ec: a9424ff4     	ldp	x20, x19, [sp, #0x20]
     1f0: a94157f6     	ldp	x22, x21, [sp, #0x10]
     1f4: a8c35ff8     	ldp	x24, x23, [sp], #0x30
     1f8: d65f03c0     	ret
