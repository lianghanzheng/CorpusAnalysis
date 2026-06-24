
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
      ac: f9403be9     	ldr	x9, [sp, #0x70]
      b0: 910223e8     	add	x8, sp, #0x88
      b4: 2f00e400     	movi	d0, #0000000000000000
      b8: bc297900     	str	s0, [x8, x9, lsl #2]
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
