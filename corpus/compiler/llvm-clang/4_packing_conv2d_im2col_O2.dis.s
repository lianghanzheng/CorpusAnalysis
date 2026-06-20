
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <conv2d_im2col>:
       0: d10383ff     	sub	sp, sp, #0xe0
       4: a9087bfd     	stp	x29, x30, [sp, #0x80]
       8: a9096ffc     	stp	x28, x27, [sp, #0x90]
       c: a90a67fa     	stp	x26, x25, [sp, #0xa0]
      10: a90b5ff8     	stp	x24, x23, [sp, #0xb0]
      14: a90c57f6     	stp	x22, x21, [sp, #0xc0]
      18: a90d4ff4     	stp	x20, x19, [sp, #0xd0]
      1c: 7100041f     	cmp	w0, #0x1
      20: 290d93e7     	stp	w7, w4, [sp, #0x6c]
      24: b90007e0     	str	w0, [sp, #0x4]
      28: 5400180b     	b.lt	0x328 <conv2d_im2col+0x328>
      2c: b9406fe9     	ldr	w9, [sp, #0x6c]
      30: 4b050028     	sub	w8, w1, w5
      34: 2a0603ed     	mov	w13, w6
      38: a94eaff1     	ldp	x17, x11, [sp, #0xe8]
      3c: d10005af     	sub	x15, x13, #0x1
      40: 1ac90d0a     	sdiv	w10, w8, w9
      44: 4b060048     	sub	w8, w2, w6
      48: f2607dff     	tst	x15, #0xffffffff00000000
      4c: f94073f2     	ldr	x18, [sp, #0xe0]
      50: 7a410860     	ccmp	w3, #0x1, #0x0, eq
      54: 927d6db7     	and	x23, x13, #0x7ffffff8
      58: f90033eb     	str	x11, [sp, #0x60]
      5c: 1b017c4b     	mul	w11, w2, w1
      60: 1a9f07f6     	cset	w22, ne
      64: a900ffeb     	stp	x11, xzr, [sp, #0x8]
      68: 1b027d2b     	mul	w11, w9, w2
      6c: 1ac90d08     	sdiv	w8, w8, w9
      70: f9001feb     	str	x11, [sp, #0x38]
      74: 1b057ccb     	mul	w11, w6, w5
      78: 2903afff     	stp	wzr, w11, [sp, #0x1c]
      7c: 29062be8     	stp	w8, w10, [sp, #0x30]
      80: 11000508     	add	w8, w8, #0x1
      84: 1100054a     	add	w10, w10, #0x1
      88: f9003fe8     	str	x8, [sp, #0x78]
      8c: 2a0903e8     	mov	w8, w9
      90: b90003ea     	str	w10, [sp]
      94: f9002be8     	str	x8, [sp, #0x50]
      98: 1400000b     	b	0xc4 <conv2d_im2col+0xc4>
      9c: f9400be9     	ldr	x9, [sp, #0x10]
      a0: b94007e8     	ldr	w8, [sp, #0x4]
      a4: 91000529     	add	x9, x9, #0x1
      a8: f9000be9     	str	x9, [sp, #0x10]
      ac: 6b08013f     	cmp	w9, w8
      b0: b9401fe8     	ldr	w8, [sp, #0x1c]
      b4: f94007e9     	ldr	x9, [sp, #0x8]
      b8: 0b090108     	add	w8, w8, w9
      bc: b9001fe8     	str	w8, [sp, #0x1c]
      c0: 54001340     	b.eq	0x328 <conv2d_im2col+0x328>
      c4: b94073e8     	ldr	w8, [sp, #0x70]
      c8: 7100051f     	cmp	w8, #0x1
      cc: 54fffe8b     	b.lt	0x9c <conv2d_im2col+0x9c>
      d0: a940a3e9     	ldp	x9, x8, [sp, #0x8]
      d4: 2a1f03ec     	mov	w12, wzr
      d8: b90077ff     	str	wzr, [sp, #0x74]
      dc: 9b097d09     	mul	x9, x8, x9
      e0: f90017e9     	str	x9, [sp, #0x28]
      e4: b94003e9     	ldr	w9, [sp]
      e8: 1b097d08     	mul	w8, w8, w9
      ec: b90027e8     	str	w8, [sp, #0x24]
      f0: 14000008     	b	0x110 <conv2d_im2col+0x110>
      f4: 294e27e8     	ldp	w8, w9, [sp, #0x70]
      f8: 11000529     	add	w9, w9, #0x1
      fc: 6b08013f     	cmp	w9, w8
     100: b94023e8     	ldr	w8, [sp, #0x20]
     104: b90077e9     	str	w9, [sp, #0x74]
     108: 0b08018c     	add	w12, w12, w8
     10c: 54fffc80     	b.eq	0x9c <conv2d_im2col+0x9c>
     110: b94037e8     	ldr	w8, [sp, #0x34]
     114: 37ffff08     	tbnz	w8, #0x1f, 0xf4 <conv2d_im2col+0xf4>
     118: 2943abe8     	ldp	w8, w10, [sp, #0x1c]
     11c: b94077e9     	ldr	w9, [sp, #0x74]
     120: f90027ff     	str	xzr, [sp, #0x48]
     124: 1b097d5c     	mul	w28, w10, w9
     128: b90047e8     	str	w8, [sp, #0x44]
     12c: 1400000b     	b	0x158 <conv2d_im2col+0x158>
     130: b94037e8     	ldr	w8, [sp, #0x34]
     134: f94027e9     	ldr	x9, [sp, #0x48]
     138: b94047ea     	ldr	w10, [sp, #0x44]
     13c: 6b08013f     	cmp	w9, w8
     140: 91000528     	add	x8, x9, #0x1
     144: f9401fe9     	ldr	x9, [sp, #0x38]
     148: f90027e8     	str	x8, [sp, #0x48]
     14c: 0b09014a     	add	w10, w10, w9
     150: b90047ea     	str	w10, [sp, #0x44]
     154: 54fffd00     	b.eq	0xf4 <conv2d_im2col+0xf4>
     158: b94033e8     	ldr	w8, [sp, #0x30]
     15c: 37fffea8     	tbnz	w8, #0x1f, 0x130 <conv2d_im2col+0x130>
     160: f9401fe8     	ldr	x8, [sp, #0x38]
     164: f94027ea     	ldr	x10, [sp, #0x48]
     168: aa1f03f3     	mov	x19, xzr
     16c: f94017e9     	ldr	x9, [sp, #0x28]
     170: b94047ee     	ldr	w14, [sp, #0x44]
     174: 9b082548     	madd	x8, x10, x8, x9
     178: f9403fe9     	ldr	x9, [sp, #0x78]
     17c: f9002fe8     	str	x8, [sp, #0x58]
     180: b94027e8     	ldr	w8, [sp, #0x24]
     184: 0b080148     	add	w8, w10, w8
     188: 1b097d00     	mul	w0, w8, w9
     18c: 1400000d     	b	0x1c0 <conv2d_im2col+0x1c0>
     190: 2f00e400     	movi	d0, #0000000000000000
     194: 294e2be9     	ldp	w9, w10, [sp, #0x70]
     198: 0b130008     	add	w8, w0, w19
     19c: 91000673     	add	x19, x19, #0x1
     1a0: 1b092908     	madd	w8, w8, w9, w10
     1a4: f9403fe9     	ldr	x9, [sp, #0x78]
     1a8: eb09027f     	cmp	x19, x9
     1ac: f94033e9     	ldr	x9, [sp, #0x60]
     1b0: bc28d920     	str	s0, [x9, w8, sxtw #2]
     1b4: b9406fe8     	ldr	w8, [sp, #0x6c]
     1b8: 0b0801ce     	add	w14, w14, w8
     1bc: 54fffba0     	b.eq	0x130 <conv2d_im2col+0x130>
     1c0: 7100047f     	cmp	w3, #0x1
     1c4: 54fffe6b     	b.lt	0x190 <conv2d_im2col+0x190>
     1c8: a9452be8     	ldp	x8, x10, [sp, #0x50]
     1cc: 2f00e400     	movi	d0, #0000000000000000
     1d0: 2a1f03e9     	mov	w9, wzr
     1d4: 2a0e03f4     	mov	w20, w14
     1d8: 2a0c03f5     	mov	w21, w12
     1dc: 1b082a61     	madd	w1, w19, w8, w10
     1e0: 14000006     	b	0x1f8 <conv2d_im2col+0x1f8>
     1e4: 11000529     	add	w9, w9, #0x1
     1e8: 110006b5     	add	w21, w21, #0x1
     1ec: 11000694     	add	w20, w20, #0x1
     1f0: 6b03013f     	cmp	w9, w3
     1f4: 54fffd00     	b.eq	0x194 <conv2d_im2col+0x194>
     1f8: 710004bf     	cmp	w5, #0x1
     1fc: 54ffff4b     	b.lt	0x1e4 <conv2d_im2col+0x1e4>
     200: 2a1f03eb     	mov	w11, wzr
     204: 0b01012a     	add	w10, w9, w1
     208: 0b090390     	add	w16, w28, w9
     20c: 2a0e03e8     	mov	w8, w14
     210: 2a0c03fa     	mov	w26, w12
     214: 2a1403f9     	mov	w25, w20
     218: 2a1503fd     	mov	w29, w21
     21c: 14000008     	b	0x23c <conv2d_im2col+0x23c>
     220: 1100056b     	add	w11, w11, #0x1
     224: 0b0603bd     	add	w29, w29, w6
     228: 0b020339     	add	w25, w25, w2
     22c: 6b05017f     	cmp	w11, w5
     230: 0b06035a     	add	w26, w26, w6
     234: 0b020108     	add	w8, w8, w2
     238: 54fffd60     	b.eq	0x1e4 <conv2d_im2col+0x1e4>
     23c: 710004df     	cmp	w6, #0x1
     240: 54ffff0b     	b.lt	0x220 <conv2d_im2col+0x220>
     244: 710030df     	cmp	w6, #0xc
     248: 540001e2     	b.hs	0x284 <conv2d_im2col+0x284>
     24c: aa1f03fe     	mov	x30, xzr
     250: 0b1e0344     	add	w4, w26, w30
     254: 0b1e0118     	add	w24, w8, w30
     258: cb1e01be     	sub	x30, x13, x30
     25c: 1b042467     	madd	w7, w3, w4, w9
     260: 1b182478     	madd	w24, w3, w24, w9
     264: bc78da41     	ldr	s1, [x18, w24, sxtw #2]
     268: bc67da22     	ldr	s2, [x17, w7, sxtw #2]
     26c: f10007de     	subs	x30, x30, #0x1
     270: 0b0300e7     	add	w7, w7, w3
     274: 0b030318     	add	w24, w24, w3
     278: 1f020020     	fmadd	s0, s1, s2, s0
     27c: 54ffff41     	b.ne	0x264 <conv2d_im2col+0x264>
     280: 17ffffe8     	b	0x220 <conv2d_im2col+0x220>
     284: 1b0b2847     	madd	w7, w2, w11, w10
     288: 1b0b40d8     	madd	w24, w6, w11, w16
     28c: 0b0f00fe     	add	w30, w7, w15
     290: 6b0703df     	cmp	w30, w7
     294: 0b0f031e     	add	w30, w24, w15
     298: 1a9fa6c7     	csinc	w7, w22, wzr, ge
     29c: 6b1803df     	cmp	w30, w24
     2a0: aa1f03fe     	mov	x30, xzr
     2a4: 54fffd6b     	b.lt	0x250 <conv2d_im2col+0x250>
     2a8: 3707fd47     	tbnz	w7, #0x0, 0x250 <conv2d_im2col+0x250>
     2ac: 2a1903fe     	mov	w30, w25
     2b0: 2a1d03f8     	mov	w24, w29
     2b4: 927d6da7     	and	x7, x13, #0x7ffffff8
     2b8: 8b3eca44     	add	x4, x18, w30, sxtw #2
     2bc: 8b38ca3b     	add	x27, x17, w24, sxtw #2
     2c0: f10020e7     	subs	x7, x7, #0x8
     2c4: 11002318     	add	w24, w24, #0x8
     2c8: 110023de     	add	w30, w30, #0x8
     2cc: ad401361     	ldp	q1, q4, [x27]
     2d0: ad400c82     	ldp	q2, q3, [x4]
     2d4: 6e21dc41     	fmul	v1.4s, v2.4s, v1.4s
     2d8: 5e0c0422     	mov	s2, v1.s[1]
     2dc: 1e212800     	fadd	s0, s0, s1
     2e0: 5e140425     	mov	s5, v1.s[2]
     2e4: 5e1c0421     	mov	s1, v1.s[3]
     2e8: 1e222800     	fadd	s0, s0, s2
     2ec: 6e24dc62     	fmul	v2.4s, v3.4s, v4.4s
     2f0: 1e252800     	fadd	s0, s0, s5
     2f4: 5e140443     	mov	s3, v2.s[2]
     2f8: 1e212800     	fadd	s0, s0, s1
     2fc: 5e0c0441     	mov	s1, v2.s[1]
     300: 1e222800     	fadd	s0, s0, s2
     304: 1e212800     	fadd	s0, s0, s1
     308: 5e1c0441     	mov	s1, v2.s[3]
     30c: 1e232800     	fadd	s0, s0, s3
     310: 1e212800     	fadd	s0, s0, s1
     314: 54fffd21     	b.ne	0x2b8 <conv2d_im2col+0x2b8>
     318: eb0d02ff     	cmp	x23, x13
     31c: 927d6dbe     	and	x30, x13, #0x7ffffff8
     320: 54fff800     	b.eq	0x220 <conv2d_im2col+0x220>
     324: 17ffffcb     	b	0x250 <conv2d_im2col+0x250>
     328: a94d4ff4     	ldp	x20, x19, [sp, #0xd0]
     32c: a94c57f6     	ldp	x22, x21, [sp, #0xc0]
     330: a94b5ff8     	ldp	x24, x23, [sp, #0xb0]
     334: a94a67fa     	ldp	x26, x25, [sp, #0xa0]
     338: a9496ffc     	ldp	x28, x27, [sp, #0x90]
     33c: a9487bfd     	ldp	x29, x30, [sp, #0x80]
     340: 910383ff     	add	sp, sp, #0xe0
     344: d65f03c0     	ret
