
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
      24: 5400474b     	b.lt	0x90c <conv2d_im2col+0x90c>
      28: 7100049f     	cmp	w4, #0x1
      2c: 5400470b     	b.lt	0x90c <conv2d_im2col+0x90c>
      30: b9405be9     	ldr	w9, [sp, #0x58]
      34: 4b050028     	sub	w8, w1, w5
      38: 1ac90d07     	sdiv	w7, w8, w9
      3c: 4b060048     	sub	w8, w2, w6
      40: 1ac90d08     	sdiv	w8, w8, w9
      44: 2a0800e9     	orr	w9, w7, w8
      48: 37f84629     	tbnz	w9, #0x1f, 0x90c <conv2d_im2col+0x90c>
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
      c0: 2a1f03e6     	mov	w6, wzr
      c4: 1b0a7c4a     	mul	w10, w2, w10
      c8: 2a1f03e7     	mov	w7, wzr
      cc: 2a0b03f3     	mov	w19, w11
      d0: 0b0a00ee     	add	w14, w7, w10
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
     11c: 1f020020     	fmadd	s0, s1, s2, s0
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
     160: 1b1719ce     	madd	w14, w14, w23, w6
     164: eb19029f     	cmp	x20, x25
     168: bc2edb00     	str	s0, [x24, w14, sxtw #2]
     16c: 54fffba1     	b.ne	0xe0 <conv2d_im2col+0xe0>
     170: b9404fee     	ldr	w14, [sp, #0x4c]
     174: 0b010273     	add	w19, w19, w1
     178: 6b0e00ff     	cmp	w7, w14
     17c: 110004e7     	add	w7, w7, #0x1
     180: 54fffa81     	b.ne	0xd0 <conv2d_im2col+0xd0>
     184: 110004c6     	add	w6, w6, #0x1
     188: 0b120108     	add	w8, w8, w18
     18c: 6b1700df     	cmp	w6, w23
     190: 54fff9c1     	b.ne	0xc8 <conv2d_im2col+0xc8>
     194: b94013e8     	ldr	w8, [sp, #0x10]
     198: 11000442     	add	w2, w2, #0x1
     19c: 0b00016b     	add	w11, w11, w0
     1a0: 6b08005f     	cmp	w2, w8
     1a4: 54fff8a1     	b.ne	0xb8 <conv2d_im2col+0xb8>
     1a8: 140001d9     	b	0x90c <conv2d_im2col+0x90c>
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
     220: 140001bb     	b	0x90c <conv2d_im2col+0x90c>
     224: 71002f3f     	cmp	w25, #0xb
     228: 54002088     	b.hi	0x638 <conv2d_im2col+0x638>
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
     298: 1400019d     	b	0x90c <conv2d_im2col+0x90c>
     29c: 7100049f     	cmp	w4, #0x1
     2a0: 540022e1     	b.ne	0x6fc <conv2d_im2col+0x6fc>
     2a4: d1000728     	sub	x8, x25, #0x1
     2a8: d360fd09     	lsr	x9, x8, #32
     2ac: b5002289     	cbnz	x9, 0x6fc <conv2d_im2col+0x6fc>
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
     2d8: 540031a0     	b.eq	0x90c <conv2d_im2col+0x90c>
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
     364: 54002048     	b.hi	0x76c <conv2d_im2col+0x76c>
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
     3d4: 1400014e     	b	0x90c <conv2d_im2col+0x90c>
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
     42c: 54002700     	b.eq	0x90c <conv2d_im2col+0x90c>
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
     580: 54000401     	b.ne	0x600 <conv2d_im2col+0x600>
     584: 2a1c03f7     	mov	w23, w28
     588: 2a1803fd     	mov	w29, w24
     58c: aa0b03f6     	mov	x22, x11
     590: 8b3dc9ae     	add	x14, x13, w29, sxtw #2
     594: 8b37c991     	add	x17, x12, w23, sxtw #2
     598: f10022d6     	subs	x22, x22, #0x8
     59c: 110023bd     	add	w29, w29, #0x8
     5a0: 110022f7     	add	w23, w23, #0x8
     5a4: ad401221     	ldp	q1, q4, [x17]
     5a8: ad400dc2     	ldp	q2, q3, [x14]
     5ac: 6e21dc41     	fmul	v1.4s, v2.4s, v1.4s
     5b0: 5e0c0422     	mov	s2, v1.s[1]
     5b4: 1e212800     	fadd	s0, s0, s1
     5b8: 5e140425     	mov	s5, v1.s[2]
     5bc: 5e1c0421     	mov	s1, v1.s[3]
     5c0: 1e222800     	fadd	s0, s0, s2
     5c4: 6e24dc62     	fmul	v2.4s, v3.4s, v4.4s
     5c8: 1e252800     	fadd	s0, s0, s5
     5cc: 5e140443     	mov	s3, v2.s[2]
     5d0: 1e212800     	fadd	s0, s0, s1
     5d4: 5e0c0441     	mov	s1, v2.s[1]
     5d8: 1e222800     	fadd	s0, s0, s2
     5dc: 1e212800     	fadd	s0, s0, s1
     5e0: 5e1c0441     	mov	s1, v2.s[3]
     5e4: 1e232800     	fadd	s0, s0, s3
     5e8: 1e212800     	fadd	s0, s0, s1
     5ec: 54fffd21     	b.ne	0x590 <conv2d_im2col+0x590>
     5f0: eb09017f     	cmp	x11, x9
     5f4: aa0b03ee     	mov	x14, x11
     5f8: 54fffa60     	b.eq	0x544 <conv2d_im2col+0x544>
     5fc: 14000002     	b	0x604 <conv2d_im2col+0x604>
     600: aa1f03ee     	mov	x14, xzr
     604: 0b0e0271     	add	w17, w19, w14
     608: 0b0e01f7     	add	w23, w15, w14
     60c: cb0e013d     	sub	x29, x9, x14
     610: 1b110076     	madd	w22, w3, w17, w0
     614: 1b170077     	madd	w23, w3, w23, w0
     618: bc77d9a1     	ldr	s1, [x13, w23, sxtw #2]
     61c: bc76d982     	ldr	s2, [x12, w22, sxtw #2]
     620: f10007bd     	subs	x29, x29, #0x1
     624: 0b0302d6     	add	w22, w22, w3
     628: 0b0302f7     	add	w23, w23, w3
     62c: 1f020020     	fmadd	s0, s1, s2, s0
     630: 54ffff41     	b.ne	0x618 <conv2d_im2col+0x618>
     634: 17ffffc4     	b	0x544 <conv2d_im2col+0x544>
     638: 7100049f     	cmp	w4, #0x1
     63c: 54000fa1     	b.ne	0x830 <conv2d_im2col+0x830>
     640: d1000728     	sub	x8, x25, #0x1
     644: d360fd09     	lsr	x9, x8, #32
     648: b5000f49     	cbnz	x9, 0x830 <conv2d_im2col+0x830>
     64c: b94017e9     	ldr	w9, [sp, #0x14]
     650: 6f00e400     	movi	v0.2d, #0000000000000000
     654: 2a1f03ea     	mov	w10, wzr
     658: 2a1f03eb     	mov	w11, wzr
     65c: 927d732d     	and	x13, x25, #0xfffffff8
     660: 1b197d2c     	mul	w12, w9, w25
     664: 14000005     	b	0x678 <conv2d_im2col+0x678>
     668: 1100056b     	add	w11, w11, #0x1
     66c: 0b0c014a     	add	w10, w10, w12
     670: 6b00017f     	cmp	w11, w0
     674: 540014c0     	b.eq	0x90c <conv2d_im2col+0x90c>
     678: 1b0b7d8e     	mul	w14, w12, w11
     67c: 2a1f03ef     	mov	w15, wzr
     680: 2a0a03f0     	mov	w16, w10
     684: 14000005     	b	0x698 <conv2d_im2col+0x698>
     688: 6b0701ff     	cmp	w15, w7
     68c: 110005ef     	add	w15, w15, #0x1
     690: 0b190210     	add	w16, w16, w25
     694: 54fffea0     	b.eq	0x668 <conv2d_im2col+0x668>
     698: 1b0f7f29     	mul	w9, w25, w15
     69c: 0b0901c9     	add	w9, w14, w9
     6a0: 0b080131     	add	w17, w9, w8
     6a4: 6b09023f     	cmp	w17, w9
     6a8: 5400006a     	b.ge	0x6b4 <conv2d_im2col+0x6b4>
     6ac: aa1f03f1     	mov	x17, xzr
     6b0: 1400000b     	b	0x6dc <conv2d_im2col+0x6dc>
     6b4: 2a1003e9     	mov	w9, w16
     6b8: aa0d03f1     	mov	x17, x13
     6bc: 8b29ca72     	add	x18, x19, w9, sxtw #2
     6c0: f1002231     	subs	x17, x17, #0x8
     6c4: 11002129     	add	w9, w9, #0x8
     6c8: ad000240     	stp	q0, q0, [x18]
     6cc: 54ffff81     	b.ne	0x6bc <conv2d_im2col+0x6bc>
     6d0: eb1901bf     	cmp	x13, x25
     6d4: aa0d03f1     	mov	x17, x13
     6d8: 54fffd80     	b.eq	0x688 <conv2d_im2col+0x688>
     6dc: 0b110209     	add	w9, w16, w17
     6e0: cb110331     	sub	x17, x25, x17
     6e4: 1b097c89     	mul	w9, w4, w9
     6e8: f1000631     	subs	x17, x17, #0x1
     6ec: b829da7f     	str	wzr, [x19, w9, sxtw #2]
     6f0: 0b040129     	add	w9, w9, w4
     6f4: 54ffffa1     	b.ne	0x6e8 <conv2d_im2col+0x6e8>
     6f8: 17ffffe4     	b	0x688 <conv2d_im2col+0x688>
     6fc: 1b197c8a     	mul	w10, w4, w25
     700: b94017e9     	ldr	w9, [sp, #0x14]
     704: 2a1f03e8     	mov	w8, wzr
     708: 2a1f03ec     	mov	w12, wzr
     70c: 1b097d4b     	mul	w11, w10, w9
     710: 2a1f03ed     	mov	w13, wzr
     714: 2a0803ee     	mov	w14, w8
     718: 2a1f03ef     	mov	w15, wzr
     71c: 2a0e03f0     	mov	w16, w14
     720: 2a1003e9     	mov	w9, w16
     724: aa1903f1     	mov	x17, x25
     728: f1000631     	subs	x17, x17, #0x1
     72c: b829da7f     	str	wzr, [x19, w9, sxtw #2]
     730: 0b040129     	add	w9, w9, w4
     734: 54ffffa1     	b.ne	0x728 <conv2d_im2col+0x728>
     738: 6b0701ff     	cmp	w15, w7
     73c: 110005ef     	add	w15, w15, #0x1
     740: 0b0a0210     	add	w16, w16, w10
     744: 54fffee1     	b.ne	0x720 <conv2d_im2col+0x720>
     748: 110005ad     	add	w13, w13, #0x1
     74c: 110005ce     	add	w14, w14, #0x1
     750: 6b0401bf     	cmp	w13, w4
     754: 54fffe21     	b.ne	0x718 <conv2d_im2col+0x718>
     758: 1100058c     	add	w12, w12, #0x1
     75c: 0b0b0108     	add	w8, w8, w11
     760: 6b00019f     	cmp	w12, w0
     764: 54fffd61     	b.ne	0x710 <conv2d_im2col+0x710>
     768: 14000069     	b	0x90c <conv2d_im2col+0x90c>
     76c: 7100049f     	cmp	w4, #0x1
     770: 54000981     	b.ne	0x8a0 <conv2d_im2col+0x8a0>
     774: d1000728     	sub	x8, x25, #0x1
     778: d360fd09     	lsr	x9, x8, #32
     77c: b5000929     	cbnz	x9, 0x8a0 <conv2d_im2col+0x8a0>
     780: b94017e9     	ldr	w9, [sp, #0x14]
     784: 6f00e400     	movi	v0.2d, #0000000000000000
     788: 2a1f03ea     	mov	w10, wzr
     78c: 2a1f03eb     	mov	w11, wzr
     790: 927d732d     	and	x13, x25, #0xfffffff8
     794: 1b197d2c     	mul	w12, w9, w25
     798: 14000005     	b	0x7ac <conv2d_im2col+0x7ac>
     79c: 1100056b     	add	w11, w11, #0x1
     7a0: 0b0c014a     	add	w10, w10, w12
     7a4: 6b00017f     	cmp	w11, w0
     7a8: 54000b20     	b.eq	0x90c <conv2d_im2col+0x90c>
     7ac: 1b0b7d8e     	mul	w14, w12, w11
     7b0: 2a1f03ef     	mov	w15, wzr
     7b4: 2a0a03f0     	mov	w16, w10
     7b8: 14000005     	b	0x7cc <conv2d_im2col+0x7cc>
     7bc: 6b0701ff     	cmp	w15, w7
     7c0: 110005ef     	add	w15, w15, #0x1
     7c4: 0b190210     	add	w16, w16, w25
     7c8: 54fffea0     	b.eq	0x79c <conv2d_im2col+0x79c>
     7cc: 1b0f7f29     	mul	w9, w25, w15
     7d0: 0b0901c9     	add	w9, w14, w9
     7d4: 0b080131     	add	w17, w9, w8
     7d8: 6b09023f     	cmp	w17, w9
     7dc: 5400006a     	b.ge	0x7e8 <conv2d_im2col+0x7e8>
     7e0: aa1f03f1     	mov	x17, xzr
     7e4: 1400000b     	b	0x810 <conv2d_im2col+0x810>
     7e8: 2a1003e9     	mov	w9, w16
     7ec: aa0d03f1     	mov	x17, x13
     7f0: 8b29ca72     	add	x18, x19, w9, sxtw #2
     7f4: f1002231     	subs	x17, x17, #0x8
     7f8: 11002129     	add	w9, w9, #0x8
     7fc: ad000240     	stp	q0, q0, [x18]
     800: 54ffff81     	b.ne	0x7f0 <conv2d_im2col+0x7f0>
     804: eb1901bf     	cmp	x13, x25
     808: aa0d03f1     	mov	x17, x13
     80c: 54fffd80     	b.eq	0x7bc <conv2d_im2col+0x7bc>
     810: 0b110209     	add	w9, w16, w17
     814: cb110331     	sub	x17, x25, x17
     818: 1b097c89     	mul	w9, w4, w9
     81c: f1000631     	subs	x17, x17, #0x1
     820: b829da7f     	str	wzr, [x19, w9, sxtw #2]
     824: 0b040129     	add	w9, w9, w4
     828: 54ffffa1     	b.ne	0x81c <conv2d_im2col+0x81c>
     82c: 17ffffe4     	b	0x7bc <conv2d_im2col+0x7bc>
     830: 1b197c8a     	mul	w10, w4, w25
     834: b94017e9     	ldr	w9, [sp, #0x14]
     838: 2a1f03e8     	mov	w8, wzr
     83c: 2a1f03ec     	mov	w12, wzr
     840: 1b097d4b     	mul	w11, w10, w9
     844: 2a1f03ed     	mov	w13, wzr
     848: 2a0803ee     	mov	w14, w8
     84c: 2a1f03ef     	mov	w15, wzr
     850: 2a0e03f0     	mov	w16, w14
     854: 2a1003e9     	mov	w9, w16
     858: aa1903f1     	mov	x17, x25
     85c: f1000631     	subs	x17, x17, #0x1
     860: b829da7f     	str	wzr, [x19, w9, sxtw #2]
     864: 0b040129     	add	w9, w9, w4
     868: 54ffffa1     	b.ne	0x85c <conv2d_im2col+0x85c>
     86c: 6b0701ff     	cmp	w15, w7
     870: 110005ef     	add	w15, w15, #0x1
     874: 0b0a0210     	add	w16, w16, w10
     878: 54fffee1     	b.ne	0x854 <conv2d_im2col+0x854>
     87c: 110005ad     	add	w13, w13, #0x1
     880: 110005ce     	add	w14, w14, #0x1
     884: 6b0401bf     	cmp	w13, w4
     888: 54fffe21     	b.ne	0x84c <conv2d_im2col+0x84c>
     88c: 1100058c     	add	w12, w12, #0x1
     890: 0b0b0108     	add	w8, w8, w11
     894: 6b00019f     	cmp	w12, w0
     898: 54fffd61     	b.ne	0x844 <conv2d_im2col+0x844>
     89c: 1400001c     	b	0x90c <conv2d_im2col+0x90c>
     8a0: 1b197c8a     	mul	w10, w4, w25
     8a4: b94017e9     	ldr	w9, [sp, #0x14]
     8a8: 2a1f03e8     	mov	w8, wzr
     8ac: 2a1f03ec     	mov	w12, wzr
     8b0: 1b097d4b     	mul	w11, w10, w9
     8b4: 2a1f03ed     	mov	w13, wzr
     8b8: 2a0803ee     	mov	w14, w8
     8bc: 2a1f03ef     	mov	w15, wzr
     8c0: 2a0e03f0     	mov	w16, w14
     8c4: 2a1003e9     	mov	w9, w16
     8c8: aa1903f1     	mov	x17, x25
     8cc: f1000631     	subs	x17, x17, #0x1
     8d0: b829da7f     	str	wzr, [x19, w9, sxtw #2]
     8d4: 0b040129     	add	w9, w9, w4
     8d8: 54ffffa1     	b.ne	0x8cc <conv2d_im2col+0x8cc>
     8dc: 6b0701ff     	cmp	w15, w7
     8e0: 110005ef     	add	w15, w15, #0x1
     8e4: 0b0a0210     	add	w16, w16, w10
     8e8: 54fffee1     	b.ne	0x8c4 <conv2d_im2col+0x8c4>
     8ec: 110005ad     	add	w13, w13, #0x1
     8f0: 110005ce     	add	w14, w14, #0x1
     8f4: 6b0401bf     	cmp	w13, w4
     8f8: 54fffe21     	b.ne	0x8bc <conv2d_im2col+0x8bc>
     8fc: 1100058c     	add	w12, w12, #0x1
     900: 0b0b0108     	add	w8, w8, w11
     904: 6b00019f     	cmp	w12, w0
     908: 54fffd61     	b.ne	0x8b4 <conv2d_im2col+0x8b4>
     90c: a94d4ff4     	ldp	x20, x19, [sp, #0xd0]
     910: a94c57f6     	ldp	x22, x21, [sp, #0xc0]
     914: a94b5ff8     	ldp	x24, x23, [sp, #0xb0]
     918: a94a67fa     	ldp	x26, x25, [sp, #0xa0]
     91c: a9496ffc     	ldp	x28, x27, [sp, #0x90]
     920: a9487bfd     	ldp	x29, x30, [sp, #0x80]
     924: 910383ff     	add	sp, sp, #0xe0
     928: d65f03c0     	ret
