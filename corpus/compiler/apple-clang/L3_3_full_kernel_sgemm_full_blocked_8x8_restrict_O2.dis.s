
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_restrict>:
       0: 7100041f     	cmp	w0, #0x1
       4: 540027cb     	b.lt	0x4fc <sgemm_full_blocked_8x8_restrict+0x4fc>
       8: d10403ff     	sub	sp, sp, #0x100
       c: 6d063bef     	stp	d15, d14, [sp, #0x60]
      10: 6d0733ed     	stp	d13, d12, [sp, #0x70]
      14: 6d082beb     	stp	d11, d10, [sp, #0x80]
      18: 6d0923e9     	stp	d9, d8, [sp, #0x90]
      1c: a90a7bfd     	stp	x29, x30, [sp, #0xa0]
      20: a90b6ffc     	stp	x28, x27, [sp, #0xb0]
      24: a90c67fa     	stp	x26, x25, [sp, #0xc0]
      28: a90d5ff8     	stp	x24, x23, [sp, #0xd0]
      2c: a90e57f6     	stp	x22, x21, [sp, #0xe0]
      30: a90f4ff4     	stp	x20, x19, [sp, #0xf0]
      34: 531f7846     	lsl	w6, w2, #1
      38: 531e7455     	lsl	w21, w2, #2
      3c: 531d704c     	lsl	w12, w2, #3
      40: 93407c29     	sxtw	x9, w1
      44: 937f7c2a     	sbfiz	x10, x1, #1, #32
      48: 937e7c2b     	sbfiz	x11, x1, #2, #32
      4c: 0b0200d6     	add	w22, w6, w2
      50: 0b0202b4     	add	w20, w21, w2
      54: 4b020187     	sub	w7, w12, w2
      58: 531f7ad3     	lsl	w19, w22, #1
      5c: 937d7c2f     	sbfiz	x15, x1, #3, #32
      60: 8b09014c     	add	x12, x10, x9
      64: d37e7c52     	ubfiz	x18, x2, #2, #32
      68: d37ff98e     	lsl	x14, x12, #1
      6c: 2a0003f0     	mov	w16, w0
      70: 937b7c40     	sbfiz	x0, x2, #5, #32
      74: 8b264866     	add	x6, x3, w6, uxtw #2
      78: 8b274867     	add	x7, x3, w7, uxtw #2
      7c: 8b334873     	add	x19, x3, w19, uxtw #2
      80: 8b344874     	add	x20, x3, w20, uxtw #2
      84: 8b354875     	add	x21, x3, w21, uxtw #2
      88: 8b364876     	add	x22, x3, w22, uxtw #2
      8c: aa1f03e8     	mov	x8, xzr
      90: 8b09016d     	add	x13, x11, x9
      94: cb0901ef     	sub	x15, x15, x9
      98: d1001e11     	sub	x17, x16, #0x7
      9c: d1001d37     	sub	x23, x9, #0x7
      a0: 8b120078     	add	x24, x3, x18
      a4: 91007084     	add	x4, x4, #0x1c
      a8: 1400000c     	b	0xd8 <sgemm_full_blocked_8x8_restrict+0xd8>
      ac: 91002108     	add	x8, x8, #0x8
      b0: 8b000063     	add	x3, x3, x0
      b4: 8b000318     	add	x24, x24, x0
      b8: 8b0000c6     	add	x6, x6, x0
      bc: 8b0000e7     	add	x7, x7, x0
      c0: 8b000273     	add	x19, x19, x0
      c4: eb10011f     	cmp	x8, x16
      c8: 8b000294     	add	x20, x20, x0
      cc: 8b0002b5     	add	x21, x21, x0
      d0: 8b0002d6     	add	x22, x22, x0
      d4: 54001fe2     	b.hs	0x4d0 <sgemm_full_blocked_8x8_restrict+0x4d0>
      d8: 7100043f     	cmp	w1, #0x1
      dc: 54fffe8b     	b.lt	0xac <sgemm_full_blocked_8x8_restrict+0xac>
      e0: 1b017d1a     	mul	w26, w8, w1
      e4: aa1f03f9     	mov	x25, xzr
      e8: aa0403fb     	mov	x27, x4
      ec: 8b3a48ba     	add	x26, x5, w26, uxtw #2
      f0: 14000051     	b	0x234 <sgemm_full_blocked_8x8_restrict+0x234>
      f4: 2f00e400     	movi	d0, #0000000000000000
      f8: 2f00e413     	movi	d19, #0000000000000000
      fc: 6f00e410     	movi	v16.2d, #0000000000000000
     100: 2f00e404     	movi	d4, #0000000000000000
     104: 2f00e405     	movi	d5, #0000000000000000
     108: 2f00e403     	movi	d3, #0000000000000000
     10c: 2f00e402     	movi	d2, #0000000000000000
     110: 2f00e401     	movi	d1, #0000000000000000
     114: 2f00e40f     	movi	d15, #0000000000000000
     118: 2f00e40e     	movi	d14, #0000000000000000
     11c: 2f00e40d     	movi	d13, #0000000000000000
     120: 2f00e40c     	movi	d12, #0000000000000000
     124: 2d0403e0     	stp	s0, s0, [sp, #0x20]
     128: 2f00e41a     	movi	d26, #0000000000000000
     12c: 2f00e414     	movi	d20, #0000000000000000
     130: 2d0503e0     	stp	s0, s0, [sp, #0x28]
     134: 2f00e419     	movi	d25, #0000000000000000
     138: 2f00e411     	movi	d17, #0000000000000000
     13c: 2d0603e0     	stp	s0, s0, [sp, #0x30]
     140: 2f00e406     	movi	d6, #0000000000000000
     144: 2f00e407     	movi	d7, #0000000000000000
     148: 2d0703e0     	stp	s0, s0, [sp, #0x38]
     14c: 2f00e418     	movi	d24, #0000000000000000
     150: 2f00e41b     	movi	d27, #0000000000000000
     154: bd004fe0     	str	s0, [sp, #0x4c]
     158: 2f00e41c     	movi	d28, #0000000000000000
     15c: 6f00e417     	movi	v23.2d, #0000000000000000
     160: 2d08cfe0     	stp	s0, s19, [sp, #0x44]
     164: 6f00e41d     	movi	v29.2d, #0000000000000000
     168: 6f00e41e     	movi	v30.2d, #0000000000000000
     16c: bd0043f3     	str	s19, [sp, #0x40]
     170: 6f00e41f     	movi	v31.2d, #0000000000000000
     174: 6f00e408     	movi	v8.2d, #0000000000000000
     178: 6f00e409     	movi	v9.2d, #0000000000000000
     17c: 6f00e40b     	movi	v11.2d, #0000000000000000
     180: 8b190b5c     	add	x28, x26, x25, lsl #2
     184: 2d027393     	stp	s19, s28, [x28, #0x10]
     188: bd4043f3     	ldr	s19, [sp, #0x40]
     18c: 8b090b9d     	add	x29, x28, x9, lsl #2
     190: 3d80038b     	str	q11, [x28]
     194: 8b0a0b9e     	add	x30, x28, x10, lsl #2
     198: 2d036f93     	stp	s19, s27, [x28, #0x18]
     19c: bd404bf3     	ldr	s19, [sp, #0x48]
     1a0: 3d8003a9     	str	q9, [x29]
     1a4: 2d0263b3     	stp	s19, s24, [x29, #0x10]
     1a8: 2d031ba7     	stp	s7, s6, [x29, #0x18]
     1ac: 8b0c0b9d     	add	x29, x28, x12, lsl #2
     1b0: 3d8003c8     	str	q8, [x30]
     1b4: 2d0217c4     	stp	s4, s5, [x30, #0x10]
     1b8: 2d030bc3     	stp	s3, s2, [x30, #0x18]
     1bc: 8b0b0b9e     	add	x30, x28, x11, lsl #2
     1c0: 2d0203a1     	stp	s1, s0, [x29, #0x10]
     1c4: 2d4403e1     	ldp	s1, s0, [sp, #0x20]
     1c8: 3d8003bf     	str	q31, [x29]
     1cc: 2d033baf     	stp	s15, s14, [x29, #0x18]
     1d0: 8b0d0b9d     	add	x29, x28, x13, lsl #2
     1d4: 2d0303c1     	stp	s1, s0, [x30, #0x18]
     1d8: 2d4503e1     	ldp	s1, s0, [sp, #0x28]
     1dc: 3d8003de     	str	q30, [x30]
     1e0: 2d0233cd     	stp	s13, s12, [x30, #0x10]
     1e4: 8b0e0b9e     	add	x30, x28, x14, lsl #2
     1e8: 8b0f0b9c     	add	x28, x28, x15, lsl #2
     1ec: 2d0203a1     	stp	s1, s0, [x29, #0x10]
     1f0: 2d4603e1     	ldp	s1, s0, [sp, #0x30]
     1f4: 3d8003bd     	str	q29, [x29]
     1f8: 2d0303a1     	stp	s1, s0, [x29, #0x18]
     1fc: 2d4703e1     	ldp	s1, s0, [sp, #0x38]
     200: 3d8003d7     	str	q23, [x30]
     204: 2d0203c1     	stp	s1, s0, [x30, #0x10]
     208: bd4047e1     	ldr	s1, [sp, #0x44]
     20c: bd404fe0     	ldr	s0, [sp, #0x4c]
     210: 2d0303c1     	stp	s1, s0, [x30, #0x18]
     214: bd00039a     	str	s26, [x28]
     218: 3c804390     	stur	q16, [x28, #0x4]
     21c: 2d02e794     	stp	s20, s25, [x28, #0x14]
     220: bd001f91     	str	s17, [x28, #0x1c]
     224: 91002339     	add	x25, x25, #0x8
     228: 9100837b     	add	x27, x27, #0x20
     22c: eb09033f     	cmp	x25, x9
     230: 54fff3ea     	b.ge	0xac <sgemm_full_blocked_8x8_restrict+0xac>
     234: eb11011f     	cmp	x8, x17
     238: 54ffff6a     	b.ge	0x224 <sgemm_full_blocked_8x8_restrict+0x224>
     23c: eb17033f     	cmp	x25, x23
     240: 54ffff2a     	b.ge	0x224 <sgemm_full_blocked_8x8_restrict+0x224>
     244: 7100045f     	cmp	w2, #0x1
     248: 54fff56b     	b.lt	0xf4 <sgemm_full_blocked_8x8_restrict+0xf4>
     24c: 6f00e410     	movi	v16.2d, #0000000000000000
     250: 2f00e413     	movi	d19, #0000000000000000
     254: aa1f03fc     	mov	x28, xzr
     258: 2f00e41c     	movi	d28, #0000000000000000
     25c: 2f00e400     	movi	d0, #0000000000000000
     260: aa1b03fd     	mov	x29, x27
     264: 2f00e41b     	movi	d27, #0000000000000000
     268: 2f00e418     	movi	d24, #0000000000000000
     26c: 2f00e407     	movi	d7, #0000000000000000
     270: 2f00e406     	movi	d6, #0000000000000000
     274: 2f00e411     	movi	d17, #0000000000000000
     278: 2f00e419     	movi	d25, #0000000000000000
     27c: 2f00e414     	movi	d20, #0000000000000000
     280: 2f00e41a     	movi	d26, #0000000000000000
     284: 2f00e402     	movi	d2, #0000000000000000
     288: 2d0803e0     	stp	s0, s0, [sp, #0x40]
     28c: 2f00e40c     	movi	d12, #0000000000000000
     290: 2f00e40d     	movi	d13, #0000000000000000
     294: 2d0703e0     	stp	s0, s0, [sp, #0x38]
     298: 2f00e40e     	movi	d14, #0000000000000000
     29c: 2f00e40f     	movi	d15, #0000000000000000
     2a0: 2d0603e0     	stp	s0, s0, [sp, #0x30]
     2a4: 2f00e401     	movi	d1, #0000000000000000
     2a8: 2f00e403     	movi	d3, #0000000000000000
     2ac: 2d090be0     	stp	s0, s2, [sp, #0x48]
     2b0: 2f00e405     	movi	d5, #0000000000000000
     2b4: 2f00e404     	movi	d4, #0000000000000000
     2b8: 2d0503e0     	stp	s0, s0, [sp, #0x28]
     2bc: 6f00e417     	movi	v23.2d, #0000000000000000
     2c0: 6f00e41d     	movi	v29.2d, #0000000000000000
     2c4: 2d0403e0     	stp	s0, s0, [sp, #0x20]
     2c8: 6f00e41e     	movi	v30.2d, #0000000000000000
     2cc: 6f00e41f     	movi	v31.2d, #0000000000000000
     2d0: 6f00e408     	movi	v8.2d, #0000000000000000
     2d4: 6f00e409     	movi	v9.2d, #0000000000000000
     2d8: 6f00e40b     	movi	v11.2d, #0000000000000000
     2dc: 3d8017f0     	str	q16, [sp, #0x50]
     2e0: 3cde83b0     	ldur	q16, [x29, #-0x18]
     2e4: 4ea91d2a     	mov	v10.16b, v9.16b
     2e8: 2d0353f1     	stp	s17, s20, [sp, #0x18]
     2ec: bc7c6874     	ldr	s20, [x3, x28]
     2f0: 4ea81d09     	mov	v9.16b, v8.16b
     2f4: 2d7f4bb1     	ldp	s17, s18, [x29, #-0x8]
     2f8: 4ebf1fe8     	mov	v8.16b, v31.16b
     2fc: 5fb01a93     	fmla	s19, s20, v16.s[3]
     300: 4ebe1fdf     	mov	v31.16b, v30.16b
     304: 4ebd1fbe     	mov	v30.16b, v29.16b
     308: bc7c6b16     	ldr	s22, [x24, x28]
     30c: 3cde43b5     	ldur	q21, [x29, #-0x1c]
     310: 1f11729c     	fmadd	s28, s20, s17, s28
     314: 1f1162d8     	fmadd	s24, s22, s17, s24
     318: 4f9412ab     	fmla	v11.4s, v21.4s, v20.s[0]
     31c: bd0013f3     	str	s19, [sp, #0x10]
     320: bd4003b3     	ldr	s19, [x29]
     324: 1f121ec7     	fmadd	s7, s22, s18, s7
     328: 1e20439d     	fmov	s29, s28
     32c: bd4043fc     	ldr	s28, [sp, #0x40]
     330: 1f136e9b     	fmadd	s27, s20, s19, s27
     334: bd0017f8     	str	s24, [sp, #0x14]
     338: bd4023f8     	ldr	s24, [sp, #0x20]
     33c: 1f131ac6     	fmadd	s6, s22, s19, s6
     340: 1f12729c     	fmadd	s28, s20, s18, s28
     344: bc7c68d4     	ldr	s20, [x6, x28]
     348: bd000ffb     	str	s27, [sp, #0xc]
     34c: bd404bfb     	ldr	s27, [sp, #0x48]
     350: 5fb01a84     	fmla	s4, s20, v16.s[3]
     354: 1f111685     	fmadd	s5, s20, s17, s5
     358: 1f120e83     	fmadd	s3, s20, s18, s3
     35c: bd0043fc     	str	s28, [sp, #0x40]
     360: 1e2043bc     	fmov	s28, s29
     364: 4ebe1fdd     	mov	v29.16b, v30.16b
     368: 4ebf1ffe     	mov	v30.16b, v31.16b
     36c: 4ea81d1f     	mov	v31.16b, v8.16b
     370: 4ea91d28     	mov	v8.16b, v9.16b
     374: 5fb01adb     	fmla	s27, s22, v16.s[3]
     378: 1f130a82     	fmadd	s2, s20, s19, s2
     37c: 4eaa1d49     	mov	v9.16b, v10.16b
     380: 4f9412a8     	fmla	v8.4s, v21.4s, v20.s[0]
     384: bc7c6ab4     	ldr	s20, [x21, x28]
     388: 4f9612a9     	fmla	v9.4s, v21.4s, v22.s[0]
     38c: bc7c6ad6     	ldr	s22, [x22, x28]
     390: bd004bfb     	str	s27, [sp, #0x48]
     394: 1f12629b     	fmadd	s27, s20, s18, s24
     398: bd4027f8     	ldr	s24, [sp, #0x24]
     39c: 4f9612bf     	fmla	v31.4s, v21.4s, v22.s[0]
     3a0: 5fb01ac1     	fmla	s1, s22, v16.s[3]
     3a4: 1f136298     	fmadd	s24, s20, s19, s24
     3a8: 1f1102c0     	fmadd	s0, s22, s17, s0
     3ac: 1f123ecf     	fmadd	s15, s22, s18, s15
     3b0: 1f133ace     	fmadd	s14, s22, s19, s14
     3b4: bc7c6a96     	ldr	s22, [x20, x28]
     3b8: 4f9412be     	fmla	v30.4s, v21.4s, v20.s[0]
     3bc: 5fb01a8d     	fmla	s13, s20, v16.s[3]
     3c0: 1f11328c     	fmadd	s12, s20, s17, s12
     3c4: bc7c6a74     	ldr	s20, [x19, x28]
     3c8: 4f9612bd     	fmla	v29.4s, v21.4s, v22.s[0]
     3cc: 2d0463fb     	stp	s27, s24, [sp, #0x20]
     3d0: bd402bf8     	ldr	s24, [sp, #0x28]
     3d4: 4f9412b7     	fmla	v23.4s, v21.4s, v20.s[0]
     3d8: bc5e43b5     	ldur	s21, [x29, #-0x1c]
     3dc: 8b0b03bd     	add	x29, x29, x11
     3e0: 5fb01ad8     	fmla	s24, s22, v16.s[3]
     3e4: bd002bf8     	str	s24, [sp, #0x28]
     3e8: bd402ff8     	ldr	s24, [sp, #0x2c]
     3ec: 1f1162db     	fmadd	s27, s22, s17, s24
     3f0: bd4033f8     	ldr	s24, [sp, #0x30]
     3f4: 1f1262d8     	fmadd	s24, s22, s18, s24
     3f8: 2d05e3fb     	stp	s27, s24, [sp, #0x2c]
     3fc: bd4037f8     	ldr	s24, [sp, #0x34]
     400: 1f1362db     	fmadd	s27, s22, s19, s24
     404: bd403bf8     	ldr	s24, [sp, #0x38]
     408: bc7c68f6     	ldr	s22, [x7, x28]
     40c: 9100139c     	add	x28, x28, #0x4
     410: 5fb01a98     	fmla	s24, s20, v16.s[3]
     414: 1f156ada     	fmadd	s26, s22, s21, s26
     418: eb1c025f     	cmp	x18, x28
     41c: 1f1266d9     	fmadd	s25, s22, s18, s25
     420: 2d06e3fb     	stp	s27, s24, [sp, #0x34]
     424: bd403ff8     	ldr	s24, [sp, #0x3c]
     428: bd404ffb     	ldr	s27, [sp, #0x4c]
     42c: 1f116298     	fmadd	s24, s20, s17, s24
     430: 1f136e9b     	fmadd	s27, s20, s19, s27
     434: bd003ff8     	str	s24, [sp, #0x3c]
     438: bd4047f8     	ldr	s24, [sp, #0x44]
     43c: bd004ffb     	str	s27, [sp, #0x4c]
     440: bd400ffb     	ldr	s27, [sp, #0xc]
     444: 1f126298     	fmadd	s24, s20, s18, s24
     448: bd401ff4     	ldr	s20, [sp, #0x1c]
     44c: 1f1152d4     	fmadd	s20, s22, s17, s20
     450: bd0047f8     	str	s24, [sp, #0x44]
     454: 4eb71ef8     	mov	v24.16b, v23.16b
     458: 1e2040f7     	fmov	s23, s7
     45c: 1e2040c7     	fmov	s7, s6
     460: 1e2040a6     	fmov	s6, s5
     464: 1e204085     	fmov	s5, s4
     468: 1e204064     	fmov	s4, s3
     46c: 1e204043     	fmov	s3, s2
     470: 1e204022     	fmov	s2, s1
     474: 1e204001     	fmov	s1, s0
     478: 1e2041e0     	fmov	s0, s15
     47c: 1e2041cf     	fmov	s15, s14
     480: 1e2041ee     	fmov	s14, s15
     484: 1e20400f     	fmov	s15, s0
     488: 1e204020     	fmov	s0, s1
     48c: 1e204041     	fmov	s1, s2
     490: 1e204062     	fmov	s2, s3
     494: 1e204083     	fmov	s3, s4
     498: 1e2040a4     	fmov	s4, s5
     49c: 1e2040c5     	fmov	s5, s6
     4a0: 1e2040e6     	fmov	s6, s7
     4a4: 1e2042e7     	fmov	s7, s23
     4a8: 4eb81f17     	mov	v23.16b, v24.16b
     4ac: 3dc017f8     	ldr	q24, [sp, #0x50]
     4b0: 4f961218     	fmla	v24.4s, v16.4s, v22.s[0]
     4b4: 3d8017f8     	str	q24, [sp, #0x50]
     4b8: 2d42c7f8     	ldp	s24, s17, [sp, #0x14]
     4bc: 3dc017f0     	ldr	q16, [sp, #0x50]
     4c0: 1f1346d1     	fmadd	s17, s22, s19, s17
     4c4: bd4013f3     	ldr	s19, [sp, #0x10]
     4c8: 54fff0a1     	b.ne	0x2dc <sgemm_full_blocked_8x8_restrict+0x2dc>
     4cc: 17ffff2d     	b	0x180 <sgemm_full_blocked_8x8_restrict+0x180>
     4d0: a94f4ff4     	ldp	x20, x19, [sp, #0xf0]
     4d4: a94e57f6     	ldp	x22, x21, [sp, #0xe0]
     4d8: a94d5ff8     	ldp	x24, x23, [sp, #0xd0]
     4dc: a94c67fa     	ldp	x26, x25, [sp, #0xc0]
     4e0: a94b6ffc     	ldp	x28, x27, [sp, #0xb0]
     4e4: a94a7bfd     	ldp	x29, x30, [sp, #0xa0]
     4e8: 6d4923e9     	ldp	d9, d8, [sp, #0x90]
     4ec: 6d482beb     	ldp	d11, d10, [sp, #0x80]
     4f0: 6d4733ed     	ldp	d13, d12, [sp, #0x70]
     4f4: 6d463bef     	ldp	d15, d14, [sp, #0x60]
     4f8: 910403ff     	add	sp, sp, #0x100
     4fc: d65f03c0     	ret
