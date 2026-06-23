
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_restrict>:
       0: 7100041f     	cmp	w0, #0x1
       4: 540027eb     	b.lt	0x500 <sgemm_full_blocked_8x8_restrict+0x500>
       8: 7100043f     	cmp	w1, #0x1
       c: 540027ab     	b.lt	0x500 <sgemm_full_blocked_8x8_restrict+0x500>
      10: d10403ff     	sub	sp, sp, #0x100
      14: 6d063bef     	stp	d15, d14, [sp, #0x60]
      18: 6d0733ed     	stp	d13, d12, [sp, #0x70]
      1c: 6d082beb     	stp	d11, d10, [sp, #0x80]
      20: 6d0923e9     	stp	d9, d8, [sp, #0x90]
      24: a90a7bfd     	stp	x29, x30, [sp, #0xa0]
      28: a90b6ffc     	stp	x28, x27, [sp, #0xb0]
      2c: a90c67fa     	stp	x26, x25, [sp, #0xc0]
      30: a90d5ff8     	stp	x24, x23, [sp, #0xd0]
      34: a90e57f6     	stp	x22, x21, [sp, #0xe0]
      38: a90f4ff4     	stp	x20, x19, [sp, #0xf0]
      3c: 531f7846     	lsl	w6, w2, #1
      40: 531e7455     	lsl	w21, w2, #2
      44: 531d704c     	lsl	w12, w2, #3
      48: 93407c29     	sxtw	x9, w1
      4c: 937f7c2a     	sbfiz	x10, x1, #1, #32
      50: 2a0203f1     	mov	w17, w2
      54: 0b0200d6     	add	w22, w6, w2
      58: 937e7c2b     	sbfiz	x11, x1, #2, #32
      5c: 937d7c2f     	sbfiz	x15, x1, #3, #32
      60: 531f7ad3     	lsl	w19, w22, #1
      64: 0b0202b4     	add	w20, w21, w2
      68: 4b020187     	sub	w7, w12, w2
      6c: 8b09014c     	add	x12, x10, x9
      70: d37ef631     	lsl	x17, x17, #2
      74: 937b7c52     	sbfiz	x18, x2, #5, #32
      78: d37ff98e     	lsl	x14, x12, #1
      7c: 8b060861     	add	x1, x3, x6, lsl #2
      80: d37ef526     	lsl	x6, x9, #2
      84: 8b070867     	add	x7, x3, x7, lsl #2
      88: 8b130873     	add	x19, x3, x19, lsl #2
      8c: 8b140874     	add	x20, x3, x20, lsl #2
      90: 8b150875     	add	x21, x3, x21, lsl #2
      94: 8b160876     	add	x22, x3, x22, lsl #2
      98: aa1f03e8     	mov	x8, xzr
      9c: 8b09016d     	add	x13, x11, x9
      a0: cb0901ef     	sub	x15, x15, x9
      a4: 2a0003f0     	mov	w16, w0
      a8: d1001d37     	sub	x23, x9, #0x7
      ac: 8b110078     	add	x24, x3, x17
      b0: 91007084     	add	x4, x4, #0x1c
      b4: 1400000c     	b	0xe4 <sgemm_full_blocked_8x8_restrict+0xe4>
      b8: 91002108     	add	x8, x8, #0x8
      bc: 8b120063     	add	x3, x3, x18
      c0: 8b120318     	add	x24, x24, x18
      c4: 8b120021     	add	x1, x1, x18
      c8: 8b1200e7     	add	x7, x7, x18
      cc: 8b120273     	add	x19, x19, x18
      d0: eb10011f     	cmp	x8, x16
      d4: 8b120294     	add	x20, x20, x18
      d8: 8b1202b5     	add	x21, x21, x18
      dc: 8b1202d6     	add	x22, x22, x18
      e0: 54001fa2     	b.hs	0x4d4 <sgemm_full_blocked_8x8_restrict+0x4d4>
      e4: 4b080019     	sub	w25, w0, w8
      e8: 7100233f     	cmp	w25, #0x8
      ec: 54fffe6b     	b.lt	0xb8 <sgemm_full_blocked_8x8_restrict+0xb8>
      f0: 9b097d1a     	mul	x26, x8, x9
      f4: aa1f03f9     	mov	x25, xzr
      f8: aa0403fb     	mov	x27, x4
      fc: 8b1a08ba     	add	x26, x5, x26, lsl #2
     100: 14000051     	b	0x244 <sgemm_full_blocked_8x8_restrict+0x244>
     104: 2f00e400     	movi	d0, #0000000000000000
     108: 2f00e413     	movi	d19, #0000000000000000
     10c: 6f00e410     	movi	v16.2d, #0000000000000000
     110: 2f00e404     	movi	d4, #0000000000000000
     114: 2f00e405     	movi	d5, #0000000000000000
     118: 2f00e403     	movi	d3, #0000000000000000
     11c: 2f00e402     	movi	d2, #0000000000000000
     120: 2f00e401     	movi	d1, #0000000000000000
     124: 2f00e40f     	movi	d15, #0000000000000000
     128: 2f00e40e     	movi	d14, #0000000000000000
     12c: 2f00e40d     	movi	d13, #0000000000000000
     130: 2f00e40c     	movi	d12, #0000000000000000
     134: 2d0403e0     	stp	s0, s0, [sp, #0x20]
     138: 2f00e41a     	movi	d26, #0000000000000000
     13c: 2f00e414     	movi	d20, #0000000000000000
     140: 2d0503e0     	stp	s0, s0, [sp, #0x28]
     144: 2f00e419     	movi	d25, #0000000000000000
     148: 2f00e411     	movi	d17, #0000000000000000
     14c: 2d0603e0     	stp	s0, s0, [sp, #0x30]
     150: 2f00e406     	movi	d6, #0000000000000000
     154: 2f00e407     	movi	d7, #0000000000000000
     158: 2d0703e0     	stp	s0, s0, [sp, #0x38]
     15c: 2f00e418     	movi	d24, #0000000000000000
     160: 2f00e41b     	movi	d27, #0000000000000000
     164: bd004fe0     	str	s0, [sp, #0x4c]
     168: 2f00e41c     	movi	d28, #0000000000000000
     16c: 6f00e417     	movi	v23.2d, #0000000000000000
     170: 2d08cfe0     	stp	s0, s19, [sp, #0x44]
     174: 6f00e41d     	movi	v29.2d, #0000000000000000
     178: 6f00e41e     	movi	v30.2d, #0000000000000000
     17c: bd0043f3     	str	s19, [sp, #0x40]
     180: 6f00e41f     	movi	v31.2d, #0000000000000000
     184: 6f00e408     	movi	v8.2d, #0000000000000000
     188: 6f00e409     	movi	v9.2d, #0000000000000000
     18c: 6f00e40b     	movi	v11.2d, #0000000000000000
     190: 8b190b5c     	add	x28, x26, x25, lsl #2
     194: 2d027393     	stp	s19, s28, [x28, #0x10]
     198: bd4043f3     	ldr	s19, [sp, #0x40]
     19c: 8b090b9d     	add	x29, x28, x9, lsl #2
     1a0: 3d80038b     	str	q11, [x28]
     1a4: 8b0a0b9e     	add	x30, x28, x10, lsl #2
     1a8: 2d036f93     	stp	s19, s27, [x28, #0x18]
     1ac: bd404bf3     	ldr	s19, [sp, #0x48]
     1b0: 3d8003a9     	str	q9, [x29]
     1b4: 2d0263b3     	stp	s19, s24, [x29, #0x10]
     1b8: 2d031ba7     	stp	s7, s6, [x29, #0x18]
     1bc: 8b0c0b9d     	add	x29, x28, x12, lsl #2
     1c0: 3d8003c8     	str	q8, [x30]
     1c4: 2d0217c4     	stp	s4, s5, [x30, #0x10]
     1c8: 2d030bc3     	stp	s3, s2, [x30, #0x18]
     1cc: 8b0b0b9e     	add	x30, x28, x11, lsl #2
     1d0: 2d0203a1     	stp	s1, s0, [x29, #0x10]
     1d4: 2d4403e1     	ldp	s1, s0, [sp, #0x20]
     1d8: 3d8003bf     	str	q31, [x29]
     1dc: 2d033baf     	stp	s15, s14, [x29, #0x18]
     1e0: 8b0d0b9d     	add	x29, x28, x13, lsl #2
     1e4: 2d0303c1     	stp	s1, s0, [x30, #0x18]
     1e8: 2d4503e1     	ldp	s1, s0, [sp, #0x28]
     1ec: 3d8003de     	str	q30, [x30]
     1f0: 2d0233cd     	stp	s13, s12, [x30, #0x10]
     1f4: 8b0e0b9e     	add	x30, x28, x14, lsl #2
     1f8: 8b0f0b9c     	add	x28, x28, x15, lsl #2
     1fc: 2d0203a1     	stp	s1, s0, [x29, #0x10]
     200: 2d4603e1     	ldp	s1, s0, [sp, #0x30]
     204: 3d8003bd     	str	q29, [x29]
     208: 2d0303a1     	stp	s1, s0, [x29, #0x18]
     20c: 2d4703e1     	ldp	s1, s0, [sp, #0x38]
     210: 3d8003d7     	str	q23, [x30]
     214: 2d0203c1     	stp	s1, s0, [x30, #0x10]
     218: bd4047e1     	ldr	s1, [sp, #0x44]
     21c: bd404fe0     	ldr	s0, [sp, #0x4c]
     220: 2d0303c1     	stp	s1, s0, [x30, #0x18]
     224: bd00039a     	str	s26, [x28]
     228: 3c804390     	stur	q16, [x28, #0x4]
     22c: 2d02e794     	stp	s20, s25, [x28, #0x14]
     230: bd001f91     	str	s17, [x28, #0x1c]
     234: 91002339     	add	x25, x25, #0x8
     238: 9100837b     	add	x27, x27, #0x20
     23c: eb09033f     	cmp	x25, x9
     240: 54fff3ca     	b.ge	0xb8 <sgemm_full_blocked_8x8_restrict+0xb8>
     244: eb17033f     	cmp	x25, x23
     248: 54ffff6a     	b.ge	0x234 <sgemm_full_blocked_8x8_restrict+0x234>
     24c: 7100045f     	cmp	w2, #0x1
     250: 54fff5ab     	b.lt	0x104 <sgemm_full_blocked_8x8_restrict+0x104>
     254: 6f00e410     	movi	v16.2d, #0000000000000000
     258: 2f00e413     	movi	d19, #0000000000000000
     25c: aa1f03fc     	mov	x28, xzr
     260: 2f00e41c     	movi	d28, #0000000000000000
     264: 2f00e400     	movi	d0, #0000000000000000
     268: aa1b03fd     	mov	x29, x27
     26c: 2f00e41b     	movi	d27, #0000000000000000
     270: 2f00e418     	movi	d24, #0000000000000000
     274: 2f00e407     	movi	d7, #0000000000000000
     278: 2f00e406     	movi	d6, #0000000000000000
     27c: 2f00e411     	movi	d17, #0000000000000000
     280: 2f00e419     	movi	d25, #0000000000000000
     284: 2f00e414     	movi	d20, #0000000000000000
     288: 2f00e41a     	movi	d26, #0000000000000000
     28c: 2f00e402     	movi	d2, #0000000000000000
     290: 2d0803e0     	stp	s0, s0, [sp, #0x40]
     294: 2f00e40c     	movi	d12, #0000000000000000
     298: 2f00e40d     	movi	d13, #0000000000000000
     29c: 2d0703e0     	stp	s0, s0, [sp, #0x38]
     2a0: 2f00e40e     	movi	d14, #0000000000000000
     2a4: 2f00e40f     	movi	d15, #0000000000000000
     2a8: 2d0603e0     	stp	s0, s0, [sp, #0x30]
     2ac: 2f00e401     	movi	d1, #0000000000000000
     2b0: 2f00e403     	movi	d3, #0000000000000000
     2b4: 2d090be0     	stp	s0, s2, [sp, #0x48]
     2b8: 2f00e405     	movi	d5, #0000000000000000
     2bc: 2f00e404     	movi	d4, #0000000000000000
     2c0: 2d0503e0     	stp	s0, s0, [sp, #0x28]
     2c4: 6f00e417     	movi	v23.2d, #0000000000000000
     2c8: 6f00e41d     	movi	v29.2d, #0000000000000000
     2cc: 2d0403e0     	stp	s0, s0, [sp, #0x20]
     2d0: 6f00e41e     	movi	v30.2d, #0000000000000000
     2d4: 6f00e41f     	movi	v31.2d, #0000000000000000
     2d8: 6f00e408     	movi	v8.2d, #0000000000000000
     2dc: 6f00e409     	movi	v9.2d, #0000000000000000
     2e0: 6f00e40b     	movi	v11.2d, #0000000000000000
     2e4: 3d8017f0     	str	q16, [sp, #0x50]
     2e8: 3cde83b0     	ldur	q16, [x29, #-0x18]
     2ec: 4ea91d2a     	mov	v10.16b, v9.16b
     2f0: 2d0353f1     	stp	s17, s20, [sp, #0x18]
     2f4: bc7c6874     	ldr	s20, [x3, x28]
     2f8: 4ea81d09     	mov	v9.16b, v8.16b
     2fc: 2d7f4bb1     	ldp	s17, s18, [x29, #-0x8]
     300: 4ebf1fe8     	mov	v8.16b, v31.16b
     304: 5fb01a93     	fmla	s19, s20, v16.s[3]
     308: 4ebe1fdf     	mov	v31.16b, v30.16b
     30c: 4ebd1fbe     	mov	v30.16b, v29.16b
     310: bc7c6b16     	ldr	s22, [x24, x28]
     314: 3cde43b5     	ldur	q21, [x29, #-0x1c]
     318: 1f11729c     	fmadd	s28, s20, s17, s28
     31c: 1f1162d8     	fmadd	s24, s22, s17, s24
     320: 4f9412ab     	fmla	v11.4s, v21.4s, v20.s[0]
     324: 2d0263f3     	stp	s19, s24, [sp, #0x10]
     328: bd4003b3     	ldr	s19, [x29]
     32c: 1f121ec7     	fmadd	s7, s22, s18, s7
     330: 1e20439d     	fmov	s29, s28
     334: bd4043fc     	ldr	s28, [sp, #0x40]
     338: 1f136e9b     	fmadd	s27, s20, s19, s27
     33c: bd4023f8     	ldr	s24, [sp, #0x20]
     340: 1f131ac6     	fmadd	s6, s22, s19, s6
     344: 1f12729c     	fmadd	s28, s20, s18, s28
     348: bc7c6834     	ldr	s20, [x1, x28]
     34c: bd000ffb     	str	s27, [sp, #0xc]
     350: bd404bfb     	ldr	s27, [sp, #0x48]
     354: 5fb01a84     	fmla	s4, s20, v16.s[3]
     358: 1f111685     	fmadd	s5, s20, s17, s5
     35c: 1f120e83     	fmadd	s3, s20, s18, s3
     360: bd0043fc     	str	s28, [sp, #0x40]
     364: 1e2043bc     	fmov	s28, s29
     368: 4ebe1fdd     	mov	v29.16b, v30.16b
     36c: 4ebf1ffe     	mov	v30.16b, v31.16b
     370: 4ea81d1f     	mov	v31.16b, v8.16b
     374: 4ea91d28     	mov	v8.16b, v9.16b
     378: 5fb01adb     	fmla	s27, s22, v16.s[3]
     37c: 1f130a82     	fmadd	s2, s20, s19, s2
     380: 4eaa1d49     	mov	v9.16b, v10.16b
     384: 4f9412a8     	fmla	v8.4s, v21.4s, v20.s[0]
     388: bc7c6ab4     	ldr	s20, [x21, x28]
     38c: 4f9612a9     	fmla	v9.4s, v21.4s, v22.s[0]
     390: bc7c6ad6     	ldr	s22, [x22, x28]
     394: bd004bfb     	str	s27, [sp, #0x48]
     398: 1f12629b     	fmadd	s27, s20, s18, s24
     39c: bd4027f8     	ldr	s24, [sp, #0x24]
     3a0: 4f9612bf     	fmla	v31.4s, v21.4s, v22.s[0]
     3a4: 5fb01ac1     	fmla	s1, s22, v16.s[3]
     3a8: 1f136298     	fmadd	s24, s20, s19, s24
     3ac: 1f1102c0     	fmadd	s0, s22, s17, s0
     3b0: 1f123ecf     	fmadd	s15, s22, s18, s15
     3b4: 1f133ace     	fmadd	s14, s22, s19, s14
     3b8: bc7c6a96     	ldr	s22, [x20, x28]
     3bc: 4f9412be     	fmla	v30.4s, v21.4s, v20.s[0]
     3c0: 5fb01a8d     	fmla	s13, s20, v16.s[3]
     3c4: 1f11328c     	fmadd	s12, s20, s17, s12
     3c8: bc7c6a74     	ldr	s20, [x19, x28]
     3cc: 4f9612bd     	fmla	v29.4s, v21.4s, v22.s[0]
     3d0: 2d0463fb     	stp	s27, s24, [sp, #0x20]
     3d4: bd402bf8     	ldr	s24, [sp, #0x28]
     3d8: 4f9412b7     	fmla	v23.4s, v21.4s, v20.s[0]
     3dc: bc5e43b5     	ldur	s21, [x29, #-0x1c]
     3e0: 8b0603bd     	add	x29, x29, x6
     3e4: 5fb01ad8     	fmla	s24, s22, v16.s[3]
     3e8: bd002bf8     	str	s24, [sp, #0x28]
     3ec: bd402ff8     	ldr	s24, [sp, #0x2c]
     3f0: 1f1162db     	fmadd	s27, s22, s17, s24
     3f4: bd4033f8     	ldr	s24, [sp, #0x30]
     3f8: 1f1262d8     	fmadd	s24, s22, s18, s24
     3fc: 2d05e3fb     	stp	s27, s24, [sp, #0x2c]
     400: bd4037f8     	ldr	s24, [sp, #0x34]
     404: 1f1362db     	fmadd	s27, s22, s19, s24
     408: bd403bf8     	ldr	s24, [sp, #0x38]
     40c: bc7c68f6     	ldr	s22, [x7, x28]
     410: 9100139c     	add	x28, x28, #0x4
     414: 5fb01a98     	fmla	s24, s20, v16.s[3]
     418: 1f156ada     	fmadd	s26, s22, s21, s26
     41c: eb1c023f     	cmp	x17, x28
     420: 1f1266d9     	fmadd	s25, s22, s18, s25
     424: 2d06e3fb     	stp	s27, s24, [sp, #0x34]
     428: bd403ff8     	ldr	s24, [sp, #0x3c]
     42c: bd404ffb     	ldr	s27, [sp, #0x4c]
     430: 1f116298     	fmadd	s24, s20, s17, s24
     434: 1f136e9b     	fmadd	s27, s20, s19, s27
     438: bd003ff8     	str	s24, [sp, #0x3c]
     43c: bd4047f8     	ldr	s24, [sp, #0x44]
     440: bd004ffb     	str	s27, [sp, #0x4c]
     444: bd400ffb     	ldr	s27, [sp, #0xc]
     448: 1f126298     	fmadd	s24, s20, s18, s24
     44c: bd401ff4     	ldr	s20, [sp, #0x1c]
     450: 1f1152d4     	fmadd	s20, s22, s17, s20
     454: bd0047f8     	str	s24, [sp, #0x44]
     458: 4eb71ef8     	mov	v24.16b, v23.16b
     45c: 1e2040f7     	fmov	s23, s7
     460: 1e2040c7     	fmov	s7, s6
     464: 1e2040a6     	fmov	s6, s5
     468: 1e204085     	fmov	s5, s4
     46c: 1e204064     	fmov	s4, s3
     470: 1e204043     	fmov	s3, s2
     474: 1e204022     	fmov	s2, s1
     478: 1e204001     	fmov	s1, s0
     47c: 1e2041e0     	fmov	s0, s15
     480: 1e2041cf     	fmov	s15, s14
     484: 1e2041ee     	fmov	s14, s15
     488: 1e20400f     	fmov	s15, s0
     48c: 1e204020     	fmov	s0, s1
     490: 1e204041     	fmov	s1, s2
     494: 1e204062     	fmov	s2, s3
     498: 1e204083     	fmov	s3, s4
     49c: 1e2040a4     	fmov	s4, s5
     4a0: 1e2040c5     	fmov	s5, s6
     4a4: 1e2040e6     	fmov	s6, s7
     4a8: 1e2042e7     	fmov	s7, s23
     4ac: 4eb81f17     	mov	v23.16b, v24.16b
     4b0: 3dc017f8     	ldr	q24, [sp, #0x50]
     4b4: 4f961218     	fmla	v24.4s, v16.4s, v22.s[0]
     4b8: 3d8017f8     	str	q24, [sp, #0x50]
     4bc: 2d42c7f8     	ldp	s24, s17, [sp, #0x14]
     4c0: 3dc017f0     	ldr	q16, [sp, #0x50]
     4c4: 1f1346d1     	fmadd	s17, s22, s19, s17
     4c8: bd4013f3     	ldr	s19, [sp, #0x10]
     4cc: 54fff0c1     	b.ne	0x2e4 <sgemm_full_blocked_8x8_restrict+0x2e4>
     4d0: 17ffff30     	b	0x190 <sgemm_full_blocked_8x8_restrict+0x190>
     4d4: a94f4ff4     	ldp	x20, x19, [sp, #0xf0]
     4d8: a94e57f6     	ldp	x22, x21, [sp, #0xe0]
     4dc: a94d5ff8     	ldp	x24, x23, [sp, #0xd0]
     4e0: a94c67fa     	ldp	x26, x25, [sp, #0xc0]
     4e4: a94b6ffc     	ldp	x28, x27, [sp, #0xb0]
     4e8: a94a7bfd     	ldp	x29, x30, [sp, #0xa0]
     4ec: 6d4923e9     	ldp	d9, d8, [sp, #0x90]
     4f0: 6d482beb     	ldp	d11, d10, [sp, #0x80]
     4f4: 6d4733ed     	ldp	d13, d12, [sp, #0x70]
     4f8: 6d463bef     	ldp	d15, d14, [sp, #0x60]
     4fc: 910403ff     	add	sp, sp, #0x100
     500: d65f03c0     	ret
