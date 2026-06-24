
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
     188: d10843ff     	sub	sp, sp, #0x210
     18c: b9020fe0     	str	w0, [sp, #0x20c]
     190: f90103e1     	str	x1, [sp, #0x200]
     194: b901ffe2     	str	w2, [sp, #0x1fc]
     198: f900fbe3     	str	x3, [sp, #0x1f0]
     19c: b901efe4     	str	w4, [sp, #0x1ec]
     1a0: f900f3e5     	str	x5, [sp, #0x1e0]
     1a4: b901dfe6     	str	w6, [sp, #0x1dc]
     1a8: b901dbff     	str	wzr, [sp, #0x1d8]
     1ac: b901d7ff     	str	wzr, [sp, #0x1d4]
     1b0: b901d3ff     	str	wzr, [sp, #0x1d0]
     1b4: b901cfff     	str	wzr, [sp, #0x1cc]
     1b8: b901cbff     	str	wzr, [sp, #0x1c8]
     1bc: b901c7ff     	str	wzr, [sp, #0x1c4]
     1c0: b901c3ff     	str	wzr, [sp, #0x1c0]
     1c4: b901bfff     	str	wzr, [sp, #0x1bc]
     1c8: b901bbff     	str	wzr, [sp, #0x1b8]
     1cc: b901b7ff     	str	wzr, [sp, #0x1b4]
     1d0: b901b3ff     	str	wzr, [sp, #0x1b0]
     1d4: b901afff     	str	wzr, [sp, #0x1ac]
     1d8: b901abff     	str	wzr, [sp, #0x1a8]
     1dc: b901a7ff     	str	wzr, [sp, #0x1a4]
     1e0: b901a3ff     	str	wzr, [sp, #0x1a0]
     1e4: b9019fff     	str	wzr, [sp, #0x19c]
     1e8: b9019bff     	str	wzr, [sp, #0x198]
     1ec: b90197ff     	str	wzr, [sp, #0x194]
     1f0: b90193ff     	str	wzr, [sp, #0x190]
     1f4: b9018fff     	str	wzr, [sp, #0x18c]
     1f8: b9018bff     	str	wzr, [sp, #0x188]
     1fc: b90187ff     	str	wzr, [sp, #0x184]
     200: b90183ff     	str	wzr, [sp, #0x180]
     204: b9017fff     	str	wzr, [sp, #0x17c]
     208: b9017bff     	str	wzr, [sp, #0x178]
     20c: b90177ff     	str	wzr, [sp, #0x174]
     210: b90173ff     	str	wzr, [sp, #0x170]
     214: b9016fff     	str	wzr, [sp, #0x16c]
     218: b9016bff     	str	wzr, [sp, #0x168]
     21c: b90167ff     	str	wzr, [sp, #0x164]
     220: b90163ff     	str	wzr, [sp, #0x160]
     224: b9015fff     	str	wzr, [sp, #0x15c]
     228: b9015bff     	str	wzr, [sp, #0x158]
     22c: b90157ff     	str	wzr, [sp, #0x154]
     230: b90153ff     	str	wzr, [sp, #0x150]
     234: b9014fff     	str	wzr, [sp, #0x14c]
     238: b9014bff     	str	wzr, [sp, #0x148]
     23c: b90147ff     	str	wzr, [sp, #0x144]
     240: b90143ff     	str	wzr, [sp, #0x140]
     244: b9013fff     	str	wzr, [sp, #0x13c]
     248: b9013bff     	str	wzr, [sp, #0x138]
     24c: b90137ff     	str	wzr, [sp, #0x134]
     250: b90133ff     	str	wzr, [sp, #0x130]
     254: b9012fff     	str	wzr, [sp, #0x12c]
     258: b9012bff     	str	wzr, [sp, #0x128]
     25c: b90127ff     	str	wzr, [sp, #0x124]
     260: b90123ff     	str	wzr, [sp, #0x120]
     264: b9011fff     	str	wzr, [sp, #0x11c]
     268: b9011bff     	str	wzr, [sp, #0x118]
     26c: b90117ff     	str	wzr, [sp, #0x114]
     270: b90113ff     	str	wzr, [sp, #0x110]
     274: b9010fff     	str	wzr, [sp, #0x10c]
     278: b9010bff     	str	wzr, [sp, #0x108]
     27c: b90107ff     	str	wzr, [sp, #0x104]
     280: b90103ff     	str	wzr, [sp, #0x100]
     284: b900ffff     	str	wzr, [sp, #0xfc]
     288: b900fbff     	str	wzr, [sp, #0xf8]
     28c: b900f7ff     	str	wzr, [sp, #0xf4]
     290: b900f3ff     	str	wzr, [sp, #0xf0]
     294: b900efff     	str	wzr, [sp, #0xec]
     298: b900ebff     	str	wzr, [sp, #0xe8]
     29c: b900e7ff     	str	wzr, [sp, #0xe4]
     2a0: b900e3ff     	str	wzr, [sp, #0xe0]
     2a4: b900dfff     	str	wzr, [sp, #0xdc]
     2a8: b900dbff     	str	wzr, [sp, #0xd8]
     2ac: b900d7ff     	str	wzr, [sp, #0xd4]
     2b0: b900d3ff     	str	wzr, [sp, #0xd0]
     2b4: b900cfff     	str	wzr, [sp, #0xcc]
     2b8: b900cbff     	str	wzr, [sp, #0xc8]
     2bc: b900c7ff     	str	wzr, [sp, #0xc4]
     2c0: b900c3ff     	str	wzr, [sp, #0xc0]
     2c4: b900bfff     	str	wzr, [sp, #0xbc]
     2c8: b900bbff     	str	wzr, [sp, #0xb8]
     2cc: b900b7ff     	str	wzr, [sp, #0xb4]
     2d0: b900b3ff     	str	wzr, [sp, #0xb0]
     2d4: b900afff     	str	wzr, [sp, #0xac]
     2d8: b900abff     	str	wzr, [sp, #0xa8]
     2dc: b900a7ff     	str	wzr, [sp, #0xa4]
     2e0: b900a3ff     	str	wzr, [sp, #0xa0]
     2e4: b9009fff     	str	wzr, [sp, #0x9c]
     2e8: b9009bff     	str	wzr, [sp, #0x98]
     2ec: b90097ff     	str	wzr, [sp, #0x94]
     2f0: b90093ff     	str	wzr, [sp, #0x90]
     2f4: b9008fff     	str	wzr, [sp, #0x8c]
     2f8: b9008bff     	str	wzr, [sp, #0x88]
     2fc: b90087ff     	str	wzr, [sp, #0x84]
     300: b90083ff     	str	wzr, [sp, #0x80]
     304: b9007fff     	str	wzr, [sp, #0x7c]
     308: b9007bff     	str	wzr, [sp, #0x78]
     30c: b90077ff     	str	wzr, [sp, #0x74]
     310: b90073ff     	str	wzr, [sp, #0x70]
     314: b9006fff     	str	wzr, [sp, #0x6c]
     318: b9006bff     	str	wzr, [sp, #0x68]
     31c: b90067ff     	str	wzr, [sp, #0x64]
     320: b90063ff     	str	wzr, [sp, #0x60]
     324: b9005fff     	str	wzr, [sp, #0x5c]
     328: b9005bff     	str	wzr, [sp, #0x58]
     32c: 14000001     	b	0x330 <sgemm_micro_6x16_varK+0x1ac>
     330: b9405be8     	ldr	w8, [sp, #0x58]
     334: b9420fe9     	ldr	w9, [sp, #0x20c]
     338: 6b090108     	subs	w8, w8, w9
     33c: 540050ea     	b.ge	0xd58 <sgemm_micro_6x16_varK+0xbd4>
     340: 14000001     	b	0x344 <sgemm_micro_6x16_varK+0x1c0>
     344: f94103e8     	ldr	x8, [sp, #0x200]
     348: b941ffea     	ldr	w10, [sp, #0x1fc]
     34c: 2a1f03e9     	mov	w9, wzr
     350: 1b0a7d29     	mul	w9, w9, w10
     354: b9405bea     	ldr	w10, [sp, #0x58]
     358: 0b0a0129     	add	w9, w9, w10
     35c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     360: bd0057e0     	str	s0, [sp, #0x54]
     364: f94103e8     	ldr	x8, [sp, #0x200]
     368: b941ffea     	ldr	w10, [sp, #0x1fc]
     36c: 52800029     	mov	w9, #0x1                // =1
     370: 1b0a7d29     	mul	w9, w9, w10
     374: b9405bea     	ldr	w10, [sp, #0x58]
     378: 0b0a0129     	add	w9, w9, w10
     37c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     380: bd0053e0     	str	s0, [sp, #0x50]
     384: f94103e8     	ldr	x8, [sp, #0x200]
     388: b941ffea     	ldr	w10, [sp, #0x1fc]
     38c: 52800049     	mov	w9, #0x2                // =2
     390: 1b0a7d29     	mul	w9, w9, w10
     394: b9405bea     	ldr	w10, [sp, #0x58]
     398: 0b0a0129     	add	w9, w9, w10
     39c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3a0: bd004fe0     	str	s0, [sp, #0x4c]
     3a4: f94103e8     	ldr	x8, [sp, #0x200]
     3a8: b941ffea     	ldr	w10, [sp, #0x1fc]
     3ac: 52800069     	mov	w9, #0x3                // =3
     3b0: 1b0a7d29     	mul	w9, w9, w10
     3b4: b9405bea     	ldr	w10, [sp, #0x58]
     3b8: 0b0a0129     	add	w9, w9, w10
     3bc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3c0: bd004be0     	str	s0, [sp, #0x48]
     3c4: f94103e8     	ldr	x8, [sp, #0x200]
     3c8: b941ffea     	ldr	w10, [sp, #0x1fc]
     3cc: 52800089     	mov	w9, #0x4                // =4
     3d0: 1b0a7d29     	mul	w9, w9, w10
     3d4: b9405bea     	ldr	w10, [sp, #0x58]
     3d8: 0b0a0129     	add	w9, w9, w10
     3dc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3e0: bd0047e0     	str	s0, [sp, #0x44]
     3e4: f94103e8     	ldr	x8, [sp, #0x200]
     3e8: b941ffea     	ldr	w10, [sp, #0x1fc]
     3ec: 528000a9     	mov	w9, #0x5                // =5
     3f0: 1b0a7d29     	mul	w9, w9, w10
     3f4: b9405bea     	ldr	w10, [sp, #0x58]
     3f8: 0b0a0129     	add	w9, w9, w10
     3fc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     400: bd0043e0     	str	s0, [sp, #0x40]
     404: f940fbe8     	ldr	x8, [sp, #0x1f0]
     408: b9405be9     	ldr	w9, [sp, #0x58]
     40c: b941efea     	ldr	w10, [sp, #0x1ec]
     410: 1b0a7d29     	mul	w9, w9, w10
     414: 11000129     	add	w9, w9, #0x0
     418: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     41c: bd003fe0     	str	s0, [sp, #0x3c]
     420: f940fbe8     	ldr	x8, [sp, #0x1f0]
     424: b9405be9     	ldr	w9, [sp, #0x58]
     428: b941efea     	ldr	w10, [sp, #0x1ec]
     42c: 1b0a7d29     	mul	w9, w9, w10
     430: 11000529     	add	w9, w9, #0x1
     434: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     438: bd003be0     	str	s0, [sp, #0x38]
     43c: f940fbe8     	ldr	x8, [sp, #0x1f0]
     440: b9405be9     	ldr	w9, [sp, #0x58]
     444: b941efea     	ldr	w10, [sp, #0x1ec]
     448: 1b0a7d29     	mul	w9, w9, w10
     44c: 11000929     	add	w9, w9, #0x2
     450: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     454: bd0037e0     	str	s0, [sp, #0x34]
     458: f940fbe8     	ldr	x8, [sp, #0x1f0]
     45c: b9405be9     	ldr	w9, [sp, #0x58]
     460: b941efea     	ldr	w10, [sp, #0x1ec]
     464: 1b0a7d29     	mul	w9, w9, w10
     468: 11000d29     	add	w9, w9, #0x3
     46c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     470: bd0033e0     	str	s0, [sp, #0x30]
     474: f940fbe8     	ldr	x8, [sp, #0x1f0]
     478: b9405be9     	ldr	w9, [sp, #0x58]
     47c: b941efea     	ldr	w10, [sp, #0x1ec]
     480: 1b0a7d29     	mul	w9, w9, w10
     484: 11001129     	add	w9, w9, #0x4
     488: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     48c: bd002fe0     	str	s0, [sp, #0x2c]
     490: f940fbe8     	ldr	x8, [sp, #0x1f0]
     494: b9405be9     	ldr	w9, [sp, #0x58]
     498: b941efea     	ldr	w10, [sp, #0x1ec]
     49c: 1b0a7d29     	mul	w9, w9, w10
     4a0: 11001529     	add	w9, w9, #0x5
     4a4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4a8: bd002be0     	str	s0, [sp, #0x28]
     4ac: f940fbe8     	ldr	x8, [sp, #0x1f0]
     4b0: b9405be9     	ldr	w9, [sp, #0x58]
     4b4: b941efea     	ldr	w10, [sp, #0x1ec]
     4b8: 1b0a7d29     	mul	w9, w9, w10
     4bc: 11001929     	add	w9, w9, #0x6
     4c0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4c4: bd0027e0     	str	s0, [sp, #0x24]
     4c8: f940fbe8     	ldr	x8, [sp, #0x1f0]
     4cc: b9405be9     	ldr	w9, [sp, #0x58]
     4d0: b941efea     	ldr	w10, [sp, #0x1ec]
     4d4: 1b0a7d29     	mul	w9, w9, w10
     4d8: 11001d29     	add	w9, w9, #0x7
     4dc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4e0: bd0023e0     	str	s0, [sp, #0x20]
     4e4: f940fbe8     	ldr	x8, [sp, #0x1f0]
     4e8: b9405be9     	ldr	w9, [sp, #0x58]
     4ec: b941efea     	ldr	w10, [sp, #0x1ec]
     4f0: 1b0a7d29     	mul	w9, w9, w10
     4f4: 11002129     	add	w9, w9, #0x8
     4f8: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4fc: bd001fe0     	str	s0, [sp, #0x1c]
     500: f940fbe8     	ldr	x8, [sp, #0x1f0]
     504: b9405be9     	ldr	w9, [sp, #0x58]
     508: b941efea     	ldr	w10, [sp, #0x1ec]
     50c: 1b0a7d29     	mul	w9, w9, w10
     510: 11002529     	add	w9, w9, #0x9
     514: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     518: bd001be0     	str	s0, [sp, #0x18]
     51c: f940fbe8     	ldr	x8, [sp, #0x1f0]
     520: b9405be9     	ldr	w9, [sp, #0x58]
     524: b941efea     	ldr	w10, [sp, #0x1ec]
     528: 1b0a7d29     	mul	w9, w9, w10
     52c: 11002929     	add	w9, w9, #0xa
     530: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     534: bd0017e0     	str	s0, [sp, #0x14]
     538: f940fbe8     	ldr	x8, [sp, #0x1f0]
     53c: b9405be9     	ldr	w9, [sp, #0x58]
     540: b941efea     	ldr	w10, [sp, #0x1ec]
     544: 1b0a7d29     	mul	w9, w9, w10
     548: 11002d29     	add	w9, w9, #0xb
     54c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     550: bd0013e0     	str	s0, [sp, #0x10]
     554: f940fbe8     	ldr	x8, [sp, #0x1f0]
     558: b9405be9     	ldr	w9, [sp, #0x58]
     55c: b941efea     	ldr	w10, [sp, #0x1ec]
     560: 1b0a7d29     	mul	w9, w9, w10
     564: 11003129     	add	w9, w9, #0xc
     568: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     56c: bd000fe0     	str	s0, [sp, #0xc]
     570: f940fbe8     	ldr	x8, [sp, #0x1f0]
     574: b9405be9     	ldr	w9, [sp, #0x58]
     578: b941efea     	ldr	w10, [sp, #0x1ec]
     57c: 1b0a7d29     	mul	w9, w9, w10
     580: 11003529     	add	w9, w9, #0xd
     584: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     588: bd000be0     	str	s0, [sp, #0x8]
     58c: f940fbe8     	ldr	x8, [sp, #0x1f0]
     590: b9405be9     	ldr	w9, [sp, #0x58]
     594: b941efea     	ldr	w10, [sp, #0x1ec]
     598: 1b0a7d29     	mul	w9, w9, w10
     59c: 11003929     	add	w9, w9, #0xe
     5a0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     5a4: bd0007e0     	str	s0, [sp, #0x4]
     5a8: f940fbe8     	ldr	x8, [sp, #0x1f0]
     5ac: b9405be9     	ldr	w9, [sp, #0x58]
     5b0: b941efea     	ldr	w10, [sp, #0x1ec]
     5b4: 1b0a7d29     	mul	w9, w9, w10
     5b8: 11003d29     	add	w9, w9, #0xf
     5bc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     5c0: bd0003e0     	str	s0, [sp]
     5c4: bd4057e0     	ldr	s0, [sp, #0x54]
     5c8: bd403fe1     	ldr	s1, [sp, #0x3c]
     5cc: bd41dbe2     	ldr	s2, [sp, #0x1d8]
     5d0: 1f010800     	fmadd	s0, s0, s1, s2
     5d4: bd01dbe0     	str	s0, [sp, #0x1d8]
     5d8: bd4057e0     	ldr	s0, [sp, #0x54]
     5dc: bd403be1     	ldr	s1, [sp, #0x38]
     5e0: bd41d7e2     	ldr	s2, [sp, #0x1d4]
     5e4: 1f010800     	fmadd	s0, s0, s1, s2
     5e8: bd01d7e0     	str	s0, [sp, #0x1d4]
     5ec: bd4057e0     	ldr	s0, [sp, #0x54]
     5f0: bd4037e1     	ldr	s1, [sp, #0x34]
     5f4: bd41d3e2     	ldr	s2, [sp, #0x1d0]
     5f8: 1f010800     	fmadd	s0, s0, s1, s2
     5fc: bd01d3e0     	str	s0, [sp, #0x1d0]
     600: bd4057e0     	ldr	s0, [sp, #0x54]
     604: bd4033e1     	ldr	s1, [sp, #0x30]
     608: bd41cfe2     	ldr	s2, [sp, #0x1cc]
     60c: 1f010800     	fmadd	s0, s0, s1, s2
     610: bd01cfe0     	str	s0, [sp, #0x1cc]
     614: bd4057e0     	ldr	s0, [sp, #0x54]
     618: bd402fe1     	ldr	s1, [sp, #0x2c]
     61c: bd41cbe2     	ldr	s2, [sp, #0x1c8]
     620: 1f010800     	fmadd	s0, s0, s1, s2
     624: bd01cbe0     	str	s0, [sp, #0x1c8]
     628: bd4057e0     	ldr	s0, [sp, #0x54]
     62c: bd402be1     	ldr	s1, [sp, #0x28]
     630: bd41c7e2     	ldr	s2, [sp, #0x1c4]
     634: 1f010800     	fmadd	s0, s0, s1, s2
     638: bd01c7e0     	str	s0, [sp, #0x1c4]
     63c: bd4057e0     	ldr	s0, [sp, #0x54]
     640: bd4027e1     	ldr	s1, [sp, #0x24]
     644: bd41c3e2     	ldr	s2, [sp, #0x1c0]
     648: 1f010800     	fmadd	s0, s0, s1, s2
     64c: bd01c3e0     	str	s0, [sp, #0x1c0]
     650: bd4057e0     	ldr	s0, [sp, #0x54]
     654: bd4023e1     	ldr	s1, [sp, #0x20]
     658: bd41bfe2     	ldr	s2, [sp, #0x1bc]
     65c: 1f010800     	fmadd	s0, s0, s1, s2
     660: bd01bfe0     	str	s0, [sp, #0x1bc]
     664: bd4057e0     	ldr	s0, [sp, #0x54]
     668: bd401fe1     	ldr	s1, [sp, #0x1c]
     66c: bd41bbe2     	ldr	s2, [sp, #0x1b8]
     670: 1f010800     	fmadd	s0, s0, s1, s2
     674: bd01bbe0     	str	s0, [sp, #0x1b8]
     678: bd4057e0     	ldr	s0, [sp, #0x54]
     67c: bd401be1     	ldr	s1, [sp, #0x18]
     680: bd41b7e2     	ldr	s2, [sp, #0x1b4]
     684: 1f010800     	fmadd	s0, s0, s1, s2
     688: bd01b7e0     	str	s0, [sp, #0x1b4]
     68c: bd4057e0     	ldr	s0, [sp, #0x54]
     690: bd4017e1     	ldr	s1, [sp, #0x14]
     694: bd41b3e2     	ldr	s2, [sp, #0x1b0]
     698: 1f010800     	fmadd	s0, s0, s1, s2
     69c: bd01b3e0     	str	s0, [sp, #0x1b0]
     6a0: bd4057e0     	ldr	s0, [sp, #0x54]
     6a4: bd4013e1     	ldr	s1, [sp, #0x10]
     6a8: bd41afe2     	ldr	s2, [sp, #0x1ac]
     6ac: 1f010800     	fmadd	s0, s0, s1, s2
     6b0: bd01afe0     	str	s0, [sp, #0x1ac]
     6b4: bd4057e0     	ldr	s0, [sp, #0x54]
     6b8: bd400fe1     	ldr	s1, [sp, #0xc]
     6bc: bd41abe2     	ldr	s2, [sp, #0x1a8]
     6c0: 1f010800     	fmadd	s0, s0, s1, s2
     6c4: bd01abe0     	str	s0, [sp, #0x1a8]
     6c8: bd4057e0     	ldr	s0, [sp, #0x54]
     6cc: bd400be1     	ldr	s1, [sp, #0x8]
     6d0: bd41a7e2     	ldr	s2, [sp, #0x1a4]
     6d4: 1f010800     	fmadd	s0, s0, s1, s2
     6d8: bd01a7e0     	str	s0, [sp, #0x1a4]
     6dc: bd4057e0     	ldr	s0, [sp, #0x54]
     6e0: bd4007e1     	ldr	s1, [sp, #0x4]
     6e4: bd41a3e2     	ldr	s2, [sp, #0x1a0]
     6e8: 1f010800     	fmadd	s0, s0, s1, s2
     6ec: bd01a3e0     	str	s0, [sp, #0x1a0]
     6f0: bd4057e0     	ldr	s0, [sp, #0x54]
     6f4: bd4003e1     	ldr	s1, [sp]
     6f8: bd419fe2     	ldr	s2, [sp, #0x19c]
     6fc: 1f010800     	fmadd	s0, s0, s1, s2
     700: bd019fe0     	str	s0, [sp, #0x19c]
     704: bd4053e0     	ldr	s0, [sp, #0x50]
     708: bd403fe1     	ldr	s1, [sp, #0x3c]
     70c: bd419be2     	ldr	s2, [sp, #0x198]
     710: 1f010800     	fmadd	s0, s0, s1, s2
     714: bd019be0     	str	s0, [sp, #0x198]
     718: bd4053e0     	ldr	s0, [sp, #0x50]
     71c: bd403be1     	ldr	s1, [sp, #0x38]
     720: bd4197e2     	ldr	s2, [sp, #0x194]
     724: 1f010800     	fmadd	s0, s0, s1, s2
     728: bd0197e0     	str	s0, [sp, #0x194]
     72c: bd4053e0     	ldr	s0, [sp, #0x50]
     730: bd4037e1     	ldr	s1, [sp, #0x34]
     734: bd4193e2     	ldr	s2, [sp, #0x190]
     738: 1f010800     	fmadd	s0, s0, s1, s2
     73c: bd0193e0     	str	s0, [sp, #0x190]
     740: bd4053e0     	ldr	s0, [sp, #0x50]
     744: bd4033e1     	ldr	s1, [sp, #0x30]
     748: bd418fe2     	ldr	s2, [sp, #0x18c]
     74c: 1f010800     	fmadd	s0, s0, s1, s2
     750: bd018fe0     	str	s0, [sp, #0x18c]
     754: bd4053e0     	ldr	s0, [sp, #0x50]
     758: bd402fe1     	ldr	s1, [sp, #0x2c]
     75c: bd418be2     	ldr	s2, [sp, #0x188]
     760: 1f010800     	fmadd	s0, s0, s1, s2
     764: bd018be0     	str	s0, [sp, #0x188]
     768: bd4053e0     	ldr	s0, [sp, #0x50]
     76c: bd402be1     	ldr	s1, [sp, #0x28]
     770: bd4187e2     	ldr	s2, [sp, #0x184]
     774: 1f010800     	fmadd	s0, s0, s1, s2
     778: bd0187e0     	str	s0, [sp, #0x184]
     77c: bd4053e0     	ldr	s0, [sp, #0x50]
     780: bd4027e1     	ldr	s1, [sp, #0x24]
     784: bd4183e2     	ldr	s2, [sp, #0x180]
     788: 1f010800     	fmadd	s0, s0, s1, s2
     78c: bd0183e0     	str	s0, [sp, #0x180]
     790: bd4053e0     	ldr	s0, [sp, #0x50]
     794: bd4023e1     	ldr	s1, [sp, #0x20]
     798: bd417fe2     	ldr	s2, [sp, #0x17c]
     79c: 1f010800     	fmadd	s0, s0, s1, s2
     7a0: bd017fe0     	str	s0, [sp, #0x17c]
     7a4: bd4053e0     	ldr	s0, [sp, #0x50]
     7a8: bd401fe1     	ldr	s1, [sp, #0x1c]
     7ac: bd417be2     	ldr	s2, [sp, #0x178]
     7b0: 1f010800     	fmadd	s0, s0, s1, s2
     7b4: bd017be0     	str	s0, [sp, #0x178]
     7b8: bd4053e0     	ldr	s0, [sp, #0x50]
     7bc: bd401be1     	ldr	s1, [sp, #0x18]
     7c0: bd4177e2     	ldr	s2, [sp, #0x174]
     7c4: 1f010800     	fmadd	s0, s0, s1, s2
     7c8: bd0177e0     	str	s0, [sp, #0x174]
     7cc: bd4053e0     	ldr	s0, [sp, #0x50]
     7d0: bd4017e1     	ldr	s1, [sp, #0x14]
     7d4: bd4173e2     	ldr	s2, [sp, #0x170]
     7d8: 1f010800     	fmadd	s0, s0, s1, s2
     7dc: bd0173e0     	str	s0, [sp, #0x170]
     7e0: bd4053e0     	ldr	s0, [sp, #0x50]
     7e4: bd4013e1     	ldr	s1, [sp, #0x10]
     7e8: bd416fe2     	ldr	s2, [sp, #0x16c]
     7ec: 1f010800     	fmadd	s0, s0, s1, s2
     7f0: bd016fe0     	str	s0, [sp, #0x16c]
     7f4: bd4053e0     	ldr	s0, [sp, #0x50]
     7f8: bd400fe1     	ldr	s1, [sp, #0xc]
     7fc: bd416be2     	ldr	s2, [sp, #0x168]
     800: 1f010800     	fmadd	s0, s0, s1, s2
     804: bd016be0     	str	s0, [sp, #0x168]
     808: bd4053e0     	ldr	s0, [sp, #0x50]
     80c: bd400be1     	ldr	s1, [sp, #0x8]
     810: bd4167e2     	ldr	s2, [sp, #0x164]
     814: 1f010800     	fmadd	s0, s0, s1, s2
     818: bd0167e0     	str	s0, [sp, #0x164]
     81c: bd4053e0     	ldr	s0, [sp, #0x50]
     820: bd4007e1     	ldr	s1, [sp, #0x4]
     824: bd4163e2     	ldr	s2, [sp, #0x160]
     828: 1f010800     	fmadd	s0, s0, s1, s2
     82c: bd0163e0     	str	s0, [sp, #0x160]
     830: bd4053e0     	ldr	s0, [sp, #0x50]
     834: bd4003e1     	ldr	s1, [sp]
     838: bd415fe2     	ldr	s2, [sp, #0x15c]
     83c: 1f010800     	fmadd	s0, s0, s1, s2
     840: bd015fe0     	str	s0, [sp, #0x15c]
     844: bd404fe0     	ldr	s0, [sp, #0x4c]
     848: bd403fe1     	ldr	s1, [sp, #0x3c]
     84c: bd415be2     	ldr	s2, [sp, #0x158]
     850: 1f010800     	fmadd	s0, s0, s1, s2
     854: bd015be0     	str	s0, [sp, #0x158]
     858: bd404fe0     	ldr	s0, [sp, #0x4c]
     85c: bd403be1     	ldr	s1, [sp, #0x38]
     860: bd4157e2     	ldr	s2, [sp, #0x154]
     864: 1f010800     	fmadd	s0, s0, s1, s2
     868: bd0157e0     	str	s0, [sp, #0x154]
     86c: bd404fe0     	ldr	s0, [sp, #0x4c]
     870: bd4037e1     	ldr	s1, [sp, #0x34]
     874: bd4153e2     	ldr	s2, [sp, #0x150]
     878: 1f010800     	fmadd	s0, s0, s1, s2
     87c: bd0153e0     	str	s0, [sp, #0x150]
     880: bd404fe0     	ldr	s0, [sp, #0x4c]
     884: bd4033e1     	ldr	s1, [sp, #0x30]
     888: bd414fe2     	ldr	s2, [sp, #0x14c]
     88c: 1f010800     	fmadd	s0, s0, s1, s2
     890: bd014fe0     	str	s0, [sp, #0x14c]
     894: bd404fe0     	ldr	s0, [sp, #0x4c]
     898: bd402fe1     	ldr	s1, [sp, #0x2c]
     89c: bd414be2     	ldr	s2, [sp, #0x148]
     8a0: 1f010800     	fmadd	s0, s0, s1, s2
     8a4: bd014be0     	str	s0, [sp, #0x148]
     8a8: bd404fe0     	ldr	s0, [sp, #0x4c]
     8ac: bd402be1     	ldr	s1, [sp, #0x28]
     8b0: bd4147e2     	ldr	s2, [sp, #0x144]
     8b4: 1f010800     	fmadd	s0, s0, s1, s2
     8b8: bd0147e0     	str	s0, [sp, #0x144]
     8bc: bd404fe0     	ldr	s0, [sp, #0x4c]
     8c0: bd4027e1     	ldr	s1, [sp, #0x24]
     8c4: bd4143e2     	ldr	s2, [sp, #0x140]
     8c8: 1f010800     	fmadd	s0, s0, s1, s2
     8cc: bd0143e0     	str	s0, [sp, #0x140]
     8d0: bd404fe0     	ldr	s0, [sp, #0x4c]
     8d4: bd4023e1     	ldr	s1, [sp, #0x20]
     8d8: bd413fe2     	ldr	s2, [sp, #0x13c]
     8dc: 1f010800     	fmadd	s0, s0, s1, s2
     8e0: bd013fe0     	str	s0, [sp, #0x13c]
     8e4: bd404fe0     	ldr	s0, [sp, #0x4c]
     8e8: bd401fe1     	ldr	s1, [sp, #0x1c]
     8ec: bd413be2     	ldr	s2, [sp, #0x138]
     8f0: 1f010800     	fmadd	s0, s0, s1, s2
     8f4: bd013be0     	str	s0, [sp, #0x138]
     8f8: bd404fe0     	ldr	s0, [sp, #0x4c]
     8fc: bd401be1     	ldr	s1, [sp, #0x18]
     900: bd4137e2     	ldr	s2, [sp, #0x134]
     904: 1f010800     	fmadd	s0, s0, s1, s2
     908: bd0137e0     	str	s0, [sp, #0x134]
     90c: bd404fe0     	ldr	s0, [sp, #0x4c]
     910: bd4017e1     	ldr	s1, [sp, #0x14]
     914: bd4133e2     	ldr	s2, [sp, #0x130]
     918: 1f010800     	fmadd	s0, s0, s1, s2
     91c: bd0133e0     	str	s0, [sp, #0x130]
     920: bd404fe0     	ldr	s0, [sp, #0x4c]
     924: bd4013e1     	ldr	s1, [sp, #0x10]
     928: bd412fe2     	ldr	s2, [sp, #0x12c]
     92c: 1f010800     	fmadd	s0, s0, s1, s2
     930: bd012fe0     	str	s0, [sp, #0x12c]
     934: bd404fe0     	ldr	s0, [sp, #0x4c]
     938: bd400fe1     	ldr	s1, [sp, #0xc]
     93c: bd412be2     	ldr	s2, [sp, #0x128]
     940: 1f010800     	fmadd	s0, s0, s1, s2
     944: bd012be0     	str	s0, [sp, #0x128]
     948: bd404fe0     	ldr	s0, [sp, #0x4c]
     94c: bd400be1     	ldr	s1, [sp, #0x8]
     950: bd4127e2     	ldr	s2, [sp, #0x124]
     954: 1f010800     	fmadd	s0, s0, s1, s2
     958: bd0127e0     	str	s0, [sp, #0x124]
     95c: bd404fe0     	ldr	s0, [sp, #0x4c]
     960: bd4007e1     	ldr	s1, [sp, #0x4]
     964: bd4123e2     	ldr	s2, [sp, #0x120]
     968: 1f010800     	fmadd	s0, s0, s1, s2
     96c: bd0123e0     	str	s0, [sp, #0x120]
     970: bd404fe0     	ldr	s0, [sp, #0x4c]
     974: bd4003e1     	ldr	s1, [sp]
     978: bd411fe2     	ldr	s2, [sp, #0x11c]
     97c: 1f010800     	fmadd	s0, s0, s1, s2
     980: bd011fe0     	str	s0, [sp, #0x11c]
     984: bd404be0     	ldr	s0, [sp, #0x48]
     988: bd403fe1     	ldr	s1, [sp, #0x3c]
     98c: bd411be2     	ldr	s2, [sp, #0x118]
     990: 1f010800     	fmadd	s0, s0, s1, s2
     994: bd011be0     	str	s0, [sp, #0x118]
     998: bd404be0     	ldr	s0, [sp, #0x48]
     99c: bd403be1     	ldr	s1, [sp, #0x38]
     9a0: bd4117e2     	ldr	s2, [sp, #0x114]
     9a4: 1f010800     	fmadd	s0, s0, s1, s2
     9a8: bd0117e0     	str	s0, [sp, #0x114]
     9ac: bd404be0     	ldr	s0, [sp, #0x48]
     9b0: bd4037e1     	ldr	s1, [sp, #0x34]
     9b4: bd4113e2     	ldr	s2, [sp, #0x110]
     9b8: 1f010800     	fmadd	s0, s0, s1, s2
     9bc: bd0113e0     	str	s0, [sp, #0x110]
     9c0: bd404be0     	ldr	s0, [sp, #0x48]
     9c4: bd4033e1     	ldr	s1, [sp, #0x30]
     9c8: bd410fe2     	ldr	s2, [sp, #0x10c]
     9cc: 1f010800     	fmadd	s0, s0, s1, s2
     9d0: bd010fe0     	str	s0, [sp, #0x10c]
     9d4: bd404be0     	ldr	s0, [sp, #0x48]
     9d8: bd402fe1     	ldr	s1, [sp, #0x2c]
     9dc: bd410be2     	ldr	s2, [sp, #0x108]
     9e0: 1f010800     	fmadd	s0, s0, s1, s2
     9e4: bd010be0     	str	s0, [sp, #0x108]
     9e8: bd404be0     	ldr	s0, [sp, #0x48]
     9ec: bd402be1     	ldr	s1, [sp, #0x28]
     9f0: bd4107e2     	ldr	s2, [sp, #0x104]
     9f4: 1f010800     	fmadd	s0, s0, s1, s2
     9f8: bd0107e0     	str	s0, [sp, #0x104]
     9fc: bd404be0     	ldr	s0, [sp, #0x48]
     a00: bd4027e1     	ldr	s1, [sp, #0x24]
     a04: bd4103e2     	ldr	s2, [sp, #0x100]
     a08: 1f010800     	fmadd	s0, s0, s1, s2
     a0c: bd0103e0     	str	s0, [sp, #0x100]
     a10: bd404be0     	ldr	s0, [sp, #0x48]
     a14: bd4023e1     	ldr	s1, [sp, #0x20]
     a18: bd40ffe2     	ldr	s2, [sp, #0xfc]
     a1c: 1f010800     	fmadd	s0, s0, s1, s2
     a20: bd00ffe0     	str	s0, [sp, #0xfc]
     a24: bd404be0     	ldr	s0, [sp, #0x48]
     a28: bd401fe1     	ldr	s1, [sp, #0x1c]
     a2c: bd40fbe2     	ldr	s2, [sp, #0xf8]
     a30: 1f010800     	fmadd	s0, s0, s1, s2
     a34: bd00fbe0     	str	s0, [sp, #0xf8]
     a38: bd404be0     	ldr	s0, [sp, #0x48]
     a3c: bd401be1     	ldr	s1, [sp, #0x18]
     a40: bd40f7e2     	ldr	s2, [sp, #0xf4]
     a44: 1f010800     	fmadd	s0, s0, s1, s2
     a48: bd00f7e0     	str	s0, [sp, #0xf4]
     a4c: bd404be0     	ldr	s0, [sp, #0x48]
     a50: bd4017e1     	ldr	s1, [sp, #0x14]
     a54: bd40f3e2     	ldr	s2, [sp, #0xf0]
     a58: 1f010800     	fmadd	s0, s0, s1, s2
     a5c: bd00f3e0     	str	s0, [sp, #0xf0]
     a60: bd404be0     	ldr	s0, [sp, #0x48]
     a64: bd4013e1     	ldr	s1, [sp, #0x10]
     a68: bd40efe2     	ldr	s2, [sp, #0xec]
     a6c: 1f010800     	fmadd	s0, s0, s1, s2
     a70: bd00efe0     	str	s0, [sp, #0xec]
     a74: bd404be0     	ldr	s0, [sp, #0x48]
     a78: bd400fe1     	ldr	s1, [sp, #0xc]
     a7c: bd40ebe2     	ldr	s2, [sp, #0xe8]
     a80: 1f010800     	fmadd	s0, s0, s1, s2
     a84: bd00ebe0     	str	s0, [sp, #0xe8]
     a88: bd404be0     	ldr	s0, [sp, #0x48]
     a8c: bd400be1     	ldr	s1, [sp, #0x8]
     a90: bd40e7e2     	ldr	s2, [sp, #0xe4]
     a94: 1f010800     	fmadd	s0, s0, s1, s2
     a98: bd00e7e0     	str	s0, [sp, #0xe4]
     a9c: bd404be0     	ldr	s0, [sp, #0x48]
     aa0: bd4007e1     	ldr	s1, [sp, #0x4]
     aa4: bd40e3e2     	ldr	s2, [sp, #0xe0]
     aa8: 1f010800     	fmadd	s0, s0, s1, s2
     aac: bd00e3e0     	str	s0, [sp, #0xe0]
     ab0: bd404be0     	ldr	s0, [sp, #0x48]
     ab4: bd4003e1     	ldr	s1, [sp]
     ab8: bd40dfe2     	ldr	s2, [sp, #0xdc]
     abc: 1f010800     	fmadd	s0, s0, s1, s2
     ac0: bd00dfe0     	str	s0, [sp, #0xdc]
     ac4: bd4047e0     	ldr	s0, [sp, #0x44]
     ac8: bd403fe1     	ldr	s1, [sp, #0x3c]
     acc: bd40dbe2     	ldr	s2, [sp, #0xd8]
     ad0: 1f010800     	fmadd	s0, s0, s1, s2
     ad4: bd00dbe0     	str	s0, [sp, #0xd8]
     ad8: bd4047e0     	ldr	s0, [sp, #0x44]
     adc: bd403be1     	ldr	s1, [sp, #0x38]
     ae0: bd40d7e2     	ldr	s2, [sp, #0xd4]
     ae4: 1f010800     	fmadd	s0, s0, s1, s2
     ae8: bd00d7e0     	str	s0, [sp, #0xd4]
     aec: bd4047e0     	ldr	s0, [sp, #0x44]
     af0: bd4037e1     	ldr	s1, [sp, #0x34]
     af4: bd40d3e2     	ldr	s2, [sp, #0xd0]
     af8: 1f010800     	fmadd	s0, s0, s1, s2
     afc: bd00d3e0     	str	s0, [sp, #0xd0]
     b00: bd4047e0     	ldr	s0, [sp, #0x44]
     b04: bd4033e1     	ldr	s1, [sp, #0x30]
     b08: bd40cfe2     	ldr	s2, [sp, #0xcc]
     b0c: 1f010800     	fmadd	s0, s0, s1, s2
     b10: bd00cfe0     	str	s0, [sp, #0xcc]
     b14: bd4047e0     	ldr	s0, [sp, #0x44]
     b18: bd402fe1     	ldr	s1, [sp, #0x2c]
     b1c: bd40cbe2     	ldr	s2, [sp, #0xc8]
     b20: 1f010800     	fmadd	s0, s0, s1, s2
     b24: bd00cbe0     	str	s0, [sp, #0xc8]
     b28: bd4047e0     	ldr	s0, [sp, #0x44]
     b2c: bd402be1     	ldr	s1, [sp, #0x28]
     b30: bd40c7e2     	ldr	s2, [sp, #0xc4]
     b34: 1f010800     	fmadd	s0, s0, s1, s2
     b38: bd00c7e0     	str	s0, [sp, #0xc4]
     b3c: bd4047e0     	ldr	s0, [sp, #0x44]
     b40: bd4027e1     	ldr	s1, [sp, #0x24]
     b44: bd40c3e2     	ldr	s2, [sp, #0xc0]
     b48: 1f010800     	fmadd	s0, s0, s1, s2
     b4c: bd00c3e0     	str	s0, [sp, #0xc0]
     b50: bd4047e0     	ldr	s0, [sp, #0x44]
     b54: bd4023e1     	ldr	s1, [sp, #0x20]
     b58: bd40bfe2     	ldr	s2, [sp, #0xbc]
     b5c: 1f010800     	fmadd	s0, s0, s1, s2
     b60: bd00bfe0     	str	s0, [sp, #0xbc]
     b64: bd4047e0     	ldr	s0, [sp, #0x44]
     b68: bd401fe1     	ldr	s1, [sp, #0x1c]
     b6c: bd40bbe2     	ldr	s2, [sp, #0xb8]
     b70: 1f010800     	fmadd	s0, s0, s1, s2
     b74: bd00bbe0     	str	s0, [sp, #0xb8]
     b78: bd4047e0     	ldr	s0, [sp, #0x44]
     b7c: bd401be1     	ldr	s1, [sp, #0x18]
     b80: bd40b7e2     	ldr	s2, [sp, #0xb4]
     b84: 1f010800     	fmadd	s0, s0, s1, s2
     b88: bd00b7e0     	str	s0, [sp, #0xb4]
     b8c: bd4047e0     	ldr	s0, [sp, #0x44]
     b90: bd4017e1     	ldr	s1, [sp, #0x14]
     b94: bd40b3e2     	ldr	s2, [sp, #0xb0]
     b98: 1f010800     	fmadd	s0, s0, s1, s2
     b9c: bd00b3e0     	str	s0, [sp, #0xb0]
     ba0: bd4047e0     	ldr	s0, [sp, #0x44]
     ba4: bd4013e1     	ldr	s1, [sp, #0x10]
     ba8: bd40afe2     	ldr	s2, [sp, #0xac]
     bac: 1f010800     	fmadd	s0, s0, s1, s2
     bb0: bd00afe0     	str	s0, [sp, #0xac]
     bb4: bd4047e0     	ldr	s0, [sp, #0x44]
     bb8: bd400fe1     	ldr	s1, [sp, #0xc]
     bbc: bd40abe2     	ldr	s2, [sp, #0xa8]
     bc0: 1f010800     	fmadd	s0, s0, s1, s2
     bc4: bd00abe0     	str	s0, [sp, #0xa8]
     bc8: bd4047e0     	ldr	s0, [sp, #0x44]
     bcc: bd400be1     	ldr	s1, [sp, #0x8]
     bd0: bd40a7e2     	ldr	s2, [sp, #0xa4]
     bd4: 1f010800     	fmadd	s0, s0, s1, s2
     bd8: bd00a7e0     	str	s0, [sp, #0xa4]
     bdc: bd4047e0     	ldr	s0, [sp, #0x44]
     be0: bd4007e1     	ldr	s1, [sp, #0x4]
     be4: bd40a3e2     	ldr	s2, [sp, #0xa0]
     be8: 1f010800     	fmadd	s0, s0, s1, s2
     bec: bd00a3e0     	str	s0, [sp, #0xa0]
     bf0: bd4047e0     	ldr	s0, [sp, #0x44]
     bf4: bd4003e1     	ldr	s1, [sp]
     bf8: bd409fe2     	ldr	s2, [sp, #0x9c]
     bfc: 1f010800     	fmadd	s0, s0, s1, s2
     c00: bd009fe0     	str	s0, [sp, #0x9c]
     c04: bd4043e0     	ldr	s0, [sp, #0x40]
     c08: bd403fe1     	ldr	s1, [sp, #0x3c]
     c0c: bd409be2     	ldr	s2, [sp, #0x98]
     c10: 1f010800     	fmadd	s0, s0, s1, s2
     c14: bd009be0     	str	s0, [sp, #0x98]
     c18: bd4043e0     	ldr	s0, [sp, #0x40]
     c1c: bd403be1     	ldr	s1, [sp, #0x38]
     c20: bd4097e2     	ldr	s2, [sp, #0x94]
     c24: 1f010800     	fmadd	s0, s0, s1, s2
     c28: bd0097e0     	str	s0, [sp, #0x94]
     c2c: bd4043e0     	ldr	s0, [sp, #0x40]
     c30: bd4037e1     	ldr	s1, [sp, #0x34]
     c34: bd4093e2     	ldr	s2, [sp, #0x90]
     c38: 1f010800     	fmadd	s0, s0, s1, s2
     c3c: bd0093e0     	str	s0, [sp, #0x90]
     c40: bd4043e0     	ldr	s0, [sp, #0x40]
     c44: bd4033e1     	ldr	s1, [sp, #0x30]
     c48: bd408fe2     	ldr	s2, [sp, #0x8c]
     c4c: 1f010800     	fmadd	s0, s0, s1, s2
     c50: bd008fe0     	str	s0, [sp, #0x8c]
     c54: bd4043e0     	ldr	s0, [sp, #0x40]
     c58: bd402fe1     	ldr	s1, [sp, #0x2c]
     c5c: bd408be2     	ldr	s2, [sp, #0x88]
     c60: 1f010800     	fmadd	s0, s0, s1, s2
     c64: bd008be0     	str	s0, [sp, #0x88]
     c68: bd4043e0     	ldr	s0, [sp, #0x40]
     c6c: bd402be1     	ldr	s1, [sp, #0x28]
     c70: bd4087e2     	ldr	s2, [sp, #0x84]
     c74: 1f010800     	fmadd	s0, s0, s1, s2
     c78: bd0087e0     	str	s0, [sp, #0x84]
     c7c: bd4043e0     	ldr	s0, [sp, #0x40]
     c80: bd4027e1     	ldr	s1, [sp, #0x24]
     c84: bd4083e2     	ldr	s2, [sp, #0x80]
     c88: 1f010800     	fmadd	s0, s0, s1, s2
     c8c: bd0083e0     	str	s0, [sp, #0x80]
     c90: bd4043e0     	ldr	s0, [sp, #0x40]
     c94: bd4023e1     	ldr	s1, [sp, #0x20]
     c98: bd407fe2     	ldr	s2, [sp, #0x7c]
     c9c: 1f010800     	fmadd	s0, s0, s1, s2
     ca0: bd007fe0     	str	s0, [sp, #0x7c]
     ca4: bd4043e0     	ldr	s0, [sp, #0x40]
     ca8: bd401fe1     	ldr	s1, [sp, #0x1c]
     cac: bd407be2     	ldr	s2, [sp, #0x78]
     cb0: 1f010800     	fmadd	s0, s0, s1, s2
     cb4: bd007be0     	str	s0, [sp, #0x78]
     cb8: bd4043e0     	ldr	s0, [sp, #0x40]
     cbc: bd401be1     	ldr	s1, [sp, #0x18]
     cc0: bd4077e2     	ldr	s2, [sp, #0x74]
     cc4: 1f010800     	fmadd	s0, s0, s1, s2
     cc8: bd0077e0     	str	s0, [sp, #0x74]
     ccc: bd4043e0     	ldr	s0, [sp, #0x40]
     cd0: bd4017e1     	ldr	s1, [sp, #0x14]
     cd4: bd4073e2     	ldr	s2, [sp, #0x70]
     cd8: 1f010800     	fmadd	s0, s0, s1, s2
     cdc: bd0073e0     	str	s0, [sp, #0x70]
     ce0: bd4043e0     	ldr	s0, [sp, #0x40]
     ce4: bd4013e1     	ldr	s1, [sp, #0x10]
     ce8: bd406fe2     	ldr	s2, [sp, #0x6c]
     cec: 1f010800     	fmadd	s0, s0, s1, s2
     cf0: bd006fe0     	str	s0, [sp, #0x6c]
     cf4: bd4043e0     	ldr	s0, [sp, #0x40]
     cf8: bd400fe1     	ldr	s1, [sp, #0xc]
     cfc: bd406be2     	ldr	s2, [sp, #0x68]
     d00: 1f010800     	fmadd	s0, s0, s1, s2
     d04: bd006be0     	str	s0, [sp, #0x68]
     d08: bd4043e0     	ldr	s0, [sp, #0x40]
     d0c: bd400be1     	ldr	s1, [sp, #0x8]
     d10: bd4067e2     	ldr	s2, [sp, #0x64]
     d14: 1f010800     	fmadd	s0, s0, s1, s2
     d18: bd0067e0     	str	s0, [sp, #0x64]
     d1c: bd4043e0     	ldr	s0, [sp, #0x40]
     d20: bd4007e1     	ldr	s1, [sp, #0x4]
     d24: bd4063e2     	ldr	s2, [sp, #0x60]
     d28: 1f010800     	fmadd	s0, s0, s1, s2
     d2c: bd0063e0     	str	s0, [sp, #0x60]
     d30: bd4043e0     	ldr	s0, [sp, #0x40]
     d34: bd4003e1     	ldr	s1, [sp]
     d38: bd405fe2     	ldr	s2, [sp, #0x5c]
     d3c: 1f010800     	fmadd	s0, s0, s1, s2
     d40: bd005fe0     	str	s0, [sp, #0x5c]
     d44: 14000001     	b	0xd48 <sgemm_micro_6x16_varK+0xbc4>
     d48: b9405be8     	ldr	w8, [sp, #0x58]
     d4c: 11000508     	add	w8, w8, #0x1
     d50: b9005be8     	str	w8, [sp, #0x58]
     d54: 17fffd77     	b	0x330 <sgemm_micro_6x16_varK+0x1ac>
     d58: bd41dbe0     	ldr	s0, [sp, #0x1d8]
     d5c: f940f3e8     	ldr	x8, [sp, #0x1e0]
     d60: b941dfe9     	ldr	w9, [sp, #0x1dc]
     d64: 2a1f03ee     	mov	w14, wzr
     d68: 1b097dc9     	mul	w9, w14, w9
     d6c: 11000129     	add	w9, w9, #0x0
     d70: bc29d900     	str	s0, [x8, w9, sxtw #2]
     d74: bd41d7e0     	ldr	s0, [sp, #0x1d4]
     d78: f940f3e8     	ldr	x8, [sp, #0x1e0]
     d7c: b941dfe9     	ldr	w9, [sp, #0x1dc]
     d80: 1b097dc9     	mul	w9, w14, w9
     d84: 5280002d     	mov	w13, #0x1               // =1
     d88: 11000529     	add	w9, w9, #0x1
     d8c: bc29d900     	str	s0, [x8, w9, sxtw #2]
     d90: bd41d3e0     	ldr	s0, [sp, #0x1d0]
     d94: f940f3e8     	ldr	x8, [sp, #0x1e0]
     d98: b941dfe9     	ldr	w9, [sp, #0x1dc]
     d9c: 1b097dc9     	mul	w9, w14, w9
     da0: 5280004c     	mov	w12, #0x2               // =2
     da4: 11000929     	add	w9, w9, #0x2
     da8: bc29d900     	str	s0, [x8, w9, sxtw #2]
     dac: bd41cfe0     	ldr	s0, [sp, #0x1cc]
     db0: f940f3e8     	ldr	x8, [sp, #0x1e0]
     db4: b941dfe9     	ldr	w9, [sp, #0x1dc]
     db8: 1b097dc9     	mul	w9, w14, w9
     dbc: 5280006b     	mov	w11, #0x3               // =3
     dc0: 11000d29     	add	w9, w9, #0x3
     dc4: bc29d900     	str	s0, [x8, w9, sxtw #2]
     dc8: bd41cbe0     	ldr	s0, [sp, #0x1c8]
     dcc: f940f3e8     	ldr	x8, [sp, #0x1e0]
     dd0: b941dfe9     	ldr	w9, [sp, #0x1dc]
     dd4: 1b097dc9     	mul	w9, w14, w9
     dd8: 5280008a     	mov	w10, #0x4               // =4
     ddc: 11001129     	add	w9, w9, #0x4
     de0: bc29d900     	str	s0, [x8, w9, sxtw #2]
     de4: bd41c7e0     	ldr	s0, [sp, #0x1c4]
     de8: f940f3e8     	ldr	x8, [sp, #0x1e0]
     dec: b941dfe9     	ldr	w9, [sp, #0x1dc]
     df0: 1b097dcf     	mul	w15, w14, w9
     df4: 528000a9     	mov	w9, #0x5                // =5
     df8: 110015ef     	add	w15, w15, #0x5
     dfc: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     e00: bd41c3e0     	ldr	s0, [sp, #0x1c0]
     e04: f940f3e8     	ldr	x8, [sp, #0x1e0]
     e08: b941dfef     	ldr	w15, [sp, #0x1dc]
     e0c: 1b0f7dcf     	mul	w15, w14, w15
     e10: 110019ef     	add	w15, w15, #0x6
     e14: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     e18: bd41bfe0     	ldr	s0, [sp, #0x1bc]
     e1c: f940f3e8     	ldr	x8, [sp, #0x1e0]
     e20: b941dfef     	ldr	w15, [sp, #0x1dc]
     e24: 1b0f7dcf     	mul	w15, w14, w15
     e28: 11001def     	add	w15, w15, #0x7
     e2c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     e30: bd41bbe0     	ldr	s0, [sp, #0x1b8]
     e34: f940f3e8     	ldr	x8, [sp, #0x1e0]
     e38: b941dfef     	ldr	w15, [sp, #0x1dc]
     e3c: 1b0f7dcf     	mul	w15, w14, w15
     e40: 110021ef     	add	w15, w15, #0x8
     e44: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     e48: bd41b7e0     	ldr	s0, [sp, #0x1b4]
     e4c: f940f3e8     	ldr	x8, [sp, #0x1e0]
     e50: b941dfef     	ldr	w15, [sp, #0x1dc]
     e54: 1b0f7dcf     	mul	w15, w14, w15
     e58: 110025ef     	add	w15, w15, #0x9
     e5c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     e60: bd41b3e0     	ldr	s0, [sp, #0x1b0]
     e64: f940f3e8     	ldr	x8, [sp, #0x1e0]
     e68: b941dfef     	ldr	w15, [sp, #0x1dc]
     e6c: 1b0f7dcf     	mul	w15, w14, w15
     e70: 110029ef     	add	w15, w15, #0xa
     e74: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     e78: bd41afe0     	ldr	s0, [sp, #0x1ac]
     e7c: f940f3e8     	ldr	x8, [sp, #0x1e0]
     e80: b941dfef     	ldr	w15, [sp, #0x1dc]
     e84: 1b0f7dcf     	mul	w15, w14, w15
     e88: 11002def     	add	w15, w15, #0xb
     e8c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     e90: bd41abe0     	ldr	s0, [sp, #0x1a8]
     e94: f940f3e8     	ldr	x8, [sp, #0x1e0]
     e98: b941dfef     	ldr	w15, [sp, #0x1dc]
     e9c: 1b0f7dcf     	mul	w15, w14, w15
     ea0: 110031ef     	add	w15, w15, #0xc
     ea4: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     ea8: bd41a7e0     	ldr	s0, [sp, #0x1a4]
     eac: f940f3e8     	ldr	x8, [sp, #0x1e0]
     eb0: b941dfef     	ldr	w15, [sp, #0x1dc]
     eb4: 1b0f7dcf     	mul	w15, w14, w15
     eb8: 110035ef     	add	w15, w15, #0xd
     ebc: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     ec0: bd41a3e0     	ldr	s0, [sp, #0x1a0]
     ec4: f940f3e8     	ldr	x8, [sp, #0x1e0]
     ec8: b941dfef     	ldr	w15, [sp, #0x1dc]
     ecc: 1b0f7dcf     	mul	w15, w14, w15
     ed0: 110039ef     	add	w15, w15, #0xe
     ed4: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     ed8: bd419fe0     	ldr	s0, [sp, #0x19c]
     edc: f940f3e8     	ldr	x8, [sp, #0x1e0]
     ee0: b941dfef     	ldr	w15, [sp, #0x1dc]
     ee4: 1b0f7dce     	mul	w14, w14, w15
     ee8: 11003dce     	add	w14, w14, #0xf
     eec: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     ef0: bd419be0     	ldr	s0, [sp, #0x198]
     ef4: f940f3e8     	ldr	x8, [sp, #0x1e0]
     ef8: b941dfee     	ldr	w14, [sp, #0x1dc]
     efc: 1b0e7dae     	mul	w14, w13, w14
     f00: 110001ce     	add	w14, w14, #0x0
     f04: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     f08: bd4197e0     	ldr	s0, [sp, #0x194]
     f0c: f940f3e8     	ldr	x8, [sp, #0x1e0]
     f10: b941dfee     	ldr	w14, [sp, #0x1dc]
     f14: 1b0e7dae     	mul	w14, w13, w14
     f18: 110005ce     	add	w14, w14, #0x1
     f1c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     f20: bd4193e0     	ldr	s0, [sp, #0x190]
     f24: f940f3e8     	ldr	x8, [sp, #0x1e0]
     f28: b941dfee     	ldr	w14, [sp, #0x1dc]
     f2c: 1b0e7dae     	mul	w14, w13, w14
     f30: 110009ce     	add	w14, w14, #0x2
     f34: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     f38: bd418fe0     	ldr	s0, [sp, #0x18c]
     f3c: f940f3e8     	ldr	x8, [sp, #0x1e0]
     f40: b941dfee     	ldr	w14, [sp, #0x1dc]
     f44: 1b0e7dae     	mul	w14, w13, w14
     f48: 11000dce     	add	w14, w14, #0x3
     f4c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     f50: bd418be0     	ldr	s0, [sp, #0x188]
     f54: f940f3e8     	ldr	x8, [sp, #0x1e0]
     f58: b941dfee     	ldr	w14, [sp, #0x1dc]
     f5c: 1b0e7dae     	mul	w14, w13, w14
     f60: 110011ce     	add	w14, w14, #0x4
     f64: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     f68: bd4187e0     	ldr	s0, [sp, #0x184]
     f6c: f940f3e8     	ldr	x8, [sp, #0x1e0]
     f70: b941dfee     	ldr	w14, [sp, #0x1dc]
     f74: 1b0e7dae     	mul	w14, w13, w14
     f78: 110015ce     	add	w14, w14, #0x5
     f7c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     f80: bd4183e0     	ldr	s0, [sp, #0x180]
     f84: f940f3e8     	ldr	x8, [sp, #0x1e0]
     f88: b941dfee     	ldr	w14, [sp, #0x1dc]
     f8c: 1b0e7dae     	mul	w14, w13, w14
     f90: 110019ce     	add	w14, w14, #0x6
     f94: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     f98: bd417fe0     	ldr	s0, [sp, #0x17c]
     f9c: f940f3e8     	ldr	x8, [sp, #0x1e0]
     fa0: b941dfee     	ldr	w14, [sp, #0x1dc]
     fa4: 1b0e7dae     	mul	w14, w13, w14
     fa8: 11001dce     	add	w14, w14, #0x7
     fac: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     fb0: bd417be0     	ldr	s0, [sp, #0x178]
     fb4: f940f3e8     	ldr	x8, [sp, #0x1e0]
     fb8: b941dfee     	ldr	w14, [sp, #0x1dc]
     fbc: 1b0e7dae     	mul	w14, w13, w14
     fc0: 110021ce     	add	w14, w14, #0x8
     fc4: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     fc8: bd4177e0     	ldr	s0, [sp, #0x174]
     fcc: f940f3e8     	ldr	x8, [sp, #0x1e0]
     fd0: b941dfee     	ldr	w14, [sp, #0x1dc]
     fd4: 1b0e7dae     	mul	w14, w13, w14
     fd8: 110025ce     	add	w14, w14, #0x9
     fdc: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     fe0: bd4173e0     	ldr	s0, [sp, #0x170]
     fe4: f940f3e8     	ldr	x8, [sp, #0x1e0]
     fe8: b941dfee     	ldr	w14, [sp, #0x1dc]
     fec: 1b0e7dae     	mul	w14, w13, w14
     ff0: 110029ce     	add	w14, w14, #0xa
     ff4: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     ff8: bd416fe0     	ldr	s0, [sp, #0x16c]
     ffc: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1000: b941dfee     	ldr	w14, [sp, #0x1dc]
    1004: 1b0e7dae     	mul	w14, w13, w14
    1008: 11002dce     	add	w14, w14, #0xb
    100c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
    1010: bd416be0     	ldr	s0, [sp, #0x168]
    1014: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1018: b941dfee     	ldr	w14, [sp, #0x1dc]
    101c: 1b0e7dae     	mul	w14, w13, w14
    1020: 110031ce     	add	w14, w14, #0xc
    1024: bc2ed900     	str	s0, [x8, w14, sxtw #2]
    1028: bd4167e0     	ldr	s0, [sp, #0x164]
    102c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1030: b941dfee     	ldr	w14, [sp, #0x1dc]
    1034: 1b0e7dae     	mul	w14, w13, w14
    1038: 110035ce     	add	w14, w14, #0xd
    103c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
    1040: bd4163e0     	ldr	s0, [sp, #0x160]
    1044: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1048: b941dfee     	ldr	w14, [sp, #0x1dc]
    104c: 1b0e7dae     	mul	w14, w13, w14
    1050: 110039ce     	add	w14, w14, #0xe
    1054: bc2ed900     	str	s0, [x8, w14, sxtw #2]
    1058: bd415fe0     	ldr	s0, [sp, #0x15c]
    105c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1060: b941dfee     	ldr	w14, [sp, #0x1dc]
    1064: 1b0e7dad     	mul	w13, w13, w14
    1068: 11003dad     	add	w13, w13, #0xf
    106c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1070: bd415be0     	ldr	s0, [sp, #0x158]
    1074: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1078: b941dfed     	ldr	w13, [sp, #0x1dc]
    107c: 1b0d7d8d     	mul	w13, w12, w13
    1080: 110001ad     	add	w13, w13, #0x0
    1084: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1088: bd4157e0     	ldr	s0, [sp, #0x154]
    108c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1090: b941dfed     	ldr	w13, [sp, #0x1dc]
    1094: 1b0d7d8d     	mul	w13, w12, w13
    1098: 110005ad     	add	w13, w13, #0x1
    109c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    10a0: bd4153e0     	ldr	s0, [sp, #0x150]
    10a4: f940f3e8     	ldr	x8, [sp, #0x1e0]
    10a8: b941dfed     	ldr	w13, [sp, #0x1dc]
    10ac: 1b0d7d8d     	mul	w13, w12, w13
    10b0: 110009ad     	add	w13, w13, #0x2
    10b4: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    10b8: bd414fe0     	ldr	s0, [sp, #0x14c]
    10bc: f940f3e8     	ldr	x8, [sp, #0x1e0]
    10c0: b941dfed     	ldr	w13, [sp, #0x1dc]
    10c4: 1b0d7d8d     	mul	w13, w12, w13
    10c8: 11000dad     	add	w13, w13, #0x3
    10cc: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    10d0: bd414be0     	ldr	s0, [sp, #0x148]
    10d4: f940f3e8     	ldr	x8, [sp, #0x1e0]
    10d8: b941dfed     	ldr	w13, [sp, #0x1dc]
    10dc: 1b0d7d8d     	mul	w13, w12, w13
    10e0: 110011ad     	add	w13, w13, #0x4
    10e4: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    10e8: bd4147e0     	ldr	s0, [sp, #0x144]
    10ec: f940f3e8     	ldr	x8, [sp, #0x1e0]
    10f0: b941dfed     	ldr	w13, [sp, #0x1dc]
    10f4: 1b0d7d8d     	mul	w13, w12, w13
    10f8: 110015ad     	add	w13, w13, #0x5
    10fc: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1100: bd4143e0     	ldr	s0, [sp, #0x140]
    1104: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1108: b941dfed     	ldr	w13, [sp, #0x1dc]
    110c: 1b0d7d8d     	mul	w13, w12, w13
    1110: 110019ad     	add	w13, w13, #0x6
    1114: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1118: bd413fe0     	ldr	s0, [sp, #0x13c]
    111c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1120: b941dfed     	ldr	w13, [sp, #0x1dc]
    1124: 1b0d7d8d     	mul	w13, w12, w13
    1128: 11001dad     	add	w13, w13, #0x7
    112c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1130: bd413be0     	ldr	s0, [sp, #0x138]
    1134: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1138: b941dfed     	ldr	w13, [sp, #0x1dc]
    113c: 1b0d7d8d     	mul	w13, w12, w13
    1140: 110021ad     	add	w13, w13, #0x8
    1144: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1148: bd4137e0     	ldr	s0, [sp, #0x134]
    114c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1150: b941dfed     	ldr	w13, [sp, #0x1dc]
    1154: 1b0d7d8d     	mul	w13, w12, w13
    1158: 110025ad     	add	w13, w13, #0x9
    115c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1160: bd4133e0     	ldr	s0, [sp, #0x130]
    1164: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1168: b941dfed     	ldr	w13, [sp, #0x1dc]
    116c: 1b0d7d8d     	mul	w13, w12, w13
    1170: 110029ad     	add	w13, w13, #0xa
    1174: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1178: bd412fe0     	ldr	s0, [sp, #0x12c]
    117c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1180: b941dfed     	ldr	w13, [sp, #0x1dc]
    1184: 1b0d7d8d     	mul	w13, w12, w13
    1188: 11002dad     	add	w13, w13, #0xb
    118c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    1190: bd412be0     	ldr	s0, [sp, #0x128]
    1194: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1198: b941dfed     	ldr	w13, [sp, #0x1dc]
    119c: 1b0d7d8d     	mul	w13, w12, w13
    11a0: 110031ad     	add	w13, w13, #0xc
    11a4: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    11a8: bd4127e0     	ldr	s0, [sp, #0x124]
    11ac: f940f3e8     	ldr	x8, [sp, #0x1e0]
    11b0: b941dfed     	ldr	w13, [sp, #0x1dc]
    11b4: 1b0d7d8d     	mul	w13, w12, w13
    11b8: 110035ad     	add	w13, w13, #0xd
    11bc: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    11c0: bd4123e0     	ldr	s0, [sp, #0x120]
    11c4: f940f3e8     	ldr	x8, [sp, #0x1e0]
    11c8: b941dfed     	ldr	w13, [sp, #0x1dc]
    11cc: 1b0d7d8d     	mul	w13, w12, w13
    11d0: 110039ad     	add	w13, w13, #0xe
    11d4: bc2dd900     	str	s0, [x8, w13, sxtw #2]
    11d8: bd411fe0     	ldr	s0, [sp, #0x11c]
    11dc: f940f3e8     	ldr	x8, [sp, #0x1e0]
    11e0: b941dfed     	ldr	w13, [sp, #0x1dc]
    11e4: 1b0d7d8c     	mul	w12, w12, w13
    11e8: 11003d8c     	add	w12, w12, #0xf
    11ec: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    11f0: bd411be0     	ldr	s0, [sp, #0x118]
    11f4: f940f3e8     	ldr	x8, [sp, #0x1e0]
    11f8: b941dfec     	ldr	w12, [sp, #0x1dc]
    11fc: 1b0c7d6c     	mul	w12, w11, w12
    1200: 1100018c     	add	w12, w12, #0x0
    1204: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1208: bd4117e0     	ldr	s0, [sp, #0x114]
    120c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1210: b941dfec     	ldr	w12, [sp, #0x1dc]
    1214: 1b0c7d6c     	mul	w12, w11, w12
    1218: 1100058c     	add	w12, w12, #0x1
    121c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1220: bd4113e0     	ldr	s0, [sp, #0x110]
    1224: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1228: b941dfec     	ldr	w12, [sp, #0x1dc]
    122c: 1b0c7d6c     	mul	w12, w11, w12
    1230: 1100098c     	add	w12, w12, #0x2
    1234: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1238: bd410fe0     	ldr	s0, [sp, #0x10c]
    123c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1240: b941dfec     	ldr	w12, [sp, #0x1dc]
    1244: 1b0c7d6c     	mul	w12, w11, w12
    1248: 11000d8c     	add	w12, w12, #0x3
    124c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1250: bd410be0     	ldr	s0, [sp, #0x108]
    1254: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1258: b941dfec     	ldr	w12, [sp, #0x1dc]
    125c: 1b0c7d6c     	mul	w12, w11, w12
    1260: 1100118c     	add	w12, w12, #0x4
    1264: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1268: bd4107e0     	ldr	s0, [sp, #0x104]
    126c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1270: b941dfec     	ldr	w12, [sp, #0x1dc]
    1274: 1b0c7d6c     	mul	w12, w11, w12
    1278: 1100158c     	add	w12, w12, #0x5
    127c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1280: bd4103e0     	ldr	s0, [sp, #0x100]
    1284: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1288: b941dfec     	ldr	w12, [sp, #0x1dc]
    128c: 1b0c7d6c     	mul	w12, w11, w12
    1290: 1100198c     	add	w12, w12, #0x6
    1294: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1298: bd40ffe0     	ldr	s0, [sp, #0xfc]
    129c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    12a0: b941dfec     	ldr	w12, [sp, #0x1dc]
    12a4: 1b0c7d6c     	mul	w12, w11, w12
    12a8: 11001d8c     	add	w12, w12, #0x7
    12ac: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    12b0: bd40fbe0     	ldr	s0, [sp, #0xf8]
    12b4: f940f3e8     	ldr	x8, [sp, #0x1e0]
    12b8: b941dfec     	ldr	w12, [sp, #0x1dc]
    12bc: 1b0c7d6c     	mul	w12, w11, w12
    12c0: 1100218c     	add	w12, w12, #0x8
    12c4: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    12c8: bd40f7e0     	ldr	s0, [sp, #0xf4]
    12cc: f940f3e8     	ldr	x8, [sp, #0x1e0]
    12d0: b941dfec     	ldr	w12, [sp, #0x1dc]
    12d4: 1b0c7d6c     	mul	w12, w11, w12
    12d8: 1100258c     	add	w12, w12, #0x9
    12dc: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    12e0: bd40f3e0     	ldr	s0, [sp, #0xf0]
    12e4: f940f3e8     	ldr	x8, [sp, #0x1e0]
    12e8: b941dfec     	ldr	w12, [sp, #0x1dc]
    12ec: 1b0c7d6c     	mul	w12, w11, w12
    12f0: 1100298c     	add	w12, w12, #0xa
    12f4: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    12f8: bd40efe0     	ldr	s0, [sp, #0xec]
    12fc: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1300: b941dfec     	ldr	w12, [sp, #0x1dc]
    1304: 1b0c7d6c     	mul	w12, w11, w12
    1308: 11002d8c     	add	w12, w12, #0xb
    130c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1310: bd40ebe0     	ldr	s0, [sp, #0xe8]
    1314: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1318: b941dfec     	ldr	w12, [sp, #0x1dc]
    131c: 1b0c7d6c     	mul	w12, w11, w12
    1320: 1100318c     	add	w12, w12, #0xc
    1324: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1328: bd40e7e0     	ldr	s0, [sp, #0xe4]
    132c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1330: b941dfec     	ldr	w12, [sp, #0x1dc]
    1334: 1b0c7d6c     	mul	w12, w11, w12
    1338: 1100358c     	add	w12, w12, #0xd
    133c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1340: bd40e3e0     	ldr	s0, [sp, #0xe0]
    1344: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1348: b941dfec     	ldr	w12, [sp, #0x1dc]
    134c: 1b0c7d6c     	mul	w12, w11, w12
    1350: 1100398c     	add	w12, w12, #0xe
    1354: bc2cd900     	str	s0, [x8, w12, sxtw #2]
    1358: bd40dfe0     	ldr	s0, [sp, #0xdc]
    135c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1360: b941dfec     	ldr	w12, [sp, #0x1dc]
    1364: 1b0c7d6b     	mul	w11, w11, w12
    1368: 11003d6b     	add	w11, w11, #0xf
    136c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1370: bd40dbe0     	ldr	s0, [sp, #0xd8]
    1374: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1378: b941dfeb     	ldr	w11, [sp, #0x1dc]
    137c: 1b0b7d4b     	mul	w11, w10, w11
    1380: 1100016b     	add	w11, w11, #0x0
    1384: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1388: bd40d7e0     	ldr	s0, [sp, #0xd4]
    138c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1390: b941dfeb     	ldr	w11, [sp, #0x1dc]
    1394: 1b0b7d4b     	mul	w11, w10, w11
    1398: 1100056b     	add	w11, w11, #0x1
    139c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    13a0: bd40d3e0     	ldr	s0, [sp, #0xd0]
    13a4: f940f3e8     	ldr	x8, [sp, #0x1e0]
    13a8: b941dfeb     	ldr	w11, [sp, #0x1dc]
    13ac: 1b0b7d4b     	mul	w11, w10, w11
    13b0: 1100096b     	add	w11, w11, #0x2
    13b4: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    13b8: bd40cfe0     	ldr	s0, [sp, #0xcc]
    13bc: f940f3e8     	ldr	x8, [sp, #0x1e0]
    13c0: b941dfeb     	ldr	w11, [sp, #0x1dc]
    13c4: 1b0b7d4b     	mul	w11, w10, w11
    13c8: 11000d6b     	add	w11, w11, #0x3
    13cc: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    13d0: bd40cbe0     	ldr	s0, [sp, #0xc8]
    13d4: f940f3e8     	ldr	x8, [sp, #0x1e0]
    13d8: b941dfeb     	ldr	w11, [sp, #0x1dc]
    13dc: 1b0b7d4b     	mul	w11, w10, w11
    13e0: 1100116b     	add	w11, w11, #0x4
    13e4: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    13e8: bd40c7e0     	ldr	s0, [sp, #0xc4]
    13ec: f940f3e8     	ldr	x8, [sp, #0x1e0]
    13f0: b941dfeb     	ldr	w11, [sp, #0x1dc]
    13f4: 1b0b7d4b     	mul	w11, w10, w11
    13f8: 1100156b     	add	w11, w11, #0x5
    13fc: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1400: bd40c3e0     	ldr	s0, [sp, #0xc0]
    1404: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1408: b941dfeb     	ldr	w11, [sp, #0x1dc]
    140c: 1b0b7d4b     	mul	w11, w10, w11
    1410: 1100196b     	add	w11, w11, #0x6
    1414: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1418: bd40bfe0     	ldr	s0, [sp, #0xbc]
    141c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1420: b941dfeb     	ldr	w11, [sp, #0x1dc]
    1424: 1b0b7d4b     	mul	w11, w10, w11
    1428: 11001d6b     	add	w11, w11, #0x7
    142c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1430: bd40bbe0     	ldr	s0, [sp, #0xb8]
    1434: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1438: b941dfeb     	ldr	w11, [sp, #0x1dc]
    143c: 1b0b7d4b     	mul	w11, w10, w11
    1440: 1100216b     	add	w11, w11, #0x8
    1444: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1448: bd40b7e0     	ldr	s0, [sp, #0xb4]
    144c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1450: b941dfeb     	ldr	w11, [sp, #0x1dc]
    1454: 1b0b7d4b     	mul	w11, w10, w11
    1458: 1100256b     	add	w11, w11, #0x9
    145c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1460: bd40b3e0     	ldr	s0, [sp, #0xb0]
    1464: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1468: b941dfeb     	ldr	w11, [sp, #0x1dc]
    146c: 1b0b7d4b     	mul	w11, w10, w11
    1470: 1100296b     	add	w11, w11, #0xa
    1474: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1478: bd40afe0     	ldr	s0, [sp, #0xac]
    147c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1480: b941dfeb     	ldr	w11, [sp, #0x1dc]
    1484: 1b0b7d4b     	mul	w11, w10, w11
    1488: 11002d6b     	add	w11, w11, #0xb
    148c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    1490: bd40abe0     	ldr	s0, [sp, #0xa8]
    1494: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1498: b941dfeb     	ldr	w11, [sp, #0x1dc]
    149c: 1b0b7d4b     	mul	w11, w10, w11
    14a0: 1100316b     	add	w11, w11, #0xc
    14a4: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    14a8: bd40a7e0     	ldr	s0, [sp, #0xa4]
    14ac: f940f3e8     	ldr	x8, [sp, #0x1e0]
    14b0: b941dfeb     	ldr	w11, [sp, #0x1dc]
    14b4: 1b0b7d4b     	mul	w11, w10, w11
    14b8: 1100356b     	add	w11, w11, #0xd
    14bc: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    14c0: bd40a3e0     	ldr	s0, [sp, #0xa0]
    14c4: f940f3e8     	ldr	x8, [sp, #0x1e0]
    14c8: b941dfeb     	ldr	w11, [sp, #0x1dc]
    14cc: 1b0b7d4b     	mul	w11, w10, w11
    14d0: 1100396b     	add	w11, w11, #0xe
    14d4: bc2bd900     	str	s0, [x8, w11, sxtw #2]
    14d8: bd409fe0     	ldr	s0, [sp, #0x9c]
    14dc: f940f3e8     	ldr	x8, [sp, #0x1e0]
    14e0: b941dfeb     	ldr	w11, [sp, #0x1dc]
    14e4: 1b0b7d4a     	mul	w10, w10, w11
    14e8: 11003d4a     	add	w10, w10, #0xf
    14ec: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    14f0: bd409be0     	ldr	s0, [sp, #0x98]
    14f4: f940f3e8     	ldr	x8, [sp, #0x1e0]
    14f8: b941dfea     	ldr	w10, [sp, #0x1dc]
    14fc: 1b0a7d2a     	mul	w10, w9, w10
    1500: 1100014a     	add	w10, w10, #0x0
    1504: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1508: bd4097e0     	ldr	s0, [sp, #0x94]
    150c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1510: b941dfea     	ldr	w10, [sp, #0x1dc]
    1514: 1b0a7d2a     	mul	w10, w9, w10
    1518: 1100054a     	add	w10, w10, #0x1
    151c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1520: bd4093e0     	ldr	s0, [sp, #0x90]
    1524: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1528: b941dfea     	ldr	w10, [sp, #0x1dc]
    152c: 1b0a7d2a     	mul	w10, w9, w10
    1530: 1100094a     	add	w10, w10, #0x2
    1534: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1538: bd408fe0     	ldr	s0, [sp, #0x8c]
    153c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1540: b941dfea     	ldr	w10, [sp, #0x1dc]
    1544: 1b0a7d2a     	mul	w10, w9, w10
    1548: 11000d4a     	add	w10, w10, #0x3
    154c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1550: bd408be0     	ldr	s0, [sp, #0x88]
    1554: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1558: b941dfea     	ldr	w10, [sp, #0x1dc]
    155c: 1b0a7d2a     	mul	w10, w9, w10
    1560: 1100114a     	add	w10, w10, #0x4
    1564: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1568: bd4087e0     	ldr	s0, [sp, #0x84]
    156c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1570: b941dfea     	ldr	w10, [sp, #0x1dc]
    1574: 1b0a7d2a     	mul	w10, w9, w10
    1578: 1100154a     	add	w10, w10, #0x5
    157c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1580: bd4083e0     	ldr	s0, [sp, #0x80]
    1584: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1588: b941dfea     	ldr	w10, [sp, #0x1dc]
    158c: 1b0a7d2a     	mul	w10, w9, w10
    1590: 1100194a     	add	w10, w10, #0x6
    1594: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1598: bd407fe0     	ldr	s0, [sp, #0x7c]
    159c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    15a0: b941dfea     	ldr	w10, [sp, #0x1dc]
    15a4: 1b0a7d2a     	mul	w10, w9, w10
    15a8: 11001d4a     	add	w10, w10, #0x7
    15ac: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    15b0: bd407be0     	ldr	s0, [sp, #0x78]
    15b4: f940f3e8     	ldr	x8, [sp, #0x1e0]
    15b8: b941dfea     	ldr	w10, [sp, #0x1dc]
    15bc: 1b0a7d2a     	mul	w10, w9, w10
    15c0: 1100214a     	add	w10, w10, #0x8
    15c4: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    15c8: bd4077e0     	ldr	s0, [sp, #0x74]
    15cc: f940f3e8     	ldr	x8, [sp, #0x1e0]
    15d0: b941dfea     	ldr	w10, [sp, #0x1dc]
    15d4: 1b0a7d2a     	mul	w10, w9, w10
    15d8: 1100254a     	add	w10, w10, #0x9
    15dc: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    15e0: bd4073e0     	ldr	s0, [sp, #0x70]
    15e4: f940f3e8     	ldr	x8, [sp, #0x1e0]
    15e8: b941dfea     	ldr	w10, [sp, #0x1dc]
    15ec: 1b0a7d2a     	mul	w10, w9, w10
    15f0: 1100294a     	add	w10, w10, #0xa
    15f4: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    15f8: bd406fe0     	ldr	s0, [sp, #0x6c]
    15fc: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1600: b941dfea     	ldr	w10, [sp, #0x1dc]
    1604: 1b0a7d2a     	mul	w10, w9, w10
    1608: 11002d4a     	add	w10, w10, #0xb
    160c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1610: bd406be0     	ldr	s0, [sp, #0x68]
    1614: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1618: b941dfea     	ldr	w10, [sp, #0x1dc]
    161c: 1b0a7d2a     	mul	w10, w9, w10
    1620: 1100314a     	add	w10, w10, #0xc
    1624: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1628: bd4067e0     	ldr	s0, [sp, #0x64]
    162c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1630: b941dfea     	ldr	w10, [sp, #0x1dc]
    1634: 1b0a7d2a     	mul	w10, w9, w10
    1638: 1100354a     	add	w10, w10, #0xd
    163c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1640: bd4063e0     	ldr	s0, [sp, #0x60]
    1644: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1648: b941dfea     	ldr	w10, [sp, #0x1dc]
    164c: 1b0a7d2a     	mul	w10, w9, w10
    1650: 1100394a     	add	w10, w10, #0xe
    1654: bc2ad900     	str	s0, [x8, w10, sxtw #2]
    1658: bd405fe0     	ldr	s0, [sp, #0x5c]
    165c: f940f3e8     	ldr	x8, [sp, #0x1e0]
    1660: b941dfea     	ldr	w10, [sp, #0x1dc]
    1664: 1b0a7d29     	mul	w9, w9, w10
    1668: 11003d29     	add	w9, w9, #0xf
    166c: bc29d900     	str	s0, [x8, w9, sxtw #2]
    1670: 910843ff     	add	sp, sp, #0x210
    1674: f84107fd     	ldr	x29, [sp], #0x10
    1678: d65f03c0     	ret
