
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <bli_sgemm_8x12_simd_ref>:
       0: f81f0ffd     	str	x29, [sp, #-0x10]!
       4: d10ac3ff     	sub	sp, sp, #0x2b0
       8: f94163eb     	ldr	x11, [sp, #0x2c0]
       c: f94167ea     	ldr	x10, [sp, #0x2c8]
      10: f9416be9     	ldr	x9, [sp, #0x2d0]
      14: f9416fe8     	ldr	x8, [sp, #0x2d8]
      18: f90157e0     	str	x0, [sp, #0x2a8]
      1c: f90153e1     	str	x1, [sp, #0x2a0]
      20: f9014fe2     	str	x2, [sp, #0x298]
      24: f9014be3     	str	x3, [sp, #0x290]
      28: f90147e4     	str	x4, [sp, #0x288]
      2c: f90143e5     	str	x5, [sp, #0x280]
      30: f9013fe6     	str	x6, [sp, #0x278]
      34: f9013be7     	str	x7, [sp, #0x270]
      38: f90137eb     	str	x11, [sp, #0x268]
      3c: f90133ea     	str	x10, [sp, #0x260]
      40: f9012fe9     	str	x9, [sp, #0x258]
      44: f9012be8     	str	x8, [sp, #0x250]
      48: f9414be8     	ldr	x8, [sp, #0x290]
      4c: f90127e8     	str	x8, [sp, #0x248]
      50: f94147e8     	ldr	x8, [sp, #0x288]
      54: f90123e8     	str	x8, [sp, #0x240]
      58: f94143e8     	ldr	x8, [sp, #0x280]
      5c: f9011fe8     	str	x8, [sp, #0x238]
      60: f9413fe8     	ldr	x8, [sp, #0x278]
      64: f9011be8     	str	x8, [sp, #0x230]
      68: f9413be8     	ldr	x8, [sp, #0x270]
      6c: f90117e8     	str	x8, [sp, #0x228]
      70: d2800029     	mov	x9, #0x1                // =1
      74: f90113e9     	str	x9, [sp, #0x220]
      78: d2800108     	mov	x8, #0x8                // =8
      7c: f9010fe8     	str	x8, [sp, #0x218]
      80: d280018a     	mov	x10, #0xc               // =12
      84: f9010bea     	str	x10, [sp, #0x210]
      88: f90107e9     	str	x9, [sp, #0x208]
      8c: f90043e9     	str	x9, [sp, #0x80]
      90: f9003fe8     	str	x8, [sp, #0x78]
      94: f9003bff     	str	xzr, [sp, #0x70]
      98: 14000001     	b	0x9c <bli_sgemm_8x12_simd_ref+0x9c>
      9c: f9403be8     	ldr	x8, [sp, #0x70]
      a0: f1018108     	subs	x8, x8, #0x60
      a4: 5400016a     	b.ge	0xd0 <bli_sgemm_8x12_simd_ref+0xd0>
      a8: 14000001     	b	0xac <bli_sgemm_8x12_simd_ref+0xac>
      ac: f9403bea     	ldr	x10, [sp, #0x70]
      b0: 910223e9     	add	x9, sp, #0x88
      b4: 2a1f03e8     	mov	w8, wzr
      b8: b82a7928     	str	w8, [x9, x10, lsl #2]
      bc: 14000001     	b	0xc0 <bli_sgemm_8x12_simd_ref+0xc0>
      c0: f9403be8     	ldr	x8, [sp, #0x70]
      c4: 91000508     	add	x8, x8, #0x1
      c8: f9003be8     	str	x8, [sp, #0x70]
      cc: 17fffff4     	b	0x9c <bli_sgemm_8x12_simd_ref+0x9c>
      d0: f90037ff     	str	xzr, [sp, #0x68]
      d4: 14000001     	b	0xd8 <bli_sgemm_8x12_simd_ref+0xd8>
      d8: f94037e8     	ldr	x8, [sp, #0x68]
      dc: f9414fe9     	ldr	x9, [sp, #0x298]
      e0: eb090108     	subs	x8, x8, x9
      e4: 5400074a     	b.ge	0x1cc <bli_sgemm_8x12_simd_ref+0x1cc>
      e8: 14000001     	b	0xec <bli_sgemm_8x12_simd_ref+0xec>
      ec: 910223e8     	add	x8, sp, #0x88
      f0: f90033e8     	str	x8, [sp, #0x60]
      f4: f9002fff     	str	xzr, [sp, #0x58]
      f8: 14000001     	b	0xfc <bli_sgemm_8x12_simd_ref+0xfc>
      fc: f9402fe8     	ldr	x8, [sp, #0x58]
     100: f1003108     	subs	x8, x8, #0xc
     104: 540004ea     	b.ge	0x1a0 <bli_sgemm_8x12_simd_ref+0x1a0>
     108: 14000001     	b	0x10c <bli_sgemm_8x12_simd_ref+0x10c>
     10c: f9411fe8     	ldr	x8, [sp, #0x238]
     110: f9402fe9     	ldr	x9, [sp, #0x58]
     114: d340fd29     	lsr	x9, x9, #0
     118: bc697900     	ldr	s0, [x8, x9, lsl #2]
     11c: bd0057e0     	str	s0, [sp, #0x54]
     120: f90027ff     	str	xzr, [sp, #0x48]
     124: 14000001     	b	0x128 <bli_sgemm_8x12_simd_ref+0x128>
     128: f94027e8     	ldr	x8, [sp, #0x48]
     12c: f1002108     	subs	x8, x8, #0x8
     130: 5400028a     	b.ge	0x180 <bli_sgemm_8x12_simd_ref+0x180>
     134: 14000001     	b	0x138 <bli_sgemm_8x12_simd_ref+0x138>
     138: f94123e8     	ldr	x8, [sp, #0x240]
     13c: f94027e9     	ldr	x9, [sp, #0x48]
     140: d340fd29     	lsr	x9, x9, #0
     144: bc697900     	ldr	s0, [x8, x9, lsl #2]
     148: bd0047e0     	str	s0, [sp, #0x44]
     14c: bd4047e0     	ldr	s0, [sp, #0x44]
     150: bd4057e1     	ldr	s1, [sp, #0x54]
     154: f94033e8     	ldr	x8, [sp, #0x60]
     158: f94027e9     	ldr	x9, [sp, #0x48]
     15c: d340fd29     	lsr	x9, x9, #0
     160: bc697902     	ldr	s2, [x8, x9, lsl #2]
     164: 1f010800     	fmadd	s0, s0, s1, s2
     168: bc297900     	str	s0, [x8, x9, lsl #2]
     16c: 14000001     	b	0x170 <bli_sgemm_8x12_simd_ref+0x170>
     170: f94027e8     	ldr	x8, [sp, #0x48]
     174: 91000508     	add	x8, x8, #0x1
     178: f90027e8     	str	x8, [sp, #0x48]
     17c: 17ffffeb     	b	0x128 <bli_sgemm_8x12_simd_ref+0x128>
     180: f94033e8     	ldr	x8, [sp, #0x60]
     184: 91008108     	add	x8, x8, #0x20
     188: f90033e8     	str	x8, [sp, #0x60]
     18c: 14000001     	b	0x190 <bli_sgemm_8x12_simd_ref+0x190>
     190: f9402fe8     	ldr	x8, [sp, #0x58]
     194: 91000508     	add	x8, x8, #0x1
     198: f9002fe8     	str	x8, [sp, #0x58]
     19c: 17ffffd8     	b	0xfc <bli_sgemm_8x12_simd_ref+0xfc>
     1a0: f94123e8     	ldr	x8, [sp, #0x240]
     1a4: 91008108     	add	x8, x8, #0x20
     1a8: f90123e8     	str	x8, [sp, #0x240]
     1ac: f9411fe8     	ldr	x8, [sp, #0x238]
     1b0: 9100c108     	add	x8, x8, #0x30
     1b4: f9011fe8     	str	x8, [sp, #0x238]
     1b8: 14000001     	b	0x1bc <bli_sgemm_8x12_simd_ref+0x1bc>
     1bc: f94037e8     	ldr	x8, [sp, #0x68]
     1c0: 91000508     	add	x8, x8, #0x1
     1c4: f90037e8     	str	x8, [sp, #0x68]
     1c8: 17ffffc4     	b	0xd8 <bli_sgemm_8x12_simd_ref+0xd8>
     1cc: f9001fff     	str	xzr, [sp, #0x38]
     1d0: 14000001     	b	0x1d4 <bli_sgemm_8x12_simd_ref+0x1d4>
     1d4: f9401fe8     	ldr	x8, [sp, #0x38]
     1d8: f1018108     	subs	x8, x8, #0x60
     1dc: 540001ca     	b.ge	0x214 <bli_sgemm_8x12_simd_ref+0x214>
     1e0: 14000001     	b	0x1e4 <bli_sgemm_8x12_simd_ref+0x1e4>
     1e4: f94127e8     	ldr	x8, [sp, #0x248]
     1e8: bd400101     	ldr	s1, [x8]
     1ec: f9401fe9     	ldr	x9, [sp, #0x38]
     1f0: 910223e8     	add	x8, sp, #0x88
     1f4: bc697900     	ldr	s0, [x8, x9, lsl #2]
     1f8: 1e210800     	fmul	s0, s0, s1
     1fc: bc297900     	str	s0, [x8, x9, lsl #2]
     200: 14000001     	b	0x204 <bli_sgemm_8x12_simd_ref+0x204>
     204: f9401fe8     	ldr	x8, [sp, #0x38]
     208: 91000508     	add	x8, x8, #0x1
     20c: f9001fe8     	str	x8, [sp, #0x38]
     210: 17fffff1     	b	0x1d4 <bli_sgemm_8x12_simd_ref+0x1d4>
     214: f9411be8     	ldr	x8, [sp, #0x230]
     218: bd400100     	ldr	s0, [x8]
     21c: 1e202008     	fcmp	s0, #0.0
     220: 540007c1     	b.ne	0x318 <bli_sgemm_8x12_simd_ref+0x318>
     224: 14000001     	b	0x228 <bli_sgemm_8x12_simd_ref+0x228>
     228: f9001bff     	str	xzr, [sp, #0x30]
     22c: 14000001     	b	0x230 <bli_sgemm_8x12_simd_ref+0x230>
     230: f9401be9     	ldr	x9, [sp, #0x30]
     234: f94153ea     	ldr	x10, [sp, #0x2a0]
     238: 52800008     	mov	w8, #0x0                // =0
     23c: eb0a0129     	subs	x9, x9, x10
     240: b90017e8     	str	w8, [sp, #0x14]
     244: 540000ea     	b.ge	0x260 <bli_sgemm_8x12_simd_ref+0x260>
     248: 14000001     	b	0x24c <bli_sgemm_8x12_simd_ref+0x24c>
     24c: f9401be8     	ldr	x8, [sp, #0x30]
     250: f1003108     	subs	x8, x8, #0xc
     254: 1a9fa7e8     	cset	w8, lt
     258: b90017e8     	str	w8, [sp, #0x14]
     25c: 14000001     	b	0x260 <bli_sgemm_8x12_simd_ref+0x260>
     260: b94017e8     	ldr	w8, [sp, #0x14]
     264: 36000588     	tbz	w8, #0x0, 0x314 <bli_sgemm_8x12_simd_ref+0x314>
     268: 14000001     	b	0x26c <bli_sgemm_8x12_simd_ref+0x26c>
     26c: f90017ff     	str	xzr, [sp, #0x28]
     270: 14000001     	b	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     274: f94017e9     	ldr	x9, [sp, #0x28]
     278: f94157ea     	ldr	x10, [sp, #0x2a8]
     27c: 52800008     	mov	w8, #0x0                // =0
     280: eb0a0129     	subs	x9, x9, x10
     284: b90013e8     	str	w8, [sp, #0x10]
     288: 540000ea     	b.ge	0x2a4 <bli_sgemm_8x12_simd_ref+0x2a4>
     28c: 14000001     	b	0x290 <bli_sgemm_8x12_simd_ref+0x290>
     290: f94017e8     	ldr	x8, [sp, #0x28]
     294: f1002108     	subs	x8, x8, #0x8
     298: 1a9fa7e8     	cset	w8, lt
     29c: b90013e8     	str	w8, [sp, #0x10]
     2a0: 14000001     	b	0x2a4 <bli_sgemm_8x12_simd_ref+0x2a4>
     2a4: b94013e8     	ldr	w8, [sp, #0x10]
     2a8: 360002c8     	tbz	w8, #0x0, 0x300 <bli_sgemm_8x12_simd_ref+0x300>
     2ac: 14000001     	b	0x2b0 <bli_sgemm_8x12_simd_ref+0x2b0>
     2b0: f94017e9     	ldr	x9, [sp, #0x28]
     2b4: f9401be8     	ldr	x8, [sp, #0x30]
     2b8: d37df108     	lsl	x8, x8, #3
     2bc: 8b090109     	add	x9, x8, x9
     2c0: 910223e8     	add	x8, sp, #0x88
     2c4: bc697900     	ldr	s0, [x8, x9, lsl #2]
     2c8: f94117e8     	ldr	x8, [sp, #0x228]
     2cc: f94017e9     	ldr	x9, [sp, #0x28]
     2d0: f94137ea     	ldr	x10, [sp, #0x268]
     2d4: 9b0a7d29     	mul	x9, x9, x10
     2d8: f9401bea     	ldr	x10, [sp, #0x30]
     2dc: f94133eb     	ldr	x11, [sp, #0x260]
     2e0: 9b0b7d4a     	mul	x10, x10, x11
     2e4: 8b0a0129     	add	x9, x9, x10
     2e8: bc297900     	str	s0, [x8, x9, lsl #2]
     2ec: 14000001     	b	0x2f0 <bli_sgemm_8x12_simd_ref+0x2f0>
     2f0: f94017e8     	ldr	x8, [sp, #0x28]
     2f4: 91000508     	add	x8, x8, #0x1
     2f8: f90017e8     	str	x8, [sp, #0x28]
     2fc: 17ffffde     	b	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     300: 14000001     	b	0x304 <bli_sgemm_8x12_simd_ref+0x304>
     304: f9401be8     	ldr	x8, [sp, #0x30]
     308: 91000508     	add	x8, x8, #0x1
     30c: f9001be8     	str	x8, [sp, #0x30]
     310: 17ffffc8     	b	0x230 <bli_sgemm_8x12_simd_ref+0x230>
     314: 14000049     	b	0x438 <bli_sgemm_8x12_simd_ref+0x438>
     318: f90013ff     	str	xzr, [sp, #0x20]
     31c: 14000001     	b	0x320 <bli_sgemm_8x12_simd_ref+0x320>
     320: f94013e9     	ldr	x9, [sp, #0x20]
     324: f94153ea     	ldr	x10, [sp, #0x2a0]
     328: 52800008     	mov	w8, #0x0                // =0
     32c: eb0a0129     	subs	x9, x9, x10
     330: b9000fe8     	str	w8, [sp, #0xc]
     334: 540000ea     	b.ge	0x350 <bli_sgemm_8x12_simd_ref+0x350>
     338: 14000001     	b	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     33c: f94013e8     	ldr	x8, [sp, #0x20]
     340: f1003108     	subs	x8, x8, #0xc
     344: 1a9fa7e8     	cset	w8, lt
     348: b9000fe8     	str	w8, [sp, #0xc]
     34c: 14000001     	b	0x350 <bli_sgemm_8x12_simd_ref+0x350>
     350: b9400fe8     	ldr	w8, [sp, #0xc]
     354: 36000708     	tbz	w8, #0x0, 0x434 <bli_sgemm_8x12_simd_ref+0x434>
     358: 14000001     	b	0x35c <bli_sgemm_8x12_simd_ref+0x35c>
     35c: f9000fff     	str	xzr, [sp, #0x18]
     360: 14000001     	b	0x364 <bli_sgemm_8x12_simd_ref+0x364>
     364: f9400fe9     	ldr	x9, [sp, #0x18]
     368: f94157ea     	ldr	x10, [sp, #0x2a8]
     36c: 52800008     	mov	w8, #0x0                // =0
     370: eb0a0129     	subs	x9, x9, x10
     374: b9000be8     	str	w8, [sp, #0x8]
     378: 540000ea     	b.ge	0x394 <bli_sgemm_8x12_simd_ref+0x394>
     37c: 14000001     	b	0x380 <bli_sgemm_8x12_simd_ref+0x380>
     380: f9400fe8     	ldr	x8, [sp, #0x18]
     384: f1002108     	subs	x8, x8, #0x8
     388: 1a9fa7e8     	cset	w8, lt
     38c: b9000be8     	str	w8, [sp, #0x8]
     390: 14000001     	b	0x394 <bli_sgemm_8x12_simd_ref+0x394>
     394: b9400be8     	ldr	w8, [sp, #0x8]
     398: 36000448     	tbz	w8, #0x0, 0x420 <bli_sgemm_8x12_simd_ref+0x420>
     39c: 14000001     	b	0x3a0 <bli_sgemm_8x12_simd_ref+0x3a0>
     3a0: f94117e8     	ldr	x8, [sp, #0x228]
     3a4: f9400fe9     	ldr	x9, [sp, #0x18]
     3a8: f94137ea     	ldr	x10, [sp, #0x268]
     3ac: 9b0a7d29     	mul	x9, x9, x10
     3b0: f94013ea     	ldr	x10, [sp, #0x20]
     3b4: f94133eb     	ldr	x11, [sp, #0x260]
     3b8: 9b0b7d4a     	mul	x10, x10, x11
     3bc: 8b0a0129     	add	x9, x9, x10
     3c0: bc697900     	ldr	s0, [x8, x9, lsl #2]
     3c4: f9411be8     	ldr	x8, [sp, #0x230]
     3c8: bd400101     	ldr	s1, [x8]
     3cc: f9400fe9     	ldr	x9, [sp, #0x18]
     3d0: f94013e8     	ldr	x8, [sp, #0x20]
     3d4: d37df108     	lsl	x8, x8, #3
     3d8: 8b090109     	add	x9, x8, x9
     3dc: 910223e8     	add	x8, sp, #0x88
     3e0: bc697902     	ldr	s2, [x8, x9, lsl #2]
     3e4: 1f010800     	fmadd	s0, s0, s1, s2
     3e8: f94117e8     	ldr	x8, [sp, #0x228]
     3ec: f9400fe9     	ldr	x9, [sp, #0x18]
     3f0: f94137ea     	ldr	x10, [sp, #0x268]
     3f4: 9b0a7d29     	mul	x9, x9, x10
     3f8: f94013ea     	ldr	x10, [sp, #0x20]
     3fc: f94133eb     	ldr	x11, [sp, #0x260]
     400: 9b0b7d4a     	mul	x10, x10, x11
     404: 8b0a0129     	add	x9, x9, x10
     408: bc297900     	str	s0, [x8, x9, lsl #2]
     40c: 14000001     	b	0x410 <bli_sgemm_8x12_simd_ref+0x410>
     410: f9400fe8     	ldr	x8, [sp, #0x18]
     414: 91000508     	add	x8, x8, #0x1
     418: f9000fe8     	str	x8, [sp, #0x18]
     41c: 17ffffd2     	b	0x364 <bli_sgemm_8x12_simd_ref+0x364>
     420: 14000001     	b	0x424 <bli_sgemm_8x12_simd_ref+0x424>
     424: f94013e8     	ldr	x8, [sp, #0x20]
     428: 91000508     	add	x8, x8, #0x1
     42c: f90013e8     	str	x8, [sp, #0x20]
     430: 17ffffbc     	b	0x320 <bli_sgemm_8x12_simd_ref+0x320>
     434: 14000001     	b	0x438 <bli_sgemm_8x12_simd_ref+0x438>
     438: 910ac3ff     	add	sp, sp, #0x2b0
     43c: f84107fd     	ldr	x29, [sp], #0x10
     440: d65f03c0     	ret

0000000000000444 <bli_sgemm_full_ref>:
     444: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
     448: f9000bfc     	str	x28, [sp, #0x10]
     44c: 910003fd     	mov	x29, sp
     450: d14017ff     	sub	sp, sp, #0x5, lsl #12   // =0x5000
     454: d109c3ff     	sub	sp, sp, #0x270
     458: d10083a9     	sub	x9, x29, #0x20
     45c: f90023e9     	str	x9, [sp, #0x40]
     460: f94013a8     	ldr	x8, [x29, #0x20]
     464: f81f83a0     	stur	x0, [x29, #-0x8]
     468: f81f03a1     	stur	x1, [x29, #-0x10]
     46c: f81e83a2     	stur	x2, [x29, #-0x18]
     470: bd000520     	str	s0, [x9, #0x4]
     474: bd000121     	str	s1, [x9]
     478: f81d83a3     	stur	x3, [x29, #-0x28]
     47c: f81d03a4     	stur	x4, [x29, #-0x30]
     480: f81c83a5     	stur	x5, [x29, #-0x38]
     484: f81c03a6     	stur	x6, [x29, #-0x40]
     488: f81b83a7     	stur	x7, [x29, #-0x48]
     48c: f81b03a8     	stur	x8, [x29, #-0x50]
     490: f81a83bf     	stur	xzr, [x29, #-0x58]
     494: 14000001     	b	0x498 <bli_sgemm_full_ref+0x54>
     498: f85a83a8     	ldur	x8, [x29, #-0x58]
     49c: f85f83a9     	ldur	x9, [x29, #-0x8]
     4a0: eb090108     	subs	x8, x8, x9
     4a4: 540003ca     	b.ge	0x51c <bli_sgemm_full_ref+0xd8>
     4a8: 14000001     	b	0x4ac <bli_sgemm_full_ref+0x68>
     4ac: f81a03bf     	stur	xzr, [x29, #-0x60]
     4b0: 14000001     	b	0x4b4 <bli_sgemm_full_ref+0x70>
     4b4: f85a03a8     	ldur	x8, [x29, #-0x60]
     4b8: f85f03a9     	ldur	x9, [x29, #-0x10]
     4bc: eb090108     	subs	x8, x8, x9
     4c0: 5400024a     	b.ge	0x508 <bli_sgemm_full_ref+0xc4>
     4c4: 14000001     	b	0x4c8 <bli_sgemm_full_ref+0x84>
     4c8: f94023e8     	ldr	x8, [sp, #0x40]
     4cc: bd400101     	ldr	s1, [x8]
     4d0: f85d83a8     	ldur	x8, [x29, #-0x28]
     4d4: f85a83a9     	ldur	x9, [x29, #-0x58]
     4d8: f85d03aa     	ldur	x10, [x29, #-0x30]
     4dc: 9b0a7d29     	mul	x9, x9, x10
     4e0: f85a03aa     	ldur	x10, [x29, #-0x60]
     4e4: 8b0a0129     	add	x9, x9, x10
     4e8: bc697900     	ldr	s0, [x8, x9, lsl #2]
     4ec: 1e210800     	fmul	s0, s0, s1
     4f0: bc297900     	str	s0, [x8, x9, lsl #2]
     4f4: 14000001     	b	0x4f8 <bli_sgemm_full_ref+0xb4>
     4f8: f85a03a8     	ldur	x8, [x29, #-0x60]
     4fc: 91000508     	add	x8, x8, #0x1
     500: f81a03a8     	stur	x8, [x29, #-0x60]
     504: 17ffffec     	b	0x4b4 <bli_sgemm_full_ref+0x70>
     508: 14000001     	b	0x50c <bli_sgemm_full_ref+0xc8>
     50c: f85a83a8     	ldur	x8, [x29, #-0x58]
     510: 91000508     	add	x8, x8, #0x1
     514: f81a83a8     	stur	x8, [x29, #-0x58]
     518: 17ffffe0     	b	0x498 <bli_sgemm_full_ref+0x54>
     51c: b9008fff     	str	wzr, [sp, #0x8c]
     520: f90043ff     	str	xzr, [sp, #0x80]
     524: 14000001     	b	0x528 <bli_sgemm_full_ref+0xe4>
     528: f94043e8     	ldr	x8, [sp, #0x80]
     52c: f85e83a9     	ldur	x9, [x29, #-0x18]
     530: eb090108     	subs	x8, x8, x9
     534: 540014ea     	b.ge	0x7d0 <bli_sgemm_full_ref+0x38c>
     538: 14000001     	b	0x53c <bli_sgemm_full_ref+0xf8>
     53c: f94043e8     	ldr	x8, [sp, #0x80]
     540: 91040108     	add	x8, x8, #0x100
     544: f85e83a9     	ldur	x9, [x29, #-0x18]
     548: eb090108     	subs	x8, x8, x9
     54c: 540000ac     	b.gt	0x560 <bli_sgemm_full_ref+0x11c>
     550: 14000001     	b	0x554 <bli_sgemm_full_ref+0x110>
     554: d2802008     	mov	x8, #0x100              // =256
     558: f9001fe8     	str	x8, [sp, #0x38]
     55c: 14000006     	b	0x574 <bli_sgemm_full_ref+0x130>
     560: f85e83a8     	ldur	x8, [x29, #-0x18]
     564: f94043e9     	ldr	x9, [sp, #0x80]
     568: eb090108     	subs	x8, x8, x9
     56c: f9001fe8     	str	x8, [sp, #0x38]
     570: 14000001     	b	0x574 <bli_sgemm_full_ref+0x130>
     574: f9401fe8     	ldr	x8, [sp, #0x38]
     578: f9003fe8     	str	x8, [sp, #0x78]
     57c: f9003bff     	str	xzr, [sp, #0x70]
     580: 14000001     	b	0x584 <bli_sgemm_full_ref+0x140>
     584: f9403be8     	ldr	x8, [sp, #0x70]
     588: f85f03a9     	ldur	x9, [x29, #-0x10]
     58c: eb090108     	subs	x8, x8, x9
     590: 5400116a     	b.ge	0x7bc <bli_sgemm_full_ref+0x378>
     594: 14000001     	b	0x598 <bli_sgemm_full_ref+0x154>
     598: f9403be8     	ldr	x8, [sp, #0x70]
     59c: 91003108     	add	x8, x8, #0xc
     5a0: f85f03a9     	ldur	x9, [x29, #-0x10]
     5a4: eb090108     	subs	x8, x8, x9
     5a8: 540000ac     	b.gt	0x5bc <bli_sgemm_full_ref+0x178>
     5ac: 14000001     	b	0x5b0 <bli_sgemm_full_ref+0x16c>
     5b0: d2800188     	mov	x8, #0xc                // =12
     5b4: f9001be8     	str	x8, [sp, #0x30]
     5b8: 14000006     	b	0x5d0 <bli_sgemm_full_ref+0x18c>
     5bc: f85f03a8     	ldur	x8, [x29, #-0x10]
     5c0: f9403be9     	ldr	x9, [sp, #0x70]
     5c4: eb090108     	subs	x8, x8, x9
     5c8: f9001be8     	str	x8, [sp, #0x30]
     5cc: 14000001     	b	0x5d0 <bli_sgemm_full_ref+0x18c>
     5d0: f9401be8     	ldr	x8, [sp, #0x30]
     5d4: f90037e8     	str	x8, [sp, #0x68]
     5d8: f90033ff     	str	xzr, [sp, #0x60]
     5dc: 14000001     	b	0x5e0 <bli_sgemm_full_ref+0x19c>
     5e0: f94033e8     	ldr	x8, [sp, #0x60]
     5e4: f85f83a9     	ldur	x9, [x29, #-0x8]
     5e8: eb090108     	subs	x8, x8, x9
     5ec: 54000dea     	b.ge	0x7a8 <bli_sgemm_full_ref+0x364>
     5f0: 14000001     	b	0x5f4 <bli_sgemm_full_ref+0x1b0>
     5f4: f94033e8     	ldr	x8, [sp, #0x60]
     5f8: 91002108     	add	x8, x8, #0x8
     5fc: f85f83a9     	ldur	x9, [x29, #-0x8]
     600: eb090108     	subs	x8, x8, x9
     604: 540000ac     	b.gt	0x618 <bli_sgemm_full_ref+0x1d4>
     608: 14000001     	b	0x60c <bli_sgemm_full_ref+0x1c8>
     60c: d2800108     	mov	x8, #0x8                // =8
     610: f90017e8     	str	x8, [sp, #0x28]
     614: 14000006     	b	0x62c <bli_sgemm_full_ref+0x1e8>
     618: f85f83a8     	ldur	x8, [x29, #-0x8]
     61c: f94033e9     	ldr	x9, [sp, #0x60]
     620: eb090108     	subs	x8, x8, x9
     624: f90017e8     	str	x8, [sp, #0x28]
     628: 14000001     	b	0x62c <bli_sgemm_full_ref+0x1e8>
     62c: f94017e8     	ldr	x8, [sp, #0x28]
     630: f9002fe8     	str	x8, [sp, #0x58]
     634: f9402fe0     	ldr	x0, [sp, #0x58]
     638: f9403fe1     	ldr	x1, [sp, #0x78]
     63c: f85c83a8     	ldur	x8, [x29, #-0x38]
     640: f94033e9     	ldr	x9, [sp, #0x60]
     644: f85c03aa     	ldur	x10, [x29, #-0x40]
     648: 9b0a7d29     	mul	x9, x9, x10
     64c: 8b090908     	add	x8, x8, x9, lsl #2
     650: f94043e9     	ldr	x9, [sp, #0x80]
     654: 8b090902     	add	x2, x8, x9, lsl #2
     658: f85c03a3     	ldur	x3, [x29, #-0x40]
     65c: 91400fe4     	add	x4, sp, #0x3, lsl #12   // =0x3000
     660: 91084084     	add	x4, x4, #0x210
     664: 94000060     	bl	0x7e4 <pack_a>
     668: f94033e8     	ldr	x8, [sp, #0x60]
     66c: b50001e8     	cbnz	x8, 0x6a8 <bli_sgemm_full_ref+0x264>
     670: 14000001     	b	0x674 <bli_sgemm_full_ref+0x230>
     674: f9403fe0     	ldr	x0, [sp, #0x78]
     678: f94037e1     	ldr	x1, [sp, #0x68]
     67c: f85b83a8     	ldur	x8, [x29, #-0x48]
     680: f94043e9     	ldr	x9, [sp, #0x80]
     684: f85b03aa     	ldur	x10, [x29, #-0x50]
     688: 9b0a7d29     	mul	x9, x9, x10
     68c: 8b090908     	add	x8, x8, x9, lsl #2
     690: f9403be9     	ldr	x9, [sp, #0x70]
     694: 8b090902     	add	x2, x8, x9, lsl #2
     698: f85b03a3     	ldur	x3, [x29, #-0x50]
     69c: 910843e4     	add	x4, sp, #0x210
     6a0: 940000a3     	bl	0x92c <pack_b>
     6a4: 14000001     	b	0x6a8 <bli_sgemm_full_ref+0x264>
     6a8: f9402fe0     	ldr	x0, [sp, #0x58]
     6ac: f94037e1     	ldr	x1, [sp, #0x68]
     6b0: f9403fe2     	ldr	x2, [sp, #0x78]
     6b4: 910003e8     	mov	x8, sp
     6b8: d2800029     	mov	x9, #0x1                // =1
     6bc: f9000109     	str	x9, [x8]
     6c0: d2800109     	mov	x9, #0x8                // =8
     6c4: f9000509     	str	x9, [x8, #0x8]
     6c8: f900091f     	str	xzr, [x8, #0x10]
     6cc: f9000d1f     	str	xzr, [x8, #0x18]
     6d0: d10073a3     	sub	x3, x29, #0x1c
     6d4: 91400fe4     	add	x4, sp, #0x3, lsl #12   // =0x3000
     6d8: 91084084     	add	x4, x4, #0x210
     6dc: 910843e5     	add	x5, sp, #0x210
     6e0: 910233e6     	add	x6, sp, #0x8c
     6e4: 910243e7     	add	x7, sp, #0x90
     6e8: 94000000     	bl	0x6e8 <bli_sgemm_full_ref+0x2a4>
     6ec: f9002bff     	str	xzr, [sp, #0x50]
     6f0: 14000001     	b	0x6f4 <bli_sgemm_full_ref+0x2b0>
     6f4: f9402be8     	ldr	x8, [sp, #0x50]
     6f8: f9402fe9     	ldr	x9, [sp, #0x58]
     6fc: eb090108     	subs	x8, x8, x9
     700: 540004aa     	b.ge	0x794 <bli_sgemm_full_ref+0x350>
     704: 14000001     	b	0x708 <bli_sgemm_full_ref+0x2c4>
     708: f90027ff     	str	xzr, [sp, #0x48]
     70c: 14000001     	b	0x710 <bli_sgemm_full_ref+0x2cc>
     710: f94027e8     	ldr	x8, [sp, #0x48]
     714: f94037e9     	ldr	x9, [sp, #0x68]
     718: eb090108     	subs	x8, x8, x9
     71c: 5400032a     	b.ge	0x780 <bli_sgemm_full_ref+0x33c>
     720: 14000001     	b	0x724 <bli_sgemm_full_ref+0x2e0>
     724: f9402be8     	ldr	x8, [sp, #0x50]
     728: f94027e9     	ldr	x9, [sp, #0x48]
     72c: 8b090d09     	add	x9, x8, x9, lsl #3
     730: 910243e8     	add	x8, sp, #0x90
     734: bc697901     	ldr	s1, [x8, x9, lsl #2]
     738: f85d83a8     	ldur	x8, [x29, #-0x28]
     73c: f94033e9     	ldr	x9, [sp, #0x60]
     740: f9402bea     	ldr	x10, [sp, #0x50]
     744: 8b0a0129     	add	x9, x9, x10
     748: f85d03aa     	ldur	x10, [x29, #-0x30]
     74c: 9b0a7d29     	mul	x9, x9, x10
     750: f9403bea     	ldr	x10, [sp, #0x70]
     754: f94027eb     	ldr	x11, [sp, #0x48]
     758: 8b0b014a     	add	x10, x10, x11
     75c: 8b0a0129     	add	x9, x9, x10
     760: bc697900     	ldr	s0, [x8, x9, lsl #2]
     764: 1e212800     	fadd	s0, s0, s1
     768: bc297900     	str	s0, [x8, x9, lsl #2]
     76c: 14000001     	b	0x770 <bli_sgemm_full_ref+0x32c>
     770: f94027e8     	ldr	x8, [sp, #0x48]
     774: 91000508     	add	x8, x8, #0x1
     778: f90027e8     	str	x8, [sp, #0x48]
     77c: 17ffffe5     	b	0x710 <bli_sgemm_full_ref+0x2cc>
     780: 14000001     	b	0x784 <bli_sgemm_full_ref+0x340>
     784: f9402be8     	ldr	x8, [sp, #0x50]
     788: 91000508     	add	x8, x8, #0x1
     78c: f9002be8     	str	x8, [sp, #0x50]
     790: 17ffffd9     	b	0x6f4 <bli_sgemm_full_ref+0x2b0>
     794: 14000001     	b	0x798 <bli_sgemm_full_ref+0x354>
     798: f94033e8     	ldr	x8, [sp, #0x60]
     79c: 91002108     	add	x8, x8, #0x8
     7a0: f90033e8     	str	x8, [sp, #0x60]
     7a4: 17ffff8f     	b	0x5e0 <bli_sgemm_full_ref+0x19c>
     7a8: 14000001     	b	0x7ac <bli_sgemm_full_ref+0x368>
     7ac: f9403be8     	ldr	x8, [sp, #0x70]
     7b0: 91003108     	add	x8, x8, #0xc
     7b4: f9003be8     	str	x8, [sp, #0x70]
     7b8: 17ffff73     	b	0x584 <bli_sgemm_full_ref+0x140>
     7bc: 14000001     	b	0x7c0 <bli_sgemm_full_ref+0x37c>
     7c0: f94043e8     	ldr	x8, [sp, #0x80]
     7c4: 91040108     	add	x8, x8, #0x100
     7c8: f90043e8     	str	x8, [sp, #0x80]
     7cc: 17ffff57     	b	0x528 <bli_sgemm_full_ref+0xe4>
     7d0: 914017ff     	add	sp, sp, #0x5, lsl #12   // =0x5000
     7d4: 9109c3ff     	add	sp, sp, #0x270
     7d8: f9400bfc     	ldr	x28, [sp, #0x10]
     7dc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
     7e0: d65f03c0     	ret

00000000000007e4 <pack_a>:
     7e4: d10183ff     	sub	sp, sp, #0x60
     7e8: f9002fe0     	str	x0, [sp, #0x58]
     7ec: f9002be1     	str	x1, [sp, #0x50]
     7f0: f90027e2     	str	x2, [sp, #0x48]
     7f4: f90023e3     	str	x3, [sp, #0x40]
     7f8: f9001fe4     	str	x4, [sp, #0x38]
     7fc: f9001bff     	str	xzr, [sp, #0x30]
     800: 14000001     	b	0x804 <pack_a+0x20>
     804: f9401be8     	ldr	x8, [sp, #0x30]
     808: f9402fe9     	ldr	x9, [sp, #0x58]
     80c: eb090108     	subs	x8, x8, x9
     810: 5400048a     	b.ge	0x8a0 <pack_a+0xbc>
     814: 14000001     	b	0x818 <pack_a+0x34>
     818: f94027e8     	ldr	x8, [sp, #0x48]
     81c: f9401be9     	ldr	x9, [sp, #0x30]
     820: f94023ea     	ldr	x10, [sp, #0x40]
     824: 9b0a7d29     	mul	x9, x9, x10
     828: 8b090908     	add	x8, x8, x9, lsl #2
     82c: f90017e8     	str	x8, [sp, #0x28]
     830: f9401fe8     	ldr	x8, [sp, #0x38]
     834: f9401be9     	ldr	x9, [sp, #0x30]
     838: 8b090908     	add	x8, x8, x9, lsl #2
     83c: f90013e8     	str	x8, [sp, #0x20]
     840: f9000fff     	str	xzr, [sp, #0x18]
     844: 14000001     	b	0x848 <pack_a+0x64>
     848: f9400fe8     	ldr	x8, [sp, #0x18]
     84c: f9402be9     	ldr	x9, [sp, #0x50]
     850: eb090108     	subs	x8, x8, x9
     854: 540001ca     	b.ge	0x88c <pack_a+0xa8>
     858: 14000001     	b	0x85c <pack_a+0x78>
     85c: f94017e8     	ldr	x8, [sp, #0x28]
     860: f9400fe9     	ldr	x9, [sp, #0x18]
     864: bc697900     	ldr	s0, [x8, x9, lsl #2]
     868: f94013e8     	ldr	x8, [sp, #0x20]
     86c: f9400fe9     	ldr	x9, [sp, #0x18]
     870: d37df129     	lsl	x9, x9, #3
     874: bc297900     	str	s0, [x8, x9, lsl #2]
     878: 14000001     	b	0x87c <pack_a+0x98>
     87c: f9400fe8     	ldr	x8, [sp, #0x18]
     880: 91000508     	add	x8, x8, #0x1
     884: f9000fe8     	str	x8, [sp, #0x18]
     888: 17fffff0     	b	0x848 <pack_a+0x64>
     88c: 14000001     	b	0x890 <pack_a+0xac>
     890: f9401be8     	ldr	x8, [sp, #0x30]
     894: 91000508     	add	x8, x8, #0x1
     898: f9001be8     	str	x8, [sp, #0x30]
     89c: 17ffffda     	b	0x804 <pack_a+0x20>
     8a0: f9402fe8     	ldr	x8, [sp, #0x58]
     8a4: f9000be8     	str	x8, [sp, #0x10]
     8a8: 14000001     	b	0x8ac <pack_a+0xc8>
     8ac: f9400be8     	ldr	x8, [sp, #0x10]
     8b0: f1002108     	subs	x8, x8, #0x8
     8b4: 5400038a     	b.ge	0x924 <pack_a+0x140>
     8b8: 14000001     	b	0x8bc <pack_a+0xd8>
     8bc: f9401fe8     	ldr	x8, [sp, #0x38]
     8c0: f9400be9     	ldr	x9, [sp, #0x10]
     8c4: 8b090908     	add	x8, x8, x9, lsl #2
     8c8: f90007e8     	str	x8, [sp, #0x8]
     8cc: f90003ff     	str	xzr, [sp]
     8d0: 14000001     	b	0x8d4 <pack_a+0xf0>
     8d4: f94003e8     	ldr	x8, [sp]
     8d8: f9402be9     	ldr	x9, [sp, #0x50]
     8dc: eb090108     	subs	x8, x8, x9
     8e0: 5400018a     	b.ge	0x910 <pack_a+0x12c>
     8e4: 14000001     	b	0x8e8 <pack_a+0x104>
     8e8: f94007e9     	ldr	x9, [sp, #0x8]
     8ec: f94003e8     	ldr	x8, [sp]
     8f0: d37df10a     	lsl	x10, x8, #3
     8f4: 2a1f03e8     	mov	w8, wzr
     8f8: b82a7928     	str	w8, [x9, x10, lsl #2]
     8fc: 14000001     	b	0x900 <pack_a+0x11c>
     900: f94003e8     	ldr	x8, [sp]
     904: 91000508     	add	x8, x8, #0x1
     908: f90003e8     	str	x8, [sp]
     90c: 17fffff2     	b	0x8d4 <pack_a+0xf0>
     910: 14000001     	b	0x914 <pack_a+0x130>
     914: f9400be8     	ldr	x8, [sp, #0x10]
     918: 91000508     	add	x8, x8, #0x1
     91c: f9000be8     	str	x8, [sp, #0x10]
     920: 17ffffe3     	b	0x8ac <pack_a+0xc8>
     924: 910183ff     	add	sp, sp, #0x60
     928: d65f03c0     	ret

000000000000092c <pack_b>:
     92c: d10143ff     	sub	sp, sp, #0x50
     930: f90027e0     	str	x0, [sp, #0x48]
     934: f90023e1     	str	x1, [sp, #0x40]
     938: f9001fe2     	str	x2, [sp, #0x38]
     93c: f9001be3     	str	x3, [sp, #0x30]
     940: f90017e4     	str	x4, [sp, #0x28]
     944: f90013ff     	str	xzr, [sp, #0x20]
     948: 14000001     	b	0x94c <pack_b+0x20>
     94c: f94013e8     	ldr	x8, [sp, #0x20]
     950: f94027e9     	ldr	x9, [sp, #0x48]
     954: eb090108     	subs	x8, x8, x9
     958: 540006aa     	b.ge	0xa2c <pack_b+0x100>
     95c: 14000001     	b	0x960 <pack_b+0x34>
     960: f9401fe8     	ldr	x8, [sp, #0x38]
     964: f94013e9     	ldr	x9, [sp, #0x20]
     968: f9401bea     	ldr	x10, [sp, #0x30]
     96c: 9b0a7d29     	mul	x9, x9, x10
     970: 8b090908     	add	x8, x8, x9, lsl #2
     974: f9000fe8     	str	x8, [sp, #0x18]
     978: f94017e8     	ldr	x8, [sp, #0x28]
     97c: f94013e9     	ldr	x9, [sp, #0x20]
     980: d280018a     	mov	x10, #0xc               // =12
     984: 9b0a7d29     	mul	x9, x9, x10
     988: 8b090908     	add	x8, x8, x9, lsl #2
     98c: f9000be8     	str	x8, [sp, #0x10]
     990: f90007ff     	str	xzr, [sp, #0x8]
     994: 14000001     	b	0x998 <pack_b+0x6c>
     998: f94007e8     	ldr	x8, [sp, #0x8]
     99c: f94023e9     	ldr	x9, [sp, #0x40]
     9a0: eb090108     	subs	x8, x8, x9
     9a4: 540001aa     	b.ge	0x9d8 <pack_b+0xac>
     9a8: 14000001     	b	0x9ac <pack_b+0x80>
     9ac: f9400fe8     	ldr	x8, [sp, #0x18]
     9b0: f94007e9     	ldr	x9, [sp, #0x8]
     9b4: bc697900     	ldr	s0, [x8, x9, lsl #2]
     9b8: f9400be8     	ldr	x8, [sp, #0x10]
     9bc: f94007e9     	ldr	x9, [sp, #0x8]
     9c0: bc297900     	str	s0, [x8, x9, lsl #2]
     9c4: 14000001     	b	0x9c8 <pack_b+0x9c>
     9c8: f94007e8     	ldr	x8, [sp, #0x8]
     9cc: 91000508     	add	x8, x8, #0x1
     9d0: f90007e8     	str	x8, [sp, #0x8]
     9d4: 17fffff1     	b	0x998 <pack_b+0x6c>
     9d8: f94023e8     	ldr	x8, [sp, #0x40]
     9dc: f90003e8     	str	x8, [sp]
     9e0: 14000001     	b	0x9e4 <pack_b+0xb8>
     9e4: f94003e8     	ldr	x8, [sp]
     9e8: f1003108     	subs	x8, x8, #0xc
     9ec: 5400016a     	b.ge	0xa18 <pack_b+0xec>
     9f0: 14000001     	b	0x9f4 <pack_b+0xc8>
     9f4: f9400be9     	ldr	x9, [sp, #0x10]
     9f8: f94003ea     	ldr	x10, [sp]
     9fc: 2a1f03e8     	mov	w8, wzr
     a00: b82a7928     	str	w8, [x9, x10, lsl #2]
     a04: 14000001     	b	0xa08 <pack_b+0xdc>
     a08: f94003e8     	ldr	x8, [sp]
     a0c: 91000508     	add	x8, x8, #0x1
     a10: f90003e8     	str	x8, [sp]
     a14: 17fffff4     	b	0x9e4 <pack_b+0xb8>
     a18: 14000001     	b	0xa1c <pack_b+0xf0>
     a1c: f94013e8     	ldr	x8, [sp, #0x20]
     a20: 91000508     	add	x8, x8, #0x1
     a24: f90013e8     	str	x8, [sp, #0x20]
     a28: 17ffffc9     	b	0x94c <pack_b+0x20>
     a2c: 910143ff     	add	sp, sp, #0x50
     a30: d65f03c0     	ret
