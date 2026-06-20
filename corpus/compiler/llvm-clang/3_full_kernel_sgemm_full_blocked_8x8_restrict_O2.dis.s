
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_restrict>:
       0: 7100041f     	cmp	w0, #0x1
       4: 54000b0b     	b.lt	0x164 <sgemm_full_blocked_8x8_restrict+0x164>
       8: 93407c29     	sxtw	x9, w1
       c: 2a0003ea     	mov	w10, w0
      10: 937b7c4d     	sbfiz	x13, x2, #5, #32
      14: aa1f03e8     	mov	x8, xzr
      18: 2a0203eb     	mov	w11, w2
      1c: d1001d4c     	sub	x12, x10, #0x7
      20: d1001d2e     	sub	x14, x9, #0x7
      24: 9100406f     	add	x15, x3, #0x10
      28: 91004090     	add	x16, x4, #0x10
      2c: 14000005     	b	0x40 <sgemm_full_blocked_8x8_restrict+0x40>
      30: 91002108     	add	x8, x8, #0x8
      34: 8b0d01ef     	add	x15, x15, x13
      38: eb0a011f     	cmp	x8, x10
      3c: 54000942     	b.hs	0x164 <sgemm_full_blocked_8x8_restrict+0x164>
      40: 7100043f     	cmp	w1, #0x1
      44: 54ffff6b     	b.lt	0x30 <sgemm_full_blocked_8x8_restrict+0x30>
      48: 1b087c32     	mul	w18, w1, w8
      4c: aa1f03f1     	mov	x17, xzr
      50: aa1003e0     	mov	x0, x16
      54: 8b3248b2     	add	x18, x5, w18, uxtw #2
      58: 1400000e     	b	0x90 <sgemm_full_blocked_8x8_restrict+0x90>
      5c: 8b110a43     	add	x3, x18, x17, lsl #2
      60: ad000460     	stp	q0, q1, [x3]
      64: ad010c62     	stp	q2, q3, [x3, #0x20]
      68: ad021464     	stp	q4, q5, [x3, #0x40]
      6c: ad031c66     	stp	q6, q7, [x3, #0x60]
      70: ad044470     	stp	q16, q17, [x3, #0x80]
      74: ad054c72     	stp	q18, q19, [x3, #0xa0]
      78: ad065474     	stp	q20, q21, [x3, #0xc0]
      7c: ad075c76     	stp	q22, q23, [x3, #0xe0]
      80: 91002231     	add	x17, x17, #0x8
      84: 91008000     	add	x0, x0, #0x20
      88: eb09023f     	cmp	x17, x9
      8c: 54fffd2a     	b.ge	0x30 <sgemm_full_blocked_8x8_restrict+0x30>
      90: eb0c011f     	cmp	x8, x12
      94: 54ffff6a     	b.ge	0x80 <sgemm_full_blocked_8x8_restrict+0x80>
      98: eb0e023f     	cmp	x17, x14
      9c: 54ffff2a     	b.ge	0x80 <sgemm_full_blocked_8x8_restrict+0x80>
      a0: 6f00e400     	movi	v0.2d, #0000000000000000
      a4: 6f00e401     	movi	v1.2d, #0000000000000000
      a8: 7100045f     	cmp	w2, #0x1
      ac: 6f00e402     	movi	v2.2d, #0000000000000000
      b0: 6f00e403     	movi	v3.2d, #0000000000000000
      b4: 6f00e404     	movi	v4.2d, #0000000000000000
      b8: 6f00e405     	movi	v5.2d, #0000000000000000
      bc: 6f00e406     	movi	v6.2d, #0000000000000000
      c0: 6f00e407     	movi	v7.2d, #0000000000000000
      c4: 6f00e410     	movi	v16.2d, #0000000000000000
      c8: 6f00e411     	movi	v17.2d, #0000000000000000
      cc: 6f00e412     	movi	v18.2d, #0000000000000000
      d0: 6f00e413     	movi	v19.2d, #0000000000000000
      d4: 6f00e414     	movi	v20.2d, #0000000000000000
      d8: 6f00e415     	movi	v21.2d, #0000000000000000
      dc: 6f00e416     	movi	v22.2d, #0000000000000000
      e0: 6f00e417     	movi	v23.2d, #0000000000000000
      e4: 54fffbcb     	b.lt	0x5c <sgemm_full_blocked_8x8_restrict+0x5c>
      e8: aa0003e3     	mov	x3, x0
      ec: aa0f03e4     	mov	x4, x15
      f0: aa0b03e6     	mov	x6, x11
      f4: aa0403e7     	mov	x7, x4
      f8: 2d7e6498     	ldp	s24, s25, [x4, #-0x10]
      fc: 2d7f6c9a     	ldp	s26, s27, [x4, #-0x8]
     100: f10004c6     	subs	x6, x6, #0x1
     104: 4ddfc8fc     	ld1r	{ v28.4s }, [x7], #4
     108: ad7ff87d     	ldp	q29, q30, [x3, #-0x10]
     10c: 91008063     	add	x3, x3, #0x20
     110: 4f9913a2     	fmla	v2.4s, v29.4s, v25.s[0]
     114: 4f9913c3     	fmla	v3.4s, v30.4s, v25.s[0]
     118: 4f9a13a4     	fmla	v4.4s, v29.4s, v26.s[0]
     11c: 4f9a13c5     	fmla	v5.4s, v30.4s, v26.s[0]
     120: 2d416899     	ldp	s25, s26, [x4, #0x8]
     124: 4f9813a0     	fmla	v0.4s, v29.4s, v24.s[0]
     128: 4f9813c1     	fmla	v1.4s, v30.4s, v24.s[0]
     12c: bd4000f8     	ldr	s24, [x7]
     130: 4f9b13a6     	fmla	v6.4s, v29.4s, v27.s[0]
     134: 4f9b13c7     	fmla	v7.4s, v30.4s, v27.s[0]
     138: 4e3ccfb0     	fmla	v16.4s, v29.4s, v28.4s
     13c: 91008084     	add	x4, x4, #0x20
     140: 4e3ccfd1     	fmla	v17.4s, v30.4s, v28.4s
     144: 4f9813b2     	fmla	v18.4s, v29.4s, v24.s[0]
     148: 4f9813d3     	fmla	v19.4s, v30.4s, v24.s[0]
     14c: 4f9913b4     	fmla	v20.4s, v29.4s, v25.s[0]
     150: 4f9913d5     	fmla	v21.4s, v30.4s, v25.s[0]
     154: 4f9a13b6     	fmla	v22.4s, v29.4s, v26.s[0]
     158: 4f9a13d7     	fmla	v23.4s, v30.4s, v26.s[0]
     15c: 54fffcc1     	b.ne	0xf4 <sgemm_full_blocked_8x8_restrict+0xf4>
     160: 17ffffbf     	b	0x5c <sgemm_full_blocked_8x8_restrict+0x5c>
     164: d65f03c0     	ret
