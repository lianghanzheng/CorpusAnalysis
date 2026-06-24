
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <bli_spackm_cxk_8_ref>:
       0: d10203ff     	sub	sp, sp, #0x80
       4: f94043eb     	ldr	x11, [sp, #0x80]
       8: f94047ea     	ldr	x10, [sp, #0x88]
       c: f9404be9     	ldr	x9, [sp, #0x90]
      10: f9404fe8     	ldr	x8, [sp, #0x98]
      14: b9007fe0     	str	w0, [sp, #0x7c]
      18: f9003be1     	str	x1, [sp, #0x70]
      1c: f90037e2     	str	x2, [sp, #0x68]
      20: f90033e3     	str	x3, [sp, #0x60]
      24: f9002fe4     	str	x4, [sp, #0x58]
      28: f9002be5     	str	x5, [sp, #0x50]
      2c: f90027e6     	str	x6, [sp, #0x48]
      30: f90023e7     	str	x7, [sp, #0x40]
      34: f9001feb     	str	x11, [sp, #0x38]
      38: f9001bea     	str	x10, [sp, #0x30]
      3c: f90017e9     	str	x9, [sp, #0x28]
      40: f90013e8     	str	x8, [sp, #0x20]
      44: f9402be8     	ldr	x8, [sp, #0x50]
      48: f9000fe8     	str	x8, [sp, #0x18]
      4c: f9401fe8     	ldr	x8, [sp, #0x38]
      50: f9000be8     	str	x8, [sp, #0x10]
      54: f94033e8     	ldr	x8, [sp, #0x60]
      58: f90007e8     	str	x8, [sp, #0x8]
      5c: 14000001     	b	0x60 <bli_spackm_cxk_8_ref+0x60>
      60: f94007e8     	ldr	x8, [sp, #0x8]
      64: f1000108     	subs	x8, x8, #0x0
      68: 540005ad     	b.le	0x11c <bli_spackm_cxk_8_ref+0x11c>
      6c: 14000001     	b	0x70 <bli_spackm_cxk_8_ref+0x70>
      70: f90003ff     	str	xzr, [sp]
      74: 14000001     	b	0x78 <bli_spackm_cxk_8_ref+0x78>
      78: f94003e8     	ldr	x8, [sp]
      7c: f1002108     	subs	x8, x8, #0x8
      80: 5400034a     	b.ge	0xe8 <bli_spackm_cxk_8_ref+0xe8>
      84: 14000001     	b	0x88 <bli_spackm_cxk_8_ref+0x88>
      88: f94003e8     	ldr	x8, [sp]
      8c: f9403be9     	ldr	x9, [sp, #0x70]
      90: eb090108     	subs	x8, x8, x9
      94: 5400016a     	b.ge	0xc0 <bli_spackm_cxk_8_ref+0xc0>
      98: 14000001     	b	0x9c <bli_spackm_cxk_8_ref+0x9c>
      9c: f9400fe8     	ldr	x8, [sp, #0x18]
      a0: f94003e9     	ldr	x9, [sp]
      a4: f94027ea     	ldr	x10, [sp, #0x48]
      a8: 9b0a7d29     	mul	x9, x9, x10
      ac: bc697900     	ldr	s0, [x8, x9, lsl #2]
      b0: f9400be8     	ldr	x8, [sp, #0x10]
      b4: f94003e9     	ldr	x9, [sp]
      b8: bc297900     	str	s0, [x8, x9, lsl #2]
      bc: 14000006     	b	0xd4 <bli_spackm_cxk_8_ref+0xd4>
      c0: f9400be8     	ldr	x8, [sp, #0x10]
      c4: f94003e9     	ldr	x9, [sp]
      c8: 2f00e400     	movi	d0, #0000000000000000
      cc: bc297900     	str	s0, [x8, x9, lsl #2]
      d0: 14000001     	b	0xd4 <bli_spackm_cxk_8_ref+0xd4>
      d4: 14000001     	b	0xd8 <bli_spackm_cxk_8_ref+0xd8>
      d8: f94003e8     	ldr	x8, [sp]
      dc: 91000508     	add	x8, x8, #0x1
      e0: f90003e8     	str	x8, [sp]
      e4: 17ffffe5     	b	0x78 <bli_spackm_cxk_8_ref+0x78>
      e8: f94023e9     	ldr	x9, [sp, #0x40]
      ec: f9400fe8     	ldr	x8, [sp, #0x18]
      f0: 8b090908     	add	x8, x8, x9, lsl #2
      f4: f9000fe8     	str	x8, [sp, #0x18]
      f8: f9401be9     	ldr	x9, [sp, #0x30]
      fc: f9400be8     	ldr	x8, [sp, #0x10]
     100: 8b090908     	add	x8, x8, x9, lsl #2
     104: f9000be8     	str	x8, [sp, #0x10]
     108: 14000001     	b	0x10c <bli_spackm_cxk_8_ref+0x10c>
     10c: f94007e8     	ldr	x8, [sp, #0x8]
     110: f1000508     	subs	x8, x8, #0x1
     114: f90007e8     	str	x8, [sp, #0x8]
     118: 17ffffd2     	b	0x60 <bli_spackm_cxk_8_ref+0x60>
     11c: 910203ff     	add	sp, sp, #0x80
     120: d65f03c0     	ret
