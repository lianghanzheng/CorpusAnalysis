
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_prefetch>:
       0: d10383ff     	sub	sp, sp, #0xe0
       4: 6d0723e9     	stp	d9, d8, [sp, #0x70]
       8: a9087bfd     	stp	x29, x30, [sp, #0x80]
       c: a9096ffc     	stp	x28, x27, [sp, #0x90]
      10: a90a67fa     	stp	x26, x25, [sp, #0xa0]
      14: a90b5ff8     	stp	x24, x23, [sp, #0xb0]
      18: a90c57f6     	stp	x22, x21, [sp, #0xc0]
      1c: a90d4ff4     	stp	x20, x19, [sp, #0xd0]
      20: 7100041f     	cmp	w0, #0x1
      24: a9040fe5     	stp	x5, x3, [sp, #0x40]
      28: a90507e4     	stp	x4, x1, [sp, #0x50]
      2c: 540015cb     	b.lt	0x2e4 <sgemm_full_blocked_8x8_prefetch+0x2e4>
      30: f9402fe8     	ldr	x8, [sp, #0x58]
      34: 7100051f     	cmp	w8, #0x1
      38: 5400156b     	b.lt	0x2e4 <sgemm_full_blocked_8x8_prefetch+0x2e4>
      3c: 531e744a     	lsl	w10, w2, #2
      40: f94027f4     	ldr	x20, [sp, #0x48]
      44: 531f7848     	lsl	w8, w2, #1
      48: f9402fee     	ldr	x14, [sp, #0x58]
      4c: 531d704f     	lsl	w15, w2, #3
      50: 937e7c47     	sbfiz	x7, x2, #2, #32
      54: 0b020143     	add	w3, w10, w2
      58: 8b0a0a8a     	add	x10, x20, x10, lsl #2
      5c: 0b020101     	add	w1, w8, w2
      60: 8b030a83     	add	x3, x20, x3, lsl #2
      64: 93407dcb     	sxtw	x11, w14
      68: 937f7dcc     	sbfiz	x12, x14, #1, #32
      6c: 8b080a88     	add	x8, x20, x8, lsl #2
      70: 937e7dcd     	sbfiz	x13, x14, #2, #32
      74: 937d7dd2     	sbfiz	x18, x14, #3, #32
      78: a9020fea     	stp	x10, x3, [sp, #0x20]
      7c: 8b010a8a     	add	x10, x20, x1, lsl #2
      80: 531f7824     	lsl	w4, w1, #1
      84: 2a0203ee     	mov	w14, w2
      88: 290c03ef     	stp	w15, w0, [sp, #0x60]
      8c: 4b0201e5     	sub	w5, w15, w2
      90: 8b0b018f     	add	x15, x12, x11
      94: d37ef5d3     	lsl	x19, x14, #2
      98: a9012be8     	stp	x8, x10, [sp, #0x10]
      9c: f9402be8     	ldr	x8, [sp, #0x50]
      a0: d37ff9f1     	lsl	x17, x15, #1
      a4: d37ef566     	lsl	x6, x11, #2
      a8: 8b050a85     	add	x5, x20, x5, lsl #2
      ac: 8b040a84     	add	x4, x20, x4, lsl #2
      b0: 2a1f03e9     	mov	w9, wzr
      b4: 8b0b01b0     	add	x16, x13, x11
      b8: cb0b0252     	sub	x18, x18, x11
      bc: d1001d7a     	sub	x26, x11, #0x7
      c0: 9100410a     	add	x10, x8, #0x10
      c4: 8b130288     	add	x8, x20, x19
      c8: f90037ff     	str	xzr, [sp, #0x68]
      cc: a90317e4     	stp	x4, x5, [sp, #0x30]
      d0: a9002be8     	stp	x8, x10, [sp]
      d4: 14000008     	b	0xf4 <sgemm_full_blocked_8x8_prefetch+0xf4>
      d8: 294c03ea     	ldp	w10, w0, [sp, #0x60]
      dc: f94037e8     	ldr	x8, [sp, #0x68]
      e0: 11002129     	add	w9, w9, #0x8
      e4: 6b00013f     	cmp	w9, w0
      e8: 0b0a0108     	add	w8, w8, w10
      ec: f90037e8     	str	x8, [sp, #0x68]
      f0: 54000faa     	b.ge	0x2e4 <sgemm_full_blocked_8x8_prefetch+0x2e4>
      f4: 4b090008     	sub	w8, w0, w9
      f8: 7100211f     	cmp	w8, #0x8
      fc: 54fffeeb     	b.lt	0xd8 <sgemm_full_blocked_8x8_prefetch+0xd8>
     100: 93407d28     	sxtw	x8, w9
     104: a9440fe1     	ldp	x1, x3, [sp, #0x40]
     108: f9402fea     	ldr	x10, [sp, #0x58]
     10c: aa1f03fd     	mov	x29, xzr
     110: 9b080cfe     	madd	x30, x7, x8, x3
     114: f94037e8     	ldr	x8, [sp, #0x68]
     118: 937e7d08     	sbfiz	x8, x8, #2, #32
     11c: 1b0a7d2a     	mul	w10, w9, w10
     120: 8b080074     	add	x20, x3, x8
     124: a9430fe0     	ldp	x0, x3, [sp, #0x30]
     128: 8b2ac839     	add	x25, x1, w10, sxtw #2
     12c: f94003ea     	ldr	x10, [sp]
     130: 8b080065     	add	x5, x3, x8
     134: 8b080015     	add	x21, x0, x8
     138: 8b08015c     	add	x28, x10, x8
     13c: a9420fe0     	ldp	x0, x3, [sp, #0x20]
     140: 8b080076     	add	x22, x3, x8
     144: 8b080017     	add	x23, x0, x8
     148: a9410fe0     	ldp	x0, x3, [sp, #0x10]
     14c: 8b080078     	add	x24, x3, x8
     150: 8b080004     	add	x4, x0, x8
     154: f94007e8     	ldr	x8, [sp, #0x8]
     158: f9402be3     	ldr	x3, [sp, #0x50]
     15c: 14000026     	b	0x1f4 <sgemm_full_blocked_8x8_prefetch+0x1f4>
     160: 6f00e400     	movi	v0.2d, #0000000000000000
     164: 6f00e401     	movi	v1.2d, #0000000000000000
     168: 6f00e402     	movi	v2.2d, #0000000000000000
     16c: 6f00e403     	movi	v3.2d, #0000000000000000
     170: 6f00e404     	movi	v4.2d, #0000000000000000
     174: 6f00e405     	movi	v5.2d, #0000000000000000
     178: 6f00e406     	movi	v6.2d, #0000000000000000
     17c: 6f00e407     	movi	v7.2d, #0000000000000000
     180: 6f00e410     	movi	v16.2d, #0000000000000000
     184: 6f00e411     	movi	v17.2d, #0000000000000000
     188: 6f00e412     	movi	v18.2d, #0000000000000000
     18c: 6f00e413     	movi	v19.2d, #0000000000000000
     190: 6f00e414     	movi	v20.2d, #0000000000000000
     194: 6f00e415     	movi	v21.2d, #0000000000000000
     198: 6f00e416     	movi	v22.2d, #0000000000000000
     19c: 6f00e417     	movi	v23.2d, #0000000000000000
     1a0: 8b1d0b2a     	add	x10, x25, x29, lsl #2
     1a4: 8b0b0941     	add	x1, x10, x11, lsl #2
     1a8: 8b0c095b     	add	x27, x10, x12, lsl #2
     1ac: ad005d56     	stp	q22, q23, [x10]
     1b0: ad005434     	stp	q20, q21, [x1]
     1b4: 8b0f0941     	add	x1, x10, x15, lsl #2
     1b8: ad004f72     	stp	q18, q19, [x27]
     1bc: 8b0d095b     	add	x27, x10, x13, lsl #2
     1c0: ad004430     	stp	q16, q17, [x1]
     1c4: 8b100941     	add	x1, x10, x16, lsl #2
     1c8: ad001f66     	stp	q6, q7, [x27]
     1cc: 8b11095b     	add	x27, x10, x17, lsl #2
     1d0: 8b12094a     	add	x10, x10, x18, lsl #2
     1d4: ad001424     	stp	q4, q5, [x1]
     1d8: ad000f62     	stp	q2, q3, [x27]
     1dc: ad000540     	stp	q0, q1, [x10]
     1e0: 910023bd     	add	x29, x29, #0x8
     1e4: 91008063     	add	x3, x3, #0x20
     1e8: 91008108     	add	x8, x8, #0x20
     1ec: eb0b03bf     	cmp	x29, x11
     1f0: 54fff74a     	b.ge	0xd8 <sgemm_full_blocked_8x8_prefetch+0xd8>
     1f4: eb1a03bf     	cmp	x29, x26
     1f8: 54ffff4a     	b.ge	0x1e0 <sgemm_full_blocked_8x8_prefetch+0x1e0>
     1fc: 7100045f     	cmp	w2, #0x1
     200: aa0e03e1     	mov	x1, x14
     204: aa1e03fb     	mov	x27, x30
     208: aa0303ea     	mov	x10, x3
     20c: 54fffaab     	b.lt	0x160 <sgemm_full_blocked_8x8_prefetch+0x160>
     210: f9800360     	prfm	pldl1keep, [x27]
     214: f1000421     	subs	x1, x1, #0x1
     218: f9800140     	prfm	pldl1keep, [x10]
     21c: 8b06014a     	add	x10, x10, x6
     220: 8b07037b     	add	x27, x27, x7
     224: 54ffff61     	b.ne	0x210 <sgemm_full_blocked_8x8_prefetch+0x210>
     228: 6f00e400     	movi	v0.2d, #0000000000000000
     22c: 6f00e401     	movi	v1.2d, #0000000000000000
     230: aa0803fb     	mov	x27, x8
     234: 6f00e402     	movi	v2.2d, #0000000000000000
     238: 6f00e403     	movi	v3.2d, #0000000000000000
     23c: 6f00e404     	movi	v4.2d, #0000000000000000
     240: 6f00e405     	movi	v5.2d, #0000000000000000
     244: 6f00e406     	movi	v6.2d, #0000000000000000
     248: 6f00e407     	movi	v7.2d, #0000000000000000
     24c: 6f00e410     	movi	v16.2d, #0000000000000000
     250: 6f00e411     	movi	v17.2d, #0000000000000000
     254: 6f00e412     	movi	v18.2d, #0000000000000000
     258: 6f00e413     	movi	v19.2d, #0000000000000000
     25c: 6f00e414     	movi	v20.2d, #0000000000000000
     260: 6f00e415     	movi	v21.2d, #0000000000000000
     264: 6f00e416     	movi	v22.2d, #0000000000000000
     268: 6f00e417     	movi	v23.2d, #0000000000000000
     26c: ad7ff77a     	ldp	q26, q29, [x27, #-0x10]
     270: 8b06037b     	add	x27, x27, x6
     274: bc616a98     	ldr	s24, [x20, x1]
     278: bc616b99     	ldr	s25, [x28, x1]
     27c: bc61689b     	ldr	s27, [x4, x1]
     280: bc616b1c     	ldr	s28, [x24, x1]
     284: bc616afe     	ldr	s30, [x23, x1]
     288: bc616adf     	ldr	s31, [x22, x1]
     28c: 4f981356     	fmla	v22.4s, v26.4s, v24.s[0]
     290: 4f991354     	fmla	v20.4s, v26.4s, v25.s[0]
     294: bc616aa8     	ldr	s8, [x21, x1]
     298: bc6168a9     	ldr	s9, [x5, x1]
     29c: 4f9b1352     	fmla	v18.4s, v26.4s, v27.s[0]
     2a0: 4f9c1350     	fmla	v16.4s, v26.4s, v28.s[0]
     2a4: 4f9e1346     	fmla	v6.4s, v26.4s, v30.s[0]
     2a8: 4f9f1344     	fmla	v4.4s, v26.4s, v31.s[0]
     2ac: 91001021     	add	x1, x1, #0x4
     2b0: 4f881342     	fmla	v2.4s, v26.4s, v8.s[0]
     2b4: 4f891340     	fmla	v0.4s, v26.4s, v9.s[0]
     2b8: eb01027f     	cmp	x19, x1
     2bc: 4f9813b7     	fmla	v23.4s, v29.4s, v24.s[0]
     2c0: 4f9913b5     	fmla	v21.4s, v29.4s, v25.s[0]
     2c4: 4f9b13b3     	fmla	v19.4s, v29.4s, v27.s[0]
     2c8: 4f9c13b1     	fmla	v17.4s, v29.4s, v28.s[0]
     2cc: 4f9e13a7     	fmla	v7.4s, v29.4s, v30.s[0]
     2d0: 4f9f13a5     	fmla	v5.4s, v29.4s, v31.s[0]
     2d4: 4f8813a3     	fmla	v3.4s, v29.4s, v8.s[0]
     2d8: 4f8913a1     	fmla	v1.4s, v29.4s, v9.s[0]
     2dc: 54fffc81     	b.ne	0x26c <sgemm_full_blocked_8x8_prefetch+0x26c>
     2e0: 17ffffb0     	b	0x1a0 <sgemm_full_blocked_8x8_prefetch+0x1a0>
     2e4: a94d4ff4     	ldp	x20, x19, [sp, #0xd0]
     2e8: a94c57f6     	ldp	x22, x21, [sp, #0xc0]
     2ec: a94b5ff8     	ldp	x24, x23, [sp, #0xb0]
     2f0: a94a67fa     	ldp	x26, x25, [sp, #0xa0]
     2f4: a9496ffc     	ldp	x28, x27, [sp, #0x90]
     2f8: a9487bfd     	ldp	x29, x30, [sp, #0x80]
     2fc: 6d4723e9     	ldp	d9, d8, [sp, #0x70]
     300: 910383ff     	add	sp, sp, #0xe0
     304: d65f03c0     	ret
