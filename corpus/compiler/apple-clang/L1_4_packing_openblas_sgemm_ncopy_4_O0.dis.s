
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_ncopy_4>:
       0: d102c3ff     	sub	sp, sp, #0xb0
       4: f90057e0     	str	x0, [sp, #0xa8]
       8: f90053e1     	str	x1, [sp, #0xa0]
       c: f9004fe2     	str	x2, [sp, #0x98]
      10: f9004be3     	str	x3, [sp, #0x90]
      14: f90047e4     	str	x4, [sp, #0x88]
      18: f9404fe8     	ldr	x8, [sp, #0x98]
      1c: f9003be8     	str	x8, [sp, #0x70]
      20: f94047e8     	ldr	x8, [sp, #0x88]
      24: f90027e8     	str	x8, [sp, #0x48]
      28: f94053e8     	ldr	x8, [sp, #0xa0]
      2c: 9342fd08     	asr	x8, x8, #2
      30: f9003fe8     	str	x8, [sp, #0x78]
      34: f9403fe8     	ldr	x8, [sp, #0x78]
      38: f1000108     	subs	x8, x8, #0x0
      3c: 54001b0d     	b.le	0x39c <sgemm_ncopy_4+0x39c>
      40: 14000001     	b	0x44 <sgemm_ncopy_4+0x44>
      44: 14000001     	b	0x48 <sgemm_ncopy_4+0x48>
      48: f9403be8     	ldr	x8, [sp, #0x70]
      4c: f90037e8     	str	x8, [sp, #0x68]
      50: f94037e8     	ldr	x8, [sp, #0x68]
      54: f9404be9     	ldr	x9, [sp, #0x90]
      58: 8b090908     	add	x8, x8, x9, lsl #2
      5c: f90033e8     	str	x8, [sp, #0x60]
      60: f94033e8     	ldr	x8, [sp, #0x60]
      64: f9404be9     	ldr	x9, [sp, #0x90]
      68: 8b090908     	add	x8, x8, x9, lsl #2
      6c: f9002fe8     	str	x8, [sp, #0x58]
      70: f9402fe8     	ldr	x8, [sp, #0x58]
      74: f9404be9     	ldr	x9, [sp, #0x90]
      78: 8b090908     	add	x8, x8, x9, lsl #2
      7c: f9002be8     	str	x8, [sp, #0x50]
      80: f9404be9     	ldr	x9, [sp, #0x90]
      84: d2800088     	mov	x8, #0x4                // =4
      88: 9b097d09     	mul	x9, x8, x9
      8c: f9403be8     	ldr	x8, [sp, #0x70]
      90: 8b090908     	add	x8, x8, x9, lsl #2
      94: f9003be8     	str	x8, [sp, #0x70]
      98: f94057e8     	ldr	x8, [sp, #0xa8]
      9c: 9342fd08     	asr	x8, x8, #2
      a0: f90043e8     	str	x8, [sp, #0x80]
      a4: f94043e8     	ldr	x8, [sp, #0x80]
      a8: f1000108     	subs	x8, x8, #0x0
      ac: 54000f6d     	b.le	0x298 <sgemm_ncopy_4+0x298>
      b0: 14000001     	b	0xb4 <sgemm_ncopy_4+0xb4>
      b4: 14000001     	b	0xb8 <sgemm_ncopy_4+0xb8>
      b8: f94037e8     	ldr	x8, [sp, #0x68]
      bc: bd400100     	ldr	s0, [x8]
      c0: bd0047e0     	str	s0, [sp, #0x44]
      c4: f94037e8     	ldr	x8, [sp, #0x68]
      c8: bd400500     	ldr	s0, [x8, #0x4]
      cc: bd0043e0     	str	s0, [sp, #0x40]
      d0: f94037e8     	ldr	x8, [sp, #0x68]
      d4: bd400900     	ldr	s0, [x8, #0x8]
      d8: bd003fe0     	str	s0, [sp, #0x3c]
      dc: f94037e8     	ldr	x8, [sp, #0x68]
      e0: bd400d00     	ldr	s0, [x8, #0xc]
      e4: bd003be0     	str	s0, [sp, #0x38]
      e8: f94033e8     	ldr	x8, [sp, #0x60]
      ec: bd400100     	ldr	s0, [x8]
      f0: bd0037e0     	str	s0, [sp, #0x34]
      f4: f94033e8     	ldr	x8, [sp, #0x60]
      f8: bd400500     	ldr	s0, [x8, #0x4]
      fc: bd0033e0     	str	s0, [sp, #0x30]
     100: f94033e8     	ldr	x8, [sp, #0x60]
     104: bd400900     	ldr	s0, [x8, #0x8]
     108: bd002fe0     	str	s0, [sp, #0x2c]
     10c: f94033e8     	ldr	x8, [sp, #0x60]
     110: bd400d00     	ldr	s0, [x8, #0xc]
     114: bd002be0     	str	s0, [sp, #0x28]
     118: f9402fe8     	ldr	x8, [sp, #0x58]
     11c: bd400100     	ldr	s0, [x8]
     120: bd0027e0     	str	s0, [sp, #0x24]
     124: f9402fe8     	ldr	x8, [sp, #0x58]
     128: bd400500     	ldr	s0, [x8, #0x4]
     12c: bd0023e0     	str	s0, [sp, #0x20]
     130: f9402fe8     	ldr	x8, [sp, #0x58]
     134: bd400900     	ldr	s0, [x8, #0x8]
     138: bd001fe0     	str	s0, [sp, #0x1c]
     13c: f9402fe8     	ldr	x8, [sp, #0x58]
     140: bd400d00     	ldr	s0, [x8, #0xc]
     144: bd001be0     	str	s0, [sp, #0x18]
     148: f9402be8     	ldr	x8, [sp, #0x50]
     14c: bd400100     	ldr	s0, [x8]
     150: bd0017e0     	str	s0, [sp, #0x14]
     154: f9402be8     	ldr	x8, [sp, #0x50]
     158: bd400500     	ldr	s0, [x8, #0x4]
     15c: bd0013e0     	str	s0, [sp, #0x10]
     160: f9402be8     	ldr	x8, [sp, #0x50]
     164: bd400900     	ldr	s0, [x8, #0x8]
     168: bd000fe0     	str	s0, [sp, #0xc]
     16c: f9402be8     	ldr	x8, [sp, #0x50]
     170: bd400d00     	ldr	s0, [x8, #0xc]
     174: bd000be0     	str	s0, [sp, #0x8]
     178: bd4047e0     	ldr	s0, [sp, #0x44]
     17c: f94027e8     	ldr	x8, [sp, #0x48]
     180: bd000100     	str	s0, [x8]
     184: bd4037e0     	ldr	s0, [sp, #0x34]
     188: f94027e8     	ldr	x8, [sp, #0x48]
     18c: bd000500     	str	s0, [x8, #0x4]
     190: bd4027e0     	ldr	s0, [sp, #0x24]
     194: f94027e8     	ldr	x8, [sp, #0x48]
     198: bd000900     	str	s0, [x8, #0x8]
     19c: bd4017e0     	ldr	s0, [sp, #0x14]
     1a0: f94027e8     	ldr	x8, [sp, #0x48]
     1a4: bd000d00     	str	s0, [x8, #0xc]
     1a8: bd4043e0     	ldr	s0, [sp, #0x40]
     1ac: f94027e8     	ldr	x8, [sp, #0x48]
     1b0: bd001100     	str	s0, [x8, #0x10]
     1b4: bd4033e0     	ldr	s0, [sp, #0x30]
     1b8: f94027e8     	ldr	x8, [sp, #0x48]
     1bc: bd001500     	str	s0, [x8, #0x14]
     1c0: bd4023e0     	ldr	s0, [sp, #0x20]
     1c4: f94027e8     	ldr	x8, [sp, #0x48]
     1c8: bd001900     	str	s0, [x8, #0x18]
     1cc: bd4013e0     	ldr	s0, [sp, #0x10]
     1d0: f94027e8     	ldr	x8, [sp, #0x48]
     1d4: bd001d00     	str	s0, [x8, #0x1c]
     1d8: bd403fe0     	ldr	s0, [sp, #0x3c]
     1dc: f94027e8     	ldr	x8, [sp, #0x48]
     1e0: bd002100     	str	s0, [x8, #0x20]
     1e4: bd402fe0     	ldr	s0, [sp, #0x2c]
     1e8: f94027e8     	ldr	x8, [sp, #0x48]
     1ec: bd002500     	str	s0, [x8, #0x24]
     1f0: bd401fe0     	ldr	s0, [sp, #0x1c]
     1f4: f94027e8     	ldr	x8, [sp, #0x48]
     1f8: bd002900     	str	s0, [x8, #0x28]
     1fc: bd400fe0     	ldr	s0, [sp, #0xc]
     200: f94027e8     	ldr	x8, [sp, #0x48]
     204: bd002d00     	str	s0, [x8, #0x2c]
     208: bd403be0     	ldr	s0, [sp, #0x38]
     20c: f94027e8     	ldr	x8, [sp, #0x48]
     210: bd003100     	str	s0, [x8, #0x30]
     214: bd402be0     	ldr	s0, [sp, #0x28]
     218: f94027e8     	ldr	x8, [sp, #0x48]
     21c: bd003500     	str	s0, [x8, #0x34]
     220: bd401be0     	ldr	s0, [sp, #0x18]
     224: f94027e8     	ldr	x8, [sp, #0x48]
     228: bd003900     	str	s0, [x8, #0x38]
     22c: bd400be0     	ldr	s0, [sp, #0x8]
     230: f94027e8     	ldr	x8, [sp, #0x48]
     234: bd003d00     	str	s0, [x8, #0x3c]
     238: f94037e8     	ldr	x8, [sp, #0x68]
     23c: 91004108     	add	x8, x8, #0x10
     240: f90037e8     	str	x8, [sp, #0x68]
     244: f94033e8     	ldr	x8, [sp, #0x60]
     248: 91004108     	add	x8, x8, #0x10
     24c: f90033e8     	str	x8, [sp, #0x60]
     250: f9402fe8     	ldr	x8, [sp, #0x58]
     254: 91004108     	add	x8, x8, #0x10
     258: f9002fe8     	str	x8, [sp, #0x58]
     25c: f9402be8     	ldr	x8, [sp, #0x50]
     260: 91004108     	add	x8, x8, #0x10
     264: f9002be8     	str	x8, [sp, #0x50]
     268: f94027e8     	ldr	x8, [sp, #0x48]
     26c: 91010108     	add	x8, x8, #0x40
     270: f90027e8     	str	x8, [sp, #0x48]
     274: f94043e8     	ldr	x8, [sp, #0x80]
     278: f1000508     	subs	x8, x8, #0x1
     27c: f90043e8     	str	x8, [sp, #0x80]
     280: 14000001     	b	0x284 <sgemm_ncopy_4+0x284>
     284: f94043e8     	ldr	x8, [sp, #0x80]
     288: f1000108     	subs	x8, x8, #0x0
     28c: 54fff16c     	b.gt	0xb8 <sgemm_ncopy_4+0xb8>
     290: 14000001     	b	0x294 <sgemm_ncopy_4+0x294>
     294: 14000001     	b	0x298 <sgemm_ncopy_4+0x298>
     298: f94057e8     	ldr	x8, [sp, #0xa8]
     29c: 92400508     	and	x8, x8, #0x3
     2a0: f90043e8     	str	x8, [sp, #0x80]
     2a4: f94043e8     	ldr	x8, [sp, #0x80]
     2a8: f1000108     	subs	x8, x8, #0x0
     2ac: 5400066d     	b.le	0x378 <sgemm_ncopy_4+0x378>
     2b0: 14000001     	b	0x2b4 <sgemm_ncopy_4+0x2b4>
     2b4: 14000001     	b	0x2b8 <sgemm_ncopy_4+0x2b8>
     2b8: f94037e8     	ldr	x8, [sp, #0x68]
     2bc: bd400100     	ldr	s0, [x8]
     2c0: bd0047e0     	str	s0, [sp, #0x44]
     2c4: f94033e8     	ldr	x8, [sp, #0x60]
     2c8: bd400100     	ldr	s0, [x8]
     2cc: bd0037e0     	str	s0, [sp, #0x34]
     2d0: f9402fe8     	ldr	x8, [sp, #0x58]
     2d4: bd400100     	ldr	s0, [x8]
     2d8: bd0027e0     	str	s0, [sp, #0x24]
     2dc: f9402be8     	ldr	x8, [sp, #0x50]
     2e0: bd400100     	ldr	s0, [x8]
     2e4: bd0017e0     	str	s0, [sp, #0x14]
     2e8: bd4047e0     	ldr	s0, [sp, #0x44]
     2ec: f94027e8     	ldr	x8, [sp, #0x48]
     2f0: bd000100     	str	s0, [x8]
     2f4: bd4037e0     	ldr	s0, [sp, #0x34]
     2f8: f94027e8     	ldr	x8, [sp, #0x48]
     2fc: bd000500     	str	s0, [x8, #0x4]
     300: bd4027e0     	ldr	s0, [sp, #0x24]
     304: f94027e8     	ldr	x8, [sp, #0x48]
     308: bd000900     	str	s0, [x8, #0x8]
     30c: bd4017e0     	ldr	s0, [sp, #0x14]
     310: f94027e8     	ldr	x8, [sp, #0x48]
     314: bd000d00     	str	s0, [x8, #0xc]
     318: f94037e8     	ldr	x8, [sp, #0x68]
     31c: 91001108     	add	x8, x8, #0x4
     320: f90037e8     	str	x8, [sp, #0x68]
     324: f94033e8     	ldr	x8, [sp, #0x60]
     328: 91001108     	add	x8, x8, #0x4
     32c: f90033e8     	str	x8, [sp, #0x60]
     330: f9402fe8     	ldr	x8, [sp, #0x58]
     334: 91001108     	add	x8, x8, #0x4
     338: f9002fe8     	str	x8, [sp, #0x58]
     33c: f9402be8     	ldr	x8, [sp, #0x50]
     340: 91001108     	add	x8, x8, #0x4
     344: f9002be8     	str	x8, [sp, #0x50]
     348: f94027e8     	ldr	x8, [sp, #0x48]
     34c: 91004108     	add	x8, x8, #0x10
     350: f90027e8     	str	x8, [sp, #0x48]
     354: f94043e8     	ldr	x8, [sp, #0x80]
     358: f1000508     	subs	x8, x8, #0x1
     35c: f90043e8     	str	x8, [sp, #0x80]
     360: 14000001     	b	0x364 <sgemm_ncopy_4+0x364>
     364: f94043e8     	ldr	x8, [sp, #0x80]
     368: f1000108     	subs	x8, x8, #0x0
     36c: 54fffa6c     	b.gt	0x2b8 <sgemm_ncopy_4+0x2b8>
     370: 14000001     	b	0x374 <sgemm_ncopy_4+0x374>
     374: 14000001     	b	0x378 <sgemm_ncopy_4+0x378>
     378: f9403fe8     	ldr	x8, [sp, #0x78]
     37c: f1000508     	subs	x8, x8, #0x1
     380: f9003fe8     	str	x8, [sp, #0x78]
     384: 14000001     	b	0x388 <sgemm_ncopy_4+0x388>
     388: f9403fe8     	ldr	x8, [sp, #0x78]
     38c: f1000108     	subs	x8, x8, #0x0
     390: 54ffe5cc     	b.gt	0x48 <sgemm_ncopy_4+0x48>
     394: 14000001     	b	0x398 <sgemm_ncopy_4+0x398>
     398: 14000001     	b	0x39c <sgemm_ncopy_4+0x39c>
     39c: f94053e8     	ldr	x8, [sp, #0xa0]
     3a0: 36080fe8     	tbz	w8, #0x1, 0x59c <sgemm_ncopy_4+0x59c>
     3a4: 14000001     	b	0x3a8 <sgemm_ncopy_4+0x3a8>
     3a8: f9403be8     	ldr	x8, [sp, #0x70]
     3ac: f90037e8     	str	x8, [sp, #0x68]
     3b0: f94037e8     	ldr	x8, [sp, #0x68]
     3b4: f9404be9     	ldr	x9, [sp, #0x90]
     3b8: 8b090908     	add	x8, x8, x9, lsl #2
     3bc: f90033e8     	str	x8, [sp, #0x60]
     3c0: f9404be9     	ldr	x9, [sp, #0x90]
     3c4: d2800048     	mov	x8, #0x2                // =2
     3c8: 9b097d09     	mul	x9, x8, x9
     3cc: f9403be8     	ldr	x8, [sp, #0x70]
     3d0: 8b090908     	add	x8, x8, x9, lsl #2
     3d4: f9003be8     	str	x8, [sp, #0x70]
     3d8: f94057e8     	ldr	x8, [sp, #0xa8]
     3dc: 9342fd08     	asr	x8, x8, #2
     3e0: f90043e8     	str	x8, [sp, #0x80]
     3e4: f94043e8     	ldr	x8, [sp, #0x80]
     3e8: f1000108     	subs	x8, x8, #0x0
     3ec: 540008ad     	b.le	0x500 <sgemm_ncopy_4+0x500>
     3f0: 14000001     	b	0x3f4 <sgemm_ncopy_4+0x3f4>
     3f4: 14000001     	b	0x3f8 <sgemm_ncopy_4+0x3f8>
     3f8: f94037e8     	ldr	x8, [sp, #0x68]
     3fc: bd400100     	ldr	s0, [x8]
     400: bd0047e0     	str	s0, [sp, #0x44]
     404: f94037e8     	ldr	x8, [sp, #0x68]
     408: bd400500     	ldr	s0, [x8, #0x4]
     40c: bd0043e0     	str	s0, [sp, #0x40]
     410: f94037e8     	ldr	x8, [sp, #0x68]
     414: bd400900     	ldr	s0, [x8, #0x8]
     418: bd003fe0     	str	s0, [sp, #0x3c]
     41c: f94037e8     	ldr	x8, [sp, #0x68]
     420: bd400d00     	ldr	s0, [x8, #0xc]
     424: bd003be0     	str	s0, [sp, #0x38]
     428: f94033e8     	ldr	x8, [sp, #0x60]
     42c: bd400100     	ldr	s0, [x8]
     430: bd0037e0     	str	s0, [sp, #0x34]
     434: f94033e8     	ldr	x8, [sp, #0x60]
     438: bd400500     	ldr	s0, [x8, #0x4]
     43c: bd0033e0     	str	s0, [sp, #0x30]
     440: f94033e8     	ldr	x8, [sp, #0x60]
     444: bd400900     	ldr	s0, [x8, #0x8]
     448: bd002fe0     	str	s0, [sp, #0x2c]
     44c: f94033e8     	ldr	x8, [sp, #0x60]
     450: bd400d00     	ldr	s0, [x8, #0xc]
     454: bd002be0     	str	s0, [sp, #0x28]
     458: bd4047e0     	ldr	s0, [sp, #0x44]
     45c: f94027e8     	ldr	x8, [sp, #0x48]
     460: bd000100     	str	s0, [x8]
     464: bd4037e0     	ldr	s0, [sp, #0x34]
     468: f94027e8     	ldr	x8, [sp, #0x48]
     46c: bd000500     	str	s0, [x8, #0x4]
     470: bd4043e0     	ldr	s0, [sp, #0x40]
     474: f94027e8     	ldr	x8, [sp, #0x48]
     478: bd000900     	str	s0, [x8, #0x8]
     47c: bd4033e0     	ldr	s0, [sp, #0x30]
     480: f94027e8     	ldr	x8, [sp, #0x48]
     484: bd000d00     	str	s0, [x8, #0xc]
     488: bd403fe0     	ldr	s0, [sp, #0x3c]
     48c: f94027e8     	ldr	x8, [sp, #0x48]
     490: bd001100     	str	s0, [x8, #0x10]
     494: bd402fe0     	ldr	s0, [sp, #0x2c]
     498: f94027e8     	ldr	x8, [sp, #0x48]
     49c: bd001500     	str	s0, [x8, #0x14]
     4a0: bd403be0     	ldr	s0, [sp, #0x38]
     4a4: f94027e8     	ldr	x8, [sp, #0x48]
     4a8: bd001900     	str	s0, [x8, #0x18]
     4ac: bd402be0     	ldr	s0, [sp, #0x28]
     4b0: f94027e8     	ldr	x8, [sp, #0x48]
     4b4: bd001d00     	str	s0, [x8, #0x1c]
     4b8: f94037e8     	ldr	x8, [sp, #0x68]
     4bc: 91004108     	add	x8, x8, #0x10
     4c0: f90037e8     	str	x8, [sp, #0x68]
     4c4: f94033e8     	ldr	x8, [sp, #0x60]
     4c8: 91004108     	add	x8, x8, #0x10
     4cc: f90033e8     	str	x8, [sp, #0x60]
     4d0: f94027e8     	ldr	x8, [sp, #0x48]
     4d4: 91008108     	add	x8, x8, #0x20
     4d8: f90027e8     	str	x8, [sp, #0x48]
     4dc: f94043e8     	ldr	x8, [sp, #0x80]
     4e0: f1000508     	subs	x8, x8, #0x1
     4e4: f90043e8     	str	x8, [sp, #0x80]
     4e8: 14000001     	b	0x4ec <sgemm_ncopy_4+0x4ec>
     4ec: f94043e8     	ldr	x8, [sp, #0x80]
     4f0: f1000108     	subs	x8, x8, #0x0
     4f4: 54fff82c     	b.gt	0x3f8 <sgemm_ncopy_4+0x3f8>
     4f8: 14000001     	b	0x4fc <sgemm_ncopy_4+0x4fc>
     4fc: 14000001     	b	0x500 <sgemm_ncopy_4+0x500>
     500: f94057e8     	ldr	x8, [sp, #0xa8]
     504: 92400508     	and	x8, x8, #0x3
     508: f90043e8     	str	x8, [sp, #0x80]
     50c: f94043e8     	ldr	x8, [sp, #0x80]
     510: f1000108     	subs	x8, x8, #0x0
     514: 5400042d     	b.le	0x598 <sgemm_ncopy_4+0x598>
     518: 14000001     	b	0x51c <sgemm_ncopy_4+0x51c>
     51c: 14000001     	b	0x520 <sgemm_ncopy_4+0x520>
     520: f94037e8     	ldr	x8, [sp, #0x68]
     524: bd400100     	ldr	s0, [x8]
     528: bd0047e0     	str	s0, [sp, #0x44]
     52c: f94033e8     	ldr	x8, [sp, #0x60]
     530: bd400100     	ldr	s0, [x8]
     534: bd0037e0     	str	s0, [sp, #0x34]
     538: bd4047e0     	ldr	s0, [sp, #0x44]
     53c: f94027e8     	ldr	x8, [sp, #0x48]
     540: bd000100     	str	s0, [x8]
     544: bd4037e0     	ldr	s0, [sp, #0x34]
     548: f94027e8     	ldr	x8, [sp, #0x48]
     54c: bd000500     	str	s0, [x8, #0x4]
     550: f94037e8     	ldr	x8, [sp, #0x68]
     554: 91001108     	add	x8, x8, #0x4
     558: f90037e8     	str	x8, [sp, #0x68]
     55c: f94033e8     	ldr	x8, [sp, #0x60]
     560: 91001108     	add	x8, x8, #0x4
     564: f90033e8     	str	x8, [sp, #0x60]
     568: f94027e8     	ldr	x8, [sp, #0x48]
     56c: 91002108     	add	x8, x8, #0x8
     570: f90027e8     	str	x8, [sp, #0x48]
     574: f94043e8     	ldr	x8, [sp, #0x80]
     578: f1000508     	subs	x8, x8, #0x1
     57c: f90043e8     	str	x8, [sp, #0x80]
     580: 14000001     	b	0x584 <sgemm_ncopy_4+0x584>
     584: f94043e8     	ldr	x8, [sp, #0x80]
     588: f1000108     	subs	x8, x8, #0x0
     58c: 54fffcac     	b.gt	0x520 <sgemm_ncopy_4+0x520>
     590: 14000001     	b	0x594 <sgemm_ncopy_4+0x594>
     594: 14000001     	b	0x598 <sgemm_ncopy_4+0x598>
     598: 14000001     	b	0x59c <sgemm_ncopy_4+0x59c>
     59c: f94053e8     	ldr	x8, [sp, #0xa0]
     5a0: 36000a28     	tbz	w8, #0x0, 0x6e4 <sgemm_ncopy_4+0x6e4>
     5a4: 14000001     	b	0x5a8 <sgemm_ncopy_4+0x5a8>
     5a8: f9403be8     	ldr	x8, [sp, #0x70]
     5ac: f90037e8     	str	x8, [sp, #0x68]
     5b0: f94057e8     	ldr	x8, [sp, #0xa8]
     5b4: 9342fd08     	asr	x8, x8, #2
     5b8: f90043e8     	str	x8, [sp, #0x80]
     5bc: f94043e8     	ldr	x8, [sp, #0x80]
     5c0: f1000108     	subs	x8, x8, #0x0
     5c4: 5400054d     	b.le	0x66c <sgemm_ncopy_4+0x66c>
     5c8: 14000001     	b	0x5cc <sgemm_ncopy_4+0x5cc>
     5cc: 14000001     	b	0x5d0 <sgemm_ncopy_4+0x5d0>
     5d0: f94037e8     	ldr	x8, [sp, #0x68]
     5d4: bd400100     	ldr	s0, [x8]
     5d8: bd0047e0     	str	s0, [sp, #0x44]
     5dc: f94037e8     	ldr	x8, [sp, #0x68]
     5e0: bd400500     	ldr	s0, [x8, #0x4]
     5e4: bd0043e0     	str	s0, [sp, #0x40]
     5e8: f94037e8     	ldr	x8, [sp, #0x68]
     5ec: bd400900     	ldr	s0, [x8, #0x8]
     5f0: bd003fe0     	str	s0, [sp, #0x3c]
     5f4: f94037e8     	ldr	x8, [sp, #0x68]
     5f8: bd400d00     	ldr	s0, [x8, #0xc]
     5fc: bd003be0     	str	s0, [sp, #0x38]
     600: bd4047e0     	ldr	s0, [sp, #0x44]
     604: f94027e8     	ldr	x8, [sp, #0x48]
     608: bd000100     	str	s0, [x8]
     60c: bd4043e0     	ldr	s0, [sp, #0x40]
     610: f94027e8     	ldr	x8, [sp, #0x48]
     614: bd000500     	str	s0, [x8, #0x4]
     618: bd403fe0     	ldr	s0, [sp, #0x3c]
     61c: f94027e8     	ldr	x8, [sp, #0x48]
     620: bd000900     	str	s0, [x8, #0x8]
     624: bd403be0     	ldr	s0, [sp, #0x38]
     628: f94027e8     	ldr	x8, [sp, #0x48]
     62c: bd000d00     	str	s0, [x8, #0xc]
     630: f94037e8     	ldr	x8, [sp, #0x68]
     634: 91004108     	add	x8, x8, #0x10
     638: f90037e8     	str	x8, [sp, #0x68]
     63c: f94027e8     	ldr	x8, [sp, #0x48]
     640: 91004108     	add	x8, x8, #0x10
     644: f90027e8     	str	x8, [sp, #0x48]
     648: f94043e8     	ldr	x8, [sp, #0x80]
     64c: f1000508     	subs	x8, x8, #0x1
     650: f90043e8     	str	x8, [sp, #0x80]
     654: 14000001     	b	0x658 <sgemm_ncopy_4+0x658>
     658: f94043e8     	ldr	x8, [sp, #0x80]
     65c: f1000108     	subs	x8, x8, #0x0
     660: 54fffb8c     	b.gt	0x5d0 <sgemm_ncopy_4+0x5d0>
     664: 14000001     	b	0x668 <sgemm_ncopy_4+0x668>
     668: 14000001     	b	0x66c <sgemm_ncopy_4+0x66c>
     66c: f94057e8     	ldr	x8, [sp, #0xa8]
     670: 92400508     	and	x8, x8, #0x3
     674: f90043e8     	str	x8, [sp, #0x80]
     678: f94043e8     	ldr	x8, [sp, #0x80]
     67c: f1000108     	subs	x8, x8, #0x0
     680: 5400030d     	b.le	0x6e0 <sgemm_ncopy_4+0x6e0>
     684: 14000001     	b	0x688 <sgemm_ncopy_4+0x688>
     688: 14000001     	b	0x68c <sgemm_ncopy_4+0x68c>
     68c: f94037e8     	ldr	x8, [sp, #0x68]
     690: bd400100     	ldr	s0, [x8]
     694: bd0047e0     	str	s0, [sp, #0x44]
     698: bd4047e0     	ldr	s0, [sp, #0x44]
     69c: f94027e8     	ldr	x8, [sp, #0x48]
     6a0: bd000100     	str	s0, [x8]
     6a4: f94037e8     	ldr	x8, [sp, #0x68]
     6a8: 91001108     	add	x8, x8, #0x4
     6ac: f90037e8     	str	x8, [sp, #0x68]
     6b0: f94027e8     	ldr	x8, [sp, #0x48]
     6b4: 91001108     	add	x8, x8, #0x4
     6b8: f90027e8     	str	x8, [sp, #0x48]
     6bc: f94043e8     	ldr	x8, [sp, #0x80]
     6c0: f1000508     	subs	x8, x8, #0x1
     6c4: f90043e8     	str	x8, [sp, #0x80]
     6c8: 14000001     	b	0x6cc <sgemm_ncopy_4+0x6cc>
     6cc: f94043e8     	ldr	x8, [sp, #0x80]
     6d0: f1000108     	subs	x8, x8, #0x0
     6d4: 54fffdcc     	b.gt	0x68c <sgemm_ncopy_4+0x68c>
     6d8: 14000001     	b	0x6dc <sgemm_ncopy_4+0x6dc>
     6dc: 14000001     	b	0x6e0 <sgemm_ncopy_4+0x6e0>
     6e0: 14000001     	b	0x6e4 <sgemm_ncopy_4+0x6e4>
     6e4: 2a1f03e0     	mov	w0, wzr
     6e8: 9102c3ff     	add	sp, sp, #0xb0
     6ec: d65f03c0     	ret
