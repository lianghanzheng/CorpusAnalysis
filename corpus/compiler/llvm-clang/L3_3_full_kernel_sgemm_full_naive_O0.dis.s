
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive>:
       0: d10103ff     	sub	sp, sp, #0x40
       4: b9003fe0     	str	w0, [sp, #0x3c]
       8: b9003be1     	str	w1, [sp, #0x38]
       c: b90037e2     	str	w2, [sp, #0x34]
      10: f90017e3     	str	x3, [sp, #0x28]
      14: f90013e4     	str	x4, [sp, #0x20]
      18: f9000fe5     	str	x5, [sp, #0x18]
      1c: b90017ff     	str	wzr, [sp, #0x14]
      20: 14000001     	b	0x24 <sgemm_full_naive+0x24>
      24: b94017e8     	ldr	w8, [sp, #0x14]
      28: b9403fe9     	ldr	w9, [sp, #0x3c]
      2c: 6b090108     	subs	w8, w8, w9
      30: 5400072a     	b.ge	0x114 <sgemm_full_naive+0x114>
      34: 14000001     	b	0x38 <sgemm_full_naive+0x38>
      38: b90013ff     	str	wzr, [sp, #0x10]
      3c: 14000001     	b	0x40 <sgemm_full_naive+0x40>
      40: b94013e8     	ldr	w8, [sp, #0x10]
      44: b9403be9     	ldr	w9, [sp, #0x38]
      48: 6b090108     	subs	w8, w8, w9
      4c: 540005aa     	b.ge	0x100 <sgemm_full_naive+0x100>
      50: 14000001     	b	0x54 <sgemm_full_naive+0x54>
      54: b9000fff     	str	wzr, [sp, #0xc]
      58: b9000bff     	str	wzr, [sp, #0x8]
      5c: 14000001     	b	0x60 <sgemm_full_naive+0x60>
      60: b9400be8     	ldr	w8, [sp, #0x8]
      64: b94037e9     	ldr	w9, [sp, #0x34]
      68: 6b090108     	subs	w8, w8, w9
      6c: 5400030a     	b.ge	0xcc <sgemm_full_naive+0xcc>
      70: 14000001     	b	0x74 <sgemm_full_naive+0x74>
      74: f94017e8     	ldr	x8, [sp, #0x28]
      78: b94017e9     	ldr	w9, [sp, #0x14]
      7c: b94037ea     	ldr	w10, [sp, #0x34]
      80: 1b0a7d29     	mul	w9, w9, w10
      84: b9400bea     	ldr	w10, [sp, #0x8]
      88: 0b0a0129     	add	w9, w9, w10
      8c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      90: f94013e8     	ldr	x8, [sp, #0x20]
      94: b9400be9     	ldr	w9, [sp, #0x8]
      98: b9403bea     	ldr	w10, [sp, #0x38]
      9c: 1b0a7d29     	mul	w9, w9, w10
      a0: b94013ea     	ldr	w10, [sp, #0x10]
      a4: 0b0a0129     	add	w9, w9, w10
      a8: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
      ac: bd400fe2     	ldr	s2, [sp, #0xc]
      b0: 1f010800     	fmadd	s0, s0, s1, s2
      b4: bd000fe0     	str	s0, [sp, #0xc]
      b8: 14000001     	b	0xbc <sgemm_full_naive+0xbc>
      bc: b9400be8     	ldr	w8, [sp, #0x8]
      c0: 11000508     	add	w8, w8, #0x1
      c4: b9000be8     	str	w8, [sp, #0x8]
      c8: 17ffffe6     	b	0x60 <sgemm_full_naive+0x60>
      cc: bd400fe0     	ldr	s0, [sp, #0xc]
      d0: f9400fe8     	ldr	x8, [sp, #0x18]
      d4: b94017e9     	ldr	w9, [sp, #0x14]
      d8: b9403bea     	ldr	w10, [sp, #0x38]
      dc: 1b0a7d29     	mul	w9, w9, w10
      e0: b94013ea     	ldr	w10, [sp, #0x10]
      e4: 0b0a0129     	add	w9, w9, w10
      e8: bc29d900     	str	s0, [x8, w9, sxtw #2]
      ec: 14000001     	b	0xf0 <sgemm_full_naive+0xf0>
      f0: b94013e8     	ldr	w8, [sp, #0x10]
      f4: 11000508     	add	w8, w8, #0x1
      f8: b90013e8     	str	w8, [sp, #0x10]
      fc: 17ffffd1     	b	0x40 <sgemm_full_naive+0x40>
     100: 14000001     	b	0x104 <sgemm_full_naive+0x104>
     104: b94017e8     	ldr	w8, [sp, #0x14]
     108: 11000508     	add	w8, w8, #0x1
     10c: b90017e8     	str	w8, [sp, #0x14]
     110: 17ffffc5     	b	0x24 <sgemm_full_naive+0x24>
     114: 910103ff     	add	sp, sp, #0x40
     118: d65f03c0     	ret
