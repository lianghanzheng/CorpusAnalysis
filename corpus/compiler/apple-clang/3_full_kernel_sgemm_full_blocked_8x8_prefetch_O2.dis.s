
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_prefetch>:
       0: 7100041f     	cmp	w0, #0x1
       4: 54000fab     	b.lt	0x1f8 <sgemm_full_blocked_8x8_prefetch+0x1f8>
       8: a9bd5ff8     	stp	x24, x23, [sp, #-0x30]!
       c: a90157f6     	stp	x22, x21, [sp, #0x10]
      10: a9024ff4     	stp	x20, x19, [sp, #0x20]
      14: 93407c2b     	sxtw	x11, w1
      18: 2a0003ea     	mov	w10, w0
      1c: d37e7c2c     	ubfiz	x12, x1, #2, #32
      20: d37b7c4e     	ubfiz	x14, x2, #5, #32
      24: d37e7c4f     	ubfiz	x15, x2, #2, #32
      28: 937b7c50     	sbfiz	x16, x2, #5, #32
      2c: aa1f03e8     	mov	x8, xzr
      30: 2a0203e9     	mov	w9, w2
      34: d1001d4d     	sub	x13, x10, #0x7
      38: d1001d71     	sub	x17, x11, #0x7
      3c: 91004092     	add	x18, x4, #0x10
      40: 91004060     	add	x0, x3, #0x10
      44: 14000006     	b	0x5c <sgemm_full_blocked_8x8_prefetch+0x5c>
      48: 91002108     	add	x8, x8, #0x8
      4c: 8b0e0063     	add	x3, x3, x14
      50: 8b100000     	add	x0, x0, x16
      54: eb0a011f     	cmp	x8, x10
      58: 54000ca2     	b.hs	0x1ec <sgemm_full_blocked_8x8_prefetch+0x1ec>
      5c: 7100043f     	cmp	w1, #0x1
      60: 54ffff4b     	b.lt	0x48 <sgemm_full_blocked_8x8_prefetch+0x48>
      64: 1b017d07     	mul	w7, w8, w1
      68: aa1f03e6     	mov	x6, xzr
      6c: aa1203f3     	mov	x19, x18
      70: aa0403f4     	mov	x20, x4
      74: 8b2748a7     	add	x7, x5, w7, uxtw #2
      78: 1400001f     	b	0xf4 <sgemm_full_blocked_8x8_prefetch+0xf4>
      7c: 6f00e400     	movi	v0.2d, #0000000000000000
      80: 6f00e401     	movi	v1.2d, #0000000000000000
      84: 6f00e402     	movi	v2.2d, #0000000000000000
      88: 6f00e403     	movi	v3.2d, #0000000000000000
      8c: 6f00e404     	movi	v4.2d, #0000000000000000
      90: 6f00e405     	movi	v5.2d, #0000000000000000
      94: 6f00e406     	movi	v6.2d, #0000000000000000
      98: 6f00e407     	movi	v7.2d, #0000000000000000
      9c: 6f00e410     	movi	v16.2d, #0000000000000000
      a0: 6f00e411     	movi	v17.2d, #0000000000000000
      a4: 6f00e412     	movi	v18.2d, #0000000000000000
      a8: 6f00e413     	movi	v19.2d, #0000000000000000
      ac: 6f00e414     	movi	v20.2d, #0000000000000000
      b0: 6f00e415     	movi	v21.2d, #0000000000000000
      b4: 6f00e416     	movi	v22.2d, #0000000000000000
      b8: 6f00e417     	movi	v23.2d, #0000000000000000
      bc: 8b0608f5     	add	x21, x7, x6, lsl #2
      c0: ad0006a0     	stp	q0, q1, [x21]
      c4: ad010ea2     	stp	q2, q3, [x21, #0x20]
      c8: ad0216a4     	stp	q4, q5, [x21, #0x40]
      cc: ad031ea6     	stp	q6, q7, [x21, #0x60]
      d0: ad0446b0     	stp	q16, q17, [x21, #0x80]
      d4: ad054eb2     	stp	q18, q19, [x21, #0xa0]
      d8: ad0656b4     	stp	q20, q21, [x21, #0xc0]
      dc: ad075eb6     	stp	q22, q23, [x21, #0xe0]
      e0: 910020c6     	add	x6, x6, #0x8
      e4: 91008294     	add	x20, x20, #0x20
      e8: 91008273     	add	x19, x19, #0x20
      ec: eb0b00df     	cmp	x6, x11
      f0: 54fffaca     	b.ge	0x48 <sgemm_full_blocked_8x8_prefetch+0x48>
      f4: eb0d011f     	cmp	x8, x13
      f8: 54ffff4a     	b.ge	0xe0 <sgemm_full_blocked_8x8_prefetch+0xe0>
      fc: eb1100df     	cmp	x6, x17
     100: 54ffff0a     	b.ge	0xe0 <sgemm_full_blocked_8x8_prefetch+0xe0>
     104: 7100045f     	cmp	w2, #0x1
     108: aa0903f5     	mov	x21, x9
     10c: aa0303f6     	mov	x22, x3
     110: aa1403f7     	mov	x23, x20
     114: 54fffb4b     	b.lt	0x7c <sgemm_full_blocked_8x8_prefetch+0x7c>
     118: f98002c0     	prfm	pldl1keep, [x22]
     11c: f10006b5     	subs	x21, x21, #0x1
     120: f98002e0     	prfm	pldl1keep, [x23]
     124: 8b0c02f7     	add	x23, x23, x12
     128: 8b0f02d6     	add	x22, x22, x15
     12c: 54ffff61     	b.ne	0x118 <sgemm_full_blocked_8x8_prefetch+0x118>
     130: 6f00e400     	movi	v0.2d, #0000000000000000
     134: 6f00e401     	movi	v1.2d, #0000000000000000
     138: aa0003f5     	mov	x21, x0
     13c: 6f00e402     	movi	v2.2d, #0000000000000000
     140: 6f00e403     	movi	v3.2d, #0000000000000000
     144: aa1303f6     	mov	x22, x19
     148: 6f00e404     	movi	v4.2d, #0000000000000000
     14c: 6f00e405     	movi	v5.2d, #0000000000000000
     150: aa0903f7     	mov	x23, x9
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
     17c: aa1503f8     	mov	x24, x21
     180: 2d7e66b8     	ldp	s24, s25, [x21, #-0x10]
     184: 2d7f6eba     	ldp	s26, s27, [x21, #-0x8]
     188: f10006f7     	subs	x23, x23, #0x1
     18c: 4ddfcb1c     	ld1r	{ v28.4s }, [x24], #4
     190: ad7ffadd     	ldp	q29, q30, [x22, #-0x10]
     194: 910082d6     	add	x22, x22, #0x20
     198: 4f9913a2     	fmla	v2.4s, v29.4s, v25.s[0]
     19c: 4f9913c3     	fmla	v3.4s, v30.4s, v25.s[0]
     1a0: 4f9a13a4     	fmla	v4.4s, v29.4s, v26.s[0]
     1a4: 4f9a13c5     	fmla	v5.4s, v30.4s, v26.s[0]
     1a8: 2d416ab9     	ldp	s25, s26, [x21, #0x8]
     1ac: 4f9813a0     	fmla	v0.4s, v29.4s, v24.s[0]
     1b0: 4f9813c1     	fmla	v1.4s, v30.4s, v24.s[0]
     1b4: bd400318     	ldr	s24, [x24]
     1b8: 4f9b13a6     	fmla	v6.4s, v29.4s, v27.s[0]
     1bc: 4f9b13c7     	fmla	v7.4s, v30.4s, v27.s[0]
     1c0: 4e3ccfb0     	fmla	v16.4s, v29.4s, v28.4s
     1c4: 910082b5     	add	x21, x21, #0x20
     1c8: 4e3ccfd1     	fmla	v17.4s, v30.4s, v28.4s
     1cc: 4f9813b2     	fmla	v18.4s, v29.4s, v24.s[0]
     1d0: 4f9813d3     	fmla	v19.4s, v30.4s, v24.s[0]
     1d4: 4f9913b4     	fmla	v20.4s, v29.4s, v25.s[0]
     1d8: 4f9913d5     	fmla	v21.4s, v30.4s, v25.s[0]
     1dc: 4f9a13b6     	fmla	v22.4s, v29.4s, v26.s[0]
     1e0: 4f9a13d7     	fmla	v23.4s, v30.4s, v26.s[0]
     1e4: 54fffcc1     	b.ne	0x17c <sgemm_full_blocked_8x8_prefetch+0x17c>
     1e8: 17ffffb5     	b	0xbc <sgemm_full_blocked_8x8_prefetch+0xbc>
     1ec: a9424ff4     	ldp	x20, x19, [sp, #0x20]
     1f0: a94157f6     	ldp	x22, x21, [sp, #0x10]
     1f4: a8c35ff8     	ldp	x24, x23, [sp], #0x30
     1f8: d65f03c0     	ret
