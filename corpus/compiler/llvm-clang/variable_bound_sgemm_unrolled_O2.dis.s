
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_unrolled>:
       0: 7100041f     	cmp	w0, #0x1
       4: 54000feb     	b.lt	0x200 <sgemm_unrolled+0x200>
       8: f81b0ffb     	str	x27, [sp, #-0x50]!
       c: a90167fa     	stp	x26, x25, [sp, #0x10]
      10: a9025ff8     	stp	x24, x23, [sp, #0x20]
      14: a90357f6     	stp	x22, x21, [sp, #0x30]
      18: a9044ff4     	stp	x20, x19, [sp, #0x40]
      1c: 2a0103ea     	mov	w10, w1
      20: 93407c4b     	sxtw	x11, w2
      24: 93407c2c     	sxtw	x12, w1
      28: 8b21454e     	add	x14, x10, w1, uxtw #1
      2c: d37c7c2d     	ubfiz	x13, x1, #4, #32
      30: d37d7c2f     	ubfiz	x15, x1, #3, #32
      34: 937e7c50     	sbfiz	x16, x2, #2, #32
      38: 937e7c31     	sbfiz	x17, x1, #2, #32
      3c: 2a1f03e8     	mov	w8, wzr
      40: d37ef5ce     	lsl	x14, x14, #2
      44: aa1f03e9     	mov	x9, xzr
      48: 2a0003f2     	mov	w18, w0
      4c: 91002060     	add	x0, x3, #0x8
      50: 91004066     	add	x6, x3, #0x10
      54: 14000007     	b	0x70 <sgemm_unrolled+0x70>
      58: 91000529     	add	x9, x9, #0x1
      5c: 0b020108     	add	w8, w8, w2
      60: 8b1000c6     	add	x6, x6, x16
      64: eb12013f     	cmp	x9, x18
      68: 8b100063     	add	x3, x3, x16
      6c: 54000c00     	b.eq	0x1ec <sgemm_unrolled+0x1ec>
      70: 7100043f     	cmp	w1, #0x1
      74: 54ffff2b     	b.lt	0x58 <sgemm_unrolled+0x58>
      78: 9b0c7d34     	mul	x20, x9, x12
      7c: 8b284813     	add	x19, x0, w8, uxtw #2
      80: aa1f03e7     	mov	x7, xzr
      84: aa0403f5     	mov	x21, x4
      88: 8b1408b4     	add	x20, x5, x20, lsl #2
      8c: 14000009     	b	0xb0 <sgemm_unrolled+0xb0>
      90: 1e232842     	fadd	s2, s2, s3
      94: 910012b5     	add	x21, x21, #0x4
      98: 1e222821     	fadd	s1, s1, s2
      9c: 1e212800     	fadd	s0, s0, s1
      a0: bc277a80     	str	s0, [x20, x7, lsl #2]
      a4: 910004e7     	add	x7, x7, #0x1
      a8: eb0a00ff     	cmp	x7, x10
      ac: 54fffd60     	b.eq	0x58 <sgemm_unrolled+0x58>
      b0: 7100105f     	cmp	w2, #0x4
      b4: 5400034b     	b.lt	0x11c <sgemm_unrolled+0x11c>
      b8: 2f00e400     	movi	d0, #0000000000000000
      bc: 2f00e401     	movi	d1, #0000000000000000
      c0: aa1303f6     	mov	x22, x19
      c4: 2f00e402     	movi	d2, #0000000000000000
      c8: 2f00e403     	movi	d3, #0000000000000000
      cc: aa1503f7     	mov	x23, x21
      d0: 52800078     	mov	w24, #0x3               // =3
      d4: 2d7f1ac5     	ldp	s5, s6, [x22, #-0x8]
      d8: 91001318     	add	x24, x24, #0x4
      dc: 2cc24ad1     	ldp	s17, s18, [x22], #0x10
      e0: bd4002e4     	ldr	s4, [x23]
      e4: bc6a7ae7     	ldr	s7, [x23, x10, lsl #2]
      e8: eb0b031f     	cmp	x24, x11
      ec: bc6f6af0     	ldr	s16, [x23, x15]
      f0: bc6e6af3     	ldr	s19, [x23, x14]
      f4: 8b0d02f7     	add	x23, x23, x13
      f8: 1f040ca3     	fmadd	s3, s5, s4, s3
      fc: 1f0708c2     	fmadd	s2, s6, s7, s2
     100: 1f100621     	fmadd	s1, s17, s16, s1
     104: 1f130240     	fmadd	s0, s18, s19, s0
     108: 54fffe6b     	b.lt	0xd4 <sgemm_unrolled+0xd4>
     10c: 121e7456     	and	w22, w2, #0xfffffffc
     110: 6b0202df     	cmp	w22, w2
     114: 54fffbea     	b.ge	0x90 <sgemm_unrolled+0x90>
     118: 14000008     	b	0x138 <sgemm_unrolled+0x138>
     11c: 2f00e403     	movi	d3, #0000000000000000
     120: 2f00e402     	movi	d2, #0000000000000000
     124: 2a1f03f6     	mov	w22, wzr
     128: 2f00e401     	movi	d1, #0000000000000000
     12c: 2f00e400     	movi	d0, #0000000000000000
     130: 6b0202df     	cmp	w22, w2
     134: 54fffaea     	b.ge	0x90 <sgemm_unrolled+0x90>
     138: 93407ed6     	sxtw	x22, w22
     13c: cb160177     	sub	x23, x11, x22
     140: f10022ff     	cmp	x23, #0x8
     144: 54000403     	b.lo	0x1c4 <sgemm_unrolled+0x1c4>
     148: 7100043f     	cmp	w1, #0x1
     14c: 540003c1     	b.ne	0x1c4 <sgemm_unrolled+0x1c4>
     150: d37ef6da     	lsl	x26, x22, #2
     154: 927df2f8     	and	x24, x23, #0xfffffffffffffff8
     158: 927df2fb     	and	x27, x23, #0xfffffffffffffff8
     15c: 8b160316     	add	x22, x24, x22
     160: 8b1a00d9     	add	x25, x6, x26
     164: 8b1a02ba     	add	x26, x21, x26
     168: acc11f44     	ldp	q4, q7, [x26], #0x20
     16c: ad7f9b25     	ldp	q5, q6, [x25, #-0x10]
     170: f100237b     	subs	x27, x27, #0x8
     174: 91008339     	add	x25, x25, #0x20
     178: 6e24dca4     	fmul	v4.4s, v5.4s, v4.4s
     17c: 5e0c0485     	mov	s5, v4.s[1]
     180: 1e242863     	fadd	s3, s3, s4
     184: 5e140490     	mov	s16, v4.s[2]
     188: 5e1c0484     	mov	s4, v4.s[3]
     18c: 1e252863     	fadd	s3, s3, s5
     190: 6e27dcc5     	fmul	v5.4s, v6.4s, v7.4s
     194: 1e302863     	fadd	s3, s3, s16
     198: 5e1404a6     	mov	s6, v5.s[2]
     19c: 1e242863     	fadd	s3, s3, s4
     1a0: 5e0c04a4     	mov	s4, v5.s[1]
     1a4: 1e252863     	fadd	s3, s3, s5
     1a8: 1e242863     	fadd	s3, s3, s4
     1ac: 5e1c04a4     	mov	s4, v5.s[3]
     1b0: 1e262863     	fadd	s3, s3, s6
     1b4: 1e242863     	fadd	s3, s3, s4
     1b8: 54fffd81     	b.ne	0x168 <sgemm_unrolled+0x168>
     1bc: eb1802ff     	cmp	x23, x24
     1c0: 54fff680     	b.eq	0x90 <sgemm_unrolled+0x90>
     1c4: 9b167e37     	mul	x23, x17, x22
     1c8: 8b160878     	add	x24, x3, x22, lsl #2
     1cc: cb160176     	sub	x22, x11, x22
     1d0: bc404704     	ldr	s4, [x24], #0x4
     1d4: bc776aa5     	ldr	s5, [x21, x23]
     1d8: f10006d6     	subs	x22, x22, #0x1
     1dc: 8b1102f7     	add	x23, x23, x17
     1e0: 1f050c83     	fmadd	s3, s4, s5, s3
     1e4: 54ffff61     	b.ne	0x1d0 <sgemm_unrolled+0x1d0>
     1e8: 17ffffaa     	b	0x90 <sgemm_unrolled+0x90>
     1ec: a9444ff4     	ldp	x20, x19, [sp, #0x40]
     1f0: a94357f6     	ldp	x22, x21, [sp, #0x30]
     1f4: a9425ff8     	ldp	x24, x23, [sp, #0x20]
     1f8: a94167fa     	ldp	x26, x25, [sp, #0x10]
     1fc: f84507fb     	ldr	x27, [sp], #0x50
     200: d65f03c0     	ret
