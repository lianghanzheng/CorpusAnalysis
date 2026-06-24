
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_no_pack>:
       0: d10303ff     	sub	sp, sp, #0xc0
       4: a9067bfd     	stp	x29, x30, [sp, #0x60]
       8: a9076ffc     	stp	x28, x27, [sp, #0x70]
       c: a90867fa     	stp	x26, x25, [sp, #0x80]
      10: a9095ff8     	stp	x24, x23, [sp, #0x90]
      14: a90a57f6     	stp	x22, x21, [sp, #0xa0]
      18: a90b4ff4     	stp	x20, x19, [sp, #0xb0]
      1c: 7100041f     	cmp	w0, #0x1
      20: f9000be7     	str	x7, [sp, #0x10]
      24: f9001fe5     	str	x5, [sp, #0x38]
      28: f90027e3     	str	x3, [sp, #0x48]
      2c: b9005fe2     	str	w2, [sp, #0x5c]
      30: b9002fe0     	str	w0, [sp, #0x2c]
      34: 540022cb     	b.lt	0x48c <sgemm_full_blocked_no_pack+0x48c>
      38: 7100043f     	cmp	w1, #0x1
      3c: 5400228b     	b.lt	0x48c <sgemm_full_blocked_no_pack+0x48c>
      40: 93407c90     	sxtw	x16, w4
      44: b9402fe9     	ldr	w9, [sp, #0x2c]
      48: 71001c3f     	cmp	w1, #0x7
      4c: 2a0103ea     	mov	w10, w1
      50: d37ef608     	lsl	x8, x16, #2
      54: 2a0903f2     	mov	w18, w9
      58: 54000548     	b.hi	0x100 <sgemm_full_blocked_no_pack+0x100>
      5c: f94027e9     	ldr	x9, [sp, #0x48]
      60: aa1203eb     	mov	x11, x18
      64: 91003129     	add	x9, x9, #0xc
      68: 14000004     	b	0x78 <sgemm_full_blocked_no_pack+0x78>
      6c: f100056b     	subs	x11, x11, #0x1
      70: 8b080129     	add	x9, x9, x8
      74: 54000a00     	b.eq	0x1b4 <sgemm_full_blocked_no_pack+0x1b4>
      78: bc5f4122     	ldur	s2, [x9, #-0xc]
      7c: 7100043f     	cmp	w1, #0x1
      80: 1e210842     	fmul	s2, s2, s1
      84: bc1f4122     	stur	s2, [x9, #-0xc]
      88: 54ffff20     	b.eq	0x6c <sgemm_full_blocked_no_pack+0x6c>
      8c: bc5f8122     	ldur	s2, [x9, #-0x8]
      90: 7100083f     	cmp	w1, #0x2
      94: 1e210842     	fmul	s2, s2, s1
      98: bc1f8122     	stur	s2, [x9, #-0x8]
      9c: 54fffe80     	b.eq	0x6c <sgemm_full_blocked_no_pack+0x6c>
      a0: bc5fc122     	ldur	s2, [x9, #-0x4]
      a4: 71000c3f     	cmp	w1, #0x3
      a8: 1e210842     	fmul	s2, s2, s1
      ac: bc1fc122     	stur	s2, [x9, #-0x4]
      b0: 54fffde0     	b.eq	0x6c <sgemm_full_blocked_no_pack+0x6c>
      b4: bd400122     	ldr	s2, [x9]
      b8: 7100103f     	cmp	w1, #0x4
      bc: 1e210842     	fmul	s2, s2, s1
      c0: bd000122     	str	s2, [x9]
      c4: 54fffd40     	b.eq	0x6c <sgemm_full_blocked_no_pack+0x6c>
      c8: bd400522     	ldr	s2, [x9, #0x4]
      cc: 7100143f     	cmp	w1, #0x5
      d0: 1e210842     	fmul	s2, s2, s1
      d4: bd000522     	str	s2, [x9, #0x4]
      d8: 54fffca0     	b.eq	0x6c <sgemm_full_blocked_no_pack+0x6c>
      dc: bd400922     	ldr	s2, [x9, #0x8]
      e0: 7100183f     	cmp	w1, #0x6
      e4: 1e210842     	fmul	s2, s2, s1
      e8: bd000922     	str	s2, [x9, #0x8]
      ec: 54fffc00     	b.eq	0x6c <sgemm_full_blocked_no_pack+0x6c>
      f0: bd400d22     	ldr	s2, [x9, #0xc]
      f4: 1e210842     	fmul	s2, s2, s1
      f8: bd000d22     	str	s2, [x9, #0xc]
      fc: 17ffffdc     	b	0x6c <sgemm_full_blocked_no_pack+0x6c>
     100: 927d6d4b     	and	x11, x10, #0x7ffffff8
     104: aa1f03e9     	mov	x9, xzr
     108: eb0b014c     	subs	x12, x10, x11
     10c: 54000221     	b.ne	0x150 <sgemm_full_blocked_no_pack+0x150>
     110: f94027ec     	ldr	x12, [sp, #0x48]
     114: 9100418c     	add	x12, x12, #0x10
     118: aa0c03ed     	mov	x13, x12
     11c: aa0b03ee     	mov	x14, x11
     120: ad7f8da2     	ldp	q2, q3, [x13, #-0x10]
     124: f10021ce     	subs	x14, x14, #0x8
     128: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     12c: 4f819063     	fmul	v3.4s, v3.4s, v1.s[0]
     130: ad3f8da2     	stp	q2, q3, [x13, #-0x10]
     134: 910081ad     	add	x13, x13, #0x20
     138: 54ffff41     	b.ne	0x120 <sgemm_full_blocked_no_pack+0x120>
     13c: 91000529     	add	x9, x9, #0x1
     140: 8b08018c     	add	x12, x12, x8
     144: eb12013f     	cmp	x9, x18
     148: 54fffe81     	b.ne	0x118 <sgemm_full_blocked_no_pack+0x118>
     14c: 1400001a     	b	0x1b4 <sgemm_full_blocked_no_pack+0x1b4>
     150: d343794d     	ubfx	x13, x10, #3, #28
     154: f94027ee     	ldr	x14, [sp, #0x48]
     158: 8b0d15cd     	add	x13, x14, x13, lsl #5
     15c: 910041ce     	add	x14, x14, #0x10
     160: aa0b03ef     	mov	x15, x11
     164: aa0e03f1     	mov	x17, x14
     168: ad7f8e22     	ldp	q2, q3, [x17, #-0x10]
     16c: f10021ef     	subs	x15, x15, #0x8
     170: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     174: 4f819063     	fmul	v3.4s, v3.4s, v1.s[0]
     178: ad3f8e22     	stp	q2, q3, [x17, #-0x10]
     17c: 91008231     	add	x17, x17, #0x20
     180: 54ffff41     	b.ne	0x168 <sgemm_full_blocked_no_pack+0x168>
     184: aa0c03ef     	mov	x15, x12
     188: aa0d03f1     	mov	x17, x13
     18c: bd400222     	ldr	s2, [x17]
     190: f10005ef     	subs	x15, x15, #0x1
     194: 1e210842     	fmul	s2, s2, s1
     198: bc004622     	str	s2, [x17], #0x4
     19c: 54ffff81     	b.ne	0x18c <sgemm_full_blocked_no_pack+0x18c>
     1a0: 91000529     	add	x9, x9, #0x1
     1a4: 8b0801ce     	add	x14, x14, x8
     1a8: 8b0801ad     	add	x13, x13, x8
     1ac: eb12013f     	cmp	x9, x18
     1b0: 54fffd81     	b.ne	0x160 <sgemm_full_blocked_no_pack+0x160>
     1b4: b9405fe9     	ldr	w9, [sp, #0x5c]
     1b8: 7100053f     	cmp	w9, #0x1
     1bc: 5400168b     	b.lt	0x48c <sgemm_full_blocked_no_pack+0x48c>
     1c0: b940c3e9     	ldr	w9, [sp, #0xc0]
     1c4: b9405fec     	ldr	w12, [sp, #0x5c]
     1c8: 93407ccb     	sxtw	x11, w6
     1cc: aa1f03ef     	mov	x15, xzr
     1d0: 52800404     	mov	w4, #0x20               // =32
     1d4: 2a0c03e0     	mov	w0, w12
     1d8: 93797d2c     	sbfiz	x12, x9, #7, #32
     1dc: 937e7d2e     	sbfiz	x14, x9, #2, #32
     1e0: d379e209     	lsl	x9, x16, #7
     1e4: f9002bec     	str	x12, [sp, #0x50]
     1e8: a901cbe9     	stp	x9, x18, [sp, #0x18]
     1ec: f9400be9     	ldr	x9, [sp, #0x10]
     1f0: 91004129     	add	x9, x9, #0x10
     1f4: f90007e9     	str	x9, [sp, #0x8]
     1f8: f94027e9     	ldr	x9, [sp, #0x48]
     1fc: 91004129     	add	x9, x9, #0x10
     200: f90023e9     	str	x9, [sp, #0x40]
     204: 1400000b     	b	0x230 <sgemm_full_blocked_no_pack+0x230>
     208: a941cbec     	ldp	x12, x18, [sp, #0x18]
     20c: f94023e9     	ldr	x9, [sp, #0x40]
     210: f9401bef     	ldr	x15, [sp, #0x30]
     214: 8b0c0129     	add	x9, x9, x12
     218: eb1201ff     	cmp	x15, x18
     21c: f90023e9     	str	x9, [sp, #0x40]
     220: f94027e9     	ldr	x9, [sp, #0x48]
     224: 8b0c0129     	add	x9, x9, x12
     228: f90027e9     	str	x9, [sp, #0x48]
     22c: 54001302     	b.hs	0x48c <sgemm_full_blocked_no_pack+0x48c>
     230: b9402fe9     	ldr	w9, [sp, #0x2c]
     234: 910081ec     	add	x12, x15, #0x20
     238: eb12019f     	cmp	x12, x18
     23c: f9001bec     	str	x12, [sp, #0x30]
     240: 4b0f0129     	sub	w9, w9, w15
     244: 1a848133     	csel	w19, w9, w4, hi
     248: 7100067f     	cmp	w19, #0x1
     24c: 54fffdeb     	b.lt	0x208 <sgemm_full_blocked_no_pack+0x208>
     250: a940a7ec     	ldp	x12, x9, [sp, #0x8]
     254: aa1f03f0     	mov	x16, xzr
     258: 14000008     	b	0x278 <sgemm_full_blocked_no_pack+0x278>
     25c: aa0d03e0     	mov	x0, x13
     260: eb0d02df     	cmp	x22, x13
     264: f9402bed     	ldr	x13, [sp, #0x50]
     268: aa1603f0     	mov	x16, x22
     26c: 8b0d018c     	add	x12, x12, x13
     270: 8b0d0129     	add	x9, x9, x13
     274: 54fffca2     	b.hs	0x208 <sgemm_full_blocked_no_pack+0x208>
     278: b9405ff1     	ldr	w17, [sp, #0x5c]
     27c: 91008216     	add	x22, x16, #0x20
     280: aa0003ed     	mov	x13, x0
     284: eb0002df     	cmp	x22, x0
     288: 4b100231     	sub	w17, w17, w16
     28c: 1a848237     	csel	w23, w17, w4, hi
     290: 710006ff     	cmp	w23, #0x1
     294: 54fffe4b     	b.lt	0x25c <sgemm_full_blocked_no_pack+0x25c>
     298: a9438bf1     	ldp	x17, x2, [sp, #0x38]
     29c: aa1f03fa     	mov	x26, xzr
     2a0: f94027e3     	ldr	x3, [sp, #0x48]
     2a4: aa0903f4     	mov	x20, x9
     2a8: aa0c03e5     	mov	x5, x12
     2ac: 8b100a38     	add	x24, x17, x16, lsl #2
     2b0: 14000007     	b	0x2cc <sgemm_full_blocked_no_pack+0x2cc>
     2b4: 910200a5     	add	x5, x5, #0x80
     2b8: eb0a035f     	cmp	x26, x10
     2bc: 91020042     	add	x2, x2, #0x80
     2c0: 91020294     	add	x20, x20, #0x80
     2c4: 91020063     	add	x3, x3, #0x80
     2c8: 54fffca2     	b.hs	0x25c <sgemm_full_blocked_no_pack+0x25c>
     2cc: aa1a03f0     	mov	x16, x26
     2d0: 9100835a     	add	x26, x26, #0x20
     2d4: 4b100030     	sub	w16, w1, w16
     2d8: eb0a035f     	cmp	x26, x10
     2dc: 1a848211     	csel	w17, w16, w4, hi
     2e0: 7100063f     	cmp	w17, #0x1
     2e4: 54fffe8b     	b.lt	0x2b4 <sgemm_full_blocked_no_pack+0x2b4>
     2e8: 71001e3f     	cmp	w17, #0x7
     2ec: 54000368     	b.hi	0x358 <sgemm_full_blocked_no_pack+0x358>
     2f0: aa1f03f0     	mov	x16, xzr
     2f4: aa0303e6     	mov	x6, x3
     2f8: 8b0f0212     	add	x18, x16, x15
     2fc: aa1f03e7     	mov	x7, xzr
     300: aa1403e0     	mov	x0, x20
     304: 9b0b7e52     	mul	x18, x18, x11
     308: 8b120b19     	add	x25, x24, x18, lsl #2
     30c: bc677b21     	ldr	s1, [x25, x7, lsl #2]
     310: aa1f03f2     	mov	x18, xzr
     314: 1e200821     	fmul	s1, s1, s0
     318: bc727802     	ldr	s2, [x0, x18, lsl #2]
     31c: bc7278c3     	ldr	s3, [x6, x18, lsl #2]
     320: 1f020c22     	fmadd	s2, s1, s2, s3
     324: bc3278c2     	str	s2, [x6, x18, lsl #2]
     328: 91000652     	add	x18, x18, #0x1
     32c: eb11025f     	cmp	x18, x17
     330: 54ffff43     	b.lo	0x318 <sgemm_full_blocked_no_pack+0x318>
     334: 910004e7     	add	x7, x7, #0x1
     338: 8b0e0000     	add	x0, x0, x14
     33c: eb1700ff     	cmp	x7, x23
     340: 54fffe63     	b.lo	0x30c <sgemm_full_blocked_no_pack+0x30c>
     344: 91000610     	add	x16, x16, #0x1
     348: 8b0800c6     	add	x6, x6, x8
     34c: eb13021f     	cmp	x16, x19
     350: 54fffd43     	b.lo	0x2f8 <sgemm_full_blocked_no_pack+0x2f8>
     354: 17ffffd8     	b	0x2b4 <sgemm_full_blocked_no_pack+0x2b4>
     358: 927d6e20     	and	x0, x17, #0x7ffffff8
     35c: eb11001f     	cmp	x0, x17
     360: 54000401     	b.ne	0x3e0 <sgemm_full_blocked_no_pack+0x3e0>
     364: aa1f03f0     	mov	x16, xzr
     368: aa0203f1     	mov	x17, x2
     36c: 8b0f0212     	add	x18, x16, x15
     370: aa1f03e6     	mov	x6, xzr
     374: aa0503f9     	mov	x25, x5
     378: 9b0b7e52     	mul	x18, x18, x11
     37c: 8b120b07     	add	x7, x24, x18, lsl #2
     380: bc6678e1     	ldr	s1, [x7, x6, lsl #2]
     384: aa1903fb     	mov	x27, x25
     388: aa1103f2     	mov	x18, x17
     38c: aa0003f5     	mov	x21, x0
     390: 1e200821     	fmul	s1, s1, s0
     394: 4e040421     	dup	v1.4s, v1.s[0]
     398: ad7f9642     	ldp	q2, q5, [x18, #-0x10]
     39c: f10022b5     	subs	x21, x21, #0x8
     3a0: ad7f9363     	ldp	q3, q4, [x27, #-0x10]
     3a4: 9100837b     	add	x27, x27, #0x20
     3a8: 4e21cc62     	fmla	v2.4s, v3.4s, v1.4s
     3ac: 4e21cc85     	fmla	v5.4s, v4.4s, v1.4s
     3b0: ad3f9642     	stp	q2, q5, [x18, #-0x10]
     3b4: 91008252     	add	x18, x18, #0x20
     3b8: 54ffff01     	b.ne	0x398 <sgemm_full_blocked_no_pack+0x398>
     3bc: 910004c6     	add	x6, x6, #0x1
     3c0: 8b0e0339     	add	x25, x25, x14
     3c4: eb1700df     	cmp	x6, x23
     3c8: 54fffdc3     	b.lo	0x380 <sgemm_full_blocked_no_pack+0x380>
     3cc: 91000610     	add	x16, x16, #0x1
     3d0: 8b080231     	add	x17, x17, x8
     3d4: eb13021f     	cmp	x16, x19
     3d8: 54fffca3     	b.lo	0x36c <sgemm_full_blocked_no_pack+0x36c>
     3dc: 17ffffb6     	b	0x2b4 <sgemm_full_blocked_no_pack+0x2b4>
     3e0: aa1f03e7     	mov	x7, xzr
     3e4: aa0303f9     	mov	x25, x3
     3e8: aa0203f2     	mov	x18, x2
     3ec: 8b0f00e6     	add	x6, x7, x15
     3f0: aa1f03f0     	mov	x16, xzr
     3f4: aa1403fb     	mov	x27, x20
     3f8: 9b0b7cc6     	mul	x6, x6, x11
     3fc: aa0503f5     	mov	x21, x5
     400: 8b060b06     	add	x6, x24, x6, lsl #2
     404: bc7078c1     	ldr	s1, [x6, x16, lsl #2]
     408: aa0003fe     	mov	x30, x0
     40c: aa1203fc     	mov	x28, x18
     410: aa1503fd     	mov	x29, x21
     414: 1e200821     	fmul	s1, s1, s0
     418: 4e040422     	dup	v2.4s, v1.s[0]
     41c: ad7f9b83     	ldp	q3, q6, [x28, #-0x10]
     420: f10023de     	subs	x30, x30, #0x8
     424: ad7f97a4     	ldp	q4, q5, [x29, #-0x10]
     428: 910083bd     	add	x29, x29, #0x20
     42c: 4e22cc83     	fmla	v3.4s, v4.4s, v2.4s
     430: 4e22cca6     	fmla	v6.4s, v5.4s, v2.4s
     434: ad3f9b83     	stp	q3, q6, [x28, #-0x10]
     438: 9100839c     	add	x28, x28, #0x20
     43c: 54ffff01     	b.ne	0x41c <sgemm_full_blocked_no_pack+0x41c>
     440: aa0003fc     	mov	x28, x0
     444: bc7c7b62     	ldr	s2, [x27, x28, lsl #2]
     448: bc7c7b23     	ldr	s3, [x25, x28, lsl #2]
     44c: 1f020c22     	fmadd	s2, s1, s2, s3
     450: bc3c7b22     	str	s2, [x25, x28, lsl #2]
     454: 9100079c     	add	x28, x28, #0x1
     458: eb11039f     	cmp	x28, x17
     45c: 54ffff43     	b.lo	0x444 <sgemm_full_blocked_no_pack+0x444>
     460: 91000610     	add	x16, x16, #0x1
     464: 8b0e02b5     	add	x21, x21, x14
     468: 8b0e037b     	add	x27, x27, x14
     46c: eb17021f     	cmp	x16, x23
     470: 54fffca3     	b.lo	0x404 <sgemm_full_blocked_no_pack+0x404>
     474: 910004e7     	add	x7, x7, #0x1
     478: 8b080252     	add	x18, x18, x8
     47c: 8b080339     	add	x25, x25, x8
     480: eb1300ff     	cmp	x7, x19
     484: 54fffb43     	b.lo	0x3ec <sgemm_full_blocked_no_pack+0x3ec>
     488: 17ffff8b     	b	0x2b4 <sgemm_full_blocked_no_pack+0x2b4>
     48c: a94b4ff4     	ldp	x20, x19, [sp, #0xb0]
     490: a94a57f6     	ldp	x22, x21, [sp, #0xa0]
     494: a9495ff8     	ldp	x24, x23, [sp, #0x90]
     498: a94867fa     	ldp	x26, x25, [sp, #0x80]
     49c: a9476ffc     	ldp	x28, x27, [sp, #0x70]
     4a0: a9467bfd     	ldp	x29, x30, [sp, #0x60]
     4a4: 910303ff     	add	sp, sp, #0xc0
     4a8: d65f03c0     	ret
