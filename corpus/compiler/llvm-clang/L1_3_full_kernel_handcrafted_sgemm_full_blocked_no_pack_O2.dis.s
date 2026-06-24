
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_no_pack>:
       0: d102c3ff     	sub	sp, sp, #0xb0
       4: a9057bfd     	stp	x29, x30, [sp, #0x50]
       8: a9066ffc     	stp	x28, x27, [sp, #0x60]
       c: a90767fa     	stp	x26, x25, [sp, #0x70]
      10: a9085ff8     	stp	x24, x23, [sp, #0x80]
      14: a90957f6     	stp	x22, x21, [sp, #0x90]
      18: a90a4ff4     	stp	x20, x19, [sp, #0xa0]
      1c: 7100041f     	cmp	w0, #0x1
      20: f90003e7     	str	x7, [sp]
      24: f90023e3     	str	x3, [sp, #0x40]
      28: a9028be5     	stp	x5, x2, [sp, #0x28]
      2c: b9000fe0     	str	w0, [sp, #0xc]
      30: 5400164b     	b.lt	0x2f8 <sgemm_full_blocked_no_pack+0x2f8>
      34: b9400fea     	ldr	w10, [sp, #0xc]
      38: f94023ee     	ldr	x14, [sp, #0x40]
      3c: 937e7c8b     	sbfiz	x11, x4, #2, #32
      40: b940b3e8     	ldr	w8, [sp, #0xb0]
      44: aa1f03e9     	mov	x9, xzr
      48: 2a0a03ea     	mov	w10, w10
      4c: 910041cd     	add	x13, x14, #0x10
      50: f90013ea     	str	x10, [sp, #0x20]
      54: 2a0103ea     	mov	w10, w1
      58: 927d6d4c     	and	x12, x10, #0x7ffffff8
      5c: 14000007     	b	0x78 <sgemm_full_blocked_no_pack+0x78>
      60: f94013ef     	ldr	x15, [sp, #0x20]
      64: 91000529     	add	x9, x9, #0x1
      68: 8b0b01ad     	add	x13, x13, x11
      6c: 8b0b01ce     	add	x14, x14, x11
      70: eb0f013f     	cmp	x9, x15
      74: 54000360     	b.eq	0xe0 <sgemm_full_blocked_no_pack+0xe0>
      78: 7100043f     	cmp	w1, #0x1
      7c: 54ffff2b     	b.lt	0x60 <sgemm_full_blocked_no_pack+0x60>
      80: 7100203f     	cmp	w1, #0x8
      84: 54000062     	b.hs	0x90 <sgemm_full_blocked_no_pack+0x90>
      88: aa1f03f0     	mov	x16, xzr
      8c: 1400000d     	b	0xc0 <sgemm_full_blocked_no_pack+0xc0>
      90: aa0d03ef     	mov	x15, x13
      94: 927d6d50     	and	x16, x10, #0x7ffffff8
      98: ad7f8de2     	ldp	q2, q3, [x15, #-0x10]
      9c: f1002210     	subs	x16, x16, #0x8
      a0: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
      a4: 4f819063     	fmul	v3.4s, v3.4s, v1.s[0]
      a8: ad3f8de2     	stp	q2, q3, [x15, #-0x10]
      ac: 910081ef     	add	x15, x15, #0x20
      b0: 54ffff41     	b.ne	0x98 <sgemm_full_blocked_no_pack+0x98>
      b4: eb0a019f     	cmp	x12, x10
      b8: 927d6d50     	and	x16, x10, #0x7ffffff8
      bc: 54fffd20     	b.eq	0x60 <sgemm_full_blocked_no_pack+0x60>
      c0: 8b1009cf     	add	x15, x14, x16, lsl #2
      c4: cb100150     	sub	x16, x10, x16
      c8: bd4001e2     	ldr	s2, [x15]
      cc: f1000610     	subs	x16, x16, #0x1
      d0: 1e220822     	fmul	s2, s1, s2
      d4: bc0045e2     	str	s2, [x15], #0x4
      d8: 54ffff81     	b.ne	0xc8 <sgemm_full_blocked_no_pack+0xc8>
      dc: 17ffffe1     	b	0x60 <sgemm_full_blocked_no_pack+0x60>
      e0: f9401bec     	ldr	x12, [sp, #0x30]
      e4: 93797d0f     	sbfiz	x15, x8, #7, #32
      e8: 937e7d10     	sbfiz	x16, x8, #2, #32
      ec: f94023e8     	ldr	x8, [sp, #0x40]
      f0: aa1f03eb     	mov	x11, xzr
      f4: 93407cc9     	sxtw	x9, w6
      f8: 93407d8c     	sxtw	x12, w12
      fc: 93407c2a     	sxtw	x10, w1
     100: 937e7c8e     	sbfiz	x14, x4, #2, #32
     104: 91004108     	add	x8, x8, #0x10
     108: 52800412     	mov	w18, #0x20              // =32
     10c: f90027ec     	str	x12, [sp, #0x48]
     110: 93797c8c     	sbfiz	x12, x4, #7, #32
     114: f9001fe8     	str	x8, [sp, #0x38]
     118: f9000bec     	str	x12, [sp, #0x10]
     11c: 1400000c     	b	0x14c <sgemm_full_blocked_no_pack+0x14c>
     120: a941a3ec     	ldp	x12, x8, [sp, #0x18]
     124: f9400beb     	ldr	x11, [sp, #0x10]
     128: eb08019f     	cmp	x12, x8
     12c: f9401fe8     	ldr	x8, [sp, #0x38]
     130: 8b0b0108     	add	x8, x8, x11
     134: f9001fe8     	str	x8, [sp, #0x38]
     138: f94023e8     	ldr	x8, [sp, #0x40]
     13c: 8b0b0108     	add	x8, x8, x11
     140: aa0c03eb     	mov	x11, x12
     144: f90023e8     	str	x8, [sp, #0x40]
     148: 54000d82     	b.hs	0x2f8 <sgemm_full_blocked_no_pack+0x2f8>
     14c: f9401be8     	ldr	x8, [sp, #0x30]
     150: 7100051f     	cmp	w8, #0x1
     154: 91008168     	add	x8, x11, #0x20
     158: f9000fe8     	str	x8, [sp, #0x18]
     15c: 54fffe2b     	b.lt	0x120 <sgemm_full_blocked_no_pack+0x120>
     160: b9400fe8     	ldr	w8, [sp, #0xc]
     164: f94013ec     	ldr	x12, [sp, #0x20]
     168: 91008171     	add	x17, x11, #0x20
     16c: aa1f03ed     	mov	x13, xzr
     170: 4b0b0108     	sub	w8, w8, w11
     174: eb0c023f     	cmp	x17, x12
     178: 1a928108     	csel	w8, w8, w18, hi
     17c: 93407d06     	sxtw	x6, w8
     180: f94003e8     	ldr	x8, [sp]
     184: aa0803e0     	mov	x0, x8
     188: 91004107     	add	x7, x8, #0x10
     18c: 14000007     	b	0x1a8 <sgemm_full_blocked_no_pack+0x1a8>
     190: f94027e8     	ldr	x8, [sp, #0x48]
     194: 8b0f00e7     	add	x7, x7, x15
     198: 8b0f0000     	add	x0, x0, x15
     19c: aa1503ed     	mov	x13, x21
     1a0: eb0802bf     	cmp	x21, x8
     1a4: 54fffbea     	b.ge	0x120 <sgemm_full_blocked_no_pack+0x120>
     1a8: 7100043f     	cmp	w1, #0x1
     1ac: 910081b5     	add	x21, x13, #0x20
     1b0: 54ffff0b     	b.lt	0x190 <sgemm_full_blocked_no_pack+0x190>
     1b4: a9430bec     	ldp	x12, x2, [sp, #0x30]
     1b8: aa1f03e8     	mov	x8, xzr
     1bc: a94447e3     	ldp	x3, x17, [sp, #0x40]
     1c0: aa0003f3     	mov	x19, x0
     1c4: aa0703e5     	mov	x5, x7
     1c8: 4b0d018c     	sub	w12, w12, w13
     1cc: eb1102bf     	cmp	x21, x17
     1d0: f94017f1     	ldr	x17, [sp, #0x28]
     1d4: 1a92c18c     	csel	w12, w12, w18, gt
     1d8: 8b0d0a36     	add	x22, x17, x13, lsl #2
     1dc: 93407d97     	sxtw	x23, w12
     1e0: 14000008     	b	0x200 <sgemm_full_blocked_no_pack+0x200>
     1e4: 91020042     	add	x2, x2, #0x80
     1e8: 910200a5     	add	x5, x5, #0x80
     1ec: eb0a039f     	cmp	x28, x10
     1f0: 91020063     	add	x3, x3, #0x80
     1f4: 91020273     	add	x19, x19, #0x80
     1f8: aa1c03e8     	mov	x8, x28
     1fc: 54fffcaa     	b.ge	0x190 <sgemm_full_blocked_no_pack+0x190>
     200: 710004df     	cmp	w6, #0x1
     204: 9100811c     	add	x28, x8, #0x20
     208: 54fffeeb     	b.lt	0x1e4 <sgemm_full_blocked_no_pack+0x1e4>
     20c: 4b080028     	sub	w8, w1, w8
     210: eb0a039f     	cmp	x28, x10
     214: aa1f03fd     	mov	x29, xzr
     218: 1a92c108     	csel	w8, w8, w18, gt
     21c: aa0303f9     	mov	x25, x3
     220: aa0203f1     	mov	x17, x2
     224: 93407d1e     	sxtw	x30, w8
     228: 927d6fc8     	and	x8, x30, #0x7ffffff8
     22c: 14000006     	b	0x244 <sgemm_full_blocked_no_pack+0x244>
     230: 910007bd     	add	x29, x29, #0x1
     234: 8b0e0231     	add	x17, x17, x14
     238: 8b0e0339     	add	x25, x25, x14
     23c: eb0603bf     	cmp	x29, x6
     240: 54fffd2a     	b.ge	0x1e4 <sgemm_full_blocked_no_pack+0x1e4>
     244: 710006ff     	cmp	w23, #0x1
     248: 54ffff4b     	b.lt	0x230 <sgemm_full_blocked_no_pack+0x230>
     24c: 8b0b03ac     	add	x12, x29, x11
     250: aa1f03ed     	mov	x13, xzr
     254: aa1303f8     	mov	x24, x19
     258: 9b097d8c     	mul	x12, x12, x9
     25c: aa0503f4     	mov	x20, x5
     260: 8b0c0ac4     	add	x4, x22, x12, lsl #2
     264: 14000006     	b	0x27c <sgemm_full_blocked_no_pack+0x27c>
     268: 910005ad     	add	x13, x13, #0x1
     26c: 8b100294     	add	x20, x20, x16
     270: 8b100318     	add	x24, x24, x16
     274: eb1701bf     	cmp	x13, x23
     278: 54fffdca     	b.ge	0x230 <sgemm_full_blocked_no_pack+0x230>
     27c: 710007df     	cmp	w30, #0x1
     280: 54ffff4b     	b.lt	0x268 <sgemm_full_blocked_no_pack+0x268>
     284: bc6d7881     	ldr	s1, [x4, x13, lsl #2]
     288: 710023df     	cmp	w30, #0x8
     28c: 1e210801     	fmul	s1, s0, s1
     290: 54000062     	b.hs	0x29c <sgemm_full_blocked_no_pack+0x29c>
     294: aa1f03ec     	mov	x12, xzr
     298: 14000010     	b	0x2d8 <sgemm_full_blocked_no_pack+0x2d8>
     29c: aa1403fa     	mov	x26, x20
     2a0: aa1103fb     	mov	x27, x17
     2a4: 927d6fcc     	and	x12, x30, #0x7ffffff8
     2a8: ad7f9762     	ldp	q2, q5, [x27, #-0x10]
     2ac: f100218c     	subs	x12, x12, #0x8
     2b0: ad7f9343     	ldp	q3, q4, [x26, #-0x10]
     2b4: 9100835a     	add	x26, x26, #0x20
     2b8: 4f811062     	fmla	v2.4s, v3.4s, v1.s[0]
     2bc: 4f811085     	fmla	v5.4s, v4.4s, v1.s[0]
     2c0: ad3f9762     	stp	q2, q5, [x27, #-0x10]
     2c4: 9100837b     	add	x27, x27, #0x20
     2c8: 54ffff01     	b.ne	0x2a8 <sgemm_full_blocked_no_pack+0x2a8>
     2cc: eb1e011f     	cmp	x8, x30
     2d0: 927d6fcc     	and	x12, x30, #0x7ffffff8
     2d4: 54fffca0     	b.eq	0x268 <sgemm_full_blocked_no_pack+0x268>
     2d8: bc6c7b02     	ldr	s2, [x24, x12, lsl #2]
     2dc: bc6c7b23     	ldr	s3, [x25, x12, lsl #2]
     2e0: 1f020c22     	fmadd	s2, s1, s2, s3
     2e4: bc2c7b22     	str	s2, [x25, x12, lsl #2]
     2e8: 9100058c     	add	x12, x12, #0x1
     2ec: eb1e019f     	cmp	x12, x30
     2f0: 54ffff4b     	b.lt	0x2d8 <sgemm_full_blocked_no_pack+0x2d8>
     2f4: 17ffffdd     	b	0x268 <sgemm_full_blocked_no_pack+0x268>
     2f8: a94a4ff4     	ldp	x20, x19, [sp, #0xa0]
     2fc: a94957f6     	ldp	x22, x21, [sp, #0x90]
     300: a9485ff8     	ldp	x24, x23, [sp, #0x80]
     304: a94767fa     	ldp	x26, x25, [sp, #0x70]
     308: a9466ffc     	ldp	x28, x27, [sp, #0x60]
     30c: a9457bfd     	ldp	x29, x30, [sp, #0x50]
     310: 9102c3ff     	add	sp, sp, #0xb0
     314: d65f03c0     	ret
