
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <bli_sgemm_gen_ref>:
       0: f81f0ffd     	str	x29, [sp, #-0x10]!
       4: d11483ff     	sub	sp, sp, #0x520
       8: f9429beb     	ldr	x11, [sp, #0x530]
       c: f9429fea     	ldr	x10, [sp, #0x538]
      10: f942a3e9     	ldr	x9, [sp, #0x540]
      14: f942a7e8     	ldr	x8, [sp, #0x548]
      18: f9028fe0     	str	x0, [sp, #0x518]
      1c: f9028be1     	str	x1, [sp, #0x510]
      20: f90287e2     	str	x2, [sp, #0x508]
      24: f90283e3     	str	x3, [sp, #0x500]
      28: f9027fe4     	str	x4, [sp, #0x4f8]
      2c: f9027be5     	str	x5, [sp, #0x4f0]
      30: f90277e6     	str	x6, [sp, #0x4e8]
      34: f90273e7     	str	x7, [sp, #0x4e0]
      38: f9026feb     	str	x11, [sp, #0x4d8]
      3c: f9026bea     	str	x10, [sp, #0x4d0]
      40: f90267e9     	str	x9, [sp, #0x4c8]
      44: f90263e8     	str	x8, [sp, #0x4c0]
      48: f94283e8     	ldr	x8, [sp, #0x500]
      4c: f9025fe8     	str	x8, [sp, #0x4b8]
      50: f9427fe8     	ldr	x8, [sp, #0x4f8]
      54: f9025be8     	str	x8, [sp, #0x4b0]
      58: f9427be8     	ldr	x8, [sp, #0x4f0]
      5c: f90257e8     	str	x8, [sp, #0x4a8]
      60: f94277e8     	ldr	x8, [sp, #0x4e8]
      64: f90253e8     	str	x8, [sp, #0x4a0]
      68: f94273e8     	ldr	x8, [sp, #0x4e0]
      6c: f9024fe8     	str	x8, [sp, #0x498]
      70: d2800028     	mov	x8, #0x1                // =1
      74: f9024be8     	str	x8, [sp, #0x490]
      78: f9428fe9     	ldr	x9, [sp, #0x518]
      7c: f90247e9     	str	x9, [sp, #0x488]
      80: f9428be9     	ldr	x9, [sp, #0x510]
      84: f90243e9     	str	x9, [sp, #0x480]
      88: f9023fe8     	str	x8, [sp, #0x478]
      8c: f9003be8     	str	x8, [sp, #0x70]
      90: f9428fe8     	ldr	x8, [sp, #0x518]
      94: f90037e8     	str	x8, [sp, #0x68]
      98: f90033ff     	str	xzr, [sp, #0x60]
      9c: 14000001     	b	0xa0 <bli_sgemm_gen_ref+0xa0>
      a0: f94033e8     	ldr	x8, [sp, #0x60]
      a4: f9428fe9     	ldr	x9, [sp, #0x518]
      a8: f9428bea     	ldr	x10, [sp, #0x510]
      ac: 9b0a7d29     	mul	x9, x9, x10
      b0: eb090108     	subs	x8, x8, x9
      b4: 5400016a     	b.ge	0xe0 <bli_sgemm_gen_ref+0xe0>
      b8: 14000001     	b	0xbc <bli_sgemm_gen_ref+0xbc>
      bc: f94033e9     	ldr	x9, [sp, #0x60]
      c0: 9101e3e8     	add	x8, sp, #0x78
      c4: 2f00e400     	movi	d0, #0000000000000000
      c8: bc297900     	str	s0, [x8, x9, lsl #2]
      cc: 14000001     	b	0xd0 <bli_sgemm_gen_ref+0xd0>
      d0: f94033e8     	ldr	x8, [sp, #0x60]
      d4: 91000508     	add	x8, x8, #0x1
      d8: f90033e8     	str	x8, [sp, #0x60]
      dc: 17fffff1     	b	0xa0 <bli_sgemm_gen_ref+0xa0>
      e0: f9002fff     	str	xzr, [sp, #0x58]
      e4: 14000001     	b	0xe8 <bli_sgemm_gen_ref+0xe8>
      e8: f9402fe8     	ldr	x8, [sp, #0x58]
      ec: f94287e9     	ldr	x9, [sp, #0x508]
      f0: eb090108     	subs	x8, x8, x9
      f4: 5400078a     	b.ge	0x1e4 <bli_sgemm_gen_ref+0x1e4>
      f8: 14000001     	b	0xfc <bli_sgemm_gen_ref+0xfc>
      fc: 9101e3e8     	add	x8, sp, #0x78
     100: f9002be8     	str	x8, [sp, #0x50]
     104: f90027ff     	str	xzr, [sp, #0x48]
     108: 14000001     	b	0x10c <bli_sgemm_gen_ref+0x10c>
     10c: f94027e8     	ldr	x8, [sp, #0x48]
     110: f9428be9     	ldr	x9, [sp, #0x510]
     114: eb090108     	subs	x8, x8, x9
     118: 540004ca     	b.ge	0x1b0 <bli_sgemm_gen_ref+0x1b0>
     11c: 14000001     	b	0x120 <bli_sgemm_gen_ref+0x120>
     120: f94257e8     	ldr	x8, [sp, #0x4a8]
     124: f94027e9     	ldr	x9, [sp, #0x48]
     128: d340fd29     	lsr	x9, x9, #0
     12c: bc697900     	ldr	s0, [x8, x9, lsl #2]
     130: bd0047e0     	str	s0, [sp, #0x44]
     134: f9001fff     	str	xzr, [sp, #0x38]
     138: 14000001     	b	0x13c <bli_sgemm_gen_ref+0x13c>
     13c: f9401fe8     	ldr	x8, [sp, #0x38]
     140: f9428fe9     	ldr	x9, [sp, #0x518]
     144: eb090108     	subs	x8, x8, x9
     148: 540002aa     	b.ge	0x19c <bli_sgemm_gen_ref+0x19c>
     14c: 14000001     	b	0x150 <bli_sgemm_gen_ref+0x150>
     150: f9425be8     	ldr	x8, [sp, #0x4b0]
     154: f9401fe9     	ldr	x9, [sp, #0x38]
     158: d340fd29     	lsr	x9, x9, #0
     15c: bc697900     	ldr	s0, [x8, x9, lsl #2]
     160: bd0037e0     	str	s0, [sp, #0x34]
     164: bd4037e0     	ldr	s0, [sp, #0x34]
     168: bd4047e1     	ldr	s1, [sp, #0x44]
     16c: f9402be8     	ldr	x8, [sp, #0x50]
     170: bd400102     	ldr	s2, [x8]
     174: 1f010800     	fmadd	s0, s0, s1, s2
     178: bd000100     	str	s0, [x8]
     17c: f9402be8     	ldr	x8, [sp, #0x50]
     180: 91001108     	add	x8, x8, #0x4
     184: f9002be8     	str	x8, [sp, #0x50]
     188: 14000001     	b	0x18c <bli_sgemm_gen_ref+0x18c>
     18c: f9401fe8     	ldr	x8, [sp, #0x38]
     190: 91000508     	add	x8, x8, #0x1
     194: f9001fe8     	str	x8, [sp, #0x38]
     198: 17ffffe9     	b	0x13c <bli_sgemm_gen_ref+0x13c>
     19c: 14000001     	b	0x1a0 <bli_sgemm_gen_ref+0x1a0>
     1a0: f94027e8     	ldr	x8, [sp, #0x48]
     1a4: 91000508     	add	x8, x8, #0x1
     1a8: f90027e8     	str	x8, [sp, #0x48]
     1ac: 17ffffd8     	b	0x10c <bli_sgemm_gen_ref+0x10c>
     1b0: f94247e9     	ldr	x9, [sp, #0x488]
     1b4: f9425be8     	ldr	x8, [sp, #0x4b0]
     1b8: 8b090908     	add	x8, x8, x9, lsl #2
     1bc: f9025be8     	str	x8, [sp, #0x4b0]
     1c0: f94243e9     	ldr	x9, [sp, #0x480]
     1c4: f94257e8     	ldr	x8, [sp, #0x4a8]
     1c8: 8b090908     	add	x8, x8, x9, lsl #2
     1cc: f90257e8     	str	x8, [sp, #0x4a8]
     1d0: 14000001     	b	0x1d4 <bli_sgemm_gen_ref+0x1d4>
     1d4: f9402fe8     	ldr	x8, [sp, #0x58]
     1d8: 91000508     	add	x8, x8, #0x1
     1dc: f9002fe8     	str	x8, [sp, #0x58]
     1e0: 17ffffc2     	b	0xe8 <bli_sgemm_gen_ref+0xe8>
     1e4: f90017ff     	str	xzr, [sp, #0x28]
     1e8: 14000001     	b	0x1ec <bli_sgemm_gen_ref+0x1ec>
     1ec: f94017e8     	ldr	x8, [sp, #0x28]
     1f0: f9428fe9     	ldr	x9, [sp, #0x518]
     1f4: f9428bea     	ldr	x10, [sp, #0x510]
     1f8: 9b0a7d29     	mul	x9, x9, x10
     1fc: eb090108     	subs	x8, x8, x9
     200: 540001ca     	b.ge	0x238 <bli_sgemm_gen_ref+0x238>
     204: 14000001     	b	0x208 <bli_sgemm_gen_ref+0x208>
     208: f9425fe8     	ldr	x8, [sp, #0x4b8]
     20c: bd400101     	ldr	s1, [x8]
     210: f94017e9     	ldr	x9, [sp, #0x28]
     214: 9101e3e8     	add	x8, sp, #0x78
     218: bc697900     	ldr	s0, [x8, x9, lsl #2]
     21c: 1e210800     	fmul	s0, s0, s1
     220: bc297900     	str	s0, [x8, x9, lsl #2]
     224: 14000001     	b	0x228 <bli_sgemm_gen_ref+0x228>
     228: f94017e8     	ldr	x8, [sp, #0x28]
     22c: 91000508     	add	x8, x8, #0x1
     230: f90017e8     	str	x8, [sp, #0x28]
     234: 17ffffee     	b	0x1ec <bli_sgemm_gen_ref+0x1ec>
     238: f94253e8     	ldr	x8, [sp, #0x4a0]
     23c: bd400100     	ldr	s0, [x8]
     240: 1e202008     	fcmp	s0, #0.0
     244: 54000561     	b.ne	0x2f0 <bli_sgemm_gen_ref+0x2f0>
     248: 14000001     	b	0x24c <bli_sgemm_gen_ref+0x24c>
     24c: f90013ff     	str	xzr, [sp, #0x20]
     250: 14000001     	b	0x254 <bli_sgemm_gen_ref+0x254>
     254: f94013e8     	ldr	x8, [sp, #0x20]
     258: f9428be9     	ldr	x9, [sp, #0x510]
     25c: eb090108     	subs	x8, x8, x9
     260: 5400046a     	b.ge	0x2ec <bli_sgemm_gen_ref+0x2ec>
     264: 14000001     	b	0x268 <bli_sgemm_gen_ref+0x268>
     268: f9000fff     	str	xzr, [sp, #0x18]
     26c: 14000001     	b	0x270 <bli_sgemm_gen_ref+0x270>
     270: f9400fe8     	ldr	x8, [sp, #0x18]
     274: f9428fe9     	ldr	x9, [sp, #0x518]
     278: eb090108     	subs	x8, x8, x9
     27c: 540002ea     	b.ge	0x2d8 <bli_sgemm_gen_ref+0x2d8>
     280: 14000001     	b	0x284 <bli_sgemm_gen_ref+0x284>
     284: f9400fe9     	ldr	x9, [sp, #0x18]
     288: f94013e8     	ldr	x8, [sp, #0x20]
     28c: f94037ea     	ldr	x10, [sp, #0x68]
     290: 9b0a7d08     	mul	x8, x8, x10
     294: 8b090109     	add	x9, x8, x9
     298: 9101e3e8     	add	x8, sp, #0x78
     29c: bc697900     	ldr	s0, [x8, x9, lsl #2]
     2a0: f9424fe8     	ldr	x8, [sp, #0x498]
     2a4: f9400fe9     	ldr	x9, [sp, #0x18]
     2a8: f9426fea     	ldr	x10, [sp, #0x4d8]
     2ac: 9b0a7d29     	mul	x9, x9, x10
     2b0: f94013ea     	ldr	x10, [sp, #0x20]
     2b4: f9426beb     	ldr	x11, [sp, #0x4d0]
     2b8: 9b0b7d4a     	mul	x10, x10, x11
     2bc: 8b0a0129     	add	x9, x9, x10
     2c0: bc297900     	str	s0, [x8, x9, lsl #2]
     2c4: 14000001     	b	0x2c8 <bli_sgemm_gen_ref+0x2c8>
     2c8: f9400fe8     	ldr	x8, [sp, #0x18]
     2cc: 91000508     	add	x8, x8, #0x1
     2d0: f9000fe8     	str	x8, [sp, #0x18]
     2d4: 17ffffe7     	b	0x270 <bli_sgemm_gen_ref+0x270>
     2d8: 14000001     	b	0x2dc <bli_sgemm_gen_ref+0x2dc>
     2dc: f94013e8     	ldr	x8, [sp, #0x20]
     2e0: 91000508     	add	x8, x8, #0x1
     2e4: f90013e8     	str	x8, [sp, #0x20]
     2e8: 17ffffdb     	b	0x254 <bli_sgemm_gen_ref+0x254>
     2ec: 14000036     	b	0x3c4 <bli_sgemm_gen_ref+0x3c4>
     2f0: f9000bff     	str	xzr, [sp, #0x10]
     2f4: 14000001     	b	0x2f8 <bli_sgemm_gen_ref+0x2f8>
     2f8: f9400be8     	ldr	x8, [sp, #0x10]
     2fc: f9428be9     	ldr	x9, [sp, #0x510]
     300: eb090108     	subs	x8, x8, x9
     304: 540005ea     	b.ge	0x3c0 <bli_sgemm_gen_ref+0x3c0>
     308: 14000001     	b	0x30c <bli_sgemm_gen_ref+0x30c>
     30c: f90007ff     	str	xzr, [sp, #0x8]
     310: 14000001     	b	0x314 <bli_sgemm_gen_ref+0x314>
     314: f94007e8     	ldr	x8, [sp, #0x8]
     318: f9428fe9     	ldr	x9, [sp, #0x518]
     31c: eb090108     	subs	x8, x8, x9
     320: 5400046a     	b.ge	0x3ac <bli_sgemm_gen_ref+0x3ac>
     324: 14000001     	b	0x328 <bli_sgemm_gen_ref+0x328>
     328: f9424fe8     	ldr	x8, [sp, #0x498]
     32c: f94007e9     	ldr	x9, [sp, #0x8]
     330: f9426fea     	ldr	x10, [sp, #0x4d8]
     334: 9b0a7d29     	mul	x9, x9, x10
     338: f9400bea     	ldr	x10, [sp, #0x10]
     33c: f9426beb     	ldr	x11, [sp, #0x4d0]
     340: 9b0b7d4a     	mul	x10, x10, x11
     344: 8b0a0129     	add	x9, x9, x10
     348: bc697900     	ldr	s0, [x8, x9, lsl #2]
     34c: f94253e8     	ldr	x8, [sp, #0x4a0]
     350: bd400101     	ldr	s1, [x8]
     354: f94007e9     	ldr	x9, [sp, #0x8]
     358: f9400be8     	ldr	x8, [sp, #0x10]
     35c: f94037ea     	ldr	x10, [sp, #0x68]
     360: 9b0a7d08     	mul	x8, x8, x10
     364: 8b090109     	add	x9, x8, x9
     368: 9101e3e8     	add	x8, sp, #0x78
     36c: bc697902     	ldr	s2, [x8, x9, lsl #2]
     370: 1f010800     	fmadd	s0, s0, s1, s2
     374: f9424fe8     	ldr	x8, [sp, #0x498]
     378: f94007e9     	ldr	x9, [sp, #0x8]
     37c: f9426fea     	ldr	x10, [sp, #0x4d8]
     380: 9b0a7d29     	mul	x9, x9, x10
     384: f9400bea     	ldr	x10, [sp, #0x10]
     388: f9426beb     	ldr	x11, [sp, #0x4d0]
     38c: 9b0b7d4a     	mul	x10, x10, x11
     390: 8b0a0129     	add	x9, x9, x10
     394: bc297900     	str	s0, [x8, x9, lsl #2]
     398: 14000001     	b	0x39c <bli_sgemm_gen_ref+0x39c>
     39c: f94007e8     	ldr	x8, [sp, #0x8]
     3a0: 91000508     	add	x8, x8, #0x1
     3a4: f90007e8     	str	x8, [sp, #0x8]
     3a8: 17ffffdb     	b	0x314 <bli_sgemm_gen_ref+0x314>
     3ac: 14000001     	b	0x3b0 <bli_sgemm_gen_ref+0x3b0>
     3b0: f9400be8     	ldr	x8, [sp, #0x10]
     3b4: 91000508     	add	x8, x8, #0x1
     3b8: f9000be8     	str	x8, [sp, #0x10]
     3bc: 17ffffcf     	b	0x2f8 <bli_sgemm_gen_ref+0x2f8>
     3c0: 14000001     	b	0x3c4 <bli_sgemm_gen_ref+0x3c4>
     3c4: 911483ff     	add	sp, sp, #0x520
     3c8: f84107fd     	ldr	x29, [sp], #0x10
     3cc: d65f03c0     	ret
