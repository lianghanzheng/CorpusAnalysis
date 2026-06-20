
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_restrict>:
       0: 7100041f     	cmp	w0, #0x1
       4: 54000b0b     	b.lt	0x164 <sgemm_full_blocked_8x8_restrict+0x164>
       8: 7100043f     	cmp	w1, #0x1
       c: 54000acb     	b.lt	0x164 <sgemm_full_blocked_8x8_restrict+0x164>
      10: 2a0103ea     	mov	w10, w1
      14: 937b7c4c     	sbfiz	x12, x2, #5, #32
      18: aa1f03e8     	mov	x8, xzr
      1c: 2a0203e9     	mov	w9, w2
      20: 2a0003eb     	mov	w11, w0
      24: d1001d4d     	sub	x13, x10, #0x7
      28: 9100408e     	add	x14, x4, #0x10
      2c: 9100406f     	add	x15, x3, #0x10
      30: 14000005     	b	0x44 <sgemm_full_blocked_8x8_restrict+0x44>
      34: 91002108     	add	x8, x8, #0x8
      38: 8b0c01ef     	add	x15, x15, x12
      3c: eb0b011f     	cmp	x8, x11
      40: 54000922     	b.hs	0x164 <sgemm_full_blocked_8x8_restrict+0x164>
      44: 4b080010     	sub	w16, w0, w8
      48: 7100221f     	cmp	w16, #0x8
      4c: 54ffff4b     	b.lt	0x34 <sgemm_full_blocked_8x8_restrict+0x34>
      50: 9b0a7d11     	mul	x17, x8, x10
      54: aa1f03f0     	mov	x16, xzr
      58: aa0e03f2     	mov	x18, x14
      5c: 8b1108b1     	add	x17, x5, x17, lsl #2
      60: 1400000e     	b	0x98 <sgemm_full_blocked_8x8_restrict+0x98>
      64: 8b100a21     	add	x1, x17, x16, lsl #2
      68: ad000420     	stp	q0, q1, [x1]
      6c: ad010c22     	stp	q2, q3, [x1, #0x20]
      70: ad021424     	stp	q4, q5, [x1, #0x40]
      74: ad031c26     	stp	q6, q7, [x1, #0x60]
      78: ad044430     	stp	q16, q17, [x1, #0x80]
      7c: ad054c32     	stp	q18, q19, [x1, #0xa0]
      80: ad065434     	stp	q20, q21, [x1, #0xc0]
      84: ad075c36     	stp	q22, q23, [x1, #0xe0]
      88: 91002210     	add	x16, x16, #0x8
      8c: 91008252     	add	x18, x18, #0x20
      90: eb0a021f     	cmp	x16, x10
      94: 54fffd02     	b.hs	0x34 <sgemm_full_blocked_8x8_restrict+0x34>
      98: eb0d021f     	cmp	x16, x13
      9c: 54ffff6a     	b.ge	0x88 <sgemm_full_blocked_8x8_restrict+0x88>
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
      e4: 54fffc0b     	b.lt	0x64 <sgemm_full_blocked_8x8_restrict+0x64>
      e8: aa0f03e1     	mov	x1, x15
      ec: aa1203e3     	mov	x3, x18
      f0: aa0903e4     	mov	x4, x9
      f4: aa0103e6     	mov	x6, x1
      f8: 2d7e6438     	ldp	s24, s25, [x1, #-0x10]
      fc: 2d7f6c3a     	ldp	s26, s27, [x1, #-0x8]
     100: f1000484     	subs	x4, x4, #0x1
     104: 4ddfc8dc     	ld1r	{ v28.4s }, [x6], #4
     108: ad7ff87d     	ldp	q29, q30, [x3, #-0x10]
     10c: 91008063     	add	x3, x3, #0x20
     110: 4f9913a2     	fmla	v2.4s, v29.4s, v25.s[0]
     114: 4f9913c3     	fmla	v3.4s, v30.4s, v25.s[0]
     118: 4f9a13a4     	fmla	v4.4s, v29.4s, v26.s[0]
     11c: 4f9a13c5     	fmla	v5.4s, v30.4s, v26.s[0]
     120: 2d416839     	ldp	s25, s26, [x1, #0x8]
     124: 4f9813a0     	fmla	v0.4s, v29.4s, v24.s[0]
     128: 4f9813c1     	fmla	v1.4s, v30.4s, v24.s[0]
     12c: bd4000d8     	ldr	s24, [x6]
     130: 4f9b13a6     	fmla	v6.4s, v29.4s, v27.s[0]
     134: 4f9b13c7     	fmla	v7.4s, v30.4s, v27.s[0]
     138: 4e3ccfb0     	fmla	v16.4s, v29.4s, v28.4s
     13c: 91008021     	add	x1, x1, #0x20
     140: 4e3ccfd1     	fmla	v17.4s, v30.4s, v28.4s
     144: 4f9813b2     	fmla	v18.4s, v29.4s, v24.s[0]
     148: 4f9813d3     	fmla	v19.4s, v30.4s, v24.s[0]
     14c: 4f9913b4     	fmla	v20.4s, v29.4s, v25.s[0]
     150: 4f9913d5     	fmla	v21.4s, v30.4s, v25.s[0]
     154: 4f9a13b6     	fmla	v22.4s, v29.4s, v26.s[0]
     158: 4f9a13d7     	fmla	v23.4s, v30.4s, v26.s[0]
     15c: 54fffcc1     	b.ne	0xf4 <sgemm_full_blocked_8x8_restrict+0xf4>
     160: 17ffffc1     	b	0x64 <sgemm_full_blocked_8x8_restrict+0x64>
     164: d65f03c0     	ret
