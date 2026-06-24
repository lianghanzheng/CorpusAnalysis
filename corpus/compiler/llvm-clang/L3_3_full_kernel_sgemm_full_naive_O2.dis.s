
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive>:
       0: 7100041f     	cmp	w0, #0x1
       4: 54000a4b     	b.lt	0x14c <sgemm_full_naive+0x14c>
       8: a9be57f6     	stp	x22, x21, [sp, #-0x20]!
       c: a9014ff4     	stp	x20, x19, [sp, #0x10]
      10: 71001c5f     	cmp	w2, #0x7
      14: 2a0203ec     	mov	w12, w2
      18: d37e7c2d     	ubfiz	x13, x1, #2, #32
      1c: 7a418820     	ccmp	w1, #0x1, #0x0, hi
      20: 2a1f03e8     	mov	w8, wzr
      24: aa1f03e9     	mov	x9, xzr
      28: 2a0103ea     	mov	w10, w1
      2c: 2a0003eb     	mov	w11, w0
      30: 1a9f17ee     	cset	w14, eq
      34: 927d6d8f     	and	x15, x12, #0x7ffffff8
      38: 91004070     	add	x16, x3, #0x10
      3c: 14000005     	b	0x50 <sgemm_full_naive+0x50>
      40: 91000529     	add	x9, x9, #0x1
      44: 0b020108     	add	w8, w8, w2
      48: eb0b013f     	cmp	x9, x11
      4c: 540007c0     	b.eq	0x144 <sgemm_full_naive+0x144>
      50: 7100043f     	cmp	w1, #0x1
      54: 54ffff6b     	b.lt	0x40 <sgemm_full_naive+0x40>
      58: 9b0a7d20     	mul	x0, x9, x10
      5c: d37e7d06     	ubfiz	x6, x8, #2, #32
      60: aa1f03f1     	mov	x17, xzr
      64: aa0403e7     	mov	x7, x4
      68: 91004093     	add	x19, x4, #0x10
      6c: 8b060212     	add	x18, x16, x6
      70: 8b060066     	add	x6, x3, x6
      74: 8b0008a0     	add	x0, x5, x0, lsl #2
      78: 14000007     	b	0x94 <sgemm_full_naive+0x94>
      7c: bc317800     	str	s0, [x0, x17, lsl #2]
      80: 91000631     	add	x17, x17, #0x1
      84: 91001273     	add	x19, x19, #0x4
      88: eb0a023f     	cmp	x17, x10
      8c: 910010e7     	add	x7, x7, #0x4
      90: 54fffd80     	b.eq	0x40 <sgemm_full_naive+0x40>
      94: 2f00e400     	movi	d0, #0000000000000000
      98: 7100045f     	cmp	w2, #0x1
      9c: 54ffff0b     	b.lt	0x7c <sgemm_full_naive+0x7c>
      a0: 340003ce     	cbz	w14, 0x118 <sgemm_full_naive+0x118>
      a4: aa1203f4     	mov	x20, x18
      a8: aa1303f5     	mov	x21, x19
      ac: 927d6d96     	and	x22, x12, #0x7ffffff8
      b0: ad7f92a1     	ldp	q1, q4, [x21, #-0x10]
      b4: f10022d6     	subs	x22, x22, #0x8
      b8: ad7f8e82     	ldp	q2, q3, [x20, #-0x10]
      bc: 910082b5     	add	x21, x21, #0x20
      c0: 91008294     	add	x20, x20, #0x20
      c4: 6e21dc41     	fmul	v1.4s, v2.4s, v1.4s
      c8: 5e0c0422     	mov	s2, v1.s[1]
      cc: 1e212800     	fadd	s0, s0, s1
      d0: 5e140425     	mov	s5, v1.s[2]
      d4: 5e1c0421     	mov	s1, v1.s[3]
      d8: 1e222800     	fadd	s0, s0, s2
      dc: 6e24dc62     	fmul	v2.4s, v3.4s, v4.4s
      e0: 1e252800     	fadd	s0, s0, s5
      e4: 5e140443     	mov	s3, v2.s[2]
      e8: 1e212800     	fadd	s0, s0, s1
      ec: 5e0c0441     	mov	s1, v2.s[1]
      f0: 1e222800     	fadd	s0, s0, s2
      f4: 1e212800     	fadd	s0, s0, s1
      f8: 5e1c0441     	mov	s1, v2.s[3]
      fc: 1e232800     	fadd	s0, s0, s3
     100: 1e212800     	fadd	s0, s0, s1
     104: 54fffd61     	b.ne	0xb0 <sgemm_full_naive+0xb0>
     108: eb0c01ff     	cmp	x15, x12
     10c: 927d6d96     	and	x22, x12, #0x7ffffff8
     110: 54fffb60     	b.eq	0x7c <sgemm_full_naive+0x7c>
     114: 14000002     	b	0x11c <sgemm_full_naive+0x11c>
     118: aa1f03f6     	mov	x22, xzr
     11c: 9b161db4     	madd	x20, x13, x22, x7
     120: 8b1608d5     	add	x21, x6, x22, lsl #2
     124: cb160196     	sub	x22, x12, x22
     128: bc4046a1     	ldr	s1, [x21], #0x4
     12c: bd400282     	ldr	s2, [x20]
     130: f10006d6     	subs	x22, x22, #0x1
     134: 8b0d0294     	add	x20, x20, x13
     138: 1f020020     	fmadd	s0, s1, s2, s0
     13c: 54ffff61     	b.ne	0x128 <sgemm_full_naive+0x128>
     140: 17ffffcf     	b	0x7c <sgemm_full_naive+0x7c>
     144: a9414ff4     	ldp	x20, x19, [sp, #0x10]
     148: a8c257f6     	ldp	x22, x21, [sp], #0x20
     14c: d65f03c0     	ret
