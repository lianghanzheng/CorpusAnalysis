
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive>:
       0: 7100041f     	cmp	w0, #0x1
       4: 54000aab     	b.lt	0x158 <sgemm_full_naive+0x158>
       8: f81d0ff7     	str	x23, [sp, #-0x30]!
       c: a90157f6     	stp	x22, x21, [sp, #0x10]
      10: a9024ff4     	stp	x20, x19, [sp, #0x20]
      14: 71001c5f     	cmp	w2, #0x7
      18: 2a0203ec     	mov	w12, w2
      1c: d37e7c2d     	ubfiz	x13, x1, #2, #32
      20: 7a418820     	ccmp	w1, #0x1, #0x0, hi
      24: 2a1f03e8     	mov	w8, wzr
      28: aa1f03e9     	mov	x9, xzr
      2c: 2a0103ea     	mov	w10, w1
      30: 2a0003eb     	mov	w11, w0
      34: 1a9f17ee     	cset	w14, eq
      38: 927d6d8f     	and	x15, x12, #0x7ffffff8
      3c: 91004070     	add	x16, x3, #0x10
      40: 91004091     	add	x17, x4, #0x10
      44: 14000005     	b	0x58 <sgemm_full_naive+0x58>
      48: 91000529     	add	x9, x9, #0x1
      4c: 0b020108     	add	w8, w8, w2
      50: eb0b013f     	cmp	x9, x11
      54: 540007c0     	b.eq	0x14c <sgemm_full_naive+0x14c>
      58: 7100043f     	cmp	w1, #0x1
      5c: 54ffff6b     	b.lt	0x48 <sgemm_full_naive+0x48>
      60: 9b0a7d26     	mul	x6, x9, x10
      64: d37e7d07     	ubfiz	x7, x8, #2, #32
      68: aa1f03f2     	mov	x18, xzr
      6c: aa0403f3     	mov	x19, x4
      70: aa1103f4     	mov	x20, x17
      74: 8b070200     	add	x0, x16, x7
      78: 8b070067     	add	x7, x3, x7
      7c: 8b0608a6     	add	x6, x5, x6, lsl #2
      80: 14000007     	b	0x9c <sgemm_full_naive+0x9c>
      84: bc3278c0     	str	s0, [x6, x18, lsl #2]
      88: 91000652     	add	x18, x18, #0x1
      8c: 91001294     	add	x20, x20, #0x4
      90: eb0a025f     	cmp	x18, x10
      94: 91001273     	add	x19, x19, #0x4
      98: 54fffd80     	b.eq	0x48 <sgemm_full_naive+0x48>
      9c: 2f00e400     	movi	d0, #0000000000000000
      a0: 7100045f     	cmp	w2, #0x1
      a4: 54ffff0b     	b.lt	0x84 <sgemm_full_naive+0x84>
      a8: 340003ce     	cbz	w14, 0x120 <sgemm_full_naive+0x120>
      ac: aa0f03f5     	mov	x21, x15
      b0: aa1403f6     	mov	x22, x20
      b4: aa0003f7     	mov	x23, x0
      b8: ad7f92c1     	ldp	q1, q4, [x22, #-0x10]
      bc: f10022b5     	subs	x21, x21, #0x8
      c0: ad7f8ee2     	ldp	q2, q3, [x23, #-0x10]
      c4: 910082f7     	add	x23, x23, #0x20
      c8: 910082d6     	add	x22, x22, #0x20
      cc: 6e21dc41     	fmul	v1.4s, v2.4s, v1.4s
      d0: 5e0c0422     	mov	s2, v1.s[1]
      d4: 1e212800     	fadd	s0, s0, s1
      d8: 5e140425     	mov	s5, v1.s[2]
      dc: 5e1c0421     	mov	s1, v1.s[3]
      e0: 1e222800     	fadd	s0, s0, s2
      e4: 6e24dc62     	fmul	v2.4s, v3.4s, v4.4s
      e8: 1e252800     	fadd	s0, s0, s5
      ec: 5e140443     	mov	s3, v2.s[2]
      f0: 1e212800     	fadd	s0, s0, s1
      f4: 5e0c0441     	mov	s1, v2.s[1]
      f8: 1e222800     	fadd	s0, s0, s2
      fc: 1e212800     	fadd	s0, s0, s1
     100: 5e1c0441     	mov	s1, v2.s[3]
     104: 1e232800     	fadd	s0, s0, s3
     108: 1e212800     	fadd	s0, s0, s1
     10c: 54fffd61     	b.ne	0xb8 <sgemm_full_naive+0xb8>
     110: eb0c01ff     	cmp	x15, x12
     114: aa0f03f7     	mov	x23, x15
     118: 54fffb60     	b.eq	0x84 <sgemm_full_naive+0x84>
     11c: 14000002     	b	0x124 <sgemm_full_naive+0x124>
     120: aa1f03f7     	mov	x23, xzr
     124: 9b174db5     	madd	x21, x13, x23, x19
     128: 8b1708f6     	add	x22, x7, x23, lsl #2
     12c: cb170197     	sub	x23, x12, x23
     130: bc4046c1     	ldr	s1, [x22], #0x4
     134: bd4002a2     	ldr	s2, [x21]
     138: f10006f7     	subs	x23, x23, #0x1
     13c: 8b0d02b5     	add	x21, x21, x13
     140: 1f020020     	fmadd	s0, s1, s2, s0
     144: 54ffff61     	b.ne	0x130 <sgemm_full_naive+0x130>
     148: 17ffffcf     	b	0x84 <sgemm_full_naive+0x84>
     14c: a9424ff4     	ldp	x20, x19, [sp, #0x20]
     150: a94157f6     	ldp	x22, x21, [sp, #0x10]
     154: f84307f7     	ldr	x23, [sp], #0x30
     158: d65f03c0     	ret
