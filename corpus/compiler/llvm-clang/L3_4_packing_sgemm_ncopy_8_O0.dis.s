
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_ncopy_8>:
       0: d100c3ff     	sub	sp, sp, #0x30
       4: b9002fe0     	str	w0, [sp, #0x2c]
       8: f90013e1     	str	x1, [sp, #0x20]
       c: b9001fe2     	str	w2, [sp, #0x1c]
      10: f9000be3     	str	x3, [sp, #0x10]
      14: b9000fff     	str	wzr, [sp, #0xc]
      18: 14000001     	b	0x1c <sgemm_ncopy_8+0x1c>
      1c: b9400fe8     	ldr	w8, [sp, #0xc]
      20: b9402fe9     	ldr	w9, [sp, #0x2c]
      24: 6b090108     	subs	w8, w8, w9
      28: 540003ca     	b.ge	0xa0 <sgemm_ncopy_8+0xa0>
      2c: 14000001     	b	0x30 <sgemm_ncopy_8+0x30>
      30: b9000bff     	str	wzr, [sp, #0x8]
      34: 14000001     	b	0x38 <sgemm_ncopy_8+0x38>
      38: b9400be8     	ldr	w8, [sp, #0x8]
      3c: 71002108     	subs	w8, w8, #0x8
      40: 5400026a     	b.ge	0x8c <sgemm_ncopy_8+0x8c>
      44: 14000001     	b	0x48 <sgemm_ncopy_8+0x48>
      48: f94013e8     	ldr	x8, [sp, #0x20]
      4c: b9400fe9     	ldr	w9, [sp, #0xc]
      50: b9401fea     	ldr	w10, [sp, #0x1c]
      54: 1b0a7d29     	mul	w9, w9, w10
      58: b9400bea     	ldr	w10, [sp, #0x8]
      5c: 0b0a0129     	add	w9, w9, w10
      60: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      64: f9400be8     	ldr	x8, [sp, #0x10]
      68: b9400fea     	ldr	w10, [sp, #0xc]
      6c: b9400be9     	ldr	w9, [sp, #0x8]
      70: 0b0a0d29     	add	w9, w9, w10, lsl #3
      74: bc29d900     	str	s0, [x8, w9, sxtw #2]
      78: 14000001     	b	0x7c <sgemm_ncopy_8+0x7c>
      7c: b9400be8     	ldr	w8, [sp, #0x8]
      80: 11000508     	add	w8, w8, #0x1
      84: b9000be8     	str	w8, [sp, #0x8]
      88: 17ffffec     	b	0x38 <sgemm_ncopy_8+0x38>
      8c: 14000001     	b	0x90 <sgemm_ncopy_8+0x90>
      90: b9400fe8     	ldr	w8, [sp, #0xc]
      94: 11000508     	add	w8, w8, #0x1
      98: b9000fe8     	str	w8, [sp, #0xc]
      9c: 17ffffe0     	b	0x1c <sgemm_ncopy_8+0x1c>
      a0: 9100c3ff     	add	sp, sp, #0x30
      a4: d65f03c0     	ret
