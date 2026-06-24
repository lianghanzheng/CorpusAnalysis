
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
     228: 2f00e400     	movi	d0, #0000000000000000
     22c: bd0007e0     	str	s0, [sp, #0x4]
     230: bd014be0     	str	s0, [sp, #0x148]
     234: bd0147e0     	str	s0, [sp, #0x144]
     238: bd0143e0     	str	s0, [sp, #0x140]
     23c: bd013fe0     	str	s0, [sp, #0x13c]
     240: bd013be0     	str	s0, [sp, #0x138]
     244: bd0137e0     	str	s0, [sp, #0x134]
     248: bd0133e0     	str	s0, [sp, #0x130]
     24c: bd012fe0     	str	s0, [sp, #0x12c]
     250: bd012be0     	str	s0, [sp, #0x128]
     254: bd0127e0     	str	s0, [sp, #0x124]
     258: bd0123e0     	str	s0, [sp, #0x120]
     25c: bd011fe0     	str	s0, [sp, #0x11c]
     260: bd011be0     	str	s0, [sp, #0x118]
     264: bd0117e0     	str	s0, [sp, #0x114]
     268: bd0113e0     	str	s0, [sp, #0x110]
     26c: bd010fe0     	str	s0, [sp, #0x10c]
     270: bd010be0     	str	s0, [sp, #0x108]
     274: bd0107e0     	str	s0, [sp, #0x104]
     278: bd0103e0     	str	s0, [sp, #0x100]
     27c: bd00ffe0     	str	s0, [sp, #0xfc]
     280: bd00fbe0     	str	s0, [sp, #0xf8]
     284: bd00f7e0     	str	s0, [sp, #0xf4]
     288: bd00f3e0     	str	s0, [sp, #0xf0]
     28c: bd00efe0     	str	s0, [sp, #0xec]
     290: bd00ebe0     	str	s0, [sp, #0xe8]
     294: bd00e7e0     	str	s0, [sp, #0xe4]
     298: bd00e3e0     	str	s0, [sp, #0xe0]
     29c: bd00dfe0     	str	s0, [sp, #0xdc]
     2a0: bd00dbe0     	str	s0, [sp, #0xd8]
     2a4: bd00d7e0     	str	s0, [sp, #0xd4]
     2a8: bd00d3e0     	str	s0, [sp, #0xd0]
     2ac: bd00cfe0     	str	s0, [sp, #0xcc]
     2b0: bd00cbe0     	str	s0, [sp, #0xc8]
     2b4: bd00c7e0     	str	s0, [sp, #0xc4]
     2b8: bd00c3e0     	str	s0, [sp, #0xc0]
     2bc: bd00bfe0     	str	s0, [sp, #0xbc]
     2c0: bd00bbe0     	str	s0, [sp, #0xb8]
     2c4: bd00b7e0     	str	s0, [sp, #0xb4]
     2c8: bd00b3e0     	str	s0, [sp, #0xb0]
     2cc: bd00afe0     	str	s0, [sp, #0xac]
     2d0: bd00abe0     	str	s0, [sp, #0xa8]
     2d4: bd00a7e0     	str	s0, [sp, #0xa4]
     2d8: bd00a3e0     	str	s0, [sp, #0xa0]
     2dc: bd009fe0     	str	s0, [sp, #0x9c]
     2e0: bd009be0     	str	s0, [sp, #0x98]
     2e4: bd0097e0     	str	s0, [sp, #0x94]
     2e8: bd0093e0     	str	s0, [sp, #0x90]
     2ec: bd008fe0     	str	s0, [sp, #0x8c]
     2f0: bd008be0     	str	s0, [sp, #0x88]
     2f4: bd0087e0     	str	s0, [sp, #0x84]
     2f8: bd0083e0     	str	s0, [sp, #0x80]
     2fc: bd007fe0     	str	s0, [sp, #0x7c]
     300: bd007be0     	str	s0, [sp, #0x78]
     304: bd0077e0     	str	s0, [sp, #0x74]
     308: bd0073e0     	str	s0, [sp, #0x70]
     30c: bd006fe0     	str	s0, [sp, #0x6c]
     310: bd006be0     	str	s0, [sp, #0x68]
     314: bd0067e0     	str	s0, [sp, #0x64]
     318: bd0063e0     	str	s0, [sp, #0x60]
     31c: bd005fe0     	str	s0, [sp, #0x5c]
     320: bd005be0     	str	s0, [sp, #0x58]
     324: bd0057e0     	str	s0, [sp, #0x54]
     328: bd0053e0     	str	s0, [sp, #0x50]
     32c: bd004fe0     	str	s0, [sp, #0x4c]
     330: b9004bff     	str	wzr, [sp, #0x48]
     334: 14000001     	b	0x338 <sgemm_micro_8x8_varK+0x134>
     338: b9404be8     	ldr	w8, [sp, #0x48]
     33c: b9417fe9     	ldr	w9, [sp, #0x17c]
     340: 6b090108     	subs	w8, w8, w9
     344: 540037ea     	b.ge	0xa40 <sgemm_micro_8x8_varK+0x83c>
     348: 14000001     	b	0x34c <sgemm_micro_8x8_varK+0x148>
     34c: f940bbe8     	ldr	x8, [sp, #0x170]
     350: b9416fea     	ldr	w10, [sp, #0x16c]
     354: 2a1f03e9     	mov	w9, wzr
     358: 1b0a7d29     	mul	w9, w9, w10
     35c: b9404bea     	ldr	w10, [sp, #0x48]
     360: 0b0a0129     	add	w9, w9, w10
     364: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     368: bd0047e0     	str	s0, [sp, #0x44]
     36c: f940bbe8     	ldr	x8, [sp, #0x170]
     370: b9416fea     	ldr	w10, [sp, #0x16c]
     374: 52800029     	mov	w9, #0x1                // =1
     378: 1b0a7d29     	mul	w9, w9, w10
     37c: b9404bea     	ldr	w10, [sp, #0x48]
     380: 0b0a0129     	add	w9, w9, w10
     384: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     388: bd0043e0     	str	s0, [sp, #0x40]
     38c: f940bbe8     	ldr	x8, [sp, #0x170]
     390: b9416fea     	ldr	w10, [sp, #0x16c]
     394: 52800049     	mov	w9, #0x2                // =2
     398: 1b0a7d29     	mul	w9, w9, w10
     39c: b9404bea     	ldr	w10, [sp, #0x48]
     3a0: 0b0a0129     	add	w9, w9, w10
     3a4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3a8: bd003fe0     	str	s0, [sp, #0x3c]
     3ac: f940bbe8     	ldr	x8, [sp, #0x170]
     3b0: b9416fea     	ldr	w10, [sp, #0x16c]
     3b4: 52800069     	mov	w9, #0x3                // =3
     3b8: 1b0a7d29     	mul	w9, w9, w10
     3bc: b9404bea     	ldr	w10, [sp, #0x48]
     3c0: 0b0a0129     	add	w9, w9, w10
     3c4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3c8: bd003be0     	str	s0, [sp, #0x38]
     3cc: f940bbe8     	ldr	x8, [sp, #0x170]
     3d0: b9416fea     	ldr	w10, [sp, #0x16c]
     3d4: 52800089     	mov	w9, #0x4                // =4
     3d8: 1b0a7d29     	mul	w9, w9, w10
     3dc: b9404bea     	ldr	w10, [sp, #0x48]
     3e0: 0b0a0129     	add	w9, w9, w10
     3e4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3e8: bd0037e0     	str	s0, [sp, #0x34]
     3ec: f940bbe8     	ldr	x8, [sp, #0x170]
     3f0: b9416fea     	ldr	w10, [sp, #0x16c]
     3f4: 528000a9     	mov	w9, #0x5                // =5
     3f8: 1b0a7d29     	mul	w9, w9, w10
     3fc: b9404bea     	ldr	w10, [sp, #0x48]
     400: 0b0a0129     	add	w9, w9, w10
     404: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     408: bd0033e0     	str	s0, [sp, #0x30]
     40c: f940bbe8     	ldr	x8, [sp, #0x170]
     410: b9416fea     	ldr	w10, [sp, #0x16c]
     414: 528000c9     	mov	w9, #0x6                // =6
     418: 1b0a7d29     	mul	w9, w9, w10
     41c: b9404bea     	ldr	w10, [sp, #0x48]
     420: 0b0a0129     	add	w9, w9, w10
     424: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     428: bd002fe0     	str	s0, [sp, #0x2c]
     42c: f940bbe8     	ldr	x8, [sp, #0x170]
     430: b9416fea     	ldr	w10, [sp, #0x16c]
     434: 528000e9     	mov	w9, #0x7                // =7
     438: 1b0a7d29     	mul	w9, w9, w10
     43c: b9404bea     	ldr	w10, [sp, #0x48]
     440: 0b0a0129     	add	w9, w9, w10
     444: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     448: bd002be0     	str	s0, [sp, #0x28]
     44c: f940b3e8     	ldr	x8, [sp, #0x160]
     450: b9404be9     	ldr	w9, [sp, #0x48]
     454: b9415fea     	ldr	w10, [sp, #0x15c]
     458: 1b0a7d29     	mul	w9, w9, w10
     45c: 11000129     	add	w9, w9, #0x0
     460: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     464: bd0027e0     	str	s0, [sp, #0x24]
     468: f940b3e8     	ldr	x8, [sp, #0x160]
     46c: b9404be9     	ldr	w9, [sp, #0x48]
     470: b9415fea     	ldr	w10, [sp, #0x15c]
     474: 1b0a7d29     	mul	w9, w9, w10
     478: 11000529     	add	w9, w9, #0x1
     47c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     480: bd0023e0     	str	s0, [sp, #0x20]
     484: f940b3e8     	ldr	x8, [sp, #0x160]
     488: b9404be9     	ldr	w9, [sp, #0x48]
     48c: b9415fea     	ldr	w10, [sp, #0x15c]
     490: 1b0a7d29     	mul	w9, w9, w10
     494: 11000929     	add	w9, w9, #0x2
     498: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     49c: bd001fe0     	str	s0, [sp, #0x1c]
     4a0: f940b3e8     	ldr	x8, [sp, #0x160]
     4a4: b9404be9     	ldr	w9, [sp, #0x48]
     4a8: b9415fea     	ldr	w10, [sp, #0x15c]
     4ac: 1b0a7d29     	mul	w9, w9, w10
     4b0: 11000d29     	add	w9, w9, #0x3
     4b4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4b8: bd001be0     	str	s0, [sp, #0x18]
     4bc: f940b3e8     	ldr	x8, [sp, #0x160]
     4c0: b9404be9     	ldr	w9, [sp, #0x48]
     4c4: b9415fea     	ldr	w10, [sp, #0x15c]
     4c8: 1b0a7d29     	mul	w9, w9, w10
     4cc: 11001129     	add	w9, w9, #0x4
     4d0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4d4: bd0017e0     	str	s0, [sp, #0x14]
     4d8: f940b3e8     	ldr	x8, [sp, #0x160]
     4dc: b9404be9     	ldr	w9, [sp, #0x48]
     4e0: b9415fea     	ldr	w10, [sp, #0x15c]
     4e4: 1b0a7d29     	mul	w9, w9, w10
     4e8: 11001529     	add	w9, w9, #0x5
     4ec: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4f0: bd0013e0     	str	s0, [sp, #0x10]
     4f4: f940b3e8     	ldr	x8, [sp, #0x160]
     4f8: b9404be9     	ldr	w9, [sp, #0x48]
     4fc: b9415fea     	ldr	w10, [sp, #0x15c]
     500: 1b0a7d29     	mul	w9, w9, w10
     504: 11001929     	add	w9, w9, #0x6
     508: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     50c: bd000fe0     	str	s0, [sp, #0xc]
     510: f940b3e8     	ldr	x8, [sp, #0x160]
     514: b9404be9     	ldr	w9, [sp, #0x48]
     518: b9415fea     	ldr	w10, [sp, #0x15c]
     51c: 1b0a7d29     	mul	w9, w9, w10
     520: 11001d29     	add	w9, w9, #0x7
     524: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     528: bd000be0     	str	s0, [sp, #0x8]
     52c: bd4047e0     	ldr	s0, [sp, #0x44]
     530: bd4027e1     	ldr	s1, [sp, #0x24]
     534: bd414be2     	ldr	s2, [sp, #0x148]
     538: 1f010800     	fmadd	s0, s0, s1, s2
     53c: bd014be0     	str	s0, [sp, #0x148]
     540: bd4047e0     	ldr	s0, [sp, #0x44]
     544: bd4023e1     	ldr	s1, [sp, #0x20]
     548: bd4147e2     	ldr	s2, [sp, #0x144]
     54c: 1f010800     	fmadd	s0, s0, s1, s2
     550: bd0147e0     	str	s0, [sp, #0x144]
     554: bd4047e0     	ldr	s0, [sp, #0x44]
     558: bd401fe1     	ldr	s1, [sp, #0x1c]
     55c: bd4143e2     	ldr	s2, [sp, #0x140]
     560: 1f010800     	fmadd	s0, s0, s1, s2
     564: bd0143e0     	str	s0, [sp, #0x140]
     568: bd4047e0     	ldr	s0, [sp, #0x44]
     56c: bd401be1     	ldr	s1, [sp, #0x18]
     570: bd413fe2     	ldr	s2, [sp, #0x13c]
     574: 1f010800     	fmadd	s0, s0, s1, s2
     578: bd013fe0     	str	s0, [sp, #0x13c]
     57c: bd4047e0     	ldr	s0, [sp, #0x44]
     580: bd4017e1     	ldr	s1, [sp, #0x14]
     584: bd413be2     	ldr	s2, [sp, #0x138]
     588: 1f010800     	fmadd	s0, s0, s1, s2
     58c: bd013be0     	str	s0, [sp, #0x138]
     590: bd4047e0     	ldr	s0, [sp, #0x44]
     594: bd4013e1     	ldr	s1, [sp, #0x10]
     598: bd4137e2     	ldr	s2, [sp, #0x134]
     59c: 1f010800     	fmadd	s0, s0, s1, s2
     5a0: bd0137e0     	str	s0, [sp, #0x134]
     5a4: bd4047e0     	ldr	s0, [sp, #0x44]
     5a8: bd400fe1     	ldr	s1, [sp, #0xc]
     5ac: bd4133e2     	ldr	s2, [sp, #0x130]
     5b0: 1f010800     	fmadd	s0, s0, s1, s2
     5b4: bd0133e0     	str	s0, [sp, #0x130]
     5b8: bd4047e0     	ldr	s0, [sp, #0x44]
     5bc: bd400be1     	ldr	s1, [sp, #0x8]
     5c0: bd412fe2     	ldr	s2, [sp, #0x12c]
     5c4: 1f010800     	fmadd	s0, s0, s1, s2
     5c8: bd012fe0     	str	s0, [sp, #0x12c]
     5cc: bd4043e0     	ldr	s0, [sp, #0x40]
     5d0: bd4027e1     	ldr	s1, [sp, #0x24]
     5d4: bd412be2     	ldr	s2, [sp, #0x128]
     5d8: 1f010800     	fmadd	s0, s0, s1, s2
     5dc: bd012be0     	str	s0, [sp, #0x128]
     5e0: bd4043e0     	ldr	s0, [sp, #0x40]
     5e4: bd4023e1     	ldr	s1, [sp, #0x20]
     5e8: bd4127e2     	ldr	s2, [sp, #0x124]
     5ec: 1f010800     	fmadd	s0, s0, s1, s2
     5f0: bd0127e0     	str	s0, [sp, #0x124]
     5f4: bd4043e0     	ldr	s0, [sp, #0x40]
     5f8: bd401fe1     	ldr	s1, [sp, #0x1c]
     5fc: bd4123e2     	ldr	s2, [sp, #0x120]
     600: 1f010800     	fmadd	s0, s0, s1, s2
     604: bd0123e0     	str	s0, [sp, #0x120]
     608: bd4043e0     	ldr	s0, [sp, #0x40]
     60c: bd401be1     	ldr	s1, [sp, #0x18]
     610: bd411fe2     	ldr	s2, [sp, #0x11c]
     614: 1f010800     	fmadd	s0, s0, s1, s2
     618: bd011fe0     	str	s0, [sp, #0x11c]
     61c: bd4043e0     	ldr	s0, [sp, #0x40]
     620: bd4017e1     	ldr	s1, [sp, #0x14]
     624: bd411be2     	ldr	s2, [sp, #0x118]
     628: 1f010800     	fmadd	s0, s0, s1, s2
     62c: bd011be0     	str	s0, [sp, #0x118]
     630: bd4043e0     	ldr	s0, [sp, #0x40]
     634: bd4013e1     	ldr	s1, [sp, #0x10]
     638: bd4117e2     	ldr	s2, [sp, #0x114]
     63c: 1f010800     	fmadd	s0, s0, s1, s2
     640: bd0117e0     	str	s0, [sp, #0x114]
     644: bd4043e0     	ldr	s0, [sp, #0x40]
     648: bd400fe1     	ldr	s1, [sp, #0xc]
     64c: bd4113e2     	ldr	s2, [sp, #0x110]
     650: 1f010800     	fmadd	s0, s0, s1, s2
     654: bd0113e0     	str	s0, [sp, #0x110]
     658: bd4043e0     	ldr	s0, [sp, #0x40]
     65c: bd400be1     	ldr	s1, [sp, #0x8]
     660: bd410fe2     	ldr	s2, [sp, #0x10c]
     664: 1f010800     	fmadd	s0, s0, s1, s2
     668: bd010fe0     	str	s0, [sp, #0x10c]
     66c: bd403fe0     	ldr	s0, [sp, #0x3c]
     670: bd4027e1     	ldr	s1, [sp, #0x24]
     674: bd410be2     	ldr	s2, [sp, #0x108]
     678: 1f010800     	fmadd	s0, s0, s1, s2
     67c: bd010be0     	str	s0, [sp, #0x108]
     680: bd403fe0     	ldr	s0, [sp, #0x3c]
     684: bd4023e1     	ldr	s1, [sp, #0x20]
     688: bd4107e2     	ldr	s2, [sp, #0x104]
     68c: 1f010800     	fmadd	s0, s0, s1, s2
     690: bd0107e0     	str	s0, [sp, #0x104]
     694: bd403fe0     	ldr	s0, [sp, #0x3c]
     698: bd401fe1     	ldr	s1, [sp, #0x1c]
     69c: bd4103e2     	ldr	s2, [sp, #0x100]
     6a0: 1f010800     	fmadd	s0, s0, s1, s2
     6a4: bd0103e0     	str	s0, [sp, #0x100]
     6a8: bd403fe0     	ldr	s0, [sp, #0x3c]
     6ac: bd401be1     	ldr	s1, [sp, #0x18]
     6b0: bd40ffe2     	ldr	s2, [sp, #0xfc]
     6b4: 1f010800     	fmadd	s0, s0, s1, s2
     6b8: bd00ffe0     	str	s0, [sp, #0xfc]
     6bc: bd403fe0     	ldr	s0, [sp, #0x3c]
     6c0: bd4017e1     	ldr	s1, [sp, #0x14]
     6c4: bd40fbe2     	ldr	s2, [sp, #0xf8]
     6c8: 1f010800     	fmadd	s0, s0, s1, s2
     6cc: bd00fbe0     	str	s0, [sp, #0xf8]
     6d0: bd403fe0     	ldr	s0, [sp, #0x3c]
     6d4: bd4013e1     	ldr	s1, [sp, #0x10]
     6d8: bd40f7e2     	ldr	s2, [sp, #0xf4]
     6dc: 1f010800     	fmadd	s0, s0, s1, s2
     6e0: bd00f7e0     	str	s0, [sp, #0xf4]
     6e4: bd403fe0     	ldr	s0, [sp, #0x3c]
     6e8: bd400fe1     	ldr	s1, [sp, #0xc]
     6ec: bd40f3e2     	ldr	s2, [sp, #0xf0]
     6f0: 1f010800     	fmadd	s0, s0, s1, s2
     6f4: bd00f3e0     	str	s0, [sp, #0xf0]
     6f8: bd403fe0     	ldr	s0, [sp, #0x3c]
     6fc: bd400be1     	ldr	s1, [sp, #0x8]
     700: bd40efe2     	ldr	s2, [sp, #0xec]
     704: 1f010800     	fmadd	s0, s0, s1, s2
     708: bd00efe0     	str	s0, [sp, #0xec]
     70c: bd403be0     	ldr	s0, [sp, #0x38]
     710: bd4027e1     	ldr	s1, [sp, #0x24]
     714: bd40ebe2     	ldr	s2, [sp, #0xe8]
     718: 1f010800     	fmadd	s0, s0, s1, s2
     71c: bd00ebe0     	str	s0, [sp, #0xe8]
     720: bd403be0     	ldr	s0, [sp, #0x38]
     724: bd4023e1     	ldr	s1, [sp, #0x20]
     728: bd40e7e2     	ldr	s2, [sp, #0xe4]
     72c: 1f010800     	fmadd	s0, s0, s1, s2
     730: bd00e7e0     	str	s0, [sp, #0xe4]
     734: bd403be0     	ldr	s0, [sp, #0x38]
     738: bd401fe1     	ldr	s1, [sp, #0x1c]
     73c: bd40e3e2     	ldr	s2, [sp, #0xe0]
     740: 1f010800     	fmadd	s0, s0, s1, s2
     744: bd00e3e0     	str	s0, [sp, #0xe0]
     748: bd403be0     	ldr	s0, [sp, #0x38]
     74c: bd401be1     	ldr	s1, [sp, #0x18]
     750: bd40dfe2     	ldr	s2, [sp, #0xdc]
     754: 1f010800     	fmadd	s0, s0, s1, s2
     758: bd00dfe0     	str	s0, [sp, #0xdc]
     75c: bd403be0     	ldr	s0, [sp, #0x38]
     760: bd4017e1     	ldr	s1, [sp, #0x14]
     764: bd40dbe2     	ldr	s2, [sp, #0xd8]
     768: 1f010800     	fmadd	s0, s0, s1, s2
     76c: bd00dbe0     	str	s0, [sp, #0xd8]
     770: bd403be0     	ldr	s0, [sp, #0x38]
     774: bd4013e1     	ldr	s1, [sp, #0x10]
     778: bd40d7e2     	ldr	s2, [sp, #0xd4]
     77c: 1f010800     	fmadd	s0, s0, s1, s2
     780: bd00d7e0     	str	s0, [sp, #0xd4]
     784: bd403be0     	ldr	s0, [sp, #0x38]
     788: bd400fe1     	ldr	s1, [sp, #0xc]
     78c: bd40d3e2     	ldr	s2, [sp, #0xd0]
     790: 1f010800     	fmadd	s0, s0, s1, s2
     794: bd00d3e0     	str	s0, [sp, #0xd0]
     798: bd403be0     	ldr	s0, [sp, #0x38]
     79c: bd400be1     	ldr	s1, [sp, #0x8]
     7a0: bd40cfe2     	ldr	s2, [sp, #0xcc]
     7a4: 1f010800     	fmadd	s0, s0, s1, s2
     7a8: bd00cfe0     	str	s0, [sp, #0xcc]
     7ac: bd4037e0     	ldr	s0, [sp, #0x34]
     7b0: bd4027e1     	ldr	s1, [sp, #0x24]
     7b4: bd40cbe2     	ldr	s2, [sp, #0xc8]
     7b8: 1f010800     	fmadd	s0, s0, s1, s2
     7bc: bd00cbe0     	str	s0, [sp, #0xc8]
     7c0: bd4037e0     	ldr	s0, [sp, #0x34]
     7c4: bd4023e1     	ldr	s1, [sp, #0x20]
     7c8: bd40c7e2     	ldr	s2, [sp, #0xc4]
     7cc: 1f010800     	fmadd	s0, s0, s1, s2
     7d0: bd00c7e0     	str	s0, [sp, #0xc4]
     7d4: bd4037e0     	ldr	s0, [sp, #0x34]
     7d8: bd401fe1     	ldr	s1, [sp, #0x1c]
     7dc: bd40c3e2     	ldr	s2, [sp, #0xc0]
     7e0: 1f010800     	fmadd	s0, s0, s1, s2
     7e4: bd00c3e0     	str	s0, [sp, #0xc0]
     7e8: bd4037e0     	ldr	s0, [sp, #0x34]
     7ec: bd401be1     	ldr	s1, [sp, #0x18]
     7f0: bd40bfe2     	ldr	s2, [sp, #0xbc]
     7f4: 1f010800     	fmadd	s0, s0, s1, s2
     7f8: bd00bfe0     	str	s0, [sp, #0xbc]
     7fc: bd4037e0     	ldr	s0, [sp, #0x34]
     800: bd4017e1     	ldr	s1, [sp, #0x14]
     804: bd40bbe2     	ldr	s2, [sp, #0xb8]
     808: 1f010800     	fmadd	s0, s0, s1, s2
     80c: bd00bbe0     	str	s0, [sp, #0xb8]
     810: bd4037e0     	ldr	s0, [sp, #0x34]
     814: bd4013e1     	ldr	s1, [sp, #0x10]
     818: bd40b7e2     	ldr	s2, [sp, #0xb4]
     81c: 1f010800     	fmadd	s0, s0, s1, s2
     820: bd00b7e0     	str	s0, [sp, #0xb4]
     824: bd4037e0     	ldr	s0, [sp, #0x34]
     828: bd400fe1     	ldr	s1, [sp, #0xc]
     82c: bd40b3e2     	ldr	s2, [sp, #0xb0]
     830: 1f010800     	fmadd	s0, s0, s1, s2
     834: bd00b3e0     	str	s0, [sp, #0xb0]
     838: bd4037e0     	ldr	s0, [sp, #0x34]
     83c: bd400be1     	ldr	s1, [sp, #0x8]
     840: bd40afe2     	ldr	s2, [sp, #0xac]
     844: 1f010800     	fmadd	s0, s0, s1, s2
     848: bd00afe0     	str	s0, [sp, #0xac]
     84c: bd4033e0     	ldr	s0, [sp, #0x30]
     850: bd4027e1     	ldr	s1, [sp, #0x24]
     854: bd40abe2     	ldr	s2, [sp, #0xa8]
     858: 1f010800     	fmadd	s0, s0, s1, s2
     85c: bd00abe0     	str	s0, [sp, #0xa8]
     860: bd4033e0     	ldr	s0, [sp, #0x30]
     864: bd4023e1     	ldr	s1, [sp, #0x20]
     868: bd40a7e2     	ldr	s2, [sp, #0xa4]
     86c: 1f010800     	fmadd	s0, s0, s1, s2
     870: bd00a7e0     	str	s0, [sp, #0xa4]
     874: bd4033e0     	ldr	s0, [sp, #0x30]
     878: bd401fe1     	ldr	s1, [sp, #0x1c]
     87c: bd40a3e2     	ldr	s2, [sp, #0xa0]
     880: 1f010800     	fmadd	s0, s0, s1, s2
     884: bd00a3e0     	str	s0, [sp, #0xa0]
     888: bd4033e0     	ldr	s0, [sp, #0x30]
     88c: bd401be1     	ldr	s1, [sp, #0x18]
     890: bd409fe2     	ldr	s2, [sp, #0x9c]
     894: 1f010800     	fmadd	s0, s0, s1, s2
     898: bd009fe0     	str	s0, [sp, #0x9c]
     89c: bd4033e0     	ldr	s0, [sp, #0x30]
     8a0: bd4017e1     	ldr	s1, [sp, #0x14]
     8a4: bd409be2     	ldr	s2, [sp, #0x98]
     8a8: 1f010800     	fmadd	s0, s0, s1, s2
     8ac: bd009be0     	str	s0, [sp, #0x98]
     8b0: bd4033e0     	ldr	s0, [sp, #0x30]
     8b4: bd4013e1     	ldr	s1, [sp, #0x10]
     8b8: bd4097e2     	ldr	s2, [sp, #0x94]
     8bc: 1f010800     	fmadd	s0, s0, s1, s2
     8c0: bd0097e0     	str	s0, [sp, #0x94]
     8c4: bd4033e0     	ldr	s0, [sp, #0x30]
     8c8: bd400fe1     	ldr	s1, [sp, #0xc]
     8cc: bd4093e2     	ldr	s2, [sp, #0x90]
     8d0: 1f010800     	fmadd	s0, s0, s1, s2
     8d4: bd0093e0     	str	s0, [sp, #0x90]
     8d8: bd4033e0     	ldr	s0, [sp, #0x30]
     8dc: bd400be1     	ldr	s1, [sp, #0x8]
     8e0: bd408fe2     	ldr	s2, [sp, #0x8c]
     8e4: 1f010800     	fmadd	s0, s0, s1, s2
     8e8: bd008fe0     	str	s0, [sp, #0x8c]
     8ec: bd402fe0     	ldr	s0, [sp, #0x2c]
     8f0: bd4027e1     	ldr	s1, [sp, #0x24]
     8f4: bd408be2     	ldr	s2, [sp, #0x88]
     8f8: 1f010800     	fmadd	s0, s0, s1, s2
     8fc: bd008be0     	str	s0, [sp, #0x88]
     900: bd402fe0     	ldr	s0, [sp, #0x2c]
     904: bd4023e1     	ldr	s1, [sp, #0x20]
     908: bd4087e2     	ldr	s2, [sp, #0x84]
     90c: 1f010800     	fmadd	s0, s0, s1, s2
     910: bd0087e0     	str	s0, [sp, #0x84]
     914: bd402fe0     	ldr	s0, [sp, #0x2c]
     918: bd401fe1     	ldr	s1, [sp, #0x1c]
     91c: bd4083e2     	ldr	s2, [sp, #0x80]
     920: 1f010800     	fmadd	s0, s0, s1, s2
     924: bd0083e0     	str	s0, [sp, #0x80]
     928: bd402fe0     	ldr	s0, [sp, #0x2c]
     92c: bd401be1     	ldr	s1, [sp, #0x18]
     930: bd407fe2     	ldr	s2, [sp, #0x7c]
     934: 1f010800     	fmadd	s0, s0, s1, s2
     938: bd007fe0     	str	s0, [sp, #0x7c]
     93c: bd402fe0     	ldr	s0, [sp, #0x2c]
     940: bd4017e1     	ldr	s1, [sp, #0x14]
     944: bd407be2     	ldr	s2, [sp, #0x78]
     948: 1f010800     	fmadd	s0, s0, s1, s2
     94c: bd007be0     	str	s0, [sp, #0x78]
     950: bd402fe0     	ldr	s0, [sp, #0x2c]
     954: bd4013e1     	ldr	s1, [sp, #0x10]
     958: bd4077e2     	ldr	s2, [sp, #0x74]
     95c: 1f010800     	fmadd	s0, s0, s1, s2
     960: bd0077e0     	str	s0, [sp, #0x74]
     964: bd402fe0     	ldr	s0, [sp, #0x2c]
     968: bd400fe1     	ldr	s1, [sp, #0xc]
     96c: bd4073e2     	ldr	s2, [sp, #0x70]
     970: 1f010800     	fmadd	s0, s0, s1, s2
     974: bd0073e0     	str	s0, [sp, #0x70]
     978: bd402fe0     	ldr	s0, [sp, #0x2c]
     97c: bd400be1     	ldr	s1, [sp, #0x8]
     980: bd406fe2     	ldr	s2, [sp, #0x6c]
     984: 1f010800     	fmadd	s0, s0, s1, s2
     988: bd006fe0     	str	s0, [sp, #0x6c]
     98c: bd402be0     	ldr	s0, [sp, #0x28]
     990: bd4027e1     	ldr	s1, [sp, #0x24]
     994: bd406be2     	ldr	s2, [sp, #0x68]
     998: 1f010800     	fmadd	s0, s0, s1, s2
     99c: bd006be0     	str	s0, [sp, #0x68]
     9a0: bd402be0     	ldr	s0, [sp, #0x28]
     9a4: bd4023e1     	ldr	s1, [sp, #0x20]
     9a8: bd4067e2     	ldr	s2, [sp, #0x64]
     9ac: 1f010800     	fmadd	s0, s0, s1, s2
     9b0: bd0067e0     	str	s0, [sp, #0x64]
     9b4: bd402be0     	ldr	s0, [sp, #0x28]
     9b8: bd401fe1     	ldr	s1, [sp, #0x1c]
     9bc: bd4063e2     	ldr	s2, [sp, #0x60]
     9c0: 1f010800     	fmadd	s0, s0, s1, s2
     9c4: bd0063e0     	str	s0, [sp, #0x60]
     9c8: bd402be0     	ldr	s0, [sp, #0x28]
     9cc: bd401be1     	ldr	s1, [sp, #0x18]
     9d0: bd405fe2     	ldr	s2, [sp, #0x5c]
     9d4: 1f010800     	fmadd	s0, s0, s1, s2
     9d8: bd005fe0     	str	s0, [sp, #0x5c]
     9dc: bd402be0     	ldr	s0, [sp, #0x28]
     9e0: bd4017e1     	ldr	s1, [sp, #0x14]
     9e4: bd405be2     	ldr	s2, [sp, #0x58]
     9e8: 1f010800     	fmadd	s0, s0, s1, s2
     9ec: bd005be0     	str	s0, [sp, #0x58]
     9f0: bd402be0     	ldr	s0, [sp, #0x28]
     9f4: bd4013e1     	ldr	s1, [sp, #0x10]
     9f8: bd4057e2     	ldr	s2, [sp, #0x54]
     9fc: 1f010800     	fmadd	s0, s0, s1, s2
     a00: bd0057e0     	str	s0, [sp, #0x54]
     a04: bd402be0     	ldr	s0, [sp, #0x28]
     a08: bd400fe1     	ldr	s1, [sp, #0xc]
     a0c: bd4053e2     	ldr	s2, [sp, #0x50]
     a10: 1f010800     	fmadd	s0, s0, s1, s2
     a14: bd0053e0     	str	s0, [sp, #0x50]
     a18: bd402be0     	ldr	s0, [sp, #0x28]
     a1c: bd400be1     	ldr	s1, [sp, #0x8]
     a20: bd404fe2     	ldr	s2, [sp, #0x4c]
     a24: 1f010800     	fmadd	s0, s0, s1, s2
     a28: bd004fe0     	str	s0, [sp, #0x4c]
     a2c: 14000001     	b	0xa30 <sgemm_micro_8x8_varK+0x82c>
     a30: b9404be8     	ldr	w8, [sp, #0x48]
     a34: 11000508     	add	w8, w8, #0x1
     a38: b9004be8     	str	w8, [sp, #0x48]
     a3c: 17fffe3f     	b	0x338 <sgemm_micro_8x8_varK+0x134>
     a40: bd414be0     	ldr	s0, [sp, #0x148]
     a44: f940abe8     	ldr	x8, [sp, #0x150]
     a48: b9414fea     	ldr	w10, [sp, #0x14c]
     a4c: 2a1f03e9     	mov	w9, wzr
     a50: 1b0a7d2a     	mul	w10, w9, w10
     a54: 1100014a     	add	w10, w10, #0x0
     a58: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     a5c: bd4147e0     	ldr	s0, [sp, #0x144]
     a60: f940abe8     	ldr	x8, [sp, #0x150]
     a64: b9414fea     	ldr	w10, [sp, #0x14c]
     a68: 1b0a7d2a     	mul	w10, w9, w10
     a6c: 5280002f     	mov	w15, #0x1               // =1
     a70: 1100054a     	add	w10, w10, #0x1
     a74: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     a78: bd4143e0     	ldr	s0, [sp, #0x140]
     a7c: f940abe8     	ldr	x8, [sp, #0x150]
     a80: b9414fea     	ldr	w10, [sp, #0x14c]
     a84: 1b0a7d2a     	mul	w10, w9, w10
     a88: 5280004e     	mov	w14, #0x2               // =2
     a8c: 1100094a     	add	w10, w10, #0x2
     a90: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     a94: bd413fe0     	ldr	s0, [sp, #0x13c]
     a98: f940abe8     	ldr	x8, [sp, #0x150]
     a9c: b9414fea     	ldr	w10, [sp, #0x14c]
     aa0: 1b0a7d2a     	mul	w10, w9, w10
     aa4: 5280006d     	mov	w13, #0x3               // =3
     aa8: 11000d4a     	add	w10, w10, #0x3
     aac: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     ab0: bd413be0     	ldr	s0, [sp, #0x138]
     ab4: f940abe8     	ldr	x8, [sp, #0x150]
     ab8: b9414fea     	ldr	w10, [sp, #0x14c]
     abc: 1b0a7d2a     	mul	w10, w9, w10
     ac0: 5280008c     	mov	w12, #0x4               // =4
     ac4: 1100114a     	add	w10, w10, #0x4
     ac8: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     acc: bd4137e0     	ldr	s0, [sp, #0x134]
     ad0: f940abe8     	ldr	x8, [sp, #0x150]
     ad4: b9414fea     	ldr	w10, [sp, #0x14c]
     ad8: 1b0a7d2a     	mul	w10, w9, w10
     adc: 528000ab     	mov	w11, #0x5               // =5
     ae0: 1100154a     	add	w10, w10, #0x5
     ae4: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     ae8: bd4133e0     	ldr	s0, [sp, #0x130]
     aec: f940abe8     	ldr	x8, [sp, #0x150]
     af0: b9414fea     	ldr	w10, [sp, #0x14c]
     af4: 1b0a7d30     	mul	w16, w9, w10
     af8: 528000ca     	mov	w10, #0x6               // =6
     afc: 11001a10     	add	w16, w16, #0x6
     b00: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b04: bd412fe0     	ldr	s0, [sp, #0x12c]
     b08: f940abe8     	ldr	x8, [sp, #0x150]
     b0c: b9414ff0     	ldr	w16, [sp, #0x14c]
     b10: 1b107d30     	mul	w16, w9, w16
     b14: 528000e9     	mov	w9, #0x7                // =7
     b18: 11001e10     	add	w16, w16, #0x7
     b1c: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b20: bd412be0     	ldr	s0, [sp, #0x128]
     b24: f940abe8     	ldr	x8, [sp, #0x150]
     b28: b9414ff0     	ldr	w16, [sp, #0x14c]
     b2c: 1b107df0     	mul	w16, w15, w16
     b30: 11000210     	add	w16, w16, #0x0
     b34: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b38: bd4127e0     	ldr	s0, [sp, #0x124]
     b3c: f940abe8     	ldr	x8, [sp, #0x150]
     b40: b9414ff0     	ldr	w16, [sp, #0x14c]
     b44: 1b107df0     	mul	w16, w15, w16
     b48: 11000610     	add	w16, w16, #0x1
     b4c: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b50: bd4123e0     	ldr	s0, [sp, #0x120]
     b54: f940abe8     	ldr	x8, [sp, #0x150]
     b58: b9414ff0     	ldr	w16, [sp, #0x14c]
     b5c: 1b107df0     	mul	w16, w15, w16
     b60: 11000a10     	add	w16, w16, #0x2
     b64: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b68: bd411fe0     	ldr	s0, [sp, #0x11c]
     b6c: f940abe8     	ldr	x8, [sp, #0x150]
     b70: b9414ff0     	ldr	w16, [sp, #0x14c]
     b74: 1b107df0     	mul	w16, w15, w16
     b78: 11000e10     	add	w16, w16, #0x3
     b7c: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b80: bd411be0     	ldr	s0, [sp, #0x118]
     b84: f940abe8     	ldr	x8, [sp, #0x150]
     b88: b9414ff0     	ldr	w16, [sp, #0x14c]
     b8c: 1b107df0     	mul	w16, w15, w16
     b90: 11001210     	add	w16, w16, #0x4
     b94: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b98: bd4117e0     	ldr	s0, [sp, #0x114]
     b9c: f940abe8     	ldr	x8, [sp, #0x150]
     ba0: b9414ff0     	ldr	w16, [sp, #0x14c]
     ba4: 1b107df0     	mul	w16, w15, w16
     ba8: 11001610     	add	w16, w16, #0x5
     bac: bc30d900     	str	s0, [x8, w16, sxtw #2]
     bb0: bd4113e0     	ldr	s0, [sp, #0x110]
     bb4: f940abe8     	ldr	x8, [sp, #0x150]
     bb8: b9414ff0     	ldr	w16, [sp, #0x14c]
     bbc: 1b107df0     	mul	w16, w15, w16
     bc0: 11001a10     	add	w16, w16, #0x6
     bc4: bc30d900     	str	s0, [x8, w16, sxtw #2]
     bc8: bd410fe0     	ldr	s0, [sp, #0x10c]
     bcc: f940abe8     	ldr	x8, [sp, #0x150]
     bd0: b9414ff0     	ldr	w16, [sp, #0x14c]
     bd4: 1b107def     	mul	w15, w15, w16
     bd8: 11001def     	add	w15, w15, #0x7
     bdc: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     be0: bd410be0     	ldr	s0, [sp, #0x108]
     be4: f940abe8     	ldr	x8, [sp, #0x150]
     be8: b9414fef     	ldr	w15, [sp, #0x14c]
     bec: 1b0f7dcf     	mul	w15, w14, w15
     bf0: 110001ef     	add	w15, w15, #0x0
     bf4: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     bf8: bd4107e0     	ldr	s0, [sp, #0x104]
     bfc: f940abe8     	ldr	x8, [sp, #0x150]
     c00: b9414fef     	ldr	w15, [sp, #0x14c]
     c04: 1b0f7dcf     	mul	w15, w14, w15
     c08: 110005ef     	add	w15, w15, #0x1
     c0c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     c10: bd4103e0     	ldr	s0, [sp, #0x100]
     c14: f940abe8     	ldr	x8, [sp, #0x150]
     c18: b9414fef     	ldr	w15, [sp, #0x14c]
     c1c: 1b0f7dcf     	mul	w15, w14, w15
     c20: 110009ef     	add	w15, w15, #0x2
     c24: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     c28: bd40ffe0     	ldr	s0, [sp, #0xfc]
     c2c: f940abe8     	ldr	x8, [sp, #0x150]
     c30: b9414fef     	ldr	w15, [sp, #0x14c]
     c34: 1b0f7dcf     	mul	w15, w14, w15
     c38: 11000def     	add	w15, w15, #0x3
     c3c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     c40: bd40fbe0     	ldr	s0, [sp, #0xf8]
     c44: f940abe8     	ldr	x8, [sp, #0x150]
     c48: b9414fef     	ldr	w15, [sp, #0x14c]
     c4c: 1b0f7dcf     	mul	w15, w14, w15
     c50: 110011ef     	add	w15, w15, #0x4
     c54: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     c58: bd40f7e0     	ldr	s0, [sp, #0xf4]
     c5c: f940abe8     	ldr	x8, [sp, #0x150]
     c60: b9414fef     	ldr	w15, [sp, #0x14c]
     c64: 1b0f7dcf     	mul	w15, w14, w15
     c68: 110015ef     	add	w15, w15, #0x5
     c6c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     c70: bd40f3e0     	ldr	s0, [sp, #0xf0]
     c74: f940abe8     	ldr	x8, [sp, #0x150]
     c78: b9414fef     	ldr	w15, [sp, #0x14c]
     c7c: 1b0f7dcf     	mul	w15, w14, w15
     c80: 110019ef     	add	w15, w15, #0x6
     c84: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     c88: bd40efe0     	ldr	s0, [sp, #0xec]
     c8c: f940abe8     	ldr	x8, [sp, #0x150]
     c90: b9414fef     	ldr	w15, [sp, #0x14c]
     c94: 1b0f7dce     	mul	w14, w14, w15
     c98: 11001dce     	add	w14, w14, #0x7
     c9c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     ca0: bd40ebe0     	ldr	s0, [sp, #0xe8]
     ca4: f940abe8     	ldr	x8, [sp, #0x150]
     ca8: b9414fee     	ldr	w14, [sp, #0x14c]
     cac: 1b0e7dae     	mul	w14, w13, w14
     cb0: 110001ce     	add	w14, w14, #0x0
     cb4: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     cb8: bd40e7e0     	ldr	s0, [sp, #0xe4]
     cbc: f940abe8     	ldr	x8, [sp, #0x150]
     cc0: b9414fee     	ldr	w14, [sp, #0x14c]
     cc4: 1b0e7dae     	mul	w14, w13, w14
     cc8: 110005ce     	add	w14, w14, #0x1
     ccc: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     cd0: bd40e3e0     	ldr	s0, [sp, #0xe0]
     cd4: f940abe8     	ldr	x8, [sp, #0x150]
     cd8: b9414fee     	ldr	w14, [sp, #0x14c]
     cdc: 1b0e7dae     	mul	w14, w13, w14
     ce0: 110009ce     	add	w14, w14, #0x2
     ce4: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     ce8: bd40dfe0     	ldr	s0, [sp, #0xdc]
     cec: f940abe8     	ldr	x8, [sp, #0x150]
     cf0: b9414fee     	ldr	w14, [sp, #0x14c]
     cf4: 1b0e7dae     	mul	w14, w13, w14
     cf8: 11000dce     	add	w14, w14, #0x3
     cfc: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     d00: bd40dbe0     	ldr	s0, [sp, #0xd8]
     d04: f940abe8     	ldr	x8, [sp, #0x150]
     d08: b9414fee     	ldr	w14, [sp, #0x14c]
     d0c: 1b0e7dae     	mul	w14, w13, w14
     d10: 110011ce     	add	w14, w14, #0x4
     d14: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     d18: bd40d7e0     	ldr	s0, [sp, #0xd4]
     d1c: f940abe8     	ldr	x8, [sp, #0x150]
     d20: b9414fee     	ldr	w14, [sp, #0x14c]
     d24: 1b0e7dae     	mul	w14, w13, w14
     d28: 110015ce     	add	w14, w14, #0x5
     d2c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     d30: bd40d3e0     	ldr	s0, [sp, #0xd0]
     d34: f940abe8     	ldr	x8, [sp, #0x150]
     d38: b9414fee     	ldr	w14, [sp, #0x14c]
     d3c: 1b0e7dae     	mul	w14, w13, w14
     d40: 110019ce     	add	w14, w14, #0x6
     d44: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     d48: bd40cfe0     	ldr	s0, [sp, #0xcc]
     d4c: f940abe8     	ldr	x8, [sp, #0x150]
     d50: b9414fee     	ldr	w14, [sp, #0x14c]
     d54: 1b0e7dad     	mul	w13, w13, w14
     d58: 11001dad     	add	w13, w13, #0x7
     d5c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d60: bd40cbe0     	ldr	s0, [sp, #0xc8]
     d64: f940abe8     	ldr	x8, [sp, #0x150]
     d68: b9414fed     	ldr	w13, [sp, #0x14c]
     d6c: 1b0d7d8d     	mul	w13, w12, w13
     d70: 110001ad     	add	w13, w13, #0x0
     d74: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d78: bd40c7e0     	ldr	s0, [sp, #0xc4]
     d7c: f940abe8     	ldr	x8, [sp, #0x150]
     d80: b9414fed     	ldr	w13, [sp, #0x14c]
     d84: 1b0d7d8d     	mul	w13, w12, w13
     d88: 110005ad     	add	w13, w13, #0x1
     d8c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d90: bd40c3e0     	ldr	s0, [sp, #0xc0]
     d94: f940abe8     	ldr	x8, [sp, #0x150]
     d98: b9414fed     	ldr	w13, [sp, #0x14c]
     d9c: 1b0d7d8d     	mul	w13, w12, w13
     da0: 110009ad     	add	w13, w13, #0x2
     da4: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     da8: bd40bfe0     	ldr	s0, [sp, #0xbc]
     dac: f940abe8     	ldr	x8, [sp, #0x150]
     db0: b9414fed     	ldr	w13, [sp, #0x14c]
     db4: 1b0d7d8d     	mul	w13, w12, w13
     db8: 11000dad     	add	w13, w13, #0x3
     dbc: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     dc0: bd40bbe0     	ldr	s0, [sp, #0xb8]
     dc4: f940abe8     	ldr	x8, [sp, #0x150]
     dc8: b9414fed     	ldr	w13, [sp, #0x14c]
     dcc: 1b0d7d8d     	mul	w13, w12, w13
     dd0: 110011ad     	add	w13, w13, #0x4
     dd4: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     dd8: bd40b7e0     	ldr	s0, [sp, #0xb4]
     ddc: f940abe8     	ldr	x8, [sp, #0x150]
     de0: b9414fed     	ldr	w13, [sp, #0x14c]
     de4: 1b0d7d8d     	mul	w13, w12, w13
     de8: 110015ad     	add	w13, w13, #0x5
     dec: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     df0: bd40b3e0     	ldr	s0, [sp, #0xb0]
     df4: f940abe8     	ldr	x8, [sp, #0x150]
     df8: b9414fed     	ldr	w13, [sp, #0x14c]
     dfc: 1b0d7d8d     	mul	w13, w12, w13
     e00: 110019ad     	add	w13, w13, #0x6
     e04: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     e08: bd40afe0     	ldr	s0, [sp, #0xac]
     e0c: f940abe8     	ldr	x8, [sp, #0x150]
     e10: b9414fed     	ldr	w13, [sp, #0x14c]
     e14: 1b0d7d8c     	mul	w12, w12, w13
     e18: 11001d8c     	add	w12, w12, #0x7
     e1c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e20: bd40abe0     	ldr	s0, [sp, #0xa8]
     e24: f940abe8     	ldr	x8, [sp, #0x150]
     e28: b9414fec     	ldr	w12, [sp, #0x14c]
     e2c: 1b0c7d6c     	mul	w12, w11, w12
     e30: 1100018c     	add	w12, w12, #0x0
     e34: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e38: bd40a7e0     	ldr	s0, [sp, #0xa4]
     e3c: f940abe8     	ldr	x8, [sp, #0x150]
     e40: b9414fec     	ldr	w12, [sp, #0x14c]
     e44: 1b0c7d6c     	mul	w12, w11, w12
     e48: 1100058c     	add	w12, w12, #0x1
     e4c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e50: bd40a3e0     	ldr	s0, [sp, #0xa0]
     e54: f940abe8     	ldr	x8, [sp, #0x150]
     e58: b9414fec     	ldr	w12, [sp, #0x14c]
     e5c: 1b0c7d6c     	mul	w12, w11, w12
     e60: 1100098c     	add	w12, w12, #0x2
     e64: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e68: bd409fe0     	ldr	s0, [sp, #0x9c]
     e6c: f940abe8     	ldr	x8, [sp, #0x150]
     e70: b9414fec     	ldr	w12, [sp, #0x14c]
     e74: 1b0c7d6c     	mul	w12, w11, w12
     e78: 11000d8c     	add	w12, w12, #0x3
     e7c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e80: bd409be0     	ldr	s0, [sp, #0x98]
     e84: f940abe8     	ldr	x8, [sp, #0x150]
     e88: b9414fec     	ldr	w12, [sp, #0x14c]
     e8c: 1b0c7d6c     	mul	w12, w11, w12
     e90: 1100118c     	add	w12, w12, #0x4
     e94: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e98: bd4097e0     	ldr	s0, [sp, #0x94]
     e9c: f940abe8     	ldr	x8, [sp, #0x150]
     ea0: b9414fec     	ldr	w12, [sp, #0x14c]
     ea4: 1b0c7d6c     	mul	w12, w11, w12
     ea8: 1100158c     	add	w12, w12, #0x5
     eac: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     eb0: bd4093e0     	ldr	s0, [sp, #0x90]
     eb4: f940abe8     	ldr	x8, [sp, #0x150]
     eb8: b9414fec     	ldr	w12, [sp, #0x14c]
     ebc: 1b0c7d6c     	mul	w12, w11, w12
     ec0: 1100198c     	add	w12, w12, #0x6
     ec4: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     ec8: bd408fe0     	ldr	s0, [sp, #0x8c]
     ecc: f940abe8     	ldr	x8, [sp, #0x150]
     ed0: b9414fec     	ldr	w12, [sp, #0x14c]
     ed4: 1b0c7d6b     	mul	w11, w11, w12
     ed8: 11001d6b     	add	w11, w11, #0x7
     edc: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     ee0: bd408be0     	ldr	s0, [sp, #0x88]
     ee4: f940abe8     	ldr	x8, [sp, #0x150]
     ee8: b9414feb     	ldr	w11, [sp, #0x14c]
     eec: 1b0b7d4b     	mul	w11, w10, w11
     ef0: 1100016b     	add	w11, w11, #0x0
     ef4: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     ef8: bd4087e0     	ldr	s0, [sp, #0x84]
     efc: f940abe8     	ldr	x8, [sp, #0x150]
     f00: b9414feb     	ldr	w11, [sp, #0x14c]
     f04: 1b0b7d4b     	mul	w11, w10, w11
     f08: 1100056b     	add	w11, w11, #0x1
     f0c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     f10: bd4083e0     	ldr	s0, [sp, #0x80]
     f14: f940abe8     	ldr	x8, [sp, #0x150]
     f18: b9414feb     	ldr	w11, [sp, #0x14c]
     f1c: 1b0b7d4b     	mul	w11, w10, w11
     f20: 1100096b     	add	w11, w11, #0x2
     f24: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     f28: bd407fe0     	ldr	s0, [sp, #0x7c]
     f2c: f940abe8     	ldr	x8, [sp, #0x150]
     f30: b9414feb     	ldr	w11, [sp, #0x14c]
     f34: 1b0b7d4b     	mul	w11, w10, w11
     f38: 11000d6b     	add	w11, w11, #0x3
     f3c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     f40: bd407be0     	ldr	s0, [sp, #0x78]
     f44: f940abe8     	ldr	x8, [sp, #0x150]
     f48: b9414feb     	ldr	w11, [sp, #0x14c]
     f4c: 1b0b7d4b     	mul	w11, w10, w11
     f50: 1100116b     	add	w11, w11, #0x4
     f54: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     f58: bd4077e0     	ldr	s0, [sp, #0x74]
     f5c: f940abe8     	ldr	x8, [sp, #0x150]
     f60: b9414feb     	ldr	w11, [sp, #0x14c]
     f64: 1b0b7d4b     	mul	w11, w10, w11
     f68: 1100156b     	add	w11, w11, #0x5
     f6c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     f70: bd4073e0     	ldr	s0, [sp, #0x70]
     f74: f940abe8     	ldr	x8, [sp, #0x150]
     f78: b9414feb     	ldr	w11, [sp, #0x14c]
     f7c: 1b0b7d4b     	mul	w11, w10, w11
     f80: 1100196b     	add	w11, w11, #0x6
     f84: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     f88: bd406fe0     	ldr	s0, [sp, #0x6c]
     f8c: f940abe8     	ldr	x8, [sp, #0x150]
     f90: b9414feb     	ldr	w11, [sp, #0x14c]
     f94: 1b0b7d4a     	mul	w10, w10, w11
     f98: 11001d4a     	add	w10, w10, #0x7
     f9c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     fa0: bd406be0     	ldr	s0, [sp, #0x68]
     fa4: f940abe8     	ldr	x8, [sp, #0x150]
     fa8: b9414fea     	ldr	w10, [sp, #0x14c]
     fac: 1b0a7d2a     	mul	w10, w9, w10
     fb0: 1100014a     	add	w10, w10, #0x0
     fb4: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     fb8: bd4067e0     	ldr	s0, [sp, #0x64]
     fbc: f940abe8     	ldr	x8, [sp, #0x150]
     fc0: b9414fea     	ldr	w10, [sp, #0x14c]
     fc4: 1b0a7d2a     	mul	w10, w9, w10
     fc8: 1100054a     	add	w10, w10, #0x1
     fcc: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     fd0: bd4063e0     	ldr	s0, [sp, #0x60]
     fd4: f940abe8     	ldr	x8, [sp, #0x150]
     fd8: b9414fea     	ldr	w10, [sp, #0x14c]
     fdc: 1b0a7d2a     	mul	w10, w9, w10
     fe0: 1100094a     	add	w10, w10, #0x2
     fe4: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     fe8: bd405fe0     	ldr	s0, [sp, #0x5c]
     fec: f940abe8     	ldr	x8, [sp, #0x150]
     ff0: b9414fea     	ldr	w10, [sp, #0x14c]
     ff4: 1b0a7d2a     	mul	w10, w9, w10
     ff8: 11000d4a     	add	w10, w10, #0x3
     ffc: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1000: bd405be0     	ldr	s0, [sp, #0x58]
    1004: f940abe8     	ldr	x8, [sp, #0x150]
    1008: b9414fea     	ldr	w10, [sp, #0x14c]
    100c: 1b0a7d2a     	mul	w10, w9, w10
    1010: 1100114a     	add	w10, w10, #0x4
    1014: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1018: bd4057e0     	ldr	s0, [sp, #0x54]
    101c: f940abe8     	ldr	x8, [sp, #0x150]
    1020: b9414fea     	ldr	w10, [sp, #0x14c]
    1024: 1b0a7d2a     	mul	w10, w9, w10
    1028: 1100154a     	add	w10, w10, #0x5
    102c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1030: bd4053e0     	ldr	s0, [sp, #0x50]
    1034: f940abe8     	ldr	x8, [sp, #0x150]
    1038: b9414fea     	ldr	w10, [sp, #0x14c]
    103c: 1b0a7d2a     	mul	w10, w9, w10
    1040: 1100194a     	add	w10, w10, #0x6
    1044: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1048: bd404fe0     	ldr	s0, [sp, #0x4c]
    104c: f940abe8     	ldr	x8, [sp, #0x150]
    1050: b9414fea     	ldr	w10, [sp, #0x14c]
    1054: 1b0a7d29     	mul	w9, w9, w10
    1058: 11001d29     	add	w9, w9, #0x7
    105c: bc29d900     	str	s0, [x8, w9, sxtw #2]
    1060: f940c3fd     	ldr	x29, [sp, #0x180]
    1064: 910643ff     	add	sp, sp, #0x190
    1068: d65f03c0     	ret
