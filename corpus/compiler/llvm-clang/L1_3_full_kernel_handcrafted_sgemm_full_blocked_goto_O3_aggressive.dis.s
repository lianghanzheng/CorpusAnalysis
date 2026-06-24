
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_goto>:
       0: fc190fe8     	str	d8, [sp, #-0x70]!
       4: a9017bfd     	stp	x29, x30, [sp, #0x10]
       8: a9026ffc     	stp	x28, x27, [sp, #0x20]
       c: a90367fa     	stp	x26, x25, [sp, #0x30]
      10: a9045ff8     	stp	x24, x23, [sp, #0x40]
      14: a90557f6     	stp	x22, x21, [sp, #0x50]
      18: a9064ff4     	stp	x20, x19, [sp, #0x60]
      1c: 910043fd     	add	x29, sp, #0x10
      20: d14043ff     	sub	sp, sp, #0x10, lsl #12  // =0x10000
      24: d102c3ff     	sub	sp, sp, #0xb0
      28: 1e204008     	fmov	s8, s0
      2c: 7100041f     	cmp	w0, #0x1
      30: f9000be5     	str	x5, [sp, #0x10]
      34: f90037e3     	str	x3, [sp, #0x68]
      38: b90077e2     	str	w2, [sp, #0x74]
      3c: 5400050b     	b.lt	0xdc <sgemm_full_blocked_goto+0xdc>
      40: 7100043f     	cmp	w1, #0x1
      44: 5400268b     	b.lt	0x514 <sgemm_full_blocked_goto+0x514>
      48: f94037ee     	ldr	x14, [sp, #0x68]
      4c: 2a0103ea     	mov	w10, w1
      50: 937e7c8b     	sbfiz	x11, x4, #2, #32
      54: aa1f03e8     	mov	x8, xzr
      58: 2a0003e9     	mov	w9, w0
      5c: 927d6d4c     	and	x12, x10, #0x7ffffff8
      60: 910041cd     	add	x13, x14, #0x10
      64: 14000006     	b	0x7c <sgemm_full_blocked_goto+0x7c>
      68: 91000508     	add	x8, x8, #0x1
      6c: 8b0b01ad     	add	x13, x13, x11
      70: 8b0b01ce     	add	x14, x14, x11
      74: eb09011f     	cmp	x8, x9
      78: 54000320     	b.eq	0xdc <sgemm_full_blocked_goto+0xdc>
      7c: 7100203f     	cmp	w1, #0x8
      80: 54000062     	b.hs	0x8c <sgemm_full_blocked_goto+0x8c>
      84: aa1f03f0     	mov	x16, xzr
      88: 1400000d     	b	0xbc <sgemm_full_blocked_goto+0xbc>
      8c: aa0d03ef     	mov	x15, x13
      90: 927d6d50     	and	x16, x10, #0x7ffffff8
      94: ad7f89e0     	ldp	q0, q2, [x15, #-0x10]
      98: f1002210     	subs	x16, x16, #0x8
      9c: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
      a0: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
      a4: ad3f89e0     	stp	q0, q2, [x15, #-0x10]
      a8: 910081ef     	add	x15, x15, #0x20
      ac: 54ffff41     	b.ne	0x94 <sgemm_full_blocked_goto+0x94>
      b0: eb0a019f     	cmp	x12, x10
      b4: 927d6d50     	and	x16, x10, #0x7ffffff8
      b8: 54fffd80     	b.eq	0x68 <sgemm_full_blocked_goto+0x68>
      bc: 8b1009cf     	add	x15, x14, x16, lsl #2
      c0: cb100150     	sub	x16, x10, x16
      c4: bd4001e0     	ldr	s0, [x15]
      c8: f1000610     	subs	x16, x16, #0x1
      cc: 1e200820     	fmul	s0, s1, s0
      d0: bc0045e0     	str	s0, [x15], #0x4
      d4: 54ffff81     	b.ne	0xc4 <sgemm_full_blocked_goto+0xc4>
      d8: 17ffffe4     	b	0x68 <sgemm_full_blocked_goto+0x68>
      dc: 7100043f     	cmp	w1, #0x1
      e0: 540021ab     	b.lt	0x514 <sgemm_full_blocked_goto+0x514>
      e4: b94077e8     	ldr	w8, [sp, #0x74]
      e8: 7100051f     	cmp	w8, #0x1
      ec: 5400214b     	b.lt	0x514 <sgemm_full_blocked_goto+0x514>
      f0: b94063a8     	ldr	w8, [x29, #0x60]
      f4: 7100001f     	cmp	w0, #0x0
      f8: b9001fe1     	str	w1, [sp, #0x1c]
      fc: 93407d09     	sxtw	x9, w8
     100: 937e7d08     	sbfiz	x8, x8, #2, #32
     104: f90053e8     	str	x8, [sp, #0xa0]
     108: 54001a4d     	b.le	0x450 <sgemm_full_blocked_goto+0x450>
     10c: 93407cc8     	sxtw	x8, w6
     110: b94077ea     	ldr	w10, [sp, #0x74]
     114: d377d929     	lsl	x9, x9, #9
     118: 914023f4     	add	x20, sp, #0x8, lsl #12  // =0x8000
     11c: 937e7c95     	sbfiz	x21, x4, #2, #32
     120: aa1f03eb     	mov	x11, xzr
     124: d378dd1e     	lsl	x30, x8, #8
     128: d37ef513     	lsl	x19, x8, #2
     12c: f94037e8     	ldr	x8, [sp, #0x68]
     130: 2a0003fc     	mov	w28, w0
     134: 2a0a03ea     	mov	w10, w10
     138: 2a0103ec     	mov	w12, w1
     13c: 91004108     	add	x8, x8, #0x10
     140: 9102a294     	add	x20, x20, #0xa8
     144: f9001fe9     	str	x9, [sp, #0x38]
     148: a905a3e6     	stp	x6, x8, [sp, #0x58]
     14c: 93787c88     	sbfiz	x8, x4, #8, #32
     150: f81f83a8     	stur	x8, [x29, #-0x8]
     154: 9102a3e8     	add	x8, sp, #0xa8
     158: 91004108     	add	x8, x8, #0x10
     15c: b90057e0     	str	w0, [sp, #0x54]
     160: f9004fe8     	str	x8, [sp, #0x98]
     164: a90473ea     	stp	x10, x28, [sp, #0x40]
     168: f90007ec     	str	x12, [sp, #0x8]
     16c: f9001bfe     	str	x30, [sp, #0x30]
     170: 1400000c     	b	0x1a0 <sgemm_full_blocked_goto+0x1a0>
     174: f94033e8     	ldr	x8, [sp, #0x60]
     178: a9421feb     	ldp	x11, x7, [sp, #0x20]
     17c: f94007ec     	ldr	x12, [sp, #0x8]
     180: b9401fe1     	ldr	w1, [sp, #0x1c]
     184: 91040109     	add	x9, x8, #0x100
     188: f94037e8     	ldr	x8, [sp, #0x68]
     18c: eb0c017f     	cmp	x11, x12
     190: 910400e7     	add	x7, x7, #0x100
     194: 91040108     	add	x8, x8, #0x100
     198: a90623e9     	stp	x9, x8, [sp, #0x60]
     19c: 54001bc2     	b.hs	0x514 <sgemm_full_blocked_goto+0x514>
     1a0: aa0b03e8     	mov	x8, x11
     1a4: 91010169     	add	x9, x11, #0x40
     1a8: aa1f03ed     	mov	x13, xzr
     1ac: 4b080028     	sub	w8, w1, w8
     1b0: a9021fe9     	stp	x9, x7, [sp, #0x20]
     1b4: eb0c013f     	cmp	x9, x12
     1b8: 52800809     	mov	w9, #0x40               // =64
     1bc: 1a898108     	csel	w8, w8, w9, hi
     1c0: 93407d18     	sxtw	x24, w8
     1c4: d37e7d1a     	ubfiz	x26, x8, #2, #32
     1c8: f9400be8     	ldr	x8, [sp, #0x10]
     1cc: 927d6f17     	and	x23, x24, #0x7ffffff8
     1d0: f9004be8     	str	x8, [sp, #0x90]
     1d4: 91004108     	add	x8, x8, #0x10
     1d8: a90823e7     	stp	x7, x8, [sp, #0x80]
     1dc: 1400000c     	b	0x20c <sgemm_full_blocked_goto+0x20c>
     1e0: a943abe8     	ldp	x8, x10, [sp, #0x38]
     1e4: a947a7ed     	ldp	x13, x9, [sp, #0x78]
     1e8: 8b080129     	add	x9, x9, x8
     1ec: f94047e8     	ldr	x8, [sp, #0x88]
     1f0: eb0a01bf     	cmp	x13, x10
     1f4: 91080108     	add	x8, x8, #0x200
     1f8: a90823e9     	stp	x9, x8, [sp, #0x80]
     1fc: f9404be8     	ldr	x8, [sp, #0x90]
     200: 91080108     	add	x8, x8, #0x200
     204: f9004be8     	str	x8, [sp, #0x90]
     208: 54fffb62     	b.hs	0x174 <sgemm_full_blocked_goto+0x174>
     20c: b94077e9     	ldr	w9, [sp, #0x74]
     210: aa0d03e8     	mov	x8, x13
     214: 910201ab     	add	x11, x13, #0x80
     218: eb0a017f     	cmp	x11, x10
     21c: f9003feb     	str	x11, [sp, #0x78]
     220: 4b080128     	sub	w8, w9, w8
     224: 52801009     	mov	w9, #0x80               // =128
     228: 1a898116     	csel	w22, w8, w9, hi
     22c: 7100071f     	cmp	w24, #0x1
     230: 540001cb     	b.lt	0x268 <sgemm_full_blocked_goto+0x268>
     234: 340001b6     	cbz	w22, 0x268 <sgemm_full_blocked_goto+0x268>
     238: f94043fc     	ldr	x28, [sp, #0x80]
     23c: 9102a3fb     	add	x27, sp, #0xa8
     240: aa1603f9     	mov	x25, x22
     244: aa1b03e0     	mov	x0, x27
     248: aa1c03e1     	mov	x1, x28
     24c: aa1a03e2     	mov	x2, x26
     250: 94000000     	bl	0x250 <sgemm_full_blocked_goto+0x250>
     254: f94053e8     	ldr	x8, [sp, #0xa0]
     258: f1000739     	subs	x25, x25, #0x1
     25c: 8b1a037b     	add	x27, x27, x26
     260: 8b08039c     	add	x28, x28, x8
     264: 54ffff01     	b.ne	0x244 <sgemm_full_blocked_goto+0x244>
     268: 710002df     	cmp	w22, #0x0
     26c: a94627eb     	ldp	x11, x9, [sp, #0x60]
     270: a948b3ed     	ldp	x13, x12, [sp, #0x88]
     274: 7a40cb04     	ccmp	w24, #0x0, #0x4, gt
     278: 93407ec8     	sxtw	x8, w22
     27c: f9402fe6     	ldr	x6, [sp, #0x58]
     280: b94057e0     	ldr	w0, [sp, #0x54]
     284: f94027fc     	ldr	x28, [sp, #0x48]
     288: f9401bfe     	ldr	x30, [sp, #0x30]
     28c: aa1f03ef     	mov	x15, xzr
     290: 1a9fd7ea     	cset	w10, gt
     294: 14000009     	b	0x2b8 <sgemm_full_blocked_goto+0x2b8>
     298: f85f83af     	ldur	x15, [x29, #-0x8]
     29c: 8b1e01ad     	add	x13, x13, x30
     2a0: 8b1e018c     	add	x12, x12, x30
     2a4: eb1c01df     	cmp	x14, x28
     2a8: 8b0f016b     	add	x11, x11, x15
     2ac: 8b0f0129     	add	x9, x9, x15
     2b0: aa0e03ef     	mov	x15, x14
     2b4: 54fff962     	b.hs	0x1e0 <sgemm_full_blocked_goto+0x1e0>
     2b8: 910101ee     	add	x14, x15, #0x40
     2bc: 4b0f000f     	sub	w15, w0, w15
     2c0: 52800810     	mov	w16, #0x40              // =64
     2c4: eb1c01df     	cmp	x14, x28
     2c8: 1a9081ef     	csel	w15, w15, w16, hi
     2cc: 340005a8     	cbz	w8, 0x380 <sgemm_full_blocked_goto+0x380>
     2d0: 3400058f     	cbz	w15, 0x380 <sgemm_full_blocked_goto+0x380>
     2d4: 71001dff     	cmp	w15, #0x7
     2d8: d37e7df2     	ubfiz	x18, x15, #2, #32
     2dc: 914023fb     	add	x27, sp, #0x8, lsl #12  // =0x8000
     2e0: 7a4188c0     	ccmp	w6, #0x1, #0x0, hi
     2e4: aa1f03f0     	mov	x16, xzr
     2e8: 927d6df1     	and	x17, x15, #0x7ffffff8
     2ec: 9102a37b     	add	x27, x27, #0xa8
     2f0: 1a9f17e1     	cset	w1, eq
     2f4: aa0c03e2     	mov	x2, x12
     2f8: aa0d03e3     	mov	x3, x13
     2fc: 91004284     	add	x4, x20, #0x10
     300: 14000008     	b	0x320 <sgemm_full_blocked_goto+0x320>
     304: 91000610     	add	x16, x16, #0x1
     308: 8b120084     	add	x4, x4, x18
     30c: 91001063     	add	x3, x3, #0x4
     310: eb16021f     	cmp	x16, x22
     314: 8b12037b     	add	x27, x27, x18
     318: 91001042     	add	x2, x2, #0x4
     31c: 54000320     	b.eq	0x380 <sgemm_full_blocked_goto+0x380>
     320: 340001c1     	cbz	w1, 0x358 <sgemm_full_blocked_goto+0x358>
     324: aa0303e5     	mov	x5, x3
     328: aa0403f9     	mov	x25, x4
     32c: 927d6de7     	and	x7, x15, #0x7ffffff8
     330: ad7f84a0     	ldp	q0, q1, [x5, #-0x10]
     334: f10020e7     	subs	x7, x7, #0x8
     338: 910080a5     	add	x5, x5, #0x20
     33c: ad3f8720     	stp	q0, q1, [x25, #-0x10]
     340: 91008339     	add	x25, x25, #0x20
     344: 54ffff61     	b.ne	0x330 <sgemm_full_blocked_goto+0x330>
     348: eb0f023f     	cmp	x17, x15
     34c: 927d6de7     	and	x7, x15, #0x7ffffff8
     350: 54fffda0     	b.eq	0x304 <sgemm_full_blocked_goto+0x304>
     354: 14000002     	b	0x35c <sgemm_full_blocked_goto+0x35c>
     358: aa1f03e7     	mov	x7, xzr
     35c: 9b070a65     	madd	x5, x19, x7, x2
     360: 8b070b79     	add	x25, x27, x7, lsl #2
     364: cb0701e7     	sub	x7, x15, x7
     368: bd4000a0     	ldr	s0, [x5]
     36c: f10004e7     	subs	x7, x7, #0x1
     370: 8b1300a5     	add	x5, x5, x19
     374: bc004720     	str	s0, [x25], #0x4
     378: 54ffff81     	b.ne	0x368 <sgemm_full_blocked_goto+0x368>
     37c: 17ffffe2     	b	0x304 <sgemm_full_blocked_goto+0x304>
     380: 710001ff     	cmp	w15, #0x0
     384: 1a8ad3f0     	csel	w16, wzr, w10, le
     388: 3607f890     	tbz	w16, #0x0, 0x298 <sgemm_full_blocked_goto+0x298>
     38c: f9404ff2     	ldr	x18, [sp, #0x98]
     390: aa1f03f0     	mov	x16, xzr
     394: 9102a3f1     	add	x17, sp, #0xa8
     398: 14000006     	b	0x3b0 <sgemm_full_blocked_goto+0x3b0>
     39c: 91000610     	add	x16, x16, #0x1
     3a0: 8b1a0252     	add	x18, x18, x26
     3a4: 8b1a0231     	add	x17, x17, x26
     3a8: eb08021f     	cmp	x16, x8
     3ac: 54fff76a     	b.ge	0x298 <sgemm_full_blocked_goto+0x298>
     3b0: 9b0f7e01     	mul	x1, x16, x15
     3b4: aa1f03f9     	mov	x25, xzr
     3b8: aa0903e2     	mov	x2, x9
     3bc: aa0b03e3     	mov	x3, x11
     3c0: 8b010a81     	add	x1, x20, x1, lsl #2
     3c4: 14000006     	b	0x3dc <sgemm_full_blocked_goto+0x3dc>
     3c8: 91000739     	add	x25, x25, #0x1
     3cc: 8b150063     	add	x3, x3, x21
     3d0: 8b150042     	add	x2, x2, x21
     3d4: eb0f033f     	cmp	x25, x15
     3d8: 54fffe22     	b.hs	0x39c <sgemm_full_blocked_goto+0x39c>
     3dc: bc797820     	ldr	s0, [x1, x25, lsl #2]
     3e0: 7100231f     	cmp	w24, #0x8
     3e4: 1e200900     	fmul	s0, s8, s0
     3e8: 54000062     	b.hs	0x3f4 <sgemm_full_blocked_goto+0x3f4>
     3ec: aa1f03e4     	mov	x4, xzr
     3f0: 14000010     	b	0x430 <sgemm_full_blocked_goto+0x430>
     3f4: aa1203e4     	mov	x4, x18
     3f8: aa0303e5     	mov	x5, x3
     3fc: 927d6f07     	and	x7, x24, #0x7ffffff8
     400: ad7f90a1     	ldp	q1, q4, [x5, #-0x10]
     404: f10020e7     	subs	x7, x7, #0x8
     408: ad7f8c82     	ldp	q2, q3, [x4, #-0x10]
     40c: 91008084     	add	x4, x4, #0x20
     410: 4f801041     	fmla	v1.4s, v2.4s, v0.s[0]
     414: 4f801064     	fmla	v4.4s, v3.4s, v0.s[0]
     418: ad3f90a1     	stp	q1, q4, [x5, #-0x10]
     41c: 910080a5     	add	x5, x5, #0x20
     420: 54ffff01     	b.ne	0x400 <sgemm_full_blocked_goto+0x400>
     424: eb1802ff     	cmp	x23, x24
     428: 927d6f04     	and	x4, x24, #0x7ffffff8
     42c: 54fffce0     	b.eq	0x3c8 <sgemm_full_blocked_goto+0x3c8>
     430: bc647a21     	ldr	s1, [x17, x4, lsl #2]
     434: bc647842     	ldr	s2, [x2, x4, lsl #2]
     438: 1f010801     	fmadd	s1, s0, s1, s2
     43c: bc247841     	str	s1, [x2, x4, lsl #2]
     440: 91000484     	add	x4, x4, #0x1
     444: eb18009f     	cmp	x4, x24
     448: 54ffff4b     	b.lt	0x430 <sgemm_full_blocked_goto+0x430>
     44c: 17ffffdf     	b	0x3c8 <sgemm_full_blocked_goto+0x3c8>
     450: b94077ea     	ldr	w10, [sp, #0x74]
     454: d377d934     	lsl	x20, x9, #9
     458: aa1f03e8     	mov	x8, xzr
     45c: 2a0103e9     	mov	w9, w1
     460: 5280101a     	mov	w26, #0x80              // =128
     464: 2a0a03f3     	mov	w19, w10
     468: f81f83a9     	stur	x9, [x29, #-0x8]
     46c: 14000008     	b	0x48c <sgemm_full_blocked_goto+0x48c>
     470: f85f83a9     	ldur	x9, [x29, #-0x8]
     474: f94017e7     	ldr	x7, [sp, #0x28]
     478: aa1b03e8     	mov	x8, x27
     47c: b9401fe1     	ldr	w1, [sp, #0x1c]
     480: eb09037f     	cmp	x27, x9
     484: 910400e7     	add	x7, x7, #0x100
     488: 54000462     	b.hs	0x514 <sgemm_full_blocked_goto+0x514>
     48c: 9101011b     	add	x27, x8, #0x40
     490: 4b080028     	sub	w8, w1, w8
     494: f90017e7     	str	x7, [sp, #0x28]
     498: eb09037f     	cmp	x27, x9
     49c: 52800809     	mov	w9, #0x40               // =64
     4a0: 1a898109     	csel	w9, w8, w9, hi
     4a4: 7100053f     	cmp	w9, #0x1
     4a8: 54fffe4b     	b.lt	0x470 <sgemm_full_blocked_goto+0x470>
     4ac: d37e7d36     	ubfiz	x22, x9, #2, #32
     4b0: f94017fc     	ldr	x28, [sp, #0x28]
     4b4: aa1f03e8     	mov	x8, xzr
     4b8: 14000005     	b	0x4cc <sgemm_full_blocked_goto+0x4cc>
     4bc: eb13033f     	cmp	x25, x19
     4c0: 8b14039c     	add	x28, x28, x20
     4c4: aa1903e8     	mov	x8, x25
     4c8: 54fffd42     	b.hs	0x470 <sgemm_full_blocked_goto+0x470>
     4cc: b94077e9     	ldr	w9, [sp, #0x74]
     4d0: 91020119     	add	x25, x8, #0x80
     4d4: eb13033f     	cmp	x25, x19
     4d8: 4b080128     	sub	w8, w9, w8
     4dc: 1a9a8115     	csel	w21, w8, w26, hi
     4e0: 34fffef5     	cbz	w21, 0x4bc <sgemm_full_blocked_goto+0x4bc>
     4e4: 9102a3f7     	add	x23, sp, #0xa8
     4e8: aa1c03f8     	mov	x24, x28
     4ec: aa1703e0     	mov	x0, x23
     4f0: aa1803e1     	mov	x1, x24
     4f4: aa1603e2     	mov	x2, x22
     4f8: 94000000     	bl	0x4f8 <sgemm_full_blocked_goto+0x4f8>
     4fc: f94053e8     	ldr	x8, [sp, #0xa0]
     500: f10006b5     	subs	x21, x21, #0x1
     504: 8b1602f7     	add	x23, x23, x22
     508: 8b080318     	add	x24, x24, x8
     50c: 54ffff01     	b.ne	0x4ec <sgemm_full_blocked_goto+0x4ec>
     510: 17ffffeb     	b	0x4bc <sgemm_full_blocked_goto+0x4bc>
     514: 914043ff     	add	sp, sp, #0x10, lsl #12  // =0x10000
     518: 9102c3ff     	add	sp, sp, #0xb0
     51c: a9464ff4     	ldp	x20, x19, [sp, #0x60]
     520: a94557f6     	ldp	x22, x21, [sp, #0x50]
     524: a9445ff8     	ldp	x24, x23, [sp, #0x40]
     528: a94367fa     	ldp	x26, x25, [sp, #0x30]
     52c: a9426ffc     	ldp	x28, x27, [sp, #0x20]
     530: a9417bfd     	ldp	x29, x30, [sp, #0x10]
     534: fc4707e8     	ldr	d8, [sp], #0x70
     538: d65f03c0     	ret
