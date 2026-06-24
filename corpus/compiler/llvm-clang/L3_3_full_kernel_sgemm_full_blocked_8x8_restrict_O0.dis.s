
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
     1a8: b9014bff     	str	wzr, [sp, #0x148]
     1ac: b90147ff     	str	wzr, [sp, #0x144]
     1b0: b90143ff     	str	wzr, [sp, #0x140]
     1b4: b9013fff     	str	wzr, [sp, #0x13c]
     1b8: b9013bff     	str	wzr, [sp, #0x138]
     1bc: b90137ff     	str	wzr, [sp, #0x134]
     1c0: b90133ff     	str	wzr, [sp, #0x130]
     1c4: b9012fff     	str	wzr, [sp, #0x12c]
     1c8: b9012bff     	str	wzr, [sp, #0x128]
     1cc: b90127ff     	str	wzr, [sp, #0x124]
     1d0: b90123ff     	str	wzr, [sp, #0x120]
     1d4: b9011fff     	str	wzr, [sp, #0x11c]
     1d8: b9011bff     	str	wzr, [sp, #0x118]
     1dc: b90117ff     	str	wzr, [sp, #0x114]
     1e0: b90113ff     	str	wzr, [sp, #0x110]
     1e4: b9010fff     	str	wzr, [sp, #0x10c]
     1e8: b9010bff     	str	wzr, [sp, #0x108]
     1ec: b90107ff     	str	wzr, [sp, #0x104]
     1f0: b90103ff     	str	wzr, [sp, #0x100]
     1f4: b900ffff     	str	wzr, [sp, #0xfc]
     1f8: b900fbff     	str	wzr, [sp, #0xf8]
     1fc: b900f7ff     	str	wzr, [sp, #0xf4]
     200: b900f3ff     	str	wzr, [sp, #0xf0]
     204: b900efff     	str	wzr, [sp, #0xec]
     208: b900ebff     	str	wzr, [sp, #0xe8]
     20c: b900e7ff     	str	wzr, [sp, #0xe4]
     210: b900e3ff     	str	wzr, [sp, #0xe0]
     214: b900dfff     	str	wzr, [sp, #0xdc]
     218: b900dbff     	str	wzr, [sp, #0xd8]
     21c: b900d7ff     	str	wzr, [sp, #0xd4]
     220: b900d3ff     	str	wzr, [sp, #0xd0]
     224: b900cfff     	str	wzr, [sp, #0xcc]
     228: b900cbff     	str	wzr, [sp, #0xc8]
     22c: b900c7ff     	str	wzr, [sp, #0xc4]
     230: b900c3ff     	str	wzr, [sp, #0xc0]
     234: b900bfff     	str	wzr, [sp, #0xbc]
     238: b900bbff     	str	wzr, [sp, #0xb8]
     23c: b900b7ff     	str	wzr, [sp, #0xb4]
     240: b900b3ff     	str	wzr, [sp, #0xb0]
     244: b900afff     	str	wzr, [sp, #0xac]
     248: b900abff     	str	wzr, [sp, #0xa8]
     24c: b900a7ff     	str	wzr, [sp, #0xa4]
     250: b900a3ff     	str	wzr, [sp, #0xa0]
     254: b9009fff     	str	wzr, [sp, #0x9c]
     258: b9009bff     	str	wzr, [sp, #0x98]
     25c: b90097ff     	str	wzr, [sp, #0x94]
     260: b90093ff     	str	wzr, [sp, #0x90]
     264: b9008fff     	str	wzr, [sp, #0x8c]
     268: b9008bff     	str	wzr, [sp, #0x88]
     26c: b90087ff     	str	wzr, [sp, #0x84]
     270: b90083ff     	str	wzr, [sp, #0x80]
     274: b9007fff     	str	wzr, [sp, #0x7c]
     278: b9007bff     	str	wzr, [sp, #0x78]
     27c: b90077ff     	str	wzr, [sp, #0x74]
     280: b90073ff     	str	wzr, [sp, #0x70]
     284: b9006fff     	str	wzr, [sp, #0x6c]
     288: b9006bff     	str	wzr, [sp, #0x68]
     28c: b90067ff     	str	wzr, [sp, #0x64]
     290: b90063ff     	str	wzr, [sp, #0x60]
     294: b9005fff     	str	wzr, [sp, #0x5c]
     298: b9005bff     	str	wzr, [sp, #0x58]
     29c: b90057ff     	str	wzr, [sp, #0x54]
     2a0: b90053ff     	str	wzr, [sp, #0x50]
     2a4: b9004fff     	str	wzr, [sp, #0x4c]
     2a8: b9004bff     	str	wzr, [sp, #0x48]
     2ac: 14000001     	b	0x2b0 <sgemm_micro_8x8_varK+0x12c>
     2b0: b9404be8     	ldr	w8, [sp, #0x48]
     2b4: b9417fe9     	ldr	w9, [sp, #0x17c]
     2b8: 6b090108     	subs	w8, w8, w9
     2bc: 540037ea     	b.ge	0x9b8 <sgemm_micro_8x8_varK+0x834>
     2c0: 14000001     	b	0x2c4 <sgemm_micro_8x8_varK+0x140>
     2c4: f940bbe8     	ldr	x8, [sp, #0x170]
     2c8: b9416fea     	ldr	w10, [sp, #0x16c]
     2cc: 2a1f03e9     	mov	w9, wzr
     2d0: 1b0a7d29     	mul	w9, w9, w10
     2d4: b9404bea     	ldr	w10, [sp, #0x48]
     2d8: 0b0a0129     	add	w9, w9, w10
     2dc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     2e0: bd0047e0     	str	s0, [sp, #0x44]
     2e4: f940bbe8     	ldr	x8, [sp, #0x170]
     2e8: b9416fea     	ldr	w10, [sp, #0x16c]
     2ec: 52800029     	mov	w9, #0x1                // =1
     2f0: 1b0a7d29     	mul	w9, w9, w10
     2f4: b9404bea     	ldr	w10, [sp, #0x48]
     2f8: 0b0a0129     	add	w9, w9, w10
     2fc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     300: bd0043e0     	str	s0, [sp, #0x40]
     304: f940bbe8     	ldr	x8, [sp, #0x170]
     308: b9416fea     	ldr	w10, [sp, #0x16c]
     30c: 52800049     	mov	w9, #0x2                // =2
     310: 1b0a7d29     	mul	w9, w9, w10
     314: b9404bea     	ldr	w10, [sp, #0x48]
     318: 0b0a0129     	add	w9, w9, w10
     31c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     320: bd003fe0     	str	s0, [sp, #0x3c]
     324: f940bbe8     	ldr	x8, [sp, #0x170]
     328: b9416fea     	ldr	w10, [sp, #0x16c]
     32c: 52800069     	mov	w9, #0x3                // =3
     330: 1b0a7d29     	mul	w9, w9, w10
     334: b9404bea     	ldr	w10, [sp, #0x48]
     338: 0b0a0129     	add	w9, w9, w10
     33c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     340: bd003be0     	str	s0, [sp, #0x38]
     344: f940bbe8     	ldr	x8, [sp, #0x170]
     348: b9416fea     	ldr	w10, [sp, #0x16c]
     34c: 52800089     	mov	w9, #0x4                // =4
     350: 1b0a7d29     	mul	w9, w9, w10
     354: b9404bea     	ldr	w10, [sp, #0x48]
     358: 0b0a0129     	add	w9, w9, w10
     35c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     360: bd0037e0     	str	s0, [sp, #0x34]
     364: f940bbe8     	ldr	x8, [sp, #0x170]
     368: b9416fea     	ldr	w10, [sp, #0x16c]
     36c: 528000a9     	mov	w9, #0x5                // =5
     370: 1b0a7d29     	mul	w9, w9, w10
     374: b9404bea     	ldr	w10, [sp, #0x48]
     378: 0b0a0129     	add	w9, w9, w10
     37c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     380: bd0033e0     	str	s0, [sp, #0x30]
     384: f940bbe8     	ldr	x8, [sp, #0x170]
     388: b9416fea     	ldr	w10, [sp, #0x16c]
     38c: 528000c9     	mov	w9, #0x6                // =6
     390: 1b0a7d29     	mul	w9, w9, w10
     394: b9404bea     	ldr	w10, [sp, #0x48]
     398: 0b0a0129     	add	w9, w9, w10
     39c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3a0: bd002fe0     	str	s0, [sp, #0x2c]
     3a4: f940bbe8     	ldr	x8, [sp, #0x170]
     3a8: b9416fea     	ldr	w10, [sp, #0x16c]
     3ac: 528000e9     	mov	w9, #0x7                // =7
     3b0: 1b0a7d29     	mul	w9, w9, w10
     3b4: b9404bea     	ldr	w10, [sp, #0x48]
     3b8: 0b0a0129     	add	w9, w9, w10
     3bc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3c0: bd002be0     	str	s0, [sp, #0x28]
     3c4: f940b3e8     	ldr	x8, [sp, #0x160]
     3c8: b9404be9     	ldr	w9, [sp, #0x48]
     3cc: b9415fea     	ldr	w10, [sp, #0x15c]
     3d0: 1b0a7d29     	mul	w9, w9, w10
     3d4: 11000129     	add	w9, w9, #0x0
     3d8: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3dc: bd0027e0     	str	s0, [sp, #0x24]
     3e0: f940b3e8     	ldr	x8, [sp, #0x160]
     3e4: b9404be9     	ldr	w9, [sp, #0x48]
     3e8: b9415fea     	ldr	w10, [sp, #0x15c]
     3ec: 1b0a7d29     	mul	w9, w9, w10
     3f0: 11000529     	add	w9, w9, #0x1
     3f4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3f8: bd0023e0     	str	s0, [sp, #0x20]
     3fc: f940b3e8     	ldr	x8, [sp, #0x160]
     400: b9404be9     	ldr	w9, [sp, #0x48]
     404: b9415fea     	ldr	w10, [sp, #0x15c]
     408: 1b0a7d29     	mul	w9, w9, w10
     40c: 11000929     	add	w9, w9, #0x2
     410: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     414: bd001fe0     	str	s0, [sp, #0x1c]
     418: f940b3e8     	ldr	x8, [sp, #0x160]
     41c: b9404be9     	ldr	w9, [sp, #0x48]
     420: b9415fea     	ldr	w10, [sp, #0x15c]
     424: 1b0a7d29     	mul	w9, w9, w10
     428: 11000d29     	add	w9, w9, #0x3
     42c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     430: bd001be0     	str	s0, [sp, #0x18]
     434: f940b3e8     	ldr	x8, [sp, #0x160]
     438: b9404be9     	ldr	w9, [sp, #0x48]
     43c: b9415fea     	ldr	w10, [sp, #0x15c]
     440: 1b0a7d29     	mul	w9, w9, w10
     444: 11001129     	add	w9, w9, #0x4
     448: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     44c: bd0017e0     	str	s0, [sp, #0x14]
     450: f940b3e8     	ldr	x8, [sp, #0x160]
     454: b9404be9     	ldr	w9, [sp, #0x48]
     458: b9415fea     	ldr	w10, [sp, #0x15c]
     45c: 1b0a7d29     	mul	w9, w9, w10
     460: 11001529     	add	w9, w9, #0x5
     464: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     468: bd0013e0     	str	s0, [sp, #0x10]
     46c: f940b3e8     	ldr	x8, [sp, #0x160]
     470: b9404be9     	ldr	w9, [sp, #0x48]
     474: b9415fea     	ldr	w10, [sp, #0x15c]
     478: 1b0a7d29     	mul	w9, w9, w10
     47c: 11001929     	add	w9, w9, #0x6
     480: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     484: bd000fe0     	str	s0, [sp, #0xc]
     488: f940b3e8     	ldr	x8, [sp, #0x160]
     48c: b9404be9     	ldr	w9, [sp, #0x48]
     490: b9415fea     	ldr	w10, [sp, #0x15c]
     494: 1b0a7d29     	mul	w9, w9, w10
     498: 11001d29     	add	w9, w9, #0x7
     49c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     4a0: bd000be0     	str	s0, [sp, #0x8]
     4a4: bd4047e0     	ldr	s0, [sp, #0x44]
     4a8: bd4027e1     	ldr	s1, [sp, #0x24]
     4ac: bd414be2     	ldr	s2, [sp, #0x148]
     4b0: 1f010800     	fmadd	s0, s0, s1, s2
     4b4: bd014be0     	str	s0, [sp, #0x148]
     4b8: bd4047e0     	ldr	s0, [sp, #0x44]
     4bc: bd4023e1     	ldr	s1, [sp, #0x20]
     4c0: bd4147e2     	ldr	s2, [sp, #0x144]
     4c4: 1f010800     	fmadd	s0, s0, s1, s2
     4c8: bd0147e0     	str	s0, [sp, #0x144]
     4cc: bd4047e0     	ldr	s0, [sp, #0x44]
     4d0: bd401fe1     	ldr	s1, [sp, #0x1c]
     4d4: bd4143e2     	ldr	s2, [sp, #0x140]
     4d8: 1f010800     	fmadd	s0, s0, s1, s2
     4dc: bd0143e0     	str	s0, [sp, #0x140]
     4e0: bd4047e0     	ldr	s0, [sp, #0x44]
     4e4: bd401be1     	ldr	s1, [sp, #0x18]
     4e8: bd413fe2     	ldr	s2, [sp, #0x13c]
     4ec: 1f010800     	fmadd	s0, s0, s1, s2
     4f0: bd013fe0     	str	s0, [sp, #0x13c]
     4f4: bd4047e0     	ldr	s0, [sp, #0x44]
     4f8: bd4017e1     	ldr	s1, [sp, #0x14]
     4fc: bd413be2     	ldr	s2, [sp, #0x138]
     500: 1f010800     	fmadd	s0, s0, s1, s2
     504: bd013be0     	str	s0, [sp, #0x138]
     508: bd4047e0     	ldr	s0, [sp, #0x44]
     50c: bd4013e1     	ldr	s1, [sp, #0x10]
     510: bd4137e2     	ldr	s2, [sp, #0x134]
     514: 1f010800     	fmadd	s0, s0, s1, s2
     518: bd0137e0     	str	s0, [sp, #0x134]
     51c: bd4047e0     	ldr	s0, [sp, #0x44]
     520: bd400fe1     	ldr	s1, [sp, #0xc]
     524: bd4133e2     	ldr	s2, [sp, #0x130]
     528: 1f010800     	fmadd	s0, s0, s1, s2
     52c: bd0133e0     	str	s0, [sp, #0x130]
     530: bd4047e0     	ldr	s0, [sp, #0x44]
     534: bd400be1     	ldr	s1, [sp, #0x8]
     538: bd412fe2     	ldr	s2, [sp, #0x12c]
     53c: 1f010800     	fmadd	s0, s0, s1, s2
     540: bd012fe0     	str	s0, [sp, #0x12c]
     544: bd4043e0     	ldr	s0, [sp, #0x40]
     548: bd4027e1     	ldr	s1, [sp, #0x24]
     54c: bd412be2     	ldr	s2, [sp, #0x128]
     550: 1f010800     	fmadd	s0, s0, s1, s2
     554: bd012be0     	str	s0, [sp, #0x128]
     558: bd4043e0     	ldr	s0, [sp, #0x40]
     55c: bd4023e1     	ldr	s1, [sp, #0x20]
     560: bd4127e2     	ldr	s2, [sp, #0x124]
     564: 1f010800     	fmadd	s0, s0, s1, s2
     568: bd0127e0     	str	s0, [sp, #0x124]
     56c: bd4043e0     	ldr	s0, [sp, #0x40]
     570: bd401fe1     	ldr	s1, [sp, #0x1c]
     574: bd4123e2     	ldr	s2, [sp, #0x120]
     578: 1f010800     	fmadd	s0, s0, s1, s2
     57c: bd0123e0     	str	s0, [sp, #0x120]
     580: bd4043e0     	ldr	s0, [sp, #0x40]
     584: bd401be1     	ldr	s1, [sp, #0x18]
     588: bd411fe2     	ldr	s2, [sp, #0x11c]
     58c: 1f010800     	fmadd	s0, s0, s1, s2
     590: bd011fe0     	str	s0, [sp, #0x11c]
     594: bd4043e0     	ldr	s0, [sp, #0x40]
     598: bd4017e1     	ldr	s1, [sp, #0x14]
     59c: bd411be2     	ldr	s2, [sp, #0x118]
     5a0: 1f010800     	fmadd	s0, s0, s1, s2
     5a4: bd011be0     	str	s0, [sp, #0x118]
     5a8: bd4043e0     	ldr	s0, [sp, #0x40]
     5ac: bd4013e1     	ldr	s1, [sp, #0x10]
     5b0: bd4117e2     	ldr	s2, [sp, #0x114]
     5b4: 1f010800     	fmadd	s0, s0, s1, s2
     5b8: bd0117e0     	str	s0, [sp, #0x114]
     5bc: bd4043e0     	ldr	s0, [sp, #0x40]
     5c0: bd400fe1     	ldr	s1, [sp, #0xc]
     5c4: bd4113e2     	ldr	s2, [sp, #0x110]
     5c8: 1f010800     	fmadd	s0, s0, s1, s2
     5cc: bd0113e0     	str	s0, [sp, #0x110]
     5d0: bd4043e0     	ldr	s0, [sp, #0x40]
     5d4: bd400be1     	ldr	s1, [sp, #0x8]
     5d8: bd410fe2     	ldr	s2, [sp, #0x10c]
     5dc: 1f010800     	fmadd	s0, s0, s1, s2
     5e0: bd010fe0     	str	s0, [sp, #0x10c]
     5e4: bd403fe0     	ldr	s0, [sp, #0x3c]
     5e8: bd4027e1     	ldr	s1, [sp, #0x24]
     5ec: bd410be2     	ldr	s2, [sp, #0x108]
     5f0: 1f010800     	fmadd	s0, s0, s1, s2
     5f4: bd010be0     	str	s0, [sp, #0x108]
     5f8: bd403fe0     	ldr	s0, [sp, #0x3c]
     5fc: bd4023e1     	ldr	s1, [sp, #0x20]
     600: bd4107e2     	ldr	s2, [sp, #0x104]
     604: 1f010800     	fmadd	s0, s0, s1, s2
     608: bd0107e0     	str	s0, [sp, #0x104]
     60c: bd403fe0     	ldr	s0, [sp, #0x3c]
     610: bd401fe1     	ldr	s1, [sp, #0x1c]
     614: bd4103e2     	ldr	s2, [sp, #0x100]
     618: 1f010800     	fmadd	s0, s0, s1, s2
     61c: bd0103e0     	str	s0, [sp, #0x100]
     620: bd403fe0     	ldr	s0, [sp, #0x3c]
     624: bd401be1     	ldr	s1, [sp, #0x18]
     628: bd40ffe2     	ldr	s2, [sp, #0xfc]
     62c: 1f010800     	fmadd	s0, s0, s1, s2
     630: bd00ffe0     	str	s0, [sp, #0xfc]
     634: bd403fe0     	ldr	s0, [sp, #0x3c]
     638: bd4017e1     	ldr	s1, [sp, #0x14]
     63c: bd40fbe2     	ldr	s2, [sp, #0xf8]
     640: 1f010800     	fmadd	s0, s0, s1, s2
     644: bd00fbe0     	str	s0, [sp, #0xf8]
     648: bd403fe0     	ldr	s0, [sp, #0x3c]
     64c: bd4013e1     	ldr	s1, [sp, #0x10]
     650: bd40f7e2     	ldr	s2, [sp, #0xf4]
     654: 1f010800     	fmadd	s0, s0, s1, s2
     658: bd00f7e0     	str	s0, [sp, #0xf4]
     65c: bd403fe0     	ldr	s0, [sp, #0x3c]
     660: bd400fe1     	ldr	s1, [sp, #0xc]
     664: bd40f3e2     	ldr	s2, [sp, #0xf0]
     668: 1f010800     	fmadd	s0, s0, s1, s2
     66c: bd00f3e0     	str	s0, [sp, #0xf0]
     670: bd403fe0     	ldr	s0, [sp, #0x3c]
     674: bd400be1     	ldr	s1, [sp, #0x8]
     678: bd40efe2     	ldr	s2, [sp, #0xec]
     67c: 1f010800     	fmadd	s0, s0, s1, s2
     680: bd00efe0     	str	s0, [sp, #0xec]
     684: bd403be0     	ldr	s0, [sp, #0x38]
     688: bd4027e1     	ldr	s1, [sp, #0x24]
     68c: bd40ebe2     	ldr	s2, [sp, #0xe8]
     690: 1f010800     	fmadd	s0, s0, s1, s2
     694: bd00ebe0     	str	s0, [sp, #0xe8]
     698: bd403be0     	ldr	s0, [sp, #0x38]
     69c: bd4023e1     	ldr	s1, [sp, #0x20]
     6a0: bd40e7e2     	ldr	s2, [sp, #0xe4]
     6a4: 1f010800     	fmadd	s0, s0, s1, s2
     6a8: bd00e7e0     	str	s0, [sp, #0xe4]
     6ac: bd403be0     	ldr	s0, [sp, #0x38]
     6b0: bd401fe1     	ldr	s1, [sp, #0x1c]
     6b4: bd40e3e2     	ldr	s2, [sp, #0xe0]
     6b8: 1f010800     	fmadd	s0, s0, s1, s2
     6bc: bd00e3e0     	str	s0, [sp, #0xe0]
     6c0: bd403be0     	ldr	s0, [sp, #0x38]
     6c4: bd401be1     	ldr	s1, [sp, #0x18]
     6c8: bd40dfe2     	ldr	s2, [sp, #0xdc]
     6cc: 1f010800     	fmadd	s0, s0, s1, s2
     6d0: bd00dfe0     	str	s0, [sp, #0xdc]
     6d4: bd403be0     	ldr	s0, [sp, #0x38]
     6d8: bd4017e1     	ldr	s1, [sp, #0x14]
     6dc: bd40dbe2     	ldr	s2, [sp, #0xd8]
     6e0: 1f010800     	fmadd	s0, s0, s1, s2
     6e4: bd00dbe0     	str	s0, [sp, #0xd8]
     6e8: bd403be0     	ldr	s0, [sp, #0x38]
     6ec: bd4013e1     	ldr	s1, [sp, #0x10]
     6f0: bd40d7e2     	ldr	s2, [sp, #0xd4]
     6f4: 1f010800     	fmadd	s0, s0, s1, s2
     6f8: bd00d7e0     	str	s0, [sp, #0xd4]
     6fc: bd403be0     	ldr	s0, [sp, #0x38]
     700: bd400fe1     	ldr	s1, [sp, #0xc]
     704: bd40d3e2     	ldr	s2, [sp, #0xd0]
     708: 1f010800     	fmadd	s0, s0, s1, s2
     70c: bd00d3e0     	str	s0, [sp, #0xd0]
     710: bd403be0     	ldr	s0, [sp, #0x38]
     714: bd400be1     	ldr	s1, [sp, #0x8]
     718: bd40cfe2     	ldr	s2, [sp, #0xcc]
     71c: 1f010800     	fmadd	s0, s0, s1, s2
     720: bd00cfe0     	str	s0, [sp, #0xcc]
     724: bd4037e0     	ldr	s0, [sp, #0x34]
     728: bd4027e1     	ldr	s1, [sp, #0x24]
     72c: bd40cbe2     	ldr	s2, [sp, #0xc8]
     730: 1f010800     	fmadd	s0, s0, s1, s2
     734: bd00cbe0     	str	s0, [sp, #0xc8]
     738: bd4037e0     	ldr	s0, [sp, #0x34]
     73c: bd4023e1     	ldr	s1, [sp, #0x20]
     740: bd40c7e2     	ldr	s2, [sp, #0xc4]
     744: 1f010800     	fmadd	s0, s0, s1, s2
     748: bd00c7e0     	str	s0, [sp, #0xc4]
     74c: bd4037e0     	ldr	s0, [sp, #0x34]
     750: bd401fe1     	ldr	s1, [sp, #0x1c]
     754: bd40c3e2     	ldr	s2, [sp, #0xc0]
     758: 1f010800     	fmadd	s0, s0, s1, s2
     75c: bd00c3e0     	str	s0, [sp, #0xc0]
     760: bd4037e0     	ldr	s0, [sp, #0x34]
     764: bd401be1     	ldr	s1, [sp, #0x18]
     768: bd40bfe2     	ldr	s2, [sp, #0xbc]
     76c: 1f010800     	fmadd	s0, s0, s1, s2
     770: bd00bfe0     	str	s0, [sp, #0xbc]
     774: bd4037e0     	ldr	s0, [sp, #0x34]
     778: bd4017e1     	ldr	s1, [sp, #0x14]
     77c: bd40bbe2     	ldr	s2, [sp, #0xb8]
     780: 1f010800     	fmadd	s0, s0, s1, s2
     784: bd00bbe0     	str	s0, [sp, #0xb8]
     788: bd4037e0     	ldr	s0, [sp, #0x34]
     78c: bd4013e1     	ldr	s1, [sp, #0x10]
     790: bd40b7e2     	ldr	s2, [sp, #0xb4]
     794: 1f010800     	fmadd	s0, s0, s1, s2
     798: bd00b7e0     	str	s0, [sp, #0xb4]
     79c: bd4037e0     	ldr	s0, [sp, #0x34]
     7a0: bd400fe1     	ldr	s1, [sp, #0xc]
     7a4: bd40b3e2     	ldr	s2, [sp, #0xb0]
     7a8: 1f010800     	fmadd	s0, s0, s1, s2
     7ac: bd00b3e0     	str	s0, [sp, #0xb0]
     7b0: bd4037e0     	ldr	s0, [sp, #0x34]
     7b4: bd400be1     	ldr	s1, [sp, #0x8]
     7b8: bd40afe2     	ldr	s2, [sp, #0xac]
     7bc: 1f010800     	fmadd	s0, s0, s1, s2
     7c0: bd00afe0     	str	s0, [sp, #0xac]
     7c4: bd4033e0     	ldr	s0, [sp, #0x30]
     7c8: bd4027e1     	ldr	s1, [sp, #0x24]
     7cc: bd40abe2     	ldr	s2, [sp, #0xa8]
     7d0: 1f010800     	fmadd	s0, s0, s1, s2
     7d4: bd00abe0     	str	s0, [sp, #0xa8]
     7d8: bd4033e0     	ldr	s0, [sp, #0x30]
     7dc: bd4023e1     	ldr	s1, [sp, #0x20]
     7e0: bd40a7e2     	ldr	s2, [sp, #0xa4]
     7e4: 1f010800     	fmadd	s0, s0, s1, s2
     7e8: bd00a7e0     	str	s0, [sp, #0xa4]
     7ec: bd4033e0     	ldr	s0, [sp, #0x30]
     7f0: bd401fe1     	ldr	s1, [sp, #0x1c]
     7f4: bd40a3e2     	ldr	s2, [sp, #0xa0]
     7f8: 1f010800     	fmadd	s0, s0, s1, s2
     7fc: bd00a3e0     	str	s0, [sp, #0xa0]
     800: bd4033e0     	ldr	s0, [sp, #0x30]
     804: bd401be1     	ldr	s1, [sp, #0x18]
     808: bd409fe2     	ldr	s2, [sp, #0x9c]
     80c: 1f010800     	fmadd	s0, s0, s1, s2
     810: bd009fe0     	str	s0, [sp, #0x9c]
     814: bd4033e0     	ldr	s0, [sp, #0x30]
     818: bd4017e1     	ldr	s1, [sp, #0x14]
     81c: bd409be2     	ldr	s2, [sp, #0x98]
     820: 1f010800     	fmadd	s0, s0, s1, s2
     824: bd009be0     	str	s0, [sp, #0x98]
     828: bd4033e0     	ldr	s0, [sp, #0x30]
     82c: bd4013e1     	ldr	s1, [sp, #0x10]
     830: bd4097e2     	ldr	s2, [sp, #0x94]
     834: 1f010800     	fmadd	s0, s0, s1, s2
     838: bd0097e0     	str	s0, [sp, #0x94]
     83c: bd4033e0     	ldr	s0, [sp, #0x30]
     840: bd400fe1     	ldr	s1, [sp, #0xc]
     844: bd4093e2     	ldr	s2, [sp, #0x90]
     848: 1f010800     	fmadd	s0, s0, s1, s2
     84c: bd0093e0     	str	s0, [sp, #0x90]
     850: bd4033e0     	ldr	s0, [sp, #0x30]
     854: bd400be1     	ldr	s1, [sp, #0x8]
     858: bd408fe2     	ldr	s2, [sp, #0x8c]
     85c: 1f010800     	fmadd	s0, s0, s1, s2
     860: bd008fe0     	str	s0, [sp, #0x8c]
     864: bd402fe0     	ldr	s0, [sp, #0x2c]
     868: bd4027e1     	ldr	s1, [sp, #0x24]
     86c: bd408be2     	ldr	s2, [sp, #0x88]
     870: 1f010800     	fmadd	s0, s0, s1, s2
     874: bd008be0     	str	s0, [sp, #0x88]
     878: bd402fe0     	ldr	s0, [sp, #0x2c]
     87c: bd4023e1     	ldr	s1, [sp, #0x20]
     880: bd4087e2     	ldr	s2, [sp, #0x84]
     884: 1f010800     	fmadd	s0, s0, s1, s2
     888: bd0087e0     	str	s0, [sp, #0x84]
     88c: bd402fe0     	ldr	s0, [sp, #0x2c]
     890: bd401fe1     	ldr	s1, [sp, #0x1c]
     894: bd4083e2     	ldr	s2, [sp, #0x80]
     898: 1f010800     	fmadd	s0, s0, s1, s2
     89c: bd0083e0     	str	s0, [sp, #0x80]
     8a0: bd402fe0     	ldr	s0, [sp, #0x2c]
     8a4: bd401be1     	ldr	s1, [sp, #0x18]
     8a8: bd407fe2     	ldr	s2, [sp, #0x7c]
     8ac: 1f010800     	fmadd	s0, s0, s1, s2
     8b0: bd007fe0     	str	s0, [sp, #0x7c]
     8b4: bd402fe0     	ldr	s0, [sp, #0x2c]
     8b8: bd4017e1     	ldr	s1, [sp, #0x14]
     8bc: bd407be2     	ldr	s2, [sp, #0x78]
     8c0: 1f010800     	fmadd	s0, s0, s1, s2
     8c4: bd007be0     	str	s0, [sp, #0x78]
     8c8: bd402fe0     	ldr	s0, [sp, #0x2c]
     8cc: bd4013e1     	ldr	s1, [sp, #0x10]
     8d0: bd4077e2     	ldr	s2, [sp, #0x74]
     8d4: 1f010800     	fmadd	s0, s0, s1, s2
     8d8: bd0077e0     	str	s0, [sp, #0x74]
     8dc: bd402fe0     	ldr	s0, [sp, #0x2c]
     8e0: bd400fe1     	ldr	s1, [sp, #0xc]
     8e4: bd4073e2     	ldr	s2, [sp, #0x70]
     8e8: 1f010800     	fmadd	s0, s0, s1, s2
     8ec: bd0073e0     	str	s0, [sp, #0x70]
     8f0: bd402fe0     	ldr	s0, [sp, #0x2c]
     8f4: bd400be1     	ldr	s1, [sp, #0x8]
     8f8: bd406fe2     	ldr	s2, [sp, #0x6c]
     8fc: 1f010800     	fmadd	s0, s0, s1, s2
     900: bd006fe0     	str	s0, [sp, #0x6c]
     904: bd402be0     	ldr	s0, [sp, #0x28]
     908: bd4027e1     	ldr	s1, [sp, #0x24]
     90c: bd406be2     	ldr	s2, [sp, #0x68]
     910: 1f010800     	fmadd	s0, s0, s1, s2
     914: bd006be0     	str	s0, [sp, #0x68]
     918: bd402be0     	ldr	s0, [sp, #0x28]
     91c: bd4023e1     	ldr	s1, [sp, #0x20]
     920: bd4067e2     	ldr	s2, [sp, #0x64]
     924: 1f010800     	fmadd	s0, s0, s1, s2
     928: bd0067e0     	str	s0, [sp, #0x64]
     92c: bd402be0     	ldr	s0, [sp, #0x28]
     930: bd401fe1     	ldr	s1, [sp, #0x1c]
     934: bd4063e2     	ldr	s2, [sp, #0x60]
     938: 1f010800     	fmadd	s0, s0, s1, s2
     93c: bd0063e0     	str	s0, [sp, #0x60]
     940: bd402be0     	ldr	s0, [sp, #0x28]
     944: bd401be1     	ldr	s1, [sp, #0x18]
     948: bd405fe2     	ldr	s2, [sp, #0x5c]
     94c: 1f010800     	fmadd	s0, s0, s1, s2
     950: bd005fe0     	str	s0, [sp, #0x5c]
     954: bd402be0     	ldr	s0, [sp, #0x28]
     958: bd4017e1     	ldr	s1, [sp, #0x14]
     95c: bd405be2     	ldr	s2, [sp, #0x58]
     960: 1f010800     	fmadd	s0, s0, s1, s2
     964: bd005be0     	str	s0, [sp, #0x58]
     968: bd402be0     	ldr	s0, [sp, #0x28]
     96c: bd4013e1     	ldr	s1, [sp, #0x10]
     970: bd4057e2     	ldr	s2, [sp, #0x54]
     974: 1f010800     	fmadd	s0, s0, s1, s2
     978: bd0057e0     	str	s0, [sp, #0x54]
     97c: bd402be0     	ldr	s0, [sp, #0x28]
     980: bd400fe1     	ldr	s1, [sp, #0xc]
     984: bd4053e2     	ldr	s2, [sp, #0x50]
     988: 1f010800     	fmadd	s0, s0, s1, s2
     98c: bd0053e0     	str	s0, [sp, #0x50]
     990: bd402be0     	ldr	s0, [sp, #0x28]
     994: bd400be1     	ldr	s1, [sp, #0x8]
     998: bd404fe2     	ldr	s2, [sp, #0x4c]
     99c: 1f010800     	fmadd	s0, s0, s1, s2
     9a0: bd004fe0     	str	s0, [sp, #0x4c]
     9a4: 14000001     	b	0x9a8 <sgemm_micro_8x8_varK+0x824>
     9a8: b9404be8     	ldr	w8, [sp, #0x48]
     9ac: 11000508     	add	w8, w8, #0x1
     9b0: b9004be8     	str	w8, [sp, #0x48]
     9b4: 17fffe3f     	b	0x2b0 <sgemm_micro_8x8_varK+0x12c>
     9b8: bd414be0     	ldr	s0, [sp, #0x148]
     9bc: f940abe8     	ldr	x8, [sp, #0x150]
     9c0: b9414fea     	ldr	w10, [sp, #0x14c]
     9c4: 2a1f03e9     	mov	w9, wzr
     9c8: 1b0a7d2a     	mul	w10, w9, w10
     9cc: 1100014a     	add	w10, w10, #0x0
     9d0: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     9d4: bd4147e0     	ldr	s0, [sp, #0x144]
     9d8: f940abe8     	ldr	x8, [sp, #0x150]
     9dc: b9414fea     	ldr	w10, [sp, #0x14c]
     9e0: 1b0a7d2a     	mul	w10, w9, w10
     9e4: 5280002f     	mov	w15, #0x1               // =1
     9e8: 1100054a     	add	w10, w10, #0x1
     9ec: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     9f0: bd4143e0     	ldr	s0, [sp, #0x140]
     9f4: f940abe8     	ldr	x8, [sp, #0x150]
     9f8: b9414fea     	ldr	w10, [sp, #0x14c]
     9fc: 1b0a7d2a     	mul	w10, w9, w10
     a00: 5280004e     	mov	w14, #0x2               // =2
     a04: 1100094a     	add	w10, w10, #0x2
     a08: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     a0c: bd413fe0     	ldr	s0, [sp, #0x13c]
     a10: f940abe8     	ldr	x8, [sp, #0x150]
     a14: b9414fea     	ldr	w10, [sp, #0x14c]
     a18: 1b0a7d2a     	mul	w10, w9, w10
     a1c: 5280006d     	mov	w13, #0x3               // =3
     a20: 11000d4a     	add	w10, w10, #0x3
     a24: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     a28: bd413be0     	ldr	s0, [sp, #0x138]
     a2c: f940abe8     	ldr	x8, [sp, #0x150]
     a30: b9414fea     	ldr	w10, [sp, #0x14c]
     a34: 1b0a7d2a     	mul	w10, w9, w10
     a38: 5280008c     	mov	w12, #0x4               // =4
     a3c: 1100114a     	add	w10, w10, #0x4
     a40: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     a44: bd4137e0     	ldr	s0, [sp, #0x134]
     a48: f940abe8     	ldr	x8, [sp, #0x150]
     a4c: b9414fea     	ldr	w10, [sp, #0x14c]
     a50: 1b0a7d2a     	mul	w10, w9, w10
     a54: 528000ab     	mov	w11, #0x5               // =5
     a58: 1100154a     	add	w10, w10, #0x5
     a5c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     a60: bd4133e0     	ldr	s0, [sp, #0x130]
     a64: f940abe8     	ldr	x8, [sp, #0x150]
     a68: b9414fea     	ldr	w10, [sp, #0x14c]
     a6c: 1b0a7d30     	mul	w16, w9, w10
     a70: 528000ca     	mov	w10, #0x6               // =6
     a74: 11001a10     	add	w16, w16, #0x6
     a78: bc30d900     	str	s0, [x8, w16, sxtw #2]
     a7c: bd412fe0     	ldr	s0, [sp, #0x12c]
     a80: f940abe8     	ldr	x8, [sp, #0x150]
     a84: b9414ff0     	ldr	w16, [sp, #0x14c]
     a88: 1b107d30     	mul	w16, w9, w16
     a8c: 528000e9     	mov	w9, #0x7                // =7
     a90: 11001e10     	add	w16, w16, #0x7
     a94: bc30d900     	str	s0, [x8, w16, sxtw #2]
     a98: bd412be0     	ldr	s0, [sp, #0x128]
     a9c: f940abe8     	ldr	x8, [sp, #0x150]
     aa0: b9414ff0     	ldr	w16, [sp, #0x14c]
     aa4: 1b107df0     	mul	w16, w15, w16
     aa8: 11000210     	add	w16, w16, #0x0
     aac: bc30d900     	str	s0, [x8, w16, sxtw #2]
     ab0: bd4127e0     	ldr	s0, [sp, #0x124]
     ab4: f940abe8     	ldr	x8, [sp, #0x150]
     ab8: b9414ff0     	ldr	w16, [sp, #0x14c]
     abc: 1b107df0     	mul	w16, w15, w16
     ac0: 11000610     	add	w16, w16, #0x1
     ac4: bc30d900     	str	s0, [x8, w16, sxtw #2]
     ac8: bd4123e0     	ldr	s0, [sp, #0x120]
     acc: f940abe8     	ldr	x8, [sp, #0x150]
     ad0: b9414ff0     	ldr	w16, [sp, #0x14c]
     ad4: 1b107df0     	mul	w16, w15, w16
     ad8: 11000a10     	add	w16, w16, #0x2
     adc: bc30d900     	str	s0, [x8, w16, sxtw #2]
     ae0: bd411fe0     	ldr	s0, [sp, #0x11c]
     ae4: f940abe8     	ldr	x8, [sp, #0x150]
     ae8: b9414ff0     	ldr	w16, [sp, #0x14c]
     aec: 1b107df0     	mul	w16, w15, w16
     af0: 11000e10     	add	w16, w16, #0x3
     af4: bc30d900     	str	s0, [x8, w16, sxtw #2]
     af8: bd411be0     	ldr	s0, [sp, #0x118]
     afc: f940abe8     	ldr	x8, [sp, #0x150]
     b00: b9414ff0     	ldr	w16, [sp, #0x14c]
     b04: 1b107df0     	mul	w16, w15, w16
     b08: 11001210     	add	w16, w16, #0x4
     b0c: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b10: bd4117e0     	ldr	s0, [sp, #0x114]
     b14: f940abe8     	ldr	x8, [sp, #0x150]
     b18: b9414ff0     	ldr	w16, [sp, #0x14c]
     b1c: 1b107df0     	mul	w16, w15, w16
     b20: 11001610     	add	w16, w16, #0x5
     b24: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b28: bd4113e0     	ldr	s0, [sp, #0x110]
     b2c: f940abe8     	ldr	x8, [sp, #0x150]
     b30: b9414ff0     	ldr	w16, [sp, #0x14c]
     b34: 1b107df0     	mul	w16, w15, w16
     b38: 11001a10     	add	w16, w16, #0x6
     b3c: bc30d900     	str	s0, [x8, w16, sxtw #2]
     b40: bd410fe0     	ldr	s0, [sp, #0x10c]
     b44: f940abe8     	ldr	x8, [sp, #0x150]
     b48: b9414ff0     	ldr	w16, [sp, #0x14c]
     b4c: 1b107def     	mul	w15, w15, w16
     b50: 11001def     	add	w15, w15, #0x7
     b54: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     b58: bd410be0     	ldr	s0, [sp, #0x108]
     b5c: f940abe8     	ldr	x8, [sp, #0x150]
     b60: b9414fef     	ldr	w15, [sp, #0x14c]
     b64: 1b0f7dcf     	mul	w15, w14, w15
     b68: 110001ef     	add	w15, w15, #0x0
     b6c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     b70: bd4107e0     	ldr	s0, [sp, #0x104]
     b74: f940abe8     	ldr	x8, [sp, #0x150]
     b78: b9414fef     	ldr	w15, [sp, #0x14c]
     b7c: 1b0f7dcf     	mul	w15, w14, w15
     b80: 110005ef     	add	w15, w15, #0x1
     b84: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     b88: bd4103e0     	ldr	s0, [sp, #0x100]
     b8c: f940abe8     	ldr	x8, [sp, #0x150]
     b90: b9414fef     	ldr	w15, [sp, #0x14c]
     b94: 1b0f7dcf     	mul	w15, w14, w15
     b98: 110009ef     	add	w15, w15, #0x2
     b9c: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     ba0: bd40ffe0     	ldr	s0, [sp, #0xfc]
     ba4: f940abe8     	ldr	x8, [sp, #0x150]
     ba8: b9414fef     	ldr	w15, [sp, #0x14c]
     bac: 1b0f7dcf     	mul	w15, w14, w15
     bb0: 11000def     	add	w15, w15, #0x3
     bb4: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     bb8: bd40fbe0     	ldr	s0, [sp, #0xf8]
     bbc: f940abe8     	ldr	x8, [sp, #0x150]
     bc0: b9414fef     	ldr	w15, [sp, #0x14c]
     bc4: 1b0f7dcf     	mul	w15, w14, w15
     bc8: 110011ef     	add	w15, w15, #0x4
     bcc: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     bd0: bd40f7e0     	ldr	s0, [sp, #0xf4]
     bd4: f940abe8     	ldr	x8, [sp, #0x150]
     bd8: b9414fef     	ldr	w15, [sp, #0x14c]
     bdc: 1b0f7dcf     	mul	w15, w14, w15
     be0: 110015ef     	add	w15, w15, #0x5
     be4: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     be8: bd40f3e0     	ldr	s0, [sp, #0xf0]
     bec: f940abe8     	ldr	x8, [sp, #0x150]
     bf0: b9414fef     	ldr	w15, [sp, #0x14c]
     bf4: 1b0f7dcf     	mul	w15, w14, w15
     bf8: 110019ef     	add	w15, w15, #0x6
     bfc: bc2fd900     	str	s0, [x8, w15, sxtw #2]
     c00: bd40efe0     	ldr	s0, [sp, #0xec]
     c04: f940abe8     	ldr	x8, [sp, #0x150]
     c08: b9414fef     	ldr	w15, [sp, #0x14c]
     c0c: 1b0f7dce     	mul	w14, w14, w15
     c10: 11001dce     	add	w14, w14, #0x7
     c14: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     c18: bd40ebe0     	ldr	s0, [sp, #0xe8]
     c1c: f940abe8     	ldr	x8, [sp, #0x150]
     c20: b9414fee     	ldr	w14, [sp, #0x14c]
     c24: 1b0e7dae     	mul	w14, w13, w14
     c28: 110001ce     	add	w14, w14, #0x0
     c2c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     c30: bd40e7e0     	ldr	s0, [sp, #0xe4]
     c34: f940abe8     	ldr	x8, [sp, #0x150]
     c38: b9414fee     	ldr	w14, [sp, #0x14c]
     c3c: 1b0e7dae     	mul	w14, w13, w14
     c40: 110005ce     	add	w14, w14, #0x1
     c44: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     c48: bd40e3e0     	ldr	s0, [sp, #0xe0]
     c4c: f940abe8     	ldr	x8, [sp, #0x150]
     c50: b9414fee     	ldr	w14, [sp, #0x14c]
     c54: 1b0e7dae     	mul	w14, w13, w14
     c58: 110009ce     	add	w14, w14, #0x2
     c5c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     c60: bd40dfe0     	ldr	s0, [sp, #0xdc]
     c64: f940abe8     	ldr	x8, [sp, #0x150]
     c68: b9414fee     	ldr	w14, [sp, #0x14c]
     c6c: 1b0e7dae     	mul	w14, w13, w14
     c70: 11000dce     	add	w14, w14, #0x3
     c74: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     c78: bd40dbe0     	ldr	s0, [sp, #0xd8]
     c7c: f940abe8     	ldr	x8, [sp, #0x150]
     c80: b9414fee     	ldr	w14, [sp, #0x14c]
     c84: 1b0e7dae     	mul	w14, w13, w14
     c88: 110011ce     	add	w14, w14, #0x4
     c8c: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     c90: bd40d7e0     	ldr	s0, [sp, #0xd4]
     c94: f940abe8     	ldr	x8, [sp, #0x150]
     c98: b9414fee     	ldr	w14, [sp, #0x14c]
     c9c: 1b0e7dae     	mul	w14, w13, w14
     ca0: 110015ce     	add	w14, w14, #0x5
     ca4: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     ca8: bd40d3e0     	ldr	s0, [sp, #0xd0]
     cac: f940abe8     	ldr	x8, [sp, #0x150]
     cb0: b9414fee     	ldr	w14, [sp, #0x14c]
     cb4: 1b0e7dae     	mul	w14, w13, w14
     cb8: 110019ce     	add	w14, w14, #0x6
     cbc: bc2ed900     	str	s0, [x8, w14, sxtw #2]
     cc0: bd40cfe0     	ldr	s0, [sp, #0xcc]
     cc4: f940abe8     	ldr	x8, [sp, #0x150]
     cc8: b9414fee     	ldr	w14, [sp, #0x14c]
     ccc: 1b0e7dad     	mul	w13, w13, w14
     cd0: 11001dad     	add	w13, w13, #0x7
     cd4: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     cd8: bd40cbe0     	ldr	s0, [sp, #0xc8]
     cdc: f940abe8     	ldr	x8, [sp, #0x150]
     ce0: b9414fed     	ldr	w13, [sp, #0x14c]
     ce4: 1b0d7d8d     	mul	w13, w12, w13
     ce8: 110001ad     	add	w13, w13, #0x0
     cec: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     cf0: bd40c7e0     	ldr	s0, [sp, #0xc4]
     cf4: f940abe8     	ldr	x8, [sp, #0x150]
     cf8: b9414fed     	ldr	w13, [sp, #0x14c]
     cfc: 1b0d7d8d     	mul	w13, w12, w13
     d00: 110005ad     	add	w13, w13, #0x1
     d04: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d08: bd40c3e0     	ldr	s0, [sp, #0xc0]
     d0c: f940abe8     	ldr	x8, [sp, #0x150]
     d10: b9414fed     	ldr	w13, [sp, #0x14c]
     d14: 1b0d7d8d     	mul	w13, w12, w13
     d18: 110009ad     	add	w13, w13, #0x2
     d1c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d20: bd40bfe0     	ldr	s0, [sp, #0xbc]
     d24: f940abe8     	ldr	x8, [sp, #0x150]
     d28: b9414fed     	ldr	w13, [sp, #0x14c]
     d2c: 1b0d7d8d     	mul	w13, w12, w13
     d30: 11000dad     	add	w13, w13, #0x3
     d34: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d38: bd40bbe0     	ldr	s0, [sp, #0xb8]
     d3c: f940abe8     	ldr	x8, [sp, #0x150]
     d40: b9414fed     	ldr	w13, [sp, #0x14c]
     d44: 1b0d7d8d     	mul	w13, w12, w13
     d48: 110011ad     	add	w13, w13, #0x4
     d4c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d50: bd40b7e0     	ldr	s0, [sp, #0xb4]
     d54: f940abe8     	ldr	x8, [sp, #0x150]
     d58: b9414fed     	ldr	w13, [sp, #0x14c]
     d5c: 1b0d7d8d     	mul	w13, w12, w13
     d60: 110015ad     	add	w13, w13, #0x5
     d64: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d68: bd40b3e0     	ldr	s0, [sp, #0xb0]
     d6c: f940abe8     	ldr	x8, [sp, #0x150]
     d70: b9414fed     	ldr	w13, [sp, #0x14c]
     d74: 1b0d7d8d     	mul	w13, w12, w13
     d78: 110019ad     	add	w13, w13, #0x6
     d7c: bc2dd900     	str	s0, [x8, w13, sxtw #2]
     d80: bd40afe0     	ldr	s0, [sp, #0xac]
     d84: f940abe8     	ldr	x8, [sp, #0x150]
     d88: b9414fed     	ldr	w13, [sp, #0x14c]
     d8c: 1b0d7d8c     	mul	w12, w12, w13
     d90: 11001d8c     	add	w12, w12, #0x7
     d94: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     d98: bd40abe0     	ldr	s0, [sp, #0xa8]
     d9c: f940abe8     	ldr	x8, [sp, #0x150]
     da0: b9414fec     	ldr	w12, [sp, #0x14c]
     da4: 1b0c7d6c     	mul	w12, w11, w12
     da8: 1100018c     	add	w12, w12, #0x0
     dac: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     db0: bd40a7e0     	ldr	s0, [sp, #0xa4]
     db4: f940abe8     	ldr	x8, [sp, #0x150]
     db8: b9414fec     	ldr	w12, [sp, #0x14c]
     dbc: 1b0c7d6c     	mul	w12, w11, w12
     dc0: 1100058c     	add	w12, w12, #0x1
     dc4: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     dc8: bd40a3e0     	ldr	s0, [sp, #0xa0]
     dcc: f940abe8     	ldr	x8, [sp, #0x150]
     dd0: b9414fec     	ldr	w12, [sp, #0x14c]
     dd4: 1b0c7d6c     	mul	w12, w11, w12
     dd8: 1100098c     	add	w12, w12, #0x2
     ddc: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     de0: bd409fe0     	ldr	s0, [sp, #0x9c]
     de4: f940abe8     	ldr	x8, [sp, #0x150]
     de8: b9414fec     	ldr	w12, [sp, #0x14c]
     dec: 1b0c7d6c     	mul	w12, w11, w12
     df0: 11000d8c     	add	w12, w12, #0x3
     df4: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     df8: bd409be0     	ldr	s0, [sp, #0x98]
     dfc: f940abe8     	ldr	x8, [sp, #0x150]
     e00: b9414fec     	ldr	w12, [sp, #0x14c]
     e04: 1b0c7d6c     	mul	w12, w11, w12
     e08: 1100118c     	add	w12, w12, #0x4
     e0c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e10: bd4097e0     	ldr	s0, [sp, #0x94]
     e14: f940abe8     	ldr	x8, [sp, #0x150]
     e18: b9414fec     	ldr	w12, [sp, #0x14c]
     e1c: 1b0c7d6c     	mul	w12, w11, w12
     e20: 1100158c     	add	w12, w12, #0x5
     e24: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e28: bd4093e0     	ldr	s0, [sp, #0x90]
     e2c: f940abe8     	ldr	x8, [sp, #0x150]
     e30: b9414fec     	ldr	w12, [sp, #0x14c]
     e34: 1b0c7d6c     	mul	w12, w11, w12
     e38: 1100198c     	add	w12, w12, #0x6
     e3c: bc2cd900     	str	s0, [x8, w12, sxtw #2]
     e40: bd408fe0     	ldr	s0, [sp, #0x8c]
     e44: f940abe8     	ldr	x8, [sp, #0x150]
     e48: b9414fec     	ldr	w12, [sp, #0x14c]
     e4c: 1b0c7d6b     	mul	w11, w11, w12
     e50: 11001d6b     	add	w11, w11, #0x7
     e54: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     e58: bd408be0     	ldr	s0, [sp, #0x88]
     e5c: f940abe8     	ldr	x8, [sp, #0x150]
     e60: b9414feb     	ldr	w11, [sp, #0x14c]
     e64: 1b0b7d4b     	mul	w11, w10, w11
     e68: 1100016b     	add	w11, w11, #0x0
     e6c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     e70: bd4087e0     	ldr	s0, [sp, #0x84]
     e74: f940abe8     	ldr	x8, [sp, #0x150]
     e78: b9414feb     	ldr	w11, [sp, #0x14c]
     e7c: 1b0b7d4b     	mul	w11, w10, w11
     e80: 1100056b     	add	w11, w11, #0x1
     e84: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     e88: bd4083e0     	ldr	s0, [sp, #0x80]
     e8c: f940abe8     	ldr	x8, [sp, #0x150]
     e90: b9414feb     	ldr	w11, [sp, #0x14c]
     e94: 1b0b7d4b     	mul	w11, w10, w11
     e98: 1100096b     	add	w11, w11, #0x2
     e9c: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     ea0: bd407fe0     	ldr	s0, [sp, #0x7c]
     ea4: f940abe8     	ldr	x8, [sp, #0x150]
     ea8: b9414feb     	ldr	w11, [sp, #0x14c]
     eac: 1b0b7d4b     	mul	w11, w10, w11
     eb0: 11000d6b     	add	w11, w11, #0x3
     eb4: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     eb8: bd407be0     	ldr	s0, [sp, #0x78]
     ebc: f940abe8     	ldr	x8, [sp, #0x150]
     ec0: b9414feb     	ldr	w11, [sp, #0x14c]
     ec4: 1b0b7d4b     	mul	w11, w10, w11
     ec8: 1100116b     	add	w11, w11, #0x4
     ecc: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     ed0: bd4077e0     	ldr	s0, [sp, #0x74]
     ed4: f940abe8     	ldr	x8, [sp, #0x150]
     ed8: b9414feb     	ldr	w11, [sp, #0x14c]
     edc: 1b0b7d4b     	mul	w11, w10, w11
     ee0: 1100156b     	add	w11, w11, #0x5
     ee4: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     ee8: bd4073e0     	ldr	s0, [sp, #0x70]
     eec: f940abe8     	ldr	x8, [sp, #0x150]
     ef0: b9414feb     	ldr	w11, [sp, #0x14c]
     ef4: 1b0b7d4b     	mul	w11, w10, w11
     ef8: 1100196b     	add	w11, w11, #0x6
     efc: bc2bd900     	str	s0, [x8, w11, sxtw #2]
     f00: bd406fe0     	ldr	s0, [sp, #0x6c]
     f04: f940abe8     	ldr	x8, [sp, #0x150]
     f08: b9414feb     	ldr	w11, [sp, #0x14c]
     f0c: 1b0b7d4a     	mul	w10, w10, w11
     f10: 11001d4a     	add	w10, w10, #0x7
     f14: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     f18: bd406be0     	ldr	s0, [sp, #0x68]
     f1c: f940abe8     	ldr	x8, [sp, #0x150]
     f20: b9414fea     	ldr	w10, [sp, #0x14c]
     f24: 1b0a7d2a     	mul	w10, w9, w10
     f28: 1100014a     	add	w10, w10, #0x0
     f2c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     f30: bd4067e0     	ldr	s0, [sp, #0x64]
     f34: f940abe8     	ldr	x8, [sp, #0x150]
     f38: b9414fea     	ldr	w10, [sp, #0x14c]
     f3c: 1b0a7d2a     	mul	w10, w9, w10
     f40: 1100054a     	add	w10, w10, #0x1
     f44: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     f48: bd4063e0     	ldr	s0, [sp, #0x60]
     f4c: f940abe8     	ldr	x8, [sp, #0x150]
     f50: b9414fea     	ldr	w10, [sp, #0x14c]
     f54: 1b0a7d2a     	mul	w10, w9, w10
     f58: 1100094a     	add	w10, w10, #0x2
     f5c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     f60: bd405fe0     	ldr	s0, [sp, #0x5c]
     f64: f940abe8     	ldr	x8, [sp, #0x150]
     f68: b9414fea     	ldr	w10, [sp, #0x14c]
     f6c: 1b0a7d2a     	mul	w10, w9, w10
     f70: 11000d4a     	add	w10, w10, #0x3
     f74: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     f78: bd405be0     	ldr	s0, [sp, #0x58]
     f7c: f940abe8     	ldr	x8, [sp, #0x150]
     f80: b9414fea     	ldr	w10, [sp, #0x14c]
     f84: 1b0a7d2a     	mul	w10, w9, w10
     f88: 1100114a     	add	w10, w10, #0x4
     f8c: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     f90: bd4057e0     	ldr	s0, [sp, #0x54]
     f94: f940abe8     	ldr	x8, [sp, #0x150]
     f98: b9414fea     	ldr	w10, [sp, #0x14c]
     f9c: 1b0a7d2a     	mul	w10, w9, w10
     fa0: 1100154a     	add	w10, w10, #0x5
     fa4: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     fa8: bd4053e0     	ldr	s0, [sp, #0x50]
     fac: f940abe8     	ldr	x8, [sp, #0x150]
     fb0: b9414fea     	ldr	w10, [sp, #0x14c]
     fb4: 1b0a7d2a     	mul	w10, w9, w10
     fb8: 1100194a     	add	w10, w10, #0x6
     fbc: bc2ad900     	str	s0, [x8, w10, sxtw #2]
     fc0: bd404fe0     	ldr	s0, [sp, #0x4c]
     fc4: f940abe8     	ldr	x8, [sp, #0x150]
     fc8: b9414fea     	ldr	w10, [sp, #0x14c]
     fcc: 1b0a7d29     	mul	w9, w9, w10
     fd0: 11001d29     	add	w9, w9, #0x7
     fd4: bc29d900     	str	s0, [x8, w9, sxtw #2]
     fd8: f940c3fd     	ldr	x29, [sp, #0x180]
     fdc: 910643ff     	add	sp, sp, #0x190
     fe0: d65f03c0     	ret
