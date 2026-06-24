
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_tiled>:
       0: d102c3ff     	sub	sp, sp, #0xb0
       4: a9057bfd     	stp	x29, x30, [sp, #0x50]
       8: a9066ffc     	stp	x28, x27, [sp, #0x60]
       c: a90767fa     	stp	x26, x25, [sp, #0x70]
      10: a9085ff8     	stp	x24, x23, [sp, #0x80]
      14: a90957f6     	stp	x22, x21, [sp, #0x90]
      18: a90a4ff4     	stp	x20, x19, [sp, #0xa0]
      1c: 7100041f     	cmp	w0, #0x1
      20: f9000be4     	str	x4, [sp, #0x10]
      24: f90027e3     	str	x3, [sp, #0x48]
      28: 5400136b     	b.lt	0x294 <sgemm_full_tiled+0x294>
      2c: 7100043f     	cmp	w1, #0x1
      30: 5400132b     	b.lt	0x294 <sgemm_full_tiled+0x294>
      34: 7100045f     	cmp	w2, #0x1
      38: 540012eb     	b.lt	0x294 <sgemm_full_tiled+0x294>
      3c: d3797c48     	ubfiz	x8, x2, #7, #32
      40: d37e7c4a     	ubfiz	x10, x2, #2, #32
      44: d37e7c2b     	ubfiz	x11, x1, #2, #32
      48: aa1f03f2     	mov	x18, xzr
      4c: 2a0103ec     	mov	w12, w1
      50: b9000fe0     	str	w0, [sp, #0xc]
      54: f90003e8     	str	x8, [sp]
      58: 2a0203e8     	mov	w8, w2
      5c: a90287e8     	stp	x8, x1, [sp, #0x28]
      60: f94027e8     	ldr	x8, [sp, #0x48]
      64: f9001fe2     	str	x2, [sp, #0x38]
      68: 91004108     	add	x8, x8, #0x10
      6c: f9000fe8     	str	x8, [sp, #0x18]
      70: 1400000c     	b	0xa0 <sgemm_full_tiled+0xa0>
      74: f94003e9     	ldr	x9, [sp]
      78: f9400fe8     	ldr	x8, [sp, #0x18]
      7c: 91008252     	add	x18, x18, #0x20
      80: b9400fe0     	ldr	w0, [sp, #0xc]
      84: 8b090108     	add	x8, x8, x9
      88: f9000fe8     	str	x8, [sp, #0x18]
      8c: f94027e8     	ldr	x8, [sp, #0x48]
      90: 6b12001f     	cmp	w0, w18
      94: 8b090108     	add	x8, x8, x9
      98: f90027e8     	str	x8, [sp, #0x48]
      9c: 54000fcd     	b.le	0x294 <sgemm_full_tiled+0x294>
      a0: 11008248     	add	w8, w18, #0x20
      a4: aa1f03e4     	mov	x4, xzr
      a8: f90023f2     	str	x18, [sp, #0x40]
      ac: 6b00011f     	cmp	w8, w0
      b0: 1a80b108     	csel	w8, w8, w0, lt
      b4: 93407d10     	sxtw	x16, w8
      b8: f9400be8     	ldr	x8, [sp, #0x10]
      bc: aa0803e0     	mov	x0, x8
      c0: 9100410d     	add	x13, x8, #0x10
      c4: 14000007     	b	0xe0 <sgemm_full_tiled+0xe0>
      c8: f94013ed     	ldr	x13, [sp, #0x20]
      cc: 91008084     	add	x4, x4, #0x20
      d0: 91020000     	add	x0, x0, #0x80
      d4: 6b04003f     	cmp	w1, w4
      d8: 910201ad     	add	x13, x13, #0x80
      dc: 54fffccd     	b.le	0x74 <sgemm_full_tiled+0x74>
      e0: 11008088     	add	w8, w4, #0x20
      e4: f9400fe3     	ldr	x3, [sp, #0x18]
      e8: aa1f03e6     	mov	x6, xzr
      ec: 6b01011f     	cmp	w8, w1
      f0: aa1f03e7     	mov	x7, xzr
      f4: aa1f03f3     	mov	x19, xzr
      f8: 1a81b108     	csel	w8, w8, w1, lt
      fc: 52800037     	mov	w23, #0x1               // =1
     100: 52800418     	mov	w24, #0x20              // =32
     104: 93407d14     	sxtw	x20, w8
     108: f90013ed     	str	x13, [sp, #0x20]
     10c: 1400000c     	b	0x13c <sgemm_full_tiled+0x13c>
     110: a9430be1     	ldp	x1, x2, [sp, #0x30]
     114: 91008273     	add	x19, x19, #0x20
     118: f94023f2     	ldr	x18, [sp, #0x40]
     11c: 910004e7     	add	x7, x7, #0x1
     120: 91008318     	add	x24, x24, #0x20
     124: 910082f7     	add	x23, x23, #0x20
     128: d10080c6     	sub	x6, x6, #0x20
     12c: 910201ad     	add	x13, x13, #0x80
     130: 6b13005f     	cmp	w2, w19
     134: 91020063     	add	x3, x3, #0x80
     138: 54fffc8d     	b.le	0xc8 <sgemm_full_tiled+0xc8>
     13c: f94017ef     	ldr	x15, [sp, #0x28]
     140: 91008269     	add	x9, x19, #0x20
     144: b240026e     	orr	x14, x19, #0x1
     148: f94027fe     	ldr	x30, [sp, #0x48]
     14c: eb0f031f     	cmp	x24, x15
     150: 9a8fb308     	csel	x8, x24, x15, lt
     154: eb17011f     	cmp	x8, x23
     158: 9a97c108     	csel	x8, x8, x23, gt
     15c: eb0f013f     	cmp	x9, x15
     160: 9a8fb129     	csel	x9, x9, x15, lt
     164: 8b060111     	add	x17, x8, x6
     168: 92400908     	and	x8, x8, #0x7
     16c: eb0e013f     	cmp	x9, x14
     170: 1100826e     	add	w14, w19, #0x20
     174: 9a93c529     	csinc	x9, x9, x19, gt
     178: 6b0201df     	cmp	w14, w2
     17c: cb07152f     	sub	x15, x9, x7, lsl #5
     180: 1a82b1ce     	csel	w14, w14, w2, lt
     184: 92400939     	and	x25, x9, #0x7
     188: cb080222     	sub	x2, x17, x8
     18c: 93407ddb     	sxtw	x27, w14
     190: aa0303ee     	mov	x14, x3
     194: f1001dff     	cmp	x15, #0x7
     198: cb1901e8     	sub	x8, x15, x25
     19c: 7a418820     	ccmp	w1, #0x1, #0x0, hi
     1a0: 8b08027c     	add	x28, x19, x8
     1a4: aa1203e8     	mov	x8, x18
     1a8: 1a9f17fd     	cset	w29, eq
     1ac: 14000006     	b	0x1c4 <sgemm_full_tiled+0x1c4>
     1b0: 91000508     	add	x8, x8, #0x1
     1b4: 8b0a01ce     	add	x14, x14, x10
     1b8: 8b0a03de     	add	x30, x30, x10
     1bc: eb10011f     	cmp	x8, x16
     1c0: 54fffa8a     	b.ge	0x110 <sgemm_full_tiled+0x110>
     1c4: 9b0c7d09     	mul	x9, x8, x12
     1c8: aa0003f1     	mov	x17, x0
     1cc: aa0d03f2     	mov	x18, x13
     1d0: aa0403ef     	mov	x15, x4
     1d4: 8b0908a9     	add	x9, x5, x9, lsl #2
     1d8: 14000007     	b	0x1f4 <sgemm_full_tiled+0x1f4>
     1dc: bc2f7920     	str	s0, [x9, x15, lsl #2]
     1e0: 910005ef     	add	x15, x15, #0x1
     1e4: 91001252     	add	x18, x18, #0x4
     1e8: eb1401ff     	cmp	x15, x20
     1ec: 91001231     	add	x17, x17, #0x4
     1f0: 54fffe0a     	b.ge	0x1b0 <sgemm_full_tiled+0x1b0>
     1f4: bc6f7920     	ldr	s0, [x9, x15, lsl #2]
     1f8: 340003bd     	cbz	w29, 0x26c <sgemm_full_tiled+0x26c>
     1fc: aa0e03f5     	mov	x21, x14
     200: aa1203f6     	mov	x22, x18
     204: aa0203fa     	mov	x26, x2
     208: ad7f92c1     	ldp	q1, q4, [x22, #-0x10]
     20c: f100235a     	subs	x26, x26, #0x8
     210: ad7f8ea2     	ldp	q2, q3, [x21, #-0x10]
     214: 910082d6     	add	x22, x22, #0x20
     218: 910082b5     	add	x21, x21, #0x20
     21c: 6e21dc41     	fmul	v1.4s, v2.4s, v1.4s
     220: 5e0c0422     	mov	s2, v1.s[1]
     224: 1e212800     	fadd	s0, s0, s1
     228: 5e140425     	mov	s5, v1.s[2]
     22c: 5e1c0421     	mov	s1, v1.s[3]
     230: 1e222800     	fadd	s0, s0, s2
     234: 6e24dc62     	fmul	v2.4s, v3.4s, v4.4s
     238: 1e252800     	fadd	s0, s0, s5
     23c: 5e140443     	mov	s3, v2.s[2]
     240: 1e212800     	fadd	s0, s0, s1
     244: 5e0c0441     	mov	s1, v2.s[1]
     248: 1e222800     	fadd	s0, s0, s2
     24c: 1e212800     	fadd	s0, s0, s1
     250: 5e1c0441     	mov	s1, v2.s[3]
     254: 1e232800     	fadd	s0, s0, s3
     258: 1e212800     	fadd	s0, s0, s1
     25c: 54fffd61     	b.ne	0x208 <sgemm_full_tiled+0x208>
     260: aa1c03f5     	mov	x21, x28
     264: b5000079     	cbnz	x25, 0x270 <sgemm_full_tiled+0x270>
     268: 17ffffdd     	b	0x1dc <sgemm_full_tiled+0x1dc>
     26c: aa1303f5     	mov	x21, x19
     270: 9b154576     	madd	x22, x11, x21, x17
     274: bc757bc1     	ldr	s1, [x30, x21, lsl #2]
     278: bd4002c2     	ldr	s2, [x22]
     27c: 910006b5     	add	x21, x21, #0x1
     280: eb1b02bf     	cmp	x21, x27
     284: 8b0b02d6     	add	x22, x22, x11
     288: 1f020020     	fmadd	s0, s1, s2, s0
     28c: 54ffff4b     	b.lt	0x274 <sgemm_full_tiled+0x274>
     290: 17ffffd3     	b	0x1dc <sgemm_full_tiled+0x1dc>
     294: a94a4ff4     	ldp	x20, x19, [sp, #0xa0]
     298: a94957f6     	ldp	x22, x21, [sp, #0x90]
     29c: a9485ff8     	ldp	x24, x23, [sp, #0x80]
     2a0: a94767fa     	ldp	x26, x25, [sp, #0x70]
     2a4: a9466ffc     	ldp	x28, x27, [sp, #0x60]
     2a8: a9457bfd     	ldp	x29, x30, [sp, #0x50]
     2ac: 9102c3ff     	add	sp, sp, #0xb0
     2b0: d65f03c0     	ret
