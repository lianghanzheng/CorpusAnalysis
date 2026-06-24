
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_4x4_constK8>:
       0: 6f00e400     	movi	v0.2d, #0000000000000000
       4: 6f00e401     	movi	v1.2d, #0000000000000000
       8: 6f00e402     	movi	v2.2d, #0000000000000000
       c: 6f00e403     	movi	v3.2d, #0000000000000000
      10: 6d401c04     	ldp	d4, d7, [x0]
      14: ad401825     	ldp	q5, q6, [x1]
      18: 4fa410a0     	fmla	v0.4s, v5.4s, v4.s[1]
      1c: 4f8410a1     	fmla	v1.4s, v5.4s, v4.s[0]
      20: 4fa710a2     	fmla	v2.4s, v5.4s, v7.s[1]
      24: 4f8710a3     	fmla	v3.4s, v5.4s, v7.s[0]
      28: 6d411404     	ldp	d4, d5, [x0, #0x10]
      2c: 4fa410c0     	fmla	v0.4s, v6.4s, v4.s[1]
      30: 4f8410c1     	fmla	v1.4s, v6.4s, v4.s[0]
      34: 4fa510c2     	fmla	v2.4s, v6.4s, v5.s[1]
      38: 4f8510c3     	fmla	v3.4s, v6.4s, v5.s[0]
      3c: ad411427     	ldp	q7, q5, [x1, #0x20]
      40: 6d421804     	ldp	d4, d6, [x0, #0x20]
      44: 4fa410e0     	fmla	v0.4s, v7.4s, v4.s[1]
      48: 4f8410e1     	fmla	v1.4s, v7.4s, v4.s[0]
      4c: 4fa610e2     	fmla	v2.4s, v7.4s, v6.s[1]
      50: 4f8610e3     	fmla	v3.4s, v7.4s, v6.s[0]
      54: 6d431804     	ldp	d4, d6, [x0, #0x30]
      58: 4fa410a0     	fmla	v0.4s, v5.4s, v4.s[1]
      5c: 4f8410a1     	fmla	v1.4s, v5.4s, v4.s[0]
      60: 4fa610a2     	fmla	v2.4s, v5.4s, v6.s[1]
      64: 4f8610a3     	fmla	v3.4s, v5.4s, v6.s[0]
      68: ad421427     	ldp	q7, q5, [x1, #0x40]
      6c: 6d441804     	ldp	d4, d6, [x0, #0x40]
      70: 4fa410e0     	fmla	v0.4s, v7.4s, v4.s[1]
      74: 4f8410e1     	fmla	v1.4s, v7.4s, v4.s[0]
      78: 4fa610e2     	fmla	v2.4s, v7.4s, v6.s[1]
      7c: 4f8610e3     	fmla	v3.4s, v7.4s, v6.s[0]
      80: 6d451804     	ldp	d4, d6, [x0, #0x50]
      84: 4fa410a0     	fmla	v0.4s, v5.4s, v4.s[1]
      88: 4f8410a1     	fmla	v1.4s, v5.4s, v4.s[0]
      8c: 4fa610a2     	fmla	v2.4s, v5.4s, v6.s[1]
      90: 4f8610a3     	fmla	v3.4s, v5.4s, v6.s[0]
      94: ad431427     	ldp	q7, q5, [x1, #0x60]
      98: 6d461804     	ldp	d4, d6, [x0, #0x60]
      9c: 4fa410e0     	fmla	v0.4s, v7.4s, v4.s[1]
      a0: 4f8410e1     	fmla	v1.4s, v7.4s, v4.s[0]
      a4: 4fa610e2     	fmla	v2.4s, v7.4s, v6.s[1]
      a8: 4f8610e3     	fmla	v3.4s, v7.4s, v6.s[0]
      ac: 6d471804     	ldp	d4, d6, [x0, #0x70]
      b0: 4fa410a0     	fmla	v0.4s, v5.4s, v4.s[1]
      b4: 4f8410a1     	fmla	v1.4s, v5.4s, v4.s[0]
      b8: 4fa610a2     	fmla	v2.4s, v5.4s, v6.s[1]
      bc: 4f8610a3     	fmla	v3.4s, v5.4s, v6.s[0]
      c0: ad000041     	stp	q1, q0, [x2]
      c4: ad010843     	stp	q3, q2, [x2, #0x20]
      c8: d65f03c0     	ret
