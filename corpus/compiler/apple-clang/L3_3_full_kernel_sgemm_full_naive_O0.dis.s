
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
      30: 5400074a     	b.ge	0x118 <sgemm_full_naive+0x118>
      34: 14000001     	b	0x38 <sgemm_full_naive+0x38>
      38: b90013ff     	str	wzr, [sp, #0x10]
      3c: 14000001     	b	0x40 <sgemm_full_naive+0x40>
      40: b94013e8     	ldr	w8, [sp, #0x10]
      44: b9403be9     	ldr	w9, [sp, #0x38]
      48: 6b090108     	subs	w8, w8, w9
      4c: 540005ca     	b.ge	0x104 <sgemm_full_naive+0x104>
      50: 14000001     	b	0x54 <sgemm_full_naive+0x54>
      54: 2f00e400     	movi	d0, #0000000000000000
      58: bd000fe0     	str	s0, [sp, #0xc]
      5c: b9000bff     	str	wzr, [sp, #0x8]
      60: 14000001     	b	0x64 <sgemm_full_naive+0x64>
      64: b9400be8     	ldr	w8, [sp, #0x8]
      68: b94037e9     	ldr	w9, [sp, #0x34]
      6c: 6b090108     	subs	w8, w8, w9
      70: 5400030a     	b.ge	0xd0 <sgemm_full_naive+0xd0>
      74: 14000001     	b	0x78 <sgemm_full_naive+0x78>
      78: f94017e8     	ldr	x8, [sp, #0x28]
      7c: b94017e9     	ldr	w9, [sp, #0x14]
      80: b94037ea     	ldr	w10, [sp, #0x34]
      84: 1b0a7d29     	mul	w9, w9, w10
      88: b9400bea     	ldr	w10, [sp, #0x8]
      8c: 0b0a0129     	add	w9, w9, w10
      90: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      94: f94013e8     	ldr	x8, [sp, #0x20]
      98: b9400be9     	ldr	w9, [sp, #0x8]
      9c: b9403bea     	ldr	w10, [sp, #0x38]
      a0: 1b0a7d29     	mul	w9, w9, w10
      a4: b94013ea     	ldr	w10, [sp, #0x10]
      a8: 0b0a0129     	add	w9, w9, w10
      ac: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
      b0: bd400fe2     	ldr	s2, [sp, #0xc]
      b4: 1f010800     	fmadd	s0, s0, s1, s2
      b8: bd000fe0     	str	s0, [sp, #0xc]
      bc: 14000001     	b	0xc0 <sgemm_full_naive+0xc0>
      c0: b9400be8     	ldr	w8, [sp, #0x8]
      c4: 11000508     	add	w8, w8, #0x1
      c8: b9000be8     	str	w8, [sp, #0x8]
      cc: 17ffffe6     	b	0x64 <sgemm_full_naive+0x64>
      d0: bd400fe0     	ldr	s0, [sp, #0xc]
      d4: f9400fe8     	ldr	x8, [sp, #0x18]
      d8: b94017e9     	ldr	w9, [sp, #0x14]
      dc: b9403bea     	ldr	w10, [sp, #0x38]
      e0: 1b0a7d29     	mul	w9, w9, w10
      e4: b94013ea     	ldr	w10, [sp, #0x10]
      e8: 0b0a0129     	add	w9, w9, w10
      ec: bc29d900     	str	s0, [x8, w9, sxtw #2]
      f0: 14000001     	b	0xf4 <sgemm_full_naive+0xf4>
      f4: b94013e8     	ldr	w8, [sp, #0x10]
      f8: 11000508     	add	w8, w8, #0x1
      fc: b90013e8     	str	w8, [sp, #0x10]
     100: 17ffffd0     	b	0x40 <sgemm_full_naive+0x40>
     104: 14000001     	b	0x108 <sgemm_full_naive+0x108>
     108: b94017e8     	ldr	w8, [sp, #0x14]
     10c: 11000508     	add	w8, w8, #0x1
     110: b90017e8     	str	w8, [sp, #0x14]
     114: 17ffffc4     	b	0x24 <sgemm_full_naive+0x24>
     118: 910103ff     	add	sp, sp, #0x40
     11c: d65f03c0     	ret
