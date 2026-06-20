
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_beta>:
       0: d100c3ff     	sub	sp, sp, #0x30
       4: b9002fe0     	str	w0, [sp, #0x2c]
       8: b9002be1     	str	w1, [sp, #0x28]
       c: bd0027e0     	str	s0, [sp, #0x24]
      10: f9000fe2     	str	x2, [sp, #0x18]
      14: b90017e3     	str	w3, [sp, #0x14]
      18: b90013ff     	str	wzr, [sp, #0x10]
      1c: 14000001     	b	0x20 <sgemm_beta+0x20>
      20: b94013e8     	ldr	w8, [sp, #0x10]
      24: b9402fe9     	ldr	w9, [sp, #0x2c]
      28: 6b090108     	subs	w8, w8, w9
      2c: 540003aa     	b.ge	0xa0 <sgemm_beta+0xa0>
      30: 14000001     	b	0x34 <sgemm_beta+0x34>
      34: b9000fff     	str	wzr, [sp, #0xc]
      38: 14000001     	b	0x3c <sgemm_beta+0x3c>
      3c: b9400fe8     	ldr	w8, [sp, #0xc]
      40: b9402be9     	ldr	w9, [sp, #0x28]
      44: 6b090108     	subs	w8, w8, w9
      48: 5400022a     	b.ge	0x8c <sgemm_beta+0x8c>
      4c: 14000001     	b	0x50 <sgemm_beta+0x50>
      50: bd4027e1     	ldr	s1, [sp, #0x24]
      54: f9400fe8     	ldr	x8, [sp, #0x18]
      58: b94013e9     	ldr	w9, [sp, #0x10]
      5c: b94017ea     	ldr	w10, [sp, #0x14]
      60: 1b0a7d29     	mul	w9, w9, w10
      64: b9400fea     	ldr	w10, [sp, #0xc]
      68: 0b0a0129     	add	w9, w9, w10
      6c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      70: 1e210800     	fmul	s0, s0, s1
      74: bc29d900     	str	s0, [x8, w9, sxtw #2]
      78: 14000001     	b	0x7c <sgemm_beta+0x7c>
      7c: b9400fe8     	ldr	w8, [sp, #0xc]
      80: 11000508     	add	w8, w8, #0x1
      84: b9000fe8     	str	w8, [sp, #0xc]
      88: 17ffffed     	b	0x3c <sgemm_beta+0x3c>
      8c: 14000001     	b	0x90 <sgemm_beta+0x90>
      90: b94013e8     	ldr	w8, [sp, #0x10]
      94: 11000508     	add	w8, w8, #0x1
      98: b90013e8     	str	w8, [sp, #0x10]
      9c: 17ffffe1     	b	0x20 <sgemm_beta+0x20>
      a0: 9100c3ff     	add	sp, sp, #0x30
      a4: d65f03c0     	ret
