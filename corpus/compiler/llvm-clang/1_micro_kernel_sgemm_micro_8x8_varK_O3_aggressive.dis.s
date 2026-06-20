
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_8x8_varK>:
       0: 6f00e400     	movi	v0.2d, #0000000000000000
       4: 6f00e401     	movi	v1.2d, #0000000000000000
       8: 7100041f     	cmp	w0, #0x1
       c: 6f00e402     	movi	v2.2d, #0000000000000000
      10: 6f00e403     	movi	v3.2d, #0000000000000000
      14: 6f00e404     	movi	v4.2d, #0000000000000000
      18: 6f00e405     	movi	v5.2d, #0000000000000000
      1c: 6f00e406     	movi	v6.2d, #0000000000000000
      20: 6f00e407     	movi	v7.2d, #0000000000000000
      24: 6f00e410     	movi	v16.2d, #0000000000000000
      28: 6f00e411     	movi	v17.2d, #0000000000000000
      2c: 6f00e412     	movi	v18.2d, #0000000000000000
      30: 6f00e413     	movi	v19.2d, #0000000000000000
      34: 6f00e414     	movi	v20.2d, #0000000000000000
      38: 6f00e415     	movi	v21.2d, #0000000000000000
      3c: 6f00e416     	movi	v22.2d, #0000000000000000
      40: 6f00e417     	movi	v23.2d, #0000000000000000
      44: 540003eb     	b.lt	0xc0 <sgemm_micro_8x8_varK+0xc0>
      48: 2a0003e8     	mov	w8, w0
      4c: 91004029     	add	x9, x1, #0x10
      50: 9100404a     	add	x10, x2, #0x10
      54: aa0903eb     	mov	x11, x9
      58: 2d7e6538     	ldp	s24, s25, [x9, #-0x10]
      5c: 2d7f6d3a     	ldp	s26, s27, [x9, #-0x8]
      60: f1000508     	subs	x8, x8, #0x1
      64: 4ddfc97c     	ld1r	{ v28.4s }, [x11], #4
      68: ad7ff95d     	ldp	q29, q30, [x10, #-0x10]
      6c: 9100814a     	add	x10, x10, #0x20
      70: 4f9913a2     	fmla	v2.4s, v29.4s, v25.s[0]
      74: 4f9913c3     	fmla	v3.4s, v30.4s, v25.s[0]
      78: 4f9a13a4     	fmla	v4.4s, v29.4s, v26.s[0]
      7c: 4f9a13c5     	fmla	v5.4s, v30.4s, v26.s[0]
      80: 2d416939     	ldp	s25, s26, [x9, #0x8]
      84: 4f9813a0     	fmla	v0.4s, v29.4s, v24.s[0]
      88: 4f9813c1     	fmla	v1.4s, v30.4s, v24.s[0]
      8c: bd400178     	ldr	s24, [x11]
      90: 4f9b13a6     	fmla	v6.4s, v29.4s, v27.s[0]
      94: 4f9b13c7     	fmla	v7.4s, v30.4s, v27.s[0]
      98: 4e3ccfb0     	fmla	v16.4s, v29.4s, v28.4s
      9c: 91008129     	add	x9, x9, #0x20
      a0: 4e3ccfd1     	fmla	v17.4s, v30.4s, v28.4s
      a4: 4f9813b2     	fmla	v18.4s, v29.4s, v24.s[0]
      a8: 4f9813d3     	fmla	v19.4s, v30.4s, v24.s[0]
      ac: 4f9913b4     	fmla	v20.4s, v29.4s, v25.s[0]
      b0: 4f9913d5     	fmla	v21.4s, v30.4s, v25.s[0]
      b4: 4f9a13b6     	fmla	v22.4s, v29.4s, v26.s[0]
      b8: 4f9a13d7     	fmla	v23.4s, v30.4s, v26.s[0]
      bc: 54fffcc1     	b.ne	0x54 <sgemm_micro_8x8_varK+0x54>
      c0: ad000460     	stp	q0, q1, [x3]
      c4: ad010c62     	stp	q2, q3, [x3, #0x20]
      c8: ad021464     	stp	q4, q5, [x3, #0x40]
      cc: ad031c66     	stp	q6, q7, [x3, #0x60]
      d0: ad044470     	stp	q16, q17, [x3, #0x80]
      d4: ad054c72     	stp	q18, q19, [x3, #0xa0]
      d8: ad065474     	stp	q20, q21, [x3, #0xc0]
      dc: ad075c76     	stp	q22, q23, [x3, #0xe0]
      e0: d65f03c0     	ret
