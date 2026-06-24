
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_beta>:
       0: d10243ff     	sub	sp, sp, #0x90
       4: f9404be8     	ldr	x8, [sp, #0x90]
       8: f90047e0     	str	x0, [sp, #0x88]
       c: f90043e1     	str	x1, [sp, #0x80]
      10: f9003fe2     	str	x2, [sp, #0x78]
      14: bd0077e0     	str	s0, [sp, #0x74]
      18: f90037e3     	str	x3, [sp, #0x68]
      1c: f90033e4     	str	x4, [sp, #0x60]
      20: f9002fe5     	str	x5, [sp, #0x58]
      24: f9002be6     	str	x6, [sp, #0x50]
      28: f90027e7     	str	x7, [sp, #0x48]
      2c: f90023e8     	str	x8, [sp, #0x40]
      30: f94027e8     	ldr	x8, [sp, #0x48]
      34: f9000be8     	str	x8, [sp, #0x10]
      38: f94047e8     	ldr	x8, [sp, #0x88]
      3c: 9343fd08     	asr	x8, x8, #3
      40: f90017e8     	str	x8, [sp, #0x28]
      44: f94047e8     	ldr	x8, [sp, #0x88]
      48: 92400908     	and	x8, x8, #0x7
      4c: f90013e8     	str	x8, [sp, #0x20]
      50: bd4077e0     	ldr	s0, [sp, #0x74]
      54: 1e202008     	fcmp	s0, #0.0
      58: 54000901     	b.ne	0x178 <sgemm_beta+0x178>
      5c: 14000001     	b	0x60 <sgemm_beta+0x60>
      60: f94043e8     	ldr	x8, [sp, #0x80]
      64: f9001be8     	str	x8, [sp, #0x30]
      68: 14000001     	b	0x6c <sgemm_beta+0x6c>
      6c: f9401be8     	ldr	x8, [sp, #0x30]
      70: f1000108     	subs	x8, x8, #0x0
      74: 5400080d     	b.le	0x174 <sgemm_beta+0x174>
      78: 14000001     	b	0x7c <sgemm_beta+0x7c>
      7c: f9400be8     	ldr	x8, [sp, #0x10]
      80: f9000fe8     	str	x8, [sp, #0x18]
      84: f94023e9     	ldr	x9, [sp, #0x40]
      88: f9400be8     	ldr	x8, [sp, #0x10]
      8c: 8b090908     	add	x8, x8, x9, lsl #2
      90: f9000be8     	str	x8, [sp, #0x10]
      94: f94017e8     	ldr	x8, [sp, #0x28]
      98: f9001fe8     	str	x8, [sp, #0x38]
      9c: 14000001     	b	0xa0 <sgemm_beta+0xa0>
      a0: f9401fe8     	ldr	x8, [sp, #0x38]
      a4: f1000108     	subs	x8, x8, #0x0
      a8: 5400038d     	b.le	0x118 <sgemm_beta+0x118>
      ac: 14000001     	b	0xb0 <sgemm_beta+0xb0>
      b0: f9400fe8     	ldr	x8, [sp, #0x18]
      b4: 2f00e400     	movi	d0, #0000000000000000
      b8: bd000fe0     	str	s0, [sp, #0xc]
      bc: bd000100     	str	s0, [x8]
      c0: f9400fe8     	ldr	x8, [sp, #0x18]
      c4: bd000500     	str	s0, [x8, #0x4]
      c8: f9400fe8     	ldr	x8, [sp, #0x18]
      cc: bd000900     	str	s0, [x8, #0x8]
      d0: f9400fe8     	ldr	x8, [sp, #0x18]
      d4: bd000d00     	str	s0, [x8, #0xc]
      d8: f9400fe8     	ldr	x8, [sp, #0x18]
      dc: bd001100     	str	s0, [x8, #0x10]
      e0: f9400fe8     	ldr	x8, [sp, #0x18]
      e4: bd001500     	str	s0, [x8, #0x14]
      e8: f9400fe8     	ldr	x8, [sp, #0x18]
      ec: bd001900     	str	s0, [x8, #0x18]
      f0: f9400fe8     	ldr	x8, [sp, #0x18]
      f4: bd001d00     	str	s0, [x8, #0x1c]
      f8: f9400fe8     	ldr	x8, [sp, #0x18]
      fc: 91008108     	add	x8, x8, #0x20
     100: f9000fe8     	str	x8, [sp, #0x18]
     104: 14000001     	b	0x108 <sgemm_beta+0x108>
     108: f9401fe8     	ldr	x8, [sp, #0x38]
     10c: f1000508     	subs	x8, x8, #0x1
     110: f9001fe8     	str	x8, [sp, #0x38]
     114: 17ffffe3     	b	0xa0 <sgemm_beta+0xa0>
     118: f94013e8     	ldr	x8, [sp, #0x20]
     11c: f9001fe8     	str	x8, [sp, #0x38]
     120: 14000001     	b	0x124 <sgemm_beta+0x124>
     124: f9401fe8     	ldr	x8, [sp, #0x38]
     128: f1000108     	subs	x8, x8, #0x0
     12c: 540001ad     	b.le	0x160 <sgemm_beta+0x160>
     130: 14000001     	b	0x134 <sgemm_beta+0x134>
     134: f9400fe8     	ldr	x8, [sp, #0x18]
     138: 2f00e400     	movi	d0, #0000000000000000
     13c: bd000100     	str	s0, [x8]
     140: f9400fe8     	ldr	x8, [sp, #0x18]
     144: 91001108     	add	x8, x8, #0x4
     148: f9000fe8     	str	x8, [sp, #0x18]
     14c: 14000001     	b	0x150 <sgemm_beta+0x150>
     150: f9401fe8     	ldr	x8, [sp, #0x38]
     154: f1000508     	subs	x8, x8, #0x1
     158: f9001fe8     	str	x8, [sp, #0x38]
     15c: 17fffff2     	b	0x124 <sgemm_beta+0x124>
     160: 14000001     	b	0x164 <sgemm_beta+0x164>
     164: f9401be8     	ldr	x8, [sp, #0x30]
     168: f1000508     	subs	x8, x8, #0x1
     16c: f9001be8     	str	x8, [sp, #0x30]
     170: 17ffffbf     	b	0x6c <sgemm_beta+0x6c>
     174: 14000068     	b	0x314 <sgemm_beta+0x314>
     178: f94043e8     	ldr	x8, [sp, #0x80]
     17c: f9001be8     	str	x8, [sp, #0x30]
     180: 14000001     	b	0x184 <sgemm_beta+0x184>
     184: f9401be8     	ldr	x8, [sp, #0x30]
     188: f1000108     	subs	x8, x8, #0x0
     18c: 54000c2d     	b.le	0x310 <sgemm_beta+0x310>
     190: 14000001     	b	0x194 <sgemm_beta+0x194>
     194: f9400be8     	ldr	x8, [sp, #0x10]
     198: f9000fe8     	str	x8, [sp, #0x18]
     19c: f94023e9     	ldr	x9, [sp, #0x40]
     1a0: f9400be8     	ldr	x8, [sp, #0x10]
     1a4: 8b090908     	add	x8, x8, x9, lsl #2
     1a8: f9000be8     	str	x8, [sp, #0x10]
     1ac: f94017e8     	ldr	x8, [sp, #0x28]
     1b0: f9001fe8     	str	x8, [sp, #0x38]
     1b4: 14000001     	b	0x1b8 <sgemm_beta+0x1b8>
     1b8: f9401fe8     	ldr	x8, [sp, #0x38]
     1bc: f1000108     	subs	x8, x8, #0x0
     1c0: 5400074d     	b.le	0x2a8 <sgemm_beta+0x2a8>
     1c4: 14000001     	b	0x1c8 <sgemm_beta+0x1c8>
     1c8: bd4077e0     	ldr	s0, [sp, #0x74]
     1cc: f9400fe8     	ldr	x8, [sp, #0x18]
     1d0: bd400101     	ldr	s1, [x8]
     1d4: 1e210800     	fmul	s0, s0, s1
     1d8: f9400fe8     	ldr	x8, [sp, #0x18]
     1dc: bd000100     	str	s0, [x8]
     1e0: bd4077e0     	ldr	s0, [sp, #0x74]
     1e4: f9400fe8     	ldr	x8, [sp, #0x18]
     1e8: bd400501     	ldr	s1, [x8, #0x4]
     1ec: 1e210800     	fmul	s0, s0, s1
     1f0: f9400fe8     	ldr	x8, [sp, #0x18]
     1f4: bd000500     	str	s0, [x8, #0x4]
     1f8: bd4077e0     	ldr	s0, [sp, #0x74]
     1fc: f9400fe8     	ldr	x8, [sp, #0x18]
     200: bd400901     	ldr	s1, [x8, #0x8]
     204: 1e210800     	fmul	s0, s0, s1
     208: f9400fe8     	ldr	x8, [sp, #0x18]
     20c: bd000900     	str	s0, [x8, #0x8]
     210: bd4077e0     	ldr	s0, [sp, #0x74]
     214: f9400fe8     	ldr	x8, [sp, #0x18]
     218: bd400d01     	ldr	s1, [x8, #0xc]
     21c: 1e210800     	fmul	s0, s0, s1
     220: f9400fe8     	ldr	x8, [sp, #0x18]
     224: bd000d00     	str	s0, [x8, #0xc]
     228: bd4077e0     	ldr	s0, [sp, #0x74]
     22c: f9400fe8     	ldr	x8, [sp, #0x18]
     230: bd401101     	ldr	s1, [x8, #0x10]
     234: 1e210800     	fmul	s0, s0, s1
     238: f9400fe8     	ldr	x8, [sp, #0x18]
     23c: bd001100     	str	s0, [x8, #0x10]
     240: bd4077e0     	ldr	s0, [sp, #0x74]
     244: f9400fe8     	ldr	x8, [sp, #0x18]
     248: bd401501     	ldr	s1, [x8, #0x14]
     24c: 1e210800     	fmul	s0, s0, s1
     250: f9400fe8     	ldr	x8, [sp, #0x18]
     254: bd001500     	str	s0, [x8, #0x14]
     258: bd4077e0     	ldr	s0, [sp, #0x74]
     25c: f9400fe8     	ldr	x8, [sp, #0x18]
     260: bd401901     	ldr	s1, [x8, #0x18]
     264: 1e210800     	fmul	s0, s0, s1
     268: f9400fe8     	ldr	x8, [sp, #0x18]
     26c: bd001900     	str	s0, [x8, #0x18]
     270: bd4077e0     	ldr	s0, [sp, #0x74]
     274: f9400fe8     	ldr	x8, [sp, #0x18]
     278: bd401d01     	ldr	s1, [x8, #0x1c]
     27c: 1e210800     	fmul	s0, s0, s1
     280: f9400fe8     	ldr	x8, [sp, #0x18]
     284: bd001d00     	str	s0, [x8, #0x1c]
     288: f9400fe8     	ldr	x8, [sp, #0x18]
     28c: 91008108     	add	x8, x8, #0x20
     290: f9000fe8     	str	x8, [sp, #0x18]
     294: 14000001     	b	0x298 <sgemm_beta+0x298>
     298: f9401fe8     	ldr	x8, [sp, #0x38]
     29c: f1000508     	subs	x8, x8, #0x1
     2a0: f9001fe8     	str	x8, [sp, #0x38]
     2a4: 17ffffc5     	b	0x1b8 <sgemm_beta+0x1b8>
     2a8: f94013e8     	ldr	x8, [sp, #0x20]
     2ac: f9001fe8     	str	x8, [sp, #0x38]
     2b0: 14000001     	b	0x2b4 <sgemm_beta+0x2b4>
     2b4: f9401fe8     	ldr	x8, [sp, #0x38]
     2b8: f1000108     	subs	x8, x8, #0x0
     2bc: 5400020d     	b.le	0x2fc <sgemm_beta+0x2fc>
     2c0: 14000001     	b	0x2c4 <sgemm_beta+0x2c4>
     2c4: bd4077e0     	ldr	s0, [sp, #0x74]
     2c8: f9400fe8     	ldr	x8, [sp, #0x18]
     2cc: bd400101     	ldr	s1, [x8]
     2d0: 1e210800     	fmul	s0, s0, s1
     2d4: f9400fe8     	ldr	x8, [sp, #0x18]
     2d8: bd000100     	str	s0, [x8]
     2dc: f9400fe8     	ldr	x8, [sp, #0x18]
     2e0: 91001108     	add	x8, x8, #0x4
     2e4: f9000fe8     	str	x8, [sp, #0x18]
     2e8: 14000001     	b	0x2ec <sgemm_beta+0x2ec>
     2ec: f9401fe8     	ldr	x8, [sp, #0x38]
     2f0: f1000508     	subs	x8, x8, #0x1
     2f4: f9001fe8     	str	x8, [sp, #0x38]
     2f8: 17ffffef     	b	0x2b4 <sgemm_beta+0x2b4>
     2fc: 14000001     	b	0x300 <sgemm_beta+0x300>
     300: f9401be8     	ldr	x8, [sp, #0x30]
     304: f1000508     	subs	x8, x8, #0x1
     308: f9001be8     	str	x8, [sp, #0x30]
     30c: 17ffff9e     	b	0x184 <sgemm_beta+0x184>
     310: 14000001     	b	0x314 <sgemm_beta+0x314>
     314: 2a1f03e0     	mov	w0, wzr
     318: 910243ff     	add	sp, sp, #0x90
     31c: d65f03c0     	ret
