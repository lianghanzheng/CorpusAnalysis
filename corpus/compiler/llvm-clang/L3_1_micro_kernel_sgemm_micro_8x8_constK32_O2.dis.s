
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_8x8_constK32>:
       0: 6f00e400     	movi	v0.2d, #0000000000000000
       4: 6f00e401     	movi	v1.2d, #0000000000000000
       8: 91004008     	add	x8, x0, #0x10
       c: 6f00e402     	movi	v2.2d, #0000000000000000
      10: 6f00e403     	movi	v3.2d, #0000000000000000
      14: 91004029     	add	x9, x1, #0x10
      18: 6f00e404     	movi	v4.2d, #0000000000000000
      1c: 6f00e405     	movi	v5.2d, #0000000000000000
      20: 5280040a     	mov	w10, #0x20              // =32
      24: 6f00e406     	movi	v6.2d, #0000000000000000
      28: 6f00e407     	movi	v7.2d, #0000000000000000
      2c: 6f00e410     	movi	v16.2d, #0000000000000000
      30: 6f00e411     	movi	v17.2d, #0000000000000000
      34: 6f00e412     	movi	v18.2d, #0000000000000000
      38: 6f00e413     	movi	v19.2d, #0000000000000000
      3c: 6f00e414     	movi	v20.2d, #0000000000000000
      40: 6f00e415     	movi	v21.2d, #0000000000000000
      44: 6f00e416     	movi	v22.2d, #0000000000000000
      48: 6f00e417     	movi	v23.2d, #0000000000000000
      4c: aa0803eb     	mov	x11, x8
      50: 2d7e6518     	ldp	s24, s25, [x8, #-0x10]
      54: 2d7f6d1a     	ldp	s26, s27, [x8, #-0x8]
      58: f100054a     	subs	x10, x10, #0x1
      5c: 4ddfc97c     	ld1r	{ v28.4s }, [x11], #4
      60: ad7ff93d     	ldp	q29, q30, [x9, #-0x10]
      64: 91008129     	add	x9, x9, #0x20
      68: 4f9913a2     	fmla	v2.4s, v29.4s, v25.s[0]
      6c: 4f9913c3     	fmla	v3.4s, v30.4s, v25.s[0]
      70: 4f9a13a4     	fmla	v4.4s, v29.4s, v26.s[0]
      74: 4f9a13c5     	fmla	v5.4s, v30.4s, v26.s[0]
      78: 2d416919     	ldp	s25, s26, [x8, #0x8]
      7c: 4f9813a0     	fmla	v0.4s, v29.4s, v24.s[0]
      80: 4f9813c1     	fmla	v1.4s, v30.4s, v24.s[0]
      84: bd400178     	ldr	s24, [x11]
      88: 4f9b13a6     	fmla	v6.4s, v29.4s, v27.s[0]
      8c: 4f9b13c7     	fmla	v7.4s, v30.4s, v27.s[0]
      90: 4e3ccfb0     	fmla	v16.4s, v29.4s, v28.4s
      94: 91008108     	add	x8, x8, #0x20
      98: 4e3ccfd1     	fmla	v17.4s, v30.4s, v28.4s
      9c: 4f9813b2     	fmla	v18.4s, v29.4s, v24.s[0]
      a0: 4f9813d3     	fmla	v19.4s, v30.4s, v24.s[0]
      a4: 4f9913b4     	fmla	v20.4s, v29.4s, v25.s[0]
      a8: 4f9913d5     	fmla	v21.4s, v30.4s, v25.s[0]
      ac: 4f9a13b6     	fmla	v22.4s, v29.4s, v26.s[0]
      b0: 4f9a13d7     	fmla	v23.4s, v30.4s, v26.s[0]
      b4: 54fffcc1     	b.ne	0x4c <sgemm_micro_8x8_constK32+0x4c>
      b8: ad000440     	stp	q0, q1, [x2]
      bc: ad010c42     	stp	q2, q3, [x2, #0x20]
      c0: ad021444     	stp	q4, q5, [x2, #0x40]
      c4: ad031c46     	stp	q6, q7, [x2, #0x60]
      c8: ad044450     	stp	q16, q17, [x2, #0x80]
      cc: ad054c52     	stp	q18, q19, [x2, #0xa0]
      d0: ad065454     	stp	q20, q21, [x2, #0xc0]
      d4: ad075c56     	stp	q22, q23, [x2, #0xe0]
      d8: d65f03c0     	ret
