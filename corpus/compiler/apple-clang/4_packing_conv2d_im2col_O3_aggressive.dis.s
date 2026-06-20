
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
      20: b9005be7     	str	w7, [sp, #0x58]
      24: 5400464b     	b.lt	0x8ec <conv2d_im2col+0x8ec>
      28: 7100049f     	cmp	w4, #0x1
      2c: 5400460b     	b.lt	0x8ec <conv2d_im2col+0x8ec>
      30: b9405be9     	ldr	w9, [sp, #0x58]
      34: 4b050028     	sub	w8, w1, w5
      38: 1ac90d07     	sdiv	w7, w8, w9
      3c: 4b060048     	sub	w8, w2, w6
      40: 1ac90d08     	sdiv	w8, w8, w9
      44: 2a0800e9     	orr	w9, w7, w8
      48: 37f84529     	tbnz	w9, #0x1f, 0x8ec <conv2d_im2col+0x8ec>
      4c: f9407bf3     	ldr	x19, [sp, #0xf0]
      50: 7100007f     	cmp	w3, #0x0
      54: 110004e9     	add	w9, w7, #0x1
      58: 11000519     	add	w25, w8, #0x1
      5c: b90017e9     	str	w9, [sp, #0x14]
      60: 54000a6d     	b.le	0x1ac <conv2d_im2col+0x1ac>
      64: 710000bf     	cmp	w5, #0x0
      68: 54000ded     	b.le	0x224 <conv2d_im2col+0x224>
      6c: 710000df     	cmp	w6, #0x0
      70: 5400178d     	b.le	0x360 <conv2d_im2col+0x360>
      74: a94e33ed     	ldp	x13, x12, [sp, #0xe0]
      78: 710030df     	cmp	w6, #0xc
      7c: 2a0603e9     	mov	w9, w6
      80: b90013e0     	str	w0, [sp, #0x10]
      84: b9007fe4     	str	w4, [sp, #0x7c]
      88: b9004fe7     	str	w7, [sp, #0x4c]
      8c: a906cff9     	stp	x25, x19, [sp, #0x68]
      90: 54001a42     	b.hs	0x3d8 <conv2d_im2col+0x3d8>
      94: b9405be8     	ldr	w8, [sp, #0x58]
      98: 1b037ccf     	mul	w15, w6, w3
      9c: 2a1f03eb     	mov	w11, wzr
      a0: 1b027c70     	mul	w16, w3, w2
      a4: 1b037d11     	mul	w17, w8, w3
      a8: 1b057df2     	mul	w18, w15, w5
      ac: 1b017e00     	mul	w0, w16, w1
      b0: 1b027e21     	mul	w1, w17, w2
      b4: 2a1f03e2     	mov	w2, wzr
      b8: b94017ea     	ldr	w10, [sp, #0x14]
      bc: 2a1f03e8     	mov	w8, wzr
      c0: 1b0a7c46     	mul	w6, w2, w10
      c4: 2a1f03ea     	mov	w10, wzr
      c8: 2a1f03e7     	mov	w7, wzr
      cc: 2a0b03f3     	mov	w19, w11
      d0: 0b0600ee     	add	w14, w7, w6
      d4: aa1f03f4     	mov	x20, xzr
      d8: 2a1303f6     	mov	w22, w19
      dc: 1b197dd5     	mul	w21, w14, w25
      e0: 2f00e400     	movi	d0, #0000000000000000
      e4: 2a1f03f7     	mov	w23, wzr
      e8: 2a1603f8     	mov	w24, w22
      ec: 2a0803f9     	mov	w25, w8
      f0: 2a1f03fa     	mov	w26, wzr
      f4: 2a1803fb     	mov	w27, w24
      f8: 2a1903fc     	mov	w28, w25
      fc: 2a1b03fd     	mov	w29, w27
     100: 2a1c03fe     	mov	w30, w28
     104: aa0903ee     	mov	x14, x9
     108: bc7dd9a1     	ldr	s1, [x13, w29, sxtw #2]
     10c: bc7ed982     	ldr	s2, [x12, w30, sxtw #2]
     110: f10005ce     	subs	x14, x14, #0x1
     114: 0b0303de     	add	w30, w30, w3
     118: 0b0303bd     	add	w29, w29, w3
     11c: 1f010040     	fmadd	s0, s2, s1, s0
     120: 54ffff41     	b.ne	0x108 <conv2d_im2col+0x108>
     124: 1100075a     	add	w26, w26, #0x1
     128: 0b0f039c     	add	w28, w28, w15
     12c: 0b10037b     	add	w27, w27, w16
     130: 6b05035f     	cmp	w26, w5
     134: 54fffe41     	b.ne	0xfc <conv2d_im2col+0xfc>
     138: 110006f7     	add	w23, w23, #0x1
     13c: 11000739     	add	w25, w25, #0x1
     140: 11000718     	add	w24, w24, #0x1
     144: 6b0302ff     	cmp	w23, w3
     148: 54fffd41     	b.ne	0xf0 <conv2d_im2col+0xf0>
     14c: b9407ff7     	ldr	w23, [sp, #0x7c]
     150: 0b1402ae     	add	w14, w21, w20
     154: 91000694     	add	x20, x20, #0x1
     158: a946e3f9     	ldp	x25, x24, [sp, #0x68]
     15c: 0b1102d6     	add	w22, w22, w17
     160: 1b1729ce     	madd	w14, w14, w23, w10
     164: eb19029f     	cmp	x20, x25
     168: bc2edb00     	str	s0, [x24, w14, sxtw #2]
     16c: 54fffba1     	b.ne	0xe0 <conv2d_im2col+0xe0>
     170: b9404fee     	ldr	w14, [sp, #0x4c]
     174: 0b010273     	add	w19, w19, w1
     178: 6b0e00ff     	cmp	w7, w14
     17c: 110004e7     	add	w7, w7, #0x1
     180: 54fffa81     	b.ne	0xd0 <conv2d_im2col+0xd0>
     184: 1100054a     	add	w10, w10, #0x1
     188: 0b120108     	add	w8, w8, w18
     18c: 6b17015f     	cmp	w10, w23
     190: 54fff9c1     	b.ne	0xc8 <conv2d_im2col+0xc8>
     194: b94013e8     	ldr	w8, [sp, #0x10]
     198: 11000442     	add	w2, w2, #0x1
     19c: 0b00016b     	add	w11, w11, w0
     1a0: 6b08005f     	cmp	w2, w8
     1a4: 54fff8a1     	b.ne	0xb8 <conv2d_im2col+0xb8>
     1a8: 140001d1     	b	0x8ec <conv2d_im2col+0x8ec>
     1ac: 71002f3f     	cmp	w25, #0xb
     1b0: 54000768     	b.hi	0x29c <conv2d_im2col+0x29c>
     1b4: 1b197c8a     	mul	w10, w4, w25
     1b8: b94017e9     	ldr	w9, [sp, #0x14]
     1bc: 2a1f03e8     	mov	w8, wzr
     1c0: 2a1f03ec     	mov	w12, wzr
     1c4: 1b097d4b     	mul	w11, w10, w9
     1c8: 2a1f03ed     	mov	w13, wzr
     1cc: 2a0803ee     	mov	w14, w8
     1d0: 2a1f03ef     	mov	w15, wzr
     1d4: 2a0e03f0     	mov	w16, w14
     1d8: 2a1003e9     	mov	w9, w16
     1dc: aa1903f1     	mov	x17, x25
     1e0: f1000631     	subs	x17, x17, #0x1
     1e4: b829da7f     	str	wzr, [x19, w9, sxtw #2]
     1e8: 0b040129     	add	w9, w9, w4
     1ec: 54ffffa1     	b.ne	0x1e0 <conv2d_im2col+0x1e0>
     1f0: 6b0701ff     	cmp	w15, w7
     1f4: 110005ef     	add	w15, w15, #0x1
     1f8: 0b0a0210     	add	w16, w16, w10
     1fc: 54fffee1     	b.ne	0x1d8 <conv2d_im2col+0x1d8>
     200: 110005ad     	add	w13, w13, #0x1
     204: 110005ce     	add	w14, w14, #0x1
     208: 6b0401bf     	cmp	w13, w4
     20c: 54fffe21     	b.ne	0x1d0 <conv2d_im2col+0x1d0>
     210: 1100058c     	add	w12, w12, #0x1
     214: 0b0b0108     	add	w8, w8, w11
     218: 6b00019f     	cmp	w12, w0
     21c: 54fffd61     	b.ne	0x1c8 <conv2d_im2col+0x1c8>
     220: 140001b3     	b	0x8ec <conv2d_im2col+0x8ec>
     224: 71002f3f     	cmp	w25, #0xb
     228: 54001f88     	b.hi	0x618 <conv2d_im2col+0x618>
     22c: 1b197c8a     	mul	w10, w4, w25
     230: b94017e9     	ldr	w9, [sp, #0x14]
     234: 2a1f03e8     	mov	w8, wzr
     238: 2a1f03ec     	mov	w12, wzr
     23c: 1b097d4b     	mul	w11, w10, w9
     240: 2a1f03ed     	mov	w13, wzr
     244: 2a0803ee     	mov	w14, w8
     248: 2a1f03ef     	mov	w15, wzr
     24c: 2a0e03f0     	mov	w16, w14
     250: 2a1003e9     	mov	w9, w16
     254: aa1903f1     	mov	x17, x25
     258: f1000631     	subs	x17, x17, #0x1
     25c: b829da7f     	str	wzr, [x19, w9, sxtw #2]
     260: 0b040129     	add	w9, w9, w4
     264: 54ffffa1     	b.ne	0x258 <conv2d_im2col+0x258>
     268: 6b0701ff     	cmp	w15, w7
     26c: 110005ef     	add	w15, w15, #0x1
     270: 0b0a0210     	add	w16, w16, w10
     274: 54fffee1     	b.ne	0x250 <conv2d_im2col+0x250>
     278: 110005ad     	add	w13, w13, #0x1
     27c: 110005ce     	add	w14, w14, #0x1
     280: 6b0401bf     	cmp	w13, w4
     284: 54fffe21     	b.ne	0x248 <conv2d_im2col+0x248>
     288: 1100058c     	add	w12, w12, #0x1
     28c: 0b0b0108     	add	w8, w8, w11
     290: 6b00019f     	cmp	w12, w0
     294: 54fffd61     	b.ne	0x240 <conv2d_im2col+0x240>
     298: 14000195     	b	0x8ec <conv2d_im2col+0x8ec>
     29c: 7100049f     	cmp	w4, #0x1
     2a0: 540021e1     	b.ne	0x6dc <conv2d_im2col+0x6dc>
     2a4: d1000728     	sub	x8, x25, #0x1
     2a8: d360fd09     	lsr	x9, x8, #32
     2ac: b5002189     	cbnz	x9, 0x6dc <conv2d_im2col+0x6dc>
     2b0: b94017e9     	ldr	w9, [sp, #0x14]
     2b4: 6f00e400     	movi	v0.2d, #0000000000000000
     2b8: 2a1f03ea     	mov	w10, wzr
     2bc: 2a1f03eb     	mov	w11, wzr
     2c0: 927d732d     	and	x13, x25, #0xfffffff8
     2c4: 1b197d2c     	mul	w12, w9, w25
     2c8: 14000005     	b	0x2dc <conv2d_im2col+0x2dc>
     2cc: 1100056b     	add	w11, w11, #0x1
     2d0: 0b0c014a     	add	w10, w10, w12
     2d4: 6b00017f     	cmp	w11, w0
     2d8: 540030a0     	b.eq	0x8ec <conv2d_im2col+0x8ec>
     2dc: 1b0b7d8e     	mul	w14, w12, w11
     2e0: 2a1f03ef     	mov	w15, wzr
     2e4: 2a0a03f0     	mov	w16, w10
     2e8: 14000005     	b	0x2fc <conv2d_im2col+0x2fc>
     2ec: 6b0701ff     	cmp	w15, w7
     2f0: 110005ef     	add	w15, w15, #0x1
     2f4: 0b190210     	add	w16, w16, w25
     2f8: 54fffea0     	b.eq	0x2cc <conv2d_im2col+0x2cc>
     2fc: 1b0f7f29     	mul	w9, w25, w15
     300: 0b0901c9     	add	w9, w14, w9
     304: 0b080131     	add	w17, w9, w8
     308: 6b09023f     	cmp	w17, w9
     30c: 2a1003e9     	mov	w9, w16
     310: aa0d03f1     	mov	x17, x13
     314: 5400006a     	b.ge	0x320 <conv2d_im2col+0x320>
     318: aa1f03f1     	mov	x17, xzr
     31c: 14000009     	b	0x340 <conv2d_im2col+0x340>
     320: 8b29ca72     	add	x18, x19, w9, sxtw #2
     324: f1002231     	subs	x17, x17, #0x8
     328: 11002129     	add	w9, w9, #0x8
     32c: ad000240     	stp	q0, q0, [x18]
     330: 54ffff81     	b.ne	0x320 <conv2d_im2col+0x320>
     334: eb1901bf     	cmp	x13, x25
     338: aa0d03f1     	mov	x17, x13
     33c: 54fffd80     	b.eq	0x2ec <conv2d_im2col+0x2ec>
     340: 0b110209     	add	w9, w16, w17
     344: cb110331     	sub	x17, x25, x17
     348: 1b097c89     	mul	w9, w4, w9
     34c: f1000631     	subs	x17, x17, #0x1
     350: b829da7f     	str	wzr, [x19, w9, sxtw #2]
     354: 0b040129     	add	w9, w9, w4
     358: 54ffffa1     	b.ne	0x34c <conv2d_im2col+0x34c>
     35c: 17ffffe4     	b	0x2ec <conv2d_im2col+0x2ec>
     360: 71002f3f     	cmp	w25, #0xb
     364: 54001f48     	b.hi	0x74c <conv2d_im2col+0x74c>
     368: 1b197c8a     	mul	w10, w4, w25
     36c: b94017e9     	ldr	w9, [sp, #0x14]
     370: 2a1f03e8     	mov	w8, wzr
     374: 2a1f03ec     	mov	w12, wzr
     378: 1b097d4b     	mul	w11, w10, w9
     37c: 2a1f03ed     	mov	w13, wzr
     380: 2a0803ee     	mov	w14, w8
     384: 2a1f03ef     	mov	w15, wzr
     388: 2a0e03f0     	mov	w16, w14
     38c: 2a1003e9     	mov	w9, w16
     390: aa1903f1     	mov	x17, x25
     394: f1000631     	subs	x17, x17, #0x1
     398: b829da7f     	str	wzr, [x19, w9, sxtw #2]
     39c: 0b040129     	add	w9, w9, w4
     3a0: 54ffffa1     	b.ne	0x394 <conv2d_im2col+0x394>
     3a4: 6b0701ff     	cmp	w15, w7
     3a8: 110005ef     	add	w15, w15, #0x1
     3ac: 0b0a0210     	add	w16, w16, w10
     3b0: 54fffee1     	b.ne	0x38c <conv2d_im2col+0x38c>
     3b4: 110005ad     	add	w13, w13, #0x1
     3b8: 110005ce     	add	w14, w14, #0x1
     3bc: 6b0401bf     	cmp	w13, w4
     3c0: 54fffe21     	b.ne	0x384 <conv2d_im2col+0x384>
     3c4: 1100058c     	add	w12, w12, #0x1
     3c8: 0b0b0108     	add	w8, w8, w11
     3cc: 6b00019f     	cmp	w12, w0
     3d0: 54fffd61     	b.ne	0x37c <conv2d_im2col+0x37c>
     3d4: 14000146     	b	0x8ec <conv2d_im2col+0x8ec>
     3d8: b9405be8     	ldr	w8, [sp, #0x58]
     3dc: 1b017c4e     	mul	w14, w2, w1
     3e0: d1000521     	sub	x1, x9, #0x1
     3e4: 1b057cd0     	mul	w16, w6, w5
     3e8: d360fc34     	lsr	x20, x1, #32
     3ec: aa1f03ea     	mov	x10, xzr
     3f0: 1b027d0f     	mul	w15, w8, w2
     3f4: 2a0803e8     	mov	w8, w8
     3f8: 927d6d2b     	and	x11, x9, #0x7ffffff8
     3fc: f9002be8     	str	x8, [sp, #0x50]
     400: f90003ee     	str	x14, [sp]
     404: f90013ef     	str	x15, [sp, #0x20]
     408: 29037ff0     	stp	w16, wzr, [sp, #0x18]
     40c: 14000009     	b	0x430 <conv2d_im2col+0x430>
     410: a9402bee     	ldp	x14, x10, [sp]
     414: b94013e8     	ldr	w8, [sp, #0x10]
     418: 9100054a     	add	x10, x10, #0x1
     41c: 6b08015f     	cmp	w10, w8
     420: b9401fe8     	ldr	w8, [sp, #0x1c]
     424: 0b0e0108     	add	w8, w8, w14
     428: b9001fe8     	str	w8, [sp, #0x1c]
     42c: 54002600     	b.eq	0x8ec <conv2d_im2col+0x8ec>
     430: 9b0e7d48     	mul	x8, x10, x14
     434: 2a1f03e7     	mov	w7, wzr
     438: 2a1f03e4     	mov	w4, wzr
     43c: f90007ea     	str	x10, [sp, #0x8]
     440: f9001be8     	str	x8, [sp, #0x30]
     444: b94017e8     	ldr	w8, [sp, #0x14]
     448: 1b087d48     	mul	w8, w10, w8
     44c: b9002fe8     	str	w8, [sp, #0x2c]
     450: 14000006     	b	0x468 <conv2d_im2col+0x468>
     454: b9401bf0     	ldr	w16, [sp, #0x18]
     458: 11000484     	add	w4, w4, #0x1
     45c: 6b0a009f     	cmp	w4, w10
     460: 0b1000e7     	add	w7, w7, w16
     464: 54fffd60     	b.eq	0x410 <conv2d_im2col+0x410>
     468: 1b047e1b     	mul	w27, w16, w4
     46c: b9401ffa     	ldr	w26, [sp, #0x1c]
     470: aa1f03ee     	mov	x14, xzr
     474: 14000009     	b	0x498 <conv2d_im2col+0x498>
     478: b9404fe8     	ldr	w8, [sp, #0x4c]
     47c: f94023ee     	ldr	x14, [sp, #0x40]
     480: f94013ef     	ldr	x15, [sp, #0x20]
     484: b9403ffa     	ldr	w26, [sp, #0x3c]
     488: 6b0801df     	cmp	w14, w8
     48c: 910005ce     	add	x14, x14, #0x1
     490: 0b0f035a     	add	w26, w26, w15
     494: 54fffe00     	b.eq	0x454 <conv2d_im2col+0x454>
     498: f9401be8     	ldr	x8, [sp, #0x30]
     49c: aa1f03fe     	mov	x30, xzr
     4a0: f90023ee     	str	x14, [sp, #0x40]
     4a4: 9b0f21c8     	madd	x8, x14, x15, x8
     4a8: b9003ffa     	str	w26, [sp, #0x3c]
     4ac: f90033e8     	str	x8, [sp, #0x60]
     4b0: b9402fe8     	ldr	w8, [sp, #0x2c]
     4b4: 0b0801c8     	add	w8, w14, w8
     4b8: 1b197d08     	mul	w8, w8, w25
     4bc: b9005fe8     	str	w8, [sp, #0x5c]
     4c0: 1400000c     	b	0x4f0 <conv2d_im2col+0x4f0>
     4c4: b9405fe8     	ldr	w8, [sp, #0x5c]
     4c8: b9407fea     	ldr	w10, [sp, #0x7c]
     4cc: a946bbf9     	ldp	x25, x14, [sp, #0x68]
     4d0: 0b1e0108     	add	w8, w8, w30
     4d4: 910007de     	add	x30, x30, #0x1
     4d8: 1b0a1108     	madd	w8, w8, w10, w4
     4dc: eb1903df     	cmp	x30, x25
     4e0: bc28d9c0     	str	s0, [x14, w8, sxtw #2]
     4e4: b9405be8     	ldr	w8, [sp, #0x58]
     4e8: 0b08035a     	add	w26, w26, w8
     4ec: 54fffc60     	b.eq	0x478 <conv2d_im2col+0x478>
     4f0: f9402be8     	ldr	x8, [sp, #0x50]
     4f4: 2f00e400     	movi	d0, #0000000000000000
     4f8: f94033ea     	ldr	x10, [sp, #0x60]
     4fc: 2a1f03e0     	mov	w0, wzr
     500: 2a1a03f5     	mov	w21, w26
     504: 1b082bd0     	madd	w16, w30, w8, w10
     508: 2a0703ea     	mov	w10, w7
     50c: 14000006     	b	0x524 <conv2d_im2col+0x524>
     510: 11000400     	add	w0, w0, #0x1
     514: 110006b5     	add	w21, w21, #0x1
     518: 1100054a     	add	w10, w10, #0x1
     51c: 6b03001f     	cmp	w0, w3
     520: 54fffd20     	b.eq	0x4c4 <conv2d_im2col+0x4c4>
     524: 2a1f03f9     	mov	w25, wzr
     528: 0b100008     	add	w8, w0, w16
     52c: 0b000372     	add	w18, w27, w0
     530: 2a1a03ef     	mov	w15, w26
     534: 2a0703f3     	mov	w19, w7
     538: 2a0a03fc     	mov	w28, w10
     53c: 2a1503f8     	mov	w24, w21
     540: 14000008     	b	0x560 <conv2d_im2col+0x560>
     544: 11000739     	add	w25, w25, #0x1
     548: 0b020318     	add	w24, w24, w2
     54c: 0b06039c     	add	w28, w28, w6
     550: 6b05033f     	cmp	w25, w5
     554: 0b060273     	add	w19, w19, w6
     558: 0b0201ef     	add	w15, w15, w2
     55c: 54fffda0     	b.eq	0x510 <conv2d_im2col+0x510>
     560: 1b064b2e     	madd	w14, w25, w6, w18
     564: 1b022336     	madd	w22, w25, w2, w8
     568: 0b0101d7     	add	w23, w14, w1
     56c: 6b0e02ff     	cmp	w23, w14
     570: 0b0102ce     	add	w14, w22, w1
     574: 7a41a860     	ccmp	w3, #0x1, #0x0, ge
     578: 7a5601c8     	ccmp	w14, w22, #0x8, eq
     57c: fa40aa80     	ccmp	x20, #0x0, #0x0, ge
     580: 54000301     	b.ne	0x5e0 <conv2d_im2col+0x5e0>
     584: 6f00e401     	movi	v1.2d, #0000000000000000
     588: 6f00e402     	movi	v2.2d, #0000000000000000
     58c: 2a1c03f7     	mov	w23, w28
     590: 2a1803fd     	mov	w29, w24
     594: aa0b03f6     	mov	x22, x11
     598: 6e040401     	mov	v1.s[0], v0.s[0]
     59c: 8b3dc9ae     	add	x14, x13, w29, sxtw #2
     5a0: 8b37c991     	add	x17, x12, w23, sxtw #2
     5a4: f10022d6     	subs	x22, x22, #0x8
     5a8: 110023bd     	add	w29, w29, #0x8
     5ac: 110022f7     	add	w23, w23, #0x8
     5b0: ad400dc0     	ldp	q0, q3, [x14]
     5b4: ad401624     	ldp	q4, q5, [x17]
     5b8: 4e20cc81     	fmla	v1.4s, v4.4s, v0.4s
     5bc: 4e23cca2     	fmla	v2.4s, v5.4s, v3.4s
     5c0: 54fffee1     	b.ne	0x59c <conv2d_im2col+0x59c>
     5c4: 4e21d440     	fadd	v0.4s, v2.4s, v1.4s
     5c8: eb09017f     	cmp	x11, x9
     5cc: aa0b03ee     	mov	x14, x11
     5d0: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     5d4: 7e30d800     	faddp	s0, v0.2s
     5d8: 54fffb60     	b.eq	0x544 <conv2d_im2col+0x544>
     5dc: 14000002     	b	0x5e4 <conv2d_im2col+0x5e4>
     5e0: aa1f03ee     	mov	x14, xzr
     5e4: 0b0e0271     	add	w17, w19, w14
     5e8: 0b0e01f7     	add	w23, w15, w14
     5ec: cb0e013d     	sub	x29, x9, x14
     5f0: 1b110076     	madd	w22, w3, w17, w0
     5f4: 1b170077     	madd	w23, w3, w23, w0
     5f8: bc77d9a1     	ldr	s1, [x13, w23, sxtw #2]
     5fc: bc76d982     	ldr	s2, [x12, w22, sxtw #2]
     600: f10007bd     	subs	x29, x29, #0x1
     604: 0b0302d6     	add	w22, w22, w3
     608: 0b0302f7     	add	w23, w23, w3
     60c: 1f010040     	fmadd	s0, s2, s1, s0
     610: 54ffff41     	b.ne	0x5f8 <conv2d_im2col+0x5f8>
     614: 17ffffcc     	b	0x544 <conv2d_im2col+0x544>
     618: 7100049f     	cmp	w4, #0x1
     61c: 54000fa1     	b.ne	0x810 <conv2d_im2col+0x810>
     620: d1000728     	sub	x8, x25, #0x1
     624: d360fd09     	lsr	x9, x8, #32
     628: b5000f49     	cbnz	x9, 0x810 <conv2d_im2col+0x810>
     62c: b94017e9     	ldr	w9, [sp, #0x14]
     630: 6f00e400     	movi	v0.2d, #0000000000000000
     634: 2a1f03ea     	mov	w10, wzr
     638: 2a1f03eb     	mov	w11, wzr
     63c: 927d732d     	and	x13, x25, #0xfffffff8
     640: 1b197d2c     	mul	w12, w9, w25
     644: 14000005     	b	0x658 <conv2d_im2col+0x658>
     648: 1100056b     	add	w11, w11, #0x1
     64c: 0b0c014a     	add	w10, w10, w12
     650: 6b00017f     	cmp	w11, w0
     654: 540014c0     	b.eq	0x8ec <conv2d_im2col+0x8ec>
     658: 1b0b7d8e     	mul	w14, w12, w11
     65c: 2a1f03ef     	mov	w15, wzr
     660: 2a0a03f0     	mov	w16, w10
     664: 14000005     	b	0x678 <conv2d_im2col+0x678>
     668: 6b0701ff     	cmp	w15, w7
     66c: 110005ef     	add	w15, w15, #0x1
     670: 0b190210     	add	w16, w16, w25
     674: 54fffea0     	b.eq	0x648 <conv2d_im2col+0x648>
     678: 1b0f7f29     	mul	w9, w25, w15
     67c: 0b0901c9     	add	w9, w14, w9
     680: 0b080131     	add	w17, w9, w8
     684: 6b09023f     	cmp	w17, w9
     688: 5400006a     	b.ge	0x694 <conv2d_im2col+0x694>
     68c: aa1f03f1     	mov	x17, xzr
     690: 1400000b     	b	0x6bc <conv2d_im2col+0x6bc>
     694: 2a1003e9     	mov	w9, w16
     698: aa0d03f1     	mov	x17, x13
     69c: 8b29ca72     	add	x18, x19, w9, sxtw #2
     6a0: f1002231     	subs	x17, x17, #0x8
     6a4: 11002129     	add	w9, w9, #0x8
     6a8: ad000240     	stp	q0, q0, [x18]
     6ac: 54ffff81     	b.ne	0x69c <conv2d_im2col+0x69c>
     6b0: eb1901bf     	cmp	x13, x25
     6b4: aa0d03f1     	mov	x17, x13
     6b8: 54fffd80     	b.eq	0x668 <conv2d_im2col+0x668>
     6bc: 0b110209     	add	w9, w16, w17
     6c0: cb110331     	sub	x17, x25, x17
     6c4: 1b097c89     	mul	w9, w4, w9
     6c8: f1000631     	subs	x17, x17, #0x1
     6cc: b829da7f     	str	wzr, [x19, w9, sxtw #2]
     6d0: 0b040129     	add	w9, w9, w4
     6d4: 54ffffa1     	b.ne	0x6c8 <conv2d_im2col+0x6c8>
     6d8: 17ffffe4     	b	0x668 <conv2d_im2col+0x668>
     6dc: 1b197c8a     	mul	w10, w4, w25
     6e0: b94017e9     	ldr	w9, [sp, #0x14]
     6e4: 2a1f03e8     	mov	w8, wzr
     6e8: 2a1f03ec     	mov	w12, wzr
     6ec: 1b097d4b     	mul	w11, w10, w9
     6f0: 2a1f03ed     	mov	w13, wzr
     6f4: 2a0803ee     	mov	w14, w8
     6f8: 2a1f03ef     	mov	w15, wzr
     6fc: 2a0e03f0     	mov	w16, w14
     700: 2a1003e9     	mov	w9, w16
     704: aa1903f1     	mov	x17, x25
     708: f1000631     	subs	x17, x17, #0x1
     70c: b829da7f     	str	wzr, [x19, w9, sxtw #2]
     710: 0b040129     	add	w9, w9, w4
     714: 54ffffa1     	b.ne	0x708 <conv2d_im2col+0x708>
     718: 6b0701ff     	cmp	w15, w7
     71c: 110005ef     	add	w15, w15, #0x1
     720: 0b0a0210     	add	w16, w16, w10
     724: 54fffee1     	b.ne	0x700 <conv2d_im2col+0x700>
     728: 110005ad     	add	w13, w13, #0x1
     72c: 110005ce     	add	w14, w14, #0x1
     730: 6b0401bf     	cmp	w13, w4
     734: 54fffe21     	b.ne	0x6f8 <conv2d_im2col+0x6f8>
     738: 1100058c     	add	w12, w12, #0x1
     73c: 0b0b0108     	add	w8, w8, w11
     740: 6b00019f     	cmp	w12, w0
     744: 54fffd61     	b.ne	0x6f0 <conv2d_im2col+0x6f0>
     748: 14000069     	b	0x8ec <conv2d_im2col+0x8ec>
     74c: 7100049f     	cmp	w4, #0x1
     750: 54000981     	b.ne	0x880 <conv2d_im2col+0x880>
     754: d1000728     	sub	x8, x25, #0x1
     758: d360fd09     	lsr	x9, x8, #32
     75c: b5000929     	cbnz	x9, 0x880 <conv2d_im2col+0x880>
     760: b94017e9     	ldr	w9, [sp, #0x14]
     764: 6f00e400     	movi	v0.2d, #0000000000000000
     768: 2a1f03ea     	mov	w10, wzr
     76c: 2a1f03eb     	mov	w11, wzr
     770: 927d732d     	and	x13, x25, #0xfffffff8
     774: 1b197d2c     	mul	w12, w9, w25
     778: 14000005     	b	0x78c <conv2d_im2col+0x78c>
     77c: 1100056b     	add	w11, w11, #0x1
     780: 0b0c014a     	add	w10, w10, w12
     784: 6b00017f     	cmp	w11, w0
     788: 54000b20     	b.eq	0x8ec <conv2d_im2col+0x8ec>
     78c: 1b0b7d8e     	mul	w14, w12, w11
     790: 2a1f03ef     	mov	w15, wzr
     794: 2a0a03f0     	mov	w16, w10
     798: 14000005     	b	0x7ac <conv2d_im2col+0x7ac>
     79c: 6b0701ff     	cmp	w15, w7
     7a0: 110005ef     	add	w15, w15, #0x1
     7a4: 0b190210     	add	w16, w16, w25
     7a8: 54fffea0     	b.eq	0x77c <conv2d_im2col+0x77c>
     7ac: 1b0f7f29     	mul	w9, w25, w15
     7b0: 0b0901c9     	add	w9, w14, w9
     7b4: 0b080131     	add	w17, w9, w8
     7b8: 6b09023f     	cmp	w17, w9
     7bc: 5400006a     	b.ge	0x7c8 <conv2d_im2col+0x7c8>
     7c0: aa1f03f1     	mov	x17, xzr
     7c4: 1400000b     	b	0x7f0 <conv2d_im2col+0x7f0>
     7c8: 2a1003e9     	mov	w9, w16
     7cc: aa0d03f1     	mov	x17, x13
     7d0: 8b29ca72     	add	x18, x19, w9, sxtw #2
     7d4: f1002231     	subs	x17, x17, #0x8
     7d8: 11002129     	add	w9, w9, #0x8
     7dc: ad000240     	stp	q0, q0, [x18]
     7e0: 54ffff81     	b.ne	0x7d0 <conv2d_im2col+0x7d0>
     7e4: eb1901bf     	cmp	x13, x25
     7e8: aa0d03f1     	mov	x17, x13
     7ec: 54fffd80     	b.eq	0x79c <conv2d_im2col+0x79c>
     7f0: 0b110209     	add	w9, w16, w17
     7f4: cb110331     	sub	x17, x25, x17
     7f8: 1b097c89     	mul	w9, w4, w9
     7fc: f1000631     	subs	x17, x17, #0x1
     800: b829da7f     	str	wzr, [x19, w9, sxtw #2]
     804: 0b040129     	add	w9, w9, w4
     808: 54ffffa1     	b.ne	0x7fc <conv2d_im2col+0x7fc>
     80c: 17ffffe4     	b	0x79c <conv2d_im2col+0x79c>
     810: 1b197c8a     	mul	w10, w4, w25
     814: b94017e9     	ldr	w9, [sp, #0x14]
     818: 2a1f03e8     	mov	w8, wzr
     81c: 2a1f03ec     	mov	w12, wzr
     820: 1b097d4b     	mul	w11, w10, w9
     824: 2a1f03ed     	mov	w13, wzr
     828: 2a0803ee     	mov	w14, w8
     82c: 2a1f03ef     	mov	w15, wzr
     830: 2a0e03f0     	mov	w16, w14
     834: 2a1003e9     	mov	w9, w16
     838: aa1903f1     	mov	x17, x25
     83c: f1000631     	subs	x17, x17, #0x1
     840: b829da7f     	str	wzr, [x19, w9, sxtw #2]
     844: 0b040129     	add	w9, w9, w4
     848: 54ffffa1     	b.ne	0x83c <conv2d_im2col+0x83c>
     84c: 6b0701ff     	cmp	w15, w7
     850: 110005ef     	add	w15, w15, #0x1
     854: 0b0a0210     	add	w16, w16, w10
     858: 54fffee1     	b.ne	0x834 <conv2d_im2col+0x834>
     85c: 110005ad     	add	w13, w13, #0x1
     860: 110005ce     	add	w14, w14, #0x1
     864: 6b0401bf     	cmp	w13, w4
     868: 54fffe21     	b.ne	0x82c <conv2d_im2col+0x82c>
     86c: 1100058c     	add	w12, w12, #0x1
     870: 0b0b0108     	add	w8, w8, w11
     874: 6b00019f     	cmp	w12, w0
     878: 54fffd61     	b.ne	0x824 <conv2d_im2col+0x824>
     87c: 1400001c     	b	0x8ec <conv2d_im2col+0x8ec>
     880: 1b197c8a     	mul	w10, w4, w25
     884: b94017e9     	ldr	w9, [sp, #0x14]
     888: 2a1f03e8     	mov	w8, wzr
     88c: 2a1f03ec     	mov	w12, wzr
     890: 1b097d4b     	mul	w11, w10, w9
     894: 2a1f03ed     	mov	w13, wzr
     898: 2a0803ee     	mov	w14, w8
     89c: 2a1f03ef     	mov	w15, wzr
     8a0: 2a0e03f0     	mov	w16, w14
     8a4: 2a1003e9     	mov	w9, w16
     8a8: aa1903f1     	mov	x17, x25
     8ac: f1000631     	subs	x17, x17, #0x1
     8b0: b829da7f     	str	wzr, [x19, w9, sxtw #2]
     8b4: 0b040129     	add	w9, w9, w4
     8b8: 54ffffa1     	b.ne	0x8ac <conv2d_im2col+0x8ac>
     8bc: 6b0701ff     	cmp	w15, w7
     8c0: 110005ef     	add	w15, w15, #0x1
     8c4: 0b0a0210     	add	w16, w16, w10
     8c8: 54fffee1     	b.ne	0x8a4 <conv2d_im2col+0x8a4>
     8cc: 110005ad     	add	w13, w13, #0x1
     8d0: 110005ce     	add	w14, w14, #0x1
     8d4: 6b0401bf     	cmp	w13, w4
     8d8: 54fffe21     	b.ne	0x89c <conv2d_im2col+0x89c>
     8dc: 1100058c     	add	w12, w12, #0x1
     8e0: 0b0b0108     	add	w8, w8, w11
     8e4: 6b00019f     	cmp	w12, w0
     8e8: 54fffd61     	b.ne	0x894 <conv2d_im2col+0x894>
     8ec: a94d4ff4     	ldp	x20, x19, [sp, #0xd0]
     8f0: a94c57f6     	ldp	x22, x21, [sp, #0xc0]
     8f4: a94b5ff8     	ldp	x24, x23, [sp, #0xb0]
     8f8: a94a67fa     	ldp	x26, x25, [sp, #0xa0]
     8fc: a9496ffc     	ldp	x28, x27, [sp, #0x90]
     900: a9487bfd     	ldp	x29, x30, [sp, #0x80]
     904: 910383ff     	add	sp, sp, #0xe0
     908: d65f03c0     	ret
