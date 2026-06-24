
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
      24: d10503ff     	sub	sp, sp, #0x140
      28: 1e204008     	fmov	s8, s0
      2c: aa0703f4     	mov	x20, x7
      30: 7100041f     	cmp	w0, #0x1
      34: f90083e6     	str	x6, [sp, #0x100]
      38: f90027e5     	str	x5, [sp, #0x48]
      3c: b90127e0     	str	w0, [sp, #0x124]
      40: f9003be3     	str	x3, [sp, #0x70]
      44: b9008fe2     	str	w2, [sp, #0x8c]
      48: 54000c2b     	b.lt	0x1cc <sgemm_full_blocked_goto+0x1cc>
      4c: 7100043f     	cmp	w1, #0x1
      50: 5400422b     	b.lt	0x894 <sgemm_full_blocked_goto+0x894>
      54: b94127e8     	ldr	w8, [sp, #0x124]
      58: 93407c8c     	sxtw	x12, w4
      5c: 71001c3f     	cmp	w1, #0x7
      60: 2a0803e8     	mov	w8, w8
      64: 54000548     	b.hi	0x10c <sgemm_full_blocked_goto+0x10c>
      68: f9403bea     	ldr	x10, [sp, #0x70]
      6c: d37ef589     	lsl	x9, x12, #2
      70: 9100314a     	add	x10, x10, #0xc
      74: 14000004     	b	0x84 <sgemm_full_blocked_goto+0x84>
      78: f1000508     	subs	x8, x8, #0x1
      7c: 8b09014a     	add	x10, x10, x9
      80: 54000a60     	b.eq	0x1cc <sgemm_full_blocked_goto+0x1cc>
      84: bc5f4140     	ldur	s0, [x10, #-0xc]
      88: 7100043f     	cmp	w1, #0x1
      8c: 1e210800     	fmul	s0, s0, s1
      90: bc1f4140     	stur	s0, [x10, #-0xc]
      94: 54ffff20     	b.eq	0x78 <sgemm_full_blocked_goto+0x78>
      98: bc5f8140     	ldur	s0, [x10, #-0x8]
      9c: 7100083f     	cmp	w1, #0x2
      a0: 1e210800     	fmul	s0, s0, s1
      a4: bc1f8140     	stur	s0, [x10, #-0x8]
      a8: 54fffe80     	b.eq	0x78 <sgemm_full_blocked_goto+0x78>
      ac: bc5fc140     	ldur	s0, [x10, #-0x4]
      b0: 71000c3f     	cmp	w1, #0x3
      b4: 1e210800     	fmul	s0, s0, s1
      b8: bc1fc140     	stur	s0, [x10, #-0x4]
      bc: 54fffde0     	b.eq	0x78 <sgemm_full_blocked_goto+0x78>
      c0: bd400140     	ldr	s0, [x10]
      c4: 7100103f     	cmp	w1, #0x4
      c8: 1e210800     	fmul	s0, s0, s1
      cc: bd000140     	str	s0, [x10]
      d0: 54fffd40     	b.eq	0x78 <sgemm_full_blocked_goto+0x78>
      d4: bd400540     	ldr	s0, [x10, #0x4]
      d8: 7100143f     	cmp	w1, #0x5
      dc: 1e210800     	fmul	s0, s0, s1
      e0: bd000540     	str	s0, [x10, #0x4]
      e4: 54fffca0     	b.eq	0x78 <sgemm_full_blocked_goto+0x78>
      e8: bd400940     	ldr	s0, [x10, #0x8]
      ec: 7100183f     	cmp	w1, #0x6
      f0: 1e210800     	fmul	s0, s0, s1
      f4: bd000940     	str	s0, [x10, #0x8]
      f8: 54fffc00     	b.eq	0x78 <sgemm_full_blocked_goto+0x78>
      fc: bd400d40     	ldr	s0, [x10, #0xc]
     100: 1e210800     	fmul	s0, s0, s1
     104: bd000d40     	str	s0, [x10, #0xc]
     108: 17ffffdc     	b	0x78 <sgemm_full_blocked_goto+0x78>
     10c: 2a0103ed     	mov	w13, w1
     110: 927d6da9     	and	x9, x13, #0x7ffffff8
     114: eb0901aa     	subs	x10, x13, x9
     118: 54000241     	b.ne	0x160 <sgemm_full_blocked_goto+0x160>
     11c: d37ef58b     	lsl	x11, x12, #2
     120: f9403bec     	ldr	x12, [sp, #0x70]
     124: 9100418c     	add	x12, x12, #0x10
     128: aa0c03ed     	mov	x13, x12
     12c: aa0903ee     	mov	x14, x9
     130: ad7f89a0     	ldp	q0, q2, [x13, #-0x10]
     134: f10021ce     	subs	x14, x14, #0x8
     138: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     13c: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     140: ad3f89a0     	stp	q0, q2, [x13, #-0x10]
     144: 910081ad     	add	x13, x13, #0x20
     148: 54ffff41     	b.ne	0x130 <sgemm_full_blocked_goto+0x130>
     14c: 9100054a     	add	x10, x10, #0x1
     150: 8b0b018c     	add	x12, x12, x11
     154: eb08015f     	cmp	x10, x8
     158: 54fffe81     	b.ne	0x128 <sgemm_full_blocked_goto+0x128>
     15c: 1400001c     	b	0x1cc <sgemm_full_blocked_goto+0x1cc>
     160: d34379ad     	ubfx	x13, x13, #3, #28
     164: f9403bee     	ldr	x14, [sp, #0x70]
     168: d37ef58c     	lsl	x12, x12, #2
     16c: aa1f03eb     	mov	x11, xzr
     170: 8b0d15cd     	add	x13, x14, x13, lsl #5
     174: 910041ce     	add	x14, x14, #0x10
     178: aa0903ef     	mov	x15, x9
     17c: aa0e03f0     	mov	x16, x14
     180: ad7f8a00     	ldp	q0, q2, [x16, #-0x10]
     184: f10021ef     	subs	x15, x15, #0x8
     188: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     18c: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     190: ad3f8a00     	stp	q0, q2, [x16, #-0x10]
     194: 91008210     	add	x16, x16, #0x20
     198: 54ffff41     	b.ne	0x180 <sgemm_full_blocked_goto+0x180>
     19c: aa0a03ef     	mov	x15, x10
     1a0: aa0d03f0     	mov	x16, x13
     1a4: bd400200     	ldr	s0, [x16]
     1a8: f10005ef     	subs	x15, x15, #0x1
     1ac: 1e210800     	fmul	s0, s0, s1
     1b0: bc004600     	str	s0, [x16], #0x4
     1b4: 54ffff81     	b.ne	0x1a4 <sgemm_full_blocked_goto+0x1a4>
     1b8: 9100056b     	add	x11, x11, #0x1
     1bc: 8b0c01ce     	add	x14, x14, x12
     1c0: 8b0c01ad     	add	x13, x13, x12
     1c4: eb08017f     	cmp	x11, x8
     1c8: 54fffd81     	b.ne	0x178 <sgemm_full_blocked_goto+0x178>
     1cc: 7100043f     	cmp	w1, #0x1
     1d0: 5400362b     	b.lt	0x894 <sgemm_full_blocked_goto+0x894>
     1d4: b9408fe8     	ldr	w8, [sp, #0x8c]
     1d8: 7100051f     	cmp	w8, #0x1
     1dc: 540035cb     	b.lt	0x894 <sgemm_full_blocked_goto+0x894>
     1e0: b94063a8     	ldr	w8, [x29, #0x60]
     1e4: b94127ea     	ldr	w10, [sp, #0x124]
     1e8: b90057e1     	str	w1, [sp, #0x54]
     1ec: 93407d09     	sxtw	x9, w8
     1f0: 937e7d08     	sbfiz	x8, x8, #2, #32
     1f4: 7100015f     	cmp	w10, #0x0
     1f8: f90087e8     	str	x8, [sp, #0x108]
     1fc: d377d928     	lsl	x8, x9, #9
     200: f90043e8     	str	x8, [sp, #0x80]
     204: b9408fe8     	ldr	w8, [sp, #0x8c]
     208: 2a0803eb     	mov	w11, w8
     20c: f9003feb     	str	x11, [sp, #0x78]
     210: 54002ead     	b.le	0x7e4 <sgemm_full_blocked_goto+0x7e4>
     214: f94083e8     	ldr	x8, [sp, #0x100]
     218: 914023ed     	add	x13, sp, #0x8, lsl #12  // =0x8000
     21c: 2a0a03e2     	mov	w2, w10
     220: 9104e1ad     	add	x13, x13, #0x138
     224: f94027ea     	ldr	x10, [sp, #0x48]
     228: 937e7c95     	sbfiz	x21, x4, #2, #32
     22c: 93407d08     	sxtw	x8, w8
     230: 910041a9     	add	x9, x13, #0x10
     234: aa1f03ec     	mov	x12, xzr
     238: f90077e9     	str	x9, [sp, #0xe8]
     23c: 91004149     	add	x9, x10, #0x10
     240: 2a0103ee     	mov	w14, w1
     244: a903bbe9     	stp	x9, x14, [sp, #0x38]
     248: d378dd09     	lsl	x9, x8, #8
     24c: d37ef513     	lsl	x19, x8, #2
     250: d37be90f     	lsl	x15, x8, #5
     254: f90097e2     	str	x2, [sp, #0x128]
     258: f9008fe9     	str	x9, [sp, #0x118]
     25c: 52800309     	mov	w9, #0x18               // =24
     260: 9b292909     	smaddl	x9, w8, w9, x10
     264: f90073ef     	str	x15, [sp, #0xe0]
     268: f9001be9     	str	x9, [sp, #0x30]
     26c: 52800289     	mov	w9, #0x14               // =20
     270: 9b292909     	smaddl	x9, w8, w9, x10
     274: f90017e9     	str	x9, [sp, #0x28]
     278: 8b081149     	add	x9, x10, x8, lsl #4
     27c: f90013e9     	str	x9, [sp, #0x20]
     280: 52800189     	mov	w9, #0xc                // =12
     284: 9b292909     	smaddl	x9, w8, w9, x10
     288: 8b080d48     	add	x8, x10, x8, lsl #3
     28c: a90127e8     	stp	x8, x9, [sp, #0x10]
     290: 8b130148     	add	x8, x10, x19
     294: 910031a9     	add	x9, x13, #0xc
     298: f90007e8     	str	x8, [sp, #0x8]
     29c: 9104e3e8     	add	x8, sp, #0x138
     2a0: 91004108     	add	x8, x8, #0x10
     2a4: a90f27e8     	stp	x8, x9, [sp, #0xf0]
     2a8: 93787c88     	sbfiz	x8, x4, #8, #32
     2ac: f9008be8     	str	x8, [sp, #0x110]
     2b0: f9403be8     	ldr	x8, [sp, #0x70]
     2b4: 91004108     	add	x8, x8, #0x10
     2b8: f90037e8     	str	x8, [sp, #0x68]
     2bc: 1400000b     	b	0x2e8 <sgemm_full_blocked_goto+0x2e8>
     2c0: a946a3ea     	ldp	x10, x8, [sp, #0x68]
     2c4: a945d3ec     	ldp	x12, x20, [sp, #0x58]
     2c8: f94023ee     	ldr	x14, [sp, #0x40]
     2cc: b94057e1     	ldr	w1, [sp, #0x54]
     2d0: 91040149     	add	x9, x10, #0x100
     2d4: eb0e019f     	cmp	x12, x14
     2d8: 91040294     	add	x20, x20, #0x100
     2dc: 91040108     	add	x8, x8, #0x100
     2e0: a906a3e9     	stp	x9, x8, [sp, #0x68]
     2e4: 54002d82     	b.hs	0x894 <sgemm_full_blocked_goto+0x894>
     2e8: aa0c03e8     	mov	x8, x12
     2ec: 91010189     	add	x9, x12, #0x40
     2f0: aa1f03ea     	mov	x10, xzr
     2f4: 4b080028     	sub	w8, w1, w8
     2f8: a905d3e9     	stp	x9, x20, [sp, #0x58]
     2fc: eb0e013f     	cmp	x9, x14
     300: 52800809     	mov	w9, #0x40               // =64
     304: 1a898108     	csel	w8, w8, w9, hi
     308: f94007e9     	ldr	x9, [sp, #0x8]
     30c: 93407d18     	sxtw	x24, w8
     310: d37e7d1a     	ubfiz	x26, x8, #2, #32
     314: f9006fe9     	str	x9, [sp, #0xd8]
     318: f9400be9     	ldr	x9, [sp, #0x10]
     31c: 927d6f17     	and	x23, x24, #0x7ffffff8
     320: f9006be9     	str	x9, [sp, #0xd0]
     324: f9400fe9     	ldr	x9, [sp, #0x18]
     328: f90067e9     	str	x9, [sp, #0xc8]
     32c: f94013e9     	ldr	x9, [sp, #0x20]
     330: f90063e9     	str	x9, [sp, #0xc0]
     334: f94017e9     	ldr	x9, [sp, #0x28]
     338: f9005fe9     	str	x9, [sp, #0xb8]
     33c: a94323e9     	ldp	x9, x8, [sp, #0x30]
     340: a90aa7e8     	stp	x8, x9, [sp, #0xa8]
     344: f94027e8     	ldr	x8, [sp, #0x48]
     348: a909a3f4     	stp	x20, x8, [sp, #0x98]
     34c: 1400001b     	b	0x3b8 <sgemm_full_blocked_goto+0x3b8>
     350: a947a3eb     	ldp	x11, x8, [sp, #0x78]
     354: a94927ea     	ldp	x10, x9, [sp, #0x90]
     358: 8b080129     	add	x9, x9, x8
     35c: f94053e8     	ldr	x8, [sp, #0xa0]
     360: eb0b015f     	cmp	x10, x11
     364: 91080108     	add	x8, x8, #0x200
     368: a909a3e9     	stp	x9, x8, [sp, #0x98]
     36c: f94057e8     	ldr	x8, [sp, #0xa8]
     370: 91080109     	add	x9, x8, #0x200
     374: f9405be8     	ldr	x8, [sp, #0xb0]
     378: 91080108     	add	x8, x8, #0x200
     37c: a90aa3e9     	stp	x9, x8, [sp, #0xa8]
     380: f9405fe8     	ldr	x8, [sp, #0xb8]
     384: 91080109     	add	x9, x8, #0x200
     388: f94063e8     	ldr	x8, [sp, #0xc0]
     38c: 91080108     	add	x8, x8, #0x200
     390: a90ba3e9     	stp	x9, x8, [sp, #0xb8]
     394: f94067e8     	ldr	x8, [sp, #0xc8]
     398: 91080109     	add	x9, x8, #0x200
     39c: f9406be8     	ldr	x8, [sp, #0xd0]
     3a0: 91080108     	add	x8, x8, #0x200
     3a4: a90ca3e9     	stp	x9, x8, [sp, #0xc8]
     3a8: f9406fe8     	ldr	x8, [sp, #0xd8]
     3ac: 91080108     	add	x8, x8, #0x200
     3b0: f9006fe8     	str	x8, [sp, #0xd8]
     3b4: 54fff862     	b.hs	0x2c0 <sgemm_full_blocked_goto+0x2c0>
     3b8: b9408fe9     	ldr	w9, [sp, #0x8c]
     3bc: aa0a03e8     	mov	x8, x10
     3c0: 9102014a     	add	x10, x10, #0x80
     3c4: eb0b015f     	cmp	x10, x11
     3c8: f94087f9     	ldr	x25, [sp, #0x108]
     3cc: f9004bea     	str	x10, [sp, #0x90]
     3d0: 4b080128     	sub	w8, w9, w8
     3d4: 52801009     	mov	w9, #0x80               // =128
     3d8: 1a898116     	csel	w22, w8, w9, hi
     3dc: 7100071f     	cmp	w24, #0x1
     3e0: 540001cb     	b.lt	0x418 <sgemm_full_blocked_goto+0x418>
     3e4: 710006df     	cmp	w22, #0x1
     3e8: 5400018b     	b.lt	0x418 <sgemm_full_blocked_goto+0x418>
     3ec: f9404ffc     	ldr	x28, [sp, #0x98]
     3f0: 9104e3fb     	add	x27, sp, #0x138
     3f4: aa1603f4     	mov	x20, x22
     3f8: aa1b03e0     	mov	x0, x27
     3fc: aa1c03e1     	mov	x1, x28
     400: aa1a03e2     	mov	x2, x26
     404: 94000000     	bl	0x404 <sgemm_full_blocked_goto+0x404>
     408: f1000694     	subs	x20, x20, #0x1
     40c: 8b19039c     	add	x28, x28, x25
     410: 8b1a037b     	add	x27, x27, x26
     414: 54ffff21     	b.ne	0x3f8 <sgemm_full_blocked_goto+0x3f8>
     418: a946abeb     	ldp	x11, x10, [sp, #0x68]
     41c: 93407ec8     	sxtw	x8, w22
     420: a94d33ed     	ldp	x13, x12, [sp, #0xd0]
     424: d37ef6c9     	lsl	x9, x22, #2
     428: a94c3bef     	ldp	x15, x14, [sp, #0xc0]
     42c: aa1f03f2     	mov	x18, xzr
     430: a94b43f1     	ldp	x17, x16, [sp, #0xb0]
     434: f94097e2     	ldr	x2, [sp, #0x128]
     438: a94a03e1     	ldp	x1, x0, [sp, #0xa0]
     43c: f81f83b1     	stur	x17, [x29, #-0x8]
     440: 14000012     	b	0x488 <sgemm_full_blocked_goto+0x488>
     444: f9408ff1     	ldr	x17, [sp, #0x118]
     448: f85f83b2     	ldur	x18, [x29, #-0x8]
     44c: 8b110252     	add	x18, x18, x17
     450: 8b110021     	add	x1, x1, x17
     454: 8b110000     	add	x0, x0, x17
     458: f81f83b2     	stur	x18, [x29, #-0x8]
     45c: a952cbe2     	ldp	x2, x18, [sp, #0x128]
     460: 8b110210     	add	x16, x16, x17
     464: 8b1101ef     	add	x15, x15, x17
     468: 8b1101ce     	add	x14, x14, x17
     46c: 8b1101ad     	add	x13, x13, x17
     470: 8b11018c     	add	x12, x12, x17
     474: f9408bf1     	ldr	x17, [sp, #0x110]
     478: eb02025f     	cmp	x18, x2
     47c: 8b11016b     	add	x11, x11, x17
     480: 8b11014a     	add	x10, x10, x17
     484: 54fff662     	b.hs	0x350 <sgemm_full_blocked_goto+0x350>
     488: aa1203f1     	mov	x17, x18
     48c: 91010243     	add	x3, x18, #0x40
     490: b94127f2     	ldr	w18, [sp, #0x124]
     494: eb02007f     	cmp	x3, x2
     498: f9009be3     	str	x3, [sp, #0x130]
     49c: 4b110251     	sub	w17, w18, w17
     4a0: 52800812     	mov	w18, #0x40              // =64
     4a4: 1a928222     	csel	w2, w17, w18, hi
     4a8: 710002df     	cmp	w22, #0x0
     4ac: 7a40c844     	ccmp	w2, #0x0, #0x4, gt
     4b0: 1a9fd7e3     	cset	w3, gt
     4b4: 7100047f     	cmp	w3, #0x1
     4b8: 54000c21     	b.ne	0x63c <sgemm_full_blocked_goto+0x63c>
     4bc: d37ef444     	lsl	x4, x2, #2
     4c0: 71001c5f     	cmp	w2, #0x7
     4c4: 54000488     	b.hi	0x554 <sgemm_full_blocked_goto+0x554>
     4c8: f9407fe5     	ldr	x5, [sp, #0xf8]
     4cc: aa1f03f1     	mov	x17, xzr
     4d0: 14000005     	b	0x4e4 <sgemm_full_blocked_goto+0x4e4>
     4d4: 91001231     	add	x17, x17, #0x4
     4d8: 8b0400a5     	add	x5, x5, x4
     4dc: eb11013f     	cmp	x9, x17
     4e0: 54000ae0     	b.eq	0x63c <sgemm_full_blocked_goto+0x63c>
     4e4: bc716820     	ldr	s0, [x1, x17]
     4e8: 7100045f     	cmp	w2, #0x1
     4ec: bc1f40a0     	stur	s0, [x5, #-0xc]
     4f0: 54ffff20     	b.eq	0x4d4 <sgemm_full_blocked_goto+0x4d4>
     4f4: bc716980     	ldr	s0, [x12, x17]
     4f8: 7100085f     	cmp	w2, #0x2
     4fc: bc1f80a0     	stur	s0, [x5, #-0x8]
     500: 54fffea0     	b.eq	0x4d4 <sgemm_full_blocked_goto+0x4d4>
     504: bc7169a0     	ldr	s0, [x13, x17]
     508: 71000c5f     	cmp	w2, #0x3
     50c: bc1fc0a0     	stur	s0, [x5, #-0x4]
     510: 54fffe20     	b.eq	0x4d4 <sgemm_full_blocked_goto+0x4d4>
     514: bc7169c0     	ldr	s0, [x14, x17]
     518: 7100105f     	cmp	w2, #0x4
     51c: bd0000a0     	str	s0, [x5]
     520: 54fffda0     	b.eq	0x4d4 <sgemm_full_blocked_goto+0x4d4>
     524: bc7169e0     	ldr	s0, [x15, x17]
     528: 7100145f     	cmp	w2, #0x5
     52c: bd0004a0     	str	s0, [x5, #0x4]
     530: 54fffd20     	b.eq	0x4d4 <sgemm_full_blocked_goto+0x4d4>
     534: bc716a00     	ldr	s0, [x16, x17]
     538: 7100185f     	cmp	w2, #0x6
     53c: bd0008a0     	str	s0, [x5, #0x8]
     540: 54fffca0     	b.eq	0x4d4 <sgemm_full_blocked_goto+0x4d4>
     544: f85f83b2     	ldur	x18, [x29, #-0x8]
     548: bc716a40     	ldr	s0, [x18, x17]
     54c: bd000ca0     	str	s0, [x5, #0xc]
     550: 17ffffe1     	b	0x4d4 <sgemm_full_blocked_goto+0x4d4>
     554: f94083f1     	ldr	x17, [sp, #0x100]
     558: 7100063f     	cmp	w17, #0x1
     55c: 540004e1     	b.ne	0x5f8 <sgemm_full_blocked_goto+0x5f8>
     560: a94e53f2     	ldp	x18, x20, [sp, #0xe0]
     564: d3437851     	ubfx	x17, x2, #3, #28
     568: 914023e7     	add	x7, sp, #0x8, lsl #12   // =0x8000
     56c: aa1f03e5     	mov	x5, xzr
     570: aa0003fe     	mov	x30, x0
     574: 9104e0e7     	add	x7, x7, #0x138
     578: 9b110646     	madd	x6, x18, x17, x1
     57c: 927d6c52     	and	x18, x2, #0x7ffffff8
     580: 8b1114fb     	add	x27, x7, x17, lsl #5
     584: cb12005c     	sub	x28, x2, x18
     588: 14000008     	b	0x5a8 <sgemm_full_blocked_goto+0x5a8>
     58c: 910004a5     	add	x5, x5, #0x1
     590: 8b040294     	add	x20, x20, x4
     594: 910013de     	add	x30, x30, #0x4
     598: eb1600bf     	cmp	x5, x22
     59c: 8b04037b     	add	x27, x27, x4
     5a0: 910010c6     	add	x6, x6, #0x4
     5a4: 540004c0     	b.eq	0x63c <sgemm_full_blocked_goto+0x63c>
     5a8: aa1e03f9     	mov	x25, x30
     5ac: aa1403f1     	mov	x17, x20
     5b0: aa1203e7     	mov	x7, x18
     5b4: ad7f8720     	ldp	q0, q1, [x25, #-0x10]
     5b8: f10020e7     	subs	x7, x7, #0x8
     5bc: 91008339     	add	x25, x25, #0x20
     5c0: ad3f8620     	stp	q0, q1, [x17, #-0x10]
     5c4: 91008231     	add	x17, x17, #0x20
     5c8: 54ffff61     	b.ne	0x5b4 <sgemm_full_blocked_goto+0x5b4>
     5cc: eb12005f     	cmp	x2, x18
     5d0: aa0603f1     	mov	x17, x6
     5d4: aa1b03e7     	mov	x7, x27
     5d8: aa1c03f9     	mov	x25, x28
     5dc: 54fffd80     	b.eq	0x58c <sgemm_full_blocked_goto+0x58c>
     5e0: bd400220     	ldr	s0, [x17]
     5e4: f1000739     	subs	x25, x25, #0x1
     5e8: 8b130231     	add	x17, x17, x19
     5ec: bc0044e0     	str	s0, [x7], #0x4
     5f0: 54ffff81     	b.ne	0x5e0 <sgemm_full_blocked_goto+0x5e0>
     5f4: 17ffffe6     	b	0x58c <sgemm_full_blocked_goto+0x58c>
     5f8: 914023e5     	add	x5, sp, #0x8, lsl #12   // =0x8000
     5fc: aa1f03f1     	mov	x17, xzr
     600: aa0103e6     	mov	x6, x1
     604: 9104e0a5     	add	x5, x5, #0x138
     608: aa0603f2     	mov	x18, x6
     60c: aa0503e7     	mov	x7, x5
     610: aa0203f4     	mov	x20, x2
     614: bd400240     	ldr	s0, [x18]
     618: f1000694     	subs	x20, x20, #0x1
     61c: 8b130252     	add	x18, x18, x19
     620: bc0044e0     	str	s0, [x7], #0x4
     624: 54ffff81     	b.ne	0x614 <sgemm_full_blocked_goto+0x614>
     628: 91000631     	add	x17, x17, #0x1
     62c: 8b0400a5     	add	x5, x5, x4
     630: 910010c6     	add	x6, x6, #0x4
     634: eb16023f     	cmp	x17, x22
     638: 54fffe81     	b.ne	0x608 <sgemm_full_blocked_goto+0x608>
     63c: 7100031f     	cmp	w24, #0x0
     640: 914023f4     	add	x20, sp, #0x8, lsl #12  // =0x8000
     644: 1a83d3f1     	csel	w17, wzr, w3, le
     648: 9104e294     	add	x20, x20, #0x138
     64c: 3607efd1     	tbz	w17, #0x0, 0x444 <sgemm_full_blocked_goto+0x444>
     650: 71001f1f     	cmp	w24, #0x7
     654: 54000348     	b.hi	0x6bc <sgemm_full_blocked_goto+0x6bc>
     658: aa1f03f1     	mov	x17, xzr
     65c: 9104e3e3     	add	x3, sp, #0x138
     660: 9b027e32     	mul	x18, x17, x2
     664: aa1f03e4     	mov	x4, xzr
     668: aa0a03e6     	mov	x6, x10
     66c: 8b120a85     	add	x5, x20, x18, lsl #2
     670: bc6478a0     	ldr	s0, [x5, x4, lsl #2]
     674: aa1f03f2     	mov	x18, xzr
     678: 1e280800     	fmul	s0, s0, s8
     67c: bc727861     	ldr	s1, [x3, x18, lsl #2]
     680: bc7278c2     	ldr	s2, [x6, x18, lsl #2]
     684: 1f010801     	fmadd	s1, s0, s1, s2
     688: bc3278c1     	str	s1, [x6, x18, lsl #2]
     68c: 91000652     	add	x18, x18, #0x1
     690: eb18025f     	cmp	x18, x24
     694: 54ffff4b     	b.lt	0x67c <sgemm_full_blocked_goto+0x67c>
     698: 91000484     	add	x4, x4, #0x1
     69c: 8b1500c6     	add	x6, x6, x21
     6a0: eb02009f     	cmp	x4, x2
     6a4: 54fffe63     	b.lo	0x670 <sgemm_full_blocked_goto+0x670>
     6a8: 91000631     	add	x17, x17, #0x1
     6ac: 8b1a0063     	add	x3, x3, x26
     6b0: eb08023f     	cmp	x17, x8
     6b4: 54fffd6b     	b.lt	0x660 <sgemm_full_blocked_goto+0x660>
     6b8: 17ffff63     	b	0x444 <sgemm_full_blocked_goto+0x444>
     6bc: eb1802ff     	cmp	x23, x24
     6c0: 540003e1     	b.ne	0x73c <sgemm_full_blocked_goto+0x73c>
     6c4: f9407be3     	ldr	x3, [sp, #0xf0]
     6c8: aa1f03f1     	mov	x17, xzr
     6cc: 9b027e32     	mul	x18, x17, x2
     6d0: aa1f03e4     	mov	x4, xzr
     6d4: aa0b03e6     	mov	x6, x11
     6d8: 8b120a85     	add	x5, x20, x18, lsl #2
     6dc: bc6478a0     	ldr	s0, [x5, x4, lsl #2]
     6e0: aa0303e7     	mov	x7, x3
     6e4: aa0603fb     	mov	x27, x6
     6e8: aa1703f9     	mov	x25, x23
     6ec: 1e280800     	fmul	s0, s0, s8
     6f0: 4e040400     	dup	v0.4s, v0.s[0]
     6f4: ad7f9361     	ldp	q1, q4, [x27, #-0x10]
     6f8: f1002339     	subs	x25, x25, #0x8
     6fc: ad7f8ce2     	ldp	q2, q3, [x7, #-0x10]
     700: 910080e7     	add	x7, x7, #0x20
     704: 4e20cc41     	fmla	v1.4s, v2.4s, v0.4s
     708: 4e20cc64     	fmla	v4.4s, v3.4s, v0.4s
     70c: ad3f9361     	stp	q1, q4, [x27, #-0x10]
     710: 9100837b     	add	x27, x27, #0x20
     714: 54ffff01     	b.ne	0x6f4 <sgemm_full_blocked_goto+0x6f4>
     718: 91000484     	add	x4, x4, #0x1
     71c: 8b1500c6     	add	x6, x6, x21
     720: eb02009f     	cmp	x4, x2
     724: 54fffdc3     	b.lo	0x6dc <sgemm_full_blocked_goto+0x6dc>
     728: 91000631     	add	x17, x17, #0x1
     72c: 8b1a0063     	add	x3, x3, x26
     730: eb08023f     	cmp	x17, x8
     734: 54fffccb     	b.lt	0x6cc <sgemm_full_blocked_goto+0x6cc>
     738: 17ffff43     	b	0x444 <sgemm_full_blocked_goto+0x444>
     73c: f9407bf9     	ldr	x25, [sp, #0xf0]
     740: aa1f03e3     	mov	x3, xzr
     744: 9104e3e4     	add	x4, sp, #0x138
     748: 9b027c71     	mul	x17, x3, x2
     74c: aa1f03e6     	mov	x6, xzr
     750: aa0a03e7     	mov	x7, x10
     754: aa0b03fb     	mov	x27, x11
     758: 8b110a91     	add	x17, x20, x17, lsl #2
     75c: bc667a20     	ldr	s0, [x17, x6, lsl #2]
     760: aa1703fc     	mov	x28, x23
     764: aa1b03fe     	mov	x30, x27
     768: aa1903e5     	mov	x5, x25
     76c: 1e280800     	fmul	s0, s0, s8
     770: 4e040401     	dup	v1.4s, v0.s[0]
     774: ad7f97c2     	ldp	q2, q5, [x30, #-0x10]
     778: f100239c     	subs	x28, x28, #0x8
     77c: ad7f90a3     	ldp	q3, q4, [x5, #-0x10]
     780: 910080a5     	add	x5, x5, #0x20
     784: 4e21cc62     	fmla	v2.4s, v3.4s, v1.4s
     788: 4e21cc85     	fmla	v5.4s, v4.4s, v1.4s
     78c: ad3f97c2     	stp	q2, q5, [x30, #-0x10]
     790: 910083de     	add	x30, x30, #0x20
     794: 54ffff01     	b.ne	0x774 <sgemm_full_blocked_goto+0x774>
     798: aa1703f2     	mov	x18, x23
     79c: bc727881     	ldr	s1, [x4, x18, lsl #2]
     7a0: bc7278e2     	ldr	s2, [x7, x18, lsl #2]
     7a4: 1f010801     	fmadd	s1, s0, s1, s2
     7a8: bc3278e1     	str	s1, [x7, x18, lsl #2]
     7ac: 91000652     	add	x18, x18, #0x1
     7b0: eb18025f     	cmp	x18, x24
     7b4: 54ffff4b     	b.lt	0x79c <sgemm_full_blocked_goto+0x79c>
     7b8: 910004c6     	add	x6, x6, #0x1
     7bc: 8b15037b     	add	x27, x27, x21
     7c0: 8b1500e7     	add	x7, x7, x21
     7c4: eb0200df     	cmp	x6, x2
     7c8: 54fffca3     	b.lo	0x75c <sgemm_full_blocked_goto+0x75c>
     7cc: 91000463     	add	x3, x3, #0x1
     7d0: 8b1a0339     	add	x25, x25, x26
     7d4: 8b1a0084     	add	x4, x4, x26
     7d8: eb08007f     	cmp	x3, x8
     7dc: 54fffb6b     	b.lt	0x748 <sgemm_full_blocked_goto+0x748>
     7e0: 17ffff19     	b	0x444 <sgemm_full_blocked_goto+0x444>
     7e4: aa1f03e8     	mov	x8, xzr
     7e8: 2a0103f3     	mov	w19, w1
     7ec: 52801015     	mov	w21, #0x80              // =128
     7f0: 14000006     	b	0x808 <sgemm_full_blocked_goto+0x808>
     7f4: b94057e1     	ldr	w1, [sp, #0x54]
     7f8: eb13033f     	cmp	x25, x19
     7fc: 91040294     	add	x20, x20, #0x100
     800: aa1903e8     	mov	x8, x25
     804: 54000482     	b.hs	0x894 <sgemm_full_blocked_goto+0x894>
     808: 91010119     	add	x25, x8, #0x40
     80c: 4b080028     	sub	w8, w1, w8
     810: 52800809     	mov	w9, #0x40               // =64
     814: eb13033f     	cmp	x25, x19
     818: 1a898109     	csel	w9, w8, w9, hi
     81c: 7100053f     	cmp	w9, #0x1
     820: 54fffeab     	b.lt	0x7f4 <sgemm_full_blocked_goto+0x7f4>
     824: d37e7d36     	ubfiz	x22, x9, #2, #32
     828: aa1f03e8     	mov	x8, xzr
     82c: aa1403fa     	mov	x26, x20
     830: 14000006     	b	0x848 <sgemm_full_blocked_goto+0x848>
     834: a947a3eb     	ldp	x11, x8, [sp, #0x78]
     838: eb0b037f     	cmp	x27, x11
     83c: 8b08035a     	add	x26, x26, x8
     840: aa1b03e8     	mov	x8, x27
     844: 54fffd82     	b.hs	0x7f4 <sgemm_full_blocked_goto+0x7f4>
     848: b9408fe9     	ldr	w9, [sp, #0x8c]
     84c: 9102011b     	add	x27, x8, #0x80
     850: eb0b037f     	cmp	x27, x11
     854: 4b080128     	sub	w8, w9, w8
     858: 1a95811c     	csel	w28, w8, w21, hi
     85c: 7100079f     	cmp	w28, #0x1
     860: 54fffeab     	b.lt	0x834 <sgemm_full_blocked_goto+0x834>
     864: 9104e3f7     	add	x23, sp, #0x138
     868: aa1a03f8     	mov	x24, x26
     86c: aa1703e0     	mov	x0, x23
     870: aa1803e1     	mov	x1, x24
     874: aa1603e2     	mov	x2, x22
     878: 94000000     	bl	0x878 <sgemm_full_blocked_goto+0x878>
     87c: f94087e8     	ldr	x8, [sp, #0x108]
     880: f100079c     	subs	x28, x28, #0x1
     884: 8b1602f7     	add	x23, x23, x22
     888: 8b080318     	add	x24, x24, x8
     88c: 54ffff01     	b.ne	0x86c <sgemm_full_blocked_goto+0x86c>
     890: 17ffffe9     	b	0x834 <sgemm_full_blocked_goto+0x834>
     894: 914043ff     	add	sp, sp, #0x10, lsl #12  // =0x10000
     898: 910503ff     	add	sp, sp, #0x140
     89c: a9464ff4     	ldp	x20, x19, [sp, #0x60]
     8a0: a94557f6     	ldp	x22, x21, [sp, #0x50]
     8a4: a9445ff8     	ldp	x24, x23, [sp, #0x40]
     8a8: a94367fa     	ldp	x26, x25, [sp, #0x30]
     8ac: a9426ffc     	ldp	x28, x27, [sp, #0x20]
     8b0: a9417bfd     	ldp	x29, x30, [sp, #0x10]
     8b4: fc4707e8     	ldr	d8, [sp], #0x70
     8b8: d65f03c0     	ret
