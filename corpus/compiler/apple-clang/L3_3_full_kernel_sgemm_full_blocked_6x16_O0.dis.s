
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_6x16>:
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
      28: 14000001     	b	0x2c <sgemm_full_blocked_6x16+0x2c>
      2c: b94017e8     	ldr	w8, [sp, #0x14]
      30: b85fc3a9     	ldur	w9, [x29, #-0x4]
      34: 6b090108     	subs	w8, w8, w9
      38: 54000a0a     	b.ge	0x178 <sgemm_full_blocked_6x16+0x178>
      3c: 14000001     	b	0x40 <sgemm_full_blocked_6x16+0x40>
      40: b85fc3a8     	ldur	w8, [x29, #-0x4]
      44: b94017e9     	ldr	w9, [sp, #0x14]
      48: 6b090108     	subs	w8, w8, w9
      4c: 71001908     	subs	w8, w8, #0x6
      50: 540000ea     	b.ge	0x6c <sgemm_full_blocked_6x16+0x6c>
      54: 14000001     	b	0x58 <sgemm_full_blocked_6x16+0x58>
      58: b85fc3a8     	ldur	w8, [x29, #-0x4]
      5c: b94017e9     	ldr	w9, [sp, #0x14]
      60: 6b090108     	subs	w8, w8, w9
      64: b90007e8     	str	w8, [sp, #0x4]
      68: 14000004     	b	0x78 <sgemm_full_blocked_6x16+0x78>
      6c: 528000c8     	mov	w8, #0x6                // =6
      70: b90007e8     	str	w8, [sp, #0x4]
      74: 14000001     	b	0x78 <sgemm_full_blocked_6x16+0x78>
      78: b94007e8     	ldr	w8, [sp, #0x4]
      7c: b90013e8     	str	w8, [sp, #0x10]
      80: b9000fff     	str	wzr, [sp, #0xc]
      84: 14000001     	b	0x88 <sgemm_full_blocked_6x16+0x88>
      88: b9400fe8     	ldr	w8, [sp, #0xc]
      8c: b85f83a9     	ldur	w9, [x29, #-0x8]
      90: 6b090108     	subs	w8, w8, w9
      94: 5400068a     	b.ge	0x164 <sgemm_full_blocked_6x16+0x164>
      98: 14000001     	b	0x9c <sgemm_full_blocked_6x16+0x9c>
      9c: b85f83a8     	ldur	w8, [x29, #-0x8]
      a0: b9400fe9     	ldr	w9, [sp, #0xc]
      a4: 6b090108     	subs	w8, w8, w9
      a8: 71004108     	subs	w8, w8, #0x10
      ac: 540000ea     	b.ge	0xc8 <sgemm_full_blocked_6x16+0xc8>
      b0: 14000001     	b	0xb4 <sgemm_full_blocked_6x16+0xb4>
      b4: b85f83a8     	ldur	w8, [x29, #-0x8]
      b8: b9400fe9     	ldr	w9, [sp, #0xc]
      bc: 6b090108     	subs	w8, w8, w9
      c0: b90003e8     	str	w8, [sp]
      c4: 14000004     	b	0xd4 <sgemm_full_blocked_6x16+0xd4>
      c8: 52800208     	mov	w8, #0x10               // =16
      cc: b90003e8     	str	w8, [sp]
      d0: 14000001     	b	0xd4 <sgemm_full_blocked_6x16+0xd4>
      d4: b94003e8     	ldr	w8, [sp]
      d8: b9000be8     	str	w8, [sp, #0x8]
      dc: b94013e8     	ldr	w8, [sp, #0x10]
      e0: 71001908     	subs	w8, w8, #0x6
      e4: 54000361     	b.ne	0x150 <sgemm_full_blocked_6x16+0x150>
      e8: 14000001     	b	0xec <sgemm_full_blocked_6x16+0xec>
      ec: b9400be8     	ldr	w8, [sp, #0x8]
      f0: 71004108     	subs	w8, w8, #0x10
      f4: 540002e1     	b.ne	0x150 <sgemm_full_blocked_6x16+0x150>
      f8: 14000001     	b	0xfc <sgemm_full_blocked_6x16+0xfc>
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
     148: 9400000f     	bl	0x184 <sgemm_micro_6x16_varK>
     14c: 14000001     	b	0x150 <sgemm_full_blocked_6x16+0x150>
     150: 14000001     	b	0x154 <sgemm_full_blocked_6x16+0x154>
     154: b9400fe8     	ldr	w8, [sp, #0xc]
     158: 11004108     	add	w8, w8, #0x10
     15c: b9000fe8     	str	w8, [sp, #0xc]
     160: 17ffffca     	b	0x88 <sgemm_full_blocked_6x16+0x88>
     164: 14000001     	b	0x168 <sgemm_full_blocked_6x16+0x168>
     168: b94017e8     	ldr	w8, [sp, #0x14]
     16c: 11001908     	add	w8, w8, #0x6
     170: b90017e8     	str	w8, [sp, #0x14]
     174: 17ffffae     	b	0x2c <sgemm_full_blocked_6x16+0x2c>
     178: a9447bfd     	ldp	x29, x30, [sp, #0x40]
     17c: 910143ff     	add	sp, sp, #0x50
     180: d65f03c0     	ret

0000000000000184 <sgemm_micro_6x16_varK>:
     184: f81f0ffd     	str	x29, [sp, #-0x10]!
     188: d10883ff     	sub	sp, sp, #0x220
     18c: b9021fe0     	str	w0, [sp, #0x21c]
     190: f9010be1     	str	x1, [sp, #0x210]
     194: b9020fe2     	str	w2, [sp, #0x20c]
     198: f90103e3     	str	x3, [sp, #0x200]
     19c: b901ffe4     	str	w4, [sp, #0x1fc]
     1a0: f900fbe5     	str	x5, [sp, #0x1f0]
     1a4: b901efe6     	str	w6, [sp, #0x1ec]
     1a8: 2f00e400     	movi	d0, #0000000000000000
     1ac: bd000fe0     	str	s0, [sp, #0xc]
     1b0: bd01ebe0     	str	s0, [sp, #0x1e8]
     1b4: bd01e7e0     	str	s0, [sp, #0x1e4]
     1b8: bd01e3e0     	str	s0, [sp, #0x1e0]
     1bc: bd01dfe0     	str	s0, [sp, #0x1dc]
     1c0: bd01dbe0     	str	s0, [sp, #0x1d8]
     1c4: bd01d7e0     	str	s0, [sp, #0x1d4]
     1c8: bd01d3e0     	str	s0, [sp, #0x1d0]
     1cc: bd01cfe0     	str	s0, [sp, #0x1cc]
     1d0: bd01cbe0     	str	s0, [sp, #0x1c8]
     1d4: bd01c7e0     	str	s0, [sp, #0x1c4]
     1d8: bd01c3e0     	str	s0, [sp, #0x1c0]
     1dc: bd01bfe0     	str	s0, [sp, #0x1bc]
     1e0: bd01bbe0     	str	s0, [sp, #0x1b8]
     1e4: bd01b7e0     	str	s0, [sp, #0x1b4]
     1e8: bd01b3e0     	str	s0, [sp, #0x1b0]
     1ec: bd01afe0     	str	s0, [sp, #0x1ac]
     1f0: bd01abe0     	str	s0, [sp, #0x1a8]
     1f4: bd01a7e0     	str	s0, [sp, #0x1a4]
     1f8: bd01a3e0     	str	s0, [sp, #0x1a0]
     1fc: bd019fe0     	str	s0, [sp, #0x19c]
     200: bd019be0     	str	s0, [sp, #0x198]
     204: bd0197e0     	str	s0, [sp, #0x194]
     208: bd0193e0     	str	s0, [sp, #0x190]
     20c: bd018fe0     	str	s0, [sp, #0x18c]
     210: bd018be0     	str	s0, [sp, #0x188]
     214: bd0187e0     	str	s0, [sp, #0x184]
     218: bd0183e0     	str	s0, [sp, #0x180]
     21c: bd017fe0     	str	s0, [sp, #0x17c]
     220: bd017be0     	str	s0, [sp, #0x178]
     224: bd0177e0     	str	s0, [sp, #0x174]
     228: bd0173e0     	str	s0, [sp, #0x170]
     22c: bd016fe0     	str	s0, [sp, #0x16c]
     230: bd016be0     	str	s0, [sp, #0x168]
     234: bd0167e0     	str	s0, [sp, #0x164]
     238: bd0163e0     	str	s0, [sp, #0x160]
     23c: bd015fe0     	str	s0, [sp, #0x15c]
     240: bd015be0     	str	s0, [sp, #0x158]
     244: bd0157e0     	str	s0, [sp, #0x154]
     248: bd0153e0     	str	s0, [sp, #0x150]
     24c: bd014fe0     	str	s0, [sp, #0x14c]
     250: bd014be0     	str	s0, [sp, #0x148]
     254: bd0147e0     	str	s0, [sp, #0x144]
     258: bd0143e0     	str	s0, [sp, #0x140]
     25c: bd013fe0     	str	s0, [sp, #0x13c]
     260: bd013be0     	str	s0, [sp, #0x138]
     264: bd0137e0     	str	s0, [sp, #0x134]
     268: bd0133e0     	str	s0, [sp, #0x130]
     26c: bd012fe0     	str	s0, [sp, #0x12c]
     270: bd012be0     	str	s0, [sp, #0x128]
     274: bd0127e0     	str	s0, [sp, #0x124]
     278: bd0123e0     	str	s0, [sp, #0x120]
     27c: bd011fe0     	str	s0, [sp, #0x11c]
     280: bd011be0     	str	s0, [sp, #0x118]
     284: bd0117e0     	str	s0, [sp, #0x114]
     288: bd0113e0     	str	s0, [sp, #0x110]
     28c: bd010fe0     	str	s0, [sp, #0x10c]
     290: bd010be0     	str	s0, [sp, #0x108]
     294: bd0107e0     	str	s0, [sp, #0x104]
     298: bd0103e0     	str	s0, [sp, #0x100]
     29c: bd00ffe0     	str	s0, [sp, #0xfc]
     2a0: bd00fbe0     	str	s0, [sp, #0xf8]
     2a4: bd00f7e0     	str	s0, [sp, #0xf4]
     2a8: bd00f3e0     	str	s0, [sp, #0xf0]
     2ac: bd00efe0     	str	s0, [sp, #0xec]
     2b0: bd00ebe0     	str	s0, [sp, #0xe8]
     2b4: bd00e7e0     	str	s0, [sp, #0xe4]
     2b8: bd00e3e0     	str	s0, [sp, #0xe0]
     2bc: bd00dfe0     	str	s0, [sp, #0xdc]
     2c0: bd00dbe0     	str	s0, [sp, #0xd8]
     2c4: bd00d7e0     	str	s0, [sp, #0xd4]
     2c8: bd00d3e0     	str	s0, [sp, #0xd0]
     2cc: bd00cfe0     	str	s0, [sp, #0xcc]
     2d0: bd00cbe0     	str	s0, [sp, #0xc8]
     2d4: bd00c7e0     	str	s0, [sp, #0xc4]
     2d8: bd00c3e0     	str	s0, [sp, #0xc0]
     2dc: bd00bfe0     	str	s0, [sp, #0xbc]
     2e0: bd00bbe0     	str	s0, [sp, #0xb8]
     2e4: bd00b7e0     	str	s0, [sp, #0xb4]
     2e8: bd00b3e0     	str	s0, [sp, #0xb0]
     2ec: bd00afe0     	str	s0, [sp, #0xac]
     2f0: bd00abe0     	str	s0, [sp, #0xa8]
     2f4: bd00a7e0     	str	s0, [sp, #0xa4]
     2f8: bd00a3e0     	str	s0, [sp, #0xa0]
     2fc: bd009fe0     	str	s0, [sp, #0x9c]
     300: bd009be0     	str	s0, [sp, #0x98]
     304: bd0097e0     	str	s0, [sp, #0x94]
     308: bd0093e0     	str	s0, [sp, #0x90]
     30c: bd008fe0     	str	s0, [sp, #0x8c]
     310: bd008be0     	str	s0, [sp, #0x88]
     314: bd0087e0     	str	s0, [sp, #0x84]
     318: bd0083e0     	str	s0, [sp, #0x80]
     31c: bd007fe0     	str	s0, [sp, #0x7c]
     320: bd007be0     	str	s0, [sp, #0x78]
     324: bd0077e0     	str	s0, [sp, #0x74]
     328: bd0073e0     	str	s0, [sp, #0x70]
     32c: bd006fe0     	str	s0, [sp, #0x6c]
     330: b9006bff     	str	wzr, [sp, #0x68]
     334: 14000001     	b	0x338 <sgemm_micro_6x16_varK+0x1b4>
     338: b9406be8     	ldr	w8, [sp, #0x68]
     33c: b9421fe9     	ldr	w9, [sp, #0x21c]
     340: 6b090108     	subs	w8, w8, w9
     344: 540050ea     	b.ge	0xd60 <sgemm_micro_6x16_varK+0xbdc>
     348: 14000001     	b	0x34c <sgemm_micro_6x16_varK+0x1c8>
     34c: f9410be8     	ldr	x8, [sp, #0x210]
     350: b9420fea     	ldr	w10, [sp, #0x20c]
     354: 2a1f03e9     	mov	w9, wzr
     358: 1b0a7d29     	mul	w9, w9, w10
     35c: b9406bea     	ldr	w10, [sp, #0x68]
     360: 0b0a0129     	add	w9, w9, w10
     364: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     368: bd0067e0     	str	s0, [sp, #0x64]
     36c: f9410be8     	ldr	x8, [sp, #0x210]
     370: b9420fea     	ldr	w10, [sp, #0x20c]
     374: 52800029     	mov	w9, #0x1                // =1
     378: 1b0a7d29     	mul	w9, w9, w10
     37c: b9406bea     	ldr	w10, [sp, #0x68]
     380: 0b0a0129     	add	w9, w9, w10
     384: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     388: bd0063e0     	str	s0, [sp, #0x60]
     38c: f9410be8     	ldr	x8, [sp, #0x210]
     390: b9420fea     	ldr	w10, [sp, #0x20c]
     394: 52800049     	mov	w9, #0x2                // =2
     398: 1b0a7d29     	mul	w9, w9, w10
     39c: b9406bea     	ldr	w10, [sp, #0x68]
     3a0: 0b0a0129     	add	w9, w9, w10
     3a4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3a8: bd005fe0     	str	s0, [sp, #0x5c]
     3ac: f9410be8     	ldr	x8, [sp, #0x210]
     3b0: b9420fea     	ldr	w10, [sp, #0x20c]
     3b4: 52800069     	mov	w9, #0x3                // =3
     3b8: 1b0a7d29     	mul	w9, w9, w10
     3bc: b9406bea     	ldr	w10, [sp, #0x68]
     3c0: 0b0a0129     	add	w9, w9, w10
     3c4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3c8: bd005be0     	str	s0, [sp, #0x58]
     3cc: f9410be8     	ldr	x8, [sp, #0x210]
     3d0: b9420fea     	ldr	w10, [sp, #0x20c]
     3d4: 52800089     	mov	w9, #0x4                // =4
     3d8: 1b0a7d29     	mul	w9, w9, w10
     3dc: b9406bea     	ldr	w10, [sp, #0x68]
     3e0: 0b0a0129     	add	w9, w9, w10
     3e4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3e8: bd0057e0     	str	s0, [sp, #0x54]
     3ec: f9410be8     	ldr	x8, [sp, #0x210]
     3f0: b9420fea     	ldr	w10, [sp, #0x20c]
     3f4: 528000a9     	mov	w9, #0x5                // =5
     3f8: 1b0a7d29     	mul	w9, w9, w10
     3fc: b9406bea     	ldr	w10, [sp, #0x68]
     400: 0b0a0129     	add	w9, w9, w10
     404: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     408: bd0053e0     	str	s0, [sp, #0x50]
     40c: f94103e8     	ldr	x8, [sp, #0x200]
     410: b9406be9     	ldr	w9, [sp, #0x68]
     414: b941ffea     	ldr	w10, [sp, #0x1fc]
     418: 1b0a7d29     	mul	w9, w9, w10
     41c: 11000129     	add	w9, w9, #0x0
     420: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     424: bd004fe0     	str	s0, [sp, #0x4c]
     428: f94103e8     	ldr	x8, [sp, #0x200]
     42c: b9406be9     	ldr	w9, [sp, #0x68]
     430: b941ffea     	ldr	w10, [sp, #0x1fc]
     434: 1b0a7d29     	mul	w9, w9, w10
     438: 11000529     	add	w9, w9, #0x1
     43c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     440: bd004be0     	str	s0, [sp, #0x48]
     444: f94103e8     	ldr	x8, [sp, #0x200]
     448: b9406be9     	ldr	w9, [sp, #0x68]
     44c: b941ffea     	ldr	w10, [sp, #0x1fc]
     450: 1b0a7d29     	mul	w9, w9, w10
     454: 11000929     	add	w9, w9, #0x2
     458: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     45c: bd0047e0     	str	s0, [sp, #0x44]
     460: f94103e8     	ldr	x8, [sp, #0x200]
     464: b9406be9     	ldr	w9, [sp, #0x68]
     468: b941ffea     	ldr	w10, [sp, #0x1fc]
     46c: 1b0a7d29     	mul	w9, w9, w10
     470: 11000d29     	add	w9, w9, #0x3
     474: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     478: bd0043e0     	str	s0, [sp, #0x40]
     47c: f94103e8     	ldr	x8, [sp, #0x200]
     480: b9406be9     	ldr	w9, [sp, #0x68]
     484: b941ffea     	ldr	w10, [sp, #0x1fc]
     488: 1b0a7d29     	mul	w9, w9, w10
     48c: 11001129     	add	w9, w9, #0x4
     490: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     494: bd003fe0     	str	s0, [sp, #0x3c]
     498: f94103e8     	ldr	x8, [sp, #0x200]
     49c: b9406be9     	ldr	w9, [sp, #0x68]
     4a0: b941ffea     	ldr	w10, [sp, #0x1fc]
     4a4: 1b0a7d29     	mul	w9, w9, w10
     4a8: 11001529     	add	w9, w9, #0x5
     4ac: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4b0: bd003be0     	str	s0, [sp, #0x38]
     4b4: f94103e8     	ldr	x8, [sp, #0x200]
     4b8: b9406be9     	ldr	w9, [sp, #0x68]
     4bc: b941ffea     	ldr	w10, [sp, #0x1fc]
     4c0: 1b0a7d29     	mul	w9, w9, w10
     4c4: 11001929     	add	w9, w9, #0x6
     4c8: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4cc: bd0037e0     	str	s0, [sp, #0x34]
     4d0: f94103e8     	ldr	x8, [sp, #0x200]
     4d4: b9406be9     	ldr	w9, [sp, #0x68]
     4d8: b941ffea     	ldr	w10, [sp, #0x1fc]
     4dc: 1b0a7d29     	mul	w9, w9, w10
     4e0: 11001d29     	add	w9, w9, #0x7
     4e4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4e8: bd0033e0     	str	s0, [sp, #0x30]
     4ec: f94103e8     	ldr	x8, [sp, #0x200]
     4f0: b9406be9     	ldr	w9, [sp, #0x68]
     4f4: b941ffea     	ldr	w10, [sp, #0x1fc]
     4f8: 1b0a7d29     	mul	w9, w9, w10
     4fc: 11002129     	add	w9, w9, #0x8
     500: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     504: bd002fe0     	str	s0, [sp, #0x2c]
     508: f94103e8     	ldr	x8, [sp, #0x200]
     50c: b9406be9     	ldr	w9, [sp, #0x68]
     510: b941ffea     	ldr	w10, [sp, #0x1fc]
     514: 1b0a7d29     	mul	w9, w9, w10
     518: 11002529     	add	w9, w9, #0x9
     51c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     520: bd002be0     	str	s0, [sp, #0x28]
     524: f94103e8     	ldr	x8, [sp, #0x200]
     528: b9406be9     	ldr	w9, [sp, #0x68]
     52c: b941ffea     	ldr	w10, [sp, #0x1fc]
     530: 1b0a7d29     	mul	w9, w9, w10
     534: 11002929     	add	w9, w9, #0xa
     538: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     53c: bd0027e0     	str	s0, [sp, #0x24]
     540: f94103e8     	ldr	x8, [sp, #0x200]
     544: b9406be9     	ldr	w9, [sp, #0x68]
     548: b941ffea     	ldr	w10, [sp, #0x1fc]
     54c: 1b0a7d29     	mul	w9, w9, w10
     550: 11002d29     	add	w9, w9, #0xb
     554: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     558: bd0023e0     	str	s0, [sp, #0x20]
     55c: f94103e8     	ldr	x8, [sp, #0x200]
     560: b9406be9     	ldr	w9, [sp, #0x68]
     564: b941ffea     	ldr	w10, [sp, #0x1fc]
     568: 1b0a7d29     	mul	w9, w9, w10
     56c: 11003129     	add	w9, w9, #0xc
     570: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     574: bd001fe0     	str	s0, [sp, #0x1c]
     578: f94103e8     	ldr	x8, [sp, #0x200]
     57c: b9406be9     	ldr	w9, [sp, #0x68]
     580: b941ffea     	ldr	w10, [sp, #0x1fc]
     584: 1b0a7d29     	mul	w9, w9, w10
     588: 11003529     	add	w9, w9, #0xd
     58c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     590: bd001be0     	str	s0, [sp, #0x18]
     594: f94103e8     	ldr	x8, [sp, #0x200]
     598: b9406be9     	ldr	w9, [sp, #0x68]
     59c: b941ffea     	ldr	w10, [sp, #0x1fc]
     5a0: 1b0a7d29     	mul	w9, w9, w10
     5a4: 11003929     	add	w9, w9, #0xe
     5a8: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     5ac: bd0017e0     	str	s0, [sp, #0x14]
     5b0: f94103e8     	ldr	x8, [sp, #0x200]
     5b4: b9406be9     	ldr	w9, [sp, #0x68]
     5b8: b941ffea     	ldr	w10, [sp, #0x1fc]
     5bc: 1b0a7d29     	mul	w9, w9, w10
     5c0: 11003d29     	add	w9, w9, #0xf
     5c4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     5c8: bd0013e0     	str	s0, [sp, #0x10]
     5cc: bd4067e0     	ldr	s0, [sp, #0x64]
     5d0: bd404fe1     	ldr	s1, [sp, #0x4c]
     5d4: bd41ebe2     	ldr	s2, [sp, #0x1e8]
     5d8: 1f010800     	fmadd	s0, s0, s1, s2
     5dc: bd01ebe0     	str	s0, [sp, #0x1e8]
     5e0: bd4067e0     	ldr	s0, [sp, #0x64]
     5e4: bd404be1     	ldr	s1, [sp, #0x48]
     5e8: bd41e7e2     	ldr	s2, [sp, #0x1e4]
     5ec: 1f010800     	fmadd	s0, s0, s1, s2
     5f0: bd01e7e0     	str	s0, [sp, #0x1e4]
     5f4: bd4067e0     	ldr	s0, [sp, #0x64]
     5f8: bd4047e1     	ldr	s1, [sp, #0x44]
     5fc: bd41e3e2     	ldr	s2, [sp, #0x1e0]
     600: 1f010800     	fmadd	s0, s0, s1, s2
     604: bd01e3e0     	str	s0, [sp, #0x1e0]
     608: bd4067e0     	ldr	s0, [sp, #0x64]
     60c: bd4043e1     	ldr	s1, [sp, #0x40]
     610: bd41dfe2     	ldr	s2, [sp, #0x1dc]
     614: 1f010800     	fmadd	s0, s0, s1, s2
     618: bd01dfe0     	str	s0, [sp, #0x1dc]
     61c: bd4067e0     	ldr	s0, [sp, #0x64]
     620: bd403fe1     	ldr	s1, [sp, #0x3c]
     624: bd41dbe2     	ldr	s2, [sp, #0x1d8]
     628: 1f010800     	fmadd	s0, s0, s1, s2
     62c: bd01dbe0     	str	s0, [sp, #0x1d8]
     630: bd4067e0     	ldr	s0, [sp, #0x64]
     634: bd403be1     	ldr	s1, [sp, #0x38]
     638: bd41d7e2     	ldr	s2, [sp, #0x1d4]
     63c: 1f010800     	fmadd	s0, s0, s1, s2
     640: bd01d7e0     	str	s0, [sp, #0x1d4]
     644: bd4067e0     	ldr	s0, [sp, #0x64]
     648: bd4037e1     	ldr	s1, [sp, #0x34]
     64c: bd41d3e2     	ldr	s2, [sp, #0x1d0]
     650: 1f010800     	fmadd	s0, s0, s1, s2
     654: bd01d3e0     	str	s0, [sp, #0x1d0]
     658: bd4067e0     	ldr	s0, [sp, #0x64]
     65c: bd4033e1     	ldr	s1, [sp, #0x30]
     660: bd41cfe2     	ldr	s2, [sp, #0x1cc]
     664: 1f010800     	fmadd	s0, s0, s1, s2
     668: bd01cfe0     	str	s0, [sp, #0x1cc]
     66c: bd4067e0     	ldr	s0, [sp, #0x64]
     670: bd402fe1     	ldr	s1, [sp, #0x2c]
     674: bd41cbe2     	ldr	s2, [sp, #0x1c8]
     678: 1f010800     	fmadd	s0, s0, s1, s2
     67c: bd01cbe0     	str	s0, [sp, #0x1c8]
     680: bd4067e0     	ldr	s0, [sp, #0x64]
     684: bd402be1     	ldr	s1, [sp, #0x28]
     688: bd41c7e2     	ldr	s2, [sp, #0x1c4]
     68c: 1f010800     	fmadd	s0, s0, s1, s2
     690: bd01c7e0     	str	s0, [sp, #0x1c4]
     694: bd4067e0     	ldr	s0, [sp, #0x64]
     698: bd4027e1     	ldr	s1, [sp, #0x24]
     69c: bd41c3e2     	ldr	s2, [sp, #0x1c0]
     6a0: 1f010800     	fmadd	s0, s0, s1, s2
     6a4: bd01c3e0     	str	s0, [sp, #0x1c0]
     6a8: bd4067e0     	ldr	s0, [sp, #0x64]
     6ac: bd4023e1     	ldr	s1, [sp, #0x20]
     6b0: bd41bfe2     	ldr	s2, [sp, #0x1bc]
     6b4: 1f010800     	fmadd	s0, s0, s1, s2
     6b8: bd01bfe0     	str	s0, [sp, #0x1bc]
     6bc: bd4067e0     	ldr	s0, [sp, #0x64]
     6c0: bd401fe1     	ldr	s1, [sp, #0x1c]
     6c4: bd41bbe2     	ldr	s2, [sp, #0x1b8]
     6c8: 1f010800     	fmadd	s0, s0, s1, s2
     6cc: bd01bbe0     	str	s0, [sp, #0x1b8]
     6d0: bd4067e0     	ldr	s0, [sp, #0x64]
     6d4: bd401be1     	ldr	s1, [sp, #0x18]
     6d8: bd41b7e2     	ldr	s2, [sp, #0x1b4]
     6dc: 1f010800     	fmadd	s0, s0, s1, s2
     6e0: bd01b7e0     	str	s0, [sp, #0x1b4]
     6e4: bd4067e0     	ldr	s0, [sp, #0x64]
     6e8: bd4017e1     	ldr	s1, [sp, #0x14]
     6ec: bd41b3e2     	ldr	s2, [sp, #0x1b0]
     6f0: 1f010800     	fmadd	s0, s0, s1, s2
     6f4: bd01b3e0     	str	s0, [sp, #0x1b0]
     6f8: bd4067e0     	ldr	s0, [sp, #0x64]
     6fc: bd4013e1     	ldr	s1, [sp, #0x10]
     700: bd41afe2     	ldr	s2, [sp, #0x1ac]
     704: 1f010800     	fmadd	s0, s0, s1, s2
     708: bd01afe0     	str	s0, [sp, #0x1ac]
     70c: bd4063e0     	ldr	s0, [sp, #0x60]
     710: bd404fe1     	ldr	s1, [sp, #0x4c]
     714: bd41abe2     	ldr	s2, [sp, #0x1a8]
     718: 1f010800     	fmadd	s0, s0, s1, s2
     71c: bd01abe0     	str	s0, [sp, #0x1a8]
     720: bd4063e0     	ldr	s0, [sp, #0x60]
     724: bd404be1     	ldr	s1, [sp, #0x48]
     728: bd41a7e2     	ldr	s2, [sp, #0x1a4]
     72c: 1f010800     	fmadd	s0, s0, s1, s2
     730: bd01a7e0     	str	s0, [sp, #0x1a4]
     734: bd4063e0     	ldr	s0, [sp, #0x60]
     738: bd4047e1     	ldr	s1, [sp, #0x44]
     73c: bd41a3e2     	ldr	s2, [sp, #0x1a0]
     740: 1f010800     	fmadd	s0, s0, s1, s2
     744: bd01a3e0     	str	s0, [sp, #0x1a0]
     748: bd4063e0     	ldr	s0, [sp, #0x60]
     74c: bd4043e1     	ldr	s1, [sp, #0x40]
     750: bd419fe2     	ldr	s2, [sp, #0x19c]
     754: 1f010800     	fmadd	s0, s0, s1, s2
     758: bd019fe0     	str	s0, [sp, #0x19c]
     75c: bd4063e0     	ldr	s0, [sp, #0x60]
     760: bd403fe1     	ldr	s1, [sp, #0x3c]
     764: bd419be2     	ldr	s2, [sp, #0x198]
     768: 1f010800     	fmadd	s0, s0, s1, s2
     76c: bd019be0     	str	s0, [sp, #0x198]
     770: bd4063e0     	ldr	s0, [sp, #0x60]
     774: bd403be1     	ldr	s1, [sp, #0x38]
     778: bd4197e2     	ldr	s2, [sp, #0x194]
     77c: 1f010800     	fmadd	s0, s0, s1, s2
     780: bd0197e0     	str	s0, [sp, #0x194]
     784: bd4063e0     	ldr	s0, [sp, #0x60]
     788: bd4037e1     	ldr	s1, [sp, #0x34]
     78c: bd4193e2     	ldr	s2, [sp, #0x190]
     790: 1f010800     	fmadd	s0, s0, s1, s2
     794: bd0193e0     	str	s0, [sp, #0x190]
     798: bd4063e0     	ldr	s0, [sp, #0x60]
     79c: bd4033e1     	ldr	s1, [sp, #0x30]
     7a0: bd418fe2     	ldr	s2, [sp, #0x18c]
     7a4: 1f010800     	fmadd	s0, s0, s1, s2
     7a8: bd018fe0     	str	s0, [sp, #0x18c]
     7ac: bd4063e0     	ldr	s0, [sp, #0x60]
     7b0: bd402fe1     	ldr	s1, [sp, #0x2c]
     7b4: bd418be2     	ldr	s2, [sp, #0x188]
     7b8: 1f010800     	fmadd	s0, s0, s1, s2
     7bc: bd018be0     	str	s0, [sp, #0x188]
     7c0: bd4063e0     	ldr	s0, [sp, #0x60]
     7c4: bd402be1     	ldr	s1, [sp, #0x28]
     7c8: bd4187e2     	ldr	s2, [sp, #0x184]
     7cc: 1f010800     	fmadd	s0, s0, s1, s2
     7d0: bd0187e0     	str	s0, [sp, #0x184]
     7d4: bd4063e0     	ldr	s0, [sp, #0x60]
     7d8: bd4027e1     	ldr	s1, [sp, #0x24]
     7dc: bd4183e2     	ldr	s2, [sp, #0x180]
     7e0: 1f010800     	fmadd	s0, s0, s1, s2
     7e4: bd0183e0     	str	s0, [sp, #0x180]
     7e8: bd4063e0     	ldr	s0, [sp, #0x60]
     7ec: bd4023e1     	ldr	s1, [sp, #0x20]
     7f0: bd417fe2     	ldr	s2, [sp, #0x17c]
     7f4: 1f010800     	fmadd	s0, s0, s1, s2
     7f8: bd017fe0     	str	s0, [sp, #0x17c]
     7fc: bd4063e0     	ldr	s0, [sp, #0x60]
     800: bd401fe1     	ldr	s1, [sp, #0x1c]
     804: bd417be2     	ldr	s2, [sp, #0x178]
     808: 1f010800     	fmadd	s0, s0, s1, s2
     80c: bd017be0     	str	s0, [sp, #0x178]
     810: bd4063e0     	ldr	s0, [sp, #0x60]
     814: bd401be1     	ldr	s1, [sp, #0x18]
     818: bd4177e2     	ldr	s2, [sp, #0x174]
     81c: 1f010800     	fmadd	s0, s0, s1, s2
     820: bd0177e0     	str	s0, [sp, #0x174]
     824: bd4063e0     	ldr	s0, [sp, #0x60]
     828: bd4017e1     	ldr	s1, [sp, #0x14]
     82c: bd4173e2     	ldr	s2, [sp, #0x170]
     830: 1f010800     	fmadd	s0, s0, s1, s2
     834: bd0173e0     	str	s0, [sp, #0x170]
     838: bd4063e0     	ldr	s0, [sp, #0x60]
     83c: bd4013e1     	ldr	s1, [sp, #0x10]
     840: bd416fe2     	ldr	s2, [sp, #0x16c]
     844: 1f010800     	fmadd	s0, s0, s1, s2
     848: bd016fe0     	str	s0, [sp, #0x16c]
     84c: bd405fe0     	ldr	s0, [sp, #0x5c]
     850: bd404fe1     	ldr	s1, [sp, #0x4c]
     854: bd416be2     	ldr	s2, [sp, #0x168]
     858: 1f010800     	fmadd	s0, s0, s1, s2
     85c: bd016be0     	str	s0, [sp, #0x168]
     860: bd405fe0     	ldr	s0, [sp, #0x5c]
     864: bd404be1     	ldr	s1, [sp, #0x48]
     868: bd4167e2     	ldr	s2, [sp, #0x164]
     86c: 1f010800     	fmadd	s0, s0, s1, s2
     870: bd0167e0     	str	s0, [sp, #0x164]
     874: bd405fe0     	ldr	s0, [sp, #0x5c]
     878: bd4047e1     	ldr	s1, [sp, #0x44]
     87c: bd4163e2     	ldr	s2, [sp, #0x160]
     880: 1f010800     	fmadd	s0, s0, s1, s2
     884: bd0163e0     	str	s0, [sp, #0x160]
     888: bd405fe0     	ldr	s0, [sp, #0x5c]
     88c: bd4043e1     	ldr	s1, [sp, #0x40]
     890: bd415fe2     	ldr	s2, [sp, #0x15c]
     894: 1f010800     	fmadd	s0, s0, s1, s2
     898: bd015fe0     	str	s0, [sp, #0x15c]
     89c: bd405fe0     	ldr	s0, [sp, #0x5c]
     8a0: bd403fe1     	ldr	s1, [sp, #0x3c]
     8a4: bd415be2     	ldr	s2, [sp, #0x158]
     8a8: 1f010800     	fmadd	s0, s0, s1, s2
     8ac: bd015be0     	str	s0, [sp, #0x158]
     8b0: bd405fe0     	ldr	s0, [sp, #0x5c]
     8b4: bd403be1     	ldr	s1, [sp, #0x38]
     8b8: bd4157e2     	ldr	s2, [sp, #0x154]
     8bc: 1f010800     	fmadd	s0, s0, s1, s2
     8c0: bd0157e0     	str	s0, [sp, #0x154]
     8c4: bd405fe0     	ldr	s0, [sp, #0x5c]
     8c8: bd4037e1     	ldr	s1, [sp, #0x34]
     8cc: bd4153e2     	ldr	s2, [sp, #0x150]
     8d0: 1f010800     	fmadd	s0, s0, s1, s2
     8d4: bd0153e0     	str	s0, [sp, #0x150]
     8d8: bd405fe0     	ldr	s0, [sp, #0x5c]
     8dc: bd4033e1     	ldr	s1, [sp, #0x30]
     8e0: bd414fe2     	ldr	s2, [sp, #0x14c]
     8e4: 1f010800     	fmadd	s0, s0, s1, s2
     8e8: bd014fe0     	str	s0, [sp, #0x14c]
     8ec: bd405fe0     	ldr	s0, [sp, #0x5c]
     8f0: bd402fe1     	ldr	s1, [sp, #0x2c]
     8f4: bd414be2     	ldr	s2, [sp, #0x148]
     8f8: 1f010800     	fmadd	s0, s0, s1, s2
     8fc: bd014be0     	str	s0, [sp, #0x148]
     900: bd405fe0     	ldr	s0, [sp, #0x5c]
     904: bd402be1     	ldr	s1, [sp, #0x28]
     908: bd4147e2     	ldr	s2, [sp, #0x144]
     90c: 1f010800     	fmadd	s0, s0, s1, s2
     910: bd0147e0     	str	s0, [sp, #0x144]
     914: bd405fe0     	ldr	s0, [sp, #0x5c]
     918: bd4027e1     	ldr	s1, [sp, #0x24]
     91c: bd4143e2     	ldr	s2, [sp, #0x140]
     920: 1f010800     	fmadd	s0, s0, s1, s2
     924: bd0143e0     	str	s0, [sp, #0x140]
     928: bd405fe0     	ldr	s0, [sp, #0x5c]
     92c: bd4023e1     	ldr	s1, [sp, #0x20]
     930: bd413fe2     	ldr	s2, [sp, #0x13c]
     934: 1f010800     	fmadd	s0, s0, s1, s2
     938: bd013fe0     	str	s0, [sp, #0x13c]
     93c: bd405fe0     	ldr	s0, [sp, #0x5c]
     940: bd401fe1     	ldr	s1, [sp, #0x1c]
     944: bd413be2     	ldr	s2, [sp, #0x138]
     948: 1f010800     	fmadd	s0, s0, s1, s2
     94c: bd013be0     	str	s0, [sp, #0x138]
     950: bd405fe0     	ldr	s0, [sp, #0x5c]
     954: bd401be1     	ldr	s1, [sp, #0x18]
     958: bd4137e2     	ldr	s2, [sp, #0x134]
     95c: 1f010800     	fmadd	s0, s0, s1, s2
     960: bd0137e0     	str	s0, [sp, #0x134]
     964: bd405fe0     	ldr	s0, [sp, #0x5c]
     968: bd4017e1     	ldr	s1, [sp, #0x14]
     96c: bd4133e2     	ldr	s2, [sp, #0x130]
     970: 1f010800     	fmadd	s0, s0, s1, s2
     974: bd0133e0     	str	s0, [sp, #0x130]
     978: bd405fe0     	ldr	s0, [sp, #0x5c]
     97c: bd4013e1     	ldr	s1, [sp, #0x10]
     980: bd412fe2     	ldr	s2, [sp, #0x12c]
     984: 1f010800     	fmadd	s0, s0, s1, s2
     988: bd012fe0     	str	s0, [sp, #0x12c]
     98c: bd405be0     	ldr	s0, [sp, #0x58]
     990: bd404fe1     	ldr	s1, [sp, #0x4c]
     994: bd412be2     	ldr	s2, [sp, #0x128]
     998: 1f010800     	fmadd	s0, s0, s1, s2
     99c: bd012be0     	str	s0, [sp, #0x128]
     9a0: bd405be0     	ldr	s0, [sp, #0x58]
     9a4: bd404be1     	ldr	s1, [sp, #0x48]
     9a8: bd4127e2     	ldr	s2, [sp, #0x124]
     9ac: 1f010800     	fmadd	s0, s0, s1, s2
     9b0: bd0127e0     	str	s0, [sp, #0x124]
     9b4: bd405be0     	ldr	s0, [sp, #0x58]
     9b8: bd4047e1     	ldr	s1, [sp, #0x44]
     9bc: bd4123e2     	ldr	s2, [sp, #0x120]
     9c0: 1f010800     	fmadd	s0, s0, s1, s2
     9c4: bd0123e0     	str	s0, [sp, #0x120]
     9c8: bd405be0     	ldr	s0, [sp, #0x58]
     9cc: bd4043e1     	ldr	s1, [sp, #0x40]
     9d0: bd411fe2     	ldr	s2, [sp, #0x11c]
     9d4: 1f010800     	fmadd	s0, s0, s1, s2
     9d8: bd011fe0     	str	s0, [sp, #0x11c]
     9dc: bd405be0     	ldr	s0, [sp, #0x58]
     9e0: bd403fe1     	ldr	s1, [sp, #0x3c]
     9e4: bd411be2     	ldr	s2, [sp, #0x118]
     9e8: 1f010800     	fmadd	s0, s0, s1, s2
     9ec: bd011be0     	str	s0, [sp, #0x118]
     9f0: bd405be0     	ldr	s0, [sp, #0x58]
     9f4: bd403be1     	ldr	s1, [sp, #0x38]
     9f8: bd4117e2     	ldr	s2, [sp, #0x114]
     9fc: 1f010800     	fmadd	s0, s0, s1, s2
     a00: bd0117e0     	str	s0, [sp, #0x114]
     a04: bd405be0     	ldr	s0, [sp, #0x58]
     a08: bd4037e1     	ldr	s1, [sp, #0x34]
     a0c: bd4113e2     	ldr	s2, [sp, #0x110]
     a10: 1f010800     	fmadd	s0, s0, s1, s2
     a14: bd0113e0     	str	s0, [sp, #0x110]
     a18: bd405be0     	ldr	s0, [sp, #0x58]
     a1c: bd4033e1     	ldr	s1, [sp, #0x30]
     a20: bd410fe2     	ldr	s2, [sp, #0x10c]
     a24: 1f010800     	fmadd	s0, s0, s1, s2
     a28: bd010fe0     	str	s0, [sp, #0x10c]
     a2c: bd405be0     	ldr	s0, [sp, #0x58]
     a30: bd402fe1     	ldr	s1, [sp, #0x2c]
     a34: bd410be2     	ldr	s2, [sp, #0x108]
     a38: 1f010800     	fmadd	s0, s0, s1, s2
     a3c: bd010be0     	str	s0, [sp, #0x108]
     a40: bd405be0     	ldr	s0, [sp, #0x58]
     a44: bd402be1     	ldr	s1, [sp, #0x28]
     a48: bd4107e2     	ldr	s2, [sp, #0x104]
     a4c: 1f010800     	fmadd	s0, s0, s1, s2
     a50: bd0107e0     	str	s0, [sp, #0x104]
     a54: bd405be0     	ldr	s0, [sp, #0x58]
     a58: bd4027e1     	ldr	s1, [sp, #0x24]
     a5c: bd4103e2     	ldr	s2, [sp, #0x100]
     a60: 1f010800     	fmadd	s0, s0, s1, s2
     a64: bd0103e0     	str	s0, [sp, #0x100]
     a68: bd405be0     	ldr	s0, [sp, #0x58]
     a6c: bd4023e1     	ldr	s1, [sp, #0x20]
     a70: bd40ffe2     	ldr	s2, [sp, #0xfc]
     a74: 1f010800     	fmadd	s0, s0, s1, s2
     a78: bd00ffe0     	str	s0, [sp, #0xfc]
     a7c: bd405be0     	ldr	s0, [sp, #0x58]
     a80: bd401fe1     	ldr	s1, [sp, #0x1c]
     a84: bd40fbe2     	ldr	s2, [sp, #0xf8]
     a88: 1f010800     	fmadd	s0, s0, s1, s2
     a8c: bd00fbe0     	str	s0, [sp, #0xf8]
     a90: bd405be0     	ldr	s0, [sp, #0x58]
     a94: bd401be1     	ldr	s1, [sp, #0x18]
     a98: bd40f7e2     	ldr	s2, [sp, #0xf4]
     a9c: 1f010800     	fmadd	s0, s0, s1, s2
     aa0: bd00f7e0     	str	s0, [sp, #0xf4]
     aa4: bd405be0     	ldr	s0, [sp, #0x58]
     aa8: bd4017e1     	ldr	s1, [sp, #0x14]
     aac: bd40f3e2     	ldr	s2, [sp, #0xf0]
     ab0: 1f010800     	fmadd	s0, s0, s1, s2
     ab4: bd00f3e0     	str	s0, [sp, #0xf0]
     ab8: bd405be0     	ldr	s0, [sp, #0x58]
     abc: bd4013e1     	ldr	s1, [sp, #0x10]
     ac0: bd40efe2     	ldr	s2, [sp, #0xec]
     ac4: 1f010800     	fmadd	s0, s0, s1, s2
     ac8: bd00efe0     	str	s0, [sp, #0xec]
     acc: bd4057e0     	ldr	s0, [sp, #0x54]
     ad0: bd404fe1     	ldr	s1, [sp, #0x4c]
     ad4: bd40ebe2     	ldr	s2, [sp, #0xe8]
     ad8: 1f010800     	fmadd	s0, s0, s1, s2
     adc: bd00ebe0     	str	s0, [sp, #0xe8]
     ae0: bd4057e0     	ldr	s0, [sp, #0x54]
     ae4: bd404be1     	ldr	s1, [sp, #0x48]
     ae8: bd40e7e2     	ldr	s2, [sp, #0xe4]
     aec: 1f010800     	fmadd	s0, s0, s1, s2
     af0: bd00e7e0     	str	s0, [sp, #0xe4]
     af4: bd4057e0     	ldr	s0, [sp, #0x54]
     af8: bd4047e1     	ldr	s1, [sp, #0x44]
     afc: bd40e3e2     	ldr	s2, [sp, #0xe0]
     b00: 1f010800     	fmadd	s0, s0, s1, s2
     b04: bd00e3e0     	str	s0, [sp, #0xe0]
     b08: bd4057e0     	ldr	s0, [sp, #0x54]
     b0c: bd4043e1     	ldr	s1, [sp, #0x40]
     b10: bd40dfe2     	ldr	s2, [sp, #0xdc]
     b14: 1f010800     	fmadd	s0, s0, s1, s2
     b18: bd00dfe0     	str	s0, [sp, #0xdc]
     b1c: bd4057e0     	ldr	s0, [sp, #0x54]
     b20: bd403fe1     	ldr	s1, [sp, #0x3c]
     b24: bd40dbe2     	ldr	s2, [sp, #0xd8]
     b28: 1f010800     	fmadd	s0, s0, s1, s2
     b2c: bd00dbe0     	str	s0, [sp, #0xd8]
     b30: bd4057e0     	ldr	s0, [sp, #0x54]
     b34: bd403be1     	ldr	s1, [sp, #0x38]
     b38: bd40d7e2     	ldr	s2, [sp, #0xd4]
     b3c: 1f010800     	fmadd	s0, s0, s1, s2
     b40: bd00d7e0     	str	s0, [sp, #0xd4]
     b44: bd4057e0     	ldr	s0, [sp, #0x54]
     b48: bd4037e1     	ldr	s1, [sp, #0x34]
     b4c: bd40d3e2     	ldr	s2, [sp, #0xd0]
     b50: 1f010800     	fmadd	s0, s0, s1, s2
     b54: bd00d3e0     	str	s0, [sp, #0xd0]
     b58: bd4057e0     	ldr	s0, [sp, #0x54]
     b5c: bd4033e1     	ldr	s1, [sp, #0x30]
     b60: bd40cfe2     	ldr	s2, [sp, #0xcc]
     b64: 1f010800     	fmadd	s0, s0, s1, s2
     b68: bd00cfe0     	str	s0, [sp, #0xcc]
     b6c: bd4057e0     	ldr	s0, [sp, #0x54]
     b70: bd402fe1     	ldr	s1, [sp, #0x2c]
     b74: bd40cbe2     	ldr	s2, [sp, #0xc8]
     b78: 1f010800     	fmadd	s0, s0, s1, s2
     b7c: bd00cbe0     	str	s0, [sp, #0xc8]
     b80: bd4057e0     	ldr	s0, [sp, #0x54]
     b84: bd402be1     	ldr	s1, [sp, #0x28]
     b88: bd40c7e2     	ldr	s2, [sp, #0xc4]
     b8c: 1f010800     	fmadd	s0, s0, s1, s2
     b90: bd00c7e0     	str	s0, [sp, #0xc4]
     b94: bd4057e0     	ldr	s0, [sp, #0x54]
     b98: bd4027e1     	ldr	s1, [sp, #0x24]
     b9c: bd40c3e2     	ldr	s2, [sp, #0xc0]
     ba0: 1f010800     	fmadd	s0, s0, s1, s2
     ba4: bd00c3e0     	str	s0, [sp, #0xc0]
     ba8: bd4057e0     	ldr	s0, [sp, #0x54]
     bac: bd4023e1     	ldr	s1, [sp, #0x20]
     bb0: bd40bfe2     	ldr	s2, [sp, #0xbc]
     bb4: 1f010800     	fmadd	s0, s0, s1, s2
     bb8: bd00bfe0     	str	s0, [sp, #0xbc]
     bbc: bd4057e0     	ldr	s0, [sp, #0x54]
     bc0: bd401fe1     	ldr	s1, [sp, #0x1c]
     bc4: bd40bbe2     	ldr	s2, [sp, #0xb8]
     bc8: 1f010800     	fmadd	s0, s0, s1, s2
     bcc: bd00bbe0     	str	s0, [sp, #0xb8]
     bd0: bd4057e0     	ldr	s0, [sp, #0x54]
     bd4: bd401be1     	ldr	s1, [sp, #0x18]
     bd8: bd40b7e2     	ldr	s2, [sp, #0xb4]
     bdc: 1f010800     	fmadd	s0, s0, s1, s2
     be0: bd00b7e0     	str	s0, [sp, #0xb4]
     be4: bd4057e0     	ldr	s0, [sp, #0x54]
     be8: bd4017e1     	ldr	s1, [sp, #0x14]
     bec: bd40b3e2     	ldr	s2, [sp, #0xb0]
     bf0: 1f010800     	fmadd	s0, s0, s1, s2
     bf4: bd00b3e0     	str	s0, [sp, #0xb0]
     bf8: bd4057e0     	ldr	s0, [sp, #0x54]
     bfc: bd4013e1     	ldr	s1, [sp, #0x10]
     c00: bd40afe2     	ldr	s2, [sp, #0xac]
     c04: 1f010800     	fmadd	s0, s0, s1, s2
     c08: bd00afe0     	str	s0, [sp, #0xac]
     c0c: bd4053e0     	ldr	s0, [sp, #0x50]
     c10: bd404fe1     	ldr	s1, [sp, #0x4c]
     c14: bd40abe2     	ldr	s2, [sp, #0xa8]
     c18: 1f010800     	fmadd	s0, s0, s1, s2
     c1c: bd00abe0     	str	s0, [sp, #0xa8]
     c20: bd4053e0     	ldr	s0, [sp, #0x50]
     c24: bd404be1     	ldr	s1, [sp, #0x48]
     c28: bd40a7e2     	ldr	s2, [sp, #0xa4]
     c2c: 1f010800     	fmadd	s0, s0, s1, s2
     c30: bd00a7e0     	str	s0, [sp, #0xa4]
     c34: bd4053e0     	ldr	s0, [sp, #0x50]
     c38: bd4047e1     	ldr	s1, [sp, #0x44]
     c3c: bd40a3e2     	ldr	s2, [sp, #0xa0]
     c40: 1f010800     	fmadd	s0, s0, s1, s2
     c44: bd00a3e0     	str	s0, [sp, #0xa0]
     c48: bd4053e0     	ldr	s0, [sp, #0x50]
     c4c: bd4043e1     	ldr	s1, [sp, #0x40]
     c50: bd409fe2     	ldr	s2, [sp, #0x9c]
     c54: 1f010800     	fmadd	s0, s0, s1, s2
     c58: bd009fe0     	str	s0, [sp, #0x9c]
     c5c: bd4053e0     	ldr	s0, [sp, #0x50]
     c60: bd403fe1     	ldr	s1, [sp, #0x3c]
     c64: bd409be2     	ldr	s2, [sp, #0x98]
     c68: 1f010800     	fmadd	s0, s0, s1, s2
     c6c: bd009be0     	str	s0, [sp, #0x98]
     c70: bd4053e0     	ldr	s0, [sp, #0x50]
     c74: bd403be1     	ldr	s1, [sp, #0x38]
     c78: bd4097e2     	ldr	s2, [sp, #0x94]
     c7c: 1f010800     	fmadd	s0, s0, s1, s2
     c80: bd0097e0     	str	s0, [sp, #0x94]
     c84: bd4053e0     	ldr	s0, [sp, #0x50]
     c88: bd4037e1     	ldr	s1, [sp, #0x34]
     c8c: bd4093e2     	ldr	s2, [sp, #0x90]
     c90: 1f010800     	fmadd	s0, s0, s1, s2
     c94: bd0093e0     	str	s0, [sp, #0x90]
     c98: bd4053e0     	ldr	s0, [sp, #0x50]
     c9c: bd4033e1     	ldr	s1, [sp, #0x30]
     ca0: bd408fe2     	ldr	s2, [sp, #0x8c]
     ca4: 1f010800     	fmadd	s0, s0, s1, s2
     ca8: bd008fe0     	str	s0, [sp, #0x8c]
     cac: bd4053e0     	ldr	s0, [sp, #0x50]
     cb0: bd402fe1     	ldr	s1, [sp, #0x2c]
     cb4: bd408be2     	ldr	s2, [sp, #0x88]
     cb8: 1f010800     	fmadd	s0, s0, s1, s2
     cbc: bd008be0     	str	s0, [sp, #0x88]
     cc0: bd4053e0     	ldr	s0, [sp, #0x50]
     cc4: bd402be1     	ldr	s1, [sp, #0x28]
     cc8: bd4087e2     	ldr	s2, [sp, #0x84]
     ccc: 1f010800     	fmadd	s0, s0, s1, s2
     cd0: bd0087e0     	str	s0, [sp, #0x84]
     cd4: bd4053e0     	ldr	s0, [sp, #0x50]
     cd8: bd4027e1     	ldr	s1, [sp, #0x24]
     cdc: bd4083e2     	ldr	s2, [sp, #0x80]
     ce0: 1f010800     	fmadd	s0, s0, s1, s2
     ce4: bd0083e0     	str	s0, [sp, #0x80]
     ce8: bd4053e0     	ldr	s0, [sp, #0x50]
     cec: bd4023e1     	ldr	s1, [sp, #0x20]
     cf0: bd407fe2     	ldr	s2, [sp, #0x7c]
     cf4: 1f010800     	fmadd	s0, s0, s1, s2
     cf8: bd007fe0     	str	s0, [sp, #0x7c]
     cfc: bd4053e0     	ldr	s0, [sp, #0x50]
     d00: bd401fe1     	ldr	s1, [sp, #0x1c]
     d04: bd407be2     	ldr	s2, [sp, #0x78]
     d08: 1f010800     	fmadd	s0, s0, s1, s2
     d0c: bd007be0     	str	s0, [sp, #0x78]
     d10: bd4053e0     	ldr	s0, [sp, #0x50]
     d14: bd401be1     	ldr	s1, [sp, #0x18]
     d18: bd4077e2     	ldr	s2, [sp, #0x74]
     d1c: 1f010800     	fmadd	s0, s0, s1, s2
     d20: bd0077e0     	str	s0, [sp, #0x74]
     d24: bd4053e0     	ldr	s0, [sp, #0x50]
     d28: bd4017e1     	ldr	s1, [sp, #0x14]
     d2c: bd4073e2     	ldr	s2, [sp, #0x70]
     d30: 1f010800     	fmadd	s0, s0, s1, s2
     d34: bd0073e0     	str	s0, [sp, #0x70]
     d38: bd4053e0     	ldr	s0, [sp, #0x50]
     d3c: bd4013e1     	ldr	s1, [sp, #0x10]
     d40: bd406fe2     	ldr	s2, [sp, #0x6c]
     d44: 1f010800     	fmadd	s0, s0, s1, s2
     d48: bd006fe0     	str	s0, [sp, #0x6c]
     d4c: 14000001     	b	0xd50 <sgemm_micro_6x16_varK+0xbcc>
     d50: b9406be8     	ldr	w8, [sp, #0x68]
     d54: 11000508     	add	w8, w8, #0x1
     d58: b9006be8     	str	w8, [sp, #0x68]
     d5c: 17fffd77     	b	0x338 <sgemm_micro_6x16_varK+0x1b4>
     d60: bd41ebe0     	ldr	s0, [sp, #0x1e8]
     d64: f940fbe8     	ldr	x8, [sp, #0x1f0]
     d68: b941efe9     	ldr	w9, [sp, #0x1ec]
     d6c: 2a1f03ee     	mov	w14, wzr
     d70: 1b097dc9     	mul	w9, w14, w9
     d74: 11000129     	add	w9, w9, #0x0
     d78: bc29d900     	str	s0, [x8, w9, sxtw #2]
     d7c: bd41e7e0     	ldr	s0, [sp, #0x1e4]
     d80: f940fbe8     	ldr	x8, [sp, #0x1f0]
     d84: b941efe9     	ldr	w9, [sp, #0x1ec]
     d88: 1b097dc9     	mul	w9, w14, w9
     d8c: 5280002d     	mov	w13, #0x1               // =1
     d90: 11000529     	add	w9, w9, #0x1
     d94: bc29d900     	str	s0, [x8, w9, sxtw #2]
     d98: bd41e3e0     	ldr	s0, [sp, #0x1e0]
     d9c: f940fbe8     	ldr	x8, [sp, #0x1f0]
     da0: b941efe9     	ldr	w9, [sp, #0x1ec]
     da4: 1b097dc9     	mul	w9, w14, w9
     da8: 5280004c     	mov	w12, #0x2               // =2
     dac: 11000929     	add	w9, w9, #0x2
     db0: bc29d900     	str	s0, [x8, w9, sxtw #2]
     db4: bd41dfe0     	ldr	s0, [sp, #0x1dc]
     db8: f940fbe8     	ldr	x8, [sp, #0x1f0]
     dbc: b941efe9     	ldr	w9, [sp, #0x1ec]
     dc0: 1b097dc9     	mul	w9, w14, w9
     dc4: 5280006b     	mov	w11, #0x3               // =3
     dc8: 11000d29     	add	w9, w9, #0x3
     dcc: bc29d900     	str	s0, [x8, w9, sxtw #2]
     dd0: bd41dbe0     	ldr	s0, [sp, #0x1d8]
     dd4: f940fbe8     	ldr	x8, [sp, #0x1f0]
     dd8: b941efe9     	ldr	w9, [sp, #0x1ec]
     ddc: 1b097dc9     	mul	w9, w14, w9
     de0: 5280008a     	mov	w10, #0x4               // =4
     de4: 11001129     	add	w9, w9, #0x4
     de8: bc29d900     	str	s0, [x8, w9, sxtw #2]
     dec: bd41d7e0     	ldr	s0, [sp, #0x1d4]
     df0: f940fbe8     	ldr	x8, [sp, #0x1f0]
     df4: b941efe9     	ldr	w9, [sp, #0x1ec]
     df8: 1b097dcf     	mul	w15, w14, w9
     dfc: 528000a9     	mov	w9, #0x5                // =5
     e00: 110015ef     	add	w15, w15, #0x5
     e04: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     e08: bd41d3e0     	ldr	s0, [sp, #0x1d0]
     e0c: f940fbe8     	ldr	x8, [sp, #0x1f0]
     e10: b941efef     	ldr	w15, [sp, #0x1ec]
     e14: 1b0f7dcf     	mul	w15, w14, w15
     e18: 110019ef     	add	w15, w15, #0x6
     e1c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     e20: bd41cfe0     	ldr	s0, [sp, #0x1cc]
     e24: f940fbe8     	ldr	x8, [sp, #0x1f0]
     e28: b941efef     	ldr	w15, [sp, #0x1ec]
     e2c: 1b0f7dcf     	mul	w15, w14, w15
     e30: 11001def     	add	w15, w15, #0x7
     e34: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     e38: bd41cbe0     	ldr	s0, [sp, #0x1c8]
     e3c: f940fbe8     	ldr	x8, [sp, #0x1f0]
     e40: b941efef     	ldr	w15, [sp, #0x1ec]
     e44: 1b0f7dcf     	mul	w15, w14, w15
     e48: 110021ef     	add	w15, w15, #0x8
     e4c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     e50: bd41c7e0     	ldr	s0, [sp, #0x1c4]
     e54: f940fbe8     	ldr	x8, [sp, #0x1f0]
     e58: b941efef     	ldr	w15, [sp, #0x1ec]
     e5c: 1b0f7dcf     	mul	w15, w14, w15
     e60: 110025ef     	add	w15, w15, #0x9
     e64: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     e68: bd41c3e0     	ldr	s0, [sp, #0x1c0]
     e6c: f940fbe8     	ldr	x8, [sp, #0x1f0]
     e70: b941efef     	ldr	w15, [sp, #0x1ec]
     e74: 1b0f7dcf     	mul	w15, w14, w15
     e78: 110029ef     	add	w15, w15, #0xa
     e7c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     e80: bd41bfe0     	ldr	s0, [sp, #0x1bc]
     e84: f940fbe8     	ldr	x8, [sp, #0x1f0]
     e88: b941efef     	ldr	w15, [sp, #0x1ec]
     e8c: 1b0f7dcf     	mul	w15, w14, w15
     e90: 11002def     	add	w15, w15, #0xb
     e94: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     e98: bd41bbe0     	ldr	s0, [sp, #0x1b8]
     e9c: f940fbe8     	ldr	x8, [sp, #0x1f0]
     ea0: b941efef     	ldr	w15, [sp, #0x1ec]
     ea4: 1b0f7dcf     	mul	w15, w14, w15
     ea8: 110031ef     	add	w15, w15, #0xc
     eac: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     eb0: bd41b7e0     	ldr	s0, [sp, #0x1b4]
     eb4: f940fbe8     	ldr	x8, [sp, #0x1f0]
     eb8: b941efef     	ldr	w15, [sp, #0x1ec]
     ebc: 1b0f7dcf     	mul	w15, w14, w15
     ec0: 110035ef     	add	w15, w15, #0xd
     ec4: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     ec8: bd41b3e0     	ldr	s0, [sp, #0x1b0]
     ecc: f940fbe8     	ldr	x8, [sp, #0x1f0]
     ed0: b941efef     	ldr	w15, [sp, #0x1ec]
     ed4: 1b0f7dcf     	mul	w15, w14, w15
     ed8: 110039ef     	add	w15, w15, #0xe
     edc: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     ee0: bd41afe0     	ldr	s0, [sp, #0x1ac]
     ee4: f940fbe8     	ldr	x8, [sp, #0x1f0]
     ee8: b941efef     	ldr	w15, [sp, #0x1ec]
     eec: 1b0f7dce     	mul	w14, w14, w15
     ef0: 11003dce     	add	w14, w14, #0xf
     ef4: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     ef8: bd41abe0     	ldr	s0, [sp, #0x1a8]
     efc: f940fbe8     	ldr	x8, [sp, #0x1f0]
     f00: b941efee     	ldr	w14, [sp, #0x1ec]
     f04: 1b0e7dae     	mul	w14, w13, w14
     f08: 110001ce     	add	w14, w14, #0x0
     f0c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     f10: bd41a7e0     	ldr	s0, [sp, #0x1a4]
     f14: f940fbe8     	ldr	x8, [sp, #0x1f0]
     f18: b941efee     	ldr	w14, [sp, #0x1ec]
     f1c: 1b0e7dae     	mul	w14, w13, w14
     f20: 110005ce     	add	w14, w14, #0x1
     f24: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     f28: bd41a3e0     	ldr	s0, [sp, #0x1a0]
     f2c: f940fbe8     	ldr	x8, [sp, #0x1f0]
     f30: b941efee     	ldr	w14, [sp, #0x1ec]
     f34: 1b0e7dae     	mul	w14, w13, w14
     f38: 110009ce     	add	w14, w14, #0x2
     f3c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     f40: bd419fe0     	ldr	s0, [sp, #0x19c]
     f44: f940fbe8     	ldr	x8, [sp, #0x1f0]
     f48: b941efee     	ldr	w14, [sp, #0x1ec]
     f4c: 1b0e7dae     	mul	w14, w13, w14
     f50: 11000dce     	add	w14, w14, #0x3
     f54: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     f58: bd419be0     	ldr	s0, [sp, #0x198]
     f5c: f940fbe8     	ldr	x8, [sp, #0x1f0]
     f60: b941efee     	ldr	w14, [sp, #0x1ec]
     f64: 1b0e7dae     	mul	w14, w13, w14
     f68: 110011ce     	add	w14, w14, #0x4
     f6c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     f70: bd4197e0     	ldr	s0, [sp, #0x194]
     f74: f940fbe8     	ldr	x8, [sp, #0x1f0]
     f78: b941efee     	ldr	w14, [sp, #0x1ec]
     f7c: 1b0e7dae     	mul	w14, w13, w14
     f80: 110015ce     	add	w14, w14, #0x5
     f84: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     f88: bd4193e0     	ldr	s0, [sp, #0x190]
     f8c: f940fbe8     	ldr	x8, [sp, #0x1f0]
     f90: b941efee     	ldr	w14, [sp, #0x1ec]
     f94: 1b0e7dae     	mul	w14, w13, w14
     f98: 110019ce     	add	w14, w14, #0x6
     f9c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     fa0: bd418fe0     	ldr	s0, [sp, #0x18c]
     fa4: f940fbe8     	ldr	x8, [sp, #0x1f0]
     fa8: b941efee     	ldr	w14, [sp, #0x1ec]
     fac: 1b0e7dae     	mul	w14, w13, w14
     fb0: 11001dce     	add	w14, w14, #0x7
     fb4: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     fb8: bd418be0     	ldr	s0, [sp, #0x188]
     fbc: f940fbe8     	ldr	x8, [sp, #0x1f0]
     fc0: b941efee     	ldr	w14, [sp, #0x1ec]
     fc4: 1b0e7dae     	mul	w14, w13, w14
     fc8: 110021ce     	add	w14, w14, #0x8
     fcc: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     fd0: bd4187e0     	ldr	s0, [sp, #0x184]
     fd4: f940fbe8     	ldr	x8, [sp, #0x1f0]
     fd8: b941efee     	ldr	w14, [sp, #0x1ec]
     fdc: 1b0e7dae     	mul	w14, w13, w14
     fe0: 110025ce     	add	w14, w14, #0x9
     fe4: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     fe8: bd4183e0     	ldr	s0, [sp, #0x180]
     fec: f940fbe8     	ldr	x8, [sp, #0x1f0]
     ff0: b941efee     	ldr	w14, [sp, #0x1ec]
     ff4: 1b0e7dae     	mul	w14, w13, w14
     ff8: 110029ce     	add	w14, w14, #0xa
     ffc: bc2ed900     	str	s0, [x8, w14, sxtw #2]
    1000: bd417fe0     	ldr	s0, [sp, #0x17c]
    1004: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1008: b941efee     	ldr	w14, [sp, #0x1ec]
    100c: 1b0e7dae     	mul	w14, w13, w14
    1010: 11002dce     	add	w14, w14, #0xb
    1014: bc2ed900     	str	s0, [x8, w14, sxtw #2]
    1018: bd417be0     	ldr	s0, [sp, #0x178]
    101c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1020: b941efee     	ldr	w14, [sp, #0x1ec]
    1024: 1b0e7dae     	mul	w14, w13, w14
    1028: 110031ce     	add	w14, w14, #0xc
    102c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
    1030: bd4177e0     	ldr	s0, [sp, #0x174]
    1034: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1038: b941efee     	ldr	w14, [sp, #0x1ec]
    103c: 1b0e7dae     	mul	w14, w13, w14
    1040: 110035ce     	add	w14, w14, #0xd
    1044: bc2ed900     	str	s0, [x8, w14, sxtw #2]
    1048: bd4173e0     	ldr	s0, [sp, #0x170]
    104c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1050: b941efee     	ldr	w14, [sp, #0x1ec]
    1054: 1b0e7dae     	mul	w14, w13, w14
    1058: 110039ce     	add	w14, w14, #0xe
    105c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
    1060: bd416fe0     	ldr	s0, [sp, #0x16c]
    1064: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1068: b941efee     	ldr	w14, [sp, #0x1ec]
    106c: 1b0e7dad     	mul	w13, w13, w14
    1070: 11003dad     	add	w13, w13, #0xf
    1074: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1078: bd416be0     	ldr	s0, [sp, #0x168]
    107c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1080: b941efed     	ldr	w13, [sp, #0x1ec]
    1084: 1b0d7d8d     	mul	w13, w12, w13
    1088: 110001ad     	add	w13, w13, #0x0
    108c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1090: bd4167e0     	ldr	s0, [sp, #0x164]
    1094: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1098: b941efed     	ldr	w13, [sp, #0x1ec]
    109c: 1b0d7d8d     	mul	w13, w12, w13
    10a0: 110005ad     	add	w13, w13, #0x1
    10a4: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    10a8: bd4163e0     	ldr	s0, [sp, #0x160]
    10ac: f940fbe8     	ldr	x8, [sp, #0x1f0]
    10b0: b941efed     	ldr	w13, [sp, #0x1ec]
    10b4: 1b0d7d8d     	mul	w13, w12, w13
    10b8: 110009ad     	add	w13, w13, #0x2
    10bc: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    10c0: bd415fe0     	ldr	s0, [sp, #0x15c]
    10c4: f940fbe8     	ldr	x8, [sp, #0x1f0]
    10c8: b941efed     	ldr	w13, [sp, #0x1ec]
    10cc: 1b0d7d8d     	mul	w13, w12, w13
    10d0: 11000dad     	add	w13, w13, #0x3
    10d4: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    10d8: bd415be0     	ldr	s0, [sp, #0x158]
    10dc: f940fbe8     	ldr	x8, [sp, #0x1f0]
    10e0: b941efed     	ldr	w13, [sp, #0x1ec]
    10e4: 1b0d7d8d     	mul	w13, w12, w13
    10e8: 110011ad     	add	w13, w13, #0x4
    10ec: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    10f0: bd4157e0     	ldr	s0, [sp, #0x154]
    10f4: f940fbe8     	ldr	x8, [sp, #0x1f0]
    10f8: b941efed     	ldr	w13, [sp, #0x1ec]
    10fc: 1b0d7d8d     	mul	w13, w12, w13
    1100: 110015ad     	add	w13, w13, #0x5
    1104: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1108: bd4153e0     	ldr	s0, [sp, #0x150]
    110c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1110: b941efed     	ldr	w13, [sp, #0x1ec]
    1114: 1b0d7d8d     	mul	w13, w12, w13
    1118: 110019ad     	add	w13, w13, #0x6
    111c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1120: bd414fe0     	ldr	s0, [sp, #0x14c]
    1124: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1128: b941efed     	ldr	w13, [sp, #0x1ec]
    112c: 1b0d7d8d     	mul	w13, w12, w13
    1130: 11001dad     	add	w13, w13, #0x7
    1134: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1138: bd414be0     	ldr	s0, [sp, #0x148]
    113c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1140: b941efed     	ldr	w13, [sp, #0x1ec]
    1144: 1b0d7d8d     	mul	w13, w12, w13
    1148: 110021ad     	add	w13, w13, #0x8
    114c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1150: bd4147e0     	ldr	s0, [sp, #0x144]
    1154: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1158: b941efed     	ldr	w13, [sp, #0x1ec]
    115c: 1b0d7d8d     	mul	w13, w12, w13
    1160: 110025ad     	add	w13, w13, #0x9
    1164: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1168: bd4143e0     	ldr	s0, [sp, #0x140]
    116c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1170: b941efed     	ldr	w13, [sp, #0x1ec]
    1174: 1b0d7d8d     	mul	w13, w12, w13
    1178: 110029ad     	add	w13, w13, #0xa
    117c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1180: bd413fe0     	ldr	s0, [sp, #0x13c]
    1184: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1188: b941efed     	ldr	w13, [sp, #0x1ec]
    118c: 1b0d7d8d     	mul	w13, w12, w13
    1190: 11002dad     	add	w13, w13, #0xb
    1194: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1198: bd413be0     	ldr	s0, [sp, #0x138]
    119c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    11a0: b941efed     	ldr	w13, [sp, #0x1ec]
    11a4: 1b0d7d8d     	mul	w13, w12, w13
    11a8: 110031ad     	add	w13, w13, #0xc
    11ac: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    11b0: bd4137e0     	ldr	s0, [sp, #0x134]
    11b4: f940fbe8     	ldr	x8, [sp, #0x1f0]
    11b8: b941efed     	ldr	w13, [sp, #0x1ec]
    11bc: 1b0d7d8d     	mul	w13, w12, w13
    11c0: 110035ad     	add	w13, w13, #0xd
    11c4: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    11c8: bd4133e0     	ldr	s0, [sp, #0x130]
    11cc: f940fbe8     	ldr	x8, [sp, #0x1f0]
    11d0: b941efed     	ldr	w13, [sp, #0x1ec]
    11d4: 1b0d7d8d     	mul	w13, w12, w13
    11d8: 110039ad     	add	w13, w13, #0xe
    11dc: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    11e0: bd412fe0     	ldr	s0, [sp, #0x12c]
    11e4: f940fbe8     	ldr	x8, [sp, #0x1f0]
    11e8: b941efed     	ldr	w13, [sp, #0x1ec]
    11ec: 1b0d7d8c     	mul	w12, w12, w13
    11f0: 11003d8c     	add	w12, w12, #0xf
    11f4: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    11f8: bd412be0     	ldr	s0, [sp, #0x128]
    11fc: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1200: b941efec     	ldr	w12, [sp, #0x1ec]
    1204: 1b0c7d6c     	mul	w12, w11, w12
    1208: 1100018c     	add	w12, w12, #0x0
    120c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1210: bd4127e0     	ldr	s0, [sp, #0x124]
    1214: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1218: b941efec     	ldr	w12, [sp, #0x1ec]
    121c: 1b0c7d6c     	mul	w12, w11, w12
    1220: 1100058c     	add	w12, w12, #0x1
    1224: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1228: bd4123e0     	ldr	s0, [sp, #0x120]
    122c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1230: b941efec     	ldr	w12, [sp, #0x1ec]
    1234: 1b0c7d6c     	mul	w12, w11, w12
    1238: 1100098c     	add	w12, w12, #0x2
    123c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1240: bd411fe0     	ldr	s0, [sp, #0x11c]
    1244: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1248: b941efec     	ldr	w12, [sp, #0x1ec]
    124c: 1b0c7d6c     	mul	w12, w11, w12
    1250: 11000d8c     	add	w12, w12, #0x3
    1254: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1258: bd411be0     	ldr	s0, [sp, #0x118]
    125c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1260: b941efec     	ldr	w12, [sp, #0x1ec]
    1264: 1b0c7d6c     	mul	w12, w11, w12
    1268: 1100118c     	add	w12, w12, #0x4
    126c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1270: bd4117e0     	ldr	s0, [sp, #0x114]
    1274: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1278: b941efec     	ldr	w12, [sp, #0x1ec]
    127c: 1b0c7d6c     	mul	w12, w11, w12
    1280: 1100158c     	add	w12, w12, #0x5
    1284: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1288: bd4113e0     	ldr	s0, [sp, #0x110]
    128c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1290: b941efec     	ldr	w12, [sp, #0x1ec]
    1294: 1b0c7d6c     	mul	w12, w11, w12
    1298: 1100198c     	add	w12, w12, #0x6
    129c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    12a0: bd410fe0     	ldr	s0, [sp, #0x10c]
    12a4: f940fbe8     	ldr	x8, [sp, #0x1f0]
    12a8: b941efec     	ldr	w12, [sp, #0x1ec]
    12ac: 1b0c7d6c     	mul	w12, w11, w12
    12b0: 11001d8c     	add	w12, w12, #0x7
    12b4: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    12b8: bd410be0     	ldr	s0, [sp, #0x108]
    12bc: f940fbe8     	ldr	x8, [sp, #0x1f0]
    12c0: b941efec     	ldr	w12, [sp, #0x1ec]
    12c4: 1b0c7d6c     	mul	w12, w11, w12
    12c8: 1100218c     	add	w12, w12, #0x8
    12cc: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    12d0: bd4107e0     	ldr	s0, [sp, #0x104]
    12d4: f940fbe8     	ldr	x8, [sp, #0x1f0]
    12d8: b941efec     	ldr	w12, [sp, #0x1ec]
    12dc: 1b0c7d6c     	mul	w12, w11, w12
    12e0: 1100258c     	add	w12, w12, #0x9
    12e4: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    12e8: bd4103e0     	ldr	s0, [sp, #0x100]
    12ec: f940fbe8     	ldr	x8, [sp, #0x1f0]
    12f0: b941efec     	ldr	w12, [sp, #0x1ec]
    12f4: 1b0c7d6c     	mul	w12, w11, w12
    12f8: 1100298c     	add	w12, w12, #0xa
    12fc: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1300: bd40ffe0     	ldr	s0, [sp, #0xfc]
    1304: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1308: b941efec     	ldr	w12, [sp, #0x1ec]
    130c: 1b0c7d6c     	mul	w12, w11, w12
    1310: 11002d8c     	add	w12, w12, #0xb
    1314: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1318: bd40fbe0     	ldr	s0, [sp, #0xf8]
    131c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1320: b941efec     	ldr	w12, [sp, #0x1ec]
    1324: 1b0c7d6c     	mul	w12, w11, w12
    1328: 1100318c     	add	w12, w12, #0xc
    132c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1330: bd40f7e0     	ldr	s0, [sp, #0xf4]
    1334: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1338: b941efec     	ldr	w12, [sp, #0x1ec]
    133c: 1b0c7d6c     	mul	w12, w11, w12
    1340: 1100358c     	add	w12, w12, #0xd
    1344: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1348: bd40f3e0     	ldr	s0, [sp, #0xf0]
    134c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1350: b941efec     	ldr	w12, [sp, #0x1ec]
    1354: 1b0c7d6c     	mul	w12, w11, w12
    1358: 1100398c     	add	w12, w12, #0xe
    135c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1360: bd40efe0     	ldr	s0, [sp, #0xec]
    1364: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1368: b941efec     	ldr	w12, [sp, #0x1ec]
    136c: 1b0c7d6b     	mul	w11, w11, w12
    1370: 11003d6b     	add	w11, w11, #0xf
    1374: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1378: bd40ebe0     	ldr	s0, [sp, #0xe8]
    137c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1380: b941efeb     	ldr	w11, [sp, #0x1ec]
    1384: 1b0b7d4b     	mul	w11, w10, w11
    1388: 1100016b     	add	w11, w11, #0x0
    138c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1390: bd40e7e0     	ldr	s0, [sp, #0xe4]
    1394: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1398: b941efeb     	ldr	w11, [sp, #0x1ec]
    139c: 1b0b7d4b     	mul	w11, w10, w11
    13a0: 1100056b     	add	w11, w11, #0x1
    13a4: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    13a8: bd40e3e0     	ldr	s0, [sp, #0xe0]
    13ac: f940fbe8     	ldr	x8, [sp, #0x1f0]
    13b0: b941efeb     	ldr	w11, [sp, #0x1ec]
    13b4: 1b0b7d4b     	mul	w11, w10, w11
    13b8: 1100096b     	add	w11, w11, #0x2
    13bc: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    13c0: bd40dfe0     	ldr	s0, [sp, #0xdc]
    13c4: f940fbe8     	ldr	x8, [sp, #0x1f0]
    13c8: b941efeb     	ldr	w11, [sp, #0x1ec]
    13cc: 1b0b7d4b     	mul	w11, w10, w11
    13d0: 11000d6b     	add	w11, w11, #0x3
    13d4: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    13d8: bd40dbe0     	ldr	s0, [sp, #0xd8]
    13dc: f940fbe8     	ldr	x8, [sp, #0x1f0]
    13e0: b941efeb     	ldr	w11, [sp, #0x1ec]
    13e4: 1b0b7d4b     	mul	w11, w10, w11
    13e8: 1100116b     	add	w11, w11, #0x4
    13ec: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    13f0: bd40d7e0     	ldr	s0, [sp, #0xd4]
    13f4: f940fbe8     	ldr	x8, [sp, #0x1f0]
    13f8: b941efeb     	ldr	w11, [sp, #0x1ec]
    13fc: 1b0b7d4b     	mul	w11, w10, w11
    1400: 1100156b     	add	w11, w11, #0x5
    1404: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1408: bd40d3e0     	ldr	s0, [sp, #0xd0]
    140c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1410: b941efeb     	ldr	w11, [sp, #0x1ec]
    1414: 1b0b7d4b     	mul	w11, w10, w11
    1418: 1100196b     	add	w11, w11, #0x6
    141c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1420: bd40cfe0     	ldr	s0, [sp, #0xcc]
    1424: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1428: b941efeb     	ldr	w11, [sp, #0x1ec]
    142c: 1b0b7d4b     	mul	w11, w10, w11
    1430: 11001d6b     	add	w11, w11, #0x7
    1434: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1438: bd40cbe0     	ldr	s0, [sp, #0xc8]
    143c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1440: b941efeb     	ldr	w11, [sp, #0x1ec]
    1444: 1b0b7d4b     	mul	w11, w10, w11
    1448: 1100216b     	add	w11, w11, #0x8
    144c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1450: bd40c7e0     	ldr	s0, [sp, #0xc4]
    1454: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1458: b941efeb     	ldr	w11, [sp, #0x1ec]
    145c: 1b0b7d4b     	mul	w11, w10, w11
    1460: 1100256b     	add	w11, w11, #0x9
    1464: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1468: bd40c3e0     	ldr	s0, [sp, #0xc0]
    146c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1470: b941efeb     	ldr	w11, [sp, #0x1ec]
    1474: 1b0b7d4b     	mul	w11, w10, w11
    1478: 1100296b     	add	w11, w11, #0xa
    147c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1480: bd40bfe0     	ldr	s0, [sp, #0xbc]
    1484: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1488: b941efeb     	ldr	w11, [sp, #0x1ec]
    148c: 1b0b7d4b     	mul	w11, w10, w11
    1490: 11002d6b     	add	w11, w11, #0xb
    1494: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1498: bd40bbe0     	ldr	s0, [sp, #0xb8]
    149c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    14a0: b941efeb     	ldr	w11, [sp, #0x1ec]
    14a4: 1b0b7d4b     	mul	w11, w10, w11
    14a8: 1100316b     	add	w11, w11, #0xc
    14ac: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    14b0: bd40b7e0     	ldr	s0, [sp, #0xb4]
    14b4: f940fbe8     	ldr	x8, [sp, #0x1f0]
    14b8: b941efeb     	ldr	w11, [sp, #0x1ec]
    14bc: 1b0b7d4b     	mul	w11, w10, w11
    14c0: 1100356b     	add	w11, w11, #0xd
    14c4: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    14c8: bd40b3e0     	ldr	s0, [sp, #0xb0]
    14cc: f940fbe8     	ldr	x8, [sp, #0x1f0]
    14d0: b941efeb     	ldr	w11, [sp, #0x1ec]
    14d4: 1b0b7d4b     	mul	w11, w10, w11
    14d8: 1100396b     	add	w11, w11, #0xe
    14dc: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    14e0: bd40afe0     	ldr	s0, [sp, #0xac]
    14e4: f940fbe8     	ldr	x8, [sp, #0x1f0]
    14e8: b941efeb     	ldr	w11, [sp, #0x1ec]
    14ec: 1b0b7d4a     	mul	w10, w10, w11
    14f0: 11003d4a     	add	w10, w10, #0xf
    14f4: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    14f8: bd40abe0     	ldr	s0, [sp, #0xa8]
    14fc: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1500: b941efea     	ldr	w10, [sp, #0x1ec]
    1504: 1b0a7d2a     	mul	w10, w9, w10
    1508: 1100014a     	add	w10, w10, #0x0
    150c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1510: bd40a7e0     	ldr	s0, [sp, #0xa4]
    1514: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1518: b941efea     	ldr	w10, [sp, #0x1ec]
    151c: 1b0a7d2a     	mul	w10, w9, w10
    1520: 1100054a     	add	w10, w10, #0x1
    1524: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1528: bd40a3e0     	ldr	s0, [sp, #0xa0]
    152c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1530: b941efea     	ldr	w10, [sp, #0x1ec]
    1534: 1b0a7d2a     	mul	w10, w9, w10
    1538: 1100094a     	add	w10, w10, #0x2
    153c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1540: bd409fe0     	ldr	s0, [sp, #0x9c]
    1544: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1548: b941efea     	ldr	w10, [sp, #0x1ec]
    154c: 1b0a7d2a     	mul	w10, w9, w10
    1550: 11000d4a     	add	w10, w10, #0x3
    1554: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1558: bd409be0     	ldr	s0, [sp, #0x98]
    155c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1560: b941efea     	ldr	w10, [sp, #0x1ec]
    1564: 1b0a7d2a     	mul	w10, w9, w10
    1568: 1100114a     	add	w10, w10, #0x4
    156c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1570: bd4097e0     	ldr	s0, [sp, #0x94]
    1574: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1578: b941efea     	ldr	w10, [sp, #0x1ec]
    157c: 1b0a7d2a     	mul	w10, w9, w10
    1580: 1100154a     	add	w10, w10, #0x5
    1584: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1588: bd4093e0     	ldr	s0, [sp, #0x90]
    158c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1590: b941efea     	ldr	w10, [sp, #0x1ec]
    1594: 1b0a7d2a     	mul	w10, w9, w10
    1598: 1100194a     	add	w10, w10, #0x6
    159c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    15a0: bd408fe0     	ldr	s0, [sp, #0x8c]
    15a4: f940fbe8     	ldr	x8, [sp, #0x1f0]
    15a8: b941efea     	ldr	w10, [sp, #0x1ec]
    15ac: 1b0a7d2a     	mul	w10, w9, w10
    15b0: 11001d4a     	add	w10, w10, #0x7
    15b4: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    15b8: bd408be0     	ldr	s0, [sp, #0x88]
    15bc: f940fbe8     	ldr	x8, [sp, #0x1f0]
    15c0: b941efea     	ldr	w10, [sp, #0x1ec]
    15c4: 1b0a7d2a     	mul	w10, w9, w10
    15c8: 1100214a     	add	w10, w10, #0x8
    15cc: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    15d0: bd4087e0     	ldr	s0, [sp, #0x84]
    15d4: f940fbe8     	ldr	x8, [sp, #0x1f0]
    15d8: b941efea     	ldr	w10, [sp, #0x1ec]
    15dc: 1b0a7d2a     	mul	w10, w9, w10
    15e0: 1100254a     	add	w10, w10, #0x9
    15e4: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    15e8: bd4083e0     	ldr	s0, [sp, #0x80]
    15ec: f940fbe8     	ldr	x8, [sp, #0x1f0]
    15f0: b941efea     	ldr	w10, [sp, #0x1ec]
    15f4: 1b0a7d2a     	mul	w10, w9, w10
    15f8: 1100294a     	add	w10, w10, #0xa
    15fc: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1600: bd407fe0     	ldr	s0, [sp, #0x7c]
    1604: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1608: b941efea     	ldr	w10, [sp, #0x1ec]
    160c: 1b0a7d2a     	mul	w10, w9, w10
    1610: 11002d4a     	add	w10, w10, #0xb
    1614: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1618: bd407be0     	ldr	s0, [sp, #0x78]
    161c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1620: b941efea     	ldr	w10, [sp, #0x1ec]
    1624: 1b0a7d2a     	mul	w10, w9, w10
    1628: 1100314a     	add	w10, w10, #0xc
    162c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1630: bd4077e0     	ldr	s0, [sp, #0x74]
    1634: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1638: b941efea     	ldr	w10, [sp, #0x1ec]
    163c: 1b0a7d2a     	mul	w10, w9, w10
    1640: 1100354a     	add	w10, w10, #0xd
    1644: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1648: bd4073e0     	ldr	s0, [sp, #0x70]
    164c: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1650: b941efea     	ldr	w10, [sp, #0x1ec]
    1654: 1b0a7d2a     	mul	w10, w9, w10
    1658: 1100394a     	add	w10, w10, #0xe
    165c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1660: bd406fe0     	ldr	s0, [sp, #0x6c]
    1664: f940fbe8     	ldr	x8, [sp, #0x1f0]
    1668: b941efea     	ldr	w10, [sp, #0x1ec]
    166c: 1b0a7d29     	mul	w9, w9, w10
    1670: 11003d29     	add	w9, w9, #0xf
    1674: bc29d900     	str	s0, [x8, w9, sxtw #2]
    1678: 910883ff     	add	sp, sp, #0x220
    167c: f84107fd     	ldr	x29, [sp], #0x10
    1680: d65f03c0     	ret
