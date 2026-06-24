
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_6x8x4_varK>:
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
      34: 5400036b     	b.lt	0xa0 <sgemm_micro_6x8x4_varK+0xa0>
      38: 2a0003e8     	mov	w8, w0
      3c: 91004049     	add	x9, x2, #0x10
      40: 9100302a     	add	x10, x1, #0xc
      44: aa0a03eb     	mov	x11, x10
      48: 2d7ed554     	ldp	s20, s21, [x10, #-0xc]
      4c: bc5fc156     	ldur	s22, [x10, #-0x4]
      50: 4ddfc977     	ld1r	{ v23.4s }, [x11], #4
      54: ad7fe538     	ldp	q24, q25, [x9, #-0x10]
      58: f1000508     	subs	x8, x8, #0x1
      5c: 91008129     	add	x9, x9, #0x20
      60: 4f941300     	fmla	v0.4s, v24.4s, v20.s[0]
      64: 4f941321     	fmla	v1.4s, v25.4s, v20.s[0]
      68: bd400174     	ldr	s20, [x11]
      6c: 4f951302     	fmla	v2.4s, v24.4s, v21.s[0]
      70: 4f951323     	fmla	v3.4s, v25.4s, v21.s[0]
      74: bd400955     	ldr	s21, [x10, #0x8]
      78: 4f961304     	fmla	v4.4s, v24.4s, v22.s[0]
      7c: 4f961325     	fmla	v5.4s, v25.4s, v22.s[0]
      80: 9100614a     	add	x10, x10, #0x18
      84: 4e37cf06     	fmla	v6.4s, v24.4s, v23.4s
      88: 4e37cf27     	fmla	v7.4s, v25.4s, v23.4s
      8c: 4f941310     	fmla	v16.4s, v24.4s, v20.s[0]
      90: 4f941331     	fmla	v17.4s, v25.4s, v20.s[0]
      94: 4f951312     	fmla	v18.4s, v24.4s, v21.s[0]
      98: 4f951333     	fmla	v19.4s, v25.4s, v21.s[0]
      9c: 54fffd41     	b.ne	0x44 <sgemm_micro_6x8x4_varK+0x44>
      a0: ad000460     	stp	q0, q1, [x3]
      a4: ad010c62     	stp	q2, q3, [x3, #0x20]
      a8: ad021464     	stp	q4, q5, [x3, #0x40]
      ac: ad031c66     	stp	q6, q7, [x3, #0x60]
      b0: ad044470     	stp	q16, q17, [x3, #0x80]
      b4: ad054c72     	stp	q18, q19, [x3, #0xa0]
      b8: d65f03c0     	ret
