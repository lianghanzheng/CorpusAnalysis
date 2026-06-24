
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_goto>:
       0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
       4: f9000bfc     	str	x28, [sp, #0x10]
       8: 910003fd     	mov	x29, sp
       c: d14043ff     	sub	sp, sp, #0x10, lsl #12  // =0x10000
      10: d102c3ff     	sub	sp, sp, #0xb0
      14: d10113a9     	sub	x9, x29, #0x44
      18: f9000fe9     	str	x9, [sp, #0x18]
      1c: b94023a8     	ldr	w8, [x29, #0x20]
      20: b9004120     	str	w0, [x9, #0x40]
      24: b9003d21     	str	w1, [x9, #0x3c]
      28: b9003922     	str	w2, [x9, #0x38]
      2c: bd003520     	str	s0, [x9, #0x34]
      30: bd003121     	str	s1, [x9, #0x30]
      34: f8024123     	stur	x3, [x9, #0x24]
      38: b9002124     	str	w4, [x9, #0x20]
      3c: f8014125     	stur	x5, [x9, #0x14]
      40: b9001126     	str	w6, [x9, #0x10]
      44: f8004127     	stur	x7, [x9, #0x4]
      48: b9000128     	str	w8, [x9]
      4c: b9006bff     	str	wzr, [sp, #0x68]
      50: 14000001     	b	0x54 <sgemm_full_blocked_goto+0x54>
      54: f9400fe9     	ldr	x9, [sp, #0x18]
      58: b9406be8     	ldr	w8, [sp, #0x68]
      5c: b9404129     	ldr	w9, [x9, #0x40]
      60: 6b090108     	subs	w8, w8, w9
      64: 540003ea     	b.ge	0xe0 <sgemm_full_blocked_goto+0xe0>
      68: 14000001     	b	0x6c <sgemm_full_blocked_goto+0x6c>
      6c: b90067ff     	str	wzr, [sp, #0x64]
      70: 14000001     	b	0x74 <sgemm_full_blocked_goto+0x74>
      74: f9400fe9     	ldr	x9, [sp, #0x18]
      78: b94067e8     	ldr	w8, [sp, #0x64]
      7c: b9403d29     	ldr	w9, [x9, #0x3c]
      80: 6b090108     	subs	w8, w8, w9
      84: 5400024a     	b.ge	0xcc <sgemm_full_blocked_goto+0xcc>
      88: 14000001     	b	0x8c <sgemm_full_blocked_goto+0x8c>
      8c: f9400fea     	ldr	x10, [sp, #0x18]
      90: bd403141     	ldr	s1, [x10, #0x30]
      94: f8424148     	ldur	x8, [x10, #0x24]
      98: b9406be9     	ldr	w9, [sp, #0x68]
      9c: b940214a     	ldr	w10, [x10, #0x20]
      a0: 1b0a7d29     	mul	w9, w9, w10
      a4: b94067ea     	ldr	w10, [sp, #0x64]
      a8: 0b0a0129     	add	w9, w9, w10
      ac: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      b0: 1e210800     	fmul	s0, s0, s1
      b4: bc29d900     	str	s0, [x8, w9, sxtw #2]
      b8: 14000001     	b	0xbc <sgemm_full_blocked_goto+0xbc>
      bc: b94067e8     	ldr	w8, [sp, #0x64]
      c0: 11000508     	add	w8, w8, #0x1
      c4: b90067e8     	str	w8, [sp, #0x64]
      c8: 17ffffeb     	b	0x74 <sgemm_full_blocked_goto+0x74>
      cc: 14000001     	b	0xd0 <sgemm_full_blocked_goto+0xd0>
      d0: b9406be8     	ldr	w8, [sp, #0x68]
      d4: 11000508     	add	w8, w8, #0x1
      d8: b9006be8     	str	w8, [sp, #0x68]
      dc: 17ffffde     	b	0x54 <sgemm_full_blocked_goto+0x54>
      e0: b90063ff     	str	wzr, [sp, #0x60]
      e4: 14000001     	b	0xe8 <sgemm_full_blocked_goto+0xe8>
      e8: f9400fe9     	ldr	x9, [sp, #0x18]
      ec: b94063e8     	ldr	w8, [sp, #0x60]
      f0: b9403d29     	ldr	w9, [x9, #0x3c]
      f4: 6b090108     	subs	w8, w8, w9
      f8: 540017ca     	b.ge	0x3f0 <sgemm_full_blocked_goto+0x3f0>
      fc: 14000001     	b	0x100 <sgemm_full_blocked_goto+0x100>
     100: f9400fe9     	ldr	x9, [sp, #0x18]
     104: b94063e8     	ldr	w8, [sp, #0x60]
     108: 11010108     	add	w8, w8, #0x40
     10c: b9403d29     	ldr	w9, [x9, #0x3c]
     110: 6b090108     	subs	w8, w8, w9
     114: 540000ac     	b.gt	0x128 <sgemm_full_blocked_goto+0x128>
     118: 14000001     	b	0x11c <sgemm_full_blocked_goto+0x11c>
     11c: 52800808     	mov	w8, #0x40               // =64
     120: b90017e8     	str	w8, [sp, #0x14]
     124: 14000007     	b	0x140 <sgemm_full_blocked_goto+0x140>
     128: f9400fe8     	ldr	x8, [sp, #0x18]
     12c: b9403d08     	ldr	w8, [x8, #0x3c]
     130: b94063e9     	ldr	w9, [sp, #0x60]
     134: 6b090108     	subs	w8, w8, w9
     138: b90017e8     	str	w8, [sp, #0x14]
     13c: 14000001     	b	0x140 <sgemm_full_blocked_goto+0x140>
     140: b94017e8     	ldr	w8, [sp, #0x14]
     144: b9005fe8     	str	w8, [sp, #0x5c]
     148: b9005bff     	str	wzr, [sp, #0x58]
     14c: 14000001     	b	0x150 <sgemm_full_blocked_goto+0x150>
     150: f9400fe9     	ldr	x9, [sp, #0x18]
     154: b9405be8     	ldr	w8, [sp, #0x58]
     158: b9403929     	ldr	w9, [x9, #0x38]
     15c: 6b090108     	subs	w8, w8, w9
     160: 540013ea     	b.ge	0x3dc <sgemm_full_blocked_goto+0x3dc>
     164: 14000001     	b	0x168 <sgemm_full_blocked_goto+0x168>
     168: f9400fe9     	ldr	x9, [sp, #0x18]
     16c: b9405be8     	ldr	w8, [sp, #0x58]
     170: 11020108     	add	w8, w8, #0x80
     174: b9403929     	ldr	w9, [x9, #0x38]
     178: 6b090108     	subs	w8, w8, w9
     17c: 540000ac     	b.gt	0x190 <sgemm_full_blocked_goto+0x190>
     180: 14000001     	b	0x184 <sgemm_full_blocked_goto+0x184>
     184: 52801008     	mov	w8, #0x80               // =128
     188: b90013e8     	str	w8, [sp, #0x10]
     18c: 14000007     	b	0x1a8 <sgemm_full_blocked_goto+0x1a8>
     190: f9400fe8     	ldr	x8, [sp, #0x18]
     194: b9403908     	ldr	w8, [x8, #0x38]
     198: b9405be9     	ldr	w9, [sp, #0x58]
     19c: 6b090108     	subs	w8, w8, w9
     1a0: b90013e8     	str	w8, [sp, #0x10]
     1a4: 14000001     	b	0x1a8 <sgemm_full_blocked_goto+0x1a8>
     1a8: f9400fe8     	ldr	x8, [sp, #0x18]
     1ac: b94013e9     	ldr	w9, [sp, #0x10]
     1b0: b90057e9     	str	w9, [sp, #0x54]
     1b4: b94057e0     	ldr	w0, [sp, #0x54]
     1b8: b9405fe1     	ldr	w1, [sp, #0x5c]
     1bc: f8404109     	ldur	x9, [x8, #0x4]
     1c0: b9405bea     	ldr	w10, [sp, #0x58]
     1c4: b940010b     	ldr	w11, [x8]
     1c8: 1b0b7d4a     	mul	w10, w10, w11
     1cc: b94063eb     	ldr	w11, [sp, #0x60]
     1d0: 0b0b014a     	add	w10, w10, w11
     1d4: 8b2ac922     	add	x2, x9, w10, sxtw #2
     1d8: b9400103     	ldr	w3, [x8]
     1dc: 9101b3e4     	add	x4, sp, #0x6c
     1e0: 94000089     	bl	0x404 <pack_b>
     1e4: b90053ff     	str	wzr, [sp, #0x50]
     1e8: 14000001     	b	0x1ec <sgemm_full_blocked_goto+0x1ec>
     1ec: f9400fe9     	ldr	x9, [sp, #0x18]
     1f0: b94053e8     	ldr	w8, [sp, #0x50]
     1f4: b9404129     	ldr	w9, [x9, #0x40]
     1f8: 6b090108     	subs	w8, w8, w9
     1fc: 54000e6a     	b.ge	0x3c8 <sgemm_full_blocked_goto+0x3c8>
     200: 14000001     	b	0x204 <sgemm_full_blocked_goto+0x204>
     204: f9400fe9     	ldr	x9, [sp, #0x18]
     208: b94053e8     	ldr	w8, [sp, #0x50]
     20c: 11010108     	add	w8, w8, #0x40
     210: b9404129     	ldr	w9, [x9, #0x40]
     214: 6b090108     	subs	w8, w8, w9
     218: 540000ac     	b.gt	0x22c <sgemm_full_blocked_goto+0x22c>
     21c: 14000001     	b	0x220 <sgemm_full_blocked_goto+0x220>
     220: 52800808     	mov	w8, #0x40               // =64
     224: b9000fe8     	str	w8, [sp, #0xc]
     228: 14000007     	b	0x244 <sgemm_full_blocked_goto+0x244>
     22c: f9400fe8     	ldr	x8, [sp, #0x18]
     230: b9404108     	ldr	w8, [x8, #0x40]
     234: b94053e9     	ldr	w9, [sp, #0x50]
     238: 6b090108     	subs	w8, w8, w9
     23c: b9000fe8     	str	w8, [sp, #0xc]
     240: 14000001     	b	0x244 <sgemm_full_blocked_goto+0x244>
     244: f9400fe8     	ldr	x8, [sp, #0x18]
     248: b9400fe9     	ldr	w9, [sp, #0xc]
     24c: b9004fe9     	str	w9, [sp, #0x4c]
     250: b9404fe0     	ldr	w0, [sp, #0x4c]
     254: b94057e1     	ldr	w1, [sp, #0x54]
     258: f8414109     	ldur	x9, [x8, #0x14]
     25c: b94053ea     	ldr	w10, [sp, #0x50]
     260: b940110b     	ldr	w11, [x8, #0x10]
     264: 1b0b7d4a     	mul	w10, w10, w11
     268: b9405beb     	ldr	w11, [sp, #0x58]
     26c: 0b0b014a     	add	w10, w10, w11
     270: 8b2ac922     	add	x2, x9, w10, sxtw #2
     274: b9401103     	ldr	w3, [x8, #0x10]
     278: 914023e4     	add	x4, sp, #0x8, lsl #12   // =0x8000
     27c: 9101b084     	add	x4, x4, #0x6c
     280: 9400008f     	bl	0x4bc <pack_a>
     284: b9004bff     	str	wzr, [sp, #0x48]
     288: 14000001     	b	0x28c <sgemm_full_blocked_goto+0x28c>
     28c: b9404be8     	ldr	w8, [sp, #0x48]
     290: b94057e9     	ldr	w9, [sp, #0x54]
     294: 6b090108     	subs	w8, w8, w9
     298: 540008ea     	b.ge	0x3b4 <sgemm_full_blocked_goto+0x3b4>
     29c: 14000001     	b	0x2a0 <sgemm_full_blocked_goto+0x2a0>
     2a0: b9404be8     	ldr	w8, [sp, #0x48]
     2a4: b9405fe9     	ldr	w9, [sp, #0x5c]
     2a8: 1b097d09     	mul	w9, w8, w9
     2ac: 9101b3e8     	add	x8, sp, #0x6c
     2b0: 8b29c908     	add	x8, x8, w9, sxtw #2
     2b4: f90023e8     	str	x8, [sp, #0x40]
     2b8: b9404be8     	ldr	w8, [sp, #0x48]
     2bc: b9404fe9     	ldr	w9, [sp, #0x4c]
     2c0: 1b097d09     	mul	w9, w8, w9
     2c4: 914023e8     	add	x8, sp, #0x8, lsl #12   // =0x8000
     2c8: 9101b108     	add	x8, x8, #0x6c
     2cc: 8b29c908     	add	x8, x8, w9, sxtw #2
     2d0: f9001fe8     	str	x8, [sp, #0x38]
     2d4: b90037ff     	str	wzr, [sp, #0x34]
     2d8: 14000001     	b	0x2dc <sgemm_full_blocked_goto+0x2dc>
     2dc: b94037e8     	ldr	w8, [sp, #0x34]
     2e0: b9404fe9     	ldr	w9, [sp, #0x4c]
     2e4: 6b090108     	subs	w8, w8, w9
     2e8: 540005ca     	b.ge	0x3a0 <sgemm_full_blocked_goto+0x3a0>
     2ec: 14000001     	b	0x2f0 <sgemm_full_blocked_goto+0x2f0>
     2f0: f9400fea     	ldr	x10, [sp, #0x18]
     2f4: f9401fe8     	ldr	x8, [sp, #0x38]
     2f8: b98037e9     	ldrsw	x9, [sp, #0x34]
     2fc: bc697900     	ldr	s0, [x8, x9, lsl #2]
     300: bd0033e0     	str	s0, [sp, #0x30]
     304: f8424148     	ldur	x8, [x10, #0x24]
     308: b94053e9     	ldr	w9, [sp, #0x50]
     30c: b94037eb     	ldr	w11, [sp, #0x34]
     310: 0b0b0129     	add	w9, w9, w11
     314: b940214a     	ldr	w10, [x10, #0x20]
     318: 1b0a7d29     	mul	w9, w9, w10
     31c: b94063ea     	ldr	w10, [sp, #0x60]
     320: 0b0a0129     	add	w9, w9, w10
     324: 8b29c908     	add	x8, x8, w9, sxtw #2
     328: f90017e8     	str	x8, [sp, #0x28]
     32c: b90027ff     	str	wzr, [sp, #0x24]
     330: 14000001     	b	0x334 <sgemm_full_blocked_goto+0x334>
     334: b94027e8     	ldr	w8, [sp, #0x24]
     338: b9405fe9     	ldr	w9, [sp, #0x5c]
     33c: 6b090108     	subs	w8, w8, w9
     340: 5400026a     	b.ge	0x38c <sgemm_full_blocked_goto+0x38c>
     344: 14000001     	b	0x348 <sgemm_full_blocked_goto+0x348>
     348: f9400fe8     	ldr	x8, [sp, #0x18]
     34c: bd403500     	ldr	s0, [x8, #0x34]
     350: bd4033e1     	ldr	s1, [sp, #0x30]
     354: 1e210800     	fmul	s0, s0, s1
     358: f94023e8     	ldr	x8, [sp, #0x40]
     35c: b98027e9     	ldrsw	x9, [sp, #0x24]
     360: bc697901     	ldr	s1, [x8, x9, lsl #2]
     364: f94017e8     	ldr	x8, [sp, #0x28]
     368: b98027e9     	ldrsw	x9, [sp, #0x24]
     36c: bc697902     	ldr	s2, [x8, x9, lsl #2]
     370: 1f010800     	fmadd	s0, s0, s1, s2
     374: bc297900     	str	s0, [x8, x9, lsl #2]
     378: 14000001     	b	0x37c <sgemm_full_blocked_goto+0x37c>
     37c: b94027e8     	ldr	w8, [sp, #0x24]
     380: 11000508     	add	w8, w8, #0x1
     384: b90027e8     	str	w8, [sp, #0x24]
     388: 17ffffeb     	b	0x334 <sgemm_full_blocked_goto+0x334>
     38c: 14000001     	b	0x390 <sgemm_full_blocked_goto+0x390>
     390: b94037e8     	ldr	w8, [sp, #0x34]
     394: 11000508     	add	w8, w8, #0x1
     398: b90037e8     	str	w8, [sp, #0x34]
     39c: 17ffffd0     	b	0x2dc <sgemm_full_blocked_goto+0x2dc>
     3a0: 14000001     	b	0x3a4 <sgemm_full_blocked_goto+0x3a4>
     3a4: b9404be8     	ldr	w8, [sp, #0x48]
     3a8: 11000508     	add	w8, w8, #0x1
     3ac: b9004be8     	str	w8, [sp, #0x48]
     3b0: 17ffffb7     	b	0x28c <sgemm_full_blocked_goto+0x28c>
     3b4: 14000001     	b	0x3b8 <sgemm_full_blocked_goto+0x3b8>
     3b8: b94053e8     	ldr	w8, [sp, #0x50]
     3bc: 11010108     	add	w8, w8, #0x40
     3c0: b90053e8     	str	w8, [sp, #0x50]
     3c4: 17ffff8a     	b	0x1ec <sgemm_full_blocked_goto+0x1ec>
     3c8: 14000001     	b	0x3cc <sgemm_full_blocked_goto+0x3cc>
     3cc: b9405be8     	ldr	w8, [sp, #0x58]
     3d0: 11020108     	add	w8, w8, #0x80
     3d4: b9005be8     	str	w8, [sp, #0x58]
     3d8: 17ffff5e     	b	0x150 <sgemm_full_blocked_goto+0x150>
     3dc: 14000001     	b	0x3e0 <sgemm_full_blocked_goto+0x3e0>
     3e0: b94063e8     	ldr	w8, [sp, #0x60]
     3e4: 11010108     	add	w8, w8, #0x40
     3e8: b90063e8     	str	w8, [sp, #0x60]
     3ec: 17ffff3f     	b	0xe8 <sgemm_full_blocked_goto+0xe8>
     3f0: 914043ff     	add	sp, sp, #0x10, lsl #12  // =0x10000
     3f4: 9102c3ff     	add	sp, sp, #0xb0
     3f8: f9400bfc     	ldr	x28, [sp, #0x10]
     3fc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
     400: d65f03c0     	ret

0000000000000404 <pack_b>:
     404: d100c3ff     	sub	sp, sp, #0x30
     408: b9002fe0     	str	w0, [sp, #0x2c]
     40c: b9002be1     	str	w1, [sp, #0x28]
     410: f90013e2     	str	x2, [sp, #0x20]
     414: b9001fe3     	str	w3, [sp, #0x1c]
     418: f9000be4     	str	x4, [sp, #0x10]
     41c: b9000fff     	str	wzr, [sp, #0xc]
     420: 14000001     	b	0x424 <pack_b+0x20>
     424: b9400fe8     	ldr	w8, [sp, #0xc]
     428: b9402fe9     	ldr	w9, [sp, #0x2c]
     42c: 6b090108     	subs	w8, w8, w9
     430: 5400042a     	b.ge	0x4b4 <pack_b+0xb0>
     434: 14000001     	b	0x438 <pack_b+0x34>
     438: b9000bff     	str	wzr, [sp, #0x8]
     43c: 14000001     	b	0x440 <pack_b+0x3c>
     440: b9400be8     	ldr	w8, [sp, #0x8]
     444: b9402be9     	ldr	w9, [sp, #0x28]
     448: 6b090108     	subs	w8, w8, w9
     44c: 540002aa     	b.ge	0x4a0 <pack_b+0x9c>
     450: 14000001     	b	0x454 <pack_b+0x50>
     454: f94013e8     	ldr	x8, [sp, #0x20]
     458: b9400fe9     	ldr	w9, [sp, #0xc]
     45c: b9401fea     	ldr	w10, [sp, #0x1c]
     460: 1b0a7d29     	mul	w9, w9, w10
     464: b9400bea     	ldr	w10, [sp, #0x8]
     468: 0b0a0129     	add	w9, w9, w10
     46c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     470: f9400be8     	ldr	x8, [sp, #0x10]
     474: b9400fe9     	ldr	w9, [sp, #0xc]
     478: b9402bea     	ldr	w10, [sp, #0x28]
     47c: 1b0a7d29     	mul	w9, w9, w10
     480: b9400bea     	ldr	w10, [sp, #0x8]
     484: 0b0a0129     	add	w9, w9, w10
     488: bc29d900     	str	s0, [x8, w9, sxtw #2]
     48c: 14000001     	b	0x490 <pack_b+0x8c>
     490: b9400be8     	ldr	w8, [sp, #0x8]
     494: 11000508     	add	w8, w8, #0x1
     498: b9000be8     	str	w8, [sp, #0x8]
     49c: 17ffffe9     	b	0x440 <pack_b+0x3c>
     4a0: 14000001     	b	0x4a4 <pack_b+0xa0>
     4a4: b9400fe8     	ldr	w8, [sp, #0xc]
     4a8: 11000508     	add	w8, w8, #0x1
     4ac: b9000fe8     	str	w8, [sp, #0xc]
     4b0: 17ffffdd     	b	0x424 <pack_b+0x20>
     4b4: 9100c3ff     	add	sp, sp, #0x30
     4b8: d65f03c0     	ret

00000000000004bc <pack_a>:
     4bc: d100c3ff     	sub	sp, sp, #0x30
     4c0: b9002fe0     	str	w0, [sp, #0x2c]
     4c4: b9002be1     	str	w1, [sp, #0x28]
     4c8: f90013e2     	str	x2, [sp, #0x20]
     4cc: b9001fe3     	str	w3, [sp, #0x1c]
     4d0: f9000be4     	str	x4, [sp, #0x10]
     4d4: b9000fff     	str	wzr, [sp, #0xc]
     4d8: 14000001     	b	0x4dc <pack_a+0x20>
     4dc: b9400fe8     	ldr	w8, [sp, #0xc]
     4e0: b9402be9     	ldr	w9, [sp, #0x28]
     4e4: 6b090108     	subs	w8, w8, w9
     4e8: 5400042a     	b.ge	0x56c <pack_a+0xb0>
     4ec: 14000001     	b	0x4f0 <pack_a+0x34>
     4f0: b9000bff     	str	wzr, [sp, #0x8]
     4f4: 14000001     	b	0x4f8 <pack_a+0x3c>
     4f8: b9400be8     	ldr	w8, [sp, #0x8]
     4fc: b9402fe9     	ldr	w9, [sp, #0x2c]
     500: 6b090108     	subs	w8, w8, w9
     504: 540002aa     	b.ge	0x558 <pack_a+0x9c>
     508: 14000001     	b	0x50c <pack_a+0x50>
     50c: f94013e8     	ldr	x8, [sp, #0x20]
     510: b9400be9     	ldr	w9, [sp, #0x8]
     514: b9401fea     	ldr	w10, [sp, #0x1c]
     518: 1b0a7d29     	mul	w9, w9, w10
     51c: b9400fea     	ldr	w10, [sp, #0xc]
     520: 0b0a0129     	add	w9, w9, w10
     524: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     528: f9400be8     	ldr	x8, [sp, #0x10]
     52c: b9400fe9     	ldr	w9, [sp, #0xc]
     530: b9402fea     	ldr	w10, [sp, #0x2c]
     534: 1b0a7d29     	mul	w9, w9, w10
     538: b9400bea     	ldr	w10, [sp, #0x8]
     53c: 0b0a0129     	add	w9, w9, w10
     540: bc29d900     	str	s0, [x8, w9, sxtw #2]
     544: 14000001     	b	0x548 <pack_a+0x8c>
     548: b9400be8     	ldr	w8, [sp, #0x8]
     54c: 11000508     	add	w8, w8, #0x1
     550: b9000be8     	str	w8, [sp, #0x8]
     554: 17ffffe9     	b	0x4f8 <pack_a+0x3c>
     558: 14000001     	b	0x55c <pack_a+0xa0>
     55c: b9400fe8     	ldr	w8, [sp, #0xc]
     560: 11000508     	add	w8, w8, #0x1
     564: b9000fe8     	str	w8, [sp, #0xc]
     568: 17ffffdd     	b	0x4dc <pack_a+0x20>
     56c: 9100c3ff     	add	sp, sp, #0x30
     570: d65f03c0     	ret
