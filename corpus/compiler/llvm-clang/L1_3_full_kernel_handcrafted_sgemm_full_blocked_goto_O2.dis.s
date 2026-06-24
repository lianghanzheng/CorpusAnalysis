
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
      24: a9b51fe5     	stp	x5, x7, [sp, #-0xb0]!
      28: 1e204008     	fmov	s8, s0
      2c: 7100041f     	cmp	w0, #0x1
      30: 2a0103f0     	mov	w16, w1
      34: f90023e3     	str	x3, [sp, #0x40]
      38: f90037e2     	str	x2, [sp, #0x68]
      3c: 540004eb     	b.lt	0xd8 <sgemm_full_blocked_goto+0xd8>
      40: f94023ed     	ldr	x13, [sp, #0x40]
      44: 937e7c8a     	sbfiz	x10, x4, #2, #32
      48: aa1f03e8     	mov	x8, xzr
      4c: 2a0003e9     	mov	w9, w0
      50: 927d6e0b     	and	x11, x16, #0x7ffffff8
      54: 910041ac     	add	x12, x13, #0x10
      58: 14000006     	b	0x70 <sgemm_full_blocked_goto+0x70>
      5c: 91000508     	add	x8, x8, #0x1
      60: 8b0a018c     	add	x12, x12, x10
      64: 8b0a01ad     	add	x13, x13, x10
      68: eb09011f     	cmp	x8, x9
      6c: 54000360     	b.eq	0xd8 <sgemm_full_blocked_goto+0xd8>
      70: 7100043f     	cmp	w1, #0x1
      74: 54ffff4b     	b.lt	0x5c <sgemm_full_blocked_goto+0x5c>
      78: 7100203f     	cmp	w1, #0x8
      7c: 54000062     	b.hs	0x88 <sgemm_full_blocked_goto+0x88>
      80: aa1f03ef     	mov	x15, xzr
      84: 1400000d     	b	0xb8 <sgemm_full_blocked_goto+0xb8>
      88: aa0c03ee     	mov	x14, x12
      8c: 927d6e0f     	and	x15, x16, #0x7ffffff8
      90: ad7f89c0     	ldp	q0, q2, [x14, #-0x10]
      94: f10021ef     	subs	x15, x15, #0x8
      98: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
      9c: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
      a0: ad3f89c0     	stp	q0, q2, [x14, #-0x10]
      a4: 910081ce     	add	x14, x14, #0x20
      a8: 54ffff41     	b.ne	0x90 <sgemm_full_blocked_goto+0x90>
      ac: eb10017f     	cmp	x11, x16
      b0: 927d6e0f     	and	x15, x16, #0x7ffffff8
      b4: 54fffd40     	b.eq	0x5c <sgemm_full_blocked_goto+0x5c>
      b8: 8b0f09ae     	add	x14, x13, x15, lsl #2
      bc: cb0f020f     	sub	x15, x16, x15
      c0: bd4001c0     	ldr	s0, [x14]
      c4: f10005ef     	subs	x15, x15, #0x1
      c8: 1e200820     	fmul	s0, s1, s0
      cc: bc0045c0     	str	s0, [x14], #0x4
      d0: 54ffff81     	b.ne	0xc0 <sgemm_full_blocked_goto+0xc0>
      d4: 17ffffe2     	b	0x5c <sgemm_full_blocked_goto+0x5c>
      d8: 7100043f     	cmp	w1, #0x1
      dc: 54001c0b     	b.lt	0x45c <sgemm_full_blocked_goto+0x45c>
      e0: f94037e9     	ldr	x9, [sp, #0x68]
      e4: b94063aa     	ldr	w10, [x29, #0x60]
      e8: 93407c19     	sxtw	x25, w0
      ec: aa1f03e8     	mov	x8, xzr
      f0: 937e7cd8     	sbfiz	x24, x6, #2, #32
      f4: 937e7c95     	sbfiz	x21, x4, #2, #32
      f8: 93407d2b     	sxtw	x11, w9
      fc: 93787cc9     	sbfiz	x9, x6, #8, #32
     100: f81f83aa     	stur	x10, [x29, #-0x8]
     104: a9059be0     	stp	x0, x6, [sp, #0x58]
     108: f90053e9     	str	x9, [sp, #0xa0]
     10c: 93407d49     	sxtw	x9, w10
     110: b9001fe1     	str	w1, [sp, #0x1c]
     114: f90017e9     	str	x9, [sp, #0x28]
     118: f94023e9     	ldr	x9, [sp, #0x40]
     11c: f9000bf0     	str	x16, [sp, #0x10]
     120: 91004129     	add	x9, x9, #0x10
     124: a904e7eb     	stp	x11, x25, [sp, #0x48]
     128: f9001fe9     	str	x9, [sp, #0x38]
     12c: 93787c89     	sbfiz	x9, x4, #8, #32
     130: f9004fe9     	str	x9, [sp, #0x98]
     134: 1400000c     	b	0x164 <sgemm_full_blocked_goto+0x164>
     138: f9401fe8     	ldr	x8, [sp, #0x38]
     13c: f9400bf0     	ldr	x16, [sp, #0x10]
     140: f94013e9     	ldr	x9, [sp, #0x20]
     144: b9401fe1     	ldr	w1, [sp, #0x1c]
     148: 9104010a     	add	x10, x8, #0x100
     14c: f94023e8     	ldr	x8, [sp, #0x40]
     150: eb10013f     	cmp	x9, x16
     154: 91040108     	add	x8, x8, #0x100
     158: a903a3ea     	stp	x10, x8, [sp, #0x38]
     15c: aa0903e8     	mov	x8, x9
     160: 540017e2     	b.hs	0x45c <sgemm_full_blocked_goto+0x45c>
     164: 9101010c     	add	x12, x8, #0x40
     168: 9101010a     	add	x10, x8, #0x40
     16c: 4b080029     	sub	w9, w1, w8
     170: f90013ea     	str	x10, [sp, #0x20]
     174: eb10019f     	cmp	x12, x16
     178: 5280080a     	mov	w10, #0x40              // =64
     17c: 1a8a8134     	csel	w20, w9, w10, hi
     180: f94037e9     	ldr	x9, [sp, #0x68]
     184: 7100053f     	cmp	w9, #0x1
     188: 54fffd8b     	b.lt	0x138 <sgemm_full_blocked_goto+0x138>
     18c: d37e7e8a     	ubfiz	x10, x20, #2, #32
     190: 93407e9a     	sxtw	x26, w20
     194: aa1f03e9     	mov	x9, xzr
     198: 937e7e96     	sbfiz	x22, x20, #2, #32
     19c: f90047ea     	str	x10, [sp, #0x88]
     1a0: f94007ea     	ldr	x10, [sp, #0x8]
     1a4: 927d6f5c     	and	x28, x26, #0x7ffffff8
     1a8: 8b080948     	add	x8, x10, x8, lsl #2
     1ac: f9001be8     	str	x8, [sp, #0x30]
     1b0: f94003e8     	ldr	x8, [sp]
     1b4: f90043e8     	str	x8, [sp, #0x80]
     1b8: 91004108     	add	x8, x8, #0x10
     1bc: f9003fe8     	str	x8, [sp, #0x78]
     1c0: 14000009     	b	0x1e4 <sgemm_full_blocked_goto+0x1e4>
     1c4: a94723e9     	ldp	x9, x8, [sp, #0x70]
     1c8: f94027eb     	ldr	x11, [sp, #0x48]
     1cc: 9108010a     	add	x10, x8, #0x200
     1d0: f94043e8     	ldr	x8, [sp, #0x80]
     1d4: eb0b013f     	cmp	x9, x11
     1d8: 91080108     	add	x8, x8, #0x200
     1dc: a907a3ea     	stp	x10, x8, [sp, #0x78]
     1e0: 54fffaca     	b.ge	0x138 <sgemm_full_blocked_goto+0x138>
     1e4: f94037e8     	ldr	x8, [sp, #0x68]
     1e8: 9102012c     	add	x12, x9, #0x80
     1ec: 9102012a     	add	x10, x9, #0x80
     1f0: f9003bea     	str	x10, [sp, #0x70]
     1f4: eb0b019f     	cmp	x12, x11
     1f8: 5280100a     	mov	w10, #0x80              // =128
     1fc: 4b090108     	sub	w8, w8, w9
     200: 1a8ac117     	csel	w23, w8, w10, gt
     204: 340002f7     	cbz	w23, 0x260 <sgemm_full_blocked_goto+0x260>
     208: f94017e8     	ldr	x8, [sp, #0x28]
     20c: 2a1f03fb     	mov	w27, wzr
     210: 2a1f03f9     	mov	w25, wzr
     214: aa1703f3     	mov	x19, x23
     218: 9b087d28     	mul	x8, x9, x8
     21c: f9401be9     	ldr	x9, [sp, #0x30]
     220: 8b080928     	add	x8, x9, x8, lsl #2
     224: f9004be8     	str	x8, [sp, #0x90]
     228: 14000006     	b	0x240 <sgemm_full_blocked_goto+0x240>
     22c: f85f83a8     	ldur	x8, [x29, #-0x8]
     230: f1000673     	subs	x19, x19, #0x1
     234: 0b140339     	add	w25, w25, w20
     238: 0b08037b     	add	w27, w27, w8
     23c: 54000120     	b.eq	0x260 <sgemm_full_blocked_goto+0x260>
     240: 7100069f     	cmp	w20, #0x1
     244: 54ffff4b     	b.lt	0x22c <sgemm_full_blocked_goto+0x22c>
     248: a948a3e2     	ldp	x2, x8, [sp, #0x88]
     24c: 8b3bc901     	add	x1, x8, w27, sxtw #2
     250: 9102a3e8     	add	x8, sp, #0xa8
     254: 8b394900     	add	x0, x8, w25, uxtw #2
     258: 94000000     	bl	0x258 <sgemm_full_blocked_goto+0x258>
     25c: 17fffff4     	b	0x22c <sgemm_full_blocked_goto+0x22c>
     260: a9459be0     	ldp	x0, x6, [sp, #0x58]
     264: 914023fb     	add	x27, sp, #0x8, lsl #12  // =0x8000
     268: f9402bf9     	ldr	x25, [sp, #0x50]
     26c: 9102a37b     	add	x27, x27, #0xa8
     270: 7100041f     	cmp	w0, #0x1
     274: 54fffa8b     	b.lt	0x1c4 <sgemm_full_blocked_goto+0x1c4>
     278: a943abeb     	ldp	x11, x10, [sp, #0x38]
     27c: aa1f03e9     	mov	x9, xzr
     280: a947b3ed     	ldp	x13, x12, [sp, #0x78]
     284: 93407ee8     	sxtw	x8, w23
     288: 14000008     	b	0x2a8 <sgemm_full_blocked_goto+0x2a8>
     28c: a949bfee     	ldp	x14, x15, [sp, #0x98]
     290: eb19013f     	cmp	x9, x25
     294: 8b0f01ad     	add	x13, x13, x15
     298: 8b0f018c     	add	x12, x12, x15
     29c: 8b0e016b     	add	x11, x11, x14
     2a0: 8b0e014a     	add	x10, x10, x14
     2a4: 54fff90a     	b.ge	0x1c4 <sgemm_full_blocked_goto+0x1c4>
     2a8: aa0903ee     	mov	x14, x9
     2ac: 91010129     	add	x9, x9, #0x40
     2b0: 5280080f     	mov	w15, #0x40              // =64
     2b4: 4b0e000e     	sub	w14, w0, w14
     2b8: eb19013f     	cmp	x9, x25
     2bc: 1a8fc1ce     	csel	w14, w14, w15, gt
     2c0: 34fffe77     	cbz	w23, 0x28c <sgemm_full_blocked_goto+0x28c>
     2c4: 71001ddf     	cmp	w14, #0x7
     2c8: 937e7dd1     	sbfiz	x17, x14, #2, #32
     2cc: 914023f2     	add	x18, sp, #0x8, lsl #12  // =0x8000
     2d0: 7a4188c0     	ccmp	w6, #0x1, #0x0, hi
     2d4: aa1f03ef     	mov	x15, xzr
     2d8: 927d6dd0     	and	x16, x14, #0x7ffffff8
     2dc: 9102a252     	add	x18, x18, #0xa8
     2e0: 1a9f17f3     	cset	w19, eq
     2e4: aa0c03e1     	mov	x1, x12
     2e8: aa0d03e2     	mov	x2, x13
     2ec: 91004363     	add	x3, x27, #0x10
     2f0: 14000008     	b	0x310 <sgemm_full_blocked_goto+0x310>
     2f4: 910005ef     	add	x15, x15, #0x1
     2f8: 8b110063     	add	x3, x3, x17
     2fc: 91001042     	add	x2, x2, #0x4
     300: eb1701ff     	cmp	x15, x23
     304: 8b110252     	add	x18, x18, x17
     308: 91001021     	add	x1, x1, #0x4
     30c: 54000360     	b.eq	0x378 <sgemm_full_blocked_goto+0x378>
     310: 710005df     	cmp	w14, #0x1
     314: 54ffff0b     	b.lt	0x2f4 <sgemm_full_blocked_goto+0x2f4>
     318: 340001d3     	cbz	w19, 0x350 <sgemm_full_blocked_goto+0x350>
     31c: aa0203e4     	mov	x4, x2
     320: aa0303e5     	mov	x5, x3
     324: 927d6dc7     	and	x7, x14, #0x7ffffff8
     328: ad7f8480     	ldp	q0, q1, [x4, #-0x10]
     32c: f10020e7     	subs	x7, x7, #0x8
     330: 91008084     	add	x4, x4, #0x20
     334: ad3f84a0     	stp	q0, q1, [x5, #-0x10]
     338: 910080a5     	add	x5, x5, #0x20
     33c: 54ffff61     	b.ne	0x328 <sgemm_full_blocked_goto+0x328>
     340: eb0e021f     	cmp	x16, x14
     344: 927d6dc7     	and	x7, x14, #0x7ffffff8
     348: 54fffd60     	b.eq	0x2f4 <sgemm_full_blocked_goto+0x2f4>
     34c: 14000002     	b	0x354 <sgemm_full_blocked_goto+0x354>
     350: aa1f03e7     	mov	x7, xzr
     354: 9b070704     	madd	x4, x24, x7, x1
     358: 8b070a45     	add	x5, x18, x7, lsl #2
     35c: cb0701c7     	sub	x7, x14, x7
     360: bd400080     	ldr	s0, [x4]
     364: f10004e7     	subs	x7, x7, #0x1
     368: 8b180084     	add	x4, x4, x24
     36c: bc0044a0     	str	s0, [x5], #0x4
     370: 54ffff81     	b.ne	0x360 <sgemm_full_blocked_goto+0x360>
     374: 17ffffe0     	b	0x2f4 <sgemm_full_blocked_goto+0x2f4>
     378: 710006ff     	cmp	w23, #0x1
     37c: 54fff88b     	b.lt	0x28c <sgemm_full_blocked_goto+0x28c>
     380: 93407dd0     	sxtw	x16, w14
     384: 9102a3f2     	add	x18, sp, #0xa8
     388: aa1f03ef     	mov	x15, xzr
     38c: 9102a3f1     	add	x17, sp, #0xa8
     390: 91004252     	add	x18, x18, #0x10
     394: 14000006     	b	0x3ac <sgemm_full_blocked_goto+0x3ac>
     398: 910005ef     	add	x15, x15, #0x1
     39c: 8b160252     	add	x18, x18, x22
     3a0: 8b160231     	add	x17, x17, x22
     3a4: eb0801ff     	cmp	x15, x8
     3a8: 54fff72a     	b.ge	0x28c <sgemm_full_blocked_goto+0x28c>
     3ac: 710005df     	cmp	w14, #0x1
     3b0: 54ffff4b     	b.lt	0x398 <sgemm_full_blocked_goto+0x398>
     3b4: 9b107de1     	mul	x1, x15, x16
     3b8: aa1f03f3     	mov	x19, xzr
     3bc: aa0a03e2     	mov	x2, x10
     3c0: aa0b03e3     	mov	x3, x11
     3c4: 8b010b61     	add	x1, x27, x1, lsl #2
     3c8: 14000006     	b	0x3e0 <sgemm_full_blocked_goto+0x3e0>
     3cc: 91000673     	add	x19, x19, #0x1
     3d0: 8b150063     	add	x3, x3, x21
     3d4: 8b150042     	add	x2, x2, x21
     3d8: eb10027f     	cmp	x19, x16
     3dc: 54fffdea     	b.ge	0x398 <sgemm_full_blocked_goto+0x398>
     3e0: 7100069f     	cmp	w20, #0x1
     3e4: 54ffff4b     	b.lt	0x3cc <sgemm_full_blocked_goto+0x3cc>
     3e8: bc737820     	ldr	s0, [x1, x19, lsl #2]
     3ec: 7100229f     	cmp	w20, #0x8
     3f0: 1e200900     	fmul	s0, s8, s0
     3f4: 54000062     	b.hs	0x400 <sgemm_full_blocked_goto+0x400>
     3f8: aa1f03e4     	mov	x4, xzr
     3fc: 14000010     	b	0x43c <sgemm_full_blocked_goto+0x43c>
     400: aa1203e4     	mov	x4, x18
     404: aa0303e5     	mov	x5, x3
     408: 927d6f47     	and	x7, x26, #0x7ffffff8
     40c: ad7f90a1     	ldp	q1, q4, [x5, #-0x10]
     410: f10020e7     	subs	x7, x7, #0x8
     414: ad7f8c82     	ldp	q2, q3, [x4, #-0x10]
     418: 91008084     	add	x4, x4, #0x20
     41c: 4f801041     	fmla	v1.4s, v2.4s, v0.s[0]
     420: 4f801064     	fmla	v4.4s, v3.4s, v0.s[0]
     424: ad3f90a1     	stp	q1, q4, [x5, #-0x10]
     428: 910080a5     	add	x5, x5, #0x20
     42c: 54ffff01     	b.ne	0x40c <sgemm_full_blocked_goto+0x40c>
     430: eb1a039f     	cmp	x28, x26
     434: 927d6f44     	and	x4, x26, #0x7ffffff8
     438: 54fffca0     	b.eq	0x3cc <sgemm_full_blocked_goto+0x3cc>
     43c: bc647a21     	ldr	s1, [x17, x4, lsl #2]
     440: bc647842     	ldr	s2, [x2, x4, lsl #2]
     444: 1f010801     	fmadd	s1, s0, s1, s2
     448: bc247841     	str	s1, [x2, x4, lsl #2]
     44c: 91000484     	add	x4, x4, #0x1
     450: eb1a009f     	cmp	x4, x26
     454: 54ffff4b     	b.lt	0x43c <sgemm_full_blocked_goto+0x43c>
     458: 17ffffdd     	b	0x3cc <sgemm_full_blocked_goto+0x3cc>
     45c: 914043ff     	add	sp, sp, #0x10, lsl #12  // =0x10000
     460: 9102c3ff     	add	sp, sp, #0xb0
     464: a9464ff4     	ldp	x20, x19, [sp, #0x60]
     468: a94557f6     	ldp	x22, x21, [sp, #0x50]
     46c: a9445ff8     	ldp	x24, x23, [sp, #0x40]
     470: a94367fa     	ldp	x26, x25, [sp, #0x30]
     474: a9426ffc     	ldp	x28, x27, [sp, #0x20]
     478: a9417bfd     	ldp	x29, x30, [sp, #0x10]
     47c: fc4707e8     	ldr	d8, [sp], #0x70
     480: d65f03c0     	ret
