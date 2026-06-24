
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_restrict>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400132b     	b.lt	0x268 <sgemm_full_blocked_8x8_restrict+0x268>
       8: 7100043f     	cmp	w1, #0x1
       c: 540012eb     	b.lt	0x268 <sgemm_full_blocked_8x8_restrict+0x268>
      10: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
      14: a9016ffc     	stp	x28, x27, [sp, #0x10]
      18: a90267fa     	stp	x26, x25, [sp, #0x20]
      1c: a9035ff8     	stp	x24, x23, [sp, #0x30]
      20: a90457f6     	stp	x22, x21, [sp, #0x40]
      24: a9054ff4     	stp	x20, x19, [sp, #0x50]
      28: 531f7856     	lsl	w22, w2, #1
      2c: 531e7454     	lsl	w20, w2, #2
      30: 531d704c     	lsl	w12, w2, #3
      34: 93407c29     	sxtw	x9, w1
      38: 937f7c2a     	sbfiz	x10, x1, #1, #32
      3c: 2a0203f1     	mov	w17, w2
      40: 0b0202d5     	add	w21, w22, w2
      44: 937e7c2b     	sbfiz	x11, x1, #2, #32
      48: 937d7c2f     	sbfiz	x15, x1, #3, #32
      4c: 531f7aa7     	lsl	w7, w21, #1
      50: 0b020293     	add	w19, w20, w2
      54: 4b020186     	sub	w6, w12, w2
      58: 8b09014c     	add	x12, x10, x9
      5c: d37ef631     	lsl	x17, x17, #2
      60: 937b7c52     	sbfiz	x18, x2, #5, #32
      64: d37ff98e     	lsl	x14, x12, #1
      68: d37ef521     	lsl	x1, x9, #2
      6c: 8b060866     	add	x6, x3, x6, lsl #2
      70: 8b070867     	add	x7, x3, x7, lsl #2
      74: 8b130873     	add	x19, x3, x19, lsl #2
      78: 8b140874     	add	x20, x3, x20, lsl #2
      7c: 8b150875     	add	x21, x3, x21, lsl #2
      80: 8b160876     	add	x22, x3, x22, lsl #2
      84: aa1f03e8     	mov	x8, xzr
      88: 8b09016d     	add	x13, x11, x9
      8c: cb0901ef     	sub	x15, x15, x9
      90: 2a0003f0     	mov	w16, w0
      94: d1001d37     	sub	x23, x9, #0x7
      98: 91004084     	add	x4, x4, #0x10
      9c: 8b110078     	add	x24, x3, x17
      a0: 1400000c     	b	0xd0 <sgemm_full_blocked_8x8_restrict+0xd0>
      a4: 91002108     	add	x8, x8, #0x8
      a8: 8b120063     	add	x3, x3, x18
      ac: 8b1200c6     	add	x6, x6, x18
      b0: 8b1200e7     	add	x7, x7, x18
      b4: 8b120273     	add	x19, x19, x18
      b8: 8b120294     	add	x20, x20, x18
      bc: eb10011f     	cmp	x8, x16
      c0: 8b1202b5     	add	x21, x21, x18
      c4: 8b1202d6     	add	x22, x22, x18
      c8: 8b120318     	add	x24, x24, x18
      cc: 54000c22     	b.hs	0x250 <sgemm_full_blocked_8x8_restrict+0x250>
      d0: 4b080019     	sub	w25, w0, w8
      d4: 7100233f     	cmp	w25, #0x8
      d8: 54fffe6b     	b.lt	0xa4 <sgemm_full_blocked_8x8_restrict+0xa4>
      dc: 9b097d1a     	mul	x26, x8, x9
      e0: aa1f03f9     	mov	x25, xzr
      e4: aa0403fb     	mov	x27, x4
      e8: 8b1a08ba     	add	x26, x5, x26, lsl #2
      ec: 14000025     	b	0x180 <sgemm_full_blocked_8x8_restrict+0x180>
      f0: 6f00e400     	movi	v0.2d, #0000000000000000
      f4: 6f00e401     	movi	v1.2d, #0000000000000000
      f8: 6f00e402     	movi	v2.2d, #0000000000000000
      fc: 6f00e403     	movi	v3.2d, #0000000000000000
     100: 6f00e404     	movi	v4.2d, #0000000000000000
     104: 6f00e405     	movi	v5.2d, #0000000000000000
     108: 6f00e406     	movi	v6.2d, #0000000000000000
     10c: 6f00e407     	movi	v7.2d, #0000000000000000
     110: 6f00e410     	movi	v16.2d, #0000000000000000
     114: 6f00e411     	movi	v17.2d, #0000000000000000
     118: 6f00e412     	movi	v18.2d, #0000000000000000
     11c: 6f00e413     	movi	v19.2d, #0000000000000000
     120: 6f00e414     	movi	v20.2d, #0000000000000000
     124: 6f00e415     	movi	v21.2d, #0000000000000000
     128: 6f00e416     	movi	v22.2d, #0000000000000000
     12c: 6f00e417     	movi	v23.2d, #0000000000000000
     130: 8b190b5c     	add	x28, x26, x25, lsl #2
     134: 8b090b9d     	add	x29, x28, x9, lsl #2
     138: 8b0a0b9e     	add	x30, x28, x10, lsl #2
     13c: ad005f96     	stp	q22, q23, [x28]
     140: ad0057b4     	stp	q20, q21, [x29]
     144: 8b0c0b9d     	add	x29, x28, x12, lsl #2
     148: ad004fd2     	stp	q18, q19, [x30]
     14c: 8b0b0b9e     	add	x30, x28, x11, lsl #2
     150: ad0047b0     	stp	q16, q17, [x29]
     154: 8b0d0b9d     	add	x29, x28, x13, lsl #2
     158: ad001fc6     	stp	q6, q7, [x30]
     15c: 8b0e0b9e     	add	x30, x28, x14, lsl #2
     160: 8b0f0b9c     	add	x28, x28, x15, lsl #2
     164: ad0017a4     	stp	q4, q5, [x29]
     168: ad000fc2     	stp	q2, q3, [x30]
     16c: ad000780     	stp	q0, q1, [x28]
     170: 91002339     	add	x25, x25, #0x8
     174: 9100837b     	add	x27, x27, #0x20
     178: eb09033f     	cmp	x25, x9
     17c: 54fff94a     	b.ge	0xa4 <sgemm_full_blocked_8x8_restrict+0xa4>
     180: eb17033f     	cmp	x25, x23
     184: 54ffff6a     	b.ge	0x170 <sgemm_full_blocked_8x8_restrict+0x170>
     188: 7100045f     	cmp	w2, #0x1
     18c: 54fffb2b     	b.lt	0xf0 <sgemm_full_blocked_8x8_restrict+0xf0>
     190: 6f00e400     	movi	v0.2d, #0000000000000000
     194: 6f00e401     	movi	v1.2d, #0000000000000000
     198: aa1f03fc     	mov	x28, xzr
     19c: 6f00e402     	movi	v2.2d, #0000000000000000
     1a0: 6f00e403     	movi	v3.2d, #0000000000000000
     1a4: aa1b03fd     	mov	x29, x27
     1a8: 6f00e404     	movi	v4.2d, #0000000000000000
     1ac: 6f00e405     	movi	v5.2d, #0000000000000000
     1b0: 6f00e406     	movi	v6.2d, #0000000000000000
     1b4: 6f00e407     	movi	v7.2d, #0000000000000000
     1b8: 6f00e410     	movi	v16.2d, #0000000000000000
     1bc: 6f00e411     	movi	v17.2d, #0000000000000000
     1c0: 6f00e412     	movi	v18.2d, #0000000000000000
     1c4: 6f00e413     	movi	v19.2d, #0000000000000000
     1c8: 6f00e414     	movi	v20.2d, #0000000000000000
     1cc: 6f00e415     	movi	v21.2d, #0000000000000000
     1d0: 6f00e416     	movi	v22.2d, #0000000000000000
     1d4: 6f00e417     	movi	v23.2d, #0000000000000000
     1d8: ad7febb9     	ldp	q25, q26, [x29, #-0x10]
     1dc: 8b0103bd     	add	x29, x29, x1
     1e0: bc7c6878     	ldr	s24, [x3, x28]
     1e4: bc7c6b1b     	ldr	s27, [x24, x28]
     1e8: bc7c6adc     	ldr	s28, [x22, x28]
     1ec: 4f981336     	fmla	v22.4s, v25.4s, v24.s[0]
     1f0: 4f981357     	fmla	v23.4s, v26.4s, v24.s[0]
     1f4: bc7c6ab8     	ldr	s24, [x21, x28]
     1f8: 4f9b1334     	fmla	v20.4s, v25.4s, v27.s[0]
     1fc: 4f9b1355     	fmla	v21.4s, v26.4s, v27.s[0]
     200: bc7c6a9b     	ldr	s27, [x20, x28]
     204: 4f9c1332     	fmla	v18.4s, v25.4s, v28.s[0]
     208: 4f9c1353     	fmla	v19.4s, v26.4s, v28.s[0]
     20c: bc7c6a7c     	ldr	s28, [x19, x28]
     210: 4f981330     	fmla	v16.4s, v25.4s, v24.s[0]
     214: 4f981351     	fmla	v17.4s, v26.4s, v24.s[0]
     218: bc7c68f8     	ldr	s24, [x7, x28]
     21c: 4f9b1326     	fmla	v6.4s, v25.4s, v27.s[0]
     220: 4f9b1347     	fmla	v7.4s, v26.4s, v27.s[0]
     224: bc7c68db     	ldr	s27, [x6, x28]
     228: 4f9c1324     	fmla	v4.4s, v25.4s, v28.s[0]
     22c: 4f9c1345     	fmla	v5.4s, v26.4s, v28.s[0]
     230: 9100139c     	add	x28, x28, #0x4
     234: 4f981322     	fmla	v2.4s, v25.4s, v24.s[0]
     238: 4f981343     	fmla	v3.4s, v26.4s, v24.s[0]
     23c: eb1c023f     	cmp	x17, x28
     240: 4f9b1320     	fmla	v0.4s, v25.4s, v27.s[0]
     244: 4f9b1341     	fmla	v1.4s, v26.4s, v27.s[0]
     248: 54fffc81     	b.ne	0x1d8 <sgemm_full_blocked_8x8_restrict+0x1d8>
     24c: 17ffffb9     	b	0x130 <sgemm_full_blocked_8x8_restrict+0x130>
     250: a9454ff4     	ldp	x20, x19, [sp, #0x50]
     254: a94457f6     	ldp	x22, x21, [sp, #0x40]
     258: a9435ff8     	ldp	x24, x23, [sp, #0x30]
     25c: a94267fa     	ldp	x26, x25, [sp, #0x20]
     260: a9416ffc     	ldp	x28, x27, [sp, #0x10]
     264: a8c67bfd     	ldp	x29, x30, [sp], #0x60
     268: d65f03c0     	ret
