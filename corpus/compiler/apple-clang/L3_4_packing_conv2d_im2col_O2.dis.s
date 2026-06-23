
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
      34: 1b017c4b     	mul	w11, w2, w1
      38: 2a0603ee     	mov	w14, w6
      3c: f94073e1     	ldr	x1, [sp, #0xe0]
      40: 1ac90d0a     	sdiv	w10, w8, w9
      44: 4b060048     	sub	w8, w2, w6
      48: d10005d0     	sub	x16, x14, #0x1
      4c: a900ffeb     	stp	x11, xzr, [sp, #0x8]
      50: a94eaff2     	ldp	x18, x11, [sp, #0xe8]
      54: d360fe14     	lsr	x20, x16, #32
      58: 927d6dc4     	and	x4, x14, #0x7ffffff8
      5c: f90033eb     	str	x11, [sp, #0x60]
      60: 1b027d2b     	mul	w11, w9, w2
      64: f9001feb     	str	x11, [sp, #0x38]
      68: 1b057ccb     	mul	w11, w6, w5
      6c: 1ac90d08     	sdiv	w8, w8, w9
      70: 2903afff     	stp	wzr, w11, [sp, #0x1c]
      74: 29062be8     	stp	w8, w10, [sp, #0x30]
      78: 11000508     	add	w8, w8, #0x1
      7c: 1100054a     	add	w10, w10, #0x1
      80: f9003fe8     	str	x8, [sp, #0x78]
      84: 2a0903e8     	mov	w8, w9
      88: b90003ea     	str	w10, [sp]
      8c: f9002be8     	str	x8, [sp, #0x50]
      90: 1400000b     	b	0xbc <conv2d_im2col+0xbc>
      94: f9400be9     	ldr	x9, [sp, #0x10]
      98: b94007e8     	ldr	w8, [sp, #0x4]
      9c: 91000529     	add	x9, x9, #0x1
      a0: f9000be9     	str	x9, [sp, #0x10]
      a4: 6b08013f     	cmp	w9, w8
      a8: b9401fe8     	ldr	w8, [sp, #0x1c]
      ac: f94007e9     	ldr	x9, [sp, #0x8]
      b0: 0b090108     	add	w8, w8, w9
      b4: b9001fe8     	str	w8, [sp, #0x1c]
      b8: 54001380     	b.eq	0x328 <conv2d_im2col+0x328>
      bc: b94073e8     	ldr	w8, [sp, #0x70]
      c0: 7100051f     	cmp	w8, #0x1
      c4: 54fffe8b     	b.lt	0x94 <conv2d_im2col+0x94>
      c8: a940a3e9     	ldp	x9, x8, [sp, #0x8]
      cc: 2a1f03ed     	mov	w13, wzr
      d0: b90077ff     	str	wzr, [sp, #0x74]
      d4: 9b097d09     	mul	x9, x8, x9
      d8: f90017e9     	str	x9, [sp, #0x28]
      dc: b94003e9     	ldr	w9, [sp]
      e0: 1b097d08     	mul	w8, w8, w9
      e4: b90027e8     	str	w8, [sp, #0x24]
      e8: 14000008     	b	0x108 <conv2d_im2col+0x108>
      ec: 294e27e8     	ldp	w8, w9, [sp, #0x70]
      f0: 11000529     	add	w9, w9, #0x1
      f4: 6b08013f     	cmp	w9, w8
      f8: b94023e8     	ldr	w8, [sp, #0x20]
      fc: b90077e9     	str	w9, [sp, #0x74]
     100: 0b0801ad     	add	w13, w13, w8
     104: 54fffc80     	b.eq	0x94 <conv2d_im2col+0x94>
     108: b94037e8     	ldr	w8, [sp, #0x34]
     10c: 37ffff08     	tbnz	w8, #0x1f, 0xec <conv2d_im2col+0xec>
     110: 2943abe8     	ldp	w8, w10, [sp, #0x1c]
     114: b94077e9     	ldr	w9, [sp, #0x74]
     118: f90027ff     	str	xzr, [sp, #0x48]
     11c: 1b097d5c     	mul	w28, w10, w9
     120: b90047e8     	str	w8, [sp, #0x44]
     124: 1400000b     	b	0x150 <conv2d_im2col+0x150>
     128: b94037e8     	ldr	w8, [sp, #0x34]
     12c: f94027e9     	ldr	x9, [sp, #0x48]
     130: b94047ea     	ldr	w10, [sp, #0x44]
     134: 6b08013f     	cmp	w9, w8
     138: 91000528     	add	x8, x9, #0x1
     13c: f9401fe9     	ldr	x9, [sp, #0x38]
     140: f90027e8     	str	x8, [sp, #0x48]
     144: 0b09014a     	add	w10, w10, w9
     148: b90047ea     	str	w10, [sp, #0x44]
     14c: 54fffd00     	b.eq	0xec <conv2d_im2col+0xec>
     150: b94033e8     	ldr	w8, [sp, #0x30]
     154: 37fffea8     	tbnz	w8, #0x1f, 0x128 <conv2d_im2col+0x128>
     158: f9401fe8     	ldr	x8, [sp, #0x38]
     15c: f94027ea     	ldr	x10, [sp, #0x48]
     160: aa1f03f3     	mov	x19, xzr
     164: f94017e9     	ldr	x9, [sp, #0x28]
     168: b94047e7     	ldr	w7, [sp, #0x44]
     16c: 9b082548     	madd	x8, x10, x8, x9
     170: f9403fe9     	ldr	x9, [sp, #0x78]
     174: f9002fe8     	str	x8, [sp, #0x58]
     178: b94027e8     	ldr	w8, [sp, #0x24]
     17c: 0b080148     	add	w8, w10, w8
     180: 1b097d00     	mul	w0, w8, w9
     184: 1400000d     	b	0x1b8 <conv2d_im2col+0x1b8>
     188: 2f00e400     	movi	d0, #0000000000000000
     18c: 294e2be9     	ldp	w9, w10, [sp, #0x70]
     190: 0b130008     	add	w8, w0, w19
     194: 91000673     	add	x19, x19, #0x1
     198: 1b092908     	madd	w8, w8, w9, w10
     19c: f9403fe9     	ldr	x9, [sp, #0x78]
     1a0: eb09027f     	cmp	x19, x9
     1a4: f94033e9     	ldr	x9, [sp, #0x60]
     1a8: bc28d920     	str	s0, [x9, w8, sxtw #2]
     1ac: b9406fe8     	ldr	w8, [sp, #0x6c]
     1b0: 0b0800e7     	add	w7, w7, w8
     1b4: 54fffba0     	b.eq	0x128 <conv2d_im2col+0x128>
     1b8: 7100047f     	cmp	w3, #0x1
     1bc: 54fffe6b     	b.lt	0x188 <conv2d_im2col+0x188>
     1c0: a9452be8     	ldp	x8, x10, [sp, #0x50]
     1c4: 2f00e400     	movi	d0, #0000000000000000
     1c8: 2a1f03e9     	mov	w9, wzr
     1cc: 2a0d03f6     	mov	w22, w13
     1d0: 2a0703ec     	mov	w12, w7
     1d4: 1b082a71     	madd	w17, w19, w8, w10
     1d8: 14000006     	b	0x1f0 <conv2d_im2col+0x1f0>
     1dc: 11000529     	add	w9, w9, #0x1
     1e0: 1100058c     	add	w12, w12, #0x1
     1e4: 110006d6     	add	w22, w22, #0x1
     1e8: 6b03013f     	cmp	w9, w3
     1ec: 54fffd00     	b.eq	0x18c <conv2d_im2col+0x18c>
     1f0: 710004bf     	cmp	w5, #0x1
     1f4: 54ffff4b     	b.lt	0x1dc <conv2d_im2col+0x1dc>
     1f8: 2a1f03eb     	mov	w11, wzr
     1fc: 0b11012a     	add	w10, w9, w17
     200: 0b09038f     	add	w15, w28, w9
     204: 2a0703e8     	mov	w8, w7
     208: 2a0d03f9     	mov	w25, w13
     20c: 2a1603fd     	mov	w29, w22
     210: 2a0c03fa     	mov	w26, w12
     214: 14000008     	b	0x234 <conv2d_im2col+0x234>
     218: 1100056b     	add	w11, w11, #0x1
     21c: 0b02035a     	add	w26, w26, w2
     220: 0b0603bd     	add	w29, w29, w6
     224: 6b05017f     	cmp	w11, w5
     228: 0b060339     	add	w25, w25, w6
     22c: 0b020108     	add	w8, w8, w2
     230: 54fffd60     	b.eq	0x1dc <conv2d_im2col+0x1dc>
     234: 710004df     	cmp	w6, #0x1
     238: 54ffff0b     	b.lt	0x218 <conv2d_im2col+0x218>
     23c: 71002cdf     	cmp	w6, #0xb
     240: 54000068     	b.hi	0x24c <conv2d_im2col+0x24c>
     244: aa1f03f7     	mov	x23, xzr
     248: 1400002b     	b	0x2f4 <conv2d_im2col+0x2f4>
     24c: 1b063d77     	madd	w23, w11, w6, w15
     250: 0b1002f8     	add	w24, w23, w16
     254: 6b17031f     	cmp	w24, w23
     258: aa1f03f7     	mov	x23, xzr
     25c: 540004cb     	b.lt	0x2f4 <conv2d_im2col+0x2f4>
     260: 7100047f     	cmp	w3, #0x1
     264: 54000481     	b.ne	0x2f4 <conv2d_im2col+0x2f4>
     268: 1b022978     	madd	w24, w11, w2, w10
     26c: 0b10031e     	add	w30, w24, w16
     270: 6b1803df     	cmp	w30, w24
     274: 5400040b     	b.lt	0x2f4 <conv2d_im2col+0x2f4>
     278: b50003f4     	cbnz	x20, 0x2f4 <conv2d_im2col+0x2f4>
     27c: 2a1d03f8     	mov	w24, w29
     280: 2a1a03fe     	mov	w30, w26
     284: aa0403f7     	mov	x23, x4
     288: 8b3ec835     	add	x21, x1, w30, sxtw #2
     28c: 8b38ca5b     	add	x27, x18, w24, sxtw #2
     290: f10022f7     	subs	x23, x23, #0x8
     294: 110023de     	add	w30, w30, #0x8
     298: 11002318     	add	w24, w24, #0x8
     29c: ad401361     	ldp	q1, q4, [x27]
     2a0: ad400ea2     	ldp	q2, q3, [x21]
     2a4: 6e21dc41     	fmul	v1.4s, v2.4s, v1.4s
     2a8: 5e0c0422     	mov	s2, v1.s[1]
     2ac: 1e212800     	fadd	s0, s0, s1
     2b0: 5e140425     	mov	s5, v1.s[2]
     2b4: 5e1c0421     	mov	s1, v1.s[3]
     2b8: 1e222800     	fadd	s0, s0, s2
     2bc: 6e24dc62     	fmul	v2.4s, v3.4s, v4.4s
     2c0: 1e252800     	fadd	s0, s0, s5
     2c4: 5e140443     	mov	s3, v2.s[2]
     2c8: 1e212800     	fadd	s0, s0, s1
     2cc: 5e0c0441     	mov	s1, v2.s[1]
     2d0: 1e222800     	fadd	s0, s0, s2
     2d4: 1e212800     	fadd	s0, s0, s1
     2d8: 5e1c0441     	mov	s1, v2.s[3]
     2dc: 1e232800     	fadd	s0, s0, s3
     2e0: 1e212800     	fadd	s0, s0, s1
     2e4: 54fffd21     	b.ne	0x288 <conv2d_im2col+0x288>
     2e8: eb0e009f     	cmp	x4, x14
     2ec: aa0403f7     	mov	x23, x4
     2f0: 54fff940     	b.eq	0x218 <conv2d_im2col+0x218>
     2f4: 0b170338     	add	w24, w25, w23
     2f8: 0b17011e     	add	w30, w8, w23
     2fc: cb1701d7     	sub	x23, x14, x23
     300: 1b182478     	madd	w24, w3, w24, w9
     304: 1b1e247e     	madd	w30, w3, w30, w9
     308: bc7ed821     	ldr	s1, [x1, w30, sxtw #2]
     30c: bc78da42     	ldr	s2, [x18, w24, sxtw #2]
     310: f10006f7     	subs	x23, x23, #0x1
     314: 0b030318     	add	w24, w24, w3
     318: 0b0303de     	add	w30, w30, w3
     31c: 1f020020     	fmadd	s0, s1, s2, s0
     320: 54ffff41     	b.ne	0x308 <conv2d_im2col+0x308>
     324: 17ffffbd     	b	0x218 <conv2d_im2col+0x218>
     328: a94d4ff4     	ldp	x20, x19, [sp, #0xd0]
     32c: a94c57f6     	ldp	x22, x21, [sp, #0xc0]
     330: a94b5ff8     	ldp	x24, x23, [sp, #0xb0]
     334: a94a67fa     	ldp	x26, x25, [sp, #0xa0]
     338: a9496ffc     	ldp	x28, x27, [sp, #0x90]
     33c: a9487bfd     	ldp	x29, x30, [sp, #0x80]
     340: 910383ff     	add	sp, sp, #0xe0
     344: d65f03c0     	ret
