
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_4x4_varK>:
       0: 6f00e400     	movi	v0.2d, #0000000000000000
       4: 6f00e401     	movi	v1.2d, #0000000000000000
       8: 7100041f     	cmp	w0, #0x1
       c: 6f00e402     	movi	v2.2d, #0000000000000000
      10: 6f00e403     	movi	v3.2d, #0000000000000000
      14: 5400018b     	b.lt	0x44 <sgemm_micro_4x4_varK+0x44>
      18: 2a0003e8     	mov	w8, w0
      1c: 91002029     	add	x9, x1, #0x8
      20: 2d7f1524     	ldp	s4, s5, [x9, #-0x8]
      24: f1000508     	subs	x8, x8, #0x1
      28: 2cc24127     	ldp	s7, s16, [x9], #0x10
      2c: 3cc10446     	ldr	q6, [x2], #0x10
      30: 4f8410c0     	fmla	v0.4s, v6.4s, v4.s[0]
      34: 4f8510c1     	fmla	v1.4s, v6.4s, v5.s[0]
      38: 4f8710c2     	fmla	v2.4s, v6.4s, v7.s[0]
      3c: 4f9010c3     	fmla	v3.4s, v6.4s, v16.s[0]
      40: 54ffff01     	b.ne	0x20 <sgemm_micro_4x4_varK+0x20>
      44: ad000460     	stp	q0, q1, [x3]
      48: ad010c62     	stp	q2, q3, [x3, #0x20]
      4c: d65f03c0     	ret
