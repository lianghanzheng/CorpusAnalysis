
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
     27c: b9014fff     	str	wzr, [sp, #0x14c]
     280: b9014bff     	str	wzr, [sp, #0x148]
     284: b90147ff     	str	wzr, [sp, #0x144]
     288: b90143ff     	str	wzr, [sp, #0x140]
     28c: b9013fff     	str	wzr, [sp, #0x13c]
     290: b9013bff     	str	wzr, [sp, #0x138]
     294: b90137ff     	str	wzr, [sp, #0x134]
     298: b90133ff     	str	wzr, [sp, #0x130]
     29c: b9012fff     	str	wzr, [sp, #0x12c]
     2a0: b9012bff     	str	wzr, [sp, #0x128]
     2a4: b90127ff     	str	wzr, [sp, #0x124]
     2a8: b90123ff     	str	wzr, [sp, #0x120]
     2ac: b9011fff     	str	wzr, [sp, #0x11c]
     2b0: b9011bff     	str	wzr, [sp, #0x118]
     2b4: b90117ff     	str	wzr, [sp, #0x114]
     2b8: b90113ff     	str	wzr, [sp, #0x110]
     2bc: b9010fff     	str	wzr, [sp, #0x10c]
     2c0: b9010bff     	str	wzr, [sp, #0x108]
     2c4: b90107ff     	str	wzr, [sp, #0x104]
     2c8: b90103ff     	str	wzr, [sp, #0x100]
     2cc: b900ffff     	str	wzr, [sp, #0xfc]
     2d0: b900fbff     	str	wzr, [sp, #0xf8]
     2d4: b900f7ff     	str	wzr, [sp, #0xf4]
     2d8: b900f3ff     	str	wzr, [sp, #0xf0]
     2dc: b900efff     	str	wzr, [sp, #0xec]
     2e0: b900ebff     	str	wzr, [sp, #0xe8]
     2e4: b900e7ff     	str	wzr, [sp, #0xe4]
     2e8: b900e3ff     	str	wzr, [sp, #0xe0]
     2ec: b900dfff     	str	wzr, [sp, #0xdc]
     2f0: b900dbff     	str	wzr, [sp, #0xd8]
     2f4: b900d7ff     	str	wzr, [sp, #0xd4]
     2f8: b900d3ff     	str	wzr, [sp, #0xd0]
     2fc: b900cfff     	str	wzr, [sp, #0xcc]
     300: b900cbff     	str	wzr, [sp, #0xc8]
     304: b900c7ff     	str	wzr, [sp, #0xc4]
     308: b900c3ff     	str	wzr, [sp, #0xc0]
     30c: b900bfff     	str	wzr, [sp, #0xbc]
     310: b900bbff     	str	wzr, [sp, #0xb8]
     314: b900b7ff     	str	wzr, [sp, #0xb4]
     318: b900b3ff     	str	wzr, [sp, #0xb0]
     31c: b900afff     	str	wzr, [sp, #0xac]
     320: b900abff     	str	wzr, [sp, #0xa8]
     324: b900a7ff     	str	wzr, [sp, #0xa4]
     328: b900a3ff     	str	wzr, [sp, #0xa0]
     32c: b9009fff     	str	wzr, [sp, #0x9c]
     330: b9009bff     	str	wzr, [sp, #0x98]
     334: b90097ff     	str	wzr, [sp, #0x94]
     338: b90093ff     	str	wzr, [sp, #0x90]
     33c: b9008fff     	str	wzr, [sp, #0x8c]
     340: b9008bff     	str	wzr, [sp, #0x88]
     344: b90087ff     	str	wzr, [sp, #0x84]
     348: b90083ff     	str	wzr, [sp, #0x80]
     34c: b9007fff     	str	wzr, [sp, #0x7c]
     350: b9007bff     	str	wzr, [sp, #0x78]
     354: b90077ff     	str	wzr, [sp, #0x74]
     358: b90073ff     	str	wzr, [sp, #0x70]
     35c: b9006fff     	str	wzr, [sp, #0x6c]
     360: b9006bff     	str	wzr, [sp, #0x68]
     364: b90067ff     	str	wzr, [sp, #0x64]
     368: b90063ff     	str	wzr, [sp, #0x60]
     36c: b9005fff     	str	wzr, [sp, #0x5c]
     370: b9005bff     	str	wzr, [sp, #0x58]
     374: b90057ff     	str	wzr, [sp, #0x54]
     378: b90053ff     	str	wzr, [sp, #0x50]
     37c: b9004fff     	str	wzr, [sp, #0x4c]
     380: 14000001     	b	0x384 <sgemm_micro_8x8_varK+0x128>
     384: b9404fe8     	ldr	w8, [sp, #0x4c]
     388: b9416fe9     	ldr	w9, [sp, #0x16c]
     38c: 6b090108     	subs	w8, w8, w9
     390: 5400350a     	b.ge	0xa30 <sgemm_micro_8x8_varK+0x7d4>
     394: 14000001     	b	0x398 <sgemm_micro_8x8_varK+0x13c>
     398: f94003e8     	ldr	x8, [sp]
     39c: f9400909     	ldr	x9, [x8, #0x10]
     3a0: b9404fea     	ldr	w10, [sp, #0x4c]
     3a4: 531d714a     	lsl	w10, w10, #3
     3a8: 1100014a     	add	w10, w10, #0x0
     3ac: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3b0: bd004be0     	str	s0, [sp, #0x48]
     3b4: f9400909     	ldr	x9, [x8, #0x10]
     3b8: b9404fea     	ldr	w10, [sp, #0x4c]
     3bc: 531d714a     	lsl	w10, w10, #3
     3c0: 1100054a     	add	w10, w10, #0x1
     3c4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3c8: bd0047e0     	str	s0, [sp, #0x44]
     3cc: f9400909     	ldr	x9, [x8, #0x10]
     3d0: b9404fea     	ldr	w10, [sp, #0x4c]
     3d4: 531d714a     	lsl	w10, w10, #3
     3d8: 1100094a     	add	w10, w10, #0x2
     3dc: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3e0: bd0043e0     	str	s0, [sp, #0x40]
     3e4: f9400909     	ldr	x9, [x8, #0x10]
     3e8: b9404fea     	ldr	w10, [sp, #0x4c]
     3ec: 531d714a     	lsl	w10, w10, #3
     3f0: 11000d4a     	add	w10, w10, #0x3
     3f4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3f8: bd003fe0     	str	s0, [sp, #0x3c]
     3fc: f9400909     	ldr	x9, [x8, #0x10]
     400: b9404fea     	ldr	w10, [sp, #0x4c]
     404: 531d714a     	lsl	w10, w10, #3
     408: 1100114a     	add	w10, w10, #0x4
     40c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     410: bd003be0     	str	s0, [sp, #0x38]
     414: f9400909     	ldr	x9, [x8, #0x10]
     418: b9404fea     	ldr	w10, [sp, #0x4c]
     41c: 531d714a     	lsl	w10, w10, #3
     420: 1100154a     	add	w10, w10, #0x5
     424: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     428: bd0037e0     	str	s0, [sp, #0x34]
     42c: f9400909     	ldr	x9, [x8, #0x10]
     430: b9404fea     	ldr	w10, [sp, #0x4c]
     434: 531d714a     	lsl	w10, w10, #3
     438: 1100194a     	add	w10, w10, #0x6
     43c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     440: bd0033e0     	str	s0, [sp, #0x30]
     444: f9400909     	ldr	x9, [x8, #0x10]
     448: b9404fea     	ldr	w10, [sp, #0x4c]
     44c: 531d714a     	lsl	w10, w10, #3
     450: 11001d4a     	add	w10, w10, #0x7
     454: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     458: bd002fe0     	str	s0, [sp, #0x2c]
     45c: f9400509     	ldr	x9, [x8, #0x8]
     460: b9404fea     	ldr	w10, [sp, #0x4c]
     464: 531d714a     	lsl	w10, w10, #3
     468: 1100014a     	add	w10, w10, #0x0
     46c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     470: bd002be0     	str	s0, [sp, #0x28]
     474: f9400509     	ldr	x9, [x8, #0x8]
     478: b9404fea     	ldr	w10, [sp, #0x4c]
     47c: 531d714a     	lsl	w10, w10, #3
     480: 1100054a     	add	w10, w10, #0x1
     484: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     488: bd0027e0     	str	s0, [sp, #0x24]
     48c: f9400509     	ldr	x9, [x8, #0x8]
     490: b9404fea     	ldr	w10, [sp, #0x4c]
     494: 531d714a     	lsl	w10, w10, #3
     498: 1100094a     	add	w10, w10, #0x2
     49c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     4a0: bd0023e0     	str	s0, [sp, #0x20]
     4a4: f9400509     	ldr	x9, [x8, #0x8]
     4a8: b9404fea     	ldr	w10, [sp, #0x4c]
     4ac: 531d714a     	lsl	w10, w10, #3
     4b0: 11000d4a     	add	w10, w10, #0x3
     4b4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     4b8: bd001fe0     	str	s0, [sp, #0x1c]
     4bc: f9400509     	ldr	x9, [x8, #0x8]
     4c0: b9404fea     	ldr	w10, [sp, #0x4c]
     4c4: 531d714a     	lsl	w10, w10, #3
     4c8: 1100114a     	add	w10, w10, #0x4
     4cc: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     4d0: bd001be0     	str	s0, [sp, #0x18]
     4d4: f9400509     	ldr	x9, [x8, #0x8]
     4d8: b9404fea     	ldr	w10, [sp, #0x4c]
     4dc: 531d714a     	lsl	w10, w10, #3
     4e0: 1100154a     	add	w10, w10, #0x5
     4e4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     4e8: bd0017e0     	str	s0, [sp, #0x14]
     4ec: f9400509     	ldr	x9, [x8, #0x8]
     4f0: b9404fea     	ldr	w10, [sp, #0x4c]
     4f4: 531d714a     	lsl	w10, w10, #3
     4f8: 1100194a     	add	w10, w10, #0x6
     4fc: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     500: bd0013e0     	str	s0, [sp, #0x10]
     504: f9400508     	ldr	x8, [x8, #0x8]
     508: b9404fe9     	ldr	w9, [sp, #0x4c]
     50c: 531d7129     	lsl	w9, w9, #3
     510: 11001d29     	add	w9, w9, #0x7
     514: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     518: bd000fe0     	str	s0, [sp, #0xc]
     51c: bd404be0     	ldr	s0, [sp, #0x48]
     520: bd402be1     	ldr	s1, [sp, #0x28]
     524: bd414fe2     	ldr	s2, [sp, #0x14c]
     528: 1f010800     	fmadd	s0, s0, s1, s2
     52c: bd014fe0     	str	s0, [sp, #0x14c]
     530: bd404be0     	ldr	s0, [sp, #0x48]
     534: bd4027e1     	ldr	s1, [sp, #0x24]
     538: bd414be2     	ldr	s2, [sp, #0x148]
     53c: 1f010800     	fmadd	s0, s0, s1, s2
     540: bd014be0     	str	s0, [sp, #0x148]
     544: bd404be0     	ldr	s0, [sp, #0x48]
     548: bd4023e1     	ldr	s1, [sp, #0x20]
     54c: bd4147e2     	ldr	s2, [sp, #0x144]
     550: 1f010800     	fmadd	s0, s0, s1, s2
     554: bd0147e0     	str	s0, [sp, #0x144]
     558: bd404be0     	ldr	s0, [sp, #0x48]
     55c: bd401fe1     	ldr	s1, [sp, #0x1c]
     560: bd4143e2     	ldr	s2, [sp, #0x140]
     564: 1f010800     	fmadd	s0, s0, s1, s2
     568: bd0143e0     	str	s0, [sp, #0x140]
     56c: bd404be0     	ldr	s0, [sp, #0x48]
     570: bd401be1     	ldr	s1, [sp, #0x18]
     574: bd413fe2     	ldr	s2, [sp, #0x13c]
     578: 1f010800     	fmadd	s0, s0, s1, s2
     57c: bd013fe0     	str	s0, [sp, #0x13c]
     580: bd404be0     	ldr	s0, [sp, #0x48]
     584: bd4017e1     	ldr	s1, [sp, #0x14]
     588: bd413be2     	ldr	s2, [sp, #0x138]
     58c: 1f010800     	fmadd	s0, s0, s1, s2
     590: bd013be0     	str	s0, [sp, #0x138]
     594: bd404be0     	ldr	s0, [sp, #0x48]
     598: bd4013e1     	ldr	s1, [sp, #0x10]
     59c: bd4137e2     	ldr	s2, [sp, #0x134]
     5a0: 1f010800     	fmadd	s0, s0, s1, s2
     5a4: bd0137e0     	str	s0, [sp, #0x134]
     5a8: bd404be0     	ldr	s0, [sp, #0x48]
     5ac: bd400fe1     	ldr	s1, [sp, #0xc]
     5b0: bd4133e2     	ldr	s2, [sp, #0x130]
     5b4: 1f010800     	fmadd	s0, s0, s1, s2
     5b8: bd0133e0     	str	s0, [sp, #0x130]
     5bc: bd4047e0     	ldr	s0, [sp, #0x44]
     5c0: bd402be1     	ldr	s1, [sp, #0x28]
     5c4: bd412fe2     	ldr	s2, [sp, #0x12c]
     5c8: 1f010800     	fmadd	s0, s0, s1, s2
     5cc: bd012fe0     	str	s0, [sp, #0x12c]
     5d0: bd4047e0     	ldr	s0, [sp, #0x44]
     5d4: bd4027e1     	ldr	s1, [sp, #0x24]
     5d8: bd412be2     	ldr	s2, [sp, #0x128]
     5dc: 1f010800     	fmadd	s0, s0, s1, s2
     5e0: bd012be0     	str	s0, [sp, #0x128]
     5e4: bd4047e0     	ldr	s0, [sp, #0x44]
     5e8: bd4023e1     	ldr	s1, [sp, #0x20]
     5ec: bd4127e2     	ldr	s2, [sp, #0x124]
     5f0: 1f010800     	fmadd	s0, s0, s1, s2
     5f4: bd0127e0     	str	s0, [sp, #0x124]
     5f8: bd4047e0     	ldr	s0, [sp, #0x44]
     5fc: bd401fe1     	ldr	s1, [sp, #0x1c]
     600: bd4123e2     	ldr	s2, [sp, #0x120]
     604: 1f010800     	fmadd	s0, s0, s1, s2
     608: bd0123e0     	str	s0, [sp, #0x120]
     60c: bd4047e0     	ldr	s0, [sp, #0x44]
     610: bd401be1     	ldr	s1, [sp, #0x18]
     614: bd411fe2     	ldr	s2, [sp, #0x11c]
     618: 1f010800     	fmadd	s0, s0, s1, s2
     61c: bd011fe0     	str	s0, [sp, #0x11c]
     620: bd4047e0     	ldr	s0, [sp, #0x44]
     624: bd4017e1     	ldr	s1, [sp, #0x14]
     628: bd411be2     	ldr	s2, [sp, #0x118]
     62c: 1f010800     	fmadd	s0, s0, s1, s2
     630: bd011be0     	str	s0, [sp, #0x118]
     634: bd4047e0     	ldr	s0, [sp, #0x44]
     638: bd4013e1     	ldr	s1, [sp, #0x10]
     63c: bd4117e2     	ldr	s2, [sp, #0x114]
     640: 1f010800     	fmadd	s0, s0, s1, s2
     644: bd0117e0     	str	s0, [sp, #0x114]
     648: bd4047e0     	ldr	s0, [sp, #0x44]
     64c: bd400fe1     	ldr	s1, [sp, #0xc]
     650: bd4113e2     	ldr	s2, [sp, #0x110]
     654: 1f010800     	fmadd	s0, s0, s1, s2
     658: bd0113e0     	str	s0, [sp, #0x110]
     65c: bd4043e0     	ldr	s0, [sp, #0x40]
     660: bd402be1     	ldr	s1, [sp, #0x28]
     664: bd410fe2     	ldr	s2, [sp, #0x10c]
     668: 1f010800     	fmadd	s0, s0, s1, s2
     66c: bd010fe0     	str	s0, [sp, #0x10c]
     670: bd4043e0     	ldr	s0, [sp, #0x40]
     674: bd4027e1     	ldr	s1, [sp, #0x24]
     678: bd410be2     	ldr	s2, [sp, #0x108]
     67c: 1f010800     	fmadd	s0, s0, s1, s2
     680: bd010be0     	str	s0, [sp, #0x108]
     684: bd4043e0     	ldr	s0, [sp, #0x40]
     688: bd4023e1     	ldr	s1, [sp, #0x20]
     68c: bd4107e2     	ldr	s2, [sp, #0x104]
     690: 1f010800     	fmadd	s0, s0, s1, s2
     694: bd0107e0     	str	s0, [sp, #0x104]
     698: bd4043e0     	ldr	s0, [sp, #0x40]
     69c: bd401fe1     	ldr	s1, [sp, #0x1c]
     6a0: bd4103e2     	ldr	s2, [sp, #0x100]
     6a4: 1f010800     	fmadd	s0, s0, s1, s2
     6a8: bd0103e0     	str	s0, [sp, #0x100]
     6ac: bd4043e0     	ldr	s0, [sp, #0x40]
     6b0: bd401be1     	ldr	s1, [sp, #0x18]
     6b4: bd40ffe2     	ldr	s2, [sp, #0xfc]
     6b8: 1f010800     	fmadd	s0, s0, s1, s2
     6bc: bd00ffe0     	str	s0, [sp, #0xfc]
     6c0: bd4043e0     	ldr	s0, [sp, #0x40]
     6c4: bd4017e1     	ldr	s1, [sp, #0x14]
     6c8: bd40fbe2     	ldr	s2, [sp, #0xf8]
     6cc: 1f010800     	fmadd	s0, s0, s1, s2
     6d0: bd00fbe0     	str	s0, [sp, #0xf8]
     6d4: bd4043e0     	ldr	s0, [sp, #0x40]
     6d8: bd4013e1     	ldr	s1, [sp, #0x10]
     6dc: bd40f7e2     	ldr	s2, [sp, #0xf4]
     6e0: 1f010800     	fmadd	s0, s0, s1, s2
     6e4: bd00f7e0     	str	s0, [sp, #0xf4]
     6e8: bd4043e0     	ldr	s0, [sp, #0x40]
     6ec: bd400fe1     	ldr	s1, [sp, #0xc]
     6f0: bd40f3e2     	ldr	s2, [sp, #0xf0]
     6f4: 1f010800     	fmadd	s0, s0, s1, s2
     6f8: bd00f3e0     	str	s0, [sp, #0xf0]
     6fc: bd403fe0     	ldr	s0, [sp, #0x3c]
     700: bd402be1     	ldr	s1, [sp, #0x28]
     704: bd40efe2     	ldr	s2, [sp, #0xec]
     708: 1f010800     	fmadd	s0, s0, s1, s2
     70c: bd00efe0     	str	s0, [sp, #0xec]
     710: bd403fe0     	ldr	s0, [sp, #0x3c]
     714: bd4027e1     	ldr	s1, [sp, #0x24]
     718: bd40ebe2     	ldr	s2, [sp, #0xe8]
     71c: 1f010800     	fmadd	s0, s0, s1, s2
     720: bd00ebe0     	str	s0, [sp, #0xe8]
     724: bd403fe0     	ldr	s0, [sp, #0x3c]
     728: bd4023e1     	ldr	s1, [sp, #0x20]
     72c: bd40e7e2     	ldr	s2, [sp, #0xe4]
     730: 1f010800     	fmadd	s0, s0, s1, s2
     734: bd00e7e0     	str	s0, [sp, #0xe4]
     738: bd403fe0     	ldr	s0, [sp, #0x3c]
     73c: bd401fe1     	ldr	s1, [sp, #0x1c]
     740: bd40e3e2     	ldr	s2, [sp, #0xe0]
     744: 1f010800     	fmadd	s0, s0, s1, s2
     748: bd00e3e0     	str	s0, [sp, #0xe0]
     74c: bd403fe0     	ldr	s0, [sp, #0x3c]
     750: bd401be1     	ldr	s1, [sp, #0x18]
     754: bd40dfe2     	ldr	s2, [sp, #0xdc]
     758: 1f010800     	fmadd	s0, s0, s1, s2
     75c: bd00dfe0     	str	s0, [sp, #0xdc]
     760: bd403fe0     	ldr	s0, [sp, #0x3c]
     764: bd4017e1     	ldr	s1, [sp, #0x14]
     768: bd40dbe2     	ldr	s2, [sp, #0xd8]
     76c: 1f010800     	fmadd	s0, s0, s1, s2
     770: bd00dbe0     	str	s0, [sp, #0xd8]
     774: bd403fe0     	ldr	s0, [sp, #0x3c]
     778: bd4013e1     	ldr	s1, [sp, #0x10]
     77c: bd40d7e2     	ldr	s2, [sp, #0xd4]
     780: 1f010800     	fmadd	s0, s0, s1, s2
     784: bd00d7e0     	str	s0, [sp, #0xd4]
     788: bd403fe0     	ldr	s0, [sp, #0x3c]
     78c: bd400fe1     	ldr	s1, [sp, #0xc]
     790: bd40d3e2     	ldr	s2, [sp, #0xd0]
     794: 1f010800     	fmadd	s0, s0, s1, s2
     798: bd00d3e0     	str	s0, [sp, #0xd0]
     79c: bd403be0     	ldr	s0, [sp, #0x38]
     7a0: bd402be1     	ldr	s1, [sp, #0x28]
     7a4: bd40cfe2     	ldr	s2, [sp, #0xcc]
     7a8: 1f010800     	fmadd	s0, s0, s1, s2
     7ac: bd00cfe0     	str	s0, [sp, #0xcc]
     7b0: bd403be0     	ldr	s0, [sp, #0x38]
     7b4: bd4027e1     	ldr	s1, [sp, #0x24]
     7b8: bd40cbe2     	ldr	s2, [sp, #0xc8]
     7bc: 1f010800     	fmadd	s0, s0, s1, s2
     7c0: bd00cbe0     	str	s0, [sp, #0xc8]
     7c4: bd403be0     	ldr	s0, [sp, #0x38]
     7c8: bd4023e1     	ldr	s1, [sp, #0x20]
     7cc: bd40c7e2     	ldr	s2, [sp, #0xc4]
     7d0: 1f010800     	fmadd	s0, s0, s1, s2
     7d4: bd00c7e0     	str	s0, [sp, #0xc4]
     7d8: bd403be0     	ldr	s0, [sp, #0x38]
     7dc: bd401fe1     	ldr	s1, [sp, #0x1c]
     7e0: bd40c3e2     	ldr	s2, [sp, #0xc0]
     7e4: 1f010800     	fmadd	s0, s0, s1, s2
     7e8: bd00c3e0     	str	s0, [sp, #0xc0]
     7ec: bd403be0     	ldr	s0, [sp, #0x38]
     7f0: bd401be1     	ldr	s1, [sp, #0x18]
     7f4: bd40bfe2     	ldr	s2, [sp, #0xbc]
     7f8: 1f010800     	fmadd	s0, s0, s1, s2
     7fc: bd00bfe0     	str	s0, [sp, #0xbc]
     800: bd403be0     	ldr	s0, [sp, #0x38]
     804: bd4017e1     	ldr	s1, [sp, #0x14]
     808: bd40bbe2     	ldr	s2, [sp, #0xb8]
     80c: 1f010800     	fmadd	s0, s0, s1, s2
     810: bd00bbe0     	str	s0, [sp, #0xb8]
     814: bd403be0     	ldr	s0, [sp, #0x38]
     818: bd4013e1     	ldr	s1, [sp, #0x10]
     81c: bd40b7e2     	ldr	s2, [sp, #0xb4]
     820: 1f010800     	fmadd	s0, s0, s1, s2
     824: bd00b7e0     	str	s0, [sp, #0xb4]
     828: bd403be0     	ldr	s0, [sp, #0x38]
     82c: bd400fe1     	ldr	s1, [sp, #0xc]
     830: bd40b3e2     	ldr	s2, [sp, #0xb0]
     834: 1f010800     	fmadd	s0, s0, s1, s2
     838: bd00b3e0     	str	s0, [sp, #0xb0]
     83c: bd4037e0     	ldr	s0, [sp, #0x34]
     840: bd402be1     	ldr	s1, [sp, #0x28]
     844: bd40afe2     	ldr	s2, [sp, #0xac]
     848: 1f010800     	fmadd	s0, s0, s1, s2
     84c: bd00afe0     	str	s0, [sp, #0xac]
     850: bd4037e0     	ldr	s0, [sp, #0x34]
     854: bd4027e1     	ldr	s1, [sp, #0x24]
     858: bd40abe2     	ldr	s2, [sp, #0xa8]
     85c: 1f010800     	fmadd	s0, s0, s1, s2
     860: bd00abe0     	str	s0, [sp, #0xa8]
     864: bd4037e0     	ldr	s0, [sp, #0x34]
     868: bd4023e1     	ldr	s1, [sp, #0x20]
     86c: bd40a7e2     	ldr	s2, [sp, #0xa4]
     870: 1f010800     	fmadd	s0, s0, s1, s2
     874: bd00a7e0     	str	s0, [sp, #0xa4]
     878: bd4037e0     	ldr	s0, [sp, #0x34]
     87c: bd401fe1     	ldr	s1, [sp, #0x1c]
     880: bd40a3e2     	ldr	s2, [sp, #0xa0]
     884: 1f010800     	fmadd	s0, s0, s1, s2
     888: bd00a3e0     	str	s0, [sp, #0xa0]
     88c: bd4037e0     	ldr	s0, [sp, #0x34]
     890: bd401be1     	ldr	s1, [sp, #0x18]
     894: bd409fe2     	ldr	s2, [sp, #0x9c]
     898: 1f010800     	fmadd	s0, s0, s1, s2
     89c: bd009fe0     	str	s0, [sp, #0x9c]
     8a0: bd4037e0     	ldr	s0, [sp, #0x34]
     8a4: bd4017e1     	ldr	s1, [sp, #0x14]
     8a8: bd409be2     	ldr	s2, [sp, #0x98]
     8ac: 1f010800     	fmadd	s0, s0, s1, s2
     8b0: bd009be0     	str	s0, [sp, #0x98]
     8b4: bd4037e0     	ldr	s0, [sp, #0x34]
     8b8: bd4013e1     	ldr	s1, [sp, #0x10]
     8bc: bd4097e2     	ldr	s2, [sp, #0x94]
     8c0: 1f010800     	fmadd	s0, s0, s1, s2
     8c4: bd0097e0     	str	s0, [sp, #0x94]
     8c8: bd4037e0     	ldr	s0, [sp, #0x34]
     8cc: bd400fe1     	ldr	s1, [sp, #0xc]
     8d0: bd4093e2     	ldr	s2, [sp, #0x90]
     8d4: 1f010800     	fmadd	s0, s0, s1, s2
     8d8: bd0093e0     	str	s0, [sp, #0x90]
     8dc: bd4033e0     	ldr	s0, [sp, #0x30]
     8e0: bd402be1     	ldr	s1, [sp, #0x28]
     8e4: bd408fe2     	ldr	s2, [sp, #0x8c]
     8e8: 1f010800     	fmadd	s0, s0, s1, s2
     8ec: bd008fe0     	str	s0, [sp, #0x8c]
     8f0: bd4033e0     	ldr	s0, [sp, #0x30]
     8f4: bd4027e1     	ldr	s1, [sp, #0x24]
     8f8: bd408be2     	ldr	s2, [sp, #0x88]
     8fc: 1f010800     	fmadd	s0, s0, s1, s2
     900: bd008be0     	str	s0, [sp, #0x88]
     904: bd4033e0     	ldr	s0, [sp, #0x30]
     908: bd4023e1     	ldr	s1, [sp, #0x20]
     90c: bd4087e2     	ldr	s2, [sp, #0x84]
     910: 1f010800     	fmadd	s0, s0, s1, s2
     914: bd0087e0     	str	s0, [sp, #0x84]
     918: bd4033e0     	ldr	s0, [sp, #0x30]
     91c: bd401fe1     	ldr	s1, [sp, #0x1c]
     920: bd4083e2     	ldr	s2, [sp, #0x80]
     924: 1f010800     	fmadd	s0, s0, s1, s2
     928: bd0083e0     	str	s0, [sp, #0x80]
     92c: bd4033e0     	ldr	s0, [sp, #0x30]
     930: bd401be1     	ldr	s1, [sp, #0x18]
     934: bd407fe2     	ldr	s2, [sp, #0x7c]
     938: 1f010800     	fmadd	s0, s0, s1, s2
     93c: bd007fe0     	str	s0, [sp, #0x7c]
     940: bd4033e0     	ldr	s0, [sp, #0x30]
     944: bd4017e1     	ldr	s1, [sp, #0x14]
     948: bd407be2     	ldr	s2, [sp, #0x78]
     94c: 1f010800     	fmadd	s0, s0, s1, s2
     950: bd007be0     	str	s0, [sp, #0x78]
     954: bd4033e0     	ldr	s0, [sp, #0x30]
     958: bd4013e1     	ldr	s1, [sp, #0x10]
     95c: bd4077e2     	ldr	s2, [sp, #0x74]
     960: 1f010800     	fmadd	s0, s0, s1, s2
     964: bd0077e0     	str	s0, [sp, #0x74]
     968: bd4033e0     	ldr	s0, [sp, #0x30]
     96c: bd400fe1     	ldr	s1, [sp, #0xc]
     970: bd4073e2     	ldr	s2, [sp, #0x70]
     974: 1f010800     	fmadd	s0, s0, s1, s2
     978: bd0073e0     	str	s0, [sp, #0x70]
     97c: bd402fe0     	ldr	s0, [sp, #0x2c]
     980: bd402be1     	ldr	s1, [sp, #0x28]
     984: bd406fe2     	ldr	s2, [sp, #0x6c]
     988: 1f010800     	fmadd	s0, s0, s1, s2
     98c: bd006fe0     	str	s0, [sp, #0x6c]
     990: bd402fe0     	ldr	s0, [sp, #0x2c]
     994: bd4027e1     	ldr	s1, [sp, #0x24]
     998: bd406be2     	ldr	s2, [sp, #0x68]
     99c: 1f010800     	fmadd	s0, s0, s1, s2
     9a0: bd006be0     	str	s0, [sp, #0x68]
     9a4: bd402fe0     	ldr	s0, [sp, #0x2c]
     9a8: bd4023e1     	ldr	s1, [sp, #0x20]
     9ac: bd4067e2     	ldr	s2, [sp, #0x64]
     9b0: 1f010800     	fmadd	s0, s0, s1, s2
     9b4: bd0067e0     	str	s0, [sp, #0x64]
     9b8: bd402fe0     	ldr	s0, [sp, #0x2c]
     9bc: bd401fe1     	ldr	s1, [sp, #0x1c]
     9c0: bd4063e2     	ldr	s2, [sp, #0x60]
     9c4: 1f010800     	fmadd	s0, s0, s1, s2
     9c8: bd0063e0     	str	s0, [sp, #0x60]
     9cc: bd402fe0     	ldr	s0, [sp, #0x2c]
     9d0: bd401be1     	ldr	s1, [sp, #0x18]
     9d4: bd405fe2     	ldr	s2, [sp, #0x5c]
     9d8: 1f010800     	fmadd	s0, s0, s1, s2
     9dc: bd005fe0     	str	s0, [sp, #0x5c]
     9e0: bd402fe0     	ldr	s0, [sp, #0x2c]
     9e4: bd4017e1     	ldr	s1, [sp, #0x14]
     9e8: bd405be2     	ldr	s2, [sp, #0x58]
     9ec: 1f010800     	fmadd	s0, s0, s1, s2
     9f0: bd005be0     	str	s0, [sp, #0x58]
     9f4: bd402fe0     	ldr	s0, [sp, #0x2c]
     9f8: bd4013e1     	ldr	s1, [sp, #0x10]
     9fc: bd4057e2     	ldr	s2, [sp, #0x54]
     a00: 1f010800     	fmadd	s0, s0, s1, s2
     a04: bd0057e0     	str	s0, [sp, #0x54]
     a08: bd402fe0     	ldr	s0, [sp, #0x2c]
     a0c: bd400fe1     	ldr	s1, [sp, #0xc]
     a10: bd4053e2     	ldr	s2, [sp, #0x50]
     a14: 1f010800     	fmadd	s0, s0, s1, s2
     a18: bd0053e0     	str	s0, [sp, #0x50]
     a1c: 14000001     	b	0xa20 <sgemm_micro_8x8_varK+0x7c4>
     a20: b9404fe8     	ldr	w8, [sp, #0x4c]
     a24: 11000508     	add	w8, w8, #0x1
     a28: b9004fe8     	str	w8, [sp, #0x4c]
     a2c: 17fffe56     	b	0x384 <sgemm_micro_8x8_varK+0x128>
     a30: f94003e8     	ldr	x8, [sp]
     a34: bd414fe0     	ldr	s0, [sp, #0x14c]
     a38: f9400109     	ldr	x9, [x8]
     a3c: bd000120     	str	s0, [x9]
     a40: bd414be0     	ldr	s0, [sp, #0x148]
     a44: f9400109     	ldr	x9, [x8]
     a48: bd000520     	str	s0, [x9, #0x4]
     a4c: bd4147e0     	ldr	s0, [sp, #0x144]
     a50: f9400109     	ldr	x9, [x8]
     a54: bd000920     	str	s0, [x9, #0x8]
     a58: bd4143e0     	ldr	s0, [sp, #0x140]
     a5c: f9400109     	ldr	x9, [x8]
     a60: bd000d20     	str	s0, [x9, #0xc]
     a64: bd413fe0     	ldr	s0, [sp, #0x13c]
     a68: f9400109     	ldr	x9, [x8]
     a6c: bd001120     	str	s0, [x9, #0x10]
     a70: bd413be0     	ldr	s0, [sp, #0x138]
     a74: f9400109     	ldr	x9, [x8]
     a78: bd001520     	str	s0, [x9, #0x14]
     a7c: bd4137e0     	ldr	s0, [sp, #0x134]
     a80: f9400109     	ldr	x9, [x8]
     a84: bd001920     	str	s0, [x9, #0x18]
     a88: bd4133e0     	ldr	s0, [sp, #0x130]
     a8c: f9400109     	ldr	x9, [x8]
     a90: bd001d20     	str	s0, [x9, #0x1c]
     a94: bd412fe0     	ldr	s0, [sp, #0x12c]
     a98: f9400109     	ldr	x9, [x8]
     a9c: bd002120     	str	s0, [x9, #0x20]
     aa0: bd412be0     	ldr	s0, [sp, #0x128]
     aa4: f9400109     	ldr	x9, [x8]
     aa8: bd002520     	str	s0, [x9, #0x24]
     aac: bd4127e0     	ldr	s0, [sp, #0x124]
     ab0: f9400109     	ldr	x9, [x8]
     ab4: bd002920     	str	s0, [x9, #0x28]
     ab8: bd4123e0     	ldr	s0, [sp, #0x120]
     abc: f9400109     	ldr	x9, [x8]
     ac0: bd002d20     	str	s0, [x9, #0x2c]
     ac4: bd411fe0     	ldr	s0, [sp, #0x11c]
     ac8: f9400109     	ldr	x9, [x8]
     acc: bd003120     	str	s0, [x9, #0x30]
     ad0: bd411be0     	ldr	s0, [sp, #0x118]
     ad4: f9400109     	ldr	x9, [x8]
     ad8: bd003520     	str	s0, [x9, #0x34]
     adc: bd4117e0     	ldr	s0, [sp, #0x114]
     ae0: f9400109     	ldr	x9, [x8]
     ae4: bd003920     	str	s0, [x9, #0x38]
     ae8: bd4113e0     	ldr	s0, [sp, #0x110]
     aec: f9400109     	ldr	x9, [x8]
     af0: bd003d20     	str	s0, [x9, #0x3c]
     af4: bd410fe0     	ldr	s0, [sp, #0x10c]
     af8: f9400109     	ldr	x9, [x8]
     afc: bd004120     	str	s0, [x9, #0x40]
     b00: bd410be0     	ldr	s0, [sp, #0x108]
     b04: f9400109     	ldr	x9, [x8]
     b08: bd004520     	str	s0, [x9, #0x44]
     b0c: bd4107e0     	ldr	s0, [sp, #0x104]
     b10: f9400109     	ldr	x9, [x8]
     b14: bd004920     	str	s0, [x9, #0x48]
     b18: bd4103e0     	ldr	s0, [sp, #0x100]
     b1c: f9400109     	ldr	x9, [x8]
     b20: bd004d20     	str	s0, [x9, #0x4c]
     b24: bd40ffe0     	ldr	s0, [sp, #0xfc]
     b28: f9400109     	ldr	x9, [x8]
     b2c: bd005120     	str	s0, [x9, #0x50]
     b30: bd40fbe0     	ldr	s0, [sp, #0xf8]
     b34: f9400109     	ldr	x9, [x8]
     b38: bd005520     	str	s0, [x9, #0x54]
     b3c: bd40f7e0     	ldr	s0, [sp, #0xf4]
     b40: f9400109     	ldr	x9, [x8]
     b44: bd005920     	str	s0, [x9, #0x58]
     b48: bd40f3e0     	ldr	s0, [sp, #0xf0]
     b4c: f9400109     	ldr	x9, [x8]
     b50: bd005d20     	str	s0, [x9, #0x5c]
     b54: bd40efe0     	ldr	s0, [sp, #0xec]
     b58: f9400109     	ldr	x9, [x8]
     b5c: bd006120     	str	s0, [x9, #0x60]
     b60: bd40ebe0     	ldr	s0, [sp, #0xe8]
     b64: f9400109     	ldr	x9, [x8]
     b68: bd006520     	str	s0, [x9, #0x64]
     b6c: bd40e7e0     	ldr	s0, [sp, #0xe4]
     b70: f9400109     	ldr	x9, [x8]
     b74: bd006920     	str	s0, [x9, #0x68]
     b78: bd40e3e0     	ldr	s0, [sp, #0xe0]
     b7c: f9400109     	ldr	x9, [x8]
     b80: bd006d20     	str	s0, [x9, #0x6c]
     b84: bd40dfe0     	ldr	s0, [sp, #0xdc]
     b88: f9400109     	ldr	x9, [x8]
     b8c: bd007120     	str	s0, [x9, #0x70]
     b90: bd40dbe0     	ldr	s0, [sp, #0xd8]
     b94: f9400109     	ldr	x9, [x8]
     b98: bd007520     	str	s0, [x9, #0x74]
     b9c: bd40d7e0     	ldr	s0, [sp, #0xd4]
     ba0: f9400109     	ldr	x9, [x8]
     ba4: bd007920     	str	s0, [x9, #0x78]
     ba8: bd40d3e0     	ldr	s0, [sp, #0xd0]
     bac: f9400109     	ldr	x9, [x8]
     bb0: bd007d20     	str	s0, [x9, #0x7c]
     bb4: bd40cfe0     	ldr	s0, [sp, #0xcc]
     bb8: f9400109     	ldr	x9, [x8]
     bbc: bd008120     	str	s0, [x9, #0x80]
     bc0: bd40cbe0     	ldr	s0, [sp, #0xc8]
     bc4: f9400109     	ldr	x9, [x8]
     bc8: bd008520     	str	s0, [x9, #0x84]
     bcc: bd40c7e0     	ldr	s0, [sp, #0xc4]
     bd0: f9400109     	ldr	x9, [x8]
     bd4: bd008920     	str	s0, [x9, #0x88]
     bd8: bd40c3e0     	ldr	s0, [sp, #0xc0]
     bdc: f9400109     	ldr	x9, [x8]
     be0: bd008d20     	str	s0, [x9, #0x8c]
     be4: bd40bfe0     	ldr	s0, [sp, #0xbc]
     be8: f9400109     	ldr	x9, [x8]
     bec: bd009120     	str	s0, [x9, #0x90]
     bf0: bd40bbe0     	ldr	s0, [sp, #0xb8]
     bf4: f9400109     	ldr	x9, [x8]
     bf8: bd009520     	str	s0, [x9, #0x94]
     bfc: bd40b7e0     	ldr	s0, [sp, #0xb4]
     c00: f9400109     	ldr	x9, [x8]
     c04: bd009920     	str	s0, [x9, #0x98]
     c08: bd40b3e0     	ldr	s0, [sp, #0xb0]
     c0c: f9400109     	ldr	x9, [x8]
     c10: bd009d20     	str	s0, [x9, #0x9c]
     c14: bd40afe0     	ldr	s0, [sp, #0xac]
     c18: f9400109     	ldr	x9, [x8]
     c1c: bd00a120     	str	s0, [x9, #0xa0]
     c20: bd40abe0     	ldr	s0, [sp, #0xa8]
     c24: f9400109     	ldr	x9, [x8]
     c28: bd00a520     	str	s0, [x9, #0xa4]
     c2c: bd40a7e0     	ldr	s0, [sp, #0xa4]
     c30: f9400109     	ldr	x9, [x8]
     c34: bd00a920     	str	s0, [x9, #0xa8]
     c38: bd40a3e0     	ldr	s0, [sp, #0xa0]
     c3c: f9400109     	ldr	x9, [x8]
     c40: bd00ad20     	str	s0, [x9, #0xac]
     c44: bd409fe0     	ldr	s0, [sp, #0x9c]
     c48: f9400109     	ldr	x9, [x8]
     c4c: bd00b120     	str	s0, [x9, #0xb0]
     c50: bd409be0     	ldr	s0, [sp, #0x98]
     c54: f9400109     	ldr	x9, [x8]
     c58: bd00b520     	str	s0, [x9, #0xb4]
     c5c: bd4097e0     	ldr	s0, [sp, #0x94]
     c60: f9400109     	ldr	x9, [x8]
     c64: bd00b920     	str	s0, [x9, #0xb8]
     c68: bd4093e0     	ldr	s0, [sp, #0x90]
     c6c: f9400109     	ldr	x9, [x8]
     c70: bd00bd20     	str	s0, [x9, #0xbc]
     c74: bd408fe0     	ldr	s0, [sp, #0x8c]
     c78: f9400109     	ldr	x9, [x8]
     c7c: bd00c120     	str	s0, [x9, #0xc0]
     c80: bd408be0     	ldr	s0, [sp, #0x88]
     c84: f9400109     	ldr	x9, [x8]
     c88: bd00c520     	str	s0, [x9, #0xc4]
     c8c: bd4087e0     	ldr	s0, [sp, #0x84]
     c90: f9400109     	ldr	x9, [x8]
     c94: bd00c920     	str	s0, [x9, #0xc8]
     c98: bd4083e0     	ldr	s0, [sp, #0x80]
     c9c: f9400109     	ldr	x9, [x8]
     ca0: bd00cd20     	str	s0, [x9, #0xcc]
     ca4: bd407fe0     	ldr	s0, [sp, #0x7c]
     ca8: f9400109     	ldr	x9, [x8]
     cac: bd00d120     	str	s0, [x9, #0xd0]
     cb0: bd407be0     	ldr	s0, [sp, #0x78]
     cb4: f9400109     	ldr	x9, [x8]
     cb8: bd00d520     	str	s0, [x9, #0xd4]
     cbc: bd4077e0     	ldr	s0, [sp, #0x74]
     cc0: f9400109     	ldr	x9, [x8]
     cc4: bd00d920     	str	s0, [x9, #0xd8]
     cc8: bd4073e0     	ldr	s0, [sp, #0x70]
     ccc: f9400109     	ldr	x9, [x8]
     cd0: bd00dd20     	str	s0, [x9, #0xdc]
     cd4: bd406fe0     	ldr	s0, [sp, #0x6c]
     cd8: f9400109     	ldr	x9, [x8]
     cdc: bd00e120     	str	s0, [x9, #0xe0]
     ce0: bd406be0     	ldr	s0, [sp, #0x68]
     ce4: f9400109     	ldr	x9, [x8]
     ce8: bd00e520     	str	s0, [x9, #0xe4]
     cec: bd4067e0     	ldr	s0, [sp, #0x64]
     cf0: f9400109     	ldr	x9, [x8]
     cf4: bd00e920     	str	s0, [x9, #0xe8]
     cf8: bd4063e0     	ldr	s0, [sp, #0x60]
     cfc: f9400109     	ldr	x9, [x8]
     d00: bd00ed20     	str	s0, [x9, #0xec]
     d04: bd405fe0     	ldr	s0, [sp, #0x5c]
     d08: f9400109     	ldr	x9, [x8]
     d0c: bd00f120     	str	s0, [x9, #0xf0]
     d10: bd405be0     	ldr	s0, [sp, #0x58]
     d14: f9400109     	ldr	x9, [x8]
     d18: bd00f520     	str	s0, [x9, #0xf4]
     d1c: bd4057e0     	ldr	s0, [sp, #0x54]
     d20: f9400109     	ldr	x9, [x8]
     d24: bd00f920     	str	s0, [x9, #0xf8]
     d28: bd4053e0     	ldr	s0, [sp, #0x50]
     d2c: f9400108     	ldr	x8, [x8]
     d30: bd00fd00     	str	s0, [x8, #0xfc]
     d34: f940bbfd     	ldr	x29, [sp, #0x170]
     d38: 910603ff     	add	sp, sp, #0x180
     d3c: d65f03c0     	ret
