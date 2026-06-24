
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_restrict>:
       0: 7100041f     	cmp	w0, #0x1
       4: 540012eb     	b.lt	0x260 <sgemm_full_blocked_8x8_restrict+0x260>
       8: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
       c: a9016ffc     	stp	x28, x27, [sp, #0x10]
      10: a90267fa     	stp	x26, x25, [sp, #0x20]
      14: a9035ff8     	stp	x24, x23, [sp, #0x30]
      18: a90457f6     	stp	x22, x21, [sp, #0x40]
      1c: a9054ff4     	stp	x20, x19, [sp, #0x50]
      20: 531f7856     	lsl	w22, w2, #1
      24: 531e7454     	lsl	w20, w2, #2
      28: 531d704c     	lsl	w12, w2, #3
      2c: 93407c29     	sxtw	x9, w1
      30: 937f7c2a     	sbfiz	x10, x1, #1, #32
      34: 937e7c2b     	sbfiz	x11, x1, #2, #32
      38: 0b0202d5     	add	w21, w22, w2
      3c: 0b020293     	add	w19, w20, w2
      40: 4b020186     	sub	w6, w12, w2
      44: 531f7aa7     	lsl	w7, w21, #1
      48: 937d7c2f     	sbfiz	x15, x1, #3, #32
      4c: 8b09014c     	add	x12, x10, x9
      50: d37e7c52     	ubfiz	x18, x2, #2, #32
      54: d37ff98e     	lsl	x14, x12, #1
      58: 2a0003f0     	mov	w16, w0
      5c: 937b7c40     	sbfiz	x0, x2, #5, #32
      60: 8b264866     	add	x6, x3, w6, uxtw #2
      64: 8b274867     	add	x7, x3, w7, uxtw #2
      68: 8b334873     	add	x19, x3, w19, uxtw #2
      6c: 8b344874     	add	x20, x3, w20, uxtw #2
      70: 8b354875     	add	x21, x3, w21, uxtw #2
      74: 8b364876     	add	x22, x3, w22, uxtw #2
      78: aa1f03e8     	mov	x8, xzr
      7c: 8b09016d     	add	x13, x11, x9
      80: cb0901ef     	sub	x15, x15, x9
      84: d1001e11     	sub	x17, x16, #0x7
      88: d1001d37     	sub	x23, x9, #0x7
      8c: 91004084     	add	x4, x4, #0x10
      90: 8b120078     	add	x24, x3, x18
      94: 1400000c     	b	0xc4 <sgemm_full_blocked_8x8_restrict+0xc4>
      98: 91002108     	add	x8, x8, #0x8
      9c: 8b000063     	add	x3, x3, x0
      a0: 8b0000c6     	add	x6, x6, x0
      a4: 8b0000e7     	add	x7, x7, x0
      a8: 8b000273     	add	x19, x19, x0
      ac: 8b000294     	add	x20, x20, x0
      b0: eb10011f     	cmp	x8, x16
      b4: 8b0002b5     	add	x21, x21, x0
      b8: 8b0002d6     	add	x22, x22, x0
      bc: 8b000318     	add	x24, x24, x0
      c0: 54000c42     	b.hs	0x248 <sgemm_full_blocked_8x8_restrict+0x248>
      c4: 7100043f     	cmp	w1, #0x1
      c8: 54fffe8b     	b.lt	0x98 <sgemm_full_blocked_8x8_restrict+0x98>
      cc: 1b087c3a     	mul	w26, w1, w8
      d0: aa1f03f9     	mov	x25, xzr
      d4: aa0403fb     	mov	x27, x4
      d8: 8b3a48ba     	add	x26, x5, w26, uxtw #2
      dc: 14000025     	b	0x170 <sgemm_full_blocked_8x8_restrict+0x170>
      e0: 6f00e400     	movi	v0.2d, #0000000000000000
      e4: 6f00e401     	movi	v1.2d, #0000000000000000
      e8: 6f00e402     	movi	v2.2d, #0000000000000000
      ec: 6f00e403     	movi	v3.2d, #0000000000000000
      f0: 6f00e404     	movi	v4.2d, #0000000000000000
      f4: 6f00e405     	movi	v5.2d, #0000000000000000
      f8: 6f00e406     	movi	v6.2d, #0000000000000000
      fc: 6f00e407     	movi	v7.2d, #0000000000000000
     100: 6f00e410     	movi	v16.2d, #0000000000000000
     104: 6f00e411     	movi	v17.2d, #0000000000000000
     108: 6f00e412     	movi	v18.2d, #0000000000000000
     10c: 6f00e413     	movi	v19.2d, #0000000000000000
     110: 6f00e414     	movi	v20.2d, #0000000000000000
     114: 6f00e415     	movi	v21.2d, #0000000000000000
     118: 6f00e416     	movi	v22.2d, #0000000000000000
     11c: 6f00e417     	movi	v23.2d, #0000000000000000
     120: 8b190b5c     	add	x28, x26, x25, lsl #2
     124: 8b090b9d     	add	x29, x28, x9, lsl #2
     128: 8b0a0b9e     	add	x30, x28, x10, lsl #2
     12c: ad005f96     	stp	q22, q23, [x28]
     130: ad0057b4     	stp	q20, q21, [x29]
     134: 8b0c0b9d     	add	x29, x28, x12, lsl #2
     138: ad004fd2     	stp	q18, q19, [x30]
     13c: 8b0b0b9e     	add	x30, x28, x11, lsl #2
     140: ad0047b0     	stp	q16, q17, [x29]
     144: 8b0d0b9d     	add	x29, x28, x13, lsl #2
     148: ad001fc6     	stp	q6, q7, [x30]
     14c: 8b0e0b9e     	add	x30, x28, x14, lsl #2
     150: 8b0f0b9c     	add	x28, x28, x15, lsl #2
     154: ad0017a4     	stp	q4, q5, [x29]
     158: ad000fc2     	stp	q2, q3, [x30]
     15c: ad000780     	stp	q0, q1, [x28]
     160: 91002339     	add	x25, x25, #0x8
     164: 9100837b     	add	x27, x27, #0x20
     168: eb09033f     	cmp	x25, x9
     16c: 54fff96a     	b.ge	0x98 <sgemm_full_blocked_8x8_restrict+0x98>
     170: eb11011f     	cmp	x8, x17
     174: 54ffff6a     	b.ge	0x160 <sgemm_full_blocked_8x8_restrict+0x160>
     178: eb17033f     	cmp	x25, x23
     17c: 54ffff2a     	b.ge	0x160 <sgemm_full_blocked_8x8_restrict+0x160>
     180: 7100045f     	cmp	w2, #0x1
     184: 54fffaeb     	b.lt	0xe0 <sgemm_full_blocked_8x8_restrict+0xe0>
     188: 6f00e400     	movi	v0.2d, #0000000000000000
     18c: 6f00e401     	movi	v1.2d, #0000000000000000
     190: aa1f03fc     	mov	x28, xzr
     194: 6f00e402     	movi	v2.2d, #0000000000000000
     198: 6f00e403     	movi	v3.2d, #0000000000000000
     19c: aa1b03fd     	mov	x29, x27
     1a0: 6f00e404     	movi	v4.2d, #0000000000000000
     1a4: 6f00e405     	movi	v5.2d, #0000000000000000
     1a8: 6f00e406     	movi	v6.2d, #0000000000000000
     1ac: 6f00e407     	movi	v7.2d, #0000000000000000
     1b0: 6f00e410     	movi	v16.2d, #0000000000000000
     1b4: 6f00e411     	movi	v17.2d, #0000000000000000
     1b8: 6f00e412     	movi	v18.2d, #0000000000000000
     1bc: 6f00e413     	movi	v19.2d, #0000000000000000
     1c0: 6f00e414     	movi	v20.2d, #0000000000000000
     1c4: 6f00e415     	movi	v21.2d, #0000000000000000
     1c8: 6f00e416     	movi	v22.2d, #0000000000000000
     1cc: 6f00e417     	movi	v23.2d, #0000000000000000
     1d0: ad7febb9     	ldp	q25, q26, [x29, #-0x10]
     1d4: 8b0b03bd     	add	x29, x29, x11
     1d8: bc7c6878     	ldr	s24, [x3, x28]
     1dc: bc7c6b1b     	ldr	s27, [x24, x28]
     1e0: bc7c6adc     	ldr	s28, [x22, x28]
     1e4: 4f981336     	fmla	v22.4s, v25.4s, v24.s[0]
     1e8: 4f981357     	fmla	v23.4s, v26.4s, v24.s[0]
     1ec: bc7c6ab8     	ldr	s24, [x21, x28]
     1f0: 4f9b1334     	fmla	v20.4s, v25.4s, v27.s[0]
     1f4: 4f9b1355     	fmla	v21.4s, v26.4s, v27.s[0]
     1f8: bc7c6a9b     	ldr	s27, [x20, x28]
     1fc: 4f9c1332     	fmla	v18.4s, v25.4s, v28.s[0]
     200: 4f9c1353     	fmla	v19.4s, v26.4s, v28.s[0]
     204: bc7c6a7c     	ldr	s28, [x19, x28]
     208: 4f981330     	fmla	v16.4s, v25.4s, v24.s[0]
     20c: 4f981351     	fmla	v17.4s, v26.4s, v24.s[0]
     210: bc7c68f8     	ldr	s24, [x7, x28]
     214: 4f9b1326     	fmla	v6.4s, v25.4s, v27.s[0]
     218: 4f9b1347     	fmla	v7.4s, v26.4s, v27.s[0]
     21c: bc7c68db     	ldr	s27, [x6, x28]
     220: 4f9c1324     	fmla	v4.4s, v25.4s, v28.s[0]
     224: 4f9c1345     	fmla	v5.4s, v26.4s, v28.s[0]
     228: 9100139c     	add	x28, x28, #0x4
     22c: 4f981322     	fmla	v2.4s, v25.4s, v24.s[0]
     230: 4f981343     	fmla	v3.4s, v26.4s, v24.s[0]
     234: eb1c025f     	cmp	x18, x28
     238: 4f9b1320     	fmla	v0.4s, v25.4s, v27.s[0]
     23c: 4f9b1341     	fmla	v1.4s, v26.4s, v27.s[0]
     240: 54fffc81     	b.ne	0x1d0 <sgemm_full_blocked_8x8_restrict+0x1d0>
     244: 17ffffb7     	b	0x120 <sgemm_full_blocked_8x8_restrict+0x120>
     248: a9454ff4     	ldp	x20, x19, [sp, #0x50]
     24c: a94457f6     	ldp	x22, x21, [sp, #0x40]
     250: a9435ff8     	ldp	x24, x23, [sp, #0x30]
     254: a94267fa     	ldp	x26, x25, [sp, #0x20]
     258: a9416ffc     	ldp	x28, x27, [sp, #0x10]
     25c: a8c67bfd     	ldp	x29, x30, [sp], #0x60
     260: d65f03c0     	ret
