
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_restrict>:
       0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
       4: 910003fd     	mov	x29, sp
       8: d10183ff     	sub	sp, sp, #0x60
       c: b81fc3a0     	stur	w0, [x29, #-0x4]
      10: b81f83a1     	stur	w1, [x29, #-0x8]
      14: b81f43a2     	stur	w2, [x29, #-0xc]
      18: f81e83a3     	stur	x3, [x29, #-0x18]
      1c: f81e03a4     	stur	x4, [x29, #-0x20]
      20: f81d83a5     	stur	x5, [x29, #-0x28]
      24: b85f43a9     	ldur	w9, [x29, #-0xc]
      28: 52800108     	mov	w8, #0x8                // =8
      2c: 1b097d09     	mul	w9, w8, w9
      30: 2a0903e9     	mov	w9, w9
      34: 910003ea     	mov	x10, sp
      38: f81d03aa     	stur	x10, [x29, #-0x30]
      3c: d37ef52a     	lsl	x10, x9, #2
      40: 91003d4a     	add	x10, x10, #0xf
      44: 927ced4b     	and	x11, x10, #0xfffffffffffffff0
      48: 910003ea     	mov	x10, sp
      4c: eb0b0140     	subs	x0, x10, x11
      50: 9100001f     	mov	sp, x0
      54: f81c83a9     	stur	x9, [x29, #-0x38]
      58: b85f43a9     	ldur	w9, [x29, #-0xc]
      5c: 1b097d08     	mul	w8, w8, w9
      60: 2a0803e8     	mov	w8, w8
      64: d37ef509     	lsl	x9, x8, #2
      68: 91003d29     	add	x9, x9, #0xf
      6c: 927ced2a     	and	x10, x9, #0xfffffffffffffff0
      70: 910003e9     	mov	x9, sp
      74: eb0a0120     	subs	x0, x9, x10
      78: 9100001f     	mov	sp, x0
      7c: f81c03a8     	stur	x8, [x29, #-0x40]
      80: b81bc3bf     	stur	wzr, [x29, #-0x44]
      84: 14000001     	b	0x88 <sgemm_full_blocked_8x8_restrict+0x88>
      88: b85bc3a8     	ldur	w8, [x29, #-0x44]
      8c: b85fc3a9     	ldur	w9, [x29, #-0x4]
      90: 6b090108     	subs	w8, w8, w9
      94: 540009aa     	b.ge	0x1c8 <sgemm_full_blocked_8x8_restrict+0x1c8>
      98: 14000001     	b	0x9c <sgemm_full_blocked_8x8_restrict+0x9c>
      9c: b85fc3a8     	ldur	w8, [x29, #-0x4]
      a0: b85bc3a9     	ldur	w9, [x29, #-0x44]
      a4: 6b090108     	subs	w8, w8, w9
      a8: 71002108     	subs	w8, w8, #0x8
      ac: 540000ea     	b.ge	0xc8 <sgemm_full_blocked_8x8_restrict+0xc8>
      b0: 14000001     	b	0xb4 <sgemm_full_blocked_8x8_restrict+0xb4>
      b4: b85fc3a8     	ldur	w8, [x29, #-0x4]
      b8: b85bc3a9     	ldur	w9, [x29, #-0x44]
      bc: 6b090108     	subs	w8, w8, w9
      c0: b81ac3a8     	stur	w8, [x29, #-0x54]
      c4: 14000004     	b	0xd4 <sgemm_full_blocked_8x8_restrict+0xd4>
      c8: 52800108     	mov	w8, #0x8                // =8
      cc: b81ac3a8     	stur	w8, [x29, #-0x54]
      d0: 14000001     	b	0xd4 <sgemm_full_blocked_8x8_restrict+0xd4>
      d4: b85ac3a8     	ldur	w8, [x29, #-0x54]
      d8: b81b83a8     	stur	w8, [x29, #-0x48]
      dc: b81b43bf     	stur	wzr, [x29, #-0x4c]
      e0: 14000001     	b	0xe4 <sgemm_full_blocked_8x8_restrict+0xe4>
      e4: b85b43a8     	ldur	w8, [x29, #-0x4c]
      e8: b85f83a9     	ldur	w9, [x29, #-0x8]
      ec: 6b090108     	subs	w8, w8, w9
      f0: 5400062a     	b.ge	0x1b4 <sgemm_full_blocked_8x8_restrict+0x1b4>
      f4: 14000001     	b	0xf8 <sgemm_full_blocked_8x8_restrict+0xf8>
      f8: b85f83a8     	ldur	w8, [x29, #-0x8]
      fc: b85b43a9     	ldur	w9, [x29, #-0x4c]
     100: 6b090108     	subs	w8, w8, w9
     104: 71002108     	subs	w8, w8, #0x8
     108: 540000ea     	b.ge	0x124 <sgemm_full_blocked_8x8_restrict+0x124>
     10c: 14000001     	b	0x110 <sgemm_full_blocked_8x8_restrict+0x110>
     110: b85f83a8     	ldur	w8, [x29, #-0x8]
     114: b85b43a9     	ldur	w9, [x29, #-0x4c]
     118: 6b090108     	subs	w8, w8, w9
     11c: b81a83a8     	stur	w8, [x29, #-0x58]
     120: 14000004     	b	0x130 <sgemm_full_blocked_8x8_restrict+0x130>
     124: 52800108     	mov	w8, #0x8                // =8
     128: b81a83a8     	stur	w8, [x29, #-0x58]
     12c: 14000001     	b	0x130 <sgemm_full_blocked_8x8_restrict+0x130>
     130: b85a83a8     	ldur	w8, [x29, #-0x58]
     134: b81b03a8     	stur	w8, [x29, #-0x50]
     138: b85b83a8     	ldur	w8, [x29, #-0x48]
     13c: 71002108     	subs	w8, w8, #0x8
     140: 54000301     	b.ne	0x1a0 <sgemm_full_blocked_8x8_restrict+0x1a0>
     144: 14000001     	b	0x148 <sgemm_full_blocked_8x8_restrict+0x148>
     148: b85b03a8     	ldur	w8, [x29, #-0x50]
     14c: 71002108     	subs	w8, w8, #0x8
     150: 54000281     	b.ne	0x1a0 <sgemm_full_blocked_8x8_restrict+0x1a0>
     154: 14000001     	b	0x158 <sgemm_full_blocked_8x8_restrict+0x158>
     158: b85f43a0     	ldur	w0, [x29, #-0xc]
     15c: f85e83a8     	ldur	x8, [x29, #-0x18]
     160: b85bc3a9     	ldur	w9, [x29, #-0x44]
     164: b85f43aa     	ldur	w10, [x29, #-0xc]
     168: 1b0a7d29     	mul	w9, w9, w10
     16c: 8b29c901     	add	x1, x8, w9, sxtw #2
     170: f85e03a8     	ldur	x8, [x29, #-0x20]
     174: b89b43a9     	ldursw	x9, [x29, #-0x4c]
     178: 8b090902     	add	x2, x8, x9, lsl #2
     17c: f85d83a8     	ldur	x8, [x29, #-0x28]
     180: b85bc3a9     	ldur	w9, [x29, #-0x44]
     184: b85f83aa     	ldur	w10, [x29, #-0x8]
     188: 1b0a7d29     	mul	w9, w9, w10
     18c: b85b43aa     	ldur	w10, [x29, #-0x4c]
     190: 0b0a0129     	add	w9, w9, w10
     194: 8b29c903     	add	x3, x8, w9, sxtw #2
     198: 94000011     	bl	0x1dc <sgemm_micro_8x8_varK>
     19c: 14000001     	b	0x1a0 <sgemm_full_blocked_8x8_restrict+0x1a0>
     1a0: 14000001     	b	0x1a4 <sgemm_full_blocked_8x8_restrict+0x1a4>
     1a4: b85b43a8     	ldur	w8, [x29, #-0x4c]
     1a8: 11002108     	add	w8, w8, #0x8
     1ac: b81b43a8     	stur	w8, [x29, #-0x4c]
     1b0: 17ffffcd     	b	0xe4 <sgemm_full_blocked_8x8_restrict+0xe4>
     1b4: 14000001     	b	0x1b8 <sgemm_full_blocked_8x8_restrict+0x1b8>
     1b8: b85bc3a8     	ldur	w8, [x29, #-0x44]
     1bc: 11002108     	add	w8, w8, #0x8
     1c0: b81bc3a8     	stur	w8, [x29, #-0x44]
     1c4: 17ffffb1     	b	0x88 <sgemm_full_blocked_8x8_restrict+0x88>
     1c8: f85d03a8     	ldur	x8, [x29, #-0x30]
     1cc: 9100011f     	mov	sp, x8
     1d0: 910003bf     	mov	sp, x29
     1d4: a8c17bfd     	ldp	x29, x30, [sp], #0x10
     1d8: d65f03c0     	ret

00000000000001dc <sgemm_micro_8x8_varK>:
     1dc: d10603ff     	sub	sp, sp, #0x180
     1e0: f900bbfd     	str	x29, [sp, #0x170]
     1e4: 910543e8     	add	x8, sp, #0x150
     1e8: f90003e8     	str	x8, [sp]
     1ec: b9016fe0     	str	w0, [sp, #0x16c]
     1f0: f9000901     	str	x1, [x8, #0x10]
     1f4: f9000502     	str	x2, [x8, #0x8]
     1f8: f9000103     	str	x3, [x8]
     1fc: 2f00e400     	movi	d0, #0000000000000000
     200: bd000be0     	str	s0, [sp, #0x8]
     204: bd014fe0     	str	s0, [sp, #0x14c]
     208: bd014be0     	str	s0, [sp, #0x148]
     20c: bd0147e0     	str	s0, [sp, #0x144]
     210: bd0143e0     	str	s0, [sp, #0x140]
     214: bd013fe0     	str	s0, [sp, #0x13c]
     218: bd013be0     	str	s0, [sp, #0x138]
     21c: bd0137e0     	str	s0, [sp, #0x134]
     220: bd0133e0     	str	s0, [sp, #0x130]
     224: bd012fe0     	str	s0, [sp, #0x12c]
     228: bd012be0     	str	s0, [sp, #0x128]
     22c: bd0127e0     	str	s0, [sp, #0x124]
     230: bd0123e0     	str	s0, [sp, #0x120]
     234: bd011fe0     	str	s0, [sp, #0x11c]
     238: bd011be0     	str	s0, [sp, #0x118]
     23c: bd0117e0     	str	s0, [sp, #0x114]
     240: bd0113e0     	str	s0, [sp, #0x110]
     244: bd010fe0     	str	s0, [sp, #0x10c]
     248: bd010be0     	str	s0, [sp, #0x108]
     24c: bd0107e0     	str	s0, [sp, #0x104]
     250: bd0103e0     	str	s0, [sp, #0x100]
     254: bd00ffe0     	str	s0, [sp, #0xfc]
     258: bd00fbe0     	str	s0, [sp, #0xf8]
     25c: bd00f7e0     	str	s0, [sp, #0xf4]
     260: bd00f3e0     	str	s0, [sp, #0xf0]
     264: bd00efe0     	str	s0, [sp, #0xec]
     268: bd00ebe0     	str	s0, [sp, #0xe8]
     26c: bd00e7e0     	str	s0, [sp, #0xe4]
     270: bd00e3e0     	str	s0, [sp, #0xe0]
     274: bd00dfe0     	str	s0, [sp, #0xdc]
     278: bd00dbe0     	str	s0, [sp, #0xd8]
     27c: bd00d7e0     	str	s0, [sp, #0xd4]
     280: bd00d3e0     	str	s0, [sp, #0xd0]
     284: bd00cfe0     	str	s0, [sp, #0xcc]
     288: bd00cbe0     	str	s0, [sp, #0xc8]
     28c: bd00c7e0     	str	s0, [sp, #0xc4]
     290: bd00c3e0     	str	s0, [sp, #0xc0]
     294: bd00bfe0     	str	s0, [sp, #0xbc]
     298: bd00bbe0     	str	s0, [sp, #0xb8]
     29c: bd00b7e0     	str	s0, [sp, #0xb4]
     2a0: bd00b3e0     	str	s0, [sp, #0xb0]
     2a4: bd00afe0     	str	s0, [sp, #0xac]
     2a8: bd00abe0     	str	s0, [sp, #0xa8]
     2ac: bd00a7e0     	str	s0, [sp, #0xa4]
     2b0: bd00a3e0     	str	s0, [sp, #0xa0]
     2b4: bd009fe0     	str	s0, [sp, #0x9c]
     2b8: bd009be0     	str	s0, [sp, #0x98]
     2bc: bd0097e0     	str	s0, [sp, #0x94]
     2c0: bd0093e0     	str	s0, [sp, #0x90]
     2c4: bd008fe0     	str	s0, [sp, #0x8c]
     2c8: bd008be0     	str	s0, [sp, #0x88]
     2cc: bd0087e0     	str	s0, [sp, #0x84]
     2d0: bd0083e0     	str	s0, [sp, #0x80]
     2d4: bd007fe0     	str	s0, [sp, #0x7c]
     2d8: bd007be0     	str	s0, [sp, #0x78]
     2dc: bd0077e0     	str	s0, [sp, #0x74]
     2e0: bd0073e0     	str	s0, [sp, #0x70]
     2e4: bd006fe0     	str	s0, [sp, #0x6c]
     2e8: bd006be0     	str	s0, [sp, #0x68]
     2ec: bd0067e0     	str	s0, [sp, #0x64]
     2f0: bd0063e0     	str	s0, [sp, #0x60]
     2f4: bd005fe0     	str	s0, [sp, #0x5c]
     2f8: bd005be0     	str	s0, [sp, #0x58]
     2fc: bd0057e0     	str	s0, [sp, #0x54]
     300: bd0053e0     	str	s0, [sp, #0x50]
     304: b9004fff     	str	wzr, [sp, #0x4c]
     308: 14000001     	b	0x30c <sgemm_micro_8x8_varK+0x130>
     30c: b9404fe8     	ldr	w8, [sp, #0x4c]
     310: b9416fe9     	ldr	w9, [sp, #0x16c]
     314: 6b090108     	subs	w8, w8, w9
     318: 5400350a     	b.ge	0x9b8 <sgemm_micro_8x8_varK+0x7dc>
     31c: 14000001     	b	0x320 <sgemm_micro_8x8_varK+0x144>
     320: f94003e8     	ldr	x8, [sp]
     324: f9400909     	ldr	x9, [x8, #0x10]
     328: b9404fea     	ldr	w10, [sp, #0x4c]
     32c: 531d714a     	lsl	w10, w10, #3
     330: 1100014a     	add	w10, w10, #0x0
     334: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     338: bd004be0     	str	s0, [sp, #0x48]
     33c: f9400909     	ldr	x9, [x8, #0x10]
     340: b9404fea     	ldr	w10, [sp, #0x4c]
     344: 531d714a     	lsl	w10, w10, #3
     348: 1100054a     	add	w10, w10, #0x1
     34c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     350: bd0047e0     	str	s0, [sp, #0x44]
     354: f9400909     	ldr	x9, [x8, #0x10]
     358: b9404fea     	ldr	w10, [sp, #0x4c]
     35c: 531d714a     	lsl	w10, w10, #3
     360: 1100094a     	add	w10, w10, #0x2
     364: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     368: bd0043e0     	str	s0, [sp, #0x40]
     36c: f9400909     	ldr	x9, [x8, #0x10]
     370: b9404fea     	ldr	w10, [sp, #0x4c]
     374: 531d714a     	lsl	w10, w10, #3
     378: 11000d4a     	add	w10, w10, #0x3
     37c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     380: bd003fe0     	str	s0, [sp, #0x3c]
     384: f9400909     	ldr	x9, [x8, #0x10]
     388: b9404fea     	ldr	w10, [sp, #0x4c]
     38c: 531d714a     	lsl	w10, w10, #3
     390: 1100114a     	add	w10, w10, #0x4
     394: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     398: bd003be0     	str	s0, [sp, #0x38]
     39c: f9400909     	ldr	x9, [x8, #0x10]
     3a0: b9404fea     	ldr	w10, [sp, #0x4c]
     3a4: 531d714a     	lsl	w10, w10, #3
     3a8: 1100154a     	add	w10, w10, #0x5
     3ac: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3b0: bd0037e0     	str	s0, [sp, #0x34]
     3b4: f9400909     	ldr	x9, [x8, #0x10]
     3b8: b9404fea     	ldr	w10, [sp, #0x4c]
     3bc: 531d714a     	lsl	w10, w10, #3
     3c0: 1100194a     	add	w10, w10, #0x6
     3c4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3c8: bd0033e0     	str	s0, [sp, #0x30]
     3cc: f9400909     	ldr	x9, [x8, #0x10]
     3d0: b9404fea     	ldr	w10, [sp, #0x4c]
     3d4: 531d714a     	lsl	w10, w10, #3
     3d8: 11001d4a     	add	w10, w10, #0x7
     3dc: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3e0: bd002fe0     	str	s0, [sp, #0x2c]
     3e4: f9400509     	ldr	x9, [x8, #0x8]
     3e8: b9404fea     	ldr	w10, [sp, #0x4c]
     3ec: 531d714a     	lsl	w10, w10, #3
     3f0: 1100014a     	add	w10, w10, #0x0
     3f4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3f8: bd002be0     	str	s0, [sp, #0x28]
     3fc: f9400509     	ldr	x9, [x8, #0x8]
     400: b9404fea     	ldr	w10, [sp, #0x4c]
     404: 531d714a     	lsl	w10, w10, #3
     408: 1100054a     	add	w10, w10, #0x1
     40c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     410: bd0027e0     	str	s0, [sp, #0x24]
     414: f9400509     	ldr	x9, [x8, #0x8]
     418: b9404fea     	ldr	w10, [sp, #0x4c]
     41c: 531d714a     	lsl	w10, w10, #3
     420: 1100094a     	add	w10, w10, #0x2
     424: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     428: bd0023e0     	str	s0, [sp, #0x20]
     42c: f9400509     	ldr	x9, [x8, #0x8]
     430: b9404fea     	ldr	w10, [sp, #0x4c]
     434: 531d714a     	lsl	w10, w10, #3
     438: 11000d4a     	add	w10, w10, #0x3
     43c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     440: bd001fe0     	str	s0, [sp, #0x1c]
     444: f9400509     	ldr	x9, [x8, #0x8]
     448: b9404fea     	ldr	w10, [sp, #0x4c]
     44c: 531d714a     	lsl	w10, w10, #3
     450: 1100114a     	add	w10, w10, #0x4
     454: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     458: bd001be0     	str	s0, [sp, #0x18]
     45c: f9400509     	ldr	x9, [x8, #0x8]
     460: b9404fea     	ldr	w10, [sp, #0x4c]
     464: 531d714a     	lsl	w10, w10, #3
     468: 1100154a     	add	w10, w10, #0x5
     46c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     470: bd0017e0     	str	s0, [sp, #0x14]
     474: f9400509     	ldr	x9, [x8, #0x8]
     478: b9404fea     	ldr	w10, [sp, #0x4c]
     47c: 531d714a     	lsl	w10, w10, #3
     480: 1100194a     	add	w10, w10, #0x6
     484: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     488: bd0013e0     	str	s0, [sp, #0x10]
     48c: f9400508     	ldr	x8, [x8, #0x8]
     490: b9404fe9     	ldr	w9, [sp, #0x4c]
     494: 531d7129     	lsl	w9, w9, #3
     498: 11001d29     	add	w9, w9, #0x7
     49c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4a0: bd000fe0     	str	s0, [sp, #0xc]
     4a4: bd404be0     	ldr	s0, [sp, #0x48]
     4a8: bd402be1     	ldr	s1, [sp, #0x28]
     4ac: bd414fe2     	ldr	s2, [sp, #0x14c]
     4b0: 1f010800     	fmadd	s0, s0, s1, s2
     4b4: bd014fe0     	str	s0, [sp, #0x14c]
     4b8: bd404be0     	ldr	s0, [sp, #0x48]
     4bc: bd4027e1     	ldr	s1, [sp, #0x24]
     4c0: bd414be2     	ldr	s2, [sp, #0x148]
     4c4: 1f010800     	fmadd	s0, s0, s1, s2
     4c8: bd014be0     	str	s0, [sp, #0x148]
     4cc: bd404be0     	ldr	s0, [sp, #0x48]
     4d0: bd4023e1     	ldr	s1, [sp, #0x20]
     4d4: bd4147e2     	ldr	s2, [sp, #0x144]
     4d8: 1f010800     	fmadd	s0, s0, s1, s2
     4dc: bd0147e0     	str	s0, [sp, #0x144]
     4e0: bd404be0     	ldr	s0, [sp, #0x48]
     4e4: bd401fe1     	ldr	s1, [sp, #0x1c]
     4e8: bd4143e2     	ldr	s2, [sp, #0x140]
     4ec: 1f010800     	fmadd	s0, s0, s1, s2
     4f0: bd0143e0     	str	s0, [sp, #0x140]
     4f4: bd404be0     	ldr	s0, [sp, #0x48]
     4f8: bd401be1     	ldr	s1, [sp, #0x18]
     4fc: bd413fe2     	ldr	s2, [sp, #0x13c]
     500: 1f010800     	fmadd	s0, s0, s1, s2
     504: bd013fe0     	str	s0, [sp, #0x13c]
     508: bd404be0     	ldr	s0, [sp, #0x48]
     50c: bd4017e1     	ldr	s1, [sp, #0x14]
     510: bd413be2     	ldr	s2, [sp, #0x138]
     514: 1f010800     	fmadd	s0, s0, s1, s2
     518: bd013be0     	str	s0, [sp, #0x138]
     51c: bd404be0     	ldr	s0, [sp, #0x48]
     520: bd4013e1     	ldr	s1, [sp, #0x10]
     524: bd4137e2     	ldr	s2, [sp, #0x134]
     528: 1f010800     	fmadd	s0, s0, s1, s2
     52c: bd0137e0     	str	s0, [sp, #0x134]
     530: bd404be0     	ldr	s0, [sp, #0x48]
     534: bd400fe1     	ldr	s1, [sp, #0xc]
     538: bd4133e2     	ldr	s2, [sp, #0x130]
     53c: 1f010800     	fmadd	s0, s0, s1, s2
     540: bd0133e0     	str	s0, [sp, #0x130]
     544: bd4047e0     	ldr	s0, [sp, #0x44]
     548: bd402be1     	ldr	s1, [sp, #0x28]
     54c: bd412fe2     	ldr	s2, [sp, #0x12c]
     550: 1f010800     	fmadd	s0, s0, s1, s2
     554: bd012fe0     	str	s0, [sp, #0x12c]
     558: bd4047e0     	ldr	s0, [sp, #0x44]
     55c: bd4027e1     	ldr	s1, [sp, #0x24]
     560: bd412be2     	ldr	s2, [sp, #0x128]
     564: 1f010800     	fmadd	s0, s0, s1, s2
     568: bd012be0     	str	s0, [sp, #0x128]
     56c: bd4047e0     	ldr	s0, [sp, #0x44]
     570: bd4023e1     	ldr	s1, [sp, #0x20]
     574: bd4127e2     	ldr	s2, [sp, #0x124]
     578: 1f010800     	fmadd	s0, s0, s1, s2
     57c: bd0127e0     	str	s0, [sp, #0x124]
     580: bd4047e0     	ldr	s0, [sp, #0x44]
     584: bd401fe1     	ldr	s1, [sp, #0x1c]
     588: bd4123e2     	ldr	s2, [sp, #0x120]
     58c: 1f010800     	fmadd	s0, s0, s1, s2
     590: bd0123e0     	str	s0, [sp, #0x120]
     594: bd4047e0     	ldr	s0, [sp, #0x44]
     598: bd401be1     	ldr	s1, [sp, #0x18]
     59c: bd411fe2     	ldr	s2, [sp, #0x11c]
     5a0: 1f010800     	fmadd	s0, s0, s1, s2
     5a4: bd011fe0     	str	s0, [sp, #0x11c]
     5a8: bd4047e0     	ldr	s0, [sp, #0x44]
     5ac: bd4017e1     	ldr	s1, [sp, #0x14]
     5b0: bd411be2     	ldr	s2, [sp, #0x118]
     5b4: 1f010800     	fmadd	s0, s0, s1, s2
     5b8: bd011be0     	str	s0, [sp, #0x118]
     5bc: bd4047e0     	ldr	s0, [sp, #0x44]
     5c0: bd4013e1     	ldr	s1, [sp, #0x10]
     5c4: bd4117e2     	ldr	s2, [sp, #0x114]
     5c8: 1f010800     	fmadd	s0, s0, s1, s2
     5cc: bd0117e0     	str	s0, [sp, #0x114]
     5d0: bd4047e0     	ldr	s0, [sp, #0x44]
     5d4: bd400fe1     	ldr	s1, [sp, #0xc]
     5d8: bd4113e2     	ldr	s2, [sp, #0x110]
     5dc: 1f010800     	fmadd	s0, s0, s1, s2
     5e0: bd0113e0     	str	s0, [sp, #0x110]
     5e4: bd4043e0     	ldr	s0, [sp, #0x40]
     5e8: bd402be1     	ldr	s1, [sp, #0x28]
     5ec: bd410fe2     	ldr	s2, [sp, #0x10c]
     5f0: 1f010800     	fmadd	s0, s0, s1, s2
     5f4: bd010fe0     	str	s0, [sp, #0x10c]
     5f8: bd4043e0     	ldr	s0, [sp, #0x40]
     5fc: bd4027e1     	ldr	s1, [sp, #0x24]
     600: bd410be2     	ldr	s2, [sp, #0x108]
     604: 1f010800     	fmadd	s0, s0, s1, s2
     608: bd010be0     	str	s0, [sp, #0x108]
     60c: bd4043e0     	ldr	s0, [sp, #0x40]
     610: bd4023e1     	ldr	s1, [sp, #0x20]
     614: bd4107e2     	ldr	s2, [sp, #0x104]
     618: 1f010800     	fmadd	s0, s0, s1, s2
     61c: bd0107e0     	str	s0, [sp, #0x104]
     620: bd4043e0     	ldr	s0, [sp, #0x40]
     624: bd401fe1     	ldr	s1, [sp, #0x1c]
     628: bd4103e2     	ldr	s2, [sp, #0x100]
     62c: 1f010800     	fmadd	s0, s0, s1, s2
     630: bd0103e0     	str	s0, [sp, #0x100]
     634: bd4043e0     	ldr	s0, [sp, #0x40]
     638: bd401be1     	ldr	s1, [sp, #0x18]
     63c: bd40ffe2     	ldr	s2, [sp, #0xfc]
     640: 1f010800     	fmadd	s0, s0, s1, s2
     644: bd00ffe0     	str	s0, [sp, #0xfc]
     648: bd4043e0     	ldr	s0, [sp, #0x40]
     64c: bd4017e1     	ldr	s1, [sp, #0x14]
     650: bd40fbe2     	ldr	s2, [sp, #0xf8]
     654: 1f010800     	fmadd	s0, s0, s1, s2
     658: bd00fbe0     	str	s0, [sp, #0xf8]
     65c: bd4043e0     	ldr	s0, [sp, #0x40]
     660: bd4013e1     	ldr	s1, [sp, #0x10]
     664: bd40f7e2     	ldr	s2, [sp, #0xf4]
     668: 1f010800     	fmadd	s0, s0, s1, s2
     66c: bd00f7e0     	str	s0, [sp, #0xf4]
     670: bd4043e0     	ldr	s0, [sp, #0x40]
     674: bd400fe1     	ldr	s1, [sp, #0xc]
     678: bd40f3e2     	ldr	s2, [sp, #0xf0]
     67c: 1f010800     	fmadd	s0, s0, s1, s2
     680: bd00f3e0     	str	s0, [sp, #0xf0]
     684: bd403fe0     	ldr	s0, [sp, #0x3c]
     688: bd402be1     	ldr	s1, [sp, #0x28]
     68c: bd40efe2     	ldr	s2, [sp, #0xec]
     690: 1f010800     	fmadd	s0, s0, s1, s2
     694: bd00efe0     	str	s0, [sp, #0xec]
     698: bd403fe0     	ldr	s0, [sp, #0x3c]
     69c: bd4027e1     	ldr	s1, [sp, #0x24]
     6a0: bd40ebe2     	ldr	s2, [sp, #0xe8]
     6a4: 1f010800     	fmadd	s0, s0, s1, s2
     6a8: bd00ebe0     	str	s0, [sp, #0xe8]
     6ac: bd403fe0     	ldr	s0, [sp, #0x3c]
     6b0: bd4023e1     	ldr	s1, [sp, #0x20]
     6b4: bd40e7e2     	ldr	s2, [sp, #0xe4]
     6b8: 1f010800     	fmadd	s0, s0, s1, s2
     6bc: bd00e7e0     	str	s0, [sp, #0xe4]
     6c0: bd403fe0     	ldr	s0, [sp, #0x3c]
     6c4: bd401fe1     	ldr	s1, [sp, #0x1c]
     6c8: bd40e3e2     	ldr	s2, [sp, #0xe0]
     6cc: 1f010800     	fmadd	s0, s0, s1, s2
     6d0: bd00e3e0     	str	s0, [sp, #0xe0]
     6d4: bd403fe0     	ldr	s0, [sp, #0x3c]
     6d8: bd401be1     	ldr	s1, [sp, #0x18]
     6dc: bd40dfe2     	ldr	s2, [sp, #0xdc]
     6e0: 1f010800     	fmadd	s0, s0, s1, s2
     6e4: bd00dfe0     	str	s0, [sp, #0xdc]
     6e8: bd403fe0     	ldr	s0, [sp, #0x3c]
     6ec: bd4017e1     	ldr	s1, [sp, #0x14]
     6f0: bd40dbe2     	ldr	s2, [sp, #0xd8]
     6f4: 1f010800     	fmadd	s0, s0, s1, s2
     6f8: bd00dbe0     	str	s0, [sp, #0xd8]
     6fc: bd403fe0     	ldr	s0, [sp, #0x3c]
     700: bd4013e1     	ldr	s1, [sp, #0x10]
     704: bd40d7e2     	ldr	s2, [sp, #0xd4]
     708: 1f010800     	fmadd	s0, s0, s1, s2
     70c: bd00d7e0     	str	s0, [sp, #0xd4]
     710: bd403fe0     	ldr	s0, [sp, #0x3c]
     714: bd400fe1     	ldr	s1, [sp, #0xc]
     718: bd40d3e2     	ldr	s2, [sp, #0xd0]
     71c: 1f010800     	fmadd	s0, s0, s1, s2
     720: bd00d3e0     	str	s0, [sp, #0xd0]
     724: bd403be0     	ldr	s0, [sp, #0x38]
     728: bd402be1     	ldr	s1, [sp, #0x28]
     72c: bd40cfe2     	ldr	s2, [sp, #0xcc]
     730: 1f010800     	fmadd	s0, s0, s1, s2
     734: bd00cfe0     	str	s0, [sp, #0xcc]
     738: bd403be0     	ldr	s0, [sp, #0x38]
     73c: bd4027e1     	ldr	s1, [sp, #0x24]
     740: bd40cbe2     	ldr	s2, [sp, #0xc8]
     744: 1f010800     	fmadd	s0, s0, s1, s2
     748: bd00cbe0     	str	s0, [sp, #0xc8]
     74c: bd403be0     	ldr	s0, [sp, #0x38]
     750: bd4023e1     	ldr	s1, [sp, #0x20]
     754: bd40c7e2     	ldr	s2, [sp, #0xc4]
     758: 1f010800     	fmadd	s0, s0, s1, s2
     75c: bd00c7e0     	str	s0, [sp, #0xc4]
     760: bd403be0     	ldr	s0, [sp, #0x38]
     764: bd401fe1     	ldr	s1, [sp, #0x1c]
     768: bd40c3e2     	ldr	s2, [sp, #0xc0]
     76c: 1f010800     	fmadd	s0, s0, s1, s2
     770: bd00c3e0     	str	s0, [sp, #0xc0]
     774: bd403be0     	ldr	s0, [sp, #0x38]
     778: bd401be1     	ldr	s1, [sp, #0x18]
     77c: bd40bfe2     	ldr	s2, [sp, #0xbc]
     780: 1f010800     	fmadd	s0, s0, s1, s2
     784: bd00bfe0     	str	s0, [sp, #0xbc]
     788: bd403be0     	ldr	s0, [sp, #0x38]
     78c: bd4017e1     	ldr	s1, [sp, #0x14]
     790: bd40bbe2     	ldr	s2, [sp, #0xb8]
     794: 1f010800     	fmadd	s0, s0, s1, s2
     798: bd00bbe0     	str	s0, [sp, #0xb8]
     79c: bd403be0     	ldr	s0, [sp, #0x38]
     7a0: bd4013e1     	ldr	s1, [sp, #0x10]
     7a4: bd40b7e2     	ldr	s2, [sp, #0xb4]
     7a8: 1f010800     	fmadd	s0, s0, s1, s2
     7ac: bd00b7e0     	str	s0, [sp, #0xb4]
     7b0: bd403be0     	ldr	s0, [sp, #0x38]
     7b4: bd400fe1     	ldr	s1, [sp, #0xc]
     7b8: bd40b3e2     	ldr	s2, [sp, #0xb0]
     7bc: 1f010800     	fmadd	s0, s0, s1, s2
     7c0: bd00b3e0     	str	s0, [sp, #0xb0]
     7c4: bd4037e0     	ldr	s0, [sp, #0x34]
     7c8: bd402be1     	ldr	s1, [sp, #0x28]
     7cc: bd40afe2     	ldr	s2, [sp, #0xac]
     7d0: 1f010800     	fmadd	s0, s0, s1, s2
     7d4: bd00afe0     	str	s0, [sp, #0xac]
     7d8: bd4037e0     	ldr	s0, [sp, #0x34]
     7dc: bd4027e1     	ldr	s1, [sp, #0x24]
     7e0: bd40abe2     	ldr	s2, [sp, #0xa8]
     7e4: 1f010800     	fmadd	s0, s0, s1, s2
     7e8: bd00abe0     	str	s0, [sp, #0xa8]
     7ec: bd4037e0     	ldr	s0, [sp, #0x34]
     7f0: bd4023e1     	ldr	s1, [sp, #0x20]
     7f4: bd40a7e2     	ldr	s2, [sp, #0xa4]
     7f8: 1f010800     	fmadd	s0, s0, s1, s2
     7fc: bd00a7e0     	str	s0, [sp, #0xa4]
     800: bd4037e0     	ldr	s0, [sp, #0x34]
     804: bd401fe1     	ldr	s1, [sp, #0x1c]
     808: bd40a3e2     	ldr	s2, [sp, #0xa0]
     80c: 1f010800     	fmadd	s0, s0, s1, s2
     810: bd00a3e0     	str	s0, [sp, #0xa0]
     814: bd4037e0     	ldr	s0, [sp, #0x34]
     818: bd401be1     	ldr	s1, [sp, #0x18]
     81c: bd409fe2     	ldr	s2, [sp, #0x9c]
     820: 1f010800     	fmadd	s0, s0, s1, s2
     824: bd009fe0     	str	s0, [sp, #0x9c]
     828: bd4037e0     	ldr	s0, [sp, #0x34]
     82c: bd4017e1     	ldr	s1, [sp, #0x14]
     830: bd409be2     	ldr	s2, [sp, #0x98]
     834: 1f010800     	fmadd	s0, s0, s1, s2
     838: bd009be0     	str	s0, [sp, #0x98]
     83c: bd4037e0     	ldr	s0, [sp, #0x34]
     840: bd4013e1     	ldr	s1, [sp, #0x10]
     844: bd4097e2     	ldr	s2, [sp, #0x94]
     848: 1f010800     	fmadd	s0, s0, s1, s2
     84c: bd0097e0     	str	s0, [sp, #0x94]
     850: bd4037e0     	ldr	s0, [sp, #0x34]
     854: bd400fe1     	ldr	s1, [sp, #0xc]
     858: bd4093e2     	ldr	s2, [sp, #0x90]
     85c: 1f010800     	fmadd	s0, s0, s1, s2
     860: bd0093e0     	str	s0, [sp, #0x90]
     864: bd4033e0     	ldr	s0, [sp, #0x30]
     868: bd402be1     	ldr	s1, [sp, #0x28]
     86c: bd408fe2     	ldr	s2, [sp, #0x8c]
     870: 1f010800     	fmadd	s0, s0, s1, s2
     874: bd008fe0     	str	s0, [sp, #0x8c]
     878: bd4033e0     	ldr	s0, [sp, #0x30]
     87c: bd4027e1     	ldr	s1, [sp, #0x24]
     880: bd408be2     	ldr	s2, [sp, #0x88]
     884: 1f010800     	fmadd	s0, s0, s1, s2
     888: bd008be0     	str	s0, [sp, #0x88]
     88c: bd4033e0     	ldr	s0, [sp, #0x30]
     890: bd4023e1     	ldr	s1, [sp, #0x20]
     894: bd4087e2     	ldr	s2, [sp, #0x84]
     898: 1f010800     	fmadd	s0, s0, s1, s2
     89c: bd0087e0     	str	s0, [sp, #0x84]
     8a0: bd4033e0     	ldr	s0, [sp, #0x30]
     8a4: bd401fe1     	ldr	s1, [sp, #0x1c]
     8a8: bd4083e2     	ldr	s2, [sp, #0x80]
     8ac: 1f010800     	fmadd	s0, s0, s1, s2
     8b0: bd0083e0     	str	s0, [sp, #0x80]
     8b4: bd4033e0     	ldr	s0, [sp, #0x30]
     8b8: bd401be1     	ldr	s1, [sp, #0x18]
     8bc: bd407fe2     	ldr	s2, [sp, #0x7c]
     8c0: 1f010800     	fmadd	s0, s0, s1, s2
     8c4: bd007fe0     	str	s0, [sp, #0x7c]
     8c8: bd4033e0     	ldr	s0, [sp, #0x30]
     8cc: bd4017e1     	ldr	s1, [sp, #0x14]
     8d0: bd407be2     	ldr	s2, [sp, #0x78]
     8d4: 1f010800     	fmadd	s0, s0, s1, s2
     8d8: bd007be0     	str	s0, [sp, #0x78]
     8dc: bd4033e0     	ldr	s0, [sp, #0x30]
     8e0: bd4013e1     	ldr	s1, [sp, #0x10]
     8e4: bd4077e2     	ldr	s2, [sp, #0x74]
     8e8: 1f010800     	fmadd	s0, s0, s1, s2
     8ec: bd0077e0     	str	s0, [sp, #0x74]
     8f0: bd4033e0     	ldr	s0, [sp, #0x30]
     8f4: bd400fe1     	ldr	s1, [sp, #0xc]
     8f8: bd4073e2     	ldr	s2, [sp, #0x70]
     8fc: 1f010800     	fmadd	s0, s0, s1, s2
     900: bd0073e0     	str	s0, [sp, #0x70]
     904: bd402fe0     	ldr	s0, [sp, #0x2c]
     908: bd402be1     	ldr	s1, [sp, #0x28]
     90c: bd406fe2     	ldr	s2, [sp, #0x6c]
     910: 1f010800     	fmadd	s0, s0, s1, s2
     914: bd006fe0     	str	s0, [sp, #0x6c]
     918: bd402fe0     	ldr	s0, [sp, #0x2c]
     91c: bd4027e1     	ldr	s1, [sp, #0x24]
     920: bd406be2     	ldr	s2, [sp, #0x68]
     924: 1f010800     	fmadd	s0, s0, s1, s2
     928: bd006be0     	str	s0, [sp, #0x68]
     92c: bd402fe0     	ldr	s0, [sp, #0x2c]
     930: bd4023e1     	ldr	s1, [sp, #0x20]
     934: bd4067e2     	ldr	s2, [sp, #0x64]
     938: 1f010800     	fmadd	s0, s0, s1, s2
     93c: bd0067e0     	str	s0, [sp, #0x64]
     940: bd402fe0     	ldr	s0, [sp, #0x2c]
     944: bd401fe1     	ldr	s1, [sp, #0x1c]
     948: bd4063e2     	ldr	s2, [sp, #0x60]
     94c: 1f010800     	fmadd	s0, s0, s1, s2
     950: bd0063e0     	str	s0, [sp, #0x60]
     954: bd402fe0     	ldr	s0, [sp, #0x2c]
     958: bd401be1     	ldr	s1, [sp, #0x18]
     95c: bd405fe2     	ldr	s2, [sp, #0x5c]
     960: 1f010800     	fmadd	s0, s0, s1, s2
     964: bd005fe0     	str	s0, [sp, #0x5c]
     968: bd402fe0     	ldr	s0, [sp, #0x2c]
     96c: bd4017e1     	ldr	s1, [sp, #0x14]
     970: bd405be2     	ldr	s2, [sp, #0x58]
     974: 1f010800     	fmadd	s0, s0, s1, s2
     978: bd005be0     	str	s0, [sp, #0x58]
     97c: bd402fe0     	ldr	s0, [sp, #0x2c]
     980: bd4013e1     	ldr	s1, [sp, #0x10]
     984: bd4057e2     	ldr	s2, [sp, #0x54]
     988: 1f010800     	fmadd	s0, s0, s1, s2
     98c: bd0057e0     	str	s0, [sp, #0x54]
     990: bd402fe0     	ldr	s0, [sp, #0x2c]
     994: bd400fe1     	ldr	s1, [sp, #0xc]
     998: bd4053e2     	ldr	s2, [sp, #0x50]
     99c: 1f010800     	fmadd	s0, s0, s1, s2
     9a0: bd0053e0     	str	s0, [sp, #0x50]
     9a4: 14000001     	b	0x9a8 <sgemm_micro_8x8_varK+0x7cc>
     9a8: b9404fe8     	ldr	w8, [sp, #0x4c]
     9ac: 11000508     	add	w8, w8, #0x1
     9b0: b9004fe8     	str	w8, [sp, #0x4c]
     9b4: 17fffe56     	b	0x30c <sgemm_micro_8x8_varK+0x130>
     9b8: f94003e8     	ldr	x8, [sp]
     9bc: bd414fe0     	ldr	s0, [sp, #0x14c]
     9c0: f9400109     	ldr	x9, [x8]
     9c4: bd000120     	str	s0, [x9]
     9c8: bd414be0     	ldr	s0, [sp, #0x148]
     9cc: f9400109     	ldr	x9, [x8]
     9d0: bd000520     	str	s0, [x9, #0x4]
     9d4: bd4147e0     	ldr	s0, [sp, #0x144]
     9d8: f9400109     	ldr	x9, [x8]
     9dc: bd000920     	str	s0, [x9, #0x8]
     9e0: bd4143e0     	ldr	s0, [sp, #0x140]
     9e4: f9400109     	ldr	x9, [x8]
     9e8: bd000d20     	str	s0, [x9, #0xc]
     9ec: bd413fe0     	ldr	s0, [sp, #0x13c]
     9f0: f9400109     	ldr	x9, [x8]
     9f4: bd001120     	str	s0, [x9, #0x10]
     9f8: bd413be0     	ldr	s0, [sp, #0x138]
     9fc: f9400109     	ldr	x9, [x8]
     a00: bd001520     	str	s0, [x9, #0x14]
     a04: bd4137e0     	ldr	s0, [sp, #0x134]
     a08: f9400109     	ldr	x9, [x8]
     a0c: bd001920     	str	s0, [x9, #0x18]
     a10: bd4133e0     	ldr	s0, [sp, #0x130]
     a14: f9400109     	ldr	x9, [x8]
     a18: bd001d20     	str	s0, [x9, #0x1c]
     a1c: bd412fe0     	ldr	s0, [sp, #0x12c]
     a20: f9400109     	ldr	x9, [x8]
     a24: bd002120     	str	s0, [x9, #0x20]
     a28: bd412be0     	ldr	s0, [sp, #0x128]
     a2c: f9400109     	ldr	x9, [x8]
     a30: bd002520     	str	s0, [x9, #0x24]
     a34: bd4127e0     	ldr	s0, [sp, #0x124]
     a38: f9400109     	ldr	x9, [x8]
     a3c: bd002920     	str	s0, [x9, #0x28]
     a40: bd4123e0     	ldr	s0, [sp, #0x120]
     a44: f9400109     	ldr	x9, [x8]
     a48: bd002d20     	str	s0, [x9, #0x2c]
     a4c: bd411fe0     	ldr	s0, [sp, #0x11c]
     a50: f9400109     	ldr	x9, [x8]
     a54: bd003120     	str	s0, [x9, #0x30]
     a58: bd411be0     	ldr	s0, [sp, #0x118]
     a5c: f9400109     	ldr	x9, [x8]
     a60: bd003520     	str	s0, [x9, #0x34]
     a64: bd4117e0     	ldr	s0, [sp, #0x114]
     a68: f9400109     	ldr	x9, [x8]
     a6c: bd003920     	str	s0, [x9, #0x38]
     a70: bd4113e0     	ldr	s0, [sp, #0x110]
     a74: f9400109     	ldr	x9, [x8]
     a78: bd003d20     	str	s0, [x9, #0x3c]
     a7c: bd410fe0     	ldr	s0, [sp, #0x10c]
     a80: f9400109     	ldr	x9, [x8]
     a84: bd004120     	str	s0, [x9, #0x40]
     a88: bd410be0     	ldr	s0, [sp, #0x108]
     a8c: f9400109     	ldr	x9, [x8]
     a90: bd004520     	str	s0, [x9, #0x44]
     a94: bd4107e0     	ldr	s0, [sp, #0x104]
     a98: f9400109     	ldr	x9, [x8]
     a9c: bd004920     	str	s0, [x9, #0x48]
     aa0: bd4103e0     	ldr	s0, [sp, #0x100]
     aa4: f9400109     	ldr	x9, [x8]
     aa8: bd004d20     	str	s0, [x9, #0x4c]
     aac: bd40ffe0     	ldr	s0, [sp, #0xfc]
     ab0: f9400109     	ldr	x9, [x8]
     ab4: bd005120     	str	s0, [x9, #0x50]
     ab8: bd40fbe0     	ldr	s0, [sp, #0xf8]
     abc: f9400109     	ldr	x9, [x8]
     ac0: bd005520     	str	s0, [x9, #0x54]
     ac4: bd40f7e0     	ldr	s0, [sp, #0xf4]
     ac8: f9400109     	ldr	x9, [x8]
     acc: bd005920     	str	s0, [x9, #0x58]
     ad0: bd40f3e0     	ldr	s0, [sp, #0xf0]
     ad4: f9400109     	ldr	x9, [x8]
     ad8: bd005d20     	str	s0, [x9, #0x5c]
     adc: bd40efe0     	ldr	s0, [sp, #0xec]
     ae0: f9400109     	ldr	x9, [x8]
     ae4: bd006120     	str	s0, [x9, #0x60]
     ae8: bd40ebe0     	ldr	s0, [sp, #0xe8]
     aec: f9400109     	ldr	x9, [x8]
     af0: bd006520     	str	s0, [x9, #0x64]
     af4: bd40e7e0     	ldr	s0, [sp, #0xe4]
     af8: f9400109     	ldr	x9, [x8]
     afc: bd006920     	str	s0, [x9, #0x68]
     b00: bd40e3e0     	ldr	s0, [sp, #0xe0]
     b04: f9400109     	ldr	x9, [x8]
     b08: bd006d20     	str	s0, [x9, #0x6c]
     b0c: bd40dfe0     	ldr	s0, [sp, #0xdc]
     b10: f9400109     	ldr	x9, [x8]
     b14: bd007120     	str	s0, [x9, #0x70]
     b18: bd40dbe0     	ldr	s0, [sp, #0xd8]
     b1c: f9400109     	ldr	x9, [x8]
     b20: bd007520     	str	s0, [x9, #0x74]
     b24: bd40d7e0     	ldr	s0, [sp, #0xd4]
     b28: f9400109     	ldr	x9, [x8]
     b2c: bd007920     	str	s0, [x9, #0x78]
     b30: bd40d3e0     	ldr	s0, [sp, #0xd0]
     b34: f9400109     	ldr	x9, [x8]
     b38: bd007d20     	str	s0, [x9, #0x7c]
     b3c: bd40cfe0     	ldr	s0, [sp, #0xcc]
     b40: f9400109     	ldr	x9, [x8]
     b44: bd008120     	str	s0, [x9, #0x80]
     b48: bd40cbe0     	ldr	s0, [sp, #0xc8]
     b4c: f9400109     	ldr	x9, [x8]
     b50: bd008520     	str	s0, [x9, #0x84]
     b54: bd40c7e0     	ldr	s0, [sp, #0xc4]
     b58: f9400109     	ldr	x9, [x8]
     b5c: bd008920     	str	s0, [x9, #0x88]
     b60: bd40c3e0     	ldr	s0, [sp, #0xc0]
     b64: f9400109     	ldr	x9, [x8]
     b68: bd008d20     	str	s0, [x9, #0x8c]
     b6c: bd40bfe0     	ldr	s0, [sp, #0xbc]
     b70: f9400109     	ldr	x9, [x8]
     b74: bd009120     	str	s0, [x9, #0x90]
     b78: bd40bbe0     	ldr	s0, [sp, #0xb8]
     b7c: f9400109     	ldr	x9, [x8]
     b80: bd009520     	str	s0, [x9, #0x94]
     b84: bd40b7e0     	ldr	s0, [sp, #0xb4]
     b88: f9400109     	ldr	x9, [x8]
     b8c: bd009920     	str	s0, [x9, #0x98]
     b90: bd40b3e0     	ldr	s0, [sp, #0xb0]
     b94: f9400109     	ldr	x9, [x8]
     b98: bd009d20     	str	s0, [x9, #0x9c]
     b9c: bd40afe0     	ldr	s0, [sp, #0xac]
     ba0: f9400109     	ldr	x9, [x8]
     ba4: bd00a120     	str	s0, [x9, #0xa0]
     ba8: bd40abe0     	ldr	s0, [sp, #0xa8]
     bac: f9400109     	ldr	x9, [x8]
     bb0: bd00a520     	str	s0, [x9, #0xa4]
     bb4: bd40a7e0     	ldr	s0, [sp, #0xa4]
     bb8: f9400109     	ldr	x9, [x8]
     bbc: bd00a920     	str	s0, [x9, #0xa8]
     bc0: bd40a3e0     	ldr	s0, [sp, #0xa0]
     bc4: f9400109     	ldr	x9, [x8]
     bc8: bd00ad20     	str	s0, [x9, #0xac]
     bcc: bd409fe0     	ldr	s0, [sp, #0x9c]
     bd0: f9400109     	ldr	x9, [x8]
     bd4: bd00b120     	str	s0, [x9, #0xb0]
     bd8: bd409be0     	ldr	s0, [sp, #0x98]
     bdc: f9400109     	ldr	x9, [x8]
     be0: bd00b520     	str	s0, [x9, #0xb4]
     be4: bd4097e0     	ldr	s0, [sp, #0x94]
     be8: f9400109     	ldr	x9, [x8]
     bec: bd00b920     	str	s0, [x9, #0xb8]
     bf0: bd4093e0     	ldr	s0, [sp, #0x90]
     bf4: f9400109     	ldr	x9, [x8]
     bf8: bd00bd20     	str	s0, [x9, #0xbc]
     bfc: bd408fe0     	ldr	s0, [sp, #0x8c]
     c00: f9400109     	ldr	x9, [x8]
     c04: bd00c120     	str	s0, [x9, #0xc0]
     c08: bd408be0     	ldr	s0, [sp, #0x88]
     c0c: f9400109     	ldr	x9, [x8]
     c10: bd00c520     	str	s0, [x9, #0xc4]
     c14: bd4087e0     	ldr	s0, [sp, #0x84]
     c18: f9400109     	ldr	x9, [x8]
     c1c: bd00c920     	str	s0, [x9, #0xc8]
     c20: bd4083e0     	ldr	s0, [sp, #0x80]
     c24: f9400109     	ldr	x9, [x8]
     c28: bd00cd20     	str	s0, [x9, #0xcc]
     c2c: bd407fe0     	ldr	s0, [sp, #0x7c]
     c30: f9400109     	ldr	x9, [x8]
     c34: bd00d120     	str	s0, [x9, #0xd0]
     c38: bd407be0     	ldr	s0, [sp, #0x78]
     c3c: f9400109     	ldr	x9, [x8]
     c40: bd00d520     	str	s0, [x9, #0xd4]
     c44: bd4077e0     	ldr	s0, [sp, #0x74]
     c48: f9400109     	ldr	x9, [x8]
     c4c: bd00d920     	str	s0, [x9, #0xd8]
     c50: bd4073e0     	ldr	s0, [sp, #0x70]
     c54: f9400109     	ldr	x9, [x8]
     c58: bd00dd20     	str	s0, [x9, #0xdc]
     c5c: bd406fe0     	ldr	s0, [sp, #0x6c]
     c60: f9400109     	ldr	x9, [x8]
     c64: bd00e120     	str	s0, [x9, #0xe0]
     c68: bd406be0     	ldr	s0, [sp, #0x68]
     c6c: f9400109     	ldr	x9, [x8]
     c70: bd00e520     	str	s0, [x9, #0xe4]
     c74: bd4067e0     	ldr	s0, [sp, #0x64]
     c78: f9400109     	ldr	x9, [x8]
     c7c: bd00e920     	str	s0, [x9, #0xe8]
     c80: bd4063e0     	ldr	s0, [sp, #0x60]
     c84: f9400109     	ldr	x9, [x8]
     c88: bd00ed20     	str	s0, [x9, #0xec]
     c8c: bd405fe0     	ldr	s0, [sp, #0x5c]
     c90: f9400109     	ldr	x9, [x8]
     c94: bd00f120     	str	s0, [x9, #0xf0]
     c98: bd405be0     	ldr	s0, [sp, #0x58]
     c9c: f9400109     	ldr	x9, [x8]
     ca0: bd00f520     	str	s0, [x9, #0xf4]
     ca4: bd4057e0     	ldr	s0, [sp, #0x54]
     ca8: f9400109     	ldr	x9, [x8]
     cac: bd00f920     	str	s0, [x9, #0xf8]
     cb0: bd4053e0     	ldr	s0, [sp, #0x50]
     cb4: f9400108     	ldr	x8, [x8]
     cb8: bd00fd00     	str	s0, [x8, #0xfc]
     cbc: f940bbfd     	ldr	x29, [sp, #0x170]
     cc0: 910603ff     	add	sp, sp, #0x180
     cc4: d65f03c0     	ret
