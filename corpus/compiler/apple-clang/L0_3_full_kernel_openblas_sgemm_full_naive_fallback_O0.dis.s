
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
      34: 2f00e400     	movi	d0, #0000000000000000
      38: bd000fe0     	str	s0, [sp, #0xc]
      3c: f90013ff     	str	xzr, [sp, #0x20]
      40: 14000001     	b	0x44 <sgemm_full_naive_openblas_fallback+0x44>
      44: f94013e8     	ldr	x8, [sp, #0x20]
      48: f9403fe9     	ldr	x9, [sp, #0x78]
      4c: eb090108     	subs	x8, x8, x9
      50: 540008aa     	b.ge	0x164 <sgemm_full_naive_openblas_fallback+0x164>
      54: 14000001     	b	0x58 <sgemm_full_naive_openblas_fallback+0x58>
      58: f9000fff     	str	xzr, [sp, #0x18]
      5c: 14000001     	b	0x60 <sgemm_full_naive_openblas_fallback+0x60>
      60: f9400fe8     	ldr	x8, [sp, #0x18]
      64: f9403be9     	ldr	x9, [sp, #0x70]
      68: eb090108     	subs	x8, x8, x9
      6c: 5400072a     	b.ge	0x150 <sgemm_full_naive_openblas_fallback+0x150>
      70: 14000001     	b	0x74 <sgemm_full_naive_openblas_fallback+0x74>
      74: 2f00e400     	movi	d0, #0000000000000000
      78: bd000fe0     	str	s0, [sp, #0xc]
      7c: f9000bff     	str	xzr, [sp, #0x10]
      80: 14000001     	b	0x84 <sgemm_full_naive_openblas_fallback+0x84>
      84: f9400be8     	ldr	x8, [sp, #0x10]
      88: f94037e9     	ldr	x9, [sp, #0x68]
      8c: eb090108     	subs	x8, x8, x9
      90: 5400030a     	b.ge	0xf0 <sgemm_full_naive_openblas_fallback+0xf0>
      94: 14000001     	b	0x98 <sgemm_full_naive_openblas_fallback+0x98>
      98: f94033e8     	ldr	x8, [sp, #0x60]
      9c: f94013e9     	ldr	x9, [sp, #0x20]
      a0: f9400bea     	ldr	x10, [sp, #0x10]
      a4: f9402feb     	ldr	x11, [sp, #0x58]
      a8: 9b0b7d4a     	mul	x10, x10, x11
      ac: 8b0a0129     	add	x9, x9, x10
      b0: bc697900     	ldr	s0, [x8, x9, lsl #2]
      b4: f94027e8     	ldr	x8, [sp, #0x48]
      b8: f9400be9     	ldr	x9, [sp, #0x10]
      bc: f9400fea     	ldr	x10, [sp, #0x18]
      c0: f94023eb     	ldr	x11, [sp, #0x40]
      c4: 9b0b7d4a     	mul	x10, x10, x11
      c8: 8b0a0129     	add	x9, x9, x10
      cc: bc697901     	ldr	s1, [x8, x9, lsl #2]
      d0: bd400fe2     	ldr	s2, [sp, #0xc]
      d4: 1f010800     	fmadd	s0, s0, s1, s2
      d8: bd000fe0     	str	s0, [sp, #0xc]
      dc: 14000001     	b	0xe0 <sgemm_full_naive_openblas_fallback+0xe0>
      e0: f9400be8     	ldr	x8, [sp, #0x10]
      e4: 91000508     	add	x8, x8, #0x1
      e8: f9000be8     	str	x8, [sp, #0x10]
      ec: 17ffffe6     	b	0x84 <sgemm_full_naive_openblas_fallback+0x84>
      f0: f9401be8     	ldr	x8, [sp, #0x30]
      f4: f94013e9     	ldr	x9, [sp, #0x20]
      f8: f9400fea     	ldr	x10, [sp, #0x18]
      fc: f94017eb     	ldr	x11, [sp, #0x28]
     100: 9b0b7d4a     	mul	x10, x10, x11
     104: 8b0a0129     	add	x9, x9, x10
     108: bc697900     	ldr	s0, [x8, x9, lsl #2]
     10c: bd403fe1     	ldr	s1, [sp, #0x3c]
     110: bd4057e2     	ldr	s2, [sp, #0x54]
     114: bd400fe3     	ldr	s3, [sp, #0xc]
     118: 1e230842     	fmul	s2, s2, s3
     11c: 1f010800     	fmadd	s0, s0, s1, s2
     120: f9401be8     	ldr	x8, [sp, #0x30]
     124: f94013e9     	ldr	x9, [sp, #0x20]
     128: f9400fea     	ldr	x10, [sp, #0x18]
     12c: f94017eb     	ldr	x11, [sp, #0x28]
     130: 9b0b7d4a     	mul	x10, x10, x11
     134: 8b0a0129     	add	x9, x9, x10
     138: bc297900     	str	s0, [x8, x9, lsl #2]
     13c: 14000001     	b	0x140 <sgemm_full_naive_openblas_fallback+0x140>
     140: f9400fe8     	ldr	x8, [sp, #0x18]
     144: 91000508     	add	x8, x8, #0x1
     148: f9000fe8     	str	x8, [sp, #0x18]
     14c: 17ffffc5     	b	0x60 <sgemm_full_naive_openblas_fallback+0x60>
     150: 14000001     	b	0x154 <sgemm_full_naive_openblas_fallback+0x154>
     154: f94013e8     	ldr	x8, [sp, #0x20]
     158: 91000508     	add	x8, x8, #0x1
     15c: f90013e8     	str	x8, [sp, #0x20]
     160: 17ffffb9     	b	0x44 <sgemm_full_naive_openblas_fallback+0x44>
     164: 2a1f03e0     	mov	w0, wzr
     168: 910203ff     	add	sp, sp, #0x80
     16c: d65f03c0     	ret
