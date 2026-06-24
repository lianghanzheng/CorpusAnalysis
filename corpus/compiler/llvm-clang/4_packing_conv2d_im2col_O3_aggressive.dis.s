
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
      20: b9006fe7     	str	w7, [sp, #0x6c]
      24: 54002d6b     	b.lt	0x5d0 <conv2d_im2col+0x5d0>
      28: 7100049f     	cmp	w4, #0x1
      2c: 54002d2b     	b.lt	0x5d0 <conv2d_im2col+0x5d0>
      30: b9406fe9     	ldr	w9, [sp, #0x6c]
      34: 4b050028     	sub	w8, w1, w5
      38: 1ac90d14     	sdiv	w20, w8, w9
      3c: 37f82cb4     	tbnz	w20, #0x1f, 0x5d0 <conv2d_im2col+0x5d0>
      40: b9406fe9     	ldr	w9, [sp, #0x6c]
      44: 4b060048     	sub	w8, w2, w6
      48: 1ac90d08     	sdiv	w8, w8, w9
      4c: 37f82c28     	tbnz	w8, #0x1f, 0x5d0 <conv2d_im2col+0x5d0>
      50: f9407bf7     	ldr	x23, [sp, #0xf0]
      54: 2a0003e7     	mov	w7, w0
      58: 7100007f     	cmp	w3, #0x0
      5c: 11000689     	add	w9, w20, #0x1
      60: 11000518     	add	w24, w8, #0x1
      64: 540014ed     	b.le	0x300 <conv2d_im2col+0x300>
      68: 710000bf     	cmp	w5, #0x0
      6c: 54001c2d     	b.le	0x3f0 <conv2d_im2col+0x3f0>
      70: 710000df     	cmp	w6, #0x0
      74: 5400236d     	b.le	0x4e0 <conv2d_im2col+0x4e0>
      78: 2a0603ee     	mov	w14, w6
      7c: b9406fe8     	ldr	w8, [sp, #0x6c]
      80: 1b017c4b     	mul	w11, w2, w1
      84: d10005d0     	sub	x16, x14, #0x1
      88: 1b057ccd     	mul	w13, w6, w5
      8c: aa1f03ea     	mov	x10, xzr
      90: 1b027d0c     	mul	w12, w8, w2
      94: f2607e1f     	tst	x16, #0xffffffff00000000
      98: 2a0803e8     	mov	w8, w8
      9c: a94e07f3     	ldp	x19, x1, [sp, #0xe0]
      a0: 7a410860     	ccmp	w3, #0x1, #0x0, eq
      a4: 1a9f07f5     	cset	w21, ne
      a8: 927d6dd6     	and	x22, x14, #0x7ffffff8
      ac: 29047fed     	stp	w13, wzr, [sp, #0x20]
      b0: a90563e8     	stp	x8, x24, [sp, #0x50]
      b4: 29021fe9     	stp	w9, w7, [sp, #0x10]
      b8: b90033f4     	str	w20, [sp, #0x30]
      bc: f90033f7     	str	x23, [sp, #0x60]
      c0: f90007eb     	str	x11, [sp, #0x8]
      c4: f90017ec     	str	x12, [sp, #0x28]
      c8: 1400000a     	b	0xf0 <conv2d_im2col+0xf0>
      cc: f9400fea     	ldr	x10, [sp, #0x18]
      d0: b94027e8     	ldr	w8, [sp, #0x24]
      d4: f94007eb     	ldr	x11, [sp, #0x8]
      d8: 29421fe9     	ldp	w9, w7, [sp, #0x10]
      dc: 9100054a     	add	x10, x10, #0x1
      e0: 0b0b0108     	add	w8, w8, w11
      e4: b90027e8     	str	w8, [sp, #0x24]
      e8: 6b07015f     	cmp	w10, w7
      ec: 54002720     	b.eq	0x5d0 <conv2d_im2col+0x5d0>
      f0: 9b0b7d48     	mul	x8, x10, x11
      f4: 2a1f03fa     	mov	w26, wzr
      f8: f9000fea     	str	x10, [sp, #0x18]
      fc: f9001fe8     	str	x8, [sp, #0x38]
     100: 1b097d48     	mul	w8, w10, w9
     104: 2a1f03e9     	mov	w9, wzr
     108: b90037e8     	str	w8, [sp, #0x34]
     10c: 14000006     	b	0x124 <conv2d_im2col+0x124>
     110: b94023ed     	ldr	w13, [sp, #0x20]
     114: 11000529     	add	w9, w9, #0x1
     118: 6b04013f     	cmp	w9, w4
     11c: 0b0d035a     	add	w26, w26, w13
     120: 54fffd60     	b.eq	0xcc <conv2d_im2col+0xcc>
     124: 1b097dbb     	mul	w27, w13, w9
     128: b94027e7     	ldr	w7, [sp, #0x24]
     12c: aa1f03ea     	mov	x10, xzr
     130: b90073e9     	str	w9, [sp, #0x70]
     134: 14000009     	b	0x158 <conv2d_im2col+0x158>
     138: b94033f4     	ldr	w20, [sp, #0x30]
     13c: f94027e8     	ldr	x8, [sp, #0x48]
     140: f94017ec     	ldr	x12, [sp, #0x28]
     144: b94047e7     	ldr	w7, [sp, #0x44]
     148: 6b14011f     	cmp	w8, w20
     14c: 9100050a     	add	x10, x8, #0x1
     150: 0b0c00e7     	add	w7, w7, w12
     154: 54fffde0     	b.eq	0x110 <conv2d_im2col+0x110>
     158: f9401fe8     	ldr	x8, [sp, #0x38]
     15c: aa1f03fe     	mov	x30, xzr
     160: f90027ea     	str	x10, [sp, #0x48]
     164: 9b0c2148     	madd	x8, x10, x12, x8
     168: b90047e7     	str	w7, [sp, #0x44]
     16c: f9003fe8     	str	x8, [sp, #0x78]
     170: b94037e8     	ldr	w8, [sp, #0x34]
     174: 0b080148     	add	w8, w10, w8
     178: 1b187d08     	mul	w8, w8, w24
     17c: b90077e8     	str	w8, [sp, #0x74]
     180: 1400000b     	b	0x1ac <conv2d_im2col+0x1ac>
     184: 294e23e9     	ldp	w9, w8, [sp, #0x70]
     188: a945dff8     	ldp	x24, x23, [sp, #0x58]
     18c: 0b1e0108     	add	w8, w8, w30
     190: 910007de     	add	x30, x30, #0x1
     194: 1b042508     	madd	w8, w8, w4, w9
     198: eb1803df     	cmp	x30, x24
     19c: bc28dae0     	str	s0, [x23, w8, sxtw #2]
     1a0: b9406fe8     	ldr	w8, [sp, #0x6c]
     1a4: 0b0800e7     	add	w7, w7, w8
     1a8: 54fffc80     	b.eq	0x138 <conv2d_im2col+0x138>
     1ac: f9402be8     	ldr	x8, [sp, #0x50]
     1b0: 2f00e400     	movi	d0, #0000000000000000
     1b4: f9403fe9     	ldr	x9, [sp, #0x78]
     1b8: 2a1f03ed     	mov	w13, wzr
     1bc: 2a0703ea     	mov	w10, w7
     1c0: 2a1a03f4     	mov	w20, w26
     1c4: 1b0827c0     	madd	w0, w30, w8, w9
     1c8: 14000006     	b	0x1e0 <conv2d_im2col+0x1e0>
     1cc: 110005ad     	add	w13, w13, #0x1
     1d0: 11000694     	add	w20, w20, #0x1
     1d4: 1100054a     	add	w10, w10, #0x1
     1d8: 6b0301bf     	cmp	w13, w3
     1dc: 54fffd40     	b.eq	0x184 <conv2d_im2col+0x184>
     1e0: 2a1f03f9     	mov	w25, wzr
     1e4: 0b0001a8     	add	w8, w13, w0
     1e8: 0b0d0371     	add	w17, w27, w13
     1ec: 2a0703ec     	mov	w12, w7
     1f0: 2a1a03f8     	mov	w24, w26
     1f4: 2a0a03f2     	mov	w18, w10
     1f8: 2a1403fc     	mov	w28, w20
     1fc: 14000008     	b	0x21c <conv2d_im2col+0x21c>
     200: 11000739     	add	w25, w25, #0x1
     204: 0b06039c     	add	w28, w28, w6
     208: 0b020252     	add	w18, w18, w2
     20c: 6b05033f     	cmp	w25, w5
     210: 0b060318     	add	w24, w24, w6
     214: 0b02018c     	add	w12, w12, w2
     218: 54fffda0     	b.eq	0x1cc <conv2d_im2col+0x1cc>
     21c: 710030df     	cmp	w6, #0xc
     220: 540001e2     	b.hs	0x25c <conv2d_im2col+0x25c>
     224: aa1f03fd     	mov	x29, xzr
     228: 0b1d0309     	add	w9, w24, w29
     22c: 0b1d018f     	add	w15, w12, w29
     230: cb1d01dd     	sub	x29, x14, x29
     234: 1b09346b     	madd	w11, w3, w9, w13
     238: 1b0f3477     	madd	w23, w3, w15, w13
     23c: bc77da61     	ldr	s1, [x19, w23, sxtw #2]
     240: bc6bd822     	ldr	s2, [x1, w11, sxtw #2]
     244: f10007bd     	subs	x29, x29, #0x1
     248: 0b03016b     	add	w11, w11, w3
     24c: 0b0302f7     	add	w23, w23, w3
     250: 1f020020     	fmadd	s0, s1, s2, s0
     254: 54ffff41     	b.ne	0x23c <conv2d_im2col+0x23c>
     258: 17ffffea     	b	0x200 <conv2d_im2col+0x200>
     25c: 1b19204b     	madd	w11, w2, w25, w8
     260: 1b1944d7     	madd	w23, w6, w25, w17
     264: 0b10017d     	add	w29, w11, w16
     268: 6b0b03bf     	cmp	w29, w11
     26c: 0b1002fd     	add	w29, w23, w16
     270: 1a9fa6ab     	csinc	w11, w21, wzr, ge
     274: 6b1703bf     	cmp	w29, w23
     278: aa1f03fd     	mov	x29, xzr
     27c: 54fffd6b     	b.lt	0x228 <conv2d_im2col+0x228>
     280: 3707fd4b     	tbnz	w11, #0x0, 0x228 <conv2d_im2col+0x228>
     284: 2a1203fd     	mov	w29, w18
     288: 2a1c03f7     	mov	w23, w28
     28c: 927d6dcb     	and	x11, x14, #0x7ffffff8
     290: 8b3dca6f     	add	x15, x19, w29, sxtw #2
     294: 8b37c829     	add	x9, x1, w23, sxtw #2
     298: f100216b     	subs	x11, x11, #0x8
     29c: 110022f7     	add	w23, w23, #0x8
     2a0: 110023bd     	add	w29, w29, #0x8
     2a4: ad401121     	ldp	q1, q4, [x9]
     2a8: ad400de2     	ldp	q2, q3, [x15]
     2ac: 6e21dc41     	fmul	v1.4s, v2.4s, v1.4s
     2b0: 5e0c0422     	mov	s2, v1.s[1]
     2b4: 1e212800     	fadd	s0, s0, s1
     2b8: 5e140425     	mov	s5, v1.s[2]
     2bc: 5e1c0421     	mov	s1, v1.s[3]
     2c0: 1e222800     	fadd	s0, s0, s2
     2c4: 6e24dc62     	fmul	v2.4s, v3.4s, v4.4s
     2c8: 1e252800     	fadd	s0, s0, s5
     2cc: 5e140443     	mov	s3, v2.s[2]
     2d0: 1e212800     	fadd	s0, s0, s1
     2d4: 5e0c0441     	mov	s1, v2.s[1]
     2d8: 1e222800     	fadd	s0, s0, s2
     2dc: 1e212800     	fadd	s0, s0, s1
     2e0: 5e1c0441     	mov	s1, v2.s[3]
     2e4: 1e232800     	fadd	s0, s0, s3
     2e8: 1e212800     	fadd	s0, s0, s1
     2ec: 54fffd21     	b.ne	0x290 <conv2d_im2col+0x290>
     2f0: eb0e02df     	cmp	x22, x14
     2f4: 927d6ddd     	and	x29, x14, #0x7ffffff8
     2f8: 54fff840     	b.eq	0x200 <conv2d_im2col+0x200>
     2fc: 17ffffcb     	b	0x228 <conv2d_im2col+0x228>
     300: d100070b     	sub	x11, x24, #0x1
     304: 6f00e400     	movi	v0.2d, #0000000000000000
     308: 1b187d2c     	mul	w12, w9, w24
     30c: f2607d7f     	tst	x11, #0xffffffff00000000
     310: 2a1f03e8     	mov	w8, wzr
     314: 2a1f03ea     	mov	w10, wzr
     318: 7a410880     	ccmp	w4, #0x1, #0x0, eq
     31c: 927d730e     	and	x14, x24, #0xfffffff8
     320: 1a9f07ed     	cset	w13, ne
     324: 14000005     	b	0x338 <conv2d_im2col+0x338>
     328: 1100054a     	add	w10, w10, #0x1
     32c: 0b0c0108     	add	w8, w8, w12
     330: 6b07015f     	cmp	w10, w7
     334: 540014e0     	b.eq	0x5d0 <conv2d_im2col+0x5d0>
     338: 1b0a7d90     	mul	w16, w12, w10
     33c: 2a1f03ef     	mov	w15, wzr
     340: 2a0803f1     	mov	w17, w8
     344: 14000005     	b	0x358 <conv2d_im2col+0x358>
     348: 110005ef     	add	w15, w15, #0x1
     34c: 11000631     	add	w17, w17, #0x1
     350: 6b0401ff     	cmp	w15, w4
     354: 54fffea0     	b.eq	0x328 <conv2d_im2col+0x328>
     358: 2a1f03e0     	mov	w0, wzr
     35c: 0b0f0212     	add	w18, w16, w15
     360: 2a0803e1     	mov	w1, w8
     364: 2a1103e2     	mov	w2, w17
     368: 14000006     	b	0x380 <conv2d_im2col+0x380>
     36c: 6b14001f     	cmp	w0, w20
     370: 11000400     	add	w0, w0, #0x1
     374: 0b180042     	add	w2, w2, w24
     378: 0b180021     	add	w1, w1, w24
     37c: 54fffe60     	b.eq	0x348 <conv2d_im2col+0x348>
     380: 7100331f     	cmp	w24, #0xc
     384: 540000e3     	b.lo	0x3a0 <conv2d_im2col+0x3a0>
     388: 1b007f09     	mul	w9, w24, w0
     38c: 0b090249     	add	w9, w18, w9
     390: 0b0b0123     	add	w3, w9, w11
     394: 6b09007f     	cmp	w3, w9
     398: 1a9fa5a9     	csinc	w9, w13, wzr, ge
     39c: 36000149     	tbz	w9, #0x0, 0x3c4 <conv2d_im2col+0x3c4>
     3a0: aa1f03e5     	mov	x5, xzr
     3a4: 0b050029     	add	w9, w1, w5
     3a8: cb050305     	sub	x5, x24, x5
     3ac: 1b093c83     	madd	w3, w4, w9, w15
     3b0: f10004a5     	subs	x5, x5, #0x1
     3b4: b823daff     	str	wzr, [x23, w3, sxtw #2]
     3b8: 0b040063     	add	w3, w3, w4
     3bc: 54ffffa1     	b.ne	0x3b0 <conv2d_im2col+0x3b0>
     3c0: 17ffffeb     	b	0x36c <conv2d_im2col+0x36c>
     3c4: 2a0203e3     	mov	w3, w2
     3c8: 927d7305     	and	x5, x24, #0xfffffff8
     3cc: 8b23cae9     	add	x9, x23, w3, sxtw #2
     3d0: f10020a5     	subs	x5, x5, #0x8
     3d4: 11002063     	add	w3, w3, #0x8
     3d8: ad000120     	stp	q0, q0, [x9]
     3dc: 54ffff81     	b.ne	0x3cc <conv2d_im2col+0x3cc>
     3e0: eb1801df     	cmp	x14, x24
     3e4: 927d7305     	and	x5, x24, #0xfffffff8
     3e8: 54fffc20     	b.eq	0x36c <conv2d_im2col+0x36c>
     3ec: 17ffffee     	b	0x3a4 <conv2d_im2col+0x3a4>
     3f0: d100070b     	sub	x11, x24, #0x1
     3f4: 6f00e400     	movi	v0.2d, #0000000000000000
     3f8: 1b187d2c     	mul	w12, w9, w24
     3fc: f2607d7f     	tst	x11, #0xffffffff00000000
     400: 2a1f03e8     	mov	w8, wzr
     404: 2a1f03ea     	mov	w10, wzr
     408: 7a410880     	ccmp	w4, #0x1, #0x0, eq
     40c: 927d730e     	and	x14, x24, #0xfffffff8
     410: 1a9f07ed     	cset	w13, ne
     414: 14000005     	b	0x428 <conv2d_im2col+0x428>
     418: 1100054a     	add	w10, w10, #0x1
     41c: 0b0c0108     	add	w8, w8, w12
     420: 6b07015f     	cmp	w10, w7
     424: 54000d60     	b.eq	0x5d0 <conv2d_im2col+0x5d0>
     428: 1b0a7d90     	mul	w16, w12, w10
     42c: 2a1f03ef     	mov	w15, wzr
     430: 2a0803f1     	mov	w17, w8
     434: 14000005     	b	0x448 <conv2d_im2col+0x448>
     438: 110005ef     	add	w15, w15, #0x1
     43c: 11000631     	add	w17, w17, #0x1
     440: 6b0401ff     	cmp	w15, w4
     444: 54fffea0     	b.eq	0x418 <conv2d_im2col+0x418>
     448: 2a1f03e0     	mov	w0, wzr
     44c: 0b0f0212     	add	w18, w16, w15
     450: 2a0803e1     	mov	w1, w8
     454: 2a1103e2     	mov	w2, w17
     458: 14000006     	b	0x470 <conv2d_im2col+0x470>
     45c: 6b14001f     	cmp	w0, w20
     460: 11000400     	add	w0, w0, #0x1
     464: 0b180042     	add	w2, w2, w24
     468: 0b180021     	add	w1, w1, w24
     46c: 54fffe60     	b.eq	0x438 <conv2d_im2col+0x438>
     470: 7100331f     	cmp	w24, #0xc
     474: 540000e3     	b.lo	0x490 <conv2d_im2col+0x490>
     478: 1b007f09     	mul	w9, w24, w0
     47c: 0b090249     	add	w9, w18, w9
     480: 0b0b0123     	add	w3, w9, w11
     484: 6b09007f     	cmp	w3, w9
     488: 1a9fa5a9     	csinc	w9, w13, wzr, ge
     48c: 36000149     	tbz	w9, #0x0, 0x4b4 <conv2d_im2col+0x4b4>
     490: aa1f03e5     	mov	x5, xzr
     494: 0b050029     	add	w9, w1, w5
     498: cb050305     	sub	x5, x24, x5
     49c: 1b093c83     	madd	w3, w4, w9, w15
     4a0: f10004a5     	subs	x5, x5, #0x1
     4a4: b823daff     	str	wzr, [x23, w3, sxtw #2]
     4a8: 0b040063     	add	w3, w3, w4
     4ac: 54ffffa1     	b.ne	0x4a0 <conv2d_im2col+0x4a0>
     4b0: 17ffffeb     	b	0x45c <conv2d_im2col+0x45c>
     4b4: 2a0203e3     	mov	w3, w2
     4b8: 927d7305     	and	x5, x24, #0xfffffff8
     4bc: 8b23cae9     	add	x9, x23, w3, sxtw #2
     4c0: f10020a5     	subs	x5, x5, #0x8
     4c4: 11002063     	add	w3, w3, #0x8
     4c8: ad000120     	stp	q0, q0, [x9]
     4cc: 54ffff81     	b.ne	0x4bc <conv2d_im2col+0x4bc>
     4d0: eb1801df     	cmp	x14, x24
     4d4: 927d7305     	and	x5, x24, #0xfffffff8
     4d8: 54fffc20     	b.eq	0x45c <conv2d_im2col+0x45c>
     4dc: 17ffffee     	b	0x494 <conv2d_im2col+0x494>
     4e0: d100070b     	sub	x11, x24, #0x1
     4e4: 6f00e400     	movi	v0.2d, #0000000000000000
     4e8: 1b187d2c     	mul	w12, w9, w24
     4ec: f2607d7f     	tst	x11, #0xffffffff00000000
     4f0: 2a1f03e8     	mov	w8, wzr
     4f4: 2a1f03ea     	mov	w10, wzr
     4f8: 7a410880     	ccmp	w4, #0x1, #0x0, eq
     4fc: 927d730e     	and	x14, x24, #0xfffffff8
     500: 1a9f07ed     	cset	w13, ne
     504: 14000005     	b	0x518 <conv2d_im2col+0x518>
     508: 1100054a     	add	w10, w10, #0x1
     50c: 0b0c0108     	add	w8, w8, w12
     510: 6b07015f     	cmp	w10, w7
     514: 540005e0     	b.eq	0x5d0 <conv2d_im2col+0x5d0>
     518: 1b0a7d90     	mul	w16, w12, w10
     51c: 2a1f03ef     	mov	w15, wzr
     520: 2a0803f1     	mov	w17, w8
     524: 14000005     	b	0x538 <conv2d_im2col+0x538>
     528: 110005ef     	add	w15, w15, #0x1
     52c: 11000631     	add	w17, w17, #0x1
     530: 6b0401ff     	cmp	w15, w4
     534: 54fffea0     	b.eq	0x508 <conv2d_im2col+0x508>
     538: 2a1f03e0     	mov	w0, wzr
     53c: 0b0f0212     	add	w18, w16, w15
     540: 2a0803e1     	mov	w1, w8
     544: 2a1103e2     	mov	w2, w17
     548: 14000006     	b	0x560 <conv2d_im2col+0x560>
     54c: 6b14001f     	cmp	w0, w20
     550: 11000400     	add	w0, w0, #0x1
     554: 0b180042     	add	w2, w2, w24
     558: 0b180021     	add	w1, w1, w24
     55c: 54fffe60     	b.eq	0x528 <conv2d_im2col+0x528>
     560: 7100331f     	cmp	w24, #0xc
     564: 540000e3     	b.lo	0x580 <conv2d_im2col+0x580>
     568: 1b007f09     	mul	w9, w24, w0
     56c: 0b090249     	add	w9, w18, w9
     570: 0b0b0123     	add	w3, w9, w11
     574: 6b09007f     	cmp	w3, w9
     578: 1a9fa5a9     	csinc	w9, w13, wzr, ge
     57c: 36000149     	tbz	w9, #0x0, 0x5a4 <conv2d_im2col+0x5a4>
     580: aa1f03e5     	mov	x5, xzr
     584: 0b050029     	add	w9, w1, w5
     588: cb050305     	sub	x5, x24, x5
     58c: 1b093c83     	madd	w3, w4, w9, w15
     590: f10004a5     	subs	x5, x5, #0x1
     594: b823daff     	str	wzr, [x23, w3, sxtw #2]
     598: 0b040063     	add	w3, w3, w4
     59c: 54ffffa1     	b.ne	0x590 <conv2d_im2col+0x590>
     5a0: 17ffffeb     	b	0x54c <conv2d_im2col+0x54c>
     5a4: 2a0203e3     	mov	w3, w2
     5a8: 927d7305     	and	x5, x24, #0xfffffff8
     5ac: 8b23cae9     	add	x9, x23, w3, sxtw #2
     5b0: f10020a5     	subs	x5, x5, #0x8
     5b4: 11002063     	add	w3, w3, #0x8
     5b8: ad000120     	stp	q0, q0, [x9]
     5bc: 54ffff81     	b.ne	0x5ac <conv2d_im2col+0x5ac>
     5c0: eb1801df     	cmp	x14, x24
     5c4: 927d7305     	and	x5, x24, #0xfffffff8
     5c8: 54fffc20     	b.eq	0x54c <conv2d_im2col+0x54c>
     5cc: 17ffffee     	b	0x584 <conv2d_im2col+0x584>
     5d0: a94d4ff4     	ldp	x20, x19, [sp, #0xd0]
     5d4: a94c57f6     	ldp	x22, x21, [sp, #0xc0]
     5d8: a94b5ff8     	ldp	x24, x23, [sp, #0xb0]
     5dc: a94a67fa     	ldp	x26, x25, [sp, #0xa0]
     5e0: a9496ffc     	ldp	x28, x27, [sp, #0x90]
     5e4: a9487bfd     	ldp	x29, x30, [sp, #0x80]
     5e8: 910383ff     	add	sp, sp, #0xe0
     5ec: d65f03c0     	ret
