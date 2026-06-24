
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
      24: d10343ff     	sub	sp, sp, #0xd0
      28: 1e204008     	fmov	s8, s0
      2c: 7100041f     	cmp	w0, #0x1
      30: 2a0103f0     	mov	w16, w1
      34: a90117e7     	stp	x7, x5, [sp, #0x10]
      38: f9002be3     	str	x3, [sp, #0x50]
      3c: f9003fe2     	str	x2, [sp, #0x78]
      40: 540004eb     	b.lt	0xdc <sgemm_full_blocked_goto+0xdc>
      44: f9402bed     	ldr	x13, [sp, #0x50]
      48: 937e7c8a     	sbfiz	x10, x4, #2, #32
      4c: aa1f03e8     	mov	x8, xzr
      50: 2a0003e9     	mov	w9, w0
      54: 927d6e0b     	and	x11, x16, #0x7ffffff8
      58: 910041ac     	add	x12, x13, #0x10
      5c: 14000006     	b	0x74 <sgemm_full_blocked_goto+0x74>
      60: 91000508     	add	x8, x8, #0x1
      64: 8b0a018c     	add	x12, x12, x10
      68: 8b0a01ad     	add	x13, x13, x10
      6c: eb09011f     	cmp	x8, x9
      70: 54000360     	b.eq	0xdc <sgemm_full_blocked_goto+0xdc>
      74: 7100043f     	cmp	w1, #0x1
      78: 54ffff4b     	b.lt	0x60 <sgemm_full_blocked_goto+0x60>
      7c: 7100203f     	cmp	w1, #0x8
      80: aa0b03ee     	mov	x14, x11
      84: aa0c03ef     	mov	x15, x12
      88: 54000062     	b.hs	0x94 <sgemm_full_blocked_goto+0x94>
      8c: aa1f03ef     	mov	x15, xzr
      90: 1400000b     	b	0xbc <sgemm_full_blocked_goto+0xbc>
      94: ad7f89e0     	ldp	q0, q2, [x15, #-0x10]
      98: f10021ce     	subs	x14, x14, #0x8
      9c: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
      a0: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
      a4: ad3f89e0     	stp	q0, q2, [x15, #-0x10]
      a8: 910081ef     	add	x15, x15, #0x20
      ac: 54ffff41     	b.ne	0x94 <sgemm_full_blocked_goto+0x94>
      b0: eb10017f     	cmp	x11, x16
      b4: aa0b03ef     	mov	x15, x11
      b8: 54fffd40     	b.eq	0x60 <sgemm_full_blocked_goto+0x60>
      bc: 8b0f09ae     	add	x14, x13, x15, lsl #2
      c0: cb0f020f     	sub	x15, x16, x15
      c4: bd4001c0     	ldr	s0, [x14]
      c8: f10005ef     	subs	x15, x15, #0x1
      cc: 1e210800     	fmul	s0, s0, s1
      d0: bc0045c0     	str	s0, [x14], #0x4
      d4: 54ffff81     	b.ne	0xc4 <sgemm_full_blocked_goto+0xc4>
      d8: 17ffffe2     	b	0x60 <sgemm_full_blocked_goto+0x60>
      dc: 7100043f     	cmp	w1, #0x1
      e0: 54001ceb     	b.lt	0x47c <sgemm_full_blocked_goto+0x47c>
      e4: f9403fe9     	ldr	x9, [sp, #0x78]
      e8: 914023fe     	add	x30, sp, #0x8, lsl #12  // =0x8000
      ec: b94063aa     	ldr	w10, [x29, #0x60]
      f0: 910323de     	add	x30, x30, #0xc8
      f4: 93407c1b     	sxtw	x27, w0
      f8: aa1f03e8     	mov	x8, xzr
      fc: 93407d2b     	sxtw	x11, w9
     100: f9400fe9     	ldr	x9, [sp, #0x18]
     104: f81f83aa     	stur	x10, [x29, #-0x8]
     108: 937e7cd9     	sbfiz	x25, x6, #2, #32
     10c: 937e7c96     	sbfiz	x22, x4, #2, #32
     110: a9069be0     	stp	x0, x6, [sp, #0x68]
     114: 91004129     	add	x9, x9, #0x10
     118: b9002fe1     	str	w1, [sp, #0x2c]
     11c: f90007e9     	str	x9, [sp, #0x8]
     120: 93787cc9     	sbfiz	x9, x6, #8, #32
     124: f90013f0     	str	x16, [sp, #0x20]
     128: f90063e9     	str	x9, [sp, #0xc0]
     12c: 910043c9     	add	x9, x30, #0x10
     130: f90053e9     	str	x9, [sp, #0xa0]
     134: 93407d49     	sxtw	x9, w10
     138: a905efeb     	stp	x11, x27, [sp, #0x58]
     13c: f9001fe9     	str	x9, [sp, #0x38]
     140: 910323e9     	add	x9, sp, #0xc8
     144: 91004129     	add	x9, x9, #0x10
     148: f9004fe9     	str	x9, [sp, #0x98]
     14c: 93787c89     	sbfiz	x9, x4, #8, #32
     150: f9005fe9     	str	x9, [sp, #0xb8]
     154: f9402be9     	ldr	x9, [sp, #0x50]
     158: 91004129     	add	x9, x9, #0x10
     15c: f90027e9     	str	x9, [sp, #0x48]
     160: 1400000c     	b	0x190 <sgemm_full_blocked_goto+0x190>
     164: f94027e8     	ldr	x8, [sp, #0x48]
     168: f94013f0     	ldr	x16, [sp, #0x20]
     16c: f9401be9     	ldr	x9, [sp, #0x30]
     170: b9402fe1     	ldr	w1, [sp, #0x2c]
     174: 9104010a     	add	x10, x8, #0x100
     178: f9402be8     	ldr	x8, [sp, #0x50]
     17c: eb10013f     	cmp	x9, x16
     180: 91040108     	add	x8, x8, #0x100
     184: a904a3ea     	stp	x10, x8, [sp, #0x48]
     188: aa0903e8     	mov	x8, x9
     18c: 54001782     	b.hs	0x47c <sgemm_full_blocked_goto+0x47c>
     190: 9101010a     	add	x10, x8, #0x40
     194: 4b080029     	sub	w9, w1, w8
     198: f9001bea     	str	x10, [sp, #0x30]
     19c: eb10015f     	cmp	x10, x16
     1a0: 5280080a     	mov	w10, #0x40              // =64
     1a4: 1a8a8138     	csel	w24, w9, w10, hi
     1a8: f9403fe9     	ldr	x9, [sp, #0x78]
     1ac: 7100053f     	cmp	w9, #0x1
     1b0: 54fffdab     	b.lt	0x164 <sgemm_full_blocked_goto+0x164>
     1b4: d37e7f0a     	ubfiz	x10, x24, #2, #32
     1b8: 93407f15     	sxtw	x21, w24
     1bc: aa1f03e9     	mov	x9, xzr
     1c0: 937e7f1a     	sbfiz	x26, x24, #2, #32
     1c4: f90057ea     	str	x10, [sp, #0xa8]
     1c8: f9400bea     	ldr	x10, [sp, #0x10]
     1cc: 927d6ebc     	and	x28, x21, #0x7ffffff8
     1d0: 8b080948     	add	x8, x10, x8, lsl #2
     1d4: f9400fea     	ldr	x10, [sp, #0x18]
     1d8: f90023e8     	str	x8, [sp, #0x40]
     1dc: f94007e8     	ldr	x8, [sp, #0x8]
     1e0: a908abe8     	stp	x8, x10, [sp, #0x88]
     1e4: 14000009     	b	0x208 <sgemm_full_blocked_goto+0x208>
     1e8: a94823e9     	ldp	x9, x8, [sp, #0x80]
     1ec: f9402feb     	ldr	x11, [sp, #0x58]
     1f0: 9108010a     	add	x10, x8, #0x200
     1f4: f9404be8     	ldr	x8, [sp, #0x90]
     1f8: eb0b013f     	cmp	x9, x11
     1fc: 91080108     	add	x8, x8, #0x200
     200: a908a3ea     	stp	x10, x8, [sp, #0x88]
     204: 54fffb0a     	b.ge	0x164 <sgemm_full_blocked_goto+0x164>
     208: f9403fe8     	ldr	x8, [sp, #0x78]
     20c: 9102012a     	add	x10, x9, #0x80
     210: f90043ea     	str	x10, [sp, #0x80]
     214: eb0b015f     	cmp	x10, x11
     218: 5280100a     	mov	w10, #0x80              // =128
     21c: 4b090108     	sub	w8, w8, w9
     220: 1a8ac117     	csel	w23, w8, w10, gt
     224: 710006ff     	cmp	w23, #0x1
     228: 5400032b     	b.lt	0x28c <sgemm_full_blocked_goto+0x28c>
     22c: f9401fe8     	ldr	x8, [sp, #0x38]
     230: 2a1f03fb     	mov	w27, wzr
     234: 2a1f03f4     	mov	w20, wzr
     238: aa1703f3     	mov	x19, x23
     23c: 9b087d28     	mul	x8, x9, x8
     240: f94023e9     	ldr	x9, [sp, #0x40]
     244: 8b080928     	add	x8, x9, x8, lsl #2
     248: f9005be8     	str	x8, [sp, #0xb0]
     24c: 14000006     	b	0x264 <sgemm_full_blocked_goto+0x264>
     250: f85f83a8     	ldur	x8, [x29, #-0x8]
     254: f1000673     	subs	x19, x19, #0x1
     258: 0b180294     	add	w20, w20, w24
     25c: 0b08037b     	add	w27, w27, w8
     260: 54000160     	b.eq	0x28c <sgemm_full_blocked_goto+0x28c>
     264: 7100071f     	cmp	w24, #0x1
     268: 54ffff4b     	b.lt	0x250 <sgemm_full_blocked_goto+0x250>
     26c: a94aa3e2     	ldp	x2, x8, [sp, #0xa8]
     270: 8b3bc901     	add	x1, x8, w27, sxtw #2
     274: 910323e8     	add	x8, sp, #0xc8
     278: 8b344900     	add	x0, x8, w20, uxtw #2
     27c: 94000000     	bl	0x27c <sgemm_full_blocked_goto+0x27c>
     280: 914023fe     	add	x30, sp, #0x8, lsl #12  // =0x8000
     284: 910323de     	add	x30, x30, #0xc8
     288: 17fffff2     	b	0x250 <sgemm_full_blocked_goto+0x250>
     28c: a9469be0     	ldp	x0, x6, [sp, #0x68]
     290: f94033fb     	ldr	x27, [sp, #0x60]
     294: 7100041f     	cmp	w0, #0x1
     298: 54fffa8b     	b.lt	0x1e8 <sgemm_full_blocked_goto+0x1e8>
     29c: a944a7ea     	ldp	x10, x9, [sp, #0x48]
     2a0: aa1f03ee     	mov	x14, xzr
     2a4: a948afec     	ldp	x12, x11, [sp, #0x88]
     2a8: 93407ee8     	sxtw	x8, w23
     2ac: 14000009     	b	0x2d0 <sgemm_full_blocked_goto+0x2d0>
     2b0: a94bbfee     	ldp	x14, x15, [sp, #0xb8]
     2b4: eb1b01bf     	cmp	x13, x27
     2b8: 8b0f018c     	add	x12, x12, x15
     2bc: 8b0f016b     	add	x11, x11, x15
     2c0: 8b0e014a     	add	x10, x10, x14
     2c4: 8b0e0129     	add	x9, x9, x14
     2c8: aa0d03ee     	mov	x14, x13
     2cc: 54fff8ea     	b.ge	0x1e8 <sgemm_full_blocked_goto+0x1e8>
     2d0: 710006ff     	cmp	w23, #0x1
     2d4: 910101cd     	add	x13, x14, #0x40
     2d8: 54fffecb     	b.lt	0x2b0 <sgemm_full_blocked_goto+0x2b0>
     2dc: 4b0e000e     	sub	w14, w0, w14
     2e0: eb1b01bf     	cmp	x13, x27
     2e4: 5280080f     	mov	w15, #0x40              // =64
     2e8: 1a8fc1ce     	csel	w14, w14, w15, gt
     2ec: 914023f1     	add	x17, sp, #0x8, lsl #12  // =0x8000
     2f0: f94053e3     	ldr	x3, [sp, #0xa0]
     2f4: 71001ddf     	cmp	w14, #0x7
     2f8: 93407dcf     	sxtw	x15, w14
     2fc: 937e7dd4     	sbfiz	x20, x14, #2, #32
     300: 7a4188c0     	ccmp	w6, #0x1, #0x0, hi
     304: aa1f03f0     	mov	x16, xzr
     308: 91032231     	add	x17, x17, #0xc8
     30c: 927d6dd2     	and	x18, x14, #0x7ffffff8
     310: 1a9f17e1     	cset	w1, eq
     314: aa0b03e2     	mov	x2, x11
     318: aa0c03e4     	mov	x4, x12
     31c: 14000008     	b	0x33c <sgemm_full_blocked_goto+0x33c>
     320: 91000610     	add	x16, x16, #0x1
     324: 91001084     	add	x4, x4, #0x4
     328: 8b140063     	add	x3, x3, x20
     32c: eb17021f     	cmp	x16, x23
     330: 8b140231     	add	x17, x17, x20
     334: 91001042     	add	x2, x2, #0x4
     338: 54000360     	b.eq	0x3a4 <sgemm_full_blocked_goto+0x3a4>
     33c: 710005ff     	cmp	w15, #0x1
     340: 54ffff0b     	b.lt	0x320 <sgemm_full_blocked_goto+0x320>
     344: aa1203e5     	mov	x5, x18
     348: aa0303f3     	mov	x19, x3
     34c: aa0403e7     	mov	x7, x4
     350: 34000161     	cbz	w1, 0x37c <sgemm_full_blocked_goto+0x37c>
     354: ad7f84e0     	ldp	q0, q1, [x7, #-0x10]
     358: f10020a5     	subs	x5, x5, #0x8
     35c: 910080e7     	add	x7, x7, #0x20
     360: ad3f8660     	stp	q0, q1, [x19, #-0x10]
     364: 91008273     	add	x19, x19, #0x20
     368: 54ffff61     	b.ne	0x354 <sgemm_full_blocked_goto+0x354>
     36c: eb0e025f     	cmp	x18, x14
     370: aa1203e7     	mov	x7, x18
     374: 54fffd60     	b.eq	0x320 <sgemm_full_blocked_goto+0x320>
     378: 14000002     	b	0x380 <sgemm_full_blocked_goto+0x380>
     37c: aa1f03e7     	mov	x7, xzr
     380: 9b070b25     	madd	x5, x25, x7, x2
     384: 8b070a33     	add	x19, x17, x7, lsl #2
     388: cb0701c7     	sub	x7, x14, x7
     38c: bd4000a0     	ldr	s0, [x5]
     390: f10004e7     	subs	x7, x7, #0x1
     394: 8b1900a5     	add	x5, x5, x25
     398: bc004660     	str	s0, [x19], #0x4
     39c: 54ffff81     	b.ne	0x38c <sgemm_full_blocked_goto+0x38c>
     3a0: 17ffffe0     	b	0x320 <sgemm_full_blocked_goto+0x320>
     3a4: f9404ff2     	ldr	x18, [sp, #0x98]
     3a8: aa1f03f0     	mov	x16, xzr
     3ac: 910323f1     	add	x17, sp, #0xc8
     3b0: 14000006     	b	0x3c8 <sgemm_full_blocked_goto+0x3c8>
     3b4: 91000610     	add	x16, x16, #0x1
     3b8: 8b1a0252     	add	x18, x18, x26
     3bc: 8b1a0231     	add	x17, x17, x26
     3c0: eb08021f     	cmp	x16, x8
     3c4: 54fff76a     	b.ge	0x2b0 <sgemm_full_blocked_goto+0x2b0>
     3c8: 710005df     	cmp	w14, #0x1
     3cc: 54ffff4b     	b.lt	0x3b4 <sgemm_full_blocked_goto+0x3b4>
     3d0: 9b0f7e01     	mul	x1, x16, x15
     3d4: aa1f03f3     	mov	x19, xzr
     3d8: aa0903e2     	mov	x2, x9
     3dc: aa0a03e3     	mov	x3, x10
     3e0: 8b010bc1     	add	x1, x30, x1, lsl #2
     3e4: 14000006     	b	0x3fc <sgemm_full_blocked_goto+0x3fc>
     3e8: 91000673     	add	x19, x19, #0x1
     3ec: 8b160063     	add	x3, x3, x22
     3f0: 8b160042     	add	x2, x2, x22
     3f4: eb0f027f     	cmp	x19, x15
     3f8: 54fffdea     	b.ge	0x3b4 <sgemm_full_blocked_goto+0x3b4>
     3fc: 7100071f     	cmp	w24, #0x1
     400: 54ffff4b     	b.lt	0x3e8 <sgemm_full_blocked_goto+0x3e8>
     404: bc737820     	ldr	s0, [x1, x19, lsl #2]
     408: 71001f1f     	cmp	w24, #0x7
     40c: 1e280800     	fmul	s0, s0, s8
     410: 54000068     	b.hi	0x41c <sgemm_full_blocked_goto+0x41c>
     414: aa1f03e4     	mov	x4, xzr
     418: 14000011     	b	0x45c <sgemm_full_blocked_goto+0x45c>
     41c: 4e040401     	dup	v1.4s, v0.s[0]
     420: aa1c03e4     	mov	x4, x28
     424: aa0303e5     	mov	x5, x3
     428: aa1203e7     	mov	x7, x18
     42c: ad7f94a2     	ldp	q2, q5, [x5, #-0x10]
     430: f1002084     	subs	x4, x4, #0x8
     434: ad7f90e3     	ldp	q3, q4, [x7, #-0x10]
     438: 910080e7     	add	x7, x7, #0x20
     43c: 4e21cc62     	fmla	v2.4s, v3.4s, v1.4s
     440: 4e21cc85     	fmla	v5.4s, v4.4s, v1.4s
     444: ad3f94a2     	stp	q2, q5, [x5, #-0x10]
     448: 910080a5     	add	x5, x5, #0x20
     44c: 54ffff01     	b.ne	0x42c <sgemm_full_blocked_goto+0x42c>
     450: eb15039f     	cmp	x28, x21
     454: aa1c03e4     	mov	x4, x28
     458: 54fffc80     	b.eq	0x3e8 <sgemm_full_blocked_goto+0x3e8>
     45c: bc647a21     	ldr	s1, [x17, x4, lsl #2]
     460: bc647842     	ldr	s2, [x2, x4, lsl #2]
     464: 1f010801     	fmadd	s1, s0, s1, s2
     468: bc247841     	str	s1, [x2, x4, lsl #2]
     46c: 91000484     	add	x4, x4, #0x1
     470: eb15009f     	cmp	x4, x21
     474: 54ffff4b     	b.lt	0x45c <sgemm_full_blocked_goto+0x45c>
     478: 17ffffdc     	b	0x3e8 <sgemm_full_blocked_goto+0x3e8>
     47c: 914043ff     	add	sp, sp, #0x10, lsl #12  // =0x10000
     480: 910343ff     	add	sp, sp, #0xd0
     484: a9464ff4     	ldp	x20, x19, [sp, #0x60]
     488: a94557f6     	ldp	x22, x21, [sp, #0x50]
     48c: a9445ff8     	ldp	x24, x23, [sp, #0x40]
     490: a94367fa     	ldp	x26, x25, [sp, #0x30]
     494: a9426ffc     	ldp	x28, x27, [sp, #0x20]
     498: a9417bfd     	ldp	x29, x30, [sp, #0x10]
     49c: fc4707e8     	ldr	d8, [sp], #0x70
     4a0: d65f03c0     	ret
