
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tcopy_16>:
       0: d100c3ff     	sub	sp, sp, #0x30
       4: b9002fe0     	str	w0, [sp, #0x2c]
       8: f90013e1     	str	x1, [sp, #0x20]
       c: b9001fe2     	str	w2, [sp, #0x1c]
      10: f9000be3     	str	x3, [sp, #0x10]
      14: b9000fff     	str	wzr, [sp, #0xc]
      18: 14000001     	b	0x1c <sgemm_tcopy_16+0x1c>
      1c: b9400fe8     	ldr	w8, [sp, #0xc]
      20: 71004108     	subs	w8, w8, #0x10
      24: 5400042a     	b.ge	0xa8 <sgemm_tcopy_16+0xa8>
      28: 14000001     	b	0x2c <sgemm_tcopy_16+0x2c>
      2c: b9000bff     	str	wzr, [sp, #0x8]
      30: 14000001     	b	0x34 <sgemm_tcopy_16+0x34>
      34: b9400be8     	ldr	w8, [sp, #0x8]
      38: b9402fe9     	ldr	w9, [sp, #0x2c]
      3c: 6b090108     	subs	w8, w8, w9
      40: 540002aa     	b.ge	0x94 <sgemm_tcopy_16+0x94>
      44: 14000001     	b	0x48 <sgemm_tcopy_16+0x48>
      48: f94013e8     	ldr	x8, [sp, #0x20]
      4c: b9400be9     	ldr	w9, [sp, #0x8]
      50: b9401fea     	ldr	w10, [sp, #0x1c]
      54: 1b0a7d29     	mul	w9, w9, w10
      58: b9400fea     	ldr	w10, [sp, #0xc]
      5c: 0b0a0129     	add	w9, w9, w10
      60: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      64: f9400be8     	ldr	x8, [sp, #0x10]
      68: b9400fe9     	ldr	w9, [sp, #0xc]
      6c: b9402fea     	ldr	w10, [sp, #0x2c]
      70: 1b0a7d29     	mul	w9, w9, w10
      74: b9400bea     	ldr	w10, [sp, #0x8]
      78: 0b0a0129     	add	w9, w9, w10
      7c: bc29d900     	str	s0, [x8, w9, sxtw #2]
      80: 14000001     	b	0x84 <sgemm_tcopy_16+0x84>
      84: b9400be8     	ldr	w8, [sp, #0x8]
      88: 11000508     	add	w8, w8, #0x1
      8c: b9000be8     	str	w8, [sp, #0x8]
      90: 17ffffe9     	b	0x34 <sgemm_tcopy_16+0x34>
      94: 14000001     	b	0x98 <sgemm_tcopy_16+0x98>
      98: b9400fe8     	ldr	w8, [sp, #0xc]
      9c: 11000508     	add	w8, w8, #0x1
      a0: b9000fe8     	str	w8, [sp, #0xc]
      a4: 17ffffde     	b	0x1c <sgemm_tcopy_16+0x1c>
      a8: 9100c3ff     	add	sp, sp, #0x30
      ac: d65f03c0     	ret
