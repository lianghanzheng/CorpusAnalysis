
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_restrict>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400136b     	b.lt	0x270 <sgemm_full_blocked_8x8_restrict+0x270>
       8: 7100043f     	cmp	w1, #0x1
       c: 5400132b     	b.lt	0x270 <sgemm_full_blocked_8x8_restrict+0x270>
      10: 6db923e9     	stp	d9, d8, [sp, #-0x70]!
      14: a9017bfd     	stp	x29, x30, [sp, #0x10]
      18: a9026ffc     	stp	x28, x27, [sp, #0x20]
      1c: a90367fa     	stp	x26, x25, [sp, #0x30]
      20: a9045ff8     	stp	x24, x23, [sp, #0x40]
      24: a90557f6     	stp	x22, x21, [sp, #0x50]
      28: a9064ff4     	stp	x20, x19, [sp, #0x60]
      2c: 531f7856     	lsl	w22, w2, #1
      30: 531e7454     	lsl	w20, w2, #2
      34: 531d704c     	lsl	w12, w2, #3
      38: 93407c29     	sxtw	x9, w1
      3c: 937f7c2a     	sbfiz	x10, x1, #1, #32
      40: 2a0203f1     	mov	w17, w2
      44: 0b0202d5     	add	w21, w22, w2
      48: 937e7c2b     	sbfiz	x11, x1, #2, #32
      4c: 937d7c2f     	sbfiz	x15, x1, #3, #32
      50: 531f7aa7     	lsl	w7, w21, #1
      54: 0b020293     	add	w19, w20, w2
      58: 4b020186     	sub	w6, w12, w2
      5c: 8b09014c     	add	x12, x10, x9
      60: d37ef631     	lsl	x17, x17, #2
      64: 937b7c52     	sbfiz	x18, x2, #5, #32
      68: d37ff98e     	lsl	x14, x12, #1
      6c: d37ef521     	lsl	x1, x9, #2
      70: 8b060866     	add	x6, x3, x6, lsl #2
      74: 8b070867     	add	x7, x3, x7, lsl #2
      78: 8b130873     	add	x19, x3, x19, lsl #2
      7c: 8b140874     	add	x20, x3, x20, lsl #2
      80: 8b150875     	add	x21, x3, x21, lsl #2
      84: 8b160876     	add	x22, x3, x22, lsl #2
      88: aa1f03e8     	mov	x8, xzr
      8c: 8b09016d     	add	x13, x11, x9
      90: cb0901ef     	sub	x15, x15, x9
      94: 2a0003f0     	mov	w16, w0
      98: d1001d37     	sub	x23, x9, #0x7
      9c: 91004084     	add	x4, x4, #0x10
      a0: 8b110078     	add	x24, x3, x17
      a4: 1400000c     	b	0xd4 <sgemm_full_blocked_8x8_restrict+0xd4>
      a8: 91002108     	add	x8, x8, #0x8
      ac: 8b120063     	add	x3, x3, x18
      b0: 8b1200c6     	add	x6, x6, x18
      b4: 8b1200e7     	add	x7, x7, x18
      b8: 8b120273     	add	x19, x19, x18
      bc: 8b120294     	add	x20, x20, x18
      c0: eb10011f     	cmp	x8, x16
      c4: 8b1202b5     	add	x21, x21, x18
      c8: 8b1202d6     	add	x22, x22, x18
      cc: 8b120318     	add	x24, x24, x18
      d0: 54000c22     	b.hs	0x254 <sgemm_full_blocked_8x8_restrict+0x254>
      d4: 4b080019     	sub	w25, w0, w8
      d8: 7100233f     	cmp	w25, #0x8
      dc: 54fffe6b     	b.lt	0xa8 <sgemm_full_blocked_8x8_restrict+0xa8>
      e0: 9b097d1a     	mul	x26, x8, x9
      e4: aa1f03f9     	mov	x25, xzr
      e8: aa0403fb     	mov	x27, x4
      ec: 8b1a08ba     	add	x26, x5, x26, lsl #2
      f0: 14000025     	b	0x184 <sgemm_full_blocked_8x8_restrict+0x184>
      f4: 6f00e400     	movi	v0.2d, #0000000000000000
      f8: 6f00e401     	movi	v1.2d, #0000000000000000
      fc: 6f00e402     	movi	v2.2d, #0000000000000000
     100: 6f00e403     	movi	v3.2d, #0000000000000000
     104: 6f00e404     	movi	v4.2d, #0000000000000000
     108: 6f00e405     	movi	v5.2d, #0000000000000000
     10c: 6f00e406     	movi	v6.2d, #0000000000000000
     110: 6f00e407     	movi	v7.2d, #0000000000000000
     114: 6f00e410     	movi	v16.2d, #0000000000000000
     118: 6f00e411     	movi	v17.2d, #0000000000000000
     11c: 6f00e412     	movi	v18.2d, #0000000000000000
     120: 6f00e413     	movi	v19.2d, #0000000000000000
     124: 6f00e414     	movi	v20.2d, #0000000000000000
     128: 6f00e415     	movi	v21.2d, #0000000000000000
     12c: 6f00e416     	movi	v22.2d, #0000000000000000
     130: 6f00e417     	movi	v23.2d, #0000000000000000
     134: 8b190b5c     	add	x28, x26, x25, lsl #2
     138: 8b090b9d     	add	x29, x28, x9, lsl #2
     13c: 8b0a0b9e     	add	x30, x28, x10, lsl #2
     140: ad005f96     	stp	q22, q23, [x28]
     144: ad0057b4     	stp	q20, q21, [x29]
     148: 8b0c0b9d     	add	x29, x28, x12, lsl #2
     14c: ad004fd2     	stp	q18, q19, [x30]
     150: 8b0b0b9e     	add	x30, x28, x11, lsl #2
     154: ad0047b0     	stp	q16, q17, [x29]
     158: 8b0d0b9d     	add	x29, x28, x13, lsl #2
     15c: ad001fc6     	stp	q6, q7, [x30]
     160: 8b0e0b9e     	add	x30, x28, x14, lsl #2
     164: 8b0f0b9c     	add	x28, x28, x15, lsl #2
     168: ad0017a4     	stp	q4, q5, [x29]
     16c: ad000fc2     	stp	q2, q3, [x30]
     170: ad000780     	stp	q0, q1, [x28]
     174: 91002339     	add	x25, x25, #0x8
     178: 9100837b     	add	x27, x27, #0x20
     17c: eb09033f     	cmp	x25, x9
     180: 54fff94a     	b.ge	0xa8 <sgemm_full_blocked_8x8_restrict+0xa8>
     184: eb17033f     	cmp	x25, x23
     188: 54ffff6a     	b.ge	0x174 <sgemm_full_blocked_8x8_restrict+0x174>
     18c: 7100045f     	cmp	w2, #0x1
     190: 54fffb2b     	b.lt	0xf4 <sgemm_full_blocked_8x8_restrict+0xf4>
     194: 6f00e400     	movi	v0.2d, #0000000000000000
     198: 6f00e401     	movi	v1.2d, #0000000000000000
     19c: aa1f03fc     	mov	x28, xzr
     1a0: 6f00e402     	movi	v2.2d, #0000000000000000
     1a4: 6f00e403     	movi	v3.2d, #0000000000000000
     1a8: aa1b03fd     	mov	x29, x27
     1ac: 6f00e404     	movi	v4.2d, #0000000000000000
     1b0: 6f00e405     	movi	v5.2d, #0000000000000000
     1b4: 6f00e406     	movi	v6.2d, #0000000000000000
     1b8: 6f00e407     	movi	v7.2d, #0000000000000000
     1bc: 6f00e410     	movi	v16.2d, #0000000000000000
     1c0: 6f00e411     	movi	v17.2d, #0000000000000000
     1c4: 6f00e412     	movi	v18.2d, #0000000000000000
     1c8: 6f00e413     	movi	v19.2d, #0000000000000000
     1cc: 6f00e414     	movi	v20.2d, #0000000000000000
     1d0: 6f00e415     	movi	v21.2d, #0000000000000000
     1d4: 6f00e416     	movi	v22.2d, #0000000000000000
     1d8: 6f00e417     	movi	v23.2d, #0000000000000000
     1dc: ad7ff7ba     	ldp	q26, q29, [x29, #-0x10]
     1e0: 8b0103bd     	add	x29, x29, x1
     1e4: bc7c6878     	ldr	s24, [x3, x28]
     1e8: bc7c6b19     	ldr	s25, [x24, x28]
     1ec: bc7c6adb     	ldr	s27, [x22, x28]
     1f0: bc7c6abc     	ldr	s28, [x21, x28]
     1f4: bc7c6a9e     	ldr	s30, [x20, x28]
     1f8: bc7c6a7f     	ldr	s31, [x19, x28]
     1fc: 4f981356     	fmla	v22.4s, v26.4s, v24.s[0]
     200: 4f991354     	fmla	v20.4s, v26.4s, v25.s[0]
     204: bc7c68e8     	ldr	s8, [x7, x28]
     208: bc7c68c9     	ldr	s9, [x6, x28]
     20c: 4f9b1352     	fmla	v18.4s, v26.4s, v27.s[0]
     210: 4f9c1350     	fmla	v16.4s, v26.4s, v28.s[0]
     214: 4f9e1346     	fmla	v6.4s, v26.4s, v30.s[0]
     218: 4f9f1344     	fmla	v4.4s, v26.4s, v31.s[0]
     21c: 9100139c     	add	x28, x28, #0x4
     220: 4f881342     	fmla	v2.4s, v26.4s, v8.s[0]
     224: 4f891340     	fmla	v0.4s, v26.4s, v9.s[0]
     228: eb1c023f     	cmp	x17, x28
     22c: 4f9813b7     	fmla	v23.4s, v29.4s, v24.s[0]
     230: 4f9913b5     	fmla	v21.4s, v29.4s, v25.s[0]
     234: 4f9b13b3     	fmla	v19.4s, v29.4s, v27.s[0]
     238: 4f9c13b1     	fmla	v17.4s, v29.4s, v28.s[0]
     23c: 4f9e13a7     	fmla	v7.4s, v29.4s, v30.s[0]
     240: 4f9f13a5     	fmla	v5.4s, v29.4s, v31.s[0]
     244: 4f8813a3     	fmla	v3.4s, v29.4s, v8.s[0]
     248: 4f8913a1     	fmla	v1.4s, v29.4s, v9.s[0]
     24c: 54fffc81     	b.ne	0x1dc <sgemm_full_blocked_8x8_restrict+0x1dc>
     250: 17ffffb9     	b	0x134 <sgemm_full_blocked_8x8_restrict+0x134>
     254: a9464ff4     	ldp	x20, x19, [sp, #0x60]
     258: a94557f6     	ldp	x22, x21, [sp, #0x50]
     25c: a9445ff8     	ldp	x24, x23, [sp, #0x40]
     260: a94367fa     	ldp	x26, x25, [sp, #0x30]
     264: a9426ffc     	ldp	x28, x27, [sp, #0x20]
     268: a9417bfd     	ldp	x29, x30, [sp, #0x10]
     26c: 6cc723e9     	ldp	d9, d8, [sp], #0x70
     270: d65f03c0     	ret
