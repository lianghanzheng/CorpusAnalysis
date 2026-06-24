
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <bli_sscalv_ref>:
       0: f100043f     	cmp	x1, #0x1
       4: 540004cb     	b.lt	0x9c <bli_sscalv_ref+0x9c>
       8: 1e2e1001     	fmov	s1, #1.00000000
       c: bd400040     	ldr	s0, [x2]
      10: 1e212000     	fcmp	s0, s1
      14: 54000440     	b.eq	0x9c <bli_sscalv_ref+0x9c>
      18: f100049f     	cmp	x4, #0x1
      1c: 540000a1     	b.ne	0x30 <bli_sscalv_ref+0x30>
      20: f100203f     	cmp	x1, #0x8
      24: 54000162     	b.hs	0x50 <bli_sscalv_ref+0x50>
      28: aa1f03e8     	mov	x8, xzr
      2c: 14000015     	b	0x80 <bli_sscalv_ref+0x80>
      30: d37ef488     	lsl	x8, x4, #2
      34: bd400061     	ldr	s1, [x3]
      38: f1000421     	subs	x1, x1, #0x1
      3c: 1e200821     	fmul	s1, s1, s0
      40: bd000061     	str	s1, [x3]
      44: 8b080063     	add	x3, x3, x8
      48: 54ffff61     	b.ne	0x34 <bli_sscalv_ref+0x34>
      4c: 14000014     	b	0x9c <bli_sscalv_ref+0x9c>
      50: 927dec28     	and	x8, x1, #0x7ffffffffffffff8
      54: 91004069     	add	x9, x3, #0x10
      58: aa0803ea     	mov	x10, x8
      5c: ad7f8921     	ldp	q1, q2, [x9, #-0x10]
      60: f100214a     	subs	x10, x10, #0x8
      64: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
      68: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
      6c: ad3f8921     	stp	q1, q2, [x9, #-0x10]
      70: 91008129     	add	x9, x9, #0x20
      74: 54ffff41     	b.ne	0x5c <bli_sscalv_ref+0x5c>
      78: eb01011f     	cmp	x8, x1
      7c: 54000100     	b.eq	0x9c <bli_sscalv_ref+0x9c>
      80: 8b080869     	add	x9, x3, x8, lsl #2
      84: cb080028     	sub	x8, x1, x8
      88: bd400121     	ldr	s1, [x9]
      8c: f1000508     	subs	x8, x8, #0x1
      90: 1e200821     	fmul	s1, s1, s0
      94: bc004521     	str	s1, [x9], #0x4
      98: 54ffff81     	b.ne	0x88 <bli_sscalv_ref+0x88>
      9c: d65f03c0     	ret
