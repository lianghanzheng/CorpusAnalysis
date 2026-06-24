
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_reference_axpy>:
       0: d10203ff     	sub	sp, sp, #0x80
       4: fd000be8     	str	d8, [sp, #0x10]
       8: a9027bfd     	stp	x29, x30, [sp, #0x20]
       c: a9036ffc     	stp	x28, x27, [sp, #0x30]
      10: a90467fa     	stp	x26, x25, [sp, #0x40]
      14: a9055ff8     	stp	x24, x23, [sp, #0x50]
      18: a90657f6     	stp	x22, x21, [sp, #0x60]
      1c: a9074ff4     	stp	x20, x19, [sp, #0x70]
      20: 910083fd     	add	x29, sp, #0x20
      24: 1e204008     	fmov	s8, s0
      28: 1e202028     	fcmp	s1, #0.0
      2c: aa0703f3     	mov	x19, x7
      30: aa0503f4     	mov	x20, x5
      34: 2a0403fa     	mov	w26, w4
      38: aa0303f5     	mov	x21, x3
      3c: 2a0103f6     	mov	w22, w1
      40: 2a0003f9     	mov	w25, w0
      44: 54000281     	b.ne	0x94 <sgemm_full_reference_axpy+0x94>
      48: 7100073f     	cmp	w25, #0x1
      4c: 5400136b     	b.lt	0x2b8 <sgemm_full_reference_axpy+0x2b8>
      50: 710006df     	cmp	w22, #0x1
      54: b9000fe2     	str	w2, [sp, #0xc]
      58: f81f83a6     	stur	x6, [x29, #-0x8]
      5c: 540008ab     	b.lt	0x170 <sgemm_full_reference_axpy+0x170>
      60: 2a1a03e8     	mov	w8, w26
      64: d37e7edb     	ubfiz	x27, x22, #2, #32
      68: 2a1903f8     	mov	w24, w25
      6c: 937e7d17     	sbfiz	x23, x8, #2, #32
      70: aa1503fc     	mov	x28, x21
      74: aa1c03e0     	mov	x0, x28
      78: 2a1f03e1     	mov	w1, wzr
      7c: aa1b03e2     	mov	x2, x27
      80: 94000000     	bl	0x80 <sgemm_full_reference_axpy+0x80>
      84: f1000718     	subs	x24, x24, #0x1
      88: 8b17039c     	add	x28, x28, x23
      8c: 54ffff41     	b.ne	0x74 <sgemm_full_reference_axpy+0x74>
      90: 14000038     	b	0x170 <sgemm_full_reference_axpy+0x170>
      94: 1e2e1000     	fmov	s0, #1.00000000
      98: 1e202020     	fcmp	s1, s0
      9c: 7a411b28     	ccmp	w25, #0x1, #0x8, ne
      a0: 5400010a     	b.ge	0xc0 <sgemm_full_reference_axpy+0xc0>
      a4: 7100073f     	cmp	w25, #0x1
      a8: 5400108b     	b.lt	0x2b8 <sgemm_full_reference_axpy+0x2b8>
      ac: 7100045f     	cmp	w2, #0x1
      b0: 5400104b     	b.lt	0x2b8 <sgemm_full_reference_axpy+0x2b8>
      b4: 710002df     	cmp	w22, #0x0
      b8: 5400068c     	b.gt	0x188 <sgemm_full_reference_axpy+0x188>
      bc: 1400007f     	b	0x2b8 <sgemm_full_reference_axpy+0x2b8>
      c0: 710006df     	cmp	w22, #0x1
      c4: b9000fe2     	str	w2, [sp, #0xc]
      c8: f81f83a6     	stur	x6, [x29, #-0x8]
      cc: 5400052b     	b.lt	0x170 <sgemm_full_reference_axpy+0x170>
      d0: 2a1a03eb     	mov	w11, w26
      d4: 2a1603ea     	mov	w10, w22
      d8: f85f83a6     	ldur	x6, [x29, #-0x8]
      dc: 937e7d6b     	sbfiz	x11, x11, #2, #32
      e0: b9400fe2     	ldr	w2, [sp, #0xc]
      e4: aa1f03e8     	mov	x8, xzr
      e8: 2a1903e9     	mov	w9, w25
      ec: 927d6d4c     	and	x12, x10, #0x7ffffff8
      f0: 910042ad     	add	x13, x21, #0x10
      f4: aa1503ee     	mov	x14, x21
      f8: 14000006     	b	0x110 <sgemm_full_reference_axpy+0x110>
      fc: 91000508     	add	x8, x8, #0x1
     100: 8b0b01ad     	add	x13, x13, x11
     104: 8b0b01ce     	add	x14, x14, x11
     108: eb09011f     	cmp	x8, x9
     10c: 54fffcc0     	b.eq	0xa4 <sgemm_full_reference_axpy+0xa4>
     110: 710022df     	cmp	w22, #0x8
     114: 54000062     	b.hs	0x120 <sgemm_full_reference_axpy+0x120>
     118: aa1f03f0     	mov	x16, xzr
     11c: 1400000d     	b	0x150 <sgemm_full_reference_axpy+0x150>
     120: aa0d03ef     	mov	x15, x13
     124: 927d6d50     	and	x16, x10, #0x7ffffff8
     128: ad7f89e0     	ldp	q0, q2, [x15, #-0x10]
     12c: f1002210     	subs	x16, x16, #0x8
     130: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     134: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     138: ad3f89e0     	stp	q0, q2, [x15, #-0x10]
     13c: 910081ef     	add	x15, x15, #0x20
     140: 54ffff41     	b.ne	0x128 <sgemm_full_reference_axpy+0x128>
     144: eb0a019f     	cmp	x12, x10
     148: 927d6d50     	and	x16, x10, #0x7ffffff8
     14c: 54fffd80     	b.eq	0xfc <sgemm_full_reference_axpy+0xfc>
     150: 8b1009cf     	add	x15, x14, x16, lsl #2
     154: cb100150     	sub	x16, x10, x16
     158: bd4001e0     	ldr	s0, [x15]
     15c: f1000610     	subs	x16, x16, #0x1
     160: 1e200820     	fmul	s0, s1, s0
     164: bc0045e0     	str	s0, [x15], #0x4
     168: 54ffff81     	b.ne	0x158 <sgemm_full_reference_axpy+0x158>
     16c: 17ffffe4     	b	0xfc <sgemm_full_reference_axpy+0xfc>
     170: b9400fe2     	ldr	w2, [sp, #0xc]
     174: f85f83a6     	ldur	x6, [x29, #-0x8]
     178: 7100045f     	cmp	w2, #0x1
     17c: 540009eb     	b.lt	0x2b8 <sgemm_full_reference_axpy+0x2b8>
     180: 710006df     	cmp	w22, #0x1
     184: 540009ab     	b.lt	0x2b8 <sgemm_full_reference_axpy+0x2b8>
     188: b94063a9     	ldr	w9, [x29, #0x60]
     18c: 2a0203ea     	mov	w10, w2
     190: 2a1603eb     	mov	w11, w22
     194: d100054d     	sub	x13, x10, #0x1
     198: 937e7f4e     	sbfiz	x14, x26, #2, #32
     19c: 8b364ab0     	add	x16, x21, w22, uxtw #2
     1a0: 93407d2c     	sxtw	x12, w9
     1a4: 937e7d31     	sbfiz	x17, x9, #2, #32
     1a8: aa1f03e8     	mov	x8, xzr
     1ac: 927d7172     	and	x18, x11, #0xfffffff8
     1b0: 910042a0     	add	x0, x21, #0x10
     1b4: aa1503e1     	mov	x1, x21
     1b8: 9b0c2daf     	madd	x15, x13, x12, x11
     1bc: 93407ccc     	sxtw	x12, w6
     1c0: 2a1903ed     	mov	w13, w25
     1c4: 8b0f0a6f     	add	x15, x19, x15, lsl #2
     1c8: 14000006     	b	0x1e0 <sgemm_full_reference_axpy+0x1e0>
     1cc: 91000508     	add	x8, x8, #0x1
     1d0: 8b0e0000     	add	x0, x0, x14
     1d4: 8b0e0021     	add	x1, x1, x14
     1d8: eb0d011f     	cmp	x8, x13
     1dc: 540006e0     	b.eq	0x2b8 <sgemm_full_reference_axpy+0x2b8>
     1e0: 9b087dc3     	mul	x3, x14, x8
     1e4: aa1f03e2     	mov	x2, xzr
     1e8: 91004266     	add	x6, x19, #0x10
     1ec: 9b0c7d04     	mul	x4, x8, x12
     1f0: 8b0302a5     	add	x5, x21, x3
     1f4: 8b030203     	add	x3, x16, x3
     1f8: eb0f00bf     	cmp	x5, x15
     1fc: aa1303e5     	mov	x5, x19
     200: fa433262     	ccmp	x19, x3, #0x2, lo
     204: 8b040a83     	add	x3, x20, x4, lsl #2
     208: 7a402928     	ccmp	w9, #0x0, #0x8, hs
     20c: 1a9f57e4     	cset	w4, mi
     210: 14000006     	b	0x228 <sgemm_full_reference_axpy+0x228>
     214: 91000442     	add	x2, x2, #0x1
     218: 8b1100c6     	add	x6, x6, x17
     21c: 8b1100a5     	add	x5, x5, x17
     220: eb0a005f     	cmp	x2, x10
     224: 54fffd40     	b.eq	0x1cc <sgemm_full_reference_axpy+0x1cc>
     228: bc627860     	ldr	s0, [x3, x2, lsl #2]
     22c: 1e202008     	fcmp	s0, #0.0
     230: 54ffff20     	b.eq	0x214 <sgemm_full_reference_axpy+0x214>
     234: 1e200900     	fmul	s0, s8, s0
     238: 710022df     	cmp	w22, #0x8
     23c: 1a9f27e7     	cset	w7, lo
     240: 2a0400e7     	orr	w7, w7, w4
     244: 36000067     	tbz	w7, #0x0, 0x250 <sgemm_full_reference_axpy+0x250>
     248: aa1f03f8     	mov	x24, xzr
     24c: 14000010     	b	0x28c <sgemm_full_reference_axpy+0x28c>
     250: aa0603e7     	mov	x7, x6
     254: aa0003f7     	mov	x23, x0
     258: 927d7178     	and	x24, x11, #0xfffffff8
     25c: ad7f92e1     	ldp	q1, q4, [x23, #-0x10]
     260: f1002318     	subs	x24, x24, #0x8
     264: ad7f8ce2     	ldp	q2, q3, [x7, #-0x10]
     268: 910080e7     	add	x7, x7, #0x20
     26c: 4f801041     	fmla	v1.4s, v2.4s, v0.s[0]
     270: 4f801064     	fmla	v4.4s, v3.4s, v0.s[0]
     274: ad3f92e1     	stp	q1, q4, [x23, #-0x10]
     278: 910082f7     	add	x23, x23, #0x20
     27c: 54ffff01     	b.ne	0x25c <sgemm_full_reference_axpy+0x25c>
     280: eb0b025f     	cmp	x18, x11
     284: 927d7178     	and	x24, x11, #0xfffffff8
     288: 54fffc60     	b.eq	0x214 <sgemm_full_reference_axpy+0x214>
     28c: d37ef717     	lsl	x23, x24, #2
     290: cb180178     	sub	x24, x11, x24
     294: 8b1700a7     	add	x7, x5, x23
     298: 8b170037     	add	x23, x1, x23
     29c: bc4044e1     	ldr	s1, [x7], #0x4
     2a0: bd4002e2     	ldr	s2, [x23]
     2a4: f1000718     	subs	x24, x24, #0x1
     2a8: 1f010801     	fmadd	s1, s0, s1, s2
     2ac: bc0046e1     	str	s1, [x23], #0x4
     2b0: 54ffff61     	b.ne	0x29c <sgemm_full_reference_axpy+0x29c>
     2b4: 17ffffd8     	b	0x214 <sgemm_full_reference_axpy+0x214>
     2b8: a9474ff4     	ldp	x20, x19, [sp, #0x70]
     2bc: fd400be8     	ldr	d8, [sp, #0x10]
     2c0: a94657f6     	ldp	x22, x21, [sp, #0x60]
     2c4: a9455ff8     	ldp	x24, x23, [sp, #0x50]
     2c8: a94467fa     	ldp	x26, x25, [sp, #0x40]
     2cc: a9436ffc     	ldp	x28, x27, [sp, #0x30]
     2d0: a9427bfd     	ldp	x29, x30, [sp, #0x20]
     2d4: 910203ff     	add	sp, sp, #0x80
     2d8: d65f03c0     	ret
