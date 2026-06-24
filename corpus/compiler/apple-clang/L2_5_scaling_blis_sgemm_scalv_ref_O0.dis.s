
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <bli_sscalv_ref>:
       0: d10183ff     	sub	sp, sp, #0x60
       4: b9005fe0     	str	w0, [sp, #0x5c]
       8: f9002be1     	str	x1, [sp, #0x50]
       c: f90027e2     	str	x2, [sp, #0x48]
      10: f90023e3     	str	x3, [sp, #0x40]
      14: f9001fe4     	str	x4, [sp, #0x38]
      18: f9001be5     	str	x5, [sp, #0x30]
      1c: f94027e8     	ldr	x8, [sp, #0x48]
      20: f90017e8     	str	x8, [sp, #0x28]
      24: f94023e8     	ldr	x8, [sp, #0x40]
      28: f90013e8     	str	x8, [sp, #0x20]
      2c: f9402be8     	ldr	x8, [sp, #0x50]
      30: f1000108     	subs	x8, x8, #0x0
      34: 5400006c     	b.gt	0x40 <bli_sscalv_ref+0x40>
      38: 14000001     	b	0x3c <bli_sscalv_ref+0x3c>
      3c: 14000038     	b	0x11c <bli_sscalv_ref+0x11c>
      40: f94017e8     	ldr	x8, [sp, #0x28]
      44: bd400100     	ldr	s0, [x8]
      48: 1e2e1001     	fmov	s1, #1.00000000
      4c: 1e212000     	fcmp	s0, s1
      50: 54000061     	b.ne	0x5c <bli_sscalv_ref+0x5c>
      54: 14000001     	b	0x58 <bli_sscalv_ref+0x58>
      58: 14000031     	b	0x11c <bli_sscalv_ref+0x11c>
      5c: f94017e8     	ldr	x8, [sp, #0x28]
      60: bd400100     	ldr	s0, [x8]
      64: bd001fe0     	str	s0, [sp, #0x1c]
      68: f9401fe8     	ldr	x8, [sp, #0x38]
      6c: f1000508     	subs	x8, x8, #0x1
      70: 540002a1     	b.ne	0xc4 <bli_sscalv_ref+0xc4>
      74: 14000001     	b	0x78 <bli_sscalv_ref+0x78>
      78: f9000bff     	str	xzr, [sp, #0x10]
      7c: 14000001     	b	0x80 <bli_sscalv_ref+0x80>
      80: f9400be8     	ldr	x8, [sp, #0x10]
      84: f9402be9     	ldr	x9, [sp, #0x50]
      88: eb090108     	subs	x8, x8, x9
      8c: 540001aa     	b.ge	0xc0 <bli_sscalv_ref+0xc0>
      90: 14000001     	b	0x94 <bli_sscalv_ref+0x94>
      94: bd401fe1     	ldr	s1, [sp, #0x1c]
      98: f94013e8     	ldr	x8, [sp, #0x20]
      9c: f9400be9     	ldr	x9, [sp, #0x10]
      a0: bc697900     	ldr	s0, [x8, x9, lsl #2]
      a4: 1e210800     	fmul	s0, s0, s1
      a8: bc297900     	str	s0, [x8, x9, lsl #2]
      ac: 14000001     	b	0xb0 <bli_sscalv_ref+0xb0>
      b0: f9400be8     	ldr	x8, [sp, #0x10]
      b4: 91000508     	add	x8, x8, #0x1
      b8: f9000be8     	str	x8, [sp, #0x10]
      bc: 17fffff1     	b	0x80 <bli_sscalv_ref+0x80>
      c0: 14000017     	b	0x11c <bli_sscalv_ref+0x11c>
      c4: f90007ff     	str	xzr, [sp, #0x8]
      c8: 14000001     	b	0xcc <bli_sscalv_ref+0xcc>
      cc: f94007e8     	ldr	x8, [sp, #0x8]
      d0: f9402be9     	ldr	x9, [sp, #0x50]
      d4: eb090108     	subs	x8, x8, x9
      d8: 5400020a     	b.ge	0x118 <bli_sscalv_ref+0x118>
      dc: 14000001     	b	0xe0 <bli_sscalv_ref+0xe0>
      e0: bd401fe1     	ldr	s1, [sp, #0x1c]
      e4: f94013e8     	ldr	x8, [sp, #0x20]
      e8: bd400100     	ldr	s0, [x8]
      ec: 1e210800     	fmul	s0, s0, s1
      f0: bd000100     	str	s0, [x8]
      f4: f9401fe9     	ldr	x9, [sp, #0x38]
      f8: f94013e8     	ldr	x8, [sp, #0x20]
      fc: 8b090908     	add	x8, x8, x9, lsl #2
     100: f90013e8     	str	x8, [sp, #0x20]
     104: 14000001     	b	0x108 <bli_sscalv_ref+0x108>
     108: f94007e8     	ldr	x8, [sp, #0x8]
     10c: 91000508     	add	x8, x8, #0x1
     110: f90007e8     	str	x8, [sp, #0x8]
     114: 17ffffee     	b	0xcc <bli_sscalv_ref+0xcc>
     118: 14000001     	b	0x11c <bli_sscalv_ref+0x11c>
     11c: 910183ff     	add	sp, sp, #0x60
     120: d65f03c0     	ret
