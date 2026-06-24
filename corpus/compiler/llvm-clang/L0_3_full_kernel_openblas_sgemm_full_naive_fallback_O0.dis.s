
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive_openblas_fallback>:
       0: d10203ff     	sub	sp, sp, #0x80
       4: f94043e8     	ldr	x8, [sp, #0x80]
       8: f9003fe0     	str	x0, [sp, #0x78]
       c: f9003be1     	str	x1, [sp, #0x70]
      10: f90037e2     	str	x2, [sp, #0x68]
      14: f90033e3     	str	x3, [sp, #0x60]
      18: f9002fe4     	str	x4, [sp, #0x58]
      1c: bd0057e0     	str	s0, [sp, #0x54]
      20: f90027e5     	str	x5, [sp, #0x48]
      24: f90023e6     	str	x6, [sp, #0x40]
      28: bd003fe1     	str	s1, [sp, #0x3c]
      2c: f9001be7     	str	x7, [sp, #0x30]
      30: f90017e8     	str	x8, [sp, #0x28]
      34: b9000fff     	str	wzr, [sp, #0xc]
      38: f90013ff     	str	xzr, [sp, #0x20]
      3c: 14000001     	b	0x40 <sgemm_full_naive_openblas_fallback+0x40>
      40: f94013e8     	ldr	x8, [sp, #0x20]
      44: f9403fe9     	ldr	x9, [sp, #0x78]
      48: eb090108     	subs	x8, x8, x9
      4c: 5400088a     	b.ge	0x15c <sgemm_full_naive_openblas_fallback+0x15c>
      50: 14000001     	b	0x54 <sgemm_full_naive_openblas_fallback+0x54>
      54: f9000fff     	str	xzr, [sp, #0x18]
      58: 14000001     	b	0x5c <sgemm_full_naive_openblas_fallback+0x5c>
      5c: f9400fe8     	ldr	x8, [sp, #0x18]
      60: f9403be9     	ldr	x9, [sp, #0x70]
      64: eb090108     	subs	x8, x8, x9
      68: 5400070a     	b.ge	0x148 <sgemm_full_naive_openblas_fallback+0x148>
      6c: 14000001     	b	0x70 <sgemm_full_naive_openblas_fallback+0x70>
      70: b9000fff     	str	wzr, [sp, #0xc]
      74: f9000bff     	str	xzr, [sp, #0x10]
      78: 14000001     	b	0x7c <sgemm_full_naive_openblas_fallback+0x7c>
      7c: f9400be8     	ldr	x8, [sp, #0x10]
      80: f94037e9     	ldr	x9, [sp, #0x68]
      84: eb090108     	subs	x8, x8, x9
      88: 5400030a     	b.ge	0xe8 <sgemm_full_naive_openblas_fallback+0xe8>
      8c: 14000001     	b	0x90 <sgemm_full_naive_openblas_fallback+0x90>
      90: f94033e8     	ldr	x8, [sp, #0x60]
      94: f94013e9     	ldr	x9, [sp, #0x20]
      98: f9400bea     	ldr	x10, [sp, #0x10]
      9c: f9402feb     	ldr	x11, [sp, #0x58]
      a0: 9b0b7d4a     	mul	x10, x10, x11
      a4: 8b0a0129     	add	x9, x9, x10
      a8: bc697900     	ldr	s0, [x8, x9, lsl #2]
      ac: f94027e8     	ldr	x8, [sp, #0x48]
      b0: f9400be9     	ldr	x9, [sp, #0x10]
      b4: f9400fea     	ldr	x10, [sp, #0x18]
      b8: f94023eb     	ldr	x11, [sp, #0x40]
      bc: 9b0b7d4a     	mul	x10, x10, x11
      c0: 8b0a0129     	add	x9, x9, x10
      c4: bc697901     	ldr	s1, [x8, x9, lsl #2]
      c8: bd400fe2     	ldr	s2, [sp, #0xc]
      cc: 1f010800     	fmadd	s0, s0, s1, s2
      d0: bd000fe0     	str	s0, [sp, #0xc]
      d4: 14000001     	b	0xd8 <sgemm_full_naive_openblas_fallback+0xd8>
      d8: f9400be8     	ldr	x8, [sp, #0x10]
      dc: 91000508     	add	x8, x8, #0x1
      e0: f9000be8     	str	x8, [sp, #0x10]
      e4: 17ffffe6     	b	0x7c <sgemm_full_naive_openblas_fallback+0x7c>
      e8: f9401be8     	ldr	x8, [sp, #0x30]
      ec: f94013e9     	ldr	x9, [sp, #0x20]
      f0: f9400fea     	ldr	x10, [sp, #0x18]
      f4: f94017eb     	ldr	x11, [sp, #0x28]
      f8: 9b0b7d4a     	mul	x10, x10, x11
      fc: 8b0a0129     	add	x9, x9, x10
     100: bc697900     	ldr	s0, [x8, x9, lsl #2]
     104: bd403fe1     	ldr	s1, [sp, #0x3c]
     108: bd4057e2     	ldr	s2, [sp, #0x54]
     10c: bd400fe3     	ldr	s3, [sp, #0xc]
     110: 1e230842     	fmul	s2, s2, s3
     114: 1f010800     	fmadd	s0, s0, s1, s2
     118: f9401be8     	ldr	x8, [sp, #0x30]
     11c: f94013e9     	ldr	x9, [sp, #0x20]
     120: f9400fea     	ldr	x10, [sp, #0x18]
     124: f94017eb     	ldr	x11, [sp, #0x28]
     128: 9b0b7d4a     	mul	x10, x10, x11
     12c: 8b0a0129     	add	x9, x9, x10
     130: bc297900     	str	s0, [x8, x9, lsl #2]
     134: 14000001     	b	0x138 <sgemm_full_naive_openblas_fallback+0x138>
     138: f9400fe8     	ldr	x8, [sp, #0x18]
     13c: 91000508     	add	x8, x8, #0x1
     140: f9000fe8     	str	x8, [sp, #0x18]
     144: 17ffffc6     	b	0x5c <sgemm_full_naive_openblas_fallback+0x5c>
     148: 14000001     	b	0x14c <sgemm_full_naive_openblas_fallback+0x14c>
     14c: f94013e8     	ldr	x8, [sp, #0x20]
     150: 91000508     	add	x8, x8, #0x1
     154: f90013e8     	str	x8, [sp, #0x20]
     158: 17ffffba     	b	0x40 <sgemm_full_naive_openblas_fallback+0x40>
     15c: 2a1f03e0     	mov	w0, wzr
     160: 910203ff     	add	sp, sp, #0x80
     164: d65f03c0     	ret
