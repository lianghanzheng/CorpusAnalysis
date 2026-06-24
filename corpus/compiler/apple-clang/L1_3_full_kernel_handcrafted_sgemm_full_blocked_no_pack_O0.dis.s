
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_no_pack>:
       0: d10283ff     	sub	sp, sp, #0xa0
       4: b940a3e8     	ldr	w8, [sp, #0xa0]
       8: b9009fe0     	str	w0, [sp, #0x9c]
       c: b9009be1     	str	w1, [sp, #0x98]
      10: b90097e2     	str	w2, [sp, #0x94]
      14: bd0093e0     	str	s0, [sp, #0x90]
      18: bd008fe1     	str	s1, [sp, #0x8c]
      1c: f90043e3     	str	x3, [sp, #0x80]
      20: b9007fe4     	str	w4, [sp, #0x7c]
      24: f9003be5     	str	x5, [sp, #0x70]
      28: b9006fe6     	str	w6, [sp, #0x6c]
      2c: f90033e7     	str	x7, [sp, #0x60]
      30: b9005fe8     	str	w8, [sp, #0x5c]
      34: b9005bff     	str	wzr, [sp, #0x58]
      38: 14000001     	b	0x3c <sgemm_full_blocked_no_pack+0x3c>
      3c: b9405be8     	ldr	w8, [sp, #0x58]
      40: b9409fe9     	ldr	w9, [sp, #0x9c]
      44: 6b090108     	subs	w8, w8, w9
      48: 540003aa     	b.ge	0xbc <sgemm_full_blocked_no_pack+0xbc>
      4c: 14000001     	b	0x50 <sgemm_full_blocked_no_pack+0x50>
      50: b90057ff     	str	wzr, [sp, #0x54]
      54: 14000001     	b	0x58 <sgemm_full_blocked_no_pack+0x58>
      58: b94057e8     	ldr	w8, [sp, #0x54]
      5c: b9409be9     	ldr	w9, [sp, #0x98]
      60: 6b090108     	subs	w8, w8, w9
      64: 5400022a     	b.ge	0xa8 <sgemm_full_blocked_no_pack+0xa8>
      68: 14000001     	b	0x6c <sgemm_full_blocked_no_pack+0x6c>
      6c: bd408fe1     	ldr	s1, [sp, #0x8c]
      70: f94043e8     	ldr	x8, [sp, #0x80]
      74: b9405be9     	ldr	w9, [sp, #0x58]
      78: b9407fea     	ldr	w10, [sp, #0x7c]
      7c: 1b0a7d29     	mul	w9, w9, w10
      80: b94057ea     	ldr	w10, [sp, #0x54]
      84: 0b0a0129     	add	w9, w9, w10
      88: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      8c: 1e210800     	fmul	s0, s0, s1
      90: bc29d900     	str	s0, [x8, w9, sxtw #2]
      94: 14000001     	b	0x98 <sgemm_full_blocked_no_pack+0x98>
      98: b94057e8     	ldr	w8, [sp, #0x54]
      9c: 11000508     	add	w8, w8, #0x1
      a0: b90057e8     	str	w8, [sp, #0x54]
      a4: 17ffffed     	b	0x58 <sgemm_full_blocked_no_pack+0x58>
      a8: 14000001     	b	0xac <sgemm_full_blocked_no_pack+0xac>
      ac: b9405be8     	ldr	w8, [sp, #0x58]
      b0: 11000508     	add	w8, w8, #0x1
      b4: b9005be8     	str	w8, [sp, #0x58]
      b8: 17ffffe1     	b	0x3c <sgemm_full_blocked_no_pack+0x3c>
      bc: b90053ff     	str	wzr, [sp, #0x50]
      c0: 14000001     	b	0xc4 <sgemm_full_blocked_no_pack+0xc4>
      c4: b94053e8     	ldr	w8, [sp, #0x50]
      c8: b9409fe9     	ldr	w9, [sp, #0x9c]
      cc: 6b090108     	subs	w8, w8, w9
      d0: 5400140a     	b.ge	0x350 <sgemm_full_blocked_no_pack+0x350>
      d4: 14000001     	b	0xd8 <sgemm_full_blocked_no_pack+0xd8>
      d8: b94053e8     	ldr	w8, [sp, #0x50]
      dc: 11008108     	add	w8, w8, #0x20
      e0: b9409fe9     	ldr	w9, [sp, #0x9c]
      e4: 6b090108     	subs	w8, w8, w9
      e8: 540000ac     	b.gt	0xfc <sgemm_full_blocked_no_pack+0xfc>
      ec: 14000001     	b	0xf0 <sgemm_full_blocked_no_pack+0xf0>
      f0: 52800408     	mov	w8, #0x20               // =32
      f4: b90013e8     	str	w8, [sp, #0x10]
      f8: 14000006     	b	0x110 <sgemm_full_blocked_no_pack+0x110>
      fc: b9409fe8     	ldr	w8, [sp, #0x9c]
     100: b94053e9     	ldr	w9, [sp, #0x50]
     104: 6b090108     	subs	w8, w8, w9
     108: b90013e8     	str	w8, [sp, #0x10]
     10c: 14000001     	b	0x110 <sgemm_full_blocked_no_pack+0x110>
     110: b94013e8     	ldr	w8, [sp, #0x10]
     114: b9004fe8     	str	w8, [sp, #0x4c]
     118: b9004bff     	str	wzr, [sp, #0x48]
     11c: 14000001     	b	0x120 <sgemm_full_blocked_no_pack+0x120>
     120: b9404be8     	ldr	w8, [sp, #0x48]
     124: b94097e9     	ldr	w9, [sp, #0x94]
     128: 6b090108     	subs	w8, w8, w9
     12c: 5400108a     	b.ge	0x33c <sgemm_full_blocked_no_pack+0x33c>
     130: 14000001     	b	0x134 <sgemm_full_blocked_no_pack+0x134>
     134: b9404be8     	ldr	w8, [sp, #0x48]
     138: 11008108     	add	w8, w8, #0x20
     13c: b94097e9     	ldr	w9, [sp, #0x94]
     140: 6b090108     	subs	w8, w8, w9
     144: 540000ac     	b.gt	0x158 <sgemm_full_blocked_no_pack+0x158>
     148: 14000001     	b	0x14c <sgemm_full_blocked_no_pack+0x14c>
     14c: 52800408     	mov	w8, #0x20               // =32
     150: b9000fe8     	str	w8, [sp, #0xc]
     154: 14000006     	b	0x16c <sgemm_full_blocked_no_pack+0x16c>
     158: b94097e8     	ldr	w8, [sp, #0x94]
     15c: b9404be9     	ldr	w9, [sp, #0x48]
     160: 6b090108     	subs	w8, w8, w9
     164: b9000fe8     	str	w8, [sp, #0xc]
     168: 14000001     	b	0x16c <sgemm_full_blocked_no_pack+0x16c>
     16c: b9400fe8     	ldr	w8, [sp, #0xc]
     170: b90047e8     	str	w8, [sp, #0x44]
     174: b90043ff     	str	wzr, [sp, #0x40]
     178: 14000001     	b	0x17c <sgemm_full_blocked_no_pack+0x17c>
     17c: b94043e8     	ldr	w8, [sp, #0x40]
     180: b9409be9     	ldr	w9, [sp, #0x98]
     184: 6b090108     	subs	w8, w8, w9
     188: 54000d0a     	b.ge	0x328 <sgemm_full_blocked_no_pack+0x328>
     18c: 14000001     	b	0x190 <sgemm_full_blocked_no_pack+0x190>
     190: b94043e8     	ldr	w8, [sp, #0x40]
     194: 11008108     	add	w8, w8, #0x20
     198: b9409be9     	ldr	w9, [sp, #0x98]
     19c: 6b090108     	subs	w8, w8, w9
     1a0: 540000ac     	b.gt	0x1b4 <sgemm_full_blocked_no_pack+0x1b4>
     1a4: 14000001     	b	0x1a8 <sgemm_full_blocked_no_pack+0x1a8>
     1a8: 52800408     	mov	w8, #0x20               // =32
     1ac: b9000be8     	str	w8, [sp, #0x8]
     1b0: 14000006     	b	0x1c8 <sgemm_full_blocked_no_pack+0x1c8>
     1b4: b9409be8     	ldr	w8, [sp, #0x98]
     1b8: b94043e9     	ldr	w9, [sp, #0x40]
     1bc: 6b090108     	subs	w8, w8, w9
     1c0: b9000be8     	str	w8, [sp, #0x8]
     1c4: 14000001     	b	0x1c8 <sgemm_full_blocked_no_pack+0x1c8>
     1c8: b9400be8     	ldr	w8, [sp, #0x8]
     1cc: b9003fe8     	str	w8, [sp, #0x3c]
     1d0: b9003bff     	str	wzr, [sp, #0x38]
     1d4: 14000001     	b	0x1d8 <sgemm_full_blocked_no_pack+0x1d8>
     1d8: b9403be8     	ldr	w8, [sp, #0x38]
     1dc: b9404fe9     	ldr	w9, [sp, #0x4c]
     1e0: 6b090108     	subs	w8, w8, w9
     1e4: 5400098a     	b.ge	0x314 <sgemm_full_blocked_no_pack+0x314>
     1e8: 14000001     	b	0x1ec <sgemm_full_blocked_no_pack+0x1ec>
     1ec: f9403be8     	ldr	x8, [sp, #0x70]
     1f0: b94053e9     	ldr	w9, [sp, #0x50]
     1f4: b9403bea     	ldr	w10, [sp, #0x38]
     1f8: 0b0a0129     	add	w9, w9, w10
     1fc: b9406fea     	ldr	w10, [sp, #0x6c]
     200: 1b0a7d29     	mul	w9, w9, w10
     204: 8b29c908     	add	x8, x8, w9, sxtw #2
     208: b9804be9     	ldrsw	x9, [sp, #0x48]
     20c: 8b090908     	add	x8, x8, x9, lsl #2
     210: f9001be8     	str	x8, [sp, #0x30]
     214: f94043e8     	ldr	x8, [sp, #0x80]
     218: b94053e9     	ldr	w9, [sp, #0x50]
     21c: b9403bea     	ldr	w10, [sp, #0x38]
     220: 0b0a0129     	add	w9, w9, w10
     224: b9407fea     	ldr	w10, [sp, #0x7c]
     228: 1b0a7d29     	mul	w9, w9, w10
     22c: 8b29c908     	add	x8, x8, w9, sxtw #2
     230: b98043e9     	ldrsw	x9, [sp, #0x40]
     234: 8b090908     	add	x8, x8, x9, lsl #2
     238: f90017e8     	str	x8, [sp, #0x28]
     23c: b90027ff     	str	wzr, [sp, #0x24]
     240: 14000001     	b	0x244 <sgemm_full_blocked_no_pack+0x244>
     244: b94027e8     	ldr	w8, [sp, #0x24]
     248: b94047e9     	ldr	w9, [sp, #0x44]
     24c: 6b090108     	subs	w8, w8, w9
     250: 5400058a     	b.ge	0x300 <sgemm_full_blocked_no_pack+0x300>
     254: 14000001     	b	0x258 <sgemm_full_blocked_no_pack+0x258>
     258: bd4093e0     	ldr	s0, [sp, #0x90]
     25c: f9401be8     	ldr	x8, [sp, #0x30]
     260: b98027e9     	ldrsw	x9, [sp, #0x24]
     264: bc697901     	ldr	s1, [x8, x9, lsl #2]
     268: 1e210800     	fmul	s0, s0, s1
     26c: bd0023e0     	str	s0, [sp, #0x20]
     270: f94033e8     	ldr	x8, [sp, #0x60]
     274: b9404be9     	ldr	w9, [sp, #0x48]
     278: b94027ea     	ldr	w10, [sp, #0x24]
     27c: 0b0a0129     	add	w9, w9, w10
     280: b9405fea     	ldr	w10, [sp, #0x5c]
     284: 1b0a7d29     	mul	w9, w9, w10
     288: 8b29c908     	add	x8, x8, w9, sxtw #2
     28c: b98043e9     	ldrsw	x9, [sp, #0x40]
     290: 8b090908     	add	x8, x8, x9, lsl #2
     294: f9000fe8     	str	x8, [sp, #0x18]
     298: b90017ff     	str	wzr, [sp, #0x14]
     29c: 14000001     	b	0x2a0 <sgemm_full_blocked_no_pack+0x2a0>
     2a0: b94017e8     	ldr	w8, [sp, #0x14]
     2a4: b9403fe9     	ldr	w9, [sp, #0x3c]
     2a8: 6b090108     	subs	w8, w8, w9
     2ac: 5400020a     	b.ge	0x2ec <sgemm_full_blocked_no_pack+0x2ec>
     2b0: 14000001     	b	0x2b4 <sgemm_full_blocked_no_pack+0x2b4>
     2b4: bd4023e0     	ldr	s0, [sp, #0x20]
     2b8: f9400fe8     	ldr	x8, [sp, #0x18]
     2bc: b98017e9     	ldrsw	x9, [sp, #0x14]
     2c0: bc697901     	ldr	s1, [x8, x9, lsl #2]
     2c4: f94017e8     	ldr	x8, [sp, #0x28]
     2c8: b98017e9     	ldrsw	x9, [sp, #0x14]
     2cc: bc697902     	ldr	s2, [x8, x9, lsl #2]
     2d0: 1f010800     	fmadd	s0, s0, s1, s2
     2d4: bc297900     	str	s0, [x8, x9, lsl #2]
     2d8: 14000001     	b	0x2dc <sgemm_full_blocked_no_pack+0x2dc>
     2dc: b94017e8     	ldr	w8, [sp, #0x14]
     2e0: 11000508     	add	w8, w8, #0x1
     2e4: b90017e8     	str	w8, [sp, #0x14]
     2e8: 17ffffee     	b	0x2a0 <sgemm_full_blocked_no_pack+0x2a0>
     2ec: 14000001     	b	0x2f0 <sgemm_full_blocked_no_pack+0x2f0>
     2f0: b94027e8     	ldr	w8, [sp, #0x24]
     2f4: 11000508     	add	w8, w8, #0x1
     2f8: b90027e8     	str	w8, [sp, #0x24]
     2fc: 17ffffd2     	b	0x244 <sgemm_full_blocked_no_pack+0x244>
     300: 14000001     	b	0x304 <sgemm_full_blocked_no_pack+0x304>
     304: b9403be8     	ldr	w8, [sp, #0x38]
     308: 11000508     	add	w8, w8, #0x1
     30c: b9003be8     	str	w8, [sp, #0x38]
     310: 17ffffb2     	b	0x1d8 <sgemm_full_blocked_no_pack+0x1d8>
     314: 14000001     	b	0x318 <sgemm_full_blocked_no_pack+0x318>
     318: b94043e8     	ldr	w8, [sp, #0x40]
     31c: 11008108     	add	w8, w8, #0x20
     320: b90043e8     	str	w8, [sp, #0x40]
     324: 17ffff96     	b	0x17c <sgemm_full_blocked_no_pack+0x17c>
     328: 14000001     	b	0x32c <sgemm_full_blocked_no_pack+0x32c>
     32c: b9404be8     	ldr	w8, [sp, #0x48]
     330: 11008108     	add	w8, w8, #0x20
     334: b9004be8     	str	w8, [sp, #0x48]
     338: 17ffff7a     	b	0x120 <sgemm_full_blocked_no_pack+0x120>
     33c: 14000001     	b	0x340 <sgemm_full_blocked_no_pack+0x340>
     340: b94053e8     	ldr	w8, [sp, #0x50]
     344: 11008108     	add	w8, w8, #0x20
     348: b90053e8     	str	w8, [sp, #0x50]
     34c: 17ffff5e     	b	0xc4 <sgemm_full_blocked_no_pack+0xc4>
     350: 910283ff     	add	sp, sp, #0xa0
     354: d65f03c0     	ret
