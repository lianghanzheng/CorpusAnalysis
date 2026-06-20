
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
     1fc: b9014fff     	str	wzr, [sp, #0x14c]
     200: b9014bff     	str	wzr, [sp, #0x148]
     204: b90147ff     	str	wzr, [sp, #0x144]
     208: b90143ff     	str	wzr, [sp, #0x140]
     20c: b9013fff     	str	wzr, [sp, #0x13c]
     210: b9013bff     	str	wzr, [sp, #0x138]
     214: b90137ff     	str	wzr, [sp, #0x134]
     218: b90133ff     	str	wzr, [sp, #0x130]
     21c: b9012fff     	str	wzr, [sp, #0x12c]
     220: b9012bff     	str	wzr, [sp, #0x128]
     224: b90127ff     	str	wzr, [sp, #0x124]
     228: b90123ff     	str	wzr, [sp, #0x120]
     22c: b9011fff     	str	wzr, [sp, #0x11c]
     230: b9011bff     	str	wzr, [sp, #0x118]
     234: b90117ff     	str	wzr, [sp, #0x114]
     238: b90113ff     	str	wzr, [sp, #0x110]
     23c: b9010fff     	str	wzr, [sp, #0x10c]
     240: b9010bff     	str	wzr, [sp, #0x108]
     244: b90107ff     	str	wzr, [sp, #0x104]
     248: b90103ff     	str	wzr, [sp, #0x100]
     24c: b900ffff     	str	wzr, [sp, #0xfc]
     250: b900fbff     	str	wzr, [sp, #0xf8]
     254: b900f7ff     	str	wzr, [sp, #0xf4]
     258: b900f3ff     	str	wzr, [sp, #0xf0]
     25c: b900efff     	str	wzr, [sp, #0xec]
     260: b900ebff     	str	wzr, [sp, #0xe8]
     264: b900e7ff     	str	wzr, [sp, #0xe4]
     268: b900e3ff     	str	wzr, [sp, #0xe0]
     26c: b900dfff     	str	wzr, [sp, #0xdc]
     270: b900dbff     	str	wzr, [sp, #0xd8]
     274: b900d7ff     	str	wzr, [sp, #0xd4]
     278: b900d3ff     	str	wzr, [sp, #0xd0]
     27c: b900cfff     	str	wzr, [sp, #0xcc]
     280: b900cbff     	str	wzr, [sp, #0xc8]
     284: b900c7ff     	str	wzr, [sp, #0xc4]
     288: b900c3ff     	str	wzr, [sp, #0xc0]
     28c: b900bfff     	str	wzr, [sp, #0xbc]
     290: b900bbff     	str	wzr, [sp, #0xb8]
     294: b900b7ff     	str	wzr, [sp, #0xb4]
     298: b900b3ff     	str	wzr, [sp, #0xb0]
     29c: b900afff     	str	wzr, [sp, #0xac]
     2a0: b900abff     	str	wzr, [sp, #0xa8]
     2a4: b900a7ff     	str	wzr, [sp, #0xa4]
     2a8: b900a3ff     	str	wzr, [sp, #0xa0]
     2ac: b9009fff     	str	wzr, [sp, #0x9c]
     2b0: b9009bff     	str	wzr, [sp, #0x98]
     2b4: b90097ff     	str	wzr, [sp, #0x94]
     2b8: b90093ff     	str	wzr, [sp, #0x90]
     2bc: b9008fff     	str	wzr, [sp, #0x8c]
     2c0: b9008bff     	str	wzr, [sp, #0x88]
     2c4: b90087ff     	str	wzr, [sp, #0x84]
     2c8: b90083ff     	str	wzr, [sp, #0x80]
     2cc: b9007fff     	str	wzr, [sp, #0x7c]
     2d0: b9007bff     	str	wzr, [sp, #0x78]
     2d4: b90077ff     	str	wzr, [sp, #0x74]
     2d8: b90073ff     	str	wzr, [sp, #0x70]
     2dc: b9006fff     	str	wzr, [sp, #0x6c]
     2e0: b9006bff     	str	wzr, [sp, #0x68]
     2e4: b90067ff     	str	wzr, [sp, #0x64]
     2e8: b90063ff     	str	wzr, [sp, #0x60]
     2ec: b9005fff     	str	wzr, [sp, #0x5c]
     2f0: b9005bff     	str	wzr, [sp, #0x58]
     2f4: b90057ff     	str	wzr, [sp, #0x54]
     2f8: b90053ff     	str	wzr, [sp, #0x50]
     2fc: b9004fff     	str	wzr, [sp, #0x4c]
     300: 14000001     	b	0x304 <sgemm_micro_8x8_varK+0x128>
     304: b9404fe8     	ldr	w8, [sp, #0x4c]
     308: b9416fe9     	ldr	w9, [sp, #0x16c]
     30c: 6b090108     	subs	w8, w8, w9
     310: 5400350a     	b.ge	0x9b0 <sgemm_micro_8x8_varK+0x7d4>
     314: 14000001     	b	0x318 <sgemm_micro_8x8_varK+0x13c>
     318: f94003e8     	ldr	x8, [sp]
     31c: f9400909     	ldr	x9, [x8, #0x10]
     320: b9404fea     	ldr	w10, [sp, #0x4c]
     324: 531d714a     	lsl	w10, w10, #3
     328: 1100014a     	add	w10, w10, #0x0
     32c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     330: bd004be0     	str	s0, [sp, #0x48]
     334: f9400909     	ldr	x9, [x8, #0x10]
     338: b9404fea     	ldr	w10, [sp, #0x4c]
     33c: 531d714a     	lsl	w10, w10, #3
     340: 1100054a     	add	w10, w10, #0x1
     344: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     348: bd0047e0     	str	s0, [sp, #0x44]
     34c: f9400909     	ldr	x9, [x8, #0x10]
     350: b9404fea     	ldr	w10, [sp, #0x4c]
     354: 531d714a     	lsl	w10, w10, #3
     358: 1100094a     	add	w10, w10, #0x2
     35c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     360: bd0043e0     	str	s0, [sp, #0x40]
     364: f9400909     	ldr	x9, [x8, #0x10]
     368: b9404fea     	ldr	w10, [sp, #0x4c]
     36c: 531d714a     	lsl	w10, w10, #3
     370: 11000d4a     	add	w10, w10, #0x3
     374: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     378: bd003fe0     	str	s0, [sp, #0x3c]
     37c: f9400909     	ldr	x9, [x8, #0x10]
     380: b9404fea     	ldr	w10, [sp, #0x4c]
     384: 531d714a     	lsl	w10, w10, #3
     388: 1100114a     	add	w10, w10, #0x4
     38c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     390: bd003be0     	str	s0, [sp, #0x38]
     394: f9400909     	ldr	x9, [x8, #0x10]
     398: b9404fea     	ldr	w10, [sp, #0x4c]
     39c: 531d714a     	lsl	w10, w10, #3
     3a0: 1100154a     	add	w10, w10, #0x5
     3a4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3a8: bd0037e0     	str	s0, [sp, #0x34]
     3ac: f9400909     	ldr	x9, [x8, #0x10]
     3b0: b9404fea     	ldr	w10, [sp, #0x4c]
     3b4: 531d714a     	lsl	w10, w10, #3
     3b8: 1100194a     	add	w10, w10, #0x6
     3bc: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3c0: bd0033e0     	str	s0, [sp, #0x30]
     3c4: f9400909     	ldr	x9, [x8, #0x10]
     3c8: b9404fea     	ldr	w10, [sp, #0x4c]
     3cc: 531d714a     	lsl	w10, w10, #3
     3d0: 11001d4a     	add	w10, w10, #0x7
     3d4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3d8: bd002fe0     	str	s0, [sp, #0x2c]
     3dc: f9400509     	ldr	x9, [x8, #0x8]
     3e0: b9404fea     	ldr	w10, [sp, #0x4c]
     3e4: 531d714a     	lsl	w10, w10, #3
     3e8: 1100014a     	add	w10, w10, #0x0
     3ec: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     3f0: bd002be0     	str	s0, [sp, #0x28]
     3f4: f9400509     	ldr	x9, [x8, #0x8]
     3f8: b9404fea     	ldr	w10, [sp, #0x4c]
     3fc: 531d714a     	lsl	w10, w10, #3
     400: 1100054a     	add	w10, w10, #0x1
     404: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     408: bd0027e0     	str	s0, [sp, #0x24]
     40c: f9400509     	ldr	x9, [x8, #0x8]
     410: b9404fea     	ldr	w10, [sp, #0x4c]
     414: 531d714a     	lsl	w10, w10, #3
     418: 1100094a     	add	w10, w10, #0x2
     41c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     420: bd0023e0     	str	s0, [sp, #0x20]
     424: f9400509     	ldr	x9, [x8, #0x8]
     428: b9404fea     	ldr	w10, [sp, #0x4c]
     42c: 531d714a     	lsl	w10, w10, #3
     430: 11000d4a     	add	w10, w10, #0x3
     434: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     438: bd001fe0     	str	s0, [sp, #0x1c]
     43c: f9400509     	ldr	x9, [x8, #0x8]
     440: b9404fea     	ldr	w10, [sp, #0x4c]
     444: 531d714a     	lsl	w10, w10, #3
     448: 1100114a     	add	w10, w10, #0x4
     44c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     450: bd001be0     	str	s0, [sp, #0x18]
     454: f9400509     	ldr	x9, [x8, #0x8]
     458: b9404fea     	ldr	w10, [sp, #0x4c]
     45c: 531d714a     	lsl	w10, w10, #3
     460: 1100154a     	add	w10, w10, #0x5
     464: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     468: bd0017e0     	str	s0, [sp, #0x14]
     46c: f9400509     	ldr	x9, [x8, #0x8]
     470: b9404fea     	ldr	w10, [sp, #0x4c]
     474: 531d714a     	lsl	w10, w10, #3
     478: 1100194a     	add	w10, w10, #0x6
     47c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     480: bd0013e0     	str	s0, [sp, #0x10]
     484: f9400508     	ldr	x8, [x8, #0x8]
     488: b9404fe9     	ldr	w9, [sp, #0x4c]
     48c: 531d7129     	lsl	w9, w9, #3
     490: 11001d29     	add	w9, w9, #0x7
     494: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     498: bd000fe0     	str	s0, [sp, #0xc]
     49c: bd404be0     	ldr	s0, [sp, #0x48]
     4a0: bd402be1     	ldr	s1, [sp, #0x28]
     4a4: bd414fe2     	ldr	s2, [sp, #0x14c]
     4a8: 1f010800     	fmadd	s0, s0, s1, s2
     4ac: bd014fe0     	str	s0, [sp, #0x14c]
     4b0: bd404be0     	ldr	s0, [sp, #0x48]
     4b4: bd4027e1     	ldr	s1, [sp, #0x24]
     4b8: bd414be2     	ldr	s2, [sp, #0x148]
     4bc: 1f010800     	fmadd	s0, s0, s1, s2
     4c0: bd014be0     	str	s0, [sp, #0x148]
     4c4: bd404be0     	ldr	s0, [sp, #0x48]
     4c8: bd4023e1     	ldr	s1, [sp, #0x20]
     4cc: bd4147e2     	ldr	s2, [sp, #0x144]
     4d0: 1f010800     	fmadd	s0, s0, s1, s2
     4d4: bd0147e0     	str	s0, [sp, #0x144]
     4d8: bd404be0     	ldr	s0, [sp, #0x48]
     4dc: bd401fe1     	ldr	s1, [sp, #0x1c]
     4e0: bd4143e2     	ldr	s2, [sp, #0x140]
     4e4: 1f010800     	fmadd	s0, s0, s1, s2
     4e8: bd0143e0     	str	s0, [sp, #0x140]
     4ec: bd404be0     	ldr	s0, [sp, #0x48]
     4f0: bd401be1     	ldr	s1, [sp, #0x18]
     4f4: bd413fe2     	ldr	s2, [sp, #0x13c]
     4f8: 1f010800     	fmadd	s0, s0, s1, s2
     4fc: bd013fe0     	str	s0, [sp, #0x13c]
     500: bd404be0     	ldr	s0, [sp, #0x48]
     504: bd4017e1     	ldr	s1, [sp, #0x14]
     508: bd413be2     	ldr	s2, [sp, #0x138]
     50c: 1f010800     	fmadd	s0, s0, s1, s2
     510: bd013be0     	str	s0, [sp, #0x138]
     514: bd404be0     	ldr	s0, [sp, #0x48]
     518: bd4013e1     	ldr	s1, [sp, #0x10]
     51c: bd4137e2     	ldr	s2, [sp, #0x134]
     520: 1f010800     	fmadd	s0, s0, s1, s2
     524: bd0137e0     	str	s0, [sp, #0x134]
     528: bd404be0     	ldr	s0, [sp, #0x48]
     52c: bd400fe1     	ldr	s1, [sp, #0xc]
     530: bd4133e2     	ldr	s2, [sp, #0x130]
     534: 1f010800     	fmadd	s0, s0, s1, s2
     538: bd0133e0     	str	s0, [sp, #0x130]
     53c: bd4047e0     	ldr	s0, [sp, #0x44]
     540: bd402be1     	ldr	s1, [sp, #0x28]
     544: bd412fe2     	ldr	s2, [sp, #0x12c]
     548: 1f010800     	fmadd	s0, s0, s1, s2
     54c: bd012fe0     	str	s0, [sp, #0x12c]
     550: bd4047e0     	ldr	s0, [sp, #0x44]
     554: bd4027e1     	ldr	s1, [sp, #0x24]
     558: bd412be2     	ldr	s2, [sp, #0x128]
     55c: 1f010800     	fmadd	s0, s0, s1, s2
     560: bd012be0     	str	s0, [sp, #0x128]
     564: bd4047e0     	ldr	s0, [sp, #0x44]
     568: bd4023e1     	ldr	s1, [sp, #0x20]
     56c: bd4127e2     	ldr	s2, [sp, #0x124]
     570: 1f010800     	fmadd	s0, s0, s1, s2
     574: bd0127e0     	str	s0, [sp, #0x124]
     578: bd4047e0     	ldr	s0, [sp, #0x44]
     57c: bd401fe1     	ldr	s1, [sp, #0x1c]
     580: bd4123e2     	ldr	s2, [sp, #0x120]
     584: 1f010800     	fmadd	s0, s0, s1, s2
     588: bd0123e0     	str	s0, [sp, #0x120]
     58c: bd4047e0     	ldr	s0, [sp, #0x44]
     590: bd401be1     	ldr	s1, [sp, #0x18]
     594: bd411fe2     	ldr	s2, [sp, #0x11c]
     598: 1f010800     	fmadd	s0, s0, s1, s2
     59c: bd011fe0     	str	s0, [sp, #0x11c]
     5a0: bd4047e0     	ldr	s0, [sp, #0x44]
     5a4: bd4017e1     	ldr	s1, [sp, #0x14]
     5a8: bd411be2     	ldr	s2, [sp, #0x118]
     5ac: 1f010800     	fmadd	s0, s0, s1, s2
     5b0: bd011be0     	str	s0, [sp, #0x118]
     5b4: bd4047e0     	ldr	s0, [sp, #0x44]
     5b8: bd4013e1     	ldr	s1, [sp, #0x10]
     5bc: bd4117e2     	ldr	s2, [sp, #0x114]
     5c0: 1f010800     	fmadd	s0, s0, s1, s2
     5c4: bd0117e0     	str	s0, [sp, #0x114]
     5c8: bd4047e0     	ldr	s0, [sp, #0x44]
     5cc: bd400fe1     	ldr	s1, [sp, #0xc]
     5d0: bd4113e2     	ldr	s2, [sp, #0x110]
     5d4: 1f010800     	fmadd	s0, s0, s1, s2
     5d8: bd0113e0     	str	s0, [sp, #0x110]
     5dc: bd4043e0     	ldr	s0, [sp, #0x40]
     5e0: bd402be1     	ldr	s1, [sp, #0x28]
     5e4: bd410fe2     	ldr	s2, [sp, #0x10c]
     5e8: 1f010800     	fmadd	s0, s0, s1, s2
     5ec: bd010fe0     	str	s0, [sp, #0x10c]
     5f0: bd4043e0     	ldr	s0, [sp, #0x40]
     5f4: bd4027e1     	ldr	s1, [sp, #0x24]
     5f8: bd410be2     	ldr	s2, [sp, #0x108]
     5fc: 1f010800     	fmadd	s0, s0, s1, s2
     600: bd010be0     	str	s0, [sp, #0x108]
     604: bd4043e0     	ldr	s0, [sp, #0x40]
     608: bd4023e1     	ldr	s1, [sp, #0x20]
     60c: bd4107e2     	ldr	s2, [sp, #0x104]
     610: 1f010800     	fmadd	s0, s0, s1, s2
     614: bd0107e0     	str	s0, [sp, #0x104]
     618: bd4043e0     	ldr	s0, [sp, #0x40]
     61c: bd401fe1     	ldr	s1, [sp, #0x1c]
     620: bd4103e2     	ldr	s2, [sp, #0x100]
     624: 1f010800     	fmadd	s0, s0, s1, s2
     628: bd0103e0     	str	s0, [sp, #0x100]
     62c: bd4043e0     	ldr	s0, [sp, #0x40]
     630: bd401be1     	ldr	s1, [sp, #0x18]
     634: bd40ffe2     	ldr	s2, [sp, #0xfc]
     638: 1f010800     	fmadd	s0, s0, s1, s2
     63c: bd00ffe0     	str	s0, [sp, #0xfc]
     640: bd4043e0     	ldr	s0, [sp, #0x40]
     644: bd4017e1     	ldr	s1, [sp, #0x14]
     648: bd40fbe2     	ldr	s2, [sp, #0xf8]
     64c: 1f010800     	fmadd	s0, s0, s1, s2
     650: bd00fbe0     	str	s0, [sp, #0xf8]
     654: bd4043e0     	ldr	s0, [sp, #0x40]
     658: bd4013e1     	ldr	s1, [sp, #0x10]
     65c: bd40f7e2     	ldr	s2, [sp, #0xf4]
     660: 1f010800     	fmadd	s0, s0, s1, s2
     664: bd00f7e0     	str	s0, [sp, #0xf4]
     668: bd4043e0     	ldr	s0, [sp, #0x40]
     66c: bd400fe1     	ldr	s1, [sp, #0xc]
     670: bd40f3e2     	ldr	s2, [sp, #0xf0]
     674: 1f010800     	fmadd	s0, s0, s1, s2
     678: bd00f3e0     	str	s0, [sp, #0xf0]
     67c: bd403fe0     	ldr	s0, [sp, #0x3c]
     680: bd402be1     	ldr	s1, [sp, #0x28]
     684: bd40efe2     	ldr	s2, [sp, #0xec]
     688: 1f010800     	fmadd	s0, s0, s1, s2
     68c: bd00efe0     	str	s0, [sp, #0xec]
     690: bd403fe0     	ldr	s0, [sp, #0x3c]
     694: bd4027e1     	ldr	s1, [sp, #0x24]
     698: bd40ebe2     	ldr	s2, [sp, #0xe8]
     69c: 1f010800     	fmadd	s0, s0, s1, s2
     6a0: bd00ebe0     	str	s0, [sp, #0xe8]
     6a4: bd403fe0     	ldr	s0, [sp, #0x3c]
     6a8: bd4023e1     	ldr	s1, [sp, #0x20]
     6ac: bd40e7e2     	ldr	s2, [sp, #0xe4]
     6b0: 1f010800     	fmadd	s0, s0, s1, s2
     6b4: bd00e7e0     	str	s0, [sp, #0xe4]
     6b8: bd403fe0     	ldr	s0, [sp, #0x3c]
     6bc: bd401fe1     	ldr	s1, [sp, #0x1c]
     6c0: bd40e3e2     	ldr	s2, [sp, #0xe0]
     6c4: 1f010800     	fmadd	s0, s0, s1, s2
     6c8: bd00e3e0     	str	s0, [sp, #0xe0]
     6cc: bd403fe0     	ldr	s0, [sp, #0x3c]
     6d0: bd401be1     	ldr	s1, [sp, #0x18]
     6d4: bd40dfe2     	ldr	s2, [sp, #0xdc]
     6d8: 1f010800     	fmadd	s0, s0, s1, s2
     6dc: bd00dfe0     	str	s0, [sp, #0xdc]
     6e0: bd403fe0     	ldr	s0, [sp, #0x3c]
     6e4: bd4017e1     	ldr	s1, [sp, #0x14]
     6e8: bd40dbe2     	ldr	s2, [sp, #0xd8]
     6ec: 1f010800     	fmadd	s0, s0, s1, s2
     6f0: bd00dbe0     	str	s0, [sp, #0xd8]
     6f4: bd403fe0     	ldr	s0, [sp, #0x3c]
     6f8: bd4013e1     	ldr	s1, [sp, #0x10]
     6fc: bd40d7e2     	ldr	s2, [sp, #0xd4]
     700: 1f010800     	fmadd	s0, s0, s1, s2
     704: bd00d7e0     	str	s0, [sp, #0xd4]
     708: bd403fe0     	ldr	s0, [sp, #0x3c]
     70c: bd400fe1     	ldr	s1, [sp, #0xc]
     710: bd40d3e2     	ldr	s2, [sp, #0xd0]
     714: 1f010800     	fmadd	s0, s0, s1, s2
     718: bd00d3e0     	str	s0, [sp, #0xd0]
     71c: bd403be0     	ldr	s0, [sp, #0x38]
     720: bd402be1     	ldr	s1, [sp, #0x28]
     724: bd40cfe2     	ldr	s2, [sp, #0xcc]
     728: 1f010800     	fmadd	s0, s0, s1, s2
     72c: bd00cfe0     	str	s0, [sp, #0xcc]
     730: bd403be0     	ldr	s0, [sp, #0x38]
     734: bd4027e1     	ldr	s1, [sp, #0x24]
     738: bd40cbe2     	ldr	s2, [sp, #0xc8]
     73c: 1f010800     	fmadd	s0, s0, s1, s2
     740: bd00cbe0     	str	s0, [sp, #0xc8]
     744: bd403be0     	ldr	s0, [sp, #0x38]
     748: bd4023e1     	ldr	s1, [sp, #0x20]
     74c: bd40c7e2     	ldr	s2, [sp, #0xc4]
     750: 1f010800     	fmadd	s0, s0, s1, s2
     754: bd00c7e0     	str	s0, [sp, #0xc4]
     758: bd403be0     	ldr	s0, [sp, #0x38]
     75c: bd401fe1     	ldr	s1, [sp, #0x1c]
     760: bd40c3e2     	ldr	s2, [sp, #0xc0]
     764: 1f010800     	fmadd	s0, s0, s1, s2
     768: bd00c3e0     	str	s0, [sp, #0xc0]
     76c: bd403be0     	ldr	s0, [sp, #0x38]
     770: bd401be1     	ldr	s1, [sp, #0x18]
     774: bd40bfe2     	ldr	s2, [sp, #0xbc]
     778: 1f010800     	fmadd	s0, s0, s1, s2
     77c: bd00bfe0     	str	s0, [sp, #0xbc]
     780: bd403be0     	ldr	s0, [sp, #0x38]
     784: bd4017e1     	ldr	s1, [sp, #0x14]
     788: bd40bbe2     	ldr	s2, [sp, #0xb8]
     78c: 1f010800     	fmadd	s0, s0, s1, s2
     790: bd00bbe0     	str	s0, [sp, #0xb8]
     794: bd403be0     	ldr	s0, [sp, #0x38]
     798: bd4013e1     	ldr	s1, [sp, #0x10]
     79c: bd40b7e2     	ldr	s2, [sp, #0xb4]
     7a0: 1f010800     	fmadd	s0, s0, s1, s2
     7a4: bd00b7e0     	str	s0, [sp, #0xb4]
     7a8: bd403be0     	ldr	s0, [sp, #0x38]
     7ac: bd400fe1     	ldr	s1, [sp, #0xc]
     7b0: bd40b3e2     	ldr	s2, [sp, #0xb0]
     7b4: 1f010800     	fmadd	s0, s0, s1, s2
     7b8: bd00b3e0     	str	s0, [sp, #0xb0]
     7bc: bd4037e0     	ldr	s0, [sp, #0x34]
     7c0: bd402be1     	ldr	s1, [sp, #0x28]
     7c4: bd40afe2     	ldr	s2, [sp, #0xac]
     7c8: 1f010800     	fmadd	s0, s0, s1, s2
     7cc: bd00afe0     	str	s0, [sp, #0xac]
     7d0: bd4037e0     	ldr	s0, [sp, #0x34]
     7d4: bd4027e1     	ldr	s1, [sp, #0x24]
     7d8: bd40abe2     	ldr	s2, [sp, #0xa8]
     7dc: 1f010800     	fmadd	s0, s0, s1, s2
     7e0: bd00abe0     	str	s0, [sp, #0xa8]
     7e4: bd4037e0     	ldr	s0, [sp, #0x34]
     7e8: bd4023e1     	ldr	s1, [sp, #0x20]
     7ec: bd40a7e2     	ldr	s2, [sp, #0xa4]
     7f0: 1f010800     	fmadd	s0, s0, s1, s2
     7f4: bd00a7e0     	str	s0, [sp, #0xa4]
     7f8: bd4037e0     	ldr	s0, [sp, #0x34]
     7fc: bd401fe1     	ldr	s1, [sp, #0x1c]
     800: bd40a3e2     	ldr	s2, [sp, #0xa0]
     804: 1f010800     	fmadd	s0, s0, s1, s2
     808: bd00a3e0     	str	s0, [sp, #0xa0]
     80c: bd4037e0     	ldr	s0, [sp, #0x34]
     810: bd401be1     	ldr	s1, [sp, #0x18]
     814: bd409fe2     	ldr	s2, [sp, #0x9c]
     818: 1f010800     	fmadd	s0, s0, s1, s2
     81c: bd009fe0     	str	s0, [sp, #0x9c]
     820: bd4037e0     	ldr	s0, [sp, #0x34]
     824: bd4017e1     	ldr	s1, [sp, #0x14]
     828: bd409be2     	ldr	s2, [sp, #0x98]
     82c: 1f010800     	fmadd	s0, s0, s1, s2
     830: bd009be0     	str	s0, [sp, #0x98]
     834: bd4037e0     	ldr	s0, [sp, #0x34]
     838: bd4013e1     	ldr	s1, [sp, #0x10]
     83c: bd4097e2     	ldr	s2, [sp, #0x94]
     840: 1f010800     	fmadd	s0, s0, s1, s2
     844: bd0097e0     	str	s0, [sp, #0x94]
     848: bd4037e0     	ldr	s0, [sp, #0x34]
     84c: bd400fe1     	ldr	s1, [sp, #0xc]
     850: bd4093e2     	ldr	s2, [sp, #0x90]
     854: 1f010800     	fmadd	s0, s0, s1, s2
     858: bd0093e0     	str	s0, [sp, #0x90]
     85c: bd4033e0     	ldr	s0, [sp, #0x30]
     860: bd402be1     	ldr	s1, [sp, #0x28]
     864: bd408fe2     	ldr	s2, [sp, #0x8c]
     868: 1f010800     	fmadd	s0, s0, s1, s2
     86c: bd008fe0     	str	s0, [sp, #0x8c]
     870: bd4033e0     	ldr	s0, [sp, #0x30]
     874: bd4027e1     	ldr	s1, [sp, #0x24]
     878: bd408be2     	ldr	s2, [sp, #0x88]
     87c: 1f010800     	fmadd	s0, s0, s1, s2
     880: bd008be0     	str	s0, [sp, #0x88]
     884: bd4033e0     	ldr	s0, [sp, #0x30]
     888: bd4023e1     	ldr	s1, [sp, #0x20]
     88c: bd4087e2     	ldr	s2, [sp, #0x84]
     890: 1f010800     	fmadd	s0, s0, s1, s2
     894: bd0087e0     	str	s0, [sp, #0x84]
     898: bd4033e0     	ldr	s0, [sp, #0x30]
     89c: bd401fe1     	ldr	s1, [sp, #0x1c]
     8a0: bd4083e2     	ldr	s2, [sp, #0x80]
     8a4: 1f010800     	fmadd	s0, s0, s1, s2
     8a8: bd0083e0     	str	s0, [sp, #0x80]
     8ac: bd4033e0     	ldr	s0, [sp, #0x30]
     8b0: bd401be1     	ldr	s1, [sp, #0x18]
     8b4: bd407fe2     	ldr	s2, [sp, #0x7c]
     8b8: 1f010800     	fmadd	s0, s0, s1, s2
     8bc: bd007fe0     	str	s0, [sp, #0x7c]
     8c0: bd4033e0     	ldr	s0, [sp, #0x30]
     8c4: bd4017e1     	ldr	s1, [sp, #0x14]
     8c8: bd407be2     	ldr	s2, [sp, #0x78]
     8cc: 1f010800     	fmadd	s0, s0, s1, s2
     8d0: bd007be0     	str	s0, [sp, #0x78]
     8d4: bd4033e0     	ldr	s0, [sp, #0x30]
     8d8: bd4013e1     	ldr	s1, [sp, #0x10]
     8dc: bd4077e2     	ldr	s2, [sp, #0x74]
     8e0: 1f010800     	fmadd	s0, s0, s1, s2
     8e4: bd0077e0     	str	s0, [sp, #0x74]
     8e8: bd4033e0     	ldr	s0, [sp, #0x30]
     8ec: bd400fe1     	ldr	s1, [sp, #0xc]
     8f0: bd4073e2     	ldr	s2, [sp, #0x70]
     8f4: 1f010800     	fmadd	s0, s0, s1, s2
     8f8: bd0073e0     	str	s0, [sp, #0x70]
     8fc: bd402fe0     	ldr	s0, [sp, #0x2c]
     900: bd402be1     	ldr	s1, [sp, #0x28]
     904: bd406fe2     	ldr	s2, [sp, #0x6c]
     908: 1f010800     	fmadd	s0, s0, s1, s2
     90c: bd006fe0     	str	s0, [sp, #0x6c]
     910: bd402fe0     	ldr	s0, [sp, #0x2c]
     914: bd4027e1     	ldr	s1, [sp, #0x24]
     918: bd406be2     	ldr	s2, [sp, #0x68]
     91c: 1f010800     	fmadd	s0, s0, s1, s2
     920: bd006be0     	str	s0, [sp, #0x68]
     924: bd402fe0     	ldr	s0, [sp, #0x2c]
     928: bd4023e1     	ldr	s1, [sp, #0x20]
     92c: bd4067e2     	ldr	s2, [sp, #0x64]
     930: 1f010800     	fmadd	s0, s0, s1, s2
     934: bd0067e0     	str	s0, [sp, #0x64]
     938: bd402fe0     	ldr	s0, [sp, #0x2c]
     93c: bd401fe1     	ldr	s1, [sp, #0x1c]
     940: bd4063e2     	ldr	s2, [sp, #0x60]
     944: 1f010800     	fmadd	s0, s0, s1, s2
     948: bd0063e0     	str	s0, [sp, #0x60]
     94c: bd402fe0     	ldr	s0, [sp, #0x2c]
     950: bd401be1     	ldr	s1, [sp, #0x18]
     954: bd405fe2     	ldr	s2, [sp, #0x5c]
     958: 1f010800     	fmadd	s0, s0, s1, s2
     95c: bd005fe0     	str	s0, [sp, #0x5c]
     960: bd402fe0     	ldr	s0, [sp, #0x2c]
     964: bd4017e1     	ldr	s1, [sp, #0x14]
     968: bd405be2     	ldr	s2, [sp, #0x58]
     96c: 1f010800     	fmadd	s0, s0, s1, s2
     970: bd005be0     	str	s0, [sp, #0x58]
     974: bd402fe0     	ldr	s0, [sp, #0x2c]
     978: bd4013e1     	ldr	s1, [sp, #0x10]
     97c: bd4057e2     	ldr	s2, [sp, #0x54]
     980: 1f010800     	fmadd	s0, s0, s1, s2
     984: bd0057e0     	str	s0, [sp, #0x54]
     988: bd402fe0     	ldr	s0, [sp, #0x2c]
     98c: bd400fe1     	ldr	s1, [sp, #0xc]
     990: bd4053e2     	ldr	s2, [sp, #0x50]
     994: 1f010800     	fmadd	s0, s0, s1, s2
     998: bd0053e0     	str	s0, [sp, #0x50]
     99c: 14000001     	b	0x9a0 <sgemm_micro_8x8_varK+0x7c4>
     9a0: b9404fe8     	ldr	w8, [sp, #0x4c]
     9a4: 11000508     	add	w8, w8, #0x1
     9a8: b9004fe8     	str	w8, [sp, #0x4c]
     9ac: 17fffe56     	b	0x304 <sgemm_micro_8x8_varK+0x128>
     9b0: f94003e8     	ldr	x8, [sp]
     9b4: bd414fe0     	ldr	s0, [sp, #0x14c]
     9b8: f9400109     	ldr	x9, [x8]
     9bc: bd000120     	str	s0, [x9]
     9c0: bd414be0     	ldr	s0, [sp, #0x148]
     9c4: f9400109     	ldr	x9, [x8]
     9c8: bd000520     	str	s0, [x9, #0x4]
     9cc: bd4147e0     	ldr	s0, [sp, #0x144]
     9d0: f9400109     	ldr	x9, [x8]
     9d4: bd000920     	str	s0, [x9, #0x8]
     9d8: bd4143e0     	ldr	s0, [sp, #0x140]
     9dc: f9400109     	ldr	x9, [x8]
     9e0: bd000d20     	str	s0, [x9, #0xc]
     9e4: bd413fe0     	ldr	s0, [sp, #0x13c]
     9e8: f9400109     	ldr	x9, [x8]
     9ec: bd001120     	str	s0, [x9, #0x10]
     9f0: bd413be0     	ldr	s0, [sp, #0x138]
     9f4: f9400109     	ldr	x9, [x8]
     9f8: bd001520     	str	s0, [x9, #0x14]
     9fc: bd4137e0     	ldr	s0, [sp, #0x134]
     a00: f9400109     	ldr	x9, [x8]
     a04: bd001920     	str	s0, [x9, #0x18]
     a08: bd4133e0     	ldr	s0, [sp, #0x130]
     a0c: f9400109     	ldr	x9, [x8]
     a10: bd001d20     	str	s0, [x9, #0x1c]
     a14: bd412fe0     	ldr	s0, [sp, #0x12c]
     a18: f9400109     	ldr	x9, [x8]
     a1c: bd002120     	str	s0, [x9, #0x20]
     a20: bd412be0     	ldr	s0, [sp, #0x128]
     a24: f9400109     	ldr	x9, [x8]
     a28: bd002520     	str	s0, [x9, #0x24]
     a2c: bd4127e0     	ldr	s0, [sp, #0x124]
     a30: f9400109     	ldr	x9, [x8]
     a34: bd002920     	str	s0, [x9, #0x28]
     a38: bd4123e0     	ldr	s0, [sp, #0x120]
     a3c: f9400109     	ldr	x9, [x8]
     a40: bd002d20     	str	s0, [x9, #0x2c]
     a44: bd411fe0     	ldr	s0, [sp, #0x11c]
     a48: f9400109     	ldr	x9, [x8]
     a4c: bd003120     	str	s0, [x9, #0x30]
     a50: bd411be0     	ldr	s0, [sp, #0x118]
     a54: f9400109     	ldr	x9, [x8]
     a58: bd003520     	str	s0, [x9, #0x34]
     a5c: bd4117e0     	ldr	s0, [sp, #0x114]
     a60: f9400109     	ldr	x9, [x8]
     a64: bd003920     	str	s0, [x9, #0x38]
     a68: bd4113e0     	ldr	s0, [sp, #0x110]
     a6c: f9400109     	ldr	x9, [x8]
     a70: bd003d20     	str	s0, [x9, #0x3c]
     a74: bd410fe0     	ldr	s0, [sp, #0x10c]
     a78: f9400109     	ldr	x9, [x8]
     a7c: bd004120     	str	s0, [x9, #0x40]
     a80: bd410be0     	ldr	s0, [sp, #0x108]
     a84: f9400109     	ldr	x9, [x8]
     a88: bd004520     	str	s0, [x9, #0x44]
     a8c: bd4107e0     	ldr	s0, [sp, #0x104]
     a90: f9400109     	ldr	x9, [x8]
     a94: bd004920     	str	s0, [x9, #0x48]
     a98: bd4103e0     	ldr	s0, [sp, #0x100]
     a9c: f9400109     	ldr	x9, [x8]
     aa0: bd004d20     	str	s0, [x9, #0x4c]
     aa4: bd40ffe0     	ldr	s0, [sp, #0xfc]
     aa8: f9400109     	ldr	x9, [x8]
     aac: bd005120     	str	s0, [x9, #0x50]
     ab0: bd40fbe0     	ldr	s0, [sp, #0xf8]
     ab4: f9400109     	ldr	x9, [x8]
     ab8: bd005520     	str	s0, [x9, #0x54]
     abc: bd40f7e0     	ldr	s0, [sp, #0xf4]
     ac0: f9400109     	ldr	x9, [x8]
     ac4: bd005920     	str	s0, [x9, #0x58]
     ac8: bd40f3e0     	ldr	s0, [sp, #0xf0]
     acc: f9400109     	ldr	x9, [x8]
     ad0: bd005d20     	str	s0, [x9, #0x5c]
     ad4: bd40efe0     	ldr	s0, [sp, #0xec]
     ad8: f9400109     	ldr	x9, [x8]
     adc: bd006120     	str	s0, [x9, #0x60]
     ae0: bd40ebe0     	ldr	s0, [sp, #0xe8]
     ae4: f9400109     	ldr	x9, [x8]
     ae8: bd006520     	str	s0, [x9, #0x64]
     aec: bd40e7e0     	ldr	s0, [sp, #0xe4]
     af0: f9400109     	ldr	x9, [x8]
     af4: bd006920     	str	s0, [x9, #0x68]
     af8: bd40e3e0     	ldr	s0, [sp, #0xe0]
     afc: f9400109     	ldr	x9, [x8]
     b00: bd006d20     	str	s0, [x9, #0x6c]
     b04: bd40dfe0     	ldr	s0, [sp, #0xdc]
     b08: f9400109     	ldr	x9, [x8]
     b0c: bd007120     	str	s0, [x9, #0x70]
     b10: bd40dbe0     	ldr	s0, [sp, #0xd8]
     b14: f9400109     	ldr	x9, [x8]
     b18: bd007520     	str	s0, [x9, #0x74]
     b1c: bd40d7e0     	ldr	s0, [sp, #0xd4]
     b20: f9400109     	ldr	x9, [x8]
     b24: bd007920     	str	s0, [x9, #0x78]
     b28: bd40d3e0     	ldr	s0, [sp, #0xd0]
     b2c: f9400109     	ldr	x9, [x8]
     b30: bd007d20     	str	s0, [x9, #0x7c]
     b34: bd40cfe0     	ldr	s0, [sp, #0xcc]
     b38: f9400109     	ldr	x9, [x8]
     b3c: bd008120     	str	s0, [x9, #0x80]
     b40: bd40cbe0     	ldr	s0, [sp, #0xc8]
     b44: f9400109     	ldr	x9, [x8]
     b48: bd008520     	str	s0, [x9, #0x84]
     b4c: bd40c7e0     	ldr	s0, [sp, #0xc4]
     b50: f9400109     	ldr	x9, [x8]
     b54: bd008920     	str	s0, [x9, #0x88]
     b58: bd40c3e0     	ldr	s0, [sp, #0xc0]
     b5c: f9400109     	ldr	x9, [x8]
     b60: bd008d20     	str	s0, [x9, #0x8c]
     b64: bd40bfe0     	ldr	s0, [sp, #0xbc]
     b68: f9400109     	ldr	x9, [x8]
     b6c: bd009120     	str	s0, [x9, #0x90]
     b70: bd40bbe0     	ldr	s0, [sp, #0xb8]
     b74: f9400109     	ldr	x9, [x8]
     b78: bd009520     	str	s0, [x9, #0x94]
     b7c: bd40b7e0     	ldr	s0, [sp, #0xb4]
     b80: f9400109     	ldr	x9, [x8]
     b84: bd009920     	str	s0, [x9, #0x98]
     b88: bd40b3e0     	ldr	s0, [sp, #0xb0]
     b8c: f9400109     	ldr	x9, [x8]
     b90: bd009d20     	str	s0, [x9, #0x9c]
     b94: bd40afe0     	ldr	s0, [sp, #0xac]
     b98: f9400109     	ldr	x9, [x8]
     b9c: bd00a120     	str	s0, [x9, #0xa0]
     ba0: bd40abe0     	ldr	s0, [sp, #0xa8]
     ba4: f9400109     	ldr	x9, [x8]
     ba8: bd00a520     	str	s0, [x9, #0xa4]
     bac: bd40a7e0     	ldr	s0, [sp, #0xa4]
     bb0: f9400109     	ldr	x9, [x8]
     bb4: bd00a920     	str	s0, [x9, #0xa8]
     bb8: bd40a3e0     	ldr	s0, [sp, #0xa0]
     bbc: f9400109     	ldr	x9, [x8]
     bc0: bd00ad20     	str	s0, [x9, #0xac]
     bc4: bd409fe0     	ldr	s0, [sp, #0x9c]
     bc8: f9400109     	ldr	x9, [x8]
     bcc: bd00b120     	str	s0, [x9, #0xb0]
     bd0: bd409be0     	ldr	s0, [sp, #0x98]
     bd4: f9400109     	ldr	x9, [x8]
     bd8: bd00b520     	str	s0, [x9, #0xb4]
     bdc: bd4097e0     	ldr	s0, [sp, #0x94]
     be0: f9400109     	ldr	x9, [x8]
     be4: bd00b920     	str	s0, [x9, #0xb8]
     be8: bd4093e0     	ldr	s0, [sp, #0x90]
     bec: f9400109     	ldr	x9, [x8]
     bf0: bd00bd20     	str	s0, [x9, #0xbc]
     bf4: bd408fe0     	ldr	s0, [sp, #0x8c]
     bf8: f9400109     	ldr	x9, [x8]
     bfc: bd00c120     	str	s0, [x9, #0xc0]
     c00: bd408be0     	ldr	s0, [sp, #0x88]
     c04: f9400109     	ldr	x9, [x8]
     c08: bd00c520     	str	s0, [x9, #0xc4]
     c0c: bd4087e0     	ldr	s0, [sp, #0x84]
     c10: f9400109     	ldr	x9, [x8]
     c14: bd00c920     	str	s0, [x9, #0xc8]
     c18: bd4083e0     	ldr	s0, [sp, #0x80]
     c1c: f9400109     	ldr	x9, [x8]
     c20: bd00cd20     	str	s0, [x9, #0xcc]
     c24: bd407fe0     	ldr	s0, [sp, #0x7c]
     c28: f9400109     	ldr	x9, [x8]
     c2c: bd00d120     	str	s0, [x9, #0xd0]
     c30: bd407be0     	ldr	s0, [sp, #0x78]
     c34: f9400109     	ldr	x9, [x8]
     c38: bd00d520     	str	s0, [x9, #0xd4]
     c3c: bd4077e0     	ldr	s0, [sp, #0x74]
     c40: f9400109     	ldr	x9, [x8]
     c44: bd00d920     	str	s0, [x9, #0xd8]
     c48: bd4073e0     	ldr	s0, [sp, #0x70]
     c4c: f9400109     	ldr	x9, [x8]
     c50: bd00dd20     	str	s0, [x9, #0xdc]
     c54: bd406fe0     	ldr	s0, [sp, #0x6c]
     c58: f9400109     	ldr	x9, [x8]
     c5c: bd00e120     	str	s0, [x9, #0xe0]
     c60: bd406be0     	ldr	s0, [sp, #0x68]
     c64: f9400109     	ldr	x9, [x8]
     c68: bd00e520     	str	s0, [x9, #0xe4]
     c6c: bd4067e0     	ldr	s0, [sp, #0x64]
     c70: f9400109     	ldr	x9, [x8]
     c74: bd00e920     	str	s0, [x9, #0xe8]
     c78: bd4063e0     	ldr	s0, [sp, #0x60]
     c7c: f9400109     	ldr	x9, [x8]
     c80: bd00ed20     	str	s0, [x9, #0xec]
     c84: bd405fe0     	ldr	s0, [sp, #0x5c]
     c88: f9400109     	ldr	x9, [x8]
     c8c: bd00f120     	str	s0, [x9, #0xf0]
     c90: bd405be0     	ldr	s0, [sp, #0x58]
     c94: f9400109     	ldr	x9, [x8]
     c98: bd00f520     	str	s0, [x9, #0xf4]
     c9c: bd4057e0     	ldr	s0, [sp, #0x54]
     ca0: f9400109     	ldr	x9, [x8]
     ca4: bd00f920     	str	s0, [x9, #0xf8]
     ca8: bd4053e0     	ldr	s0, [sp, #0x50]
     cac: f9400108     	ldr	x8, [x8]
     cb0: bd00fd00     	str	s0, [x8, #0xfc]
     cb4: f940bbfd     	ldr	x29, [sp, #0x170]
     cb8: 910603ff     	add	sp, sp, #0x180
     cbc: d65f03c0     	ret
