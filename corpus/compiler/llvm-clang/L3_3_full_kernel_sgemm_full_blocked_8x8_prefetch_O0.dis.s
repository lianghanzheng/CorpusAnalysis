
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_prefetch>:
       0: d10183ff     	sub	sp, sp, #0x60
       4: a9057bfd     	stp	x29, x30, [sp, #0x50]
       8: 910143fd     	add	x29, sp, #0x50
       c: b81fc3a0     	stur	w0, [x29, #-0x4]
      10: b81f83a1     	stur	w1, [x29, #-0x8]
      14: b81f43a2     	stur	w2, [x29, #-0xc]
      18: f81e83a3     	stur	x3, [x29, #-0x18]
      1c: f81e03a4     	stur	x4, [x29, #-0x20]
      20: f90017e5     	str	x5, [sp, #0x28]
      24: b90027ff     	str	wzr, [sp, #0x24]
      28: 14000001     	b	0x2c <sgemm_full_blocked_8x8_prefetch+0x2c>
      2c: b94027e8     	ldr	w8, [sp, #0x24]
      30: b85fc3a9     	ldur	w9, [x29, #-0x4]
      34: 6b090108     	subs	w8, w8, w9
      38: 54000e0a     	b.ge	0x1f8 <sgemm_full_blocked_8x8_prefetch+0x1f8>
      3c: 14000001     	b	0x40 <sgemm_full_blocked_8x8_prefetch+0x40>
      40: b85fc3a8     	ldur	w8, [x29, #-0x4]
      44: b94027e9     	ldr	w9, [sp, #0x24]
      48: 6b090108     	subs	w8, w8, w9
      4c: 71002108     	subs	w8, w8, #0x8
      50: 540000ea     	b.ge	0x6c <sgemm_full_blocked_8x8_prefetch+0x6c>
      54: 14000001     	b	0x58 <sgemm_full_blocked_8x8_prefetch+0x58>
      58: b85fc3a8     	ldur	w8, [x29, #-0x4]
      5c: b94027e9     	ldr	w9, [sp, #0x24]
      60: 6b090108     	subs	w8, w8, w9
      64: b90013e8     	str	w8, [sp, #0x10]
      68: 14000004     	b	0x78 <sgemm_full_blocked_8x8_prefetch+0x78>
      6c: 52800108     	mov	w8, #0x8                // =8
      70: b90013e8     	str	w8, [sp, #0x10]
      74: 14000001     	b	0x78 <sgemm_full_blocked_8x8_prefetch+0x78>
      78: b94013e8     	ldr	w8, [sp, #0x10]
      7c: b90023e8     	str	w8, [sp, #0x20]
      80: b9001fff     	str	wzr, [sp, #0x1c]
      84: 14000001     	b	0x88 <sgemm_full_blocked_8x8_prefetch+0x88>
      88: b9401fe8     	ldr	w8, [sp, #0x1c]
      8c: b85f83a9     	ldur	w9, [x29, #-0x8]
      90: 6b090108     	subs	w8, w8, w9
      94: 54000a8a     	b.ge	0x1e4 <sgemm_full_blocked_8x8_prefetch+0x1e4>
      98: 14000001     	b	0x9c <sgemm_full_blocked_8x8_prefetch+0x9c>
      9c: b85f83a8     	ldur	w8, [x29, #-0x8]
      a0: b9401fe9     	ldr	w9, [sp, #0x1c]
      a4: 6b090108     	subs	w8, w8, w9
      a8: 71002108     	subs	w8, w8, #0x8
      ac: 540000ea     	b.ge	0xc8 <sgemm_full_blocked_8x8_prefetch+0xc8>
      b0: 14000001     	b	0xb4 <sgemm_full_blocked_8x8_prefetch+0xb4>
      b4: b85f83a8     	ldur	w8, [x29, #-0x8]
      b8: b9401fe9     	ldr	w9, [sp, #0x1c]
      bc: 6b090108     	subs	w8, w8, w9
      c0: b9000fe8     	str	w8, [sp, #0xc]
      c4: 14000004     	b	0xd4 <sgemm_full_blocked_8x8_prefetch+0xd4>
      c8: 52800108     	mov	w8, #0x8                // =8
      cc: b9000fe8     	str	w8, [sp, #0xc]
      d0: 14000001     	b	0xd4 <sgemm_full_blocked_8x8_prefetch+0xd4>
      d4: b9400fe8     	ldr	w8, [sp, #0xc]
      d8: b9001be8     	str	w8, [sp, #0x18]
      dc: b94023e8     	ldr	w8, [sp, #0x20]
      e0: 71002108     	subs	w8, w8, #0x8
      e4: 54000761     	b.ne	0x1d0 <sgemm_full_blocked_8x8_prefetch+0x1d0>
      e8: 14000001     	b	0xec <sgemm_full_blocked_8x8_prefetch+0xec>
      ec: b9401be8     	ldr	w8, [sp, #0x18]
      f0: 71002108     	subs	w8, w8, #0x8
      f4: 540006e1     	b.ne	0x1d0 <sgemm_full_blocked_8x8_prefetch+0x1d0>
      f8: 14000001     	b	0xfc <sgemm_full_blocked_8x8_prefetch+0xfc>
      fc: b90017ff     	str	wzr, [sp, #0x14]
     100: 14000001     	b	0x104 <sgemm_full_blocked_8x8_prefetch+0x104>
     104: b94017e8     	ldr	w8, [sp, #0x14]
     108: b85f43a9     	ldur	w9, [x29, #-0xc]
     10c: 6b090108     	subs	w8, w8, w9
     110: 5400036a     	b.ge	0x17c <sgemm_full_blocked_8x8_prefetch+0x17c>
     114: 14000001     	b	0x118 <sgemm_full_blocked_8x8_prefetch+0x118>
     118: f85e83a8     	ldur	x8, [x29, #-0x18]
     11c: b94027e9     	ldr	w9, [sp, #0x24]
     120: b94017ea     	ldr	w10, [sp, #0x14]
     124: 0b0a0129     	add	w9, w9, w10
     128: b85f43aa     	ldur	w10, [x29, #-0xc]
     12c: 1b0a7d2a     	mul	w10, w9, w10
     130: 2a0a03e9     	mov	w9, w10
     134: 93407d29     	sxtw	x9, w9
     138: d37ef529     	lsl	x9, x9, #2
     13c: f8a96900     	prfm	pldl1keep, [x8, x9]
     140: f85e03a8     	ldur	x8, [x29, #-0x20]
     144: b94017e9     	ldr	w9, [sp, #0x14]
     148: b85f83aa     	ldur	w10, [x29, #-0x8]
     14c: 1b0a7d29     	mul	w9, w9, w10
     150: b9401fea     	ldr	w10, [sp, #0x1c]
     154: 0b0a012a     	add	w10, w9, w10
     158: 2a0a03e9     	mov	w9, w10
     15c: 93407d29     	sxtw	x9, w9
     160: d37ef529     	lsl	x9, x9, #2
     164: f8a96900     	prfm	pldl1keep, [x8, x9]
     168: 14000001     	b	0x16c <sgemm_full_blocked_8x8_prefetch+0x16c>
     16c: b94017e8     	ldr	w8, [sp, #0x14]
     170: 11000508     	add	w8, w8, #0x1
     174: b90017e8     	str	w8, [sp, #0x14]
     178: 17ffffe3     	b	0x104 <sgemm_full_blocked_8x8_prefetch+0x104>
     17c: b85f43a0     	ldur	w0, [x29, #-0xc]
     180: f85e83a8     	ldur	x8, [x29, #-0x18]
     184: b94027e9     	ldr	w9, [sp, #0x24]
     188: b85f43aa     	ldur	w10, [x29, #-0xc]
     18c: 1b0a7d29     	mul	w9, w9, w10
     190: 8b29c901     	add	x1, x8, w9, sxtw #2
     194: b85f43a2     	ldur	w2, [x29, #-0xc]
     198: f85e03a8     	ldur	x8, [x29, #-0x20]
     19c: b9801fe9     	ldrsw	x9, [sp, #0x1c]
     1a0: 8b090903     	add	x3, x8, x9, lsl #2
     1a4: b85f83a4     	ldur	w4, [x29, #-0x8]
     1a8: f94017e8     	ldr	x8, [sp, #0x28]
     1ac: b94027e9     	ldr	w9, [sp, #0x24]
     1b0: b85f83aa     	ldur	w10, [x29, #-0x8]
     1b4: 1b0a7d29     	mul	w9, w9, w10
     1b8: b9401fea     	ldr	w10, [sp, #0x1c]
     1bc: 0b0a0129     	add	w9, w9, w10
     1c0: 8b29c905     	add	x5, x8, w9, sxtw #2
     1c4: b85f83a6     	ldur	w6, [x29, #-0x8]
     1c8: 9400000f     	bl	0x204 <sgemm_micro_8x8_varK>
     1cc: 14000001     	b	0x1d0 <sgemm_full_blocked_8x8_prefetch+0x1d0>
     1d0: 14000001     	b	0x1d4 <sgemm_full_blocked_8x8_prefetch+0x1d4>
     1d4: b9401fe8     	ldr	w8, [sp, #0x1c]
     1d8: 11002108     	add	w8, w8, #0x8
     1dc: b9001fe8     	str	w8, [sp, #0x1c]
     1e0: 17ffffaa     	b	0x88 <sgemm_full_blocked_8x8_prefetch+0x88>
     1e4: 14000001     	b	0x1e8 <sgemm_full_blocked_8x8_prefetch+0x1e8>
     1e8: b94027e8     	ldr	w8, [sp, #0x24]
     1ec: 11002108     	add	w8, w8, #0x8
     1f0: b90027e8     	str	w8, [sp, #0x24]
     1f4: 17ffff8e     	b	0x2c <sgemm_full_blocked_8x8_prefetch+0x2c>
     1f8: a9457bfd     	ldp	x29, x30, [sp, #0x50]
     1fc: 910183ff     	add	sp, sp, #0x60
     200: d65f03c0     	ret

0000000000000204 <sgemm_micro_8x8_varK>:
     204: d10643ff     	sub	sp, sp, #0x190
     208: f900c3fd     	str	x29, [sp, #0x180]
     20c: b9017fe0     	str	w0, [sp, #0x17c]
     210: f900bbe1     	str	x1, [sp, #0x170]
     214: b9016fe2     	str	w2, [sp, #0x16c]
     218: f900b3e3     	str	x3, [sp, #0x160]
     21c: b9015fe4     	str	w4, [sp, #0x15c]
     220: f900abe5     	str	x5, [sp, #0x150]
     224: b9014fe6     	str	w6, [sp, #0x14c]
     228: b9014bff     	str	wzr, [sp, #0x148]
     22c: b90147ff     	str	wzr, [sp, #0x144]
     230: b90143ff     	str	wzr, [sp, #0x140]
     234: b9013fff     	str	wzr, [sp, #0x13c]
     238: b9013bff     	str	wzr, [sp, #0x138]
     23c: b90137ff     	str	wzr, [sp, #0x134]
     240: b90133ff     	str	wzr, [sp, #0x130]
     244: b9012fff     	str	wzr, [sp, #0x12c]
     248: b9012bff     	str	wzr, [sp, #0x128]
     24c: b90127ff     	str	wzr, [sp, #0x124]
     250: b90123ff     	str	wzr, [sp, #0x120]
     254: b9011fff     	str	wzr, [sp, #0x11c]
     258: b9011bff     	str	wzr, [sp, #0x118]
     25c: b90117ff     	str	wzr, [sp, #0x114]
     260: b90113ff     	str	wzr, [sp, #0x110]
     264: b9010fff     	str	wzr, [sp, #0x10c]
     268: b9010bff     	str	wzr, [sp, #0x108]
     26c: b90107ff     	str	wzr, [sp, #0x104]
     270: b90103ff     	str	wzr, [sp, #0x100]
     274: b900ffff     	str	wzr, [sp, #0xfc]
     278: b900fbff     	str	wzr, [sp, #0xf8]
     27c: b900f7ff     	str	wzr, [sp, #0xf4]
     280: b900f3ff     	str	wzr, [sp, #0xf0]
     284: b900efff     	str	wzr, [sp, #0xec]
     288: b900ebff     	str	wzr, [sp, #0xe8]
     28c: b900e7ff     	str	wzr, [sp, #0xe4]
     290: b900e3ff     	str	wzr, [sp, #0xe0]
     294: b900dfff     	str	wzr, [sp, #0xdc]
     298: b900dbff     	str	wzr, [sp, #0xd8]
     29c: b900d7ff     	str	wzr, [sp, #0xd4]
     2a0: b900d3ff     	str	wzr, [sp, #0xd0]
     2a4: b900cfff     	str	wzr, [sp, #0xcc]
     2a8: b900cbff     	str	wzr, [sp, #0xc8]
     2ac: b900c7ff     	str	wzr, [sp, #0xc4]
     2b0: b900c3ff     	str	wzr, [sp, #0xc0]
     2b4: b900bfff     	str	wzr, [sp, #0xbc]
     2b8: b900bbff     	str	wzr, [sp, #0xb8]
     2bc: b900b7ff     	str	wzr, [sp, #0xb4]
     2c0: b900b3ff     	str	wzr, [sp, #0xb0]
     2c4: b900afff     	str	wzr, [sp, #0xac]
     2c8: b900abff     	str	wzr, [sp, #0xa8]
     2cc: b900a7ff     	str	wzr, [sp, #0xa4]
     2d0: b900a3ff     	str	wzr, [sp, #0xa0]
     2d4: b9009fff     	str	wzr, [sp, #0x9c]
     2d8: b9009bff     	str	wzr, [sp, #0x98]
     2dc: b90097ff     	str	wzr, [sp, #0x94]
     2e0: b90093ff     	str	wzr, [sp, #0x90]
     2e4: b9008fff     	str	wzr, [sp, #0x8c]
     2e8: b9008bff     	str	wzr, [sp, #0x88]
     2ec: b90087ff     	str	wzr, [sp, #0x84]
     2f0: b90083ff     	str	wzr, [sp, #0x80]
     2f4: b9007fff     	str	wzr, [sp, #0x7c]
     2f8: b9007bff     	str	wzr, [sp, #0x78]
     2fc: b90077ff     	str	wzr, [sp, #0x74]
     300: b90073ff     	str	wzr, [sp, #0x70]
     304: b9006fff     	str	wzr, [sp, #0x6c]
     308: b9006bff     	str	wzr, [sp, #0x68]
     30c: b90067ff     	str	wzr, [sp, #0x64]
     310: b90063ff     	str	wzr, [sp, #0x60]
     314: b9005fff     	str	wzr, [sp, #0x5c]
     318: b9005bff     	str	wzr, [sp, #0x58]
     31c: b90057ff     	str	wzr, [sp, #0x54]
     320: b90053ff     	str	wzr, [sp, #0x50]
     324: b9004fff     	str	wzr, [sp, #0x4c]
     328: b9004bff     	str	wzr, [sp, #0x48]
     32c: 14000001     	b	0x330 <sgemm_micro_8x8_varK+0x12c>
     330: b9404be8     	ldr	w8, [sp, #0x48]
     334: b9417fe9     	ldr	w9, [sp, #0x17c]
     338: 6b090108     	subs	w8, w8, w9
     33c: 540037ea     	b.ge	0xa38 <sgemm_micro_8x8_varK+0x834>
     340: 14000001     	b	0x344 <sgemm_micro_8x8_varK+0x140>
     344: f940bbe8     	ldr	x8, [sp, #0x170]
     348: b9416fea     	ldr	w10, [sp, #0x16c]
     34c: 2a1f03e9     	mov	w9, wzr
     350: 1b0a7d29     	mul	w9, w9, w10
     354: b9404bea     	ldr	w10, [sp, #0x48]
     358: 0b0a0129     	add	w9, w9, w10
     35c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     360: bd0047e0     	str	s0, [sp, #0x44]
     364: f940bbe8     	ldr	x8, [sp, #0x170]
     368: b9416fea     	ldr	w10, [sp, #0x16c]
     36c: 52800029     	mov	w9, #0x1                // =1
     370: 1b0a7d29     	mul	w9, w9, w10
     374: b9404bea     	ldr	w10, [sp, #0x48]
     378: 0b0a0129     	add	w9, w9, w10
     37c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     380: bd0043e0     	str	s0, [sp, #0x40]
     384: f940bbe8     	ldr	x8, [sp, #0x170]
     388: b9416fea     	ldr	w10, [sp, #0x16c]
     38c: 52800049     	mov	w9, #0x2                // =2
     390: 1b0a7d29     	mul	w9, w9, w10
     394: b9404bea     	ldr	w10, [sp, #0x48]
     398: 0b0a0129     	add	w9, w9, w10
     39c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3a0: bd003fe0     	str	s0, [sp, #0x3c]
     3a4: f940bbe8     	ldr	x8, [sp, #0x170]
     3a8: b9416fea     	ldr	w10, [sp, #0x16c]
     3ac: 52800069     	mov	w9, #0x3                // =3
     3b0: 1b0a7d29     	mul	w9, w9, w10
     3b4: b9404bea     	ldr	w10, [sp, #0x48]
     3b8: 0b0a0129     	add	w9, w9, w10
     3bc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3c0: bd003be0     	str	s0, [sp, #0x38]
     3c4: f940bbe8     	ldr	x8, [sp, #0x170]
     3c8: b9416fea     	ldr	w10, [sp, #0x16c]
     3cc: 52800089     	mov	w9, #0x4                // =4
     3d0: 1b0a7d29     	mul	w9, w9, w10
     3d4: b9404bea     	ldr	w10, [sp, #0x48]
     3d8: 0b0a0129     	add	w9, w9, w10
     3dc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3e0: bd0037e0     	str	s0, [sp, #0x34]
     3e4: f940bbe8     	ldr	x8, [sp, #0x170]
     3e8: b9416fea     	ldr	w10, [sp, #0x16c]
     3ec: 528000a9     	mov	w9, #0x5                // =5
     3f0: 1b0a7d29     	mul	w9, w9, w10
     3f4: b9404bea     	ldr	w10, [sp, #0x48]
     3f8: 0b0a0129     	add	w9, w9, w10
     3fc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     400: bd0033e0     	str	s0, [sp, #0x30]
     404: f940bbe8     	ldr	x8, [sp, #0x170]
     408: b9416fea     	ldr	w10, [sp, #0x16c]
     40c: 528000c9     	mov	w9, #0x6                // =6
     410: 1b0a7d29     	mul	w9, w9, w10
     414: b9404bea     	ldr	w10, [sp, #0x48]
     418: 0b0a0129     	add	w9, w9, w10
     41c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     420: bd002fe0     	str	s0, [sp, #0x2c]
     424: f940bbe8     	ldr	x8, [sp, #0x170]
     428: b9416fea     	ldr	w10, [sp, #0x16c]
     42c: 528000e9     	mov	w9, #0x7                // =7
     430: 1b0a7d29     	mul	w9, w9, w10
     434: b9404bea     	ldr	w10, [sp, #0x48]
     438: 0b0a0129     	add	w9, w9, w10
     43c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     440: bd002be0     	str	s0, [sp, #0x28]
     444: f940b3e8     	ldr	x8, [sp, #0x160]
     448: b9404be9     	ldr	w9, [sp, #0x48]
     44c: b9415fea     	ldr	w10, [sp, #0x15c]
     450: 1b0a7d29     	mul	w9, w9, w10
     454: 11000129     	add	w9, w9, #0x0
     458: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     45c: bd0027e0     	str	s0, [sp, #0x24]
     460: f940b3e8     	ldr	x8, [sp, #0x160]
     464: b9404be9     	ldr	w9, [sp, #0x48]
     468: b9415fea     	ldr	w10, [sp, #0x15c]
     46c: 1b0a7d29     	mul	w9, w9, w10
     470: 11000529     	add	w9, w9, #0x1
     474: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     478: bd0023e0     	str	s0, [sp, #0x20]
     47c: f940b3e8     	ldr	x8, [sp, #0x160]
     480: b9404be9     	ldr	w9, [sp, #0x48]
     484: b9415fea     	ldr	w10, [sp, #0x15c]
     488: 1b0a7d29     	mul	w9, w9, w10
     48c: 11000929     	add	w9, w9, #0x2
     490: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     494: bd001fe0     	str	s0, [sp, #0x1c]
     498: f940b3e8     	ldr	x8, [sp, #0x160]
     49c: b9404be9     	ldr	w9, [sp, #0x48]
     4a0: b9415fea     	ldr	w10, [sp, #0x15c]
     4a4: 1b0a7d29     	mul	w9, w9, w10
     4a8: 11000d29     	add	w9, w9, #0x3
     4ac: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4b0: bd001be0     	str	s0, [sp, #0x18]
     4b4: f940b3e8     	ldr	x8, [sp, #0x160]
     4b8: b9404be9     	ldr	w9, [sp, #0x48]
     4bc: b9415fea     	ldr	w10, [sp, #0x15c]
     4c0: 1b0a7d29     	mul	w9, w9, w10
     4c4: 11001129     	add	w9, w9, #0x4
     4c8: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4cc: bd0017e0     	str	s0, [sp, #0x14]
     4d0: f940b3e8     	ldr	x8, [sp, #0x160]
     4d4: b9404be9     	ldr	w9, [sp, #0x48]
     4d8: b9415fea     	ldr	w10, [sp, #0x15c]
     4dc: 1b0a7d29     	mul	w9, w9, w10
     4e0: 11001529     	add	w9, w9, #0x5
     4e4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4e8: bd0013e0     	str	s0, [sp, #0x10]
     4ec: f940b3e8     	ldr	x8, [sp, #0x160]
     4f0: b9404be9     	ldr	w9, [sp, #0x48]
     4f4: b9415fea     	ldr	w10, [sp, #0x15c]
     4f8: 1b0a7d29     	mul	w9, w9, w10
     4fc: 11001929     	add	w9, w9, #0x6
     500: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     504: bd000fe0     	str	s0, [sp, #0xc]
     508: f940b3e8     	ldr	x8, [sp, #0x160]
     50c: b9404be9     	ldr	w9, [sp, #0x48]
     510: b9415fea     	ldr	w10, [sp, #0x15c]
     514: 1b0a7d29     	mul	w9, w9, w10
     518: 11001d29     	add	w9, w9, #0x7
     51c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     520: bd000be0     	str	s0, [sp, #0x8]
     524: bd4047e0     	ldr	s0, [sp, #0x44]
     528: bd4027e1     	ldr	s1, [sp, #0x24]
     52c: bd414be2     	ldr	s2, [sp, #0x148]
     530: 1f010800     	fmadd	s0, s0, s1, s2
     534: bd014be0     	str	s0, [sp, #0x148]
     538: bd4047e0     	ldr	s0, [sp, #0x44]
     53c: bd4023e1     	ldr	s1, [sp, #0x20]
     540: bd4147e2     	ldr	s2, [sp, #0x144]
     544: 1f010800     	fmadd	s0, s0, s1, s2
     548: bd0147e0     	str	s0, [sp, #0x144]
     54c: bd4047e0     	ldr	s0, [sp, #0x44]
     550: bd401fe1     	ldr	s1, [sp, #0x1c]
     554: bd4143e2     	ldr	s2, [sp, #0x140]
     558: 1f010800     	fmadd	s0, s0, s1, s2
     55c: bd0143e0     	str	s0, [sp, #0x140]
     560: bd4047e0     	ldr	s0, [sp, #0x44]
     564: bd401be1     	ldr	s1, [sp, #0x18]
     568: bd413fe2     	ldr	s2, [sp, #0x13c]
     56c: 1f010800     	fmadd	s0, s0, s1, s2
     570: bd013fe0     	str	s0, [sp, #0x13c]
     574: bd4047e0     	ldr	s0, [sp, #0x44]
     578: bd4017e1     	ldr	s1, [sp, #0x14]
     57c: bd413be2     	ldr	s2, [sp, #0x138]
     580: 1f010800     	fmadd	s0, s0, s1, s2
     584: bd013be0     	str	s0, [sp, #0x138]
     588: bd4047e0     	ldr	s0, [sp, #0x44]
     58c: bd4013e1     	ldr	s1, [sp, #0x10]
     590: bd4137e2     	ldr	s2, [sp, #0x134]
     594: 1f010800     	fmadd	s0, s0, s1, s2
     598: bd0137e0     	str	s0, [sp, #0x134]
     59c: bd4047e0     	ldr	s0, [sp, #0x44]
     5a0: bd400fe1     	ldr	s1, [sp, #0xc]
     5a4: bd4133e2     	ldr	s2, [sp, #0x130]
     5a8: 1f010800     	fmadd	s0, s0, s1, s2
     5ac: bd0133e0     	str	s0, [sp, #0x130]
     5b0: bd4047e0     	ldr	s0, [sp, #0x44]
     5b4: bd400be1     	ldr	s1, [sp, #0x8]
     5b8: bd412fe2     	ldr	s2, [sp, #0x12c]
     5bc: 1f010800     	fmadd	s0, s0, s1, s2
     5c0: bd012fe0     	str	s0, [sp, #0x12c]
     5c4: bd4043e0     	ldr	s0, [sp, #0x40]
     5c8: bd4027e1     	ldr	s1, [sp, #0x24]
     5cc: bd412be2     	ldr	s2, [sp, #0x128]
     5d0: 1f010800     	fmadd	s0, s0, s1, s2
     5d4: bd012be0     	str	s0, [sp, #0x128]
     5d8: bd4043e0     	ldr	s0, [sp, #0x40]
     5dc: bd4023e1     	ldr	s1, [sp, #0x20]
     5e0: bd4127e2     	ldr	s2, [sp, #0x124]
     5e4: 1f010800     	fmadd	s0, s0, s1, s2
     5e8: bd0127e0     	str	s0, [sp, #0x124]
     5ec: bd4043e0     	ldr	s0, [sp, #0x40]
     5f0: bd401fe1     	ldr	s1, [sp, #0x1c]
     5f4: bd4123e2     	ldr	s2, [sp, #0x120]
     5f8: 1f010800     	fmadd	s0, s0, s1, s2
     5fc: bd0123e0     	str	s0, [sp, #0x120]
     600: bd4043e0     	ldr	s0, [sp, #0x40]
     604: bd401be1     	ldr	s1, [sp, #0x18]
     608: bd411fe2     	ldr	s2, [sp, #0x11c]
     60c: 1f010800     	fmadd	s0, s0, s1, s2
     610: bd011fe0     	str	s0, [sp, #0x11c]
     614: bd4043e0     	ldr	s0, [sp, #0x40]
     618: bd4017e1     	ldr	s1, [sp, #0x14]
     61c: bd411be2     	ldr	s2, [sp, #0x118]
     620: 1f010800     	fmadd	s0, s0, s1, s2
     624: bd011be0     	str	s0, [sp, #0x118]
     628: bd4043e0     	ldr	s0, [sp, #0x40]
     62c: bd4013e1     	ldr	s1, [sp, #0x10]
     630: bd4117e2     	ldr	s2, [sp, #0x114]
     634: 1f010800     	fmadd	s0, s0, s1, s2
     638: bd0117e0     	str	s0, [sp, #0x114]
     63c: bd4043e0     	ldr	s0, [sp, #0x40]
     640: bd400fe1     	ldr	s1, [sp, #0xc]
     644: bd4113e2     	ldr	s2, [sp, #0x110]
     648: 1f010800     	fmadd	s0, s0, s1, s2
     64c: bd0113e0     	str	s0, [sp, #0x110]
     650: bd4043e0     	ldr	s0, [sp, #0x40]
     654: bd400be1     	ldr	s1, [sp, #0x8]
     658: bd410fe2     	ldr	s2, [sp, #0x10c]
     65c: 1f010800     	fmadd	s0, s0, s1, s2
     660: bd010fe0     	str	s0, [sp, #0x10c]
     664: bd403fe0     	ldr	s0, [sp, #0x3c]
     668: bd4027e1     	ldr	s1, [sp, #0x24]
     66c: bd410be2     	ldr	s2, [sp, #0x108]
     670: 1f010800     	fmadd	s0, s0, s1, s2
     674: bd010be0     	str	s0, [sp, #0x108]
     678: bd403fe0     	ldr	s0, [sp, #0x3c]
     67c: bd4023e1     	ldr	s1, [sp, #0x20]
     680: bd4107e2     	ldr	s2, [sp, #0x104]
     684: 1f010800     	fmadd	s0, s0, s1, s2
     688: bd0107e0     	str	s0, [sp, #0x104]
     68c: bd403fe0     	ldr	s0, [sp, #0x3c]
     690: bd401fe1     	ldr	s1, [sp, #0x1c]
     694: bd4103e2     	ldr	s2, [sp, #0x100]
     698: 1f010800     	fmadd	s0, s0, s1, s2
     69c: bd0103e0     	str	s0, [sp, #0x100]
     6a0: bd403fe0     	ldr	s0, [sp, #0x3c]
     6a4: bd401be1     	ldr	s1, [sp, #0x18]
     6a8: bd40ffe2     	ldr	s2, [sp, #0xfc]
     6ac: 1f010800     	fmadd	s0, s0, s1, s2
     6b0: bd00ffe0     	str	s0, [sp, #0xfc]
     6b4: bd403fe0     	ldr	s0, [sp, #0x3c]
     6b8: bd4017e1     	ldr	s1, [sp, #0x14]
     6bc: bd40fbe2     	ldr	s2, [sp, #0xf8]
     6c0: 1f010800     	fmadd	s0, s0, s1, s2
     6c4: bd00fbe0     	str	s0, [sp, #0xf8]
     6c8: bd403fe0     	ldr	s0, [sp, #0x3c]
     6cc: bd4013e1     	ldr	s1, [sp, #0x10]
     6d0: bd40f7e2     	ldr	s2, [sp, #0xf4]
     6d4: 1f010800     	fmadd	s0, s0, s1, s2
     6d8: bd00f7e0     	str	s0, [sp, #0xf4]
     6dc: bd403fe0     	ldr	s0, [sp, #0x3c]
     6e0: bd400fe1     	ldr	s1, [sp, #0xc]
     6e4: bd40f3e2     	ldr	s2, [sp, #0xf0]
     6e8: 1f010800     	fmadd	s0, s0, s1, s2
     6ec: bd00f3e0     	str	s0, [sp, #0xf0]
     6f0: bd403fe0     	ldr	s0, [sp, #0x3c]
     6f4: bd400be1     	ldr	s1, [sp, #0x8]
     6f8: bd40efe2     	ldr	s2, [sp, #0xec]
     6fc: 1f010800     	fmadd	s0, s0, s1, s2
     700: bd00efe0     	str	s0, [sp, #0xec]
     704: bd403be0     	ldr	s0, [sp, #0x38]
     708: bd4027e1     	ldr	s1, [sp, #0x24]
     70c: bd40ebe2     	ldr	s2, [sp, #0xe8]
     710: 1f010800     	fmadd	s0, s0, s1, s2
     714: bd00ebe0     	str	s0, [sp, #0xe8]
     718: bd403be0     	ldr	s0, [sp, #0x38]
     71c: bd4023e1     	ldr	s1, [sp, #0x20]
     720: bd40e7e2     	ldr	s2, [sp, #0xe4]
     724: 1f010800     	fmadd	s0, s0, s1, s2
     728: bd00e7e0     	str	s0, [sp, #0xe4]
     72c: bd403be0     	ldr	s0, [sp, #0x38]
     730: bd401fe1     	ldr	s1, [sp, #0x1c]
     734: bd40e3e2     	ldr	s2, [sp, #0xe0]
     738: 1f010800     	fmadd	s0, s0, s1, s2
     73c: bd00e3e0     	str	s0, [sp, #0xe0]
     740: bd403be0     	ldr	s0, [sp, #0x38]
     744: bd401be1     	ldr	s1, [sp, #0x18]
     748: bd40dfe2     	ldr	s2, [sp, #0xdc]
     74c: 1f010800     	fmadd	s0, s0, s1, s2
     750: bd00dfe0     	str	s0, [sp, #0xdc]
     754: bd403be0     	ldr	s0, [sp, #0x38]
     758: bd4017e1     	ldr	s1, [sp, #0x14]
     75c: bd40dbe2     	ldr	s2, [sp, #0xd8]
     760: 1f010800     	fmadd	s0, s0, s1, s2
     764: bd00dbe0     	str	s0, [sp, #0xd8]
     768: bd403be0     	ldr	s0, [sp, #0x38]
     76c: bd4013e1     	ldr	s1, [sp, #0x10]
     770: bd40d7e2     	ldr	s2, [sp, #0xd4]
     774: 1f010800     	fmadd	s0, s0, s1, s2
     778: bd00d7e0     	str	s0, [sp, #0xd4]
     77c: bd403be0     	ldr	s0, [sp, #0x38]
     780: bd400fe1     	ldr	s1, [sp, #0xc]
     784: bd40d3e2     	ldr	s2, [sp, #0xd0]
     788: 1f010800     	fmadd	s0, s0, s1, s2
     78c: bd00d3e0     	str	s0, [sp, #0xd0]
     790: bd403be0     	ldr	s0, [sp, #0x38]
     794: bd400be1     	ldr	s1, [sp, #0x8]
     798: bd40cfe2     	ldr	s2, [sp, #0xcc]
     79c: 1f010800     	fmadd	s0, s0, s1, s2
     7a0: bd00cfe0     	str	s0, [sp, #0xcc]
     7a4: bd4037e0     	ldr	s0, [sp, #0x34]
     7a8: bd4027e1     	ldr	s1, [sp, #0x24]
     7ac: bd40cbe2     	ldr	s2, [sp, #0xc8]
     7b0: 1f010800     	fmadd	s0, s0, s1, s2
     7b4: bd00cbe0     	str	s0, [sp, #0xc8]
     7b8: bd4037e0     	ldr	s0, [sp, #0x34]
     7bc: bd4023e1     	ldr	s1, [sp, #0x20]
     7c0: bd40c7e2     	ldr	s2, [sp, #0xc4]
     7c4: 1f010800     	fmadd	s0, s0, s1, s2
     7c8: bd00c7e0     	str	s0, [sp, #0xc4]
     7cc: bd4037e0     	ldr	s0, [sp, #0x34]
     7d0: bd401fe1     	ldr	s1, [sp, #0x1c]
     7d4: bd40c3e2     	ldr	s2, [sp, #0xc0]
     7d8: 1f010800     	fmadd	s0, s0, s1, s2
     7dc: bd00c3e0     	str	s0, [sp, #0xc0]
     7e0: bd4037e0     	ldr	s0, [sp, #0x34]
     7e4: bd401be1     	ldr	s1, [sp, #0x18]
     7e8: bd40bfe2     	ldr	s2, [sp, #0xbc]
     7ec: 1f010800     	fmadd	s0, s0, s1, s2
     7f0: bd00bfe0     	str	s0, [sp, #0xbc]
     7f4: bd4037e0     	ldr	s0, [sp, #0x34]
     7f8: bd4017e1     	ldr	s1, [sp, #0x14]
     7fc: bd40bbe2     	ldr	s2, [sp, #0xb8]
     800: 1f010800     	fmadd	s0, s0, s1, s2
     804: bd00bbe0     	str	s0, [sp, #0xb8]
     808: bd4037e0     	ldr	s0, [sp, #0x34]
     80c: bd4013e1     	ldr	s1, [sp, #0x10]
     810: bd40b7e2     	ldr	s2, [sp, #0xb4]
     814: 1f010800     	fmadd	s0, s0, s1, s2
     818: bd00b7e0     	str	s0, [sp, #0xb4]
     81c: bd4037e0     	ldr	s0, [sp, #0x34]
     820: bd400fe1     	ldr	s1, [sp, #0xc]
     824: bd40b3e2     	ldr	s2, [sp, #0xb0]
     828: 1f010800     	fmadd	s0, s0, s1, s2
     82c: bd00b3e0     	str	s0, [sp, #0xb0]
     830: bd4037e0     	ldr	s0, [sp, #0x34]
     834: bd400be1     	ldr	s1, [sp, #0x8]
     838: bd40afe2     	ldr	s2, [sp, #0xac]
     83c: 1f010800     	fmadd	s0, s0, s1, s2
     840: bd00afe0     	str	s0, [sp, #0xac]
     844: bd4033e0     	ldr	s0, [sp, #0x30]
     848: bd4027e1     	ldr	s1, [sp, #0x24]
     84c: bd40abe2     	ldr	s2, [sp, #0xa8]
     850: 1f010800     	fmadd	s0, s0, s1, s2
     854: bd00abe0     	str	s0, [sp, #0xa8]
     858: bd4033e0     	ldr	s0, [sp, #0x30]
     85c: bd4023e1     	ldr	s1, [sp, #0x20]
     860: bd40a7e2     	ldr	s2, [sp, #0xa4]
     864: 1f010800     	fmadd	s0, s0, s1, s2
     868: bd00a7e0     	str	s0, [sp, #0xa4]
     86c: bd4033e0     	ldr	s0, [sp, #0x30]
     870: bd401fe1     	ldr	s1, [sp, #0x1c]
     874: bd40a3e2     	ldr	s2, [sp, #0xa0]
     878: 1f010800     	fmadd	s0, s0, s1, s2
     87c: bd00a3e0     	str	s0, [sp, #0xa0]
     880: bd4033e0     	ldr	s0, [sp, #0x30]
     884: bd401be1     	ldr	s1, [sp, #0x18]
     888: bd409fe2     	ldr	s2, [sp, #0x9c]
     88c: 1f010800     	fmadd	s0, s0, s1, s2
     890: bd009fe0     	str	s0, [sp, #0x9c]
     894: bd4033e0     	ldr	s0, [sp, #0x30]
     898: bd4017e1     	ldr	s1, [sp, #0x14]
     89c: bd409be2     	ldr	s2, [sp, #0x98]
     8a0: 1f010800     	fmadd	s0, s0, s1, s2
     8a4: bd009be0     	str	s0, [sp, #0x98]
     8a8: bd4033e0     	ldr	s0, [sp, #0x30]
     8ac: bd4013e1     	ldr	s1, [sp, #0x10]
     8b0: bd4097e2     	ldr	s2, [sp, #0x94]
     8b4: 1f010800     	fmadd	s0, s0, s1, s2
     8b8: bd0097e0     	str	s0, [sp, #0x94]
     8bc: bd4033e0     	ldr	s0, [sp, #0x30]
     8c0: bd400fe1     	ldr	s1, [sp, #0xc]
     8c4: bd4093e2     	ldr	s2, [sp, #0x90]
     8c8: 1f010800     	fmadd	s0, s0, s1, s2
     8cc: bd0093e0     	str	s0, [sp, #0x90]
     8d0: bd4033e0     	ldr	s0, [sp, #0x30]
     8d4: bd400be1     	ldr	s1, [sp, #0x8]
     8d8: bd408fe2     	ldr	s2, [sp, #0x8c]
     8dc: 1f010800     	fmadd	s0, s0, s1, s2
     8e0: bd008fe0     	str	s0, [sp, #0x8c]
     8e4: bd402fe0     	ldr	s0, [sp, #0x2c]
     8e8: bd4027e1     	ldr	s1, [sp, #0x24]
     8ec: bd408be2     	ldr	s2, [sp, #0x88]
     8f0: 1f010800     	fmadd	s0, s0, s1, s2
     8f4: bd008be0     	str	s0, [sp, #0x88]
     8f8: bd402fe0     	ldr	s0, [sp, #0x2c]
     8fc: bd4023e1     	ldr	s1, [sp, #0x20]
     900: bd4087e2     	ldr	s2, [sp, #0x84]
     904: 1f010800     	fmadd	s0, s0, s1, s2
     908: bd0087e0     	str	s0, [sp, #0x84]
     90c: bd402fe0     	ldr	s0, [sp, #0x2c]
     910: bd401fe1     	ldr	s1, [sp, #0x1c]
     914: bd4083e2     	ldr	s2, [sp, #0x80]
     918: 1f010800     	fmadd	s0, s0, s1, s2
     91c: bd0083e0     	str	s0, [sp, #0x80]
     920: bd402fe0     	ldr	s0, [sp, #0x2c]
     924: bd401be1     	ldr	s1, [sp, #0x18]
     928: bd407fe2     	ldr	s2, [sp, #0x7c]
     92c: 1f010800     	fmadd	s0, s0, s1, s2
     930: bd007fe0     	str	s0, [sp, #0x7c]
     934: bd402fe0     	ldr	s0, [sp, #0x2c]
     938: bd4017e1     	ldr	s1, [sp, #0x14]
     93c: bd407be2     	ldr	s2, [sp, #0x78]
     940: 1f010800     	fmadd	s0, s0, s1, s2
     944: bd007be0     	str	s0, [sp, #0x78]
     948: bd402fe0     	ldr	s0, [sp, #0x2c]
     94c: bd4013e1     	ldr	s1, [sp, #0x10]
     950: bd4077e2     	ldr	s2, [sp, #0x74]
     954: 1f010800     	fmadd	s0, s0, s1, s2
     958: bd0077e0     	str	s0, [sp, #0x74]
     95c: bd402fe0     	ldr	s0, [sp, #0x2c]
     960: bd400fe1     	ldr	s1, [sp, #0xc]
     964: bd4073e2     	ldr	s2, [sp, #0x70]
     968: 1f010800     	fmadd	s0, s0, s1, s2
     96c: bd0073e0     	str	s0, [sp, #0x70]
     970: bd402fe0     	ldr	s0, [sp, #0x2c]
     974: bd400be1     	ldr	s1, [sp, #0x8]
     978: bd406fe2     	ldr	s2, [sp, #0x6c]
     97c: 1f010800     	fmadd	s0, s0, s1, s2
     980: bd006fe0     	str	s0, [sp, #0x6c]
     984: bd402be0     	ldr	s0, [sp, #0x28]
     988: bd4027e1     	ldr	s1, [sp, #0x24]
     98c: bd406be2     	ldr	s2, [sp, #0x68]
     990: 1f010800     	fmadd	s0, s0, s1, s2
     994: bd006be0     	str	s0, [sp, #0x68]
     998: bd402be0     	ldr	s0, [sp, #0x28]
     99c: bd4023e1     	ldr	s1, [sp, #0x20]
     9a0: bd4067e2     	ldr	s2, [sp, #0x64]
     9a4: 1f010800     	fmadd	s0, s0, s1, s2
     9a8: bd0067e0     	str	s0, [sp, #0x64]
     9ac: bd402be0     	ldr	s0, [sp, #0x28]
     9b0: bd401fe1     	ldr	s1, [sp, #0x1c]
     9b4: bd4063e2     	ldr	s2, [sp, #0x60]
     9b8: 1f010800     	fmadd	s0, s0, s1, s2
     9bc: bd0063e0     	str	s0, [sp, #0x60]
     9c0: bd402be0     	ldr	s0, [sp, #0x28]
     9c4: bd401be1     	ldr	s1, [sp, #0x18]
     9c8: bd405fe2     	ldr	s2, [sp, #0x5c]
     9cc: 1f010800     	fmadd	s0, s0, s1, s2
     9d0: bd005fe0     	str	s0, [sp, #0x5c]
     9d4: bd402be0     	ldr	s0, [sp, #0x28]
     9d8: bd4017e1     	ldr	s1, [sp, #0x14]
     9dc: bd405be2     	ldr	s2, [sp, #0x58]
     9e0: 1f010800     	fmadd	s0, s0, s1, s2
     9e4: bd005be0     	str	s0, [sp, #0x58]
     9e8: bd402be0     	ldr	s0, [sp, #0x28]
     9ec: bd4013e1     	ldr	s1, [sp, #0x10]
     9f0: bd4057e2     	ldr	s2, [sp, #0x54]
     9f4: 1f010800     	fmadd	s0, s0, s1, s2
     9f8: bd0057e0     	str	s0, [sp, #0x54]
     9fc: bd402be0     	ldr	s0, [sp, #0x28]
     a00: bd400fe1     	ldr	s1, [sp, #0xc]
     a04: bd4053e2     	ldr	s2, [sp, #0x50]
     a08: 1f010800     	fmadd	s0, s0, s1, s2
     a0c: bd0053e0     	str	s0, [sp, #0x50]
     a10: bd402be0     	ldr	s0, [sp, #0x28]
     a14: bd400be1     	ldr	s1, [sp, #0x8]
     a18: bd404fe2     	ldr	s2, [sp, #0x4c]
     a1c: 1f010800     	fmadd	s0, s0, s1, s2
     a20: bd004fe0     	str	s0, [sp, #0x4c]
     a24: 14000001     	b	0xa28 <sgemm_micro_8x8_varK+0x824>
     a28: b9404be8     	ldr	w8, [sp, #0x48]
     a2c: 11000508     	add	w8, w8, #0x1
     a30: b9004be8     	str	w8, [sp, #0x48]
     a34: 17fffe3f     	b	0x330 <sgemm_micro_8x8_varK+0x12c>
     a38: bd414be0     	ldr	s0, [sp, #0x148]
     a3c: f940abe8     	ldr	x8, [sp, #0x150]
     a40: b9414fea     	ldr	w10, [sp, #0x14c]
     a44: 2a1f03e9     	mov	w9, wzr
     a48: 1b0a7d2a     	mul	w10, w9, w10
     a4c: 1100014a     	add	w10, w10, #0x0
     a50: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     a54: bd4147e0     	ldr	s0, [sp, #0x144]
     a58: f940abe8     	ldr	x8, [sp, #0x150]
     a5c: b9414fea     	ldr	w10, [sp, #0x14c]
     a60: 1b0a7d2a     	mul	w10, w9, w10
     a64: 5280002f     	mov	w15, #0x1               // =1
     a68: 1100054a     	add	w10, w10, #0x1
     a6c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     a70: bd4143e0     	ldr	s0, [sp, #0x140]
     a74: f940abe8     	ldr	x8, [sp, #0x150]
     a78: b9414fea     	ldr	w10, [sp, #0x14c]
     a7c: 1b0a7d2a     	mul	w10, w9, w10
     a80: 5280004e     	mov	w14, #0x2               // =2
     a84: 1100094a     	add	w10, w10, #0x2
     a88: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     a8c: bd413fe0     	ldr	s0, [sp, #0x13c]
     a90: f940abe8     	ldr	x8, [sp, #0x150]
     a94: b9414fea     	ldr	w10, [sp, #0x14c]
     a98: 1b0a7d2a     	mul	w10, w9, w10
     a9c: 5280006d     	mov	w13, #0x3               // =3
     aa0: 11000d4a     	add	w10, w10, #0x3
     aa4: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     aa8: bd413be0     	ldr	s0, [sp, #0x138]
     aac: f940abe8     	ldr	x8, [sp, #0x150]
     ab0: b9414fea     	ldr	w10, [sp, #0x14c]
     ab4: 1b0a7d2a     	mul	w10, w9, w10
     ab8: 5280008c     	mov	w12, #0x4               // =4
     abc: 1100114a     	add	w10, w10, #0x4
     ac0: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     ac4: bd4137e0     	ldr	s0, [sp, #0x134]
     ac8: f940abe8     	ldr	x8, [sp, #0x150]
     acc: b9414fea     	ldr	w10, [sp, #0x14c]
     ad0: 1b0a7d2a     	mul	w10, w9, w10
     ad4: 528000ab     	mov	w11, #0x5               // =5
     ad8: 1100154a     	add	w10, w10, #0x5
     adc: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     ae0: bd4133e0     	ldr	s0, [sp, #0x130]
     ae4: f940abe8     	ldr	x8, [sp, #0x150]
     ae8: b9414fea     	ldr	w10, [sp, #0x14c]
     aec: 1b0a7d30     	mul	w16, w9, w10
     af0: 528000ca     	mov	w10, #0x6               // =6
     af4: 11001a10     	add	w16, w16, #0x6
     af8: bc30d900     	str	s0, [x8, w16, sxtw #2]
     afc: bd412fe0     	ldr	s0, [sp, #0x12c]
     b00: f940abe8     	ldr	x8, [sp, #0x150]
     b04: b9414ff0     	ldr	w16, [sp, #0x14c]
     b08: 1b107d30     	mul	w16, w9, w16
     b0c: 528000e9     	mov	w9, #0x7                // =7
     b10: 11001e10     	add	w16, w16, #0x7
     b14: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b18: bd412be0     	ldr	s0, [sp, #0x128]
     b1c: f940abe8     	ldr	x8, [sp, #0x150]
     b20: b9414ff0     	ldr	w16, [sp, #0x14c]
     b24: 1b107df0     	mul	w16, w15, w16
     b28: 11000210     	add	w16, w16, #0x0
     b2c: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b30: bd4127e0     	ldr	s0, [sp, #0x124]
     b34: f940abe8     	ldr	x8, [sp, #0x150]
     b38: b9414ff0     	ldr	w16, [sp, #0x14c]
     b3c: 1b107df0     	mul	w16, w15, w16
     b40: 11000610     	add	w16, w16, #0x1
     b44: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b48: bd4123e0     	ldr	s0, [sp, #0x120]
     b4c: f940abe8     	ldr	x8, [sp, #0x150]
     b50: b9414ff0     	ldr	w16, [sp, #0x14c]
     b54: 1b107df0     	mul	w16, w15, w16
     b58: 11000a10     	add	w16, w16, #0x2
     b5c: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b60: bd411fe0     	ldr	s0, [sp, #0x11c]
     b64: f940abe8     	ldr	x8, [sp, #0x150]
     b68: b9414ff0     	ldr	w16, [sp, #0x14c]
     b6c: 1b107df0     	mul	w16, w15, w16
     b70: 11000e10     	add	w16, w16, #0x3
     b74: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b78: bd411be0     	ldr	s0, [sp, #0x118]
     b7c: f940abe8     	ldr	x8, [sp, #0x150]
     b80: b9414ff0     	ldr	w16, [sp, #0x14c]
     b84: 1b107df0     	mul	w16, w15, w16
     b88: 11001210     	add	w16, w16, #0x4
     b8c: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b90: bd4117e0     	ldr	s0, [sp, #0x114]
     b94: f940abe8     	ldr	x8, [sp, #0x150]
     b98: b9414ff0     	ldr	w16, [sp, #0x14c]
     b9c: 1b107df0     	mul	w16, w15, w16
     ba0: 11001610     	add	w16, w16, #0x5
     ba4: bc30d900     	str	s0, [x8, w16, sxtw #2]
     ba8: bd4113e0     	ldr	s0, [sp, #0x110]
     bac: f940abe8     	ldr	x8, [sp, #0x150]
     bb0: b9414ff0     	ldr	w16, [sp, #0x14c]
     bb4: 1b107df0     	mul	w16, w15, w16
     bb8: 11001a10     	add	w16, w16, #0x6
     bbc: bc30d900     	str	s0, [x8, w16, sxtw #2]
     bc0: bd410fe0     	ldr	s0, [sp, #0x10c]
     bc4: f940abe8     	ldr	x8, [sp, #0x150]
     bc8: b9414ff0     	ldr	w16, [sp, #0x14c]
     bcc: 1b107def     	mul	w15, w15, w16
     bd0: 11001def     	add	w15, w15, #0x7
     bd4: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     bd8: bd410be0     	ldr	s0, [sp, #0x108]
     bdc: f940abe8     	ldr	x8, [sp, #0x150]
     be0: b9414fef     	ldr	w15, [sp, #0x14c]
     be4: 1b0f7dcf     	mul	w15, w14, w15
     be8: 110001ef     	add	w15, w15, #0x0
     bec: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     bf0: bd4107e0     	ldr	s0, [sp, #0x104]
     bf4: f940abe8     	ldr	x8, [sp, #0x150]
     bf8: b9414fef     	ldr	w15, [sp, #0x14c]
     bfc: 1b0f7dcf     	mul	w15, w14, w15
     c00: 110005ef     	add	w15, w15, #0x1
     c04: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     c08: bd4103e0     	ldr	s0, [sp, #0x100]
     c0c: f940abe8     	ldr	x8, [sp, #0x150]
     c10: b9414fef     	ldr	w15, [sp, #0x14c]
     c14: 1b0f7dcf     	mul	w15, w14, w15
     c18: 110009ef     	add	w15, w15, #0x2
     c1c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     c20: bd40ffe0     	ldr	s0, [sp, #0xfc]
     c24: f940abe8     	ldr	x8, [sp, #0x150]
     c28: b9414fef     	ldr	w15, [sp, #0x14c]
     c2c: 1b0f7dcf     	mul	w15, w14, w15
     c30: 11000def     	add	w15, w15, #0x3
     c34: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     c38: bd40fbe0     	ldr	s0, [sp, #0xf8]
     c3c: f940abe8     	ldr	x8, [sp, #0x150]
     c40: b9414fef     	ldr	w15, [sp, #0x14c]
     c44: 1b0f7dcf     	mul	w15, w14, w15
     c48: 110011ef     	add	w15, w15, #0x4
     c4c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     c50: bd40f7e0     	ldr	s0, [sp, #0xf4]
     c54: f940abe8     	ldr	x8, [sp, #0x150]
     c58: b9414fef     	ldr	w15, [sp, #0x14c]
     c5c: 1b0f7dcf     	mul	w15, w14, w15
     c60: 110015ef     	add	w15, w15, #0x5
     c64: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     c68: bd40f3e0     	ldr	s0, [sp, #0xf0]
     c6c: f940abe8     	ldr	x8, [sp, #0x150]
     c70: b9414fef     	ldr	w15, [sp, #0x14c]
     c74: 1b0f7dcf     	mul	w15, w14, w15
     c78: 110019ef     	add	w15, w15, #0x6
     c7c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     c80: bd40efe0     	ldr	s0, [sp, #0xec]
     c84: f940abe8     	ldr	x8, [sp, #0x150]
     c88: b9414fef     	ldr	w15, [sp, #0x14c]
     c8c: 1b0f7dce     	mul	w14, w14, w15
     c90: 11001dce     	add	w14, w14, #0x7
     c94: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     c98: bd40ebe0     	ldr	s0, [sp, #0xe8]
     c9c: f940abe8     	ldr	x8, [sp, #0x150]
     ca0: b9414fee     	ldr	w14, [sp, #0x14c]
     ca4: 1b0e7dae     	mul	w14, w13, w14
     ca8: 110001ce     	add	w14, w14, #0x0
     cac: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     cb0: bd40e7e0     	ldr	s0, [sp, #0xe4]
     cb4: f940abe8     	ldr	x8, [sp, #0x150]
     cb8: b9414fee     	ldr	w14, [sp, #0x14c]
     cbc: 1b0e7dae     	mul	w14, w13, w14
     cc0: 110005ce     	add	w14, w14, #0x1
     cc4: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     cc8: bd40e3e0     	ldr	s0, [sp, #0xe0]
     ccc: f940abe8     	ldr	x8, [sp, #0x150]
     cd0: b9414fee     	ldr	w14, [sp, #0x14c]
     cd4: 1b0e7dae     	mul	w14, w13, w14
     cd8: 110009ce     	add	w14, w14, #0x2
     cdc: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     ce0: bd40dfe0     	ldr	s0, [sp, #0xdc]
     ce4: f940abe8     	ldr	x8, [sp, #0x150]
     ce8: b9414fee     	ldr	w14, [sp, #0x14c]
     cec: 1b0e7dae     	mul	w14, w13, w14
     cf0: 11000dce     	add	w14, w14, #0x3
     cf4: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     cf8: bd40dbe0     	ldr	s0, [sp, #0xd8]
     cfc: f940abe8     	ldr	x8, [sp, #0x150]
     d00: b9414fee     	ldr	w14, [sp, #0x14c]
     d04: 1b0e7dae     	mul	w14, w13, w14
     d08: 110011ce     	add	w14, w14, #0x4
     d0c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     d10: bd40d7e0     	ldr	s0, [sp, #0xd4]
     d14: f940abe8     	ldr	x8, [sp, #0x150]
     d18: b9414fee     	ldr	w14, [sp, #0x14c]
     d1c: 1b0e7dae     	mul	w14, w13, w14
     d20: 110015ce     	add	w14, w14, #0x5
     d24: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     d28: bd40d3e0     	ldr	s0, [sp, #0xd0]
     d2c: f940abe8     	ldr	x8, [sp, #0x150]
     d30: b9414fee     	ldr	w14, [sp, #0x14c]
     d34: 1b0e7dae     	mul	w14, w13, w14
     d38: 110019ce     	add	w14, w14, #0x6
     d3c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     d40: bd40cfe0     	ldr	s0, [sp, #0xcc]
     d44: f940abe8     	ldr	x8, [sp, #0x150]
     d48: b9414fee     	ldr	w14, [sp, #0x14c]
     d4c: 1b0e7dad     	mul	w13, w13, w14
     d50: 11001dad     	add	w13, w13, #0x7
     d54: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d58: bd40cbe0     	ldr	s0, [sp, #0xc8]
     d5c: f940abe8     	ldr	x8, [sp, #0x150]
     d60: b9414fed     	ldr	w13, [sp, #0x14c]
     d64: 1b0d7d8d     	mul	w13, w12, w13
     d68: 110001ad     	add	w13, w13, #0x0
     d6c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d70: bd40c7e0     	ldr	s0, [sp, #0xc4]
     d74: f940abe8     	ldr	x8, [sp, #0x150]
     d78: b9414fed     	ldr	w13, [sp, #0x14c]
     d7c: 1b0d7d8d     	mul	w13, w12, w13
     d80: 110005ad     	add	w13, w13, #0x1
     d84: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d88: bd40c3e0     	ldr	s0, [sp, #0xc0]
     d8c: f940abe8     	ldr	x8, [sp, #0x150]
     d90: b9414fed     	ldr	w13, [sp, #0x14c]
     d94: 1b0d7d8d     	mul	w13, w12, w13
     d98: 110009ad     	add	w13, w13, #0x2
     d9c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     da0: bd40bfe0     	ldr	s0, [sp, #0xbc]
     da4: f940abe8     	ldr	x8, [sp, #0x150]
     da8: b9414fed     	ldr	w13, [sp, #0x14c]
     dac: 1b0d7d8d     	mul	w13, w12, w13
     db0: 11000dad     	add	w13, w13, #0x3
     db4: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     db8: bd40bbe0     	ldr	s0, [sp, #0xb8]
     dbc: f940abe8     	ldr	x8, [sp, #0x150]
     dc0: b9414fed     	ldr	w13, [sp, #0x14c]
     dc4: 1b0d7d8d     	mul	w13, w12, w13
     dc8: 110011ad     	add	w13, w13, #0x4
     dcc: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     dd0: bd40b7e0     	ldr	s0, [sp, #0xb4]
     dd4: f940abe8     	ldr	x8, [sp, #0x150]
     dd8: b9414fed     	ldr	w13, [sp, #0x14c]
     ddc: 1b0d7d8d     	mul	w13, w12, w13
     de0: 110015ad     	add	w13, w13, #0x5
     de4: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     de8: bd40b3e0     	ldr	s0, [sp, #0xb0]
     dec: f940abe8     	ldr	x8, [sp, #0x150]
     df0: b9414fed     	ldr	w13, [sp, #0x14c]
     df4: 1b0d7d8d     	mul	w13, w12, w13
     df8: 110019ad     	add	w13, w13, #0x6
     dfc: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     e00: bd40afe0     	ldr	s0, [sp, #0xac]
     e04: f940abe8     	ldr	x8, [sp, #0x150]
     e08: b9414fed     	ldr	w13, [sp, #0x14c]
     e0c: 1b0d7d8c     	mul	w12, w12, w13
     e10: 11001d8c     	add	w12, w12, #0x7
     e14: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e18: bd40abe0     	ldr	s0, [sp, #0xa8]
     e1c: f940abe8     	ldr	x8, [sp, #0x150]
     e20: b9414fec     	ldr	w12, [sp, #0x14c]
     e24: 1b0c7d6c     	mul	w12, w11, w12
     e28: 1100018c     	add	w12, w12, #0x0
     e2c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e30: bd40a7e0     	ldr	s0, [sp, #0xa4]
     e34: f940abe8     	ldr	x8, [sp, #0x150]
     e38: b9414fec     	ldr	w12, [sp, #0x14c]
     e3c: 1b0c7d6c     	mul	w12, w11, w12
     e40: 1100058c     	add	w12, w12, #0x1
     e44: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e48: bd40a3e0     	ldr	s0, [sp, #0xa0]
     e4c: f940abe8     	ldr	x8, [sp, #0x150]
     e50: b9414fec     	ldr	w12, [sp, #0x14c]
     e54: 1b0c7d6c     	mul	w12, w11, w12
     e58: 1100098c     	add	w12, w12, #0x2
     e5c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e60: bd409fe0     	ldr	s0, [sp, #0x9c]
     e64: f940abe8     	ldr	x8, [sp, #0x150]
     e68: b9414fec     	ldr	w12, [sp, #0x14c]
     e6c: 1b0c7d6c     	mul	w12, w11, w12
     e70: 11000d8c     	add	w12, w12, #0x3
     e74: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e78: bd409be0     	ldr	s0, [sp, #0x98]
     e7c: f940abe8     	ldr	x8, [sp, #0x150]
     e80: b9414fec     	ldr	w12, [sp, #0x14c]
     e84: 1b0c7d6c     	mul	w12, w11, w12
     e88: 1100118c     	add	w12, w12, #0x4
     e8c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e90: bd4097e0     	ldr	s0, [sp, #0x94]
     e94: f940abe8     	ldr	x8, [sp, #0x150]
     e98: b9414fec     	ldr	w12, [sp, #0x14c]
     e9c: 1b0c7d6c     	mul	w12, w11, w12
     ea0: 1100158c     	add	w12, w12, #0x5
     ea4: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     ea8: bd4093e0     	ldr	s0, [sp, #0x90]
     eac: f940abe8     	ldr	x8, [sp, #0x150]
     eb0: b9414fec     	ldr	w12, [sp, #0x14c]
     eb4: 1b0c7d6c     	mul	w12, w11, w12
     eb8: 1100198c     	add	w12, w12, #0x6
     ebc: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     ec0: bd408fe0     	ldr	s0, [sp, #0x8c]
     ec4: f940abe8     	ldr	x8, [sp, #0x150]
     ec8: b9414fec     	ldr	w12, [sp, #0x14c]
     ecc: 1b0c7d6b     	mul	w11, w11, w12
     ed0: 11001d6b     	add	w11, w11, #0x7
     ed4: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     ed8: bd408be0     	ldr	s0, [sp, #0x88]
     edc: f940abe8     	ldr	x8, [sp, #0x150]
     ee0: b9414feb     	ldr	w11, [sp, #0x14c]
     ee4: 1b0b7d4b     	mul	w11, w10, w11
     ee8: 1100016b     	add	w11, w11, #0x0
     eec: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     ef0: bd4087e0     	ldr	s0, [sp, #0x84]
     ef4: f940abe8     	ldr	x8, [sp, #0x150]
     ef8: b9414feb     	ldr	w11, [sp, #0x14c]
     efc: 1b0b7d4b     	mul	w11, w10, w11
     f00: 1100056b     	add	w11, w11, #0x1
     f04: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     f08: bd4083e0     	ldr	s0, [sp, #0x80]
     f0c: f940abe8     	ldr	x8, [sp, #0x150]
     f10: b9414feb     	ldr	w11, [sp, #0x14c]
     f14: 1b0b7d4b     	mul	w11, w10, w11
     f18: 1100096b     	add	w11, w11, #0x2
     f1c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     f20: bd407fe0     	ldr	s0, [sp, #0x7c]
     f24: f940abe8     	ldr	x8, [sp, #0x150]
     f28: b9414feb     	ldr	w11, [sp, #0x14c]
     f2c: 1b0b7d4b     	mul	w11, w10, w11
     f30: 11000d6b     	add	w11, w11, #0x3
     f34: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     f38: bd407be0     	ldr	s0, [sp, #0x78]
     f3c: f940abe8     	ldr	x8, [sp, #0x150]
     f40: b9414feb     	ldr	w11, [sp, #0x14c]
     f44: 1b0b7d4b     	mul	w11, w10, w11
     f48: 1100116b     	add	w11, w11, #0x4
     f4c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     f50: bd4077e0     	ldr	s0, [sp, #0x74]
     f54: f940abe8     	ldr	x8, [sp, #0x150]
     f58: b9414feb     	ldr	w11, [sp, #0x14c]
     f5c: 1b0b7d4b     	mul	w11, w10, w11
     f60: 1100156b     	add	w11, w11, #0x5
     f64: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     f68: bd4073e0     	ldr	s0, [sp, #0x70]
     f6c: f940abe8     	ldr	x8, [sp, #0x150]
     f70: b9414feb     	ldr	w11, [sp, #0x14c]
     f74: 1b0b7d4b     	mul	w11, w10, w11
     f78: 1100196b     	add	w11, w11, #0x6
     f7c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     f80: bd406fe0     	ldr	s0, [sp, #0x6c]
     f84: f940abe8     	ldr	x8, [sp, #0x150]
     f88: b9414feb     	ldr	w11, [sp, #0x14c]
     f8c: 1b0b7d4a     	mul	w10, w10, w11
     f90: 11001d4a     	add	w10, w10, #0x7
     f94: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     f98: bd406be0     	ldr	s0, [sp, #0x68]
     f9c: f940abe8     	ldr	x8, [sp, #0x150]
     fa0: b9414fea     	ldr	w10, [sp, #0x14c]
     fa4: 1b0a7d2a     	mul	w10, w9, w10
     fa8: 1100014a     	add	w10, w10, #0x0
     fac: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     fb0: bd4067e0     	ldr	s0, [sp, #0x64]
     fb4: f940abe8     	ldr	x8, [sp, #0x150]
     fb8: b9414fea     	ldr	w10, [sp, #0x14c]
     fbc: 1b0a7d2a     	mul	w10, w9, w10
     fc0: 1100054a     	add	w10, w10, #0x1
     fc4: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     fc8: bd4063e0     	ldr	s0, [sp, #0x60]
     fcc: f940abe8     	ldr	x8, [sp, #0x150]
     fd0: b9414fea     	ldr	w10, [sp, #0x14c]
     fd4: 1b0a7d2a     	mul	w10, w9, w10
     fd8: 1100094a     	add	w10, w10, #0x2
     fdc: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     fe0: bd405fe0     	ldr	s0, [sp, #0x5c]
     fe4: f940abe8     	ldr	x8, [sp, #0x150]
     fe8: b9414fea     	ldr	w10, [sp, #0x14c]
     fec: 1b0a7d2a     	mul	w10, w9, w10
     ff0: 11000d4a     	add	w10, w10, #0x3
     ff4: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     ff8: bd405be0     	ldr	s0, [sp, #0x58]
     ffc: f940abe8     	ldr	x8, [sp, #0x150]
    1000: b9414fea     	ldr	w10, [sp, #0x14c]
    1004: 1b0a7d2a     	mul	w10, w9, w10
    1008: 1100114a     	add	w10, w10, #0x4
    100c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1010: bd4057e0     	ldr	s0, [sp, #0x54]
    1014: f940abe8     	ldr	x8, [sp, #0x150]
    1018: b9414fea     	ldr	w10, [sp, #0x14c]
    101c: 1b0a7d2a     	mul	w10, w9, w10
    1020: 1100154a     	add	w10, w10, #0x5
    1024: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1028: bd4053e0     	ldr	s0, [sp, #0x50]
    102c: f940abe8     	ldr	x8, [sp, #0x150]
    1030: b9414fea     	ldr	w10, [sp, #0x14c]
    1034: 1b0a7d2a     	mul	w10, w9, w10
    1038: 1100194a     	add	w10, w10, #0x6
    103c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1040: bd404fe0     	ldr	s0, [sp, #0x4c]
    1044: f940abe8     	ldr	x8, [sp, #0x150]
    1048: b9414fea     	ldr	w10, [sp, #0x14c]
    104c: 1b0a7d29     	mul	w9, w9, w10
    1050: 11001d29     	add	w9, w9, #0x7
    1054: bc29d900     	str	s0, [x8, w9, sxtw #2]
    1058: f940c3fd     	ldr	x29, [sp, #0x180]
    105c: 910643ff     	add	sp, sp, #0x190
    1060: d65f03c0     	ret
