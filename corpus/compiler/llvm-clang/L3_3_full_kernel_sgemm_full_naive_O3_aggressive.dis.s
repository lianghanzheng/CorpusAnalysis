
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400098b     	b.lt	0x134 <sgemm_full_naive+0x134>
       8: 7100043f     	cmp	w1, #0x1
       c: 5400094b     	b.lt	0x134 <sgemm_full_naive+0x134>
      10: 7100005f     	cmp	w2, #0x0
      14: 2a0103e8     	mov	w8, w1
      18: 5400090d     	b.le	0x138 <sgemm_full_naive+0x138>
      1c: 71001c5f     	cmp	w2, #0x7
      20: 2a0203ea     	mov	w10, w2
      24: d37e7c4c     	ubfiz	x12, x2, #2, #32
      28: 7a418820     	ccmp	w1, #0x1, #0x0, hi
      2c: d37ef50d     	lsl	x13, x8, #2
      30: aa1f03e9     	mov	x9, xzr
      34: 2a0003eb     	mov	w11, w0
      38: 1a9f17ee     	cset	w14, eq
      3c: 927d6d4f     	and	x15, x10, #0x7ffffff8
      40: 91004070     	add	x16, x3, #0x10
      44: 14000006     	b	0x5c <sgemm_full_naive+0x5c>
      48: 91000529     	add	x9, x9, #0x1
      4c: 8b0c0210     	add	x16, x16, x12
      50: 8b0c0063     	add	x3, x3, x12
      54: eb0b013f     	cmp	x9, x11
      58: 540006e0     	b.eq	0x134 <sgemm_full_naive+0x134>
      5c: 9b087d32     	mul	x18, x9, x8
      60: aa1f03f1     	mov	x17, xzr
      64: aa0403e0     	mov	x0, x4
      68: 91004081     	add	x1, x4, #0x10
      6c: 8b1208b2     	add	x18, x5, x18, lsl #2
      70: 14000007     	b	0x8c <sgemm_full_naive+0x8c>
      74: bc317a40     	str	s0, [x18, x17, lsl #2]
      78: 91000631     	add	x17, x17, #0x1
      7c: 91001021     	add	x1, x1, #0x4
      80: eb08023f     	cmp	x17, x8
      84: 91001000     	add	x0, x0, #0x4
      88: 54fffe00     	b.eq	0x48 <sgemm_full_naive+0x48>
      8c: 2f00e400     	movi	d0, #0000000000000000
      90: 340003ce     	cbz	w14, 0x108 <sgemm_full_naive+0x108>
      94: aa1003e2     	mov	x2, x16
      98: aa0103e6     	mov	x6, x1
      9c: 927d6d47     	and	x7, x10, #0x7ffffff8
      a0: ad7f90c1     	ldp	q1, q4, [x6, #-0x10]
      a4: f10020e7     	subs	x7, x7, #0x8
      a8: ad7f8c42     	ldp	q2, q3, [x2, #-0x10]
      ac: 910080c6     	add	x6, x6, #0x20
      b0: 91008042     	add	x2, x2, #0x20
      b4: 6e21dc41     	fmul	v1.4s, v2.4s, v1.4s
      b8: 5e0c0422     	mov	s2, v1.s[1]
      bc: 1e212800     	fadd	s0, s0, s1
      c0: 5e140425     	mov	s5, v1.s[2]
      c4: 5e1c0421     	mov	s1, v1.s[3]
      c8: 1e222800     	fadd	s0, s0, s2
      cc: 6e24dc62     	fmul	v2.4s, v3.4s, v4.4s
      d0: 1e252800     	fadd	s0, s0, s5
      d4: 5e140443     	mov	s3, v2.s[2]
      d8: 1e212800     	fadd	s0, s0, s1
      dc: 5e0c0441     	mov	s1, v2.s[1]
      e0: 1e222800     	fadd	s0, s0, s2
      e4: 1e212800     	fadd	s0, s0, s1
      e8: 5e1c0441     	mov	s1, v2.s[3]
      ec: 1e232800     	fadd	s0, s0, s3
      f0: 1e212800     	fadd	s0, s0, s1
      f4: 54fffd61     	b.ne	0xa0 <sgemm_full_naive+0xa0>
      f8: eb0a01ff     	cmp	x15, x10
      fc: 927d6d47     	and	x7, x10, #0x7ffffff8
     100: 54fffba0     	b.eq	0x74 <sgemm_full_naive+0x74>
     104: 14000002     	b	0x10c <sgemm_full_naive+0x10c>
     108: aa1f03e7     	mov	x7, xzr
     10c: 9b0701a2     	madd	x2, x13, x7, x0
     110: 8b070866     	add	x6, x3, x7, lsl #2
     114: cb070147     	sub	x7, x10, x7
     118: bc4044c1     	ldr	s1, [x6], #0x4
     11c: bd400042     	ldr	s2, [x2]
     120: f10004e7     	subs	x7, x7, #0x1
     124: 8b0d0042     	add	x2, x2, x13
     128: 1f020020     	fmadd	s0, s1, s2, s0
     12c: 54ffff61     	b.ne	0x118 <sgemm_full_naive+0x118>
     130: 17ffffd1     	b	0x74 <sgemm_full_naive+0x74>
     134: d65f03c0     	ret
     138: 9ba07d08     	umull	x8, w8, w0
     13c: aa0503e0     	mov	x0, x5
     140: 2a1f03e1     	mov	w1, wzr
     144: d37ef502     	lsl	x2, x8, #2
     148: 14000000     	b	0x148 <sgemm_full_naive+0x148>
