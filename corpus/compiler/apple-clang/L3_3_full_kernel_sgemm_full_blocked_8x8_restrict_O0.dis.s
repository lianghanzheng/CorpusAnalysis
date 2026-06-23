
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_restrict>:
       0: d10143ff     	sub	sp, sp, #0x50
       4: a9047bfd     	stp	x29, x30, [sp, #0x40]
       8: 910103fd     	add	x29, sp, #0x40
       c: b81fc3a0     	stur	w0, [x29, #-0x4]
      10: b81f83a1     	stur	w1, [x29, #-0x8]
      14: b81f43a2     	stur	w2, [x29, #-0xc]
      18: f81e83a3     	stur	x3, [x29, #-0x18]
      1c: f90013e4     	str	x4, [sp, #0x20]
      20: f9000fe5     	str	x5, [sp, #0x18]
      24: b90017ff     	str	wzr, [sp, #0x14]
      28: 14000001     	b	0x2c <sgemm_full_blocked_8x8_restrict+0x2c>
      2c: b94017e8     	ldr	w8, [sp, #0x14]
      30: b85fc3a9     	ldur	w9, [x29, #-0x4]
      34: 6b090108     	subs	w8, w8, w9
      38: 54000a0a     	b.ge	0x178 <sgemm_full_blocked_8x8_restrict+0x178>
      3c: 14000001     	b	0x40 <sgemm_full_blocked_8x8_restrict+0x40>
      40: b85fc3a8     	ldur	w8, [x29, #-0x4]
      44: b94017e9     	ldr	w9, [sp, #0x14]
      48: 6b090108     	subs	w8, w8, w9
      4c: 71002108     	subs	w8, w8, #0x8
      50: 540000ea     	b.ge	0x6c <sgemm_full_blocked_8x8_restrict+0x6c>
      54: 14000001     	b	0x58 <sgemm_full_blocked_8x8_restrict+0x58>
      58: b85fc3a8     	ldur	w8, [x29, #-0x4]
      5c: b94017e9     	ldr	w9, [sp, #0x14]
      60: 6b090108     	subs	w8, w8, w9
      64: b90007e8     	str	w8, [sp, #0x4]
      68: 14000004     	b	0x78 <sgemm_full_blocked_8x8_restrict+0x78>
      6c: 52800108     	mov	w8, #0x8                // =8
      70: b90007e8     	str	w8, [sp, #0x4]
      74: 14000001     	b	0x78 <sgemm_full_blocked_8x8_restrict+0x78>
      78: b94007e8     	ldr	w8, [sp, #0x4]
      7c: b90013e8     	str	w8, [sp, #0x10]
      80: b9000fff     	str	wzr, [sp, #0xc]
      84: 14000001     	b	0x88 <sgemm_full_blocked_8x8_restrict+0x88>
      88: b9400fe8     	ldr	w8, [sp, #0xc]
      8c: b85f83a9     	ldur	w9, [x29, #-0x8]
      90: 6b090108     	subs	w8, w8, w9
      94: 5400068a     	b.ge	0x164 <sgemm_full_blocked_8x8_restrict+0x164>
      98: 14000001     	b	0x9c <sgemm_full_blocked_8x8_restrict+0x9c>
      9c: b85f83a8     	ldur	w8, [x29, #-0x8]
      a0: b9400fe9     	ldr	w9, [sp, #0xc]
      a4: 6b090108     	subs	w8, w8, w9
      a8: 71002108     	subs	w8, w8, #0x8
      ac: 540000ea     	b.ge	0xc8 <sgemm_full_blocked_8x8_restrict+0xc8>
      b0: 14000001     	b	0xb4 <sgemm_full_blocked_8x8_restrict+0xb4>
      b4: b85f83a8     	ldur	w8, [x29, #-0x8]
      b8: b9400fe9     	ldr	w9, [sp, #0xc]
      bc: 6b090108     	subs	w8, w8, w9
      c0: b90003e8     	str	w8, [sp]
      c4: 14000004     	b	0xd4 <sgemm_full_blocked_8x8_restrict+0xd4>
      c8: 52800108     	mov	w8, #0x8                // =8
      cc: b90003e8     	str	w8, [sp]
      d0: 14000001     	b	0xd4 <sgemm_full_blocked_8x8_restrict+0xd4>
      d4: b94003e8     	ldr	w8, [sp]
      d8: b9000be8     	str	w8, [sp, #0x8]
      dc: b94013e8     	ldr	w8, [sp, #0x10]
      e0: 71002108     	subs	w8, w8, #0x8
      e4: 54000361     	b.ne	0x150 <sgemm_full_blocked_8x8_restrict+0x150>
      e8: 14000001     	b	0xec <sgemm_full_blocked_8x8_restrict+0xec>
      ec: b9400be8     	ldr	w8, [sp, #0x8]
      f0: 71002108     	subs	w8, w8, #0x8
      f4: 540002e1     	b.ne	0x150 <sgemm_full_blocked_8x8_restrict+0x150>
      f8: 14000001     	b	0xfc <sgemm_full_blocked_8x8_restrict+0xfc>
      fc: b85f43a0     	ldur	w0, [x29, #-0xc]
     100: f85e83a8     	ldur	x8, [x29, #-0x18]
     104: b94017e9     	ldr	w9, [sp, #0x14]
     108: b85f43aa     	ldur	w10, [x29, #-0xc]
     10c: 1b0a7d29     	mul	w9, w9, w10
     110: 8b29c901     	add	x1, x8, w9, sxtw #2
     114: b85f43a2     	ldur	w2, [x29, #-0xc]
     118: f94013e8     	ldr	x8, [sp, #0x20]
     11c: b9800fe9     	ldrsw	x9, [sp, #0xc]
     120: 8b090903     	add	x3, x8, x9, lsl #2
     124: b85f83a4     	ldur	w4, [x29, #-0x8]
     128: f9400fe8     	ldr	x8, [sp, #0x18]
     12c: b94017e9     	ldr	w9, [sp, #0x14]
     130: b85f83aa     	ldur	w10, [x29, #-0x8]
     134: 1b0a7d29     	mul	w9, w9, w10
     138: b9400fea     	ldr	w10, [sp, #0xc]
     13c: 0b0a0129     	add	w9, w9, w10
     140: 8b29c905     	add	x5, x8, w9, sxtw #2
     144: b85f83a6     	ldur	w6, [x29, #-0x8]
     148: 9400000f     	bl	0x184 <sgemm_micro_8x8_varK>
     14c: 14000001     	b	0x150 <sgemm_full_blocked_8x8_restrict+0x150>
     150: 14000001     	b	0x154 <sgemm_full_blocked_8x8_restrict+0x154>
     154: b9400fe8     	ldr	w8, [sp, #0xc]
     158: 11002108     	add	w8, w8, #0x8
     15c: b9000fe8     	str	w8, [sp, #0xc]
     160: 17ffffca     	b	0x88 <sgemm_full_blocked_8x8_restrict+0x88>
     164: 14000001     	b	0x168 <sgemm_full_blocked_8x8_restrict+0x168>
     168: b94017e8     	ldr	w8, [sp, #0x14]
     16c: 11002108     	add	w8, w8, #0x8
     170: b90017e8     	str	w8, [sp, #0x14]
     174: 17ffffae     	b	0x2c <sgemm_full_blocked_8x8_restrict+0x2c>
     178: a9447bfd     	ldp	x29, x30, [sp, #0x40]
     17c: 910143ff     	add	sp, sp, #0x50
     180: d65f03c0     	ret

0000000000000184 <sgemm_micro_8x8_varK>:
     184: d10643ff     	sub	sp, sp, #0x190
     188: f900c3fd     	str	x29, [sp, #0x180]
     18c: b9017fe0     	str	w0, [sp, #0x17c]
     190: f900bbe1     	str	x1, [sp, #0x170]
     194: b9016fe2     	str	w2, [sp, #0x16c]
     198: f900b3e3     	str	x3, [sp, #0x160]
     19c: b9015fe4     	str	w4, [sp, #0x15c]
     1a0: f900abe5     	str	x5, [sp, #0x150]
     1a4: b9014fe6     	str	w6, [sp, #0x14c]
     1a8: 2f00e400     	movi	d0, #0000000000000000
     1ac: bd0007e0     	str	s0, [sp, #0x4]
     1b0: bd014be0     	str	s0, [sp, #0x148]
     1b4: bd0147e0     	str	s0, [sp, #0x144]
     1b8: bd0143e0     	str	s0, [sp, #0x140]
     1bc: bd013fe0     	str	s0, [sp, #0x13c]
     1c0: bd013be0     	str	s0, [sp, #0x138]
     1c4: bd0137e0     	str	s0, [sp, #0x134]
     1c8: bd0133e0     	str	s0, [sp, #0x130]
     1cc: bd012fe0     	str	s0, [sp, #0x12c]
     1d0: bd012be0     	str	s0, [sp, #0x128]
     1d4: bd0127e0     	str	s0, [sp, #0x124]
     1d8: bd0123e0     	str	s0, [sp, #0x120]
     1dc: bd011fe0     	str	s0, [sp, #0x11c]
     1e0: bd011be0     	str	s0, [sp, #0x118]
     1e4: bd0117e0     	str	s0, [sp, #0x114]
     1e8: bd0113e0     	str	s0, [sp, #0x110]
     1ec: bd010fe0     	str	s0, [sp, #0x10c]
     1f0: bd010be0     	str	s0, [sp, #0x108]
     1f4: bd0107e0     	str	s0, [sp, #0x104]
     1f8: bd0103e0     	str	s0, [sp, #0x100]
     1fc: bd00ffe0     	str	s0, [sp, #0xfc]
     200: bd00fbe0     	str	s0, [sp, #0xf8]
     204: bd00f7e0     	str	s0, [sp, #0xf4]
     208: bd00f3e0     	str	s0, [sp, #0xf0]
     20c: bd00efe0     	str	s0, [sp, #0xec]
     210: bd00ebe0     	str	s0, [sp, #0xe8]
     214: bd00e7e0     	str	s0, [sp, #0xe4]
     218: bd00e3e0     	str	s0, [sp, #0xe0]
     21c: bd00dfe0     	str	s0, [sp, #0xdc]
     220: bd00dbe0     	str	s0, [sp, #0xd8]
     224: bd00d7e0     	str	s0, [sp, #0xd4]
     228: bd00d3e0     	str	s0, [sp, #0xd0]
     22c: bd00cfe0     	str	s0, [sp, #0xcc]
     230: bd00cbe0     	str	s0, [sp, #0xc8]
     234: bd00c7e0     	str	s0, [sp, #0xc4]
     238: bd00c3e0     	str	s0, [sp, #0xc0]
     23c: bd00bfe0     	str	s0, [sp, #0xbc]
     240: bd00bbe0     	str	s0, [sp, #0xb8]
     244: bd00b7e0     	str	s0, [sp, #0xb4]
     248: bd00b3e0     	str	s0, [sp, #0xb0]
     24c: bd00afe0     	str	s0, [sp, #0xac]
     250: bd00abe0     	str	s0, [sp, #0xa8]
     254: bd00a7e0     	str	s0, [sp, #0xa4]
     258: bd00a3e0     	str	s0, [sp, #0xa0]
     25c: bd009fe0     	str	s0, [sp, #0x9c]
     260: bd009be0     	str	s0, [sp, #0x98]
     264: bd0097e0     	str	s0, [sp, #0x94]
     268: bd0093e0     	str	s0, [sp, #0x90]
     26c: bd008fe0     	str	s0, [sp, #0x8c]
     270: bd008be0     	str	s0, [sp, #0x88]
     274: bd0087e0     	str	s0, [sp, #0x84]
     278: bd0083e0     	str	s0, [sp, #0x80]
     27c: bd007fe0     	str	s0, [sp, #0x7c]
     280: bd007be0     	str	s0, [sp, #0x78]
     284: bd0077e0     	str	s0, [sp, #0x74]
     288: bd0073e0     	str	s0, [sp, #0x70]
     28c: bd006fe0     	str	s0, [sp, #0x6c]
     290: bd006be0     	str	s0, [sp, #0x68]
     294: bd0067e0     	str	s0, [sp, #0x64]
     298: bd0063e0     	str	s0, [sp, #0x60]
     29c: bd005fe0     	str	s0, [sp, #0x5c]
     2a0: bd005be0     	str	s0, [sp, #0x58]
     2a4: bd0057e0     	str	s0, [sp, #0x54]
     2a8: bd0053e0     	str	s0, [sp, #0x50]
     2ac: bd004fe0     	str	s0, [sp, #0x4c]
     2b0: b9004bff     	str	wzr, [sp, #0x48]
     2b4: 14000001     	b	0x2b8 <sgemm_micro_8x8_varK+0x134>
     2b8: b9404be8     	ldr	w8, [sp, #0x48]
     2bc: b9417fe9     	ldr	w9, [sp, #0x17c]
     2c0: 6b090108     	subs	w8, w8, w9
     2c4: 540037ea     	b.ge	0x9c0 <sgemm_micro_8x8_varK+0x83c>
     2c8: 14000001     	b	0x2cc <sgemm_micro_8x8_varK+0x148>
     2cc: f940bbe8     	ldr	x8, [sp, #0x170]
     2d0: b9416fea     	ldr	w10, [sp, #0x16c]
     2d4: 2a1f03e9     	mov	w9, wzr
     2d8: 1b0a7d29     	mul	w9, w9, w10
     2dc: b9404bea     	ldr	w10, [sp, #0x48]
     2e0: 0b0a0129     	add	w9, w9, w10
     2e4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     2e8: bd0047e0     	str	s0, [sp, #0x44]
     2ec: f940bbe8     	ldr	x8, [sp, #0x170]
     2f0: b9416fea     	ldr	w10, [sp, #0x16c]
     2f4: 52800029     	mov	w9, #0x1                // =1
     2f8: 1b0a7d29     	mul	w9, w9, w10
     2fc: b9404bea     	ldr	w10, [sp, #0x48]
     300: 0b0a0129     	add	w9, w9, w10
     304: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     308: bd0043e0     	str	s0, [sp, #0x40]
     30c: f940bbe8     	ldr	x8, [sp, #0x170]
     310: b9416fea     	ldr	w10, [sp, #0x16c]
     314: 52800049     	mov	w9, #0x2                // =2
     318: 1b0a7d29     	mul	w9, w9, w10
     31c: b9404bea     	ldr	w10, [sp, #0x48]
     320: 0b0a0129     	add	w9, w9, w10
     324: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     328: bd003fe0     	str	s0, [sp, #0x3c]
     32c: f940bbe8     	ldr	x8, [sp, #0x170]
     330: b9416fea     	ldr	w10, [sp, #0x16c]
     334: 52800069     	mov	w9, #0x3                // =3
     338: 1b0a7d29     	mul	w9, w9, w10
     33c: b9404bea     	ldr	w10, [sp, #0x48]
     340: 0b0a0129     	add	w9, w9, w10
     344: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     348: bd003be0     	str	s0, [sp, #0x38]
     34c: f940bbe8     	ldr	x8, [sp, #0x170]
     350: b9416fea     	ldr	w10, [sp, #0x16c]
     354: 52800089     	mov	w9, #0x4                // =4
     358: 1b0a7d29     	mul	w9, w9, w10
     35c: b9404bea     	ldr	w10, [sp, #0x48]
     360: 0b0a0129     	add	w9, w9, w10
     364: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     368: bd0037e0     	str	s0, [sp, #0x34]
     36c: f940bbe8     	ldr	x8, [sp, #0x170]
     370: b9416fea     	ldr	w10, [sp, #0x16c]
     374: 528000a9     	mov	w9, #0x5                // =5
     378: 1b0a7d29     	mul	w9, w9, w10
     37c: b9404bea     	ldr	w10, [sp, #0x48]
     380: 0b0a0129     	add	w9, w9, w10
     384: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     388: bd0033e0     	str	s0, [sp, #0x30]
     38c: f940bbe8     	ldr	x8, [sp, #0x170]
     390: b9416fea     	ldr	w10, [sp, #0x16c]
     394: 528000c9     	mov	w9, #0x6                // =6
     398: 1b0a7d29     	mul	w9, w9, w10
     39c: b9404bea     	ldr	w10, [sp, #0x48]
     3a0: 0b0a0129     	add	w9, w9, w10
     3a4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3a8: bd002fe0     	str	s0, [sp, #0x2c]
     3ac: f940bbe8     	ldr	x8, [sp, #0x170]
     3b0: b9416fea     	ldr	w10, [sp, #0x16c]
     3b4: 528000e9     	mov	w9, #0x7                // =7
     3b8: 1b0a7d29     	mul	w9, w9, w10
     3bc: b9404bea     	ldr	w10, [sp, #0x48]
     3c0: 0b0a0129     	add	w9, w9, w10
     3c4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3c8: bd002be0     	str	s0, [sp, #0x28]
     3cc: f940b3e8     	ldr	x8, [sp, #0x160]
     3d0: b9404be9     	ldr	w9, [sp, #0x48]
     3d4: b9415fea     	ldr	w10, [sp, #0x15c]
     3d8: 1b0a7d29     	mul	w9, w9, w10
     3dc: 11000129     	add	w9, w9, #0x0
     3e0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3e4: bd0027e0     	str	s0, [sp, #0x24]
     3e8: f940b3e8     	ldr	x8, [sp, #0x160]
     3ec: b9404be9     	ldr	w9, [sp, #0x48]
     3f0: b9415fea     	ldr	w10, [sp, #0x15c]
     3f4: 1b0a7d29     	mul	w9, w9, w10
     3f8: 11000529     	add	w9, w9, #0x1
     3fc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     400: bd0023e0     	str	s0, [sp, #0x20]
     404: f940b3e8     	ldr	x8, [sp, #0x160]
     408: b9404be9     	ldr	w9, [sp, #0x48]
     40c: b9415fea     	ldr	w10, [sp, #0x15c]
     410: 1b0a7d29     	mul	w9, w9, w10
     414: 11000929     	add	w9, w9, #0x2
     418: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     41c: bd001fe0     	str	s0, [sp, #0x1c]
     420: f940b3e8     	ldr	x8, [sp, #0x160]
     424: b9404be9     	ldr	w9, [sp, #0x48]
     428: b9415fea     	ldr	w10, [sp, #0x15c]
     42c: 1b0a7d29     	mul	w9, w9, w10
     430: 11000d29     	add	w9, w9, #0x3
     434: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     438: bd001be0     	str	s0, [sp, #0x18]
     43c: f940b3e8     	ldr	x8, [sp, #0x160]
     440: b9404be9     	ldr	w9, [sp, #0x48]
     444: b9415fea     	ldr	w10, [sp, #0x15c]
     448: 1b0a7d29     	mul	w9, w9, w10
     44c: 11001129     	add	w9, w9, #0x4
     450: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     454: bd0017e0     	str	s0, [sp, #0x14]
     458: f940b3e8     	ldr	x8, [sp, #0x160]
     45c: b9404be9     	ldr	w9, [sp, #0x48]
     460: b9415fea     	ldr	w10, [sp, #0x15c]
     464: 1b0a7d29     	mul	w9, w9, w10
     468: 11001529     	add	w9, w9, #0x5
     46c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     470: bd0013e0     	str	s0, [sp, #0x10]
     474: f940b3e8     	ldr	x8, [sp, #0x160]
     478: b9404be9     	ldr	w9, [sp, #0x48]
     47c: b9415fea     	ldr	w10, [sp, #0x15c]
     480: 1b0a7d29     	mul	w9, w9, w10
     484: 11001929     	add	w9, w9, #0x6
     488: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     48c: bd000fe0     	str	s0, [sp, #0xc]
     490: f940b3e8     	ldr	x8, [sp, #0x160]
     494: b9404be9     	ldr	w9, [sp, #0x48]
     498: b9415fea     	ldr	w10, [sp, #0x15c]
     49c: 1b0a7d29     	mul	w9, w9, w10
     4a0: 11001d29     	add	w9, w9, #0x7
     4a4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4a8: bd000be0     	str	s0, [sp, #0x8]
     4ac: bd4047e0     	ldr	s0, [sp, #0x44]
     4b0: bd4027e1     	ldr	s1, [sp, #0x24]
     4b4: bd414be2     	ldr	s2, [sp, #0x148]
     4b8: 1f010800     	fmadd	s0, s0, s1, s2
     4bc: bd014be0     	str	s0, [sp, #0x148]
     4c0: bd4047e0     	ldr	s0, [sp, #0x44]
     4c4: bd4023e1     	ldr	s1, [sp, #0x20]
     4c8: bd4147e2     	ldr	s2, [sp, #0x144]
     4cc: 1f010800     	fmadd	s0, s0, s1, s2
     4d0: bd0147e0     	str	s0, [sp, #0x144]
     4d4: bd4047e0     	ldr	s0, [sp, #0x44]
     4d8: bd401fe1     	ldr	s1, [sp, #0x1c]
     4dc: bd4143e2     	ldr	s2, [sp, #0x140]
     4e0: 1f010800     	fmadd	s0, s0, s1, s2
     4e4: bd0143e0     	str	s0, [sp, #0x140]
     4e8: bd4047e0     	ldr	s0, [sp, #0x44]
     4ec: bd401be1     	ldr	s1, [sp, #0x18]
     4f0: bd413fe2     	ldr	s2, [sp, #0x13c]
     4f4: 1f010800     	fmadd	s0, s0, s1, s2
     4f8: bd013fe0     	str	s0, [sp, #0x13c]
     4fc: bd4047e0     	ldr	s0, [sp, #0x44]
     500: bd4017e1     	ldr	s1, [sp, #0x14]
     504: bd413be2     	ldr	s2, [sp, #0x138]
     508: 1f010800     	fmadd	s0, s0, s1, s2
     50c: bd013be0     	str	s0, [sp, #0x138]
     510: bd4047e0     	ldr	s0, [sp, #0x44]
     514: bd4013e1     	ldr	s1, [sp, #0x10]
     518: bd4137e2     	ldr	s2, [sp, #0x134]
     51c: 1f010800     	fmadd	s0, s0, s1, s2
     520: bd0137e0     	str	s0, [sp, #0x134]
     524: bd4047e0     	ldr	s0, [sp, #0x44]
     528: bd400fe1     	ldr	s1, [sp, #0xc]
     52c: bd4133e2     	ldr	s2, [sp, #0x130]
     530: 1f010800     	fmadd	s0, s0, s1, s2
     534: bd0133e0     	str	s0, [sp, #0x130]
     538: bd4047e0     	ldr	s0, [sp, #0x44]
     53c: bd400be1     	ldr	s1, [sp, #0x8]
     540: bd412fe2     	ldr	s2, [sp, #0x12c]
     544: 1f010800     	fmadd	s0, s0, s1, s2
     548: bd012fe0     	str	s0, [sp, #0x12c]
     54c: bd4043e0     	ldr	s0, [sp, #0x40]
     550: bd4027e1     	ldr	s1, [sp, #0x24]
     554: bd412be2     	ldr	s2, [sp, #0x128]
     558: 1f010800     	fmadd	s0, s0, s1, s2
     55c: bd012be0     	str	s0, [sp, #0x128]
     560: bd4043e0     	ldr	s0, [sp, #0x40]
     564: bd4023e1     	ldr	s1, [sp, #0x20]
     568: bd4127e2     	ldr	s2, [sp, #0x124]
     56c: 1f010800     	fmadd	s0, s0, s1, s2
     570: bd0127e0     	str	s0, [sp, #0x124]
     574: bd4043e0     	ldr	s0, [sp, #0x40]
     578: bd401fe1     	ldr	s1, [sp, #0x1c]
     57c: bd4123e2     	ldr	s2, [sp, #0x120]
     580: 1f010800     	fmadd	s0, s0, s1, s2
     584: bd0123e0     	str	s0, [sp, #0x120]
     588: bd4043e0     	ldr	s0, [sp, #0x40]
     58c: bd401be1     	ldr	s1, [sp, #0x18]
     590: bd411fe2     	ldr	s2, [sp, #0x11c]
     594: 1f010800     	fmadd	s0, s0, s1, s2
     598: bd011fe0     	str	s0, [sp, #0x11c]
     59c: bd4043e0     	ldr	s0, [sp, #0x40]
     5a0: bd4017e1     	ldr	s1, [sp, #0x14]
     5a4: bd411be2     	ldr	s2, [sp, #0x118]
     5a8: 1f010800     	fmadd	s0, s0, s1, s2
     5ac: bd011be0     	str	s0, [sp, #0x118]
     5b0: bd4043e0     	ldr	s0, [sp, #0x40]
     5b4: bd4013e1     	ldr	s1, [sp, #0x10]
     5b8: bd4117e2     	ldr	s2, [sp, #0x114]
     5bc: 1f010800     	fmadd	s0, s0, s1, s2
     5c0: bd0117e0     	str	s0, [sp, #0x114]
     5c4: bd4043e0     	ldr	s0, [sp, #0x40]
     5c8: bd400fe1     	ldr	s1, [sp, #0xc]
     5cc: bd4113e2     	ldr	s2, [sp, #0x110]
     5d0: 1f010800     	fmadd	s0, s0, s1, s2
     5d4: bd0113e0     	str	s0, [sp, #0x110]
     5d8: bd4043e0     	ldr	s0, [sp, #0x40]
     5dc: bd400be1     	ldr	s1, [sp, #0x8]
     5e0: bd410fe2     	ldr	s2, [sp, #0x10c]
     5e4: 1f010800     	fmadd	s0, s0, s1, s2
     5e8: bd010fe0     	str	s0, [sp, #0x10c]
     5ec: bd403fe0     	ldr	s0, [sp, #0x3c]
     5f0: bd4027e1     	ldr	s1, [sp, #0x24]
     5f4: bd410be2     	ldr	s2, [sp, #0x108]
     5f8: 1f010800     	fmadd	s0, s0, s1, s2
     5fc: bd010be0     	str	s0, [sp, #0x108]
     600: bd403fe0     	ldr	s0, [sp, #0x3c]
     604: bd4023e1     	ldr	s1, [sp, #0x20]
     608: bd4107e2     	ldr	s2, [sp, #0x104]
     60c: 1f010800     	fmadd	s0, s0, s1, s2
     610: bd0107e0     	str	s0, [sp, #0x104]
     614: bd403fe0     	ldr	s0, [sp, #0x3c]
     618: bd401fe1     	ldr	s1, [sp, #0x1c]
     61c: bd4103e2     	ldr	s2, [sp, #0x100]
     620: 1f010800     	fmadd	s0, s0, s1, s2
     624: bd0103e0     	str	s0, [sp, #0x100]
     628: bd403fe0     	ldr	s0, [sp, #0x3c]
     62c: bd401be1     	ldr	s1, [sp, #0x18]
     630: bd40ffe2     	ldr	s2, [sp, #0xfc]
     634: 1f010800     	fmadd	s0, s0, s1, s2
     638: bd00ffe0     	str	s0, [sp, #0xfc]
     63c: bd403fe0     	ldr	s0, [sp, #0x3c]
     640: bd4017e1     	ldr	s1, [sp, #0x14]
     644: bd40fbe2     	ldr	s2, [sp, #0xf8]
     648: 1f010800     	fmadd	s0, s0, s1, s2
     64c: bd00fbe0     	str	s0, [sp, #0xf8]
     650: bd403fe0     	ldr	s0, [sp, #0x3c]
     654: bd4013e1     	ldr	s1, [sp, #0x10]
     658: bd40f7e2     	ldr	s2, [sp, #0xf4]
     65c: 1f010800     	fmadd	s0, s0, s1, s2
     660: bd00f7e0     	str	s0, [sp, #0xf4]
     664: bd403fe0     	ldr	s0, [sp, #0x3c]
     668: bd400fe1     	ldr	s1, [sp, #0xc]
     66c: bd40f3e2     	ldr	s2, [sp, #0xf0]
     670: 1f010800     	fmadd	s0, s0, s1, s2
     674: bd00f3e0     	str	s0, [sp, #0xf0]
     678: bd403fe0     	ldr	s0, [sp, #0x3c]
     67c: bd400be1     	ldr	s1, [sp, #0x8]
     680: bd40efe2     	ldr	s2, [sp, #0xec]
     684: 1f010800     	fmadd	s0, s0, s1, s2
     688: bd00efe0     	str	s0, [sp, #0xec]
     68c: bd403be0     	ldr	s0, [sp, #0x38]
     690: bd4027e1     	ldr	s1, [sp, #0x24]
     694: bd40ebe2     	ldr	s2, [sp, #0xe8]
     698: 1f010800     	fmadd	s0, s0, s1, s2
     69c: bd00ebe0     	str	s0, [sp, #0xe8]
     6a0: bd403be0     	ldr	s0, [sp, #0x38]
     6a4: bd4023e1     	ldr	s1, [sp, #0x20]
     6a8: bd40e7e2     	ldr	s2, [sp, #0xe4]
     6ac: 1f010800     	fmadd	s0, s0, s1, s2
     6b0: bd00e7e0     	str	s0, [sp, #0xe4]
     6b4: bd403be0     	ldr	s0, [sp, #0x38]
     6b8: bd401fe1     	ldr	s1, [sp, #0x1c]
     6bc: bd40e3e2     	ldr	s2, [sp, #0xe0]
     6c0: 1f010800     	fmadd	s0, s0, s1, s2
     6c4: bd00e3e0     	str	s0, [sp, #0xe0]
     6c8: bd403be0     	ldr	s0, [sp, #0x38]
     6cc: bd401be1     	ldr	s1, [sp, #0x18]
     6d0: bd40dfe2     	ldr	s2, [sp, #0xdc]
     6d4: 1f010800     	fmadd	s0, s0, s1, s2
     6d8: bd00dfe0     	str	s0, [sp, #0xdc]
     6dc: bd403be0     	ldr	s0, [sp, #0x38]
     6e0: bd4017e1     	ldr	s1, [sp, #0x14]
     6e4: bd40dbe2     	ldr	s2, [sp, #0xd8]
     6e8: 1f010800     	fmadd	s0, s0, s1, s2
     6ec: bd00dbe0     	str	s0, [sp, #0xd8]
     6f0: bd403be0     	ldr	s0, [sp, #0x38]
     6f4: bd4013e1     	ldr	s1, [sp, #0x10]
     6f8: bd40d7e2     	ldr	s2, [sp, #0xd4]
     6fc: 1f010800     	fmadd	s0, s0, s1, s2
     700: bd00d7e0     	str	s0, [sp, #0xd4]
     704: bd403be0     	ldr	s0, [sp, #0x38]
     708: bd400fe1     	ldr	s1, [sp, #0xc]
     70c: bd40d3e2     	ldr	s2, [sp, #0xd0]
     710: 1f010800     	fmadd	s0, s0, s1, s2
     714: bd00d3e0     	str	s0, [sp, #0xd0]
     718: bd403be0     	ldr	s0, [sp, #0x38]
     71c: bd400be1     	ldr	s1, [sp, #0x8]
     720: bd40cfe2     	ldr	s2, [sp, #0xcc]
     724: 1f010800     	fmadd	s0, s0, s1, s2
     728: bd00cfe0     	str	s0, [sp, #0xcc]
     72c: bd4037e0     	ldr	s0, [sp, #0x34]
     730: bd4027e1     	ldr	s1, [sp, #0x24]
     734: bd40cbe2     	ldr	s2, [sp, #0xc8]
     738: 1f010800     	fmadd	s0, s0, s1, s2
     73c: bd00cbe0     	str	s0, [sp, #0xc8]
     740: bd4037e0     	ldr	s0, [sp, #0x34]
     744: bd4023e1     	ldr	s1, [sp, #0x20]
     748: bd40c7e2     	ldr	s2, [sp, #0xc4]
     74c: 1f010800     	fmadd	s0, s0, s1, s2
     750: bd00c7e0     	str	s0, [sp, #0xc4]
     754: bd4037e0     	ldr	s0, [sp, #0x34]
     758: bd401fe1     	ldr	s1, [sp, #0x1c]
     75c: bd40c3e2     	ldr	s2, [sp, #0xc0]
     760: 1f010800     	fmadd	s0, s0, s1, s2
     764: bd00c3e0     	str	s0, [sp, #0xc0]
     768: bd4037e0     	ldr	s0, [sp, #0x34]
     76c: bd401be1     	ldr	s1, [sp, #0x18]
     770: bd40bfe2     	ldr	s2, [sp, #0xbc]
     774: 1f010800     	fmadd	s0, s0, s1, s2
     778: bd00bfe0     	str	s0, [sp, #0xbc]
     77c: bd4037e0     	ldr	s0, [sp, #0x34]
     780: bd4017e1     	ldr	s1, [sp, #0x14]
     784: bd40bbe2     	ldr	s2, [sp, #0xb8]
     788: 1f010800     	fmadd	s0, s0, s1, s2
     78c: bd00bbe0     	str	s0, [sp, #0xb8]
     790: bd4037e0     	ldr	s0, [sp, #0x34]
     794: bd4013e1     	ldr	s1, [sp, #0x10]
     798: bd40b7e2     	ldr	s2, [sp, #0xb4]
     79c: 1f010800     	fmadd	s0, s0, s1, s2
     7a0: bd00b7e0     	str	s0, [sp, #0xb4]
     7a4: bd4037e0     	ldr	s0, [sp, #0x34]
     7a8: bd400fe1     	ldr	s1, [sp, #0xc]
     7ac: bd40b3e2     	ldr	s2, [sp, #0xb0]
     7b0: 1f010800     	fmadd	s0, s0, s1, s2
     7b4: bd00b3e0     	str	s0, [sp, #0xb0]
     7b8: bd4037e0     	ldr	s0, [sp, #0x34]
     7bc: bd400be1     	ldr	s1, [sp, #0x8]
     7c0: bd40afe2     	ldr	s2, [sp, #0xac]
     7c4: 1f010800     	fmadd	s0, s0, s1, s2
     7c8: bd00afe0     	str	s0, [sp, #0xac]
     7cc: bd4033e0     	ldr	s0, [sp, #0x30]
     7d0: bd4027e1     	ldr	s1, [sp, #0x24]
     7d4: bd40abe2     	ldr	s2, [sp, #0xa8]
     7d8: 1f010800     	fmadd	s0, s0, s1, s2
     7dc: bd00abe0     	str	s0, [sp, #0xa8]
     7e0: bd4033e0     	ldr	s0, [sp, #0x30]
     7e4: bd4023e1     	ldr	s1, [sp, #0x20]
     7e8: bd40a7e2     	ldr	s2, [sp, #0xa4]
     7ec: 1f010800     	fmadd	s0, s0, s1, s2
     7f0: bd00a7e0     	str	s0, [sp, #0xa4]
     7f4: bd4033e0     	ldr	s0, [sp, #0x30]
     7f8: bd401fe1     	ldr	s1, [sp, #0x1c]
     7fc: bd40a3e2     	ldr	s2, [sp, #0xa0]
     800: 1f010800     	fmadd	s0, s0, s1, s2
     804: bd00a3e0     	str	s0, [sp, #0xa0]
     808: bd4033e0     	ldr	s0, [sp, #0x30]
     80c: bd401be1     	ldr	s1, [sp, #0x18]
     810: bd409fe2     	ldr	s2, [sp, #0x9c]
     814: 1f010800     	fmadd	s0, s0, s1, s2
     818: bd009fe0     	str	s0, [sp, #0x9c]
     81c: bd4033e0     	ldr	s0, [sp, #0x30]
     820: bd4017e1     	ldr	s1, [sp, #0x14]
     824: bd409be2     	ldr	s2, [sp, #0x98]
     828: 1f010800     	fmadd	s0, s0, s1, s2
     82c: bd009be0     	str	s0, [sp, #0x98]
     830: bd4033e0     	ldr	s0, [sp, #0x30]
     834: bd4013e1     	ldr	s1, [sp, #0x10]
     838: bd4097e2     	ldr	s2, [sp, #0x94]
     83c: 1f010800     	fmadd	s0, s0, s1, s2
     840: bd0097e0     	str	s0, [sp, #0x94]
     844: bd4033e0     	ldr	s0, [sp, #0x30]
     848: bd400fe1     	ldr	s1, [sp, #0xc]
     84c: bd4093e2     	ldr	s2, [sp, #0x90]
     850: 1f010800     	fmadd	s0, s0, s1, s2
     854: bd0093e0     	str	s0, [sp, #0x90]
     858: bd4033e0     	ldr	s0, [sp, #0x30]
     85c: bd400be1     	ldr	s1, [sp, #0x8]
     860: bd408fe2     	ldr	s2, [sp, #0x8c]
     864: 1f010800     	fmadd	s0, s0, s1, s2
     868: bd008fe0     	str	s0, [sp, #0x8c]
     86c: bd402fe0     	ldr	s0, [sp, #0x2c]
     870: bd4027e1     	ldr	s1, [sp, #0x24]
     874: bd408be2     	ldr	s2, [sp, #0x88]
     878: 1f010800     	fmadd	s0, s0, s1, s2
     87c: bd008be0     	str	s0, [sp, #0x88]
     880: bd402fe0     	ldr	s0, [sp, #0x2c]
     884: bd4023e1     	ldr	s1, [sp, #0x20]
     888: bd4087e2     	ldr	s2, [sp, #0x84]
     88c: 1f010800     	fmadd	s0, s0, s1, s2
     890: bd0087e0     	str	s0, [sp, #0x84]
     894: bd402fe0     	ldr	s0, [sp, #0x2c]
     898: bd401fe1     	ldr	s1, [sp, #0x1c]
     89c: bd4083e2     	ldr	s2, [sp, #0x80]
     8a0: 1f010800     	fmadd	s0, s0, s1, s2
     8a4: bd0083e0     	str	s0, [sp, #0x80]
     8a8: bd402fe0     	ldr	s0, [sp, #0x2c]
     8ac: bd401be1     	ldr	s1, [sp, #0x18]
     8b0: bd407fe2     	ldr	s2, [sp, #0x7c]
     8b4: 1f010800     	fmadd	s0, s0, s1, s2
     8b8: bd007fe0     	str	s0, [sp, #0x7c]
     8bc: bd402fe0     	ldr	s0, [sp, #0x2c]
     8c0: bd4017e1     	ldr	s1, [sp, #0x14]
     8c4: bd407be2     	ldr	s2, [sp, #0x78]
     8c8: 1f010800     	fmadd	s0, s0, s1, s2
     8cc: bd007be0     	str	s0, [sp, #0x78]
     8d0: bd402fe0     	ldr	s0, [sp, #0x2c]
     8d4: bd4013e1     	ldr	s1, [sp, #0x10]
     8d8: bd4077e2     	ldr	s2, [sp, #0x74]
     8dc: 1f010800     	fmadd	s0, s0, s1, s2
     8e0: bd0077e0     	str	s0, [sp, #0x74]
     8e4: bd402fe0     	ldr	s0, [sp, #0x2c]
     8e8: bd400fe1     	ldr	s1, [sp, #0xc]
     8ec: bd4073e2     	ldr	s2, [sp, #0x70]
     8f0: 1f010800     	fmadd	s0, s0, s1, s2
     8f4: bd0073e0     	str	s0, [sp, #0x70]
     8f8: bd402fe0     	ldr	s0, [sp, #0x2c]
     8fc: bd400be1     	ldr	s1, [sp, #0x8]
     900: bd406fe2     	ldr	s2, [sp, #0x6c]
     904: 1f010800     	fmadd	s0, s0, s1, s2
     908: bd006fe0     	str	s0, [sp, #0x6c]
     90c: bd402be0     	ldr	s0, [sp, #0x28]
     910: bd4027e1     	ldr	s1, [sp, #0x24]
     914: bd406be2     	ldr	s2, [sp, #0x68]
     918: 1f010800     	fmadd	s0, s0, s1, s2
     91c: bd006be0     	str	s0, [sp, #0x68]
     920: bd402be0     	ldr	s0, [sp, #0x28]
     924: bd4023e1     	ldr	s1, [sp, #0x20]
     928: bd4067e2     	ldr	s2, [sp, #0x64]
     92c: 1f010800     	fmadd	s0, s0, s1, s2
     930: bd0067e0     	str	s0, [sp, #0x64]
     934: bd402be0     	ldr	s0, [sp, #0x28]
     938: bd401fe1     	ldr	s1, [sp, #0x1c]
     93c: bd4063e2     	ldr	s2, [sp, #0x60]
     940: 1f010800     	fmadd	s0, s0, s1, s2
     944: bd0063e0     	str	s0, [sp, #0x60]
     948: bd402be0     	ldr	s0, [sp, #0x28]
     94c: bd401be1     	ldr	s1, [sp, #0x18]
     950: bd405fe2     	ldr	s2, [sp, #0x5c]
     954: 1f010800     	fmadd	s0, s0, s1, s2
     958: bd005fe0     	str	s0, [sp, #0x5c]
     95c: bd402be0     	ldr	s0, [sp, #0x28]
     960: bd4017e1     	ldr	s1, [sp, #0x14]
     964: bd405be2     	ldr	s2, [sp, #0x58]
     968: 1f010800     	fmadd	s0, s0, s1, s2
     96c: bd005be0     	str	s0, [sp, #0x58]
     970: bd402be0     	ldr	s0, [sp, #0x28]
     974: bd4013e1     	ldr	s1, [sp, #0x10]
     978: bd4057e2     	ldr	s2, [sp, #0x54]
     97c: 1f010800     	fmadd	s0, s0, s1, s2
     980: bd0057e0     	str	s0, [sp, #0x54]
     984: bd402be0     	ldr	s0, [sp, #0x28]
     988: bd400fe1     	ldr	s1, [sp, #0xc]
     98c: bd4053e2     	ldr	s2, [sp, #0x50]
     990: 1f010800     	fmadd	s0, s0, s1, s2
     994: bd0053e0     	str	s0, [sp, #0x50]
     998: bd402be0     	ldr	s0, [sp, #0x28]
     99c: bd400be1     	ldr	s1, [sp, #0x8]
     9a0: bd404fe2     	ldr	s2, [sp, #0x4c]
     9a4: 1f010800     	fmadd	s0, s0, s1, s2
     9a8: bd004fe0     	str	s0, [sp, #0x4c]
     9ac: 14000001     	b	0x9b0 <sgemm_micro_8x8_varK+0x82c>
     9b0: b9404be8     	ldr	w8, [sp, #0x48]
     9b4: 11000508     	add	w8, w8, #0x1
     9b8: b9004be8     	str	w8, [sp, #0x48]
     9bc: 17fffe3f     	b	0x2b8 <sgemm_micro_8x8_varK+0x134>
     9c0: bd414be0     	ldr	s0, [sp, #0x148]
     9c4: f940abe8     	ldr	x8, [sp, #0x150]
     9c8: b9414fea     	ldr	w10, [sp, #0x14c]
     9cc: 2a1f03e9     	mov	w9, wzr
     9d0: 1b0a7d2a     	mul	w10, w9, w10
     9d4: 1100014a     	add	w10, w10, #0x0
     9d8: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     9dc: bd4147e0     	ldr	s0, [sp, #0x144]
     9e0: f940abe8     	ldr	x8, [sp, #0x150]
     9e4: b9414fea     	ldr	w10, [sp, #0x14c]
     9e8: 1b0a7d2a     	mul	w10, w9, w10
     9ec: 5280002f     	mov	w15, #0x1               // =1
     9f0: 1100054a     	add	w10, w10, #0x1
     9f4: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     9f8: bd4143e0     	ldr	s0, [sp, #0x140]
     9fc: f940abe8     	ldr	x8, [sp, #0x150]
     a00: b9414fea     	ldr	w10, [sp, #0x14c]
     a04: 1b0a7d2a     	mul	w10, w9, w10
     a08: 5280004e     	mov	w14, #0x2               // =2
     a0c: 1100094a     	add	w10, w10, #0x2
     a10: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     a14: bd413fe0     	ldr	s0, [sp, #0x13c]
     a18: f940abe8     	ldr	x8, [sp, #0x150]
     a1c: b9414fea     	ldr	w10, [sp, #0x14c]
     a20: 1b0a7d2a     	mul	w10, w9, w10
     a24: 5280006d     	mov	w13, #0x3               // =3
     a28: 11000d4a     	add	w10, w10, #0x3
     a2c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     a30: bd413be0     	ldr	s0, [sp, #0x138]
     a34: f940abe8     	ldr	x8, [sp, #0x150]
     a38: b9414fea     	ldr	w10, [sp, #0x14c]
     a3c: 1b0a7d2a     	mul	w10, w9, w10
     a40: 5280008c     	mov	w12, #0x4               // =4
     a44: 1100114a     	add	w10, w10, #0x4
     a48: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     a4c: bd4137e0     	ldr	s0, [sp, #0x134]
     a50: f940abe8     	ldr	x8, [sp, #0x150]
     a54: b9414fea     	ldr	w10, [sp, #0x14c]
     a58: 1b0a7d2a     	mul	w10, w9, w10
     a5c: 528000ab     	mov	w11, #0x5               // =5
     a60: 1100154a     	add	w10, w10, #0x5
     a64: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     a68: bd4133e0     	ldr	s0, [sp, #0x130]
     a6c: f940abe8     	ldr	x8, [sp, #0x150]
     a70: b9414fea     	ldr	w10, [sp, #0x14c]
     a74: 1b0a7d30     	mul	w16, w9, w10
     a78: 528000ca     	mov	w10, #0x6               // =6
     a7c: 11001a10     	add	w16, w16, #0x6
     a80: bc30d900     	str	s0, [x8, w16, sxtw #2]
     a84: bd412fe0     	ldr	s0, [sp, #0x12c]
     a88: f940abe8     	ldr	x8, [sp, #0x150]
     a8c: b9414ff0     	ldr	w16, [sp, #0x14c]
     a90: 1b107d30     	mul	w16, w9, w16
     a94: 528000e9     	mov	w9, #0x7                // =7
     a98: 11001e10     	add	w16, w16, #0x7
     a9c: bc30d900     	str	s0, [x8, w16, sxtw #2]
     aa0: bd412be0     	ldr	s0, [sp, #0x128]
     aa4: f940abe8     	ldr	x8, [sp, #0x150]
     aa8: b9414ff0     	ldr	w16, [sp, #0x14c]
     aac: 1b107df0     	mul	w16, w15, w16
     ab0: 11000210     	add	w16, w16, #0x0
     ab4: bc30d900     	str	s0, [x8, w16, sxtw #2]
     ab8: bd4127e0     	ldr	s0, [sp, #0x124]
     abc: f940abe8     	ldr	x8, [sp, #0x150]
     ac0: b9414ff0     	ldr	w16, [sp, #0x14c]
     ac4: 1b107df0     	mul	w16, w15, w16
     ac8: 11000610     	add	w16, w16, #0x1
     acc: bc30d900     	str	s0, [x8, w16, sxtw #2]
     ad0: bd4123e0     	ldr	s0, [sp, #0x120]
     ad4: f940abe8     	ldr	x8, [sp, #0x150]
     ad8: b9414ff0     	ldr	w16, [sp, #0x14c]
     adc: 1b107df0     	mul	w16, w15, w16
     ae0: 11000a10     	add	w16, w16, #0x2
     ae4: bc30d900     	str	s0, [x8, w16, sxtw #2]
     ae8: bd411fe0     	ldr	s0, [sp, #0x11c]
     aec: f940abe8     	ldr	x8, [sp, #0x150]
     af0: b9414ff0     	ldr	w16, [sp, #0x14c]
     af4: 1b107df0     	mul	w16, w15, w16
     af8: 11000e10     	add	w16, w16, #0x3
     afc: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b00: bd411be0     	ldr	s0, [sp, #0x118]
     b04: f940abe8     	ldr	x8, [sp, #0x150]
     b08: b9414ff0     	ldr	w16, [sp, #0x14c]
     b0c: 1b107df0     	mul	w16, w15, w16
     b10: 11001210     	add	w16, w16, #0x4
     b14: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b18: bd4117e0     	ldr	s0, [sp, #0x114]
     b1c: f940abe8     	ldr	x8, [sp, #0x150]
     b20: b9414ff0     	ldr	w16, [sp, #0x14c]
     b24: 1b107df0     	mul	w16, w15, w16
     b28: 11001610     	add	w16, w16, #0x5
     b2c: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b30: bd4113e0     	ldr	s0, [sp, #0x110]
     b34: f940abe8     	ldr	x8, [sp, #0x150]
     b38: b9414ff0     	ldr	w16, [sp, #0x14c]
     b3c: 1b107df0     	mul	w16, w15, w16
     b40: 11001a10     	add	w16, w16, #0x6
     b44: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b48: bd410fe0     	ldr	s0, [sp, #0x10c]
     b4c: f940abe8     	ldr	x8, [sp, #0x150]
     b50: b9414ff0     	ldr	w16, [sp, #0x14c]
     b54: 1b107def     	mul	w15, w15, w16
     b58: 11001def     	add	w15, w15, #0x7
     b5c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     b60: bd410be0     	ldr	s0, [sp, #0x108]
     b64: f940abe8     	ldr	x8, [sp, #0x150]
     b68: b9414fef     	ldr	w15, [sp, #0x14c]
     b6c: 1b0f7dcf     	mul	w15, w14, w15
     b70: 110001ef     	add	w15, w15, #0x0
     b74: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     b78: bd4107e0     	ldr	s0, [sp, #0x104]
     b7c: f940abe8     	ldr	x8, [sp, #0x150]
     b80: b9414fef     	ldr	w15, [sp, #0x14c]
     b84: 1b0f7dcf     	mul	w15, w14, w15
     b88: 110005ef     	add	w15, w15, #0x1
     b8c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     b90: bd4103e0     	ldr	s0, [sp, #0x100]
     b94: f940abe8     	ldr	x8, [sp, #0x150]
     b98: b9414fef     	ldr	w15, [sp, #0x14c]
     b9c: 1b0f7dcf     	mul	w15, w14, w15
     ba0: 110009ef     	add	w15, w15, #0x2
     ba4: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     ba8: bd40ffe0     	ldr	s0, [sp, #0xfc]
     bac: f940abe8     	ldr	x8, [sp, #0x150]
     bb0: b9414fef     	ldr	w15, [sp, #0x14c]
     bb4: 1b0f7dcf     	mul	w15, w14, w15
     bb8: 11000def     	add	w15, w15, #0x3
     bbc: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     bc0: bd40fbe0     	ldr	s0, [sp, #0xf8]
     bc4: f940abe8     	ldr	x8, [sp, #0x150]
     bc8: b9414fef     	ldr	w15, [sp, #0x14c]
     bcc: 1b0f7dcf     	mul	w15, w14, w15
     bd0: 110011ef     	add	w15, w15, #0x4
     bd4: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     bd8: bd40f7e0     	ldr	s0, [sp, #0xf4]
     bdc: f940abe8     	ldr	x8, [sp, #0x150]
     be0: b9414fef     	ldr	w15, [sp, #0x14c]
     be4: 1b0f7dcf     	mul	w15, w14, w15
     be8: 110015ef     	add	w15, w15, #0x5
     bec: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     bf0: bd40f3e0     	ldr	s0, [sp, #0xf0]
     bf4: f940abe8     	ldr	x8, [sp, #0x150]
     bf8: b9414fef     	ldr	w15, [sp, #0x14c]
     bfc: 1b0f7dcf     	mul	w15, w14, w15
     c00: 110019ef     	add	w15, w15, #0x6
     c04: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     c08: bd40efe0     	ldr	s0, [sp, #0xec]
     c0c: f940abe8     	ldr	x8, [sp, #0x150]
     c10: b9414fef     	ldr	w15, [sp, #0x14c]
     c14: 1b0f7dce     	mul	w14, w14, w15
     c18: 11001dce     	add	w14, w14, #0x7
     c1c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     c20: bd40ebe0     	ldr	s0, [sp, #0xe8]
     c24: f940abe8     	ldr	x8, [sp, #0x150]
     c28: b9414fee     	ldr	w14, [sp, #0x14c]
     c2c: 1b0e7dae     	mul	w14, w13, w14
     c30: 110001ce     	add	w14, w14, #0x0
     c34: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     c38: bd40e7e0     	ldr	s0, [sp, #0xe4]
     c3c: f940abe8     	ldr	x8, [sp, #0x150]
     c40: b9414fee     	ldr	w14, [sp, #0x14c]
     c44: 1b0e7dae     	mul	w14, w13, w14
     c48: 110005ce     	add	w14, w14, #0x1
     c4c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     c50: bd40e3e0     	ldr	s0, [sp, #0xe0]
     c54: f940abe8     	ldr	x8, [sp, #0x150]
     c58: b9414fee     	ldr	w14, [sp, #0x14c]
     c5c: 1b0e7dae     	mul	w14, w13, w14
     c60: 110009ce     	add	w14, w14, #0x2
     c64: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     c68: bd40dfe0     	ldr	s0, [sp, #0xdc]
     c6c: f940abe8     	ldr	x8, [sp, #0x150]
     c70: b9414fee     	ldr	w14, [sp, #0x14c]
     c74: 1b0e7dae     	mul	w14, w13, w14
     c78: 11000dce     	add	w14, w14, #0x3
     c7c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     c80: bd40dbe0     	ldr	s0, [sp, #0xd8]
     c84: f940abe8     	ldr	x8, [sp, #0x150]
     c88: b9414fee     	ldr	w14, [sp, #0x14c]
     c8c: 1b0e7dae     	mul	w14, w13, w14
     c90: 110011ce     	add	w14, w14, #0x4
     c94: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     c98: bd40d7e0     	ldr	s0, [sp, #0xd4]
     c9c: f940abe8     	ldr	x8, [sp, #0x150]
     ca0: b9414fee     	ldr	w14, [sp, #0x14c]
     ca4: 1b0e7dae     	mul	w14, w13, w14
     ca8: 110015ce     	add	w14, w14, #0x5
     cac: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     cb0: bd40d3e0     	ldr	s0, [sp, #0xd0]
     cb4: f940abe8     	ldr	x8, [sp, #0x150]
     cb8: b9414fee     	ldr	w14, [sp, #0x14c]
     cbc: 1b0e7dae     	mul	w14, w13, w14
     cc0: 110019ce     	add	w14, w14, #0x6
     cc4: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     cc8: bd40cfe0     	ldr	s0, [sp, #0xcc]
     ccc: f940abe8     	ldr	x8, [sp, #0x150]
     cd0: b9414fee     	ldr	w14, [sp, #0x14c]
     cd4: 1b0e7dad     	mul	w13, w13, w14
     cd8: 11001dad     	add	w13, w13, #0x7
     cdc: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     ce0: bd40cbe0     	ldr	s0, [sp, #0xc8]
     ce4: f940abe8     	ldr	x8, [sp, #0x150]
     ce8: b9414fed     	ldr	w13, [sp, #0x14c]
     cec: 1b0d7d8d     	mul	w13, w12, w13
     cf0: 110001ad     	add	w13, w13, #0x0
     cf4: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     cf8: bd40c7e0     	ldr	s0, [sp, #0xc4]
     cfc: f940abe8     	ldr	x8, [sp, #0x150]
     d00: b9414fed     	ldr	w13, [sp, #0x14c]
     d04: 1b0d7d8d     	mul	w13, w12, w13
     d08: 110005ad     	add	w13, w13, #0x1
     d0c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d10: bd40c3e0     	ldr	s0, [sp, #0xc0]
     d14: f940abe8     	ldr	x8, [sp, #0x150]
     d18: b9414fed     	ldr	w13, [sp, #0x14c]
     d1c: 1b0d7d8d     	mul	w13, w12, w13
     d20: 110009ad     	add	w13, w13, #0x2
     d24: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d28: bd40bfe0     	ldr	s0, [sp, #0xbc]
     d2c: f940abe8     	ldr	x8, [sp, #0x150]
     d30: b9414fed     	ldr	w13, [sp, #0x14c]
     d34: 1b0d7d8d     	mul	w13, w12, w13
     d38: 11000dad     	add	w13, w13, #0x3
     d3c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d40: bd40bbe0     	ldr	s0, [sp, #0xb8]
     d44: f940abe8     	ldr	x8, [sp, #0x150]
     d48: b9414fed     	ldr	w13, [sp, #0x14c]
     d4c: 1b0d7d8d     	mul	w13, w12, w13
     d50: 110011ad     	add	w13, w13, #0x4
     d54: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d58: bd40b7e0     	ldr	s0, [sp, #0xb4]
     d5c: f940abe8     	ldr	x8, [sp, #0x150]
     d60: b9414fed     	ldr	w13, [sp, #0x14c]
     d64: 1b0d7d8d     	mul	w13, w12, w13
     d68: 110015ad     	add	w13, w13, #0x5
     d6c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d70: bd40b3e0     	ldr	s0, [sp, #0xb0]
     d74: f940abe8     	ldr	x8, [sp, #0x150]
     d78: b9414fed     	ldr	w13, [sp, #0x14c]
     d7c: 1b0d7d8d     	mul	w13, w12, w13
     d80: 110019ad     	add	w13, w13, #0x6
     d84: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d88: bd40afe0     	ldr	s0, [sp, #0xac]
     d8c: f940abe8     	ldr	x8, [sp, #0x150]
     d90: b9414fed     	ldr	w13, [sp, #0x14c]
     d94: 1b0d7d8c     	mul	w12, w12, w13
     d98: 11001d8c     	add	w12, w12, #0x7
     d9c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     da0: bd40abe0     	ldr	s0, [sp, #0xa8]
     da4: f940abe8     	ldr	x8, [sp, #0x150]
     da8: b9414fec     	ldr	w12, [sp, #0x14c]
     dac: 1b0c7d6c     	mul	w12, w11, w12
     db0: 1100018c     	add	w12, w12, #0x0
     db4: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     db8: bd40a7e0     	ldr	s0, [sp, #0xa4]
     dbc: f940abe8     	ldr	x8, [sp, #0x150]
     dc0: b9414fec     	ldr	w12, [sp, #0x14c]
     dc4: 1b0c7d6c     	mul	w12, w11, w12
     dc8: 1100058c     	add	w12, w12, #0x1
     dcc: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     dd0: bd40a3e0     	ldr	s0, [sp, #0xa0]
     dd4: f940abe8     	ldr	x8, [sp, #0x150]
     dd8: b9414fec     	ldr	w12, [sp, #0x14c]
     ddc: 1b0c7d6c     	mul	w12, w11, w12
     de0: 1100098c     	add	w12, w12, #0x2
     de4: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     de8: bd409fe0     	ldr	s0, [sp, #0x9c]
     dec: f940abe8     	ldr	x8, [sp, #0x150]
     df0: b9414fec     	ldr	w12, [sp, #0x14c]
     df4: 1b0c7d6c     	mul	w12, w11, w12
     df8: 11000d8c     	add	w12, w12, #0x3
     dfc: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e00: bd409be0     	ldr	s0, [sp, #0x98]
     e04: f940abe8     	ldr	x8, [sp, #0x150]
     e08: b9414fec     	ldr	w12, [sp, #0x14c]
     e0c: 1b0c7d6c     	mul	w12, w11, w12
     e10: 1100118c     	add	w12, w12, #0x4
     e14: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e18: bd4097e0     	ldr	s0, [sp, #0x94]
     e1c: f940abe8     	ldr	x8, [sp, #0x150]
     e20: b9414fec     	ldr	w12, [sp, #0x14c]
     e24: 1b0c7d6c     	mul	w12, w11, w12
     e28: 1100158c     	add	w12, w12, #0x5
     e2c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e30: bd4093e0     	ldr	s0, [sp, #0x90]
     e34: f940abe8     	ldr	x8, [sp, #0x150]
     e38: b9414fec     	ldr	w12, [sp, #0x14c]
     e3c: 1b0c7d6c     	mul	w12, w11, w12
     e40: 1100198c     	add	w12, w12, #0x6
     e44: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e48: bd408fe0     	ldr	s0, [sp, #0x8c]
     e4c: f940abe8     	ldr	x8, [sp, #0x150]
     e50: b9414fec     	ldr	w12, [sp, #0x14c]
     e54: 1b0c7d6b     	mul	w11, w11, w12
     e58: 11001d6b     	add	w11, w11, #0x7
     e5c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     e60: bd408be0     	ldr	s0, [sp, #0x88]
     e64: f940abe8     	ldr	x8, [sp, #0x150]
     e68: b9414feb     	ldr	w11, [sp, #0x14c]
     e6c: 1b0b7d4b     	mul	w11, w10, w11
     e70: 1100016b     	add	w11, w11, #0x0
     e74: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     e78: bd4087e0     	ldr	s0, [sp, #0x84]
     e7c: f940abe8     	ldr	x8, [sp, #0x150]
     e80: b9414feb     	ldr	w11, [sp, #0x14c]
     e84: 1b0b7d4b     	mul	w11, w10, w11
     e88: 1100056b     	add	w11, w11, #0x1
     e8c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     e90: bd4083e0     	ldr	s0, [sp, #0x80]
     e94: f940abe8     	ldr	x8, [sp, #0x150]
     e98: b9414feb     	ldr	w11, [sp, #0x14c]
     e9c: 1b0b7d4b     	mul	w11, w10, w11
     ea0: 1100096b     	add	w11, w11, #0x2
     ea4: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     ea8: bd407fe0     	ldr	s0, [sp, #0x7c]
     eac: f940abe8     	ldr	x8, [sp, #0x150]
     eb0: b9414feb     	ldr	w11, [sp, #0x14c]
     eb4: 1b0b7d4b     	mul	w11, w10, w11
     eb8: 11000d6b     	add	w11, w11, #0x3
     ebc: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     ec0: bd407be0     	ldr	s0, [sp, #0x78]
     ec4: f940abe8     	ldr	x8, [sp, #0x150]
     ec8: b9414feb     	ldr	w11, [sp, #0x14c]
     ecc: 1b0b7d4b     	mul	w11, w10, w11
     ed0: 1100116b     	add	w11, w11, #0x4
     ed4: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     ed8: bd4077e0     	ldr	s0, [sp, #0x74]
     edc: f940abe8     	ldr	x8, [sp, #0x150]
     ee0: b9414feb     	ldr	w11, [sp, #0x14c]
     ee4: 1b0b7d4b     	mul	w11, w10, w11
     ee8: 1100156b     	add	w11, w11, #0x5
     eec: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     ef0: bd4073e0     	ldr	s0, [sp, #0x70]
     ef4: f940abe8     	ldr	x8, [sp, #0x150]
     ef8: b9414feb     	ldr	w11, [sp, #0x14c]
     efc: 1b0b7d4b     	mul	w11, w10, w11
     f00: 1100196b     	add	w11, w11, #0x6
     f04: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     f08: bd406fe0     	ldr	s0, [sp, #0x6c]
     f0c: f940abe8     	ldr	x8, [sp, #0x150]
     f10: b9414feb     	ldr	w11, [sp, #0x14c]
     f14: 1b0b7d4a     	mul	w10, w10, w11
     f18: 11001d4a     	add	w10, w10, #0x7
     f1c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     f20: bd406be0     	ldr	s0, [sp, #0x68]
     f24: f940abe8     	ldr	x8, [sp, #0x150]
     f28: b9414fea     	ldr	w10, [sp, #0x14c]
     f2c: 1b0a7d2a     	mul	w10, w9, w10
     f30: 1100014a     	add	w10, w10, #0x0
     f34: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     f38: bd4067e0     	ldr	s0, [sp, #0x64]
     f3c: f940abe8     	ldr	x8, [sp, #0x150]
     f40: b9414fea     	ldr	w10, [sp, #0x14c]
     f44: 1b0a7d2a     	mul	w10, w9, w10
     f48: 1100054a     	add	w10, w10, #0x1
     f4c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     f50: bd4063e0     	ldr	s0, [sp, #0x60]
     f54: f940abe8     	ldr	x8, [sp, #0x150]
     f58: b9414fea     	ldr	w10, [sp, #0x14c]
     f5c: 1b0a7d2a     	mul	w10, w9, w10
     f60: 1100094a     	add	w10, w10, #0x2
     f64: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     f68: bd405fe0     	ldr	s0, [sp, #0x5c]
     f6c: f940abe8     	ldr	x8, [sp, #0x150]
     f70: b9414fea     	ldr	w10, [sp, #0x14c]
     f74: 1b0a7d2a     	mul	w10, w9, w10
     f78: 11000d4a     	add	w10, w10, #0x3
     f7c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     f80: bd405be0     	ldr	s0, [sp, #0x58]
     f84: f940abe8     	ldr	x8, [sp, #0x150]
     f88: b9414fea     	ldr	w10, [sp, #0x14c]
     f8c: 1b0a7d2a     	mul	w10, w9, w10
     f90: 1100114a     	add	w10, w10, #0x4
     f94: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     f98: bd4057e0     	ldr	s0, [sp, #0x54]
     f9c: f940abe8     	ldr	x8, [sp, #0x150]
     fa0: b9414fea     	ldr	w10, [sp, #0x14c]
     fa4: 1b0a7d2a     	mul	w10, w9, w10
     fa8: 1100154a     	add	w10, w10, #0x5
     fac: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     fb0: bd4053e0     	ldr	s0, [sp, #0x50]
     fb4: f940abe8     	ldr	x8, [sp, #0x150]
     fb8: b9414fea     	ldr	w10, [sp, #0x14c]
     fbc: 1b0a7d2a     	mul	w10, w9, w10
     fc0: 1100194a     	add	w10, w10, #0x6
     fc4: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     fc8: bd404fe0     	ldr	s0, [sp, #0x4c]
     fcc: f940abe8     	ldr	x8, [sp, #0x150]
     fd0: b9414fea     	ldr	w10, [sp, #0x14c]
     fd4: 1b0a7d29     	mul	w9, w9, w10
     fd8: 11001d29     	add	w9, w9, #0x7
     fdc: bc29d900     	str	s0, [x8, w9, sxtw #2]
     fe0: f940c3fd     	ldr	x29, [sp, #0x180]
     fe4: 910643ff     	add	sp, sp, #0x190
     fe8: d65f03c0     	ret
