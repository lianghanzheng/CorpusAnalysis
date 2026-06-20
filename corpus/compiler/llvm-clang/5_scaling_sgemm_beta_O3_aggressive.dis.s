
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_beta>:
       0: 7100041f     	cmp	w0, #0x1
       4: 540004eb     	b.lt	0xa0 <sgemm_beta+0xa0>
       8: 7100043f     	cmp	w1, #0x1
       c: 540004ab     	b.lt	0xa0 <sgemm_beta+0xa0>
      10: 2a0103e9     	mov	w9, w1
      14: 937e7c6a     	sbfiz	x10, x3, #2, #32
      18: aa1f03e8     	mov	x8, xzr
      1c: 2a0003eb     	mov	w11, w0
      20: 927d6d2c     	and	x12, x9, #0x7ffffff8
      24: 9100404d     	add	x13, x2, #0x10
      28: 14000006     	b	0x40 <sgemm_beta+0x40>
      2c: 91000508     	add	x8, x8, #0x1
      30: 8b0a01ad     	add	x13, x13, x10
      34: 8b0a0042     	add	x2, x2, x10
      38: eb0b011f     	cmp	x8, x11
      3c: 54000320     	b.eq	0xa0 <sgemm_beta+0xa0>
      40: 7100203f     	cmp	w1, #0x8
      44: 54000062     	b.hs	0x50 <sgemm_beta+0x50>
      48: aa1f03ef     	mov	x15, xzr
      4c: 1400000d     	b	0x80 <sgemm_beta+0x80>
      50: aa0d03ee     	mov	x14, x13
      54: 927d6d2f     	and	x15, x9, #0x7ffffff8
      58: ad7f89c1     	ldp	q1, q2, [x14, #-0x10]
      5c: f10021ef     	subs	x15, x15, #0x8
      60: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
      64: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
      68: ad3f89c1     	stp	q1, q2, [x14, #-0x10]
      6c: 910081ce     	add	x14, x14, #0x20
      70: 54ffff41     	b.ne	0x58 <sgemm_beta+0x58>
      74: eb09019f     	cmp	x12, x9
      78: 927d6d2f     	and	x15, x9, #0x7ffffff8
      7c: 54fffd80     	b.eq	0x2c <sgemm_beta+0x2c>
      80: 8b0f084e     	add	x14, x2, x15, lsl #2
      84: cb0f012f     	sub	x15, x9, x15
      88: bd4001c1     	ldr	s1, [x14]
      8c: f10005ef     	subs	x15, x15, #0x1
      90: 1e210801     	fmul	s1, s0, s1
      94: bc0045c1     	str	s1, [x14], #0x4
      98: 54ffff81     	b.ne	0x88 <sgemm_beta+0x88>
      9c: 17ffffe4     	b	0x2c <sgemm_beta+0x2c>
      a0: d65f03c0     	ret
