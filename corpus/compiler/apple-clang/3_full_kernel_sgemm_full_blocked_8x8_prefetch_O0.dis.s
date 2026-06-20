
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_prefetch>:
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
      84: 14000001     	b	0x88 <sgemm_full_blocked_8x8_prefetch+0x88>
      88: b85bc3a8     	ldur	w8, [x29, #-0x44]
      8c: b85fc3a9     	ldur	w9, [x29, #-0x4]
      90: 6b090108     	subs	w8, w8, w9
      94: 54000daa     	b.ge	0x248 <sgemm_full_blocked_8x8_prefetch+0x248>
      98: 14000001     	b	0x9c <sgemm_full_blocked_8x8_prefetch+0x9c>
      9c: b85fc3a8     	ldur	w8, [x29, #-0x4]
      a0: b85bc3a9     	ldur	w9, [x29, #-0x44]
      a4: 6b090108     	subs	w8, w8, w9
      a8: 71002108     	subs	w8, w8, #0x8
      ac: 540000ea     	b.ge	0xc8 <sgemm_full_blocked_8x8_prefetch+0xc8>
      b0: 14000001     	b	0xb4 <sgemm_full_blocked_8x8_prefetch+0xb4>
      b4: b85fc3a8     	ldur	w8, [x29, #-0x4]
      b8: b85bc3a9     	ldur	w9, [x29, #-0x44]
      bc: 6b090108     	subs	w8, w8, w9
      c0: b81a83a8     	stur	w8, [x29, #-0x58]
      c4: 14000004     	b	0xd4 <sgemm_full_blocked_8x8_prefetch+0xd4>
      c8: 52800108     	mov	w8, #0x8                // =8
      cc: b81a83a8     	stur	w8, [x29, #-0x58]
      d0: 14000001     	b	0xd4 <sgemm_full_blocked_8x8_prefetch+0xd4>
      d4: b85a83a8     	ldur	w8, [x29, #-0x58]
      d8: b81b83a8     	stur	w8, [x29, #-0x48]
      dc: b81b43bf     	stur	wzr, [x29, #-0x4c]
      e0: 14000001     	b	0xe4 <sgemm_full_blocked_8x8_prefetch+0xe4>
      e4: b85b43a8     	ldur	w8, [x29, #-0x4c]
      e8: b85f83a9     	ldur	w9, [x29, #-0x8]
      ec: 6b090108     	subs	w8, w8, w9
      f0: 54000a2a     	b.ge	0x234 <sgemm_full_blocked_8x8_prefetch+0x234>
      f4: 14000001     	b	0xf8 <sgemm_full_blocked_8x8_prefetch+0xf8>
      f8: b85f83a8     	ldur	w8, [x29, #-0x8]
      fc: b85b43a9     	ldur	w9, [x29, #-0x4c]
     100: 6b090108     	subs	w8, w8, w9
     104: 71002108     	subs	w8, w8, #0x8
     108: 540000ea     	b.ge	0x124 <sgemm_full_blocked_8x8_prefetch+0x124>
     10c: 14000001     	b	0x110 <sgemm_full_blocked_8x8_prefetch+0x110>
     110: b85f83a8     	ldur	w8, [x29, #-0x8]
     114: b85b43a9     	ldur	w9, [x29, #-0x4c]
     118: 6b090108     	subs	w8, w8, w9
     11c: b81a43a8     	stur	w8, [x29, #-0x5c]
     120: 14000004     	b	0x130 <sgemm_full_blocked_8x8_prefetch+0x130>
     124: 52800108     	mov	w8, #0x8                // =8
     128: b81a43a8     	stur	w8, [x29, #-0x5c]
     12c: 14000001     	b	0x130 <sgemm_full_blocked_8x8_prefetch+0x130>
     130: b85a43a8     	ldur	w8, [x29, #-0x5c]
     134: b81b03a8     	stur	w8, [x29, #-0x50]
     138: b85b83a8     	ldur	w8, [x29, #-0x48]
     13c: 71002108     	subs	w8, w8, #0x8
     140: 54000701     	b.ne	0x220 <sgemm_full_blocked_8x8_prefetch+0x220>
     144: 14000001     	b	0x148 <sgemm_full_blocked_8x8_prefetch+0x148>
     148: b85b03a8     	ldur	w8, [x29, #-0x50]
     14c: 71002108     	subs	w8, w8, #0x8
     150: 54000681     	b.ne	0x220 <sgemm_full_blocked_8x8_prefetch+0x220>
     154: 14000001     	b	0x158 <sgemm_full_blocked_8x8_prefetch+0x158>
     158: b81ac3bf     	stur	wzr, [x29, #-0x54]
     15c: 14000001     	b	0x160 <sgemm_full_blocked_8x8_prefetch+0x160>
     160: b85ac3a8     	ldur	w8, [x29, #-0x54]
     164: b85f43a9     	ldur	w9, [x29, #-0xc]
     168: 6b090108     	subs	w8, w8, w9
     16c: 5400036a     	b.ge	0x1d8 <sgemm_full_blocked_8x8_prefetch+0x1d8>
     170: 14000001     	b	0x174 <sgemm_full_blocked_8x8_prefetch+0x174>
     174: f85e83a8     	ldur	x8, [x29, #-0x18]
     178: b85bc3a9     	ldur	w9, [x29, #-0x44]
     17c: b85ac3aa     	ldur	w10, [x29, #-0x54]
     180: 0b0a0129     	add	w9, w9, w10
     184: b85f43aa     	ldur	w10, [x29, #-0xc]
     188: 1b0a7d2a     	mul	w10, w9, w10
     18c: 2a0a03e9     	mov	w9, w10
     190: 93407d29     	sxtw	x9, w9
     194: d37ef529     	lsl	x9, x9, #2
     198: f8a96900     	prfm	pldl1keep, [x8, x9]
     19c: f85e03a8     	ldur	x8, [x29, #-0x20]
     1a0: b85ac3a9     	ldur	w9, [x29, #-0x54]
     1a4: b85f83aa     	ldur	w10, [x29, #-0x8]
     1a8: 1b0a7d29     	mul	w9, w9, w10
     1ac: b85b43aa     	ldur	w10, [x29, #-0x4c]
     1b0: 0b0a012a     	add	w10, w9, w10
     1b4: 2a0a03e9     	mov	w9, w10
     1b8: 93407d29     	sxtw	x9, w9
     1bc: d37ef529     	lsl	x9, x9, #2
     1c0: f8a96900     	prfm	pldl1keep, [x8, x9]
     1c4: 14000001     	b	0x1c8 <sgemm_full_blocked_8x8_prefetch+0x1c8>
     1c8: b85ac3a8     	ldur	w8, [x29, #-0x54]
     1cc: 11000508     	add	w8, w8, #0x1
     1d0: b81ac3a8     	stur	w8, [x29, #-0x54]
     1d4: 17ffffe3     	b	0x160 <sgemm_full_blocked_8x8_prefetch+0x160>
     1d8: b85f43a0     	ldur	w0, [x29, #-0xc]
     1dc: f85e83a8     	ldur	x8, [x29, #-0x18]
     1e0: b85bc3a9     	ldur	w9, [x29, #-0x44]
     1e4: b85f43aa     	ldur	w10, [x29, #-0xc]
     1e8: 1b0a7d29     	mul	w9, w9, w10
     1ec: 8b29c901     	add	x1, x8, w9, sxtw #2
     1f0: f85e03a8     	ldur	x8, [x29, #-0x20]
     1f4: b89b43a9     	ldursw	x9, [x29, #-0x4c]
     1f8: 8b090902     	add	x2, x8, x9, lsl #2
     1fc: f85d83a8     	ldur	x8, [x29, #-0x28]
     200: b85bc3a9     	ldur	w9, [x29, #-0x44]
     204: b85f83aa     	ldur	w10, [x29, #-0x8]
     208: 1b0a7d29     	mul	w9, w9, w10
     20c: b85b43aa     	ldur	w10, [x29, #-0x4c]
     210: 0b0a0129     	add	w9, w9, w10
     214: 8b29c903     	add	x3, x8, w9, sxtw #2
     218: 94000011     	bl	0x25c <sgemm_micro_8x8_varK>
     21c: 14000001     	b	0x220 <sgemm_full_blocked_8x8_prefetch+0x220>
     220: 14000001     	b	0x224 <sgemm_full_blocked_8x8_prefetch+0x224>
     224: b85b43a8     	ldur	w8, [x29, #-0x4c]
     228: 11002108     	add	w8, w8, #0x8
     22c: b81b43a8     	stur	w8, [x29, #-0x4c]
     230: 17ffffad     	b	0xe4 <sgemm_full_blocked_8x8_prefetch+0xe4>
     234: 14000001     	b	0x238 <sgemm_full_blocked_8x8_prefetch+0x238>
     238: b85bc3a8     	ldur	w8, [x29, #-0x44]
     23c: 11002108     	add	w8, w8, #0x8
     240: b81bc3a8     	stur	w8, [x29, #-0x44]
     244: 17ffff91     	b	0x88 <sgemm_full_blocked_8x8_prefetch+0x88>
     248: f85d03a8     	ldur	x8, [x29, #-0x30]
     24c: 9100011f     	mov	sp, x8
     250: 910003bf     	mov	sp, x29
     254: a8c17bfd     	ldp	x29, x30, [sp], #0x10
     258: d65f03c0     	ret

000000000000025c <sgemm_micro_8x8_varK>:
     25c: d10603ff     	sub	sp, sp, #0x180
     260: f900bbfd     	str	x29, [sp, #0x170]
     264: 910543e8     	add	x8, sp, #0x150
     268: f90003e8     	str	x8, [sp]
     26c: b9016fe0     	str	w0, [sp, #0x16c]
     270: f9000901     	str	x1, [x8, #0x10]
     274: f9000502     	str	x2, [x8, #0x8]
     278: f9000103     	str	x3, [x8]
     27c: 2f00e400     	movi	d0, #0000000000000000
     280: bd000be0     	str	s0, [sp, #0x8]
     284: bd014fe0     	str	s0, [sp, #0x14c]
     288: bd014be0     	str	s0, [sp, #0x148]
     28c: bd0147e0     	str	s0, [sp, #0x144]
     290: bd0143e0     	str	s0, [sp, #0x140]
     294: bd013fe0     	str	s0, [sp, #0x13c]
     298: bd013be0     	str	s0, [sp, #0x138]
     29c: bd0137e0     	str	s0, [sp, #0x134]
     2a0: bd0133e0     	str	s0, [sp, #0x130]
     2a4: bd012fe0     	str	s0, [sp, #0x12c]
     2a8: bd012be0     	str	s0, [sp, #0x128]
     2ac: bd0127e0     	str	s0, [sp, #0x124]
     2b0: bd0123e0     	str	s0, [sp, #0x120]
     2b4: bd011fe0     	str	s0, [sp, #0x11c]
     2b8: bd011be0     	str	s0, [sp, #0x118]
     2bc: bd0117e0     	str	s0, [sp, #0x114]
     2c0: bd0113e0     	str	s0, [sp, #0x110]
     2c4: bd010fe0     	str	s0, [sp, #0x10c]
     2c8: bd010be0     	str	s0, [sp, #0x108]
     2cc: bd0107e0     	str	s0, [sp, #0x104]
     2d0: bd0103e0     	str	s0, [sp, #0x100]
     2d4: bd00ffe0     	str	s0, [sp, #0xfc]
     2d8: bd00fbe0     	str	s0, [sp, #0xf8]
     2dc: bd00f7e0     	str	s0, [sp, #0xf4]
     2e0: bd00f3e0     	str	s0, [sp, #0xf0]
     2e4: bd00efe0     	str	s0, [sp, #0xec]
     2e8: bd00ebe0     	str	s0, [sp, #0xe8]
     2ec: bd00e7e0     	str	s0, [sp, #0xe4]
     2f0: bd00e3e0     	str	s0, [sp, #0xe0]
     2f4: bd00dfe0     	str	s0, [sp, #0xdc]
     2f8: bd00dbe0     	str	s0, [sp, #0xd8]
     2fc: bd00d7e0     	str	s0, [sp, #0xd4]
     300: bd00d3e0     	str	s0, [sp, #0xd0]
     304: bd00cfe0     	str	s0, [sp, #0xcc]
     308: bd00cbe0     	str	s0, [sp, #0xc8]
     30c: bd00c7e0     	str	s0, [sp, #0xc4]
     310: bd00c3e0     	str	s0, [sp, #0xc0]
     314: bd00bfe0     	str	s0, [sp, #0xbc]
     318: bd00bbe0     	str	s0, [sp, #0xb8]
     31c: bd00b7e0     	str	s0, [sp, #0xb4]
     320: bd00b3e0     	str	s0, [sp, #0xb0]
     324: bd00afe0     	str	s0, [sp, #0xac]
     328: bd00abe0     	str	s0, [sp, #0xa8]
     32c: bd00a7e0     	str	s0, [sp, #0xa4]
     330: bd00a3e0     	str	s0, [sp, #0xa0]
     334: bd009fe0     	str	s0, [sp, #0x9c]
     338: bd009be0     	str	s0, [sp, #0x98]
     33c: bd0097e0     	str	s0, [sp, #0x94]
     340: bd0093e0     	str	s0, [sp, #0x90]
     344: bd008fe0     	str	s0, [sp, #0x8c]
     348: bd008be0     	str	s0, [sp, #0x88]
     34c: bd0087e0     	str	s0, [sp, #0x84]
     350: bd0083e0     	str	s0, [sp, #0x80]
     354: bd007fe0     	str	s0, [sp, #0x7c]
     358: bd007be0     	str	s0, [sp, #0x78]
     35c: bd0077e0     	str	s0, [sp, #0x74]
     360: bd0073e0     	str	s0, [sp, #0x70]
     364: bd006fe0     	str	s0, [sp, #0x6c]
     368: bd006be0     	str	s0, [sp, #0x68]
     36c: bd0067e0     	str	s0, [sp, #0x64]
     370: bd0063e0     	str	s0, [sp, #0x60]
     374: bd005fe0     	str	s0, [sp, #0x5c]
     378: bd005be0     	str	s0, [sp, #0x58]
     37c: bd0057e0     	str	s0, [sp, #0x54]
     380: bd0053e0     	str	s0, [sp, #0x50]
     384: b9004fff     	str	wzr, [sp, #0x4c]
     388: 14000001     	b	0x38c <sgemm_micro_8x8_varK+0x130>
     38c: b9404fe8     	ldr	w8, [sp, #0x4c]
     390: b9416fe9     	ldr	w9, [sp, #0x16c]
     394: 6b090108     	subs	w8, w8, w9
     398: 5400350a     	b.ge	0xa38 <sgemm_micro_8x8_varK+0x7dc>
     39c: 14000001     	b	0x3a0 <sgemm_micro_8x8_varK+0x144>
     3a0: f94003e8     	ldr	x8, [sp]
     3a4: f9400909     	ldr	x9, [x8, #0x10]
     3a8: b9404fea     	ldr	w10, [sp, #0x4c]
     3ac: 531d714a     	lsl	w10, w10, #3
     3b0: 1100014a     	add	w10, w10, #0x0
     3b4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3b8: bd004be0     	str	s0, [sp, #0x48]
     3bc: f9400909     	ldr	x9, [x8, #0x10]
     3c0: b9404fea     	ldr	w10, [sp, #0x4c]
     3c4: 531d714a     	lsl	w10, w10, #3
     3c8: 1100054a     	add	w10, w10, #0x1
     3cc: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3d0: bd0047e0     	str	s0, [sp, #0x44]
     3d4: f9400909     	ldr	x9, [x8, #0x10]
     3d8: b9404fea     	ldr	w10, [sp, #0x4c]
     3dc: 531d714a     	lsl	w10, w10, #3
     3e0: 1100094a     	add	w10, w10, #0x2
     3e4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3e8: bd0043e0     	str	s0, [sp, #0x40]
     3ec: f9400909     	ldr	x9, [x8, #0x10]
     3f0: b9404fea     	ldr	w10, [sp, #0x4c]
     3f4: 531d714a     	lsl	w10, w10, #3
     3f8: 11000d4a     	add	w10, w10, #0x3
     3fc: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     400: bd003fe0     	str	s0, [sp, #0x3c]
     404: f9400909     	ldr	x9, [x8, #0x10]
     408: b9404fea     	ldr	w10, [sp, #0x4c]
     40c: 531d714a     	lsl	w10, w10, #3
     410: 1100114a     	add	w10, w10, #0x4
     414: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     418: bd003be0     	str	s0, [sp, #0x38]
     41c: f9400909     	ldr	x9, [x8, #0x10]
     420: b9404fea     	ldr	w10, [sp, #0x4c]
     424: 531d714a     	lsl	w10, w10, #3
     428: 1100154a     	add	w10, w10, #0x5
     42c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     430: bd0037e0     	str	s0, [sp, #0x34]
     434: f9400909     	ldr	x9, [x8, #0x10]
     438: b9404fea     	ldr	w10, [sp, #0x4c]
     43c: 531d714a     	lsl	w10, w10, #3
     440: 1100194a     	add	w10, w10, #0x6
     444: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     448: bd0033e0     	str	s0, [sp, #0x30]
     44c: f9400909     	ldr	x9, [x8, #0x10]
     450: b9404fea     	ldr	w10, [sp, #0x4c]
     454: 531d714a     	lsl	w10, w10, #3
     458: 11001d4a     	add	w10, w10, #0x7
     45c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     460: bd002fe0     	str	s0, [sp, #0x2c]
     464: f9400509     	ldr	x9, [x8, #0x8]
     468: b9404fea     	ldr	w10, [sp, #0x4c]
     46c: 531d714a     	lsl	w10, w10, #3
     470: 1100014a     	add	w10, w10, #0x0
     474: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     478: bd002be0     	str	s0, [sp, #0x28]
     47c: f9400509     	ldr	x9, [x8, #0x8]
     480: b9404fea     	ldr	w10, [sp, #0x4c]
     484: 531d714a     	lsl	w10, w10, #3
     488: 1100054a     	add	w10, w10, #0x1
     48c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     490: bd0027e0     	str	s0, [sp, #0x24]
     494: f9400509     	ldr	x9, [x8, #0x8]
     498: b9404fea     	ldr	w10, [sp, #0x4c]
     49c: 531d714a     	lsl	w10, w10, #3
     4a0: 1100094a     	add	w10, w10, #0x2
     4a4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     4a8: bd0023e0     	str	s0, [sp, #0x20]
     4ac: f9400509     	ldr	x9, [x8, #0x8]
     4b0: b9404fea     	ldr	w10, [sp, #0x4c]
     4b4: 531d714a     	lsl	w10, w10, #3
     4b8: 11000d4a     	add	w10, w10, #0x3
     4bc: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     4c0: bd001fe0     	str	s0, [sp, #0x1c]
     4c4: f9400509     	ldr	x9, [x8, #0x8]
     4c8: b9404fea     	ldr	w10, [sp, #0x4c]
     4cc: 531d714a     	lsl	w10, w10, #3
     4d0: 1100114a     	add	w10, w10, #0x4
     4d4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     4d8: bd001be0     	str	s0, [sp, #0x18]
     4dc: f9400509     	ldr	x9, [x8, #0x8]
     4e0: b9404fea     	ldr	w10, [sp, #0x4c]
     4e4: 531d714a     	lsl	w10, w10, #3
     4e8: 1100154a     	add	w10, w10, #0x5
     4ec: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     4f0: bd0017e0     	str	s0, [sp, #0x14]
     4f4: f9400509     	ldr	x9, [x8, #0x8]
     4f8: b9404fea     	ldr	w10, [sp, #0x4c]
     4fc: 531d714a     	lsl	w10, w10, #3
     500: 1100194a     	add	w10, w10, #0x6
     504: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     508: bd0013e0     	str	s0, [sp, #0x10]
     50c: f9400508     	ldr	x8, [x8, #0x8]
     510: b9404fe9     	ldr	w9, [sp, #0x4c]
     514: 531d7129     	lsl	w9, w9, #3
     518: 11001d29     	add	w9, w9, #0x7
     51c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     520: bd000fe0     	str	s0, [sp, #0xc]
     524: bd404be0     	ldr	s0, [sp, #0x48]
     528: bd402be1     	ldr	s1, [sp, #0x28]
     52c: bd414fe2     	ldr	s2, [sp, #0x14c]
     530: 1f010800     	fmadd	s0, s0, s1, s2
     534: bd014fe0     	str	s0, [sp, #0x14c]
     538: bd404be0     	ldr	s0, [sp, #0x48]
     53c: bd4027e1     	ldr	s1, [sp, #0x24]
     540: bd414be2     	ldr	s2, [sp, #0x148]
     544: 1f010800     	fmadd	s0, s0, s1, s2
     548: bd014be0     	str	s0, [sp, #0x148]
     54c: bd404be0     	ldr	s0, [sp, #0x48]
     550: bd4023e1     	ldr	s1, [sp, #0x20]
     554: bd4147e2     	ldr	s2, [sp, #0x144]
     558: 1f010800     	fmadd	s0, s0, s1, s2
     55c: bd0147e0     	str	s0, [sp, #0x144]
     560: bd404be0     	ldr	s0, [sp, #0x48]
     564: bd401fe1     	ldr	s1, [sp, #0x1c]
     568: bd4143e2     	ldr	s2, [sp, #0x140]
     56c: 1f010800     	fmadd	s0, s0, s1, s2
     570: bd0143e0     	str	s0, [sp, #0x140]
     574: bd404be0     	ldr	s0, [sp, #0x48]
     578: bd401be1     	ldr	s1, [sp, #0x18]
     57c: bd413fe2     	ldr	s2, [sp, #0x13c]
     580: 1f010800     	fmadd	s0, s0, s1, s2
     584: bd013fe0     	str	s0, [sp, #0x13c]
     588: bd404be0     	ldr	s0, [sp, #0x48]
     58c: bd4017e1     	ldr	s1, [sp, #0x14]
     590: bd413be2     	ldr	s2, [sp, #0x138]
     594: 1f010800     	fmadd	s0, s0, s1, s2
     598: bd013be0     	str	s0, [sp, #0x138]
     59c: bd404be0     	ldr	s0, [sp, #0x48]
     5a0: bd4013e1     	ldr	s1, [sp, #0x10]
     5a4: bd4137e2     	ldr	s2, [sp, #0x134]
     5a8: 1f010800     	fmadd	s0, s0, s1, s2
     5ac: bd0137e0     	str	s0, [sp, #0x134]
     5b0: bd404be0     	ldr	s0, [sp, #0x48]
     5b4: bd400fe1     	ldr	s1, [sp, #0xc]
     5b8: bd4133e2     	ldr	s2, [sp, #0x130]
     5bc: 1f010800     	fmadd	s0, s0, s1, s2
     5c0: bd0133e0     	str	s0, [sp, #0x130]
     5c4: bd4047e0     	ldr	s0, [sp, #0x44]
     5c8: bd402be1     	ldr	s1, [sp, #0x28]
     5cc: bd412fe2     	ldr	s2, [sp, #0x12c]
     5d0: 1f010800     	fmadd	s0, s0, s1, s2
     5d4: bd012fe0     	str	s0, [sp, #0x12c]
     5d8: bd4047e0     	ldr	s0, [sp, #0x44]
     5dc: bd4027e1     	ldr	s1, [sp, #0x24]
     5e0: bd412be2     	ldr	s2, [sp, #0x128]
     5e4: 1f010800     	fmadd	s0, s0, s1, s2
     5e8: bd012be0     	str	s0, [sp, #0x128]
     5ec: bd4047e0     	ldr	s0, [sp, #0x44]
     5f0: bd4023e1     	ldr	s1, [sp, #0x20]
     5f4: bd4127e2     	ldr	s2, [sp, #0x124]
     5f8: 1f010800     	fmadd	s0, s0, s1, s2
     5fc: bd0127e0     	str	s0, [sp, #0x124]
     600: bd4047e0     	ldr	s0, [sp, #0x44]
     604: bd401fe1     	ldr	s1, [sp, #0x1c]
     608: bd4123e2     	ldr	s2, [sp, #0x120]
     60c: 1f010800     	fmadd	s0, s0, s1, s2
     610: bd0123e0     	str	s0, [sp, #0x120]
     614: bd4047e0     	ldr	s0, [sp, #0x44]
     618: bd401be1     	ldr	s1, [sp, #0x18]
     61c: bd411fe2     	ldr	s2, [sp, #0x11c]
     620: 1f010800     	fmadd	s0, s0, s1, s2
     624: bd011fe0     	str	s0, [sp, #0x11c]
     628: bd4047e0     	ldr	s0, [sp, #0x44]
     62c: bd4017e1     	ldr	s1, [sp, #0x14]
     630: bd411be2     	ldr	s2, [sp, #0x118]
     634: 1f010800     	fmadd	s0, s0, s1, s2
     638: bd011be0     	str	s0, [sp, #0x118]
     63c: bd4047e0     	ldr	s0, [sp, #0x44]
     640: bd4013e1     	ldr	s1, [sp, #0x10]
     644: bd4117e2     	ldr	s2, [sp, #0x114]
     648: 1f010800     	fmadd	s0, s0, s1, s2
     64c: bd0117e0     	str	s0, [sp, #0x114]
     650: bd4047e0     	ldr	s0, [sp, #0x44]
     654: bd400fe1     	ldr	s1, [sp, #0xc]
     658: bd4113e2     	ldr	s2, [sp, #0x110]
     65c: 1f010800     	fmadd	s0, s0, s1, s2
     660: bd0113e0     	str	s0, [sp, #0x110]
     664: bd4043e0     	ldr	s0, [sp, #0x40]
     668: bd402be1     	ldr	s1, [sp, #0x28]
     66c: bd410fe2     	ldr	s2, [sp, #0x10c]
     670: 1f010800     	fmadd	s0, s0, s1, s2
     674: bd010fe0     	str	s0, [sp, #0x10c]
     678: bd4043e0     	ldr	s0, [sp, #0x40]
     67c: bd4027e1     	ldr	s1, [sp, #0x24]
     680: bd410be2     	ldr	s2, [sp, #0x108]
     684: 1f010800     	fmadd	s0, s0, s1, s2
     688: bd010be0     	str	s0, [sp, #0x108]
     68c: bd4043e0     	ldr	s0, [sp, #0x40]
     690: bd4023e1     	ldr	s1, [sp, #0x20]
     694: bd4107e2     	ldr	s2, [sp, #0x104]
     698: 1f010800     	fmadd	s0, s0, s1, s2
     69c: bd0107e0     	str	s0, [sp, #0x104]
     6a0: bd4043e0     	ldr	s0, [sp, #0x40]
     6a4: bd401fe1     	ldr	s1, [sp, #0x1c]
     6a8: bd4103e2     	ldr	s2, [sp, #0x100]
     6ac: 1f010800     	fmadd	s0, s0, s1, s2
     6b0: bd0103e0     	str	s0, [sp, #0x100]
     6b4: bd4043e0     	ldr	s0, [sp, #0x40]
     6b8: bd401be1     	ldr	s1, [sp, #0x18]
     6bc: bd40ffe2     	ldr	s2, [sp, #0xfc]
     6c0: 1f010800     	fmadd	s0, s0, s1, s2
     6c4: bd00ffe0     	str	s0, [sp, #0xfc]
     6c8: bd4043e0     	ldr	s0, [sp, #0x40]
     6cc: bd4017e1     	ldr	s1, [sp, #0x14]
     6d0: bd40fbe2     	ldr	s2, [sp, #0xf8]
     6d4: 1f010800     	fmadd	s0, s0, s1, s2
     6d8: bd00fbe0     	str	s0, [sp, #0xf8]
     6dc: bd4043e0     	ldr	s0, [sp, #0x40]
     6e0: bd4013e1     	ldr	s1, [sp, #0x10]
     6e4: bd40f7e2     	ldr	s2, [sp, #0xf4]
     6e8: 1f010800     	fmadd	s0, s0, s1, s2
     6ec: bd00f7e0     	str	s0, [sp, #0xf4]
     6f0: bd4043e0     	ldr	s0, [sp, #0x40]
     6f4: bd400fe1     	ldr	s1, [sp, #0xc]
     6f8: bd40f3e2     	ldr	s2, [sp, #0xf0]
     6fc: 1f010800     	fmadd	s0, s0, s1, s2
     700: bd00f3e0     	str	s0, [sp, #0xf0]
     704: bd403fe0     	ldr	s0, [sp, #0x3c]
     708: bd402be1     	ldr	s1, [sp, #0x28]
     70c: bd40efe2     	ldr	s2, [sp, #0xec]
     710: 1f010800     	fmadd	s0, s0, s1, s2
     714: bd00efe0     	str	s0, [sp, #0xec]
     718: bd403fe0     	ldr	s0, [sp, #0x3c]
     71c: bd4027e1     	ldr	s1, [sp, #0x24]
     720: bd40ebe2     	ldr	s2, [sp, #0xe8]
     724: 1f010800     	fmadd	s0, s0, s1, s2
     728: bd00ebe0     	str	s0, [sp, #0xe8]
     72c: bd403fe0     	ldr	s0, [sp, #0x3c]
     730: bd4023e1     	ldr	s1, [sp, #0x20]
     734: bd40e7e2     	ldr	s2, [sp, #0xe4]
     738: 1f010800     	fmadd	s0, s0, s1, s2
     73c: bd00e7e0     	str	s0, [sp, #0xe4]
     740: bd403fe0     	ldr	s0, [sp, #0x3c]
     744: bd401fe1     	ldr	s1, [sp, #0x1c]
     748: bd40e3e2     	ldr	s2, [sp, #0xe0]
     74c: 1f010800     	fmadd	s0, s0, s1, s2
     750: bd00e3e0     	str	s0, [sp, #0xe0]
     754: bd403fe0     	ldr	s0, [sp, #0x3c]
     758: bd401be1     	ldr	s1, [sp, #0x18]
     75c: bd40dfe2     	ldr	s2, [sp, #0xdc]
     760: 1f010800     	fmadd	s0, s0, s1, s2
     764: bd00dfe0     	str	s0, [sp, #0xdc]
     768: bd403fe0     	ldr	s0, [sp, #0x3c]
     76c: bd4017e1     	ldr	s1, [sp, #0x14]
     770: bd40dbe2     	ldr	s2, [sp, #0xd8]
     774: 1f010800     	fmadd	s0, s0, s1, s2
     778: bd00dbe0     	str	s0, [sp, #0xd8]
     77c: bd403fe0     	ldr	s0, [sp, #0x3c]
     780: bd4013e1     	ldr	s1, [sp, #0x10]
     784: bd40d7e2     	ldr	s2, [sp, #0xd4]
     788: 1f010800     	fmadd	s0, s0, s1, s2
     78c: bd00d7e0     	str	s0, [sp, #0xd4]
     790: bd403fe0     	ldr	s0, [sp, #0x3c]
     794: bd400fe1     	ldr	s1, [sp, #0xc]
     798: bd40d3e2     	ldr	s2, [sp, #0xd0]
     79c: 1f010800     	fmadd	s0, s0, s1, s2
     7a0: bd00d3e0     	str	s0, [sp, #0xd0]
     7a4: bd403be0     	ldr	s0, [sp, #0x38]
     7a8: bd402be1     	ldr	s1, [sp, #0x28]
     7ac: bd40cfe2     	ldr	s2, [sp, #0xcc]
     7b0: 1f010800     	fmadd	s0, s0, s1, s2
     7b4: bd00cfe0     	str	s0, [sp, #0xcc]
     7b8: bd403be0     	ldr	s0, [sp, #0x38]
     7bc: bd4027e1     	ldr	s1, [sp, #0x24]
     7c0: bd40cbe2     	ldr	s2, [sp, #0xc8]
     7c4: 1f010800     	fmadd	s0, s0, s1, s2
     7c8: bd00cbe0     	str	s0, [sp, #0xc8]
     7cc: bd403be0     	ldr	s0, [sp, #0x38]
     7d0: bd4023e1     	ldr	s1, [sp, #0x20]
     7d4: bd40c7e2     	ldr	s2, [sp, #0xc4]
     7d8: 1f010800     	fmadd	s0, s0, s1, s2
     7dc: bd00c7e0     	str	s0, [sp, #0xc4]
     7e0: bd403be0     	ldr	s0, [sp, #0x38]
     7e4: bd401fe1     	ldr	s1, [sp, #0x1c]
     7e8: bd40c3e2     	ldr	s2, [sp, #0xc0]
     7ec: 1f010800     	fmadd	s0, s0, s1, s2
     7f0: bd00c3e0     	str	s0, [sp, #0xc0]
     7f4: bd403be0     	ldr	s0, [sp, #0x38]
     7f8: bd401be1     	ldr	s1, [sp, #0x18]
     7fc: bd40bfe2     	ldr	s2, [sp, #0xbc]
     800: 1f010800     	fmadd	s0, s0, s1, s2
     804: bd00bfe0     	str	s0, [sp, #0xbc]
     808: bd403be0     	ldr	s0, [sp, #0x38]
     80c: bd4017e1     	ldr	s1, [sp, #0x14]
     810: bd40bbe2     	ldr	s2, [sp, #0xb8]
     814: 1f010800     	fmadd	s0, s0, s1, s2
     818: bd00bbe0     	str	s0, [sp, #0xb8]
     81c: bd403be0     	ldr	s0, [sp, #0x38]
     820: bd4013e1     	ldr	s1, [sp, #0x10]
     824: bd40b7e2     	ldr	s2, [sp, #0xb4]
     828: 1f010800     	fmadd	s0, s0, s1, s2
     82c: bd00b7e0     	str	s0, [sp, #0xb4]
     830: bd403be0     	ldr	s0, [sp, #0x38]
     834: bd400fe1     	ldr	s1, [sp, #0xc]
     838: bd40b3e2     	ldr	s2, [sp, #0xb0]
     83c: 1f010800     	fmadd	s0, s0, s1, s2
     840: bd00b3e0     	str	s0, [sp, #0xb0]
     844: bd4037e0     	ldr	s0, [sp, #0x34]
     848: bd402be1     	ldr	s1, [sp, #0x28]
     84c: bd40afe2     	ldr	s2, [sp, #0xac]
     850: 1f010800     	fmadd	s0, s0, s1, s2
     854: bd00afe0     	str	s0, [sp, #0xac]
     858: bd4037e0     	ldr	s0, [sp, #0x34]
     85c: bd4027e1     	ldr	s1, [sp, #0x24]
     860: bd40abe2     	ldr	s2, [sp, #0xa8]
     864: 1f010800     	fmadd	s0, s0, s1, s2
     868: bd00abe0     	str	s0, [sp, #0xa8]
     86c: bd4037e0     	ldr	s0, [sp, #0x34]
     870: bd4023e1     	ldr	s1, [sp, #0x20]
     874: bd40a7e2     	ldr	s2, [sp, #0xa4]
     878: 1f010800     	fmadd	s0, s0, s1, s2
     87c: bd00a7e0     	str	s0, [sp, #0xa4]
     880: bd4037e0     	ldr	s0, [sp, #0x34]
     884: bd401fe1     	ldr	s1, [sp, #0x1c]
     888: bd40a3e2     	ldr	s2, [sp, #0xa0]
     88c: 1f010800     	fmadd	s0, s0, s1, s2
     890: bd00a3e0     	str	s0, [sp, #0xa0]
     894: bd4037e0     	ldr	s0, [sp, #0x34]
     898: bd401be1     	ldr	s1, [sp, #0x18]
     89c: bd409fe2     	ldr	s2, [sp, #0x9c]
     8a0: 1f010800     	fmadd	s0, s0, s1, s2
     8a4: bd009fe0     	str	s0, [sp, #0x9c]
     8a8: bd4037e0     	ldr	s0, [sp, #0x34]
     8ac: bd4017e1     	ldr	s1, [sp, #0x14]
     8b0: bd409be2     	ldr	s2, [sp, #0x98]
     8b4: 1f010800     	fmadd	s0, s0, s1, s2
     8b8: bd009be0     	str	s0, [sp, #0x98]
     8bc: bd4037e0     	ldr	s0, [sp, #0x34]
     8c0: bd4013e1     	ldr	s1, [sp, #0x10]
     8c4: bd4097e2     	ldr	s2, [sp, #0x94]
     8c8: 1f010800     	fmadd	s0, s0, s1, s2
     8cc: bd0097e0     	str	s0, [sp, #0x94]
     8d0: bd4037e0     	ldr	s0, [sp, #0x34]
     8d4: bd400fe1     	ldr	s1, [sp, #0xc]
     8d8: bd4093e2     	ldr	s2, [sp, #0x90]
     8dc: 1f010800     	fmadd	s0, s0, s1, s2
     8e0: bd0093e0     	str	s0, [sp, #0x90]
     8e4: bd4033e0     	ldr	s0, [sp, #0x30]
     8e8: bd402be1     	ldr	s1, [sp, #0x28]
     8ec: bd408fe2     	ldr	s2, [sp, #0x8c]
     8f0: 1f010800     	fmadd	s0, s0, s1, s2
     8f4: bd008fe0     	str	s0, [sp, #0x8c]
     8f8: bd4033e0     	ldr	s0, [sp, #0x30]
     8fc: bd4027e1     	ldr	s1, [sp, #0x24]
     900: bd408be2     	ldr	s2, [sp, #0x88]
     904: 1f010800     	fmadd	s0, s0, s1, s2
     908: bd008be0     	str	s0, [sp, #0x88]
     90c: bd4033e0     	ldr	s0, [sp, #0x30]
     910: bd4023e1     	ldr	s1, [sp, #0x20]
     914: bd4087e2     	ldr	s2, [sp, #0x84]
     918: 1f010800     	fmadd	s0, s0, s1, s2
     91c: bd0087e0     	str	s0, [sp, #0x84]
     920: bd4033e0     	ldr	s0, [sp, #0x30]
     924: bd401fe1     	ldr	s1, [sp, #0x1c]
     928: bd4083e2     	ldr	s2, [sp, #0x80]
     92c: 1f010800     	fmadd	s0, s0, s1, s2
     930: bd0083e0     	str	s0, [sp, #0x80]
     934: bd4033e0     	ldr	s0, [sp, #0x30]
     938: bd401be1     	ldr	s1, [sp, #0x18]
     93c: bd407fe2     	ldr	s2, [sp, #0x7c]
     940: 1f010800     	fmadd	s0, s0, s1, s2
     944: bd007fe0     	str	s0, [sp, #0x7c]
     948: bd4033e0     	ldr	s0, [sp, #0x30]
     94c: bd4017e1     	ldr	s1, [sp, #0x14]
     950: bd407be2     	ldr	s2, [sp, #0x78]
     954: 1f010800     	fmadd	s0, s0, s1, s2
     958: bd007be0     	str	s0, [sp, #0x78]
     95c: bd4033e0     	ldr	s0, [sp, #0x30]
     960: bd4013e1     	ldr	s1, [sp, #0x10]
     964: bd4077e2     	ldr	s2, [sp, #0x74]
     968: 1f010800     	fmadd	s0, s0, s1, s2
     96c: bd0077e0     	str	s0, [sp, #0x74]
     970: bd4033e0     	ldr	s0, [sp, #0x30]
     974: bd400fe1     	ldr	s1, [sp, #0xc]
     978: bd4073e2     	ldr	s2, [sp, #0x70]
     97c: 1f010800     	fmadd	s0, s0, s1, s2
     980: bd0073e0     	str	s0, [sp, #0x70]
     984: bd402fe0     	ldr	s0, [sp, #0x2c]
     988: bd402be1     	ldr	s1, [sp, #0x28]
     98c: bd406fe2     	ldr	s2, [sp, #0x6c]
     990: 1f010800     	fmadd	s0, s0, s1, s2
     994: bd006fe0     	str	s0, [sp, #0x6c]
     998: bd402fe0     	ldr	s0, [sp, #0x2c]
     99c: bd4027e1     	ldr	s1, [sp, #0x24]
     9a0: bd406be2     	ldr	s2, [sp, #0x68]
     9a4: 1f010800     	fmadd	s0, s0, s1, s2
     9a8: bd006be0     	str	s0, [sp, #0x68]
     9ac: bd402fe0     	ldr	s0, [sp, #0x2c]
     9b0: bd4023e1     	ldr	s1, [sp, #0x20]
     9b4: bd4067e2     	ldr	s2, [sp, #0x64]
     9b8: 1f010800     	fmadd	s0, s0, s1, s2
     9bc: bd0067e0     	str	s0, [sp, #0x64]
     9c0: bd402fe0     	ldr	s0, [sp, #0x2c]
     9c4: bd401fe1     	ldr	s1, [sp, #0x1c]
     9c8: bd4063e2     	ldr	s2, [sp, #0x60]
     9cc: 1f010800     	fmadd	s0, s0, s1, s2
     9d0: bd0063e0     	str	s0, [sp, #0x60]
     9d4: bd402fe0     	ldr	s0, [sp, #0x2c]
     9d8: bd401be1     	ldr	s1, [sp, #0x18]
     9dc: bd405fe2     	ldr	s2, [sp, #0x5c]
     9e0: 1f010800     	fmadd	s0, s0, s1, s2
     9e4: bd005fe0     	str	s0, [sp, #0x5c]
     9e8: bd402fe0     	ldr	s0, [sp, #0x2c]
     9ec: bd4017e1     	ldr	s1, [sp, #0x14]
     9f0: bd405be2     	ldr	s2, [sp, #0x58]
     9f4: 1f010800     	fmadd	s0, s0, s1, s2
     9f8: bd005be0     	str	s0, [sp, #0x58]
     9fc: bd402fe0     	ldr	s0, [sp, #0x2c]
     a00: bd4013e1     	ldr	s1, [sp, #0x10]
     a04: bd4057e2     	ldr	s2, [sp, #0x54]
     a08: 1f010800     	fmadd	s0, s0, s1, s2
     a0c: bd0057e0     	str	s0, [sp, #0x54]
     a10: bd402fe0     	ldr	s0, [sp, #0x2c]
     a14: bd400fe1     	ldr	s1, [sp, #0xc]
     a18: bd4053e2     	ldr	s2, [sp, #0x50]
     a1c: 1f010800     	fmadd	s0, s0, s1, s2
     a20: bd0053e0     	str	s0, [sp, #0x50]
     a24: 14000001     	b	0xa28 <sgemm_micro_8x8_varK+0x7cc>
     a28: b9404fe8     	ldr	w8, [sp, #0x4c]
     a2c: 11000508     	add	w8, w8, #0x1
     a30: b9004fe8     	str	w8, [sp, #0x4c]
     a34: 17fffe56     	b	0x38c <sgemm_micro_8x8_varK+0x130>
     a38: f94003e8     	ldr	x8, [sp]
     a3c: bd414fe0     	ldr	s0, [sp, #0x14c]
     a40: f9400109     	ldr	x9, [x8]
     a44: bd000120     	str	s0, [x9]
     a48: bd414be0     	ldr	s0, [sp, #0x148]
     a4c: f9400109     	ldr	x9, [x8]
     a50: bd000520     	str	s0, [x9, #0x4]
     a54: bd4147e0     	ldr	s0, [sp, #0x144]
     a58: f9400109     	ldr	x9, [x8]
     a5c: bd000920     	str	s0, [x9, #0x8]
     a60: bd4143e0     	ldr	s0, [sp, #0x140]
     a64: f9400109     	ldr	x9, [x8]
     a68: bd000d20     	str	s0, [x9, #0xc]
     a6c: bd413fe0     	ldr	s0, [sp, #0x13c]
     a70: f9400109     	ldr	x9, [x8]
     a74: bd001120     	str	s0, [x9, #0x10]
     a78: bd413be0     	ldr	s0, [sp, #0x138]
     a7c: f9400109     	ldr	x9, [x8]
     a80: bd001520     	str	s0, [x9, #0x14]
     a84: bd4137e0     	ldr	s0, [sp, #0x134]
     a88: f9400109     	ldr	x9, [x8]
     a8c: bd001920     	str	s0, [x9, #0x18]
     a90: bd4133e0     	ldr	s0, [sp, #0x130]
     a94: f9400109     	ldr	x9, [x8]
     a98: bd001d20     	str	s0, [x9, #0x1c]
     a9c: bd412fe0     	ldr	s0, [sp, #0x12c]
     aa0: f9400109     	ldr	x9, [x8]
     aa4: bd002120     	str	s0, [x9, #0x20]
     aa8: bd412be0     	ldr	s0, [sp, #0x128]
     aac: f9400109     	ldr	x9, [x8]
     ab0: bd002520     	str	s0, [x9, #0x24]
     ab4: bd4127e0     	ldr	s0, [sp, #0x124]
     ab8: f9400109     	ldr	x9, [x8]
     abc: bd002920     	str	s0, [x9, #0x28]
     ac0: bd4123e0     	ldr	s0, [sp, #0x120]
     ac4: f9400109     	ldr	x9, [x8]
     ac8: bd002d20     	str	s0, [x9, #0x2c]
     acc: bd411fe0     	ldr	s0, [sp, #0x11c]
     ad0: f9400109     	ldr	x9, [x8]
     ad4: bd003120     	str	s0, [x9, #0x30]
     ad8: bd411be0     	ldr	s0, [sp, #0x118]
     adc: f9400109     	ldr	x9, [x8]
     ae0: bd003520     	str	s0, [x9, #0x34]
     ae4: bd4117e0     	ldr	s0, [sp, #0x114]
     ae8: f9400109     	ldr	x9, [x8]
     aec: bd003920     	str	s0, [x9, #0x38]
     af0: bd4113e0     	ldr	s0, [sp, #0x110]
     af4: f9400109     	ldr	x9, [x8]
     af8: bd003d20     	str	s0, [x9, #0x3c]
     afc: bd410fe0     	ldr	s0, [sp, #0x10c]
     b00: f9400109     	ldr	x9, [x8]
     b04: bd004120     	str	s0, [x9, #0x40]
     b08: bd410be0     	ldr	s0, [sp, #0x108]
     b0c: f9400109     	ldr	x9, [x8]
     b10: bd004520     	str	s0, [x9, #0x44]
     b14: bd4107e0     	ldr	s0, [sp, #0x104]
     b18: f9400109     	ldr	x9, [x8]
     b1c: bd004920     	str	s0, [x9, #0x48]
     b20: bd4103e0     	ldr	s0, [sp, #0x100]
     b24: f9400109     	ldr	x9, [x8]
     b28: bd004d20     	str	s0, [x9, #0x4c]
     b2c: bd40ffe0     	ldr	s0, [sp, #0xfc]
     b30: f9400109     	ldr	x9, [x8]
     b34: bd005120     	str	s0, [x9, #0x50]
     b38: bd40fbe0     	ldr	s0, [sp, #0xf8]
     b3c: f9400109     	ldr	x9, [x8]
     b40: bd005520     	str	s0, [x9, #0x54]
     b44: bd40f7e0     	ldr	s0, [sp, #0xf4]
     b48: f9400109     	ldr	x9, [x8]
     b4c: bd005920     	str	s0, [x9, #0x58]
     b50: bd40f3e0     	ldr	s0, [sp, #0xf0]
     b54: f9400109     	ldr	x9, [x8]
     b58: bd005d20     	str	s0, [x9, #0x5c]
     b5c: bd40efe0     	ldr	s0, [sp, #0xec]
     b60: f9400109     	ldr	x9, [x8]
     b64: bd006120     	str	s0, [x9, #0x60]
     b68: bd40ebe0     	ldr	s0, [sp, #0xe8]
     b6c: f9400109     	ldr	x9, [x8]
     b70: bd006520     	str	s0, [x9, #0x64]
     b74: bd40e7e0     	ldr	s0, [sp, #0xe4]
     b78: f9400109     	ldr	x9, [x8]
     b7c: bd006920     	str	s0, [x9, #0x68]
     b80: bd40e3e0     	ldr	s0, [sp, #0xe0]
     b84: f9400109     	ldr	x9, [x8]
     b88: bd006d20     	str	s0, [x9, #0x6c]
     b8c: bd40dfe0     	ldr	s0, [sp, #0xdc]
     b90: f9400109     	ldr	x9, [x8]
     b94: bd007120     	str	s0, [x9, #0x70]
     b98: bd40dbe0     	ldr	s0, [sp, #0xd8]
     b9c: f9400109     	ldr	x9, [x8]
     ba0: bd007520     	str	s0, [x9, #0x74]
     ba4: bd40d7e0     	ldr	s0, [sp, #0xd4]
     ba8: f9400109     	ldr	x9, [x8]
     bac: bd007920     	str	s0, [x9, #0x78]
     bb0: bd40d3e0     	ldr	s0, [sp, #0xd0]
     bb4: f9400109     	ldr	x9, [x8]
     bb8: bd007d20     	str	s0, [x9, #0x7c]
     bbc: bd40cfe0     	ldr	s0, [sp, #0xcc]
     bc0: f9400109     	ldr	x9, [x8]
     bc4: bd008120     	str	s0, [x9, #0x80]
     bc8: bd40cbe0     	ldr	s0, [sp, #0xc8]
     bcc: f9400109     	ldr	x9, [x8]
     bd0: bd008520     	str	s0, [x9, #0x84]
     bd4: bd40c7e0     	ldr	s0, [sp, #0xc4]
     bd8: f9400109     	ldr	x9, [x8]
     bdc: bd008920     	str	s0, [x9, #0x88]
     be0: bd40c3e0     	ldr	s0, [sp, #0xc0]
     be4: f9400109     	ldr	x9, [x8]
     be8: bd008d20     	str	s0, [x9, #0x8c]
     bec: bd40bfe0     	ldr	s0, [sp, #0xbc]
     bf0: f9400109     	ldr	x9, [x8]
     bf4: bd009120     	str	s0, [x9, #0x90]
     bf8: bd40bbe0     	ldr	s0, [sp, #0xb8]
     bfc: f9400109     	ldr	x9, [x8]
     c00: bd009520     	str	s0, [x9, #0x94]
     c04: bd40b7e0     	ldr	s0, [sp, #0xb4]
     c08: f9400109     	ldr	x9, [x8]
     c0c: bd009920     	str	s0, [x9, #0x98]
     c10: bd40b3e0     	ldr	s0, [sp, #0xb0]
     c14: f9400109     	ldr	x9, [x8]
     c18: bd009d20     	str	s0, [x9, #0x9c]
     c1c: bd40afe0     	ldr	s0, [sp, #0xac]
     c20: f9400109     	ldr	x9, [x8]
     c24: bd00a120     	str	s0, [x9, #0xa0]
     c28: bd40abe0     	ldr	s0, [sp, #0xa8]
     c2c: f9400109     	ldr	x9, [x8]
     c30: bd00a520     	str	s0, [x9, #0xa4]
     c34: bd40a7e0     	ldr	s0, [sp, #0xa4]
     c38: f9400109     	ldr	x9, [x8]
     c3c: bd00a920     	str	s0, [x9, #0xa8]
     c40: bd40a3e0     	ldr	s0, [sp, #0xa0]
     c44: f9400109     	ldr	x9, [x8]
     c48: bd00ad20     	str	s0, [x9, #0xac]
     c4c: bd409fe0     	ldr	s0, [sp, #0x9c]
     c50: f9400109     	ldr	x9, [x8]
     c54: bd00b120     	str	s0, [x9, #0xb0]
     c58: bd409be0     	ldr	s0, [sp, #0x98]
     c5c: f9400109     	ldr	x9, [x8]
     c60: bd00b520     	str	s0, [x9, #0xb4]
     c64: bd4097e0     	ldr	s0, [sp, #0x94]
     c68: f9400109     	ldr	x9, [x8]
     c6c: bd00b920     	str	s0, [x9, #0xb8]
     c70: bd4093e0     	ldr	s0, [sp, #0x90]
     c74: f9400109     	ldr	x9, [x8]
     c78: bd00bd20     	str	s0, [x9, #0xbc]
     c7c: bd408fe0     	ldr	s0, [sp, #0x8c]
     c80: f9400109     	ldr	x9, [x8]
     c84: bd00c120     	str	s0, [x9, #0xc0]
     c88: bd408be0     	ldr	s0, [sp, #0x88]
     c8c: f9400109     	ldr	x9, [x8]
     c90: bd00c520     	str	s0, [x9, #0xc4]
     c94: bd4087e0     	ldr	s0, [sp, #0x84]
     c98: f9400109     	ldr	x9, [x8]
     c9c: bd00c920     	str	s0, [x9, #0xc8]
     ca0: bd4083e0     	ldr	s0, [sp, #0x80]
     ca4: f9400109     	ldr	x9, [x8]
     ca8: bd00cd20     	str	s0, [x9, #0xcc]
     cac: bd407fe0     	ldr	s0, [sp, #0x7c]
     cb0: f9400109     	ldr	x9, [x8]
     cb4: bd00d120     	str	s0, [x9, #0xd0]
     cb8: bd407be0     	ldr	s0, [sp, #0x78]
     cbc: f9400109     	ldr	x9, [x8]
     cc0: bd00d520     	str	s0, [x9, #0xd4]
     cc4: bd4077e0     	ldr	s0, [sp, #0x74]
     cc8: f9400109     	ldr	x9, [x8]
     ccc: bd00d920     	str	s0, [x9, #0xd8]
     cd0: bd4073e0     	ldr	s0, [sp, #0x70]
     cd4: f9400109     	ldr	x9, [x8]
     cd8: bd00dd20     	str	s0, [x9, #0xdc]
     cdc: bd406fe0     	ldr	s0, [sp, #0x6c]
     ce0: f9400109     	ldr	x9, [x8]
     ce4: bd00e120     	str	s0, [x9, #0xe0]
     ce8: bd406be0     	ldr	s0, [sp, #0x68]
     cec: f9400109     	ldr	x9, [x8]
     cf0: bd00e520     	str	s0, [x9, #0xe4]
     cf4: bd4067e0     	ldr	s0, [sp, #0x64]
     cf8: f9400109     	ldr	x9, [x8]
     cfc: bd00e920     	str	s0, [x9, #0xe8]
     d00: bd4063e0     	ldr	s0, [sp, #0x60]
     d04: f9400109     	ldr	x9, [x8]
     d08: bd00ed20     	str	s0, [x9, #0xec]
     d0c: bd405fe0     	ldr	s0, [sp, #0x5c]
     d10: f9400109     	ldr	x9, [x8]
     d14: bd00f120     	str	s0, [x9, #0xf0]
     d18: bd405be0     	ldr	s0, [sp, #0x58]
     d1c: f9400109     	ldr	x9, [x8]
     d20: bd00f520     	str	s0, [x9, #0xf4]
     d24: bd4057e0     	ldr	s0, [sp, #0x54]
     d28: f9400109     	ldr	x9, [x8]
     d2c: bd00f920     	str	s0, [x9, #0xf8]
     d30: bd4053e0     	ldr	s0, [sp, #0x50]
     d34: f9400108     	ldr	x8, [x8]
     d38: bd00fd00     	str	s0, [x8, #0xfc]
     d3c: f940bbfd     	ldr	x29, [sp, #0x170]
     d40: 910603ff     	add	sp, sp, #0x180
     d44: d65f03c0     	ret
