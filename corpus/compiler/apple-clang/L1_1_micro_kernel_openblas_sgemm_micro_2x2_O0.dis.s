
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_2x2>:
       0: d102c3ff     	sub	sp, sp, #0xb0
       4: f90057e0     	str	x0, [sp, #0xa8]
       8: f90053e1     	str	x1, [sp, #0xa0]
       c: f9004fe2     	str	x2, [sp, #0x98]
      10: bd0097e0     	str	s0, [sp, #0x94]
      14: f90047e3     	str	x3, [sp, #0x88]
      18: f90043e4     	str	x4, [sp, #0x80]
      1c: f9003fe5     	str	x5, [sp, #0x78]
      20: f9003be6     	str	x6, [sp, #0x70]
      24: f90033ff     	str	xzr, [sp, #0x60]
      28: 14000001     	b	0x2c <sgemm_micro_2x2+0x2c>
      2c: f94033e8     	ldr	x8, [sp, #0x60]
      30: f94053e9     	ldr	x9, [sp, #0xa0]
      34: d280004a     	mov	x10, #0x2               // =2
      38: 9aca0d29     	sdiv	x9, x9, x10
      3c: eb090108     	subs	x8, x8, x9
      40: 54002f0a     	b.ge	0x620 <sgemm_micro_2x2+0x620>
      44: 14000001     	b	0x48 <sgemm_micro_2x2+0x48>
      48: f9403fe8     	ldr	x8, [sp, #0x78]
      4c: f9002be8     	str	x8, [sp, #0x50]
      50: f9402be8     	ldr	x8, [sp, #0x50]
      54: f9403be9     	ldr	x9, [sp, #0x70]
      58: 8b090908     	add	x8, x8, x9, lsl #2
      5c: f90027e8     	str	x8, [sp, #0x48]
      60: f94047e8     	ldr	x8, [sp, #0x88]
      64: f90023e8     	str	x8, [sp, #0x40]
      68: f90037ff     	str	xzr, [sp, #0x68]
      6c: 14000001     	b	0x70 <sgemm_micro_2x2+0x70>
      70: f94037e8     	ldr	x8, [sp, #0x68]
      74: f94057e9     	ldr	x9, [sp, #0xa8]
      78: d280004a     	mov	x10, #0x2               // =2
      7c: 9aca0d29     	sdiv	x9, x9, x10
      80: eb090108     	subs	x8, x8, x9
      84: 5400206a     	b.ge	0x490 <sgemm_micro_2x2+0x490>
      88: 14000001     	b	0x8c <sgemm_micro_2x2+0x8c>
      8c: f94043e8     	ldr	x8, [sp, #0x80]
      90: f9001fe8     	str	x8, [sp, #0x38]
      94: 2f00e400     	movi	d0, #0000000000000000
      98: bd0037e0     	str	s0, [sp, #0x34]
      9c: bd0033e0     	str	s0, [sp, #0x30]
      a0: bd002fe0     	str	s0, [sp, #0x2c]
      a4: bd002be0     	str	s0, [sp, #0x28]
      a8: f9002fff     	str	xzr, [sp, #0x58]
      ac: 14000001     	b	0xb0 <sgemm_micro_2x2+0xb0>
      b0: f9402fe8     	ldr	x8, [sp, #0x58]
      b4: f9404fe9     	ldr	x9, [sp, #0x98]
      b8: d280008a     	mov	x10, #0x4               // =4
      bc: 9aca0d29     	sdiv	x9, x9, x10
      c0: eb090108     	subs	x8, x8, x9
      c4: 540011aa     	b.ge	0x2f8 <sgemm_micro_2x2+0x2f8>
      c8: 14000001     	b	0xcc <sgemm_micro_2x2+0xcc>
      cc: f94023e8     	ldr	x8, [sp, #0x40]
      d0: bd400100     	ldr	s0, [x8]
      d4: bd0027e0     	str	s0, [sp, #0x24]
      d8: f9401fe8     	ldr	x8, [sp, #0x38]
      dc: bd400100     	ldr	s0, [x8]
      e0: bd0023e0     	str	s0, [sp, #0x20]
      e4: bd4037e2     	ldr	s2, [sp, #0x34]
      e8: bd4027e0     	ldr	s0, [sp, #0x24]
      ec: bd4023e1     	ldr	s1, [sp, #0x20]
      f0: 1f010800     	fmadd	s0, s0, s1, s2
      f4: bd0037e0     	str	s0, [sp, #0x34]
      f8: f94023e8     	ldr	x8, [sp, #0x40]
      fc: bd400500     	ldr	s0, [x8, #0x4]
     100: bd001fe0     	str	s0, [sp, #0x1c]
     104: bd4033e2     	ldr	s2, [sp, #0x30]
     108: bd401fe0     	ldr	s0, [sp, #0x1c]
     10c: bd4023e1     	ldr	s1, [sp, #0x20]
     110: 1f010800     	fmadd	s0, s0, s1, s2
     114: bd0033e0     	str	s0, [sp, #0x30]
     118: f9401fe8     	ldr	x8, [sp, #0x38]
     11c: bd400500     	ldr	s0, [x8, #0x4]
     120: bd001be0     	str	s0, [sp, #0x18]
     124: bd402fe2     	ldr	s2, [sp, #0x2c]
     128: bd4027e0     	ldr	s0, [sp, #0x24]
     12c: bd401be1     	ldr	s1, [sp, #0x18]
     130: 1f010800     	fmadd	s0, s0, s1, s2
     134: bd002fe0     	str	s0, [sp, #0x2c]
     138: bd402be2     	ldr	s2, [sp, #0x28]
     13c: bd401fe0     	ldr	s0, [sp, #0x1c]
     140: bd401be1     	ldr	s1, [sp, #0x18]
     144: 1f010800     	fmadd	s0, s0, s1, s2
     148: bd002be0     	str	s0, [sp, #0x28]
     14c: f94023e8     	ldr	x8, [sp, #0x40]
     150: bd400900     	ldr	s0, [x8, #0x8]
     154: bd0017e0     	str	s0, [sp, #0x14]
     158: f9401fe8     	ldr	x8, [sp, #0x38]
     15c: bd400900     	ldr	s0, [x8, #0x8]
     160: bd0013e0     	str	s0, [sp, #0x10]
     164: bd4037e2     	ldr	s2, [sp, #0x34]
     168: bd4017e0     	ldr	s0, [sp, #0x14]
     16c: bd4013e1     	ldr	s1, [sp, #0x10]
     170: 1f010800     	fmadd	s0, s0, s1, s2
     174: bd0037e0     	str	s0, [sp, #0x34]
     178: f94023e8     	ldr	x8, [sp, #0x40]
     17c: bd400d00     	ldr	s0, [x8, #0xc]
     180: bd000fe0     	str	s0, [sp, #0xc]
     184: bd4033e2     	ldr	s2, [sp, #0x30]
     188: bd400fe0     	ldr	s0, [sp, #0xc]
     18c: bd4013e1     	ldr	s1, [sp, #0x10]
     190: 1f010800     	fmadd	s0, s0, s1, s2
     194: bd0033e0     	str	s0, [sp, #0x30]
     198: f9401fe8     	ldr	x8, [sp, #0x38]
     19c: bd400d00     	ldr	s0, [x8, #0xc]
     1a0: bd000be0     	str	s0, [sp, #0x8]
     1a4: bd402fe2     	ldr	s2, [sp, #0x2c]
     1a8: bd4017e0     	ldr	s0, [sp, #0x14]
     1ac: bd400be1     	ldr	s1, [sp, #0x8]
     1b0: 1f010800     	fmadd	s0, s0, s1, s2
     1b4: bd002fe0     	str	s0, [sp, #0x2c]
     1b8: bd402be2     	ldr	s2, [sp, #0x28]
     1bc: bd400fe0     	ldr	s0, [sp, #0xc]
     1c0: bd400be1     	ldr	s1, [sp, #0x8]
     1c4: 1f010800     	fmadd	s0, s0, s1, s2
     1c8: bd002be0     	str	s0, [sp, #0x28]
     1cc: f94023e8     	ldr	x8, [sp, #0x40]
     1d0: bd401100     	ldr	s0, [x8, #0x10]
     1d4: bd0027e0     	str	s0, [sp, #0x24]
     1d8: f9401fe8     	ldr	x8, [sp, #0x38]
     1dc: bd401100     	ldr	s0, [x8, #0x10]
     1e0: bd0023e0     	str	s0, [sp, #0x20]
     1e4: bd4037e2     	ldr	s2, [sp, #0x34]
     1e8: bd4027e0     	ldr	s0, [sp, #0x24]
     1ec: bd4023e1     	ldr	s1, [sp, #0x20]
     1f0: 1f010800     	fmadd	s0, s0, s1, s2
     1f4: bd0037e0     	str	s0, [sp, #0x34]
     1f8: f94023e8     	ldr	x8, [sp, #0x40]
     1fc: bd401500     	ldr	s0, [x8, #0x14]
     200: bd001fe0     	str	s0, [sp, #0x1c]
     204: bd4033e2     	ldr	s2, [sp, #0x30]
     208: bd401fe0     	ldr	s0, [sp, #0x1c]
     20c: bd4023e1     	ldr	s1, [sp, #0x20]
     210: 1f010800     	fmadd	s0, s0, s1, s2
     214: bd0033e0     	str	s0, [sp, #0x30]
     218: f9401fe8     	ldr	x8, [sp, #0x38]
     21c: bd401500     	ldr	s0, [x8, #0x14]
     220: bd001be0     	str	s0, [sp, #0x18]
     224: bd402fe2     	ldr	s2, [sp, #0x2c]
     228: bd4027e0     	ldr	s0, [sp, #0x24]
     22c: bd401be1     	ldr	s1, [sp, #0x18]
     230: 1f010800     	fmadd	s0, s0, s1, s2
     234: bd002fe0     	str	s0, [sp, #0x2c]
     238: bd402be2     	ldr	s2, [sp, #0x28]
     23c: bd401fe0     	ldr	s0, [sp, #0x1c]
     240: bd401be1     	ldr	s1, [sp, #0x18]
     244: 1f010800     	fmadd	s0, s0, s1, s2
     248: bd002be0     	str	s0, [sp, #0x28]
     24c: f94023e8     	ldr	x8, [sp, #0x40]
     250: bd401900     	ldr	s0, [x8, #0x18]
     254: bd0017e0     	str	s0, [sp, #0x14]
     258: f9401fe8     	ldr	x8, [sp, #0x38]
     25c: bd401900     	ldr	s0, [x8, #0x18]
     260: bd0013e0     	str	s0, [sp, #0x10]
     264: bd4037e2     	ldr	s2, [sp, #0x34]
     268: bd4017e0     	ldr	s0, [sp, #0x14]
     26c: bd4013e1     	ldr	s1, [sp, #0x10]
     270: 1f010800     	fmadd	s0, s0, s1, s2
     274: bd0037e0     	str	s0, [sp, #0x34]
     278: f94023e8     	ldr	x8, [sp, #0x40]
     27c: bd401d00     	ldr	s0, [x8, #0x1c]
     280: bd000fe0     	str	s0, [sp, #0xc]
     284: bd4033e2     	ldr	s2, [sp, #0x30]
     288: bd400fe0     	ldr	s0, [sp, #0xc]
     28c: bd4013e1     	ldr	s1, [sp, #0x10]
     290: 1f010800     	fmadd	s0, s0, s1, s2
     294: bd0033e0     	str	s0, [sp, #0x30]
     298: f9401fe8     	ldr	x8, [sp, #0x38]
     29c: bd401d00     	ldr	s0, [x8, #0x1c]
     2a0: bd000be0     	str	s0, [sp, #0x8]
     2a4: bd402fe2     	ldr	s2, [sp, #0x2c]
     2a8: bd4017e0     	ldr	s0, [sp, #0x14]
     2ac: bd400be1     	ldr	s1, [sp, #0x8]
     2b0: 1f010800     	fmadd	s0, s0, s1, s2
     2b4: bd002fe0     	str	s0, [sp, #0x2c]
     2b8: bd402be2     	ldr	s2, [sp, #0x28]
     2bc: bd400fe0     	ldr	s0, [sp, #0xc]
     2c0: bd400be1     	ldr	s1, [sp, #0x8]
     2c4: 1f010800     	fmadd	s0, s0, s1, s2
     2c8: bd002be0     	str	s0, [sp, #0x28]
     2cc: f94023e8     	ldr	x8, [sp, #0x40]
     2d0: 91008108     	add	x8, x8, #0x20
     2d4: f90023e8     	str	x8, [sp, #0x40]
     2d8: f9401fe8     	ldr	x8, [sp, #0x38]
     2dc: 91008108     	add	x8, x8, #0x20
     2e0: f9001fe8     	str	x8, [sp, #0x38]
     2e4: 14000001     	b	0x2e8 <sgemm_micro_2x2+0x2e8>
     2e8: f9402fe8     	ldr	x8, [sp, #0x58]
     2ec: 91000508     	add	x8, x8, #0x1
     2f0: f9002fe8     	str	x8, [sp, #0x58]
     2f4: 17ffff6f     	b	0xb0 <sgemm_micro_2x2+0xb0>
     2f8: f9002fff     	str	xzr, [sp, #0x58]
     2fc: 14000001     	b	0x300 <sgemm_micro_2x2+0x300>
     300: f9402fe8     	ldr	x8, [sp, #0x58]
     304: f9404fe9     	ldr	x9, [sp, #0x98]
     308: 92400529     	and	x9, x9, #0x3
     30c: eb090108     	subs	x8, x8, x9
     310: 540005aa     	b.ge	0x3c4 <sgemm_micro_2x2+0x3c4>
     314: 14000001     	b	0x318 <sgemm_micro_2x2+0x318>
     318: f94023e8     	ldr	x8, [sp, #0x40]
     31c: bd400100     	ldr	s0, [x8]
     320: bd0027e0     	str	s0, [sp, #0x24]
     324: f9401fe8     	ldr	x8, [sp, #0x38]
     328: bd400100     	ldr	s0, [x8]
     32c: bd0023e0     	str	s0, [sp, #0x20]
     330: bd4037e2     	ldr	s2, [sp, #0x34]
     334: bd4027e0     	ldr	s0, [sp, #0x24]
     338: bd4023e1     	ldr	s1, [sp, #0x20]
     33c: 1f010800     	fmadd	s0, s0, s1, s2
     340: bd0037e0     	str	s0, [sp, #0x34]
     344: f94023e8     	ldr	x8, [sp, #0x40]
     348: bd400500     	ldr	s0, [x8, #0x4]
     34c: bd001fe0     	str	s0, [sp, #0x1c]
     350: bd4033e2     	ldr	s2, [sp, #0x30]
     354: bd401fe0     	ldr	s0, [sp, #0x1c]
     358: bd4023e1     	ldr	s1, [sp, #0x20]
     35c: 1f010800     	fmadd	s0, s0, s1, s2
     360: bd0033e0     	str	s0, [sp, #0x30]
     364: f9401fe8     	ldr	x8, [sp, #0x38]
     368: bd400500     	ldr	s0, [x8, #0x4]
     36c: bd001be0     	str	s0, [sp, #0x18]
     370: bd402fe2     	ldr	s2, [sp, #0x2c]
     374: bd4027e0     	ldr	s0, [sp, #0x24]
     378: bd401be1     	ldr	s1, [sp, #0x18]
     37c: 1f010800     	fmadd	s0, s0, s1, s2
     380: bd002fe0     	str	s0, [sp, #0x2c]
     384: bd402be2     	ldr	s2, [sp, #0x28]
     388: bd401fe0     	ldr	s0, [sp, #0x1c]
     38c: bd401be1     	ldr	s1, [sp, #0x18]
     390: 1f010800     	fmadd	s0, s0, s1, s2
     394: bd002be0     	str	s0, [sp, #0x28]
     398: f94023e8     	ldr	x8, [sp, #0x40]
     39c: 91002108     	add	x8, x8, #0x8
     3a0: f90023e8     	str	x8, [sp, #0x40]
     3a4: f9401fe8     	ldr	x8, [sp, #0x38]
     3a8: 91002108     	add	x8, x8, #0x8
     3ac: f9001fe8     	str	x8, [sp, #0x38]
     3b0: 14000001     	b	0x3b4 <sgemm_micro_2x2+0x3b4>
     3b4: f9402fe8     	ldr	x8, [sp, #0x58]
     3b8: 91000508     	add	x8, x8, #0x1
     3bc: f9002fe8     	str	x8, [sp, #0x58]
     3c0: 17ffffd0     	b	0x300 <sgemm_micro_2x2+0x300>
     3c4: bd4037e0     	ldr	s0, [sp, #0x34]
     3c8: bd4097e1     	ldr	s1, [sp, #0x94]
     3cc: 1e210800     	fmul	s0, s0, s1
     3d0: bd0037e0     	str	s0, [sp, #0x34]
     3d4: f9402be8     	ldr	x8, [sp, #0x50]
     3d8: bd400100     	ldr	s0, [x8]
     3dc: bd4037e1     	ldr	s1, [sp, #0x34]
     3e0: 1e212800     	fadd	s0, s0, s1
     3e4: f9402be8     	ldr	x8, [sp, #0x50]
     3e8: bd000100     	str	s0, [x8]
     3ec: bd4033e0     	ldr	s0, [sp, #0x30]
     3f0: bd4097e1     	ldr	s1, [sp, #0x94]
     3f4: 1e210800     	fmul	s0, s0, s1
     3f8: bd0033e0     	str	s0, [sp, #0x30]
     3fc: f9402be8     	ldr	x8, [sp, #0x50]
     400: bd400500     	ldr	s0, [x8, #0x4]
     404: bd4033e1     	ldr	s1, [sp, #0x30]
     408: 1e212800     	fadd	s0, s0, s1
     40c: f9402be8     	ldr	x8, [sp, #0x50]
     410: bd000500     	str	s0, [x8, #0x4]
     414: bd402fe0     	ldr	s0, [sp, #0x2c]
     418: bd4097e1     	ldr	s1, [sp, #0x94]
     41c: 1e210800     	fmul	s0, s0, s1
     420: bd002fe0     	str	s0, [sp, #0x2c]
     424: f94027e8     	ldr	x8, [sp, #0x48]
     428: bd400100     	ldr	s0, [x8]
     42c: bd402fe1     	ldr	s1, [sp, #0x2c]
     430: 1e212800     	fadd	s0, s0, s1
     434: f94027e8     	ldr	x8, [sp, #0x48]
     438: bd000100     	str	s0, [x8]
     43c: bd402be0     	ldr	s0, [sp, #0x28]
     440: bd4097e1     	ldr	s1, [sp, #0x94]
     444: 1e210800     	fmul	s0, s0, s1
     448: bd002be0     	str	s0, [sp, #0x28]
     44c: f94027e8     	ldr	x8, [sp, #0x48]
     450: bd400500     	ldr	s0, [x8, #0x4]
     454: bd402be1     	ldr	s1, [sp, #0x28]
     458: 1e212800     	fadd	s0, s0, s1
     45c: f94027e8     	ldr	x8, [sp, #0x48]
     460: bd000500     	str	s0, [x8, #0x4]
     464: f9402be8     	ldr	x8, [sp, #0x50]
     468: 91002108     	add	x8, x8, #0x8
     46c: f9002be8     	str	x8, [sp, #0x50]
     470: f94027e8     	ldr	x8, [sp, #0x48]
     474: 91002108     	add	x8, x8, #0x8
     478: f90027e8     	str	x8, [sp, #0x48]
     47c: 14000001     	b	0x480 <sgemm_micro_2x2+0x480>
     480: f94037e8     	ldr	x8, [sp, #0x68]
     484: 91000508     	add	x8, x8, #0x1
     488: f90037e8     	str	x8, [sp, #0x68]
     48c: 17fffef9     	b	0x70 <sgemm_micro_2x2+0x70>
     490: f90037ff     	str	xzr, [sp, #0x68]
     494: 14000001     	b	0x498 <sgemm_micro_2x2+0x498>
     498: f94037e8     	ldr	x8, [sp, #0x68]
     49c: f94057e9     	ldr	x9, [sp, #0xa8]
     4a0: 92400129     	and	x9, x9, #0x1
     4a4: eb090108     	subs	x8, x8, x9
     4a8: 5400096a     	b.ge	0x5d4 <sgemm_micro_2x2+0x5d4>
     4ac: 14000001     	b	0x4b0 <sgemm_micro_2x2+0x4b0>
     4b0: f94043e8     	ldr	x8, [sp, #0x80]
     4b4: f9001fe8     	str	x8, [sp, #0x38]
     4b8: 2f00e400     	movi	d0, #0000000000000000
     4bc: bd0037e0     	str	s0, [sp, #0x34]
     4c0: bd0033e0     	str	s0, [sp, #0x30]
     4c4: f9002fff     	str	xzr, [sp, #0x58]
     4c8: 14000001     	b	0x4cc <sgemm_micro_2x2+0x4cc>
     4cc: f9402fe8     	ldr	x8, [sp, #0x58]
     4d0: f9404fe9     	ldr	x9, [sp, #0x98]
     4d4: eb090108     	subs	x8, x8, x9
     4d8: 5400040a     	b.ge	0x558 <sgemm_micro_2x2+0x558>
     4dc: 14000001     	b	0x4e0 <sgemm_micro_2x2+0x4e0>
     4e0: f94023e8     	ldr	x8, [sp, #0x40]
     4e4: bd400100     	ldr	s0, [x8]
     4e8: bd0027e0     	str	s0, [sp, #0x24]
     4ec: f9401fe8     	ldr	x8, [sp, #0x38]
     4f0: bd400100     	ldr	s0, [x8]
     4f4: bd0023e0     	str	s0, [sp, #0x20]
     4f8: bd4037e2     	ldr	s2, [sp, #0x34]
     4fc: bd4027e0     	ldr	s0, [sp, #0x24]
     500: bd4023e1     	ldr	s1, [sp, #0x20]
     504: 1f010800     	fmadd	s0, s0, s1, s2
     508: bd0037e0     	str	s0, [sp, #0x34]
     50c: f9401fe8     	ldr	x8, [sp, #0x38]
     510: bd400500     	ldr	s0, [x8, #0x4]
     514: bd001fe0     	str	s0, [sp, #0x1c]
     518: bd4033e2     	ldr	s2, [sp, #0x30]
     51c: bd4027e0     	ldr	s0, [sp, #0x24]
     520: bd401fe1     	ldr	s1, [sp, #0x1c]
     524: 1f010800     	fmadd	s0, s0, s1, s2
     528: bd0033e0     	str	s0, [sp, #0x30]
     52c: f94023e8     	ldr	x8, [sp, #0x40]
     530: 91001108     	add	x8, x8, #0x4
     534: f90023e8     	str	x8, [sp, #0x40]
     538: f9401fe8     	ldr	x8, [sp, #0x38]
     53c: 91002108     	add	x8, x8, #0x8
     540: f9001fe8     	str	x8, [sp, #0x38]
     544: 14000001     	b	0x548 <sgemm_micro_2x2+0x548>
     548: f9402fe8     	ldr	x8, [sp, #0x58]
     54c: 91000508     	add	x8, x8, #0x1
     550: f9002fe8     	str	x8, [sp, #0x58]
     554: 17ffffde     	b	0x4cc <sgemm_micro_2x2+0x4cc>
     558: bd4037e0     	ldr	s0, [sp, #0x34]
     55c: bd4097e1     	ldr	s1, [sp, #0x94]
     560: 1e210800     	fmul	s0, s0, s1
     564: bd0037e0     	str	s0, [sp, #0x34]
     568: f9402be8     	ldr	x8, [sp, #0x50]
     56c: bd400100     	ldr	s0, [x8]
     570: bd4037e1     	ldr	s1, [sp, #0x34]
     574: 1e212800     	fadd	s0, s0, s1
     578: f9402be8     	ldr	x8, [sp, #0x50]
     57c: bd000100     	str	s0, [x8]
     580: bd4033e0     	ldr	s0, [sp, #0x30]
     584: bd4097e1     	ldr	s1, [sp, #0x94]
     588: 1e210800     	fmul	s0, s0, s1
     58c: bd0033e0     	str	s0, [sp, #0x30]
     590: f94027e8     	ldr	x8, [sp, #0x48]
     594: bd400100     	ldr	s0, [x8]
     598: bd4033e1     	ldr	s1, [sp, #0x30]
     59c: 1e212800     	fadd	s0, s0, s1
     5a0: f94027e8     	ldr	x8, [sp, #0x48]
     5a4: bd000100     	str	s0, [x8]
     5a8: f9402be8     	ldr	x8, [sp, #0x50]
     5ac: 91001108     	add	x8, x8, #0x4
     5b0: f9002be8     	str	x8, [sp, #0x50]
     5b4: f94027e8     	ldr	x8, [sp, #0x48]
     5b8: 91001108     	add	x8, x8, #0x4
     5bc: f90027e8     	str	x8, [sp, #0x48]
     5c0: 14000001     	b	0x5c4 <sgemm_micro_2x2+0x5c4>
     5c4: f94037e8     	ldr	x8, [sp, #0x68]
     5c8: 91000508     	add	x8, x8, #0x1
     5cc: f90037e8     	str	x8, [sp, #0x68]
     5d0: 17ffffb2     	b	0x498 <sgemm_micro_2x2+0x498>
     5d4: f9404fe8     	ldr	x8, [sp, #0x98]
     5d8: d37ff908     	lsl	x8, x8, #1
     5dc: f9002fe8     	str	x8, [sp, #0x58]
     5e0: f94043e8     	ldr	x8, [sp, #0x80]
     5e4: f9402fe9     	ldr	x9, [sp, #0x58]
     5e8: 8b090908     	add	x8, x8, x9, lsl #2
     5ec: f90043e8     	str	x8, [sp, #0x80]
     5f0: f9403be8     	ldr	x8, [sp, #0x70]
     5f4: d37ff908     	lsl	x8, x8, #1
     5f8: f90037e8     	str	x8, [sp, #0x68]
     5fc: f9403fe8     	ldr	x8, [sp, #0x78]
     600: f94037e9     	ldr	x9, [sp, #0x68]
     604: 8b090908     	add	x8, x8, x9, lsl #2
     608: f9003fe8     	str	x8, [sp, #0x78]
     60c: 14000001     	b	0x610 <sgemm_micro_2x2+0x610>
     610: f94033e8     	ldr	x8, [sp, #0x60]
     614: 91000508     	add	x8, x8, #0x1
     618: f90033e8     	str	x8, [sp, #0x60]
     61c: 17fffe84     	b	0x2c <sgemm_micro_2x2+0x2c>
     620: f90033ff     	str	xzr, [sp, #0x60]
     624: 14000001     	b	0x628 <sgemm_micro_2x2+0x628>
     628: f94033e8     	ldr	x8, [sp, #0x60]
     62c: f94053e9     	ldr	x9, [sp, #0xa0]
     630: 92400129     	and	x9, x9, #0x1
     634: eb090108     	subs	x8, x8, x9
     638: 5400140a     	b.ge	0x8b8 <sgemm_micro_2x2+0x8b8>
     63c: 14000001     	b	0x640 <sgemm_micro_2x2+0x640>
     640: f9403fe8     	ldr	x8, [sp, #0x78]
     644: f9002be8     	str	x8, [sp, #0x50]
     648: f94047e8     	ldr	x8, [sp, #0x88]
     64c: f90023e8     	str	x8, [sp, #0x40]
     650: f90037ff     	str	xzr, [sp, #0x68]
     654: 14000001     	b	0x658 <sgemm_micro_2x2+0x658>
     658: f94037e8     	ldr	x8, [sp, #0x68]
     65c: f94057e9     	ldr	x9, [sp, #0xa8]
     660: d280004a     	mov	x10, #0x2               // =2
     664: 9aca0d29     	sdiv	x9, x9, x10
     668: eb090108     	subs	x8, x8, x9
     66c: 5400090a     	b.ge	0x78c <sgemm_micro_2x2+0x78c>
     670: 14000001     	b	0x674 <sgemm_micro_2x2+0x674>
     674: f94043e8     	ldr	x8, [sp, #0x80]
     678: f9001fe8     	str	x8, [sp, #0x38]
     67c: 2f00e400     	movi	d0, #0000000000000000
     680: bd0037e0     	str	s0, [sp, #0x34]
     684: bd0033e0     	str	s0, [sp, #0x30]
     688: f9002fff     	str	xzr, [sp, #0x58]
     68c: 14000001     	b	0x690 <sgemm_micro_2x2+0x690>
     690: f9402fe8     	ldr	x8, [sp, #0x58]
     694: f9404fe9     	ldr	x9, [sp, #0x98]
     698: eb090108     	subs	x8, x8, x9
     69c: 5400040a     	b.ge	0x71c <sgemm_micro_2x2+0x71c>
     6a0: 14000001     	b	0x6a4 <sgemm_micro_2x2+0x6a4>
     6a4: f94023e8     	ldr	x8, [sp, #0x40]
     6a8: bd400100     	ldr	s0, [x8]
     6ac: bd0027e0     	str	s0, [sp, #0x24]
     6b0: f9401fe8     	ldr	x8, [sp, #0x38]
     6b4: bd400100     	ldr	s0, [x8]
     6b8: bd0023e0     	str	s0, [sp, #0x20]
     6bc: bd4037e2     	ldr	s2, [sp, #0x34]
     6c0: bd4027e0     	ldr	s0, [sp, #0x24]
     6c4: bd4023e1     	ldr	s1, [sp, #0x20]
     6c8: 1f010800     	fmadd	s0, s0, s1, s2
     6cc: bd0037e0     	str	s0, [sp, #0x34]
     6d0: f94023e8     	ldr	x8, [sp, #0x40]
     6d4: bd400500     	ldr	s0, [x8, #0x4]
     6d8: bd001fe0     	str	s0, [sp, #0x1c]
     6dc: bd4033e2     	ldr	s2, [sp, #0x30]
     6e0: bd401fe0     	ldr	s0, [sp, #0x1c]
     6e4: bd4023e1     	ldr	s1, [sp, #0x20]
     6e8: 1f010800     	fmadd	s0, s0, s1, s2
     6ec: bd0033e0     	str	s0, [sp, #0x30]
     6f0: f94023e8     	ldr	x8, [sp, #0x40]
     6f4: 91002108     	add	x8, x8, #0x8
     6f8: f90023e8     	str	x8, [sp, #0x40]
     6fc: f9401fe8     	ldr	x8, [sp, #0x38]
     700: 91001108     	add	x8, x8, #0x4
     704: f9001fe8     	str	x8, [sp, #0x38]
     708: 14000001     	b	0x70c <sgemm_micro_2x2+0x70c>
     70c: f9402fe8     	ldr	x8, [sp, #0x58]
     710: 91000508     	add	x8, x8, #0x1
     714: f9002fe8     	str	x8, [sp, #0x58]
     718: 17ffffde     	b	0x690 <sgemm_micro_2x2+0x690>
     71c: bd4037e0     	ldr	s0, [sp, #0x34]
     720: bd4097e1     	ldr	s1, [sp, #0x94]
     724: 1e210800     	fmul	s0, s0, s1
     728: bd0037e0     	str	s0, [sp, #0x34]
     72c: f9402be8     	ldr	x8, [sp, #0x50]
     730: bd400100     	ldr	s0, [x8]
     734: bd4037e1     	ldr	s1, [sp, #0x34]
     738: 1e212800     	fadd	s0, s0, s1
     73c: f9402be8     	ldr	x8, [sp, #0x50]
     740: bd000100     	str	s0, [x8]
     744: bd4033e0     	ldr	s0, [sp, #0x30]
     748: bd4097e1     	ldr	s1, [sp, #0x94]
     74c: 1e210800     	fmul	s0, s0, s1
     750: bd0033e0     	str	s0, [sp, #0x30]
     754: f9402be8     	ldr	x8, [sp, #0x50]
     758: bd400500     	ldr	s0, [x8, #0x4]
     75c: bd4033e1     	ldr	s1, [sp, #0x30]
     760: 1e212800     	fadd	s0, s0, s1
     764: f9402be8     	ldr	x8, [sp, #0x50]
     768: bd000500     	str	s0, [x8, #0x4]
     76c: f9402be8     	ldr	x8, [sp, #0x50]
     770: 91002108     	add	x8, x8, #0x8
     774: f9002be8     	str	x8, [sp, #0x50]
     778: 14000001     	b	0x77c <sgemm_micro_2x2+0x77c>
     77c: f94037e8     	ldr	x8, [sp, #0x68]
     780: 91000508     	add	x8, x8, #0x1
     784: f90037e8     	str	x8, [sp, #0x68]
     788: 17ffffb4     	b	0x658 <sgemm_micro_2x2+0x658>
     78c: f90037ff     	str	xzr, [sp, #0x68]
     790: 14000001     	b	0x794 <sgemm_micro_2x2+0x794>
     794: f94037e8     	ldr	x8, [sp, #0x68]
     798: f94057e9     	ldr	x9, [sp, #0xa8]
     79c: 92400129     	and	x9, x9, #0x1
     7a0: eb090108     	subs	x8, x8, x9
     7a4: 540006aa     	b.ge	0x878 <sgemm_micro_2x2+0x878>
     7a8: 14000001     	b	0x7ac <sgemm_micro_2x2+0x7ac>
     7ac: f94043e8     	ldr	x8, [sp, #0x80]
     7b0: f9001fe8     	str	x8, [sp, #0x38]
     7b4: 2f00e400     	movi	d0, #0000000000000000
     7b8: bd0037e0     	str	s0, [sp, #0x34]
     7bc: f9002fff     	str	xzr, [sp, #0x58]
     7c0: 14000001     	b	0x7c4 <sgemm_micro_2x2+0x7c4>
     7c4: f9402fe8     	ldr	x8, [sp, #0x58]
     7c8: f9404fe9     	ldr	x9, [sp, #0x98]
     7cc: eb090108     	subs	x8, x8, x9
     7d0: 5400030a     	b.ge	0x830 <sgemm_micro_2x2+0x830>
     7d4: 14000001     	b	0x7d8 <sgemm_micro_2x2+0x7d8>
     7d8: f94023e8     	ldr	x8, [sp, #0x40]
     7dc: bd400100     	ldr	s0, [x8]
     7e0: bd0027e0     	str	s0, [sp, #0x24]
     7e4: f9401fe8     	ldr	x8, [sp, #0x38]
     7e8: bd400100     	ldr	s0, [x8]
     7ec: bd0023e0     	str	s0, [sp, #0x20]
     7f0: bd4037e2     	ldr	s2, [sp, #0x34]
     7f4: bd4027e0     	ldr	s0, [sp, #0x24]
     7f8: bd4023e1     	ldr	s1, [sp, #0x20]
     7fc: 1f010800     	fmadd	s0, s0, s1, s2
     800: bd0037e0     	str	s0, [sp, #0x34]
     804: f94023e8     	ldr	x8, [sp, #0x40]
     808: 91001108     	add	x8, x8, #0x4
     80c: f90023e8     	str	x8, [sp, #0x40]
     810: f9401fe8     	ldr	x8, [sp, #0x38]
     814: 91001108     	add	x8, x8, #0x4
     818: f9001fe8     	str	x8, [sp, #0x38]
     81c: 14000001     	b	0x820 <sgemm_micro_2x2+0x820>
     820: f9402fe8     	ldr	x8, [sp, #0x58]
     824: 91000508     	add	x8, x8, #0x1
     828: f9002fe8     	str	x8, [sp, #0x58]
     82c: 17ffffe6     	b	0x7c4 <sgemm_micro_2x2+0x7c4>
     830: bd4037e0     	ldr	s0, [sp, #0x34]
     834: bd4097e1     	ldr	s1, [sp, #0x94]
     838: 1e210800     	fmul	s0, s0, s1
     83c: bd0037e0     	str	s0, [sp, #0x34]
     840: f9402be8     	ldr	x8, [sp, #0x50]
     844: bd400100     	ldr	s0, [x8]
     848: bd4037e1     	ldr	s1, [sp, #0x34]
     84c: 1e212800     	fadd	s0, s0, s1
     850: f9402be8     	ldr	x8, [sp, #0x50]
     854: bd000100     	str	s0, [x8]
     858: f9402be8     	ldr	x8, [sp, #0x50]
     85c: 91001108     	add	x8, x8, #0x4
     860: f9002be8     	str	x8, [sp, #0x50]
     864: 14000001     	b	0x868 <sgemm_micro_2x2+0x868>
     868: f94037e8     	ldr	x8, [sp, #0x68]
     86c: 91000508     	add	x8, x8, #0x1
     870: f90037e8     	str	x8, [sp, #0x68]
     874: 17ffffc8     	b	0x794 <sgemm_micro_2x2+0x794>
     878: f9404fe8     	ldr	x8, [sp, #0x98]
     87c: d340fd08     	lsr	x8, x8, #0
     880: f9002fe8     	str	x8, [sp, #0x58]
     884: f94043e8     	ldr	x8, [sp, #0x80]
     888: f9402fe9     	ldr	x9, [sp, #0x58]
     88c: 8b090908     	add	x8, x8, x9, lsl #2
     890: f90043e8     	str	x8, [sp, #0x80]
     894: f9403fe8     	ldr	x8, [sp, #0x78]
     898: f9403be9     	ldr	x9, [sp, #0x70]
     89c: 8b090908     	add	x8, x8, x9, lsl #2
     8a0: f9003fe8     	str	x8, [sp, #0x78]
     8a4: 14000001     	b	0x8a8 <sgemm_micro_2x2+0x8a8>
     8a8: f94033e8     	ldr	x8, [sp, #0x60]
     8ac: 91000508     	add	x8, x8, #0x1
     8b0: f90033e8     	str	x8, [sp, #0x60]
     8b4: 17ffff5d     	b	0x628 <sgemm_micro_2x2+0x628>
     8b8: 2a1f03e0     	mov	w0, wzr
     8bc: 9102c3ff     	add	sp, sp, #0xb0
     8c0: d65f03c0     	ret
