
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_prefetch>:
       0: d10303ff     	sub	sp, sp, #0xc0
       4: a9067bfd     	stp	x29, x30, [sp, #0x60]
       8: a9076ffc     	stp	x28, x27, [sp, #0x70]
       c: a90867fa     	stp	x26, x25, [sp, #0x80]
      10: a9095ff8     	stp	x24, x23, [sp, #0x90]
      14: a90a57f6     	stp	x22, x21, [sp, #0xa0]
      18: a90b4ff4     	stp	x20, x19, [sp, #0xb0]
      1c: 7100041f     	cmp	w0, #0x1
      20: a90397e4     	stp	x4, x5, [sp, #0x38]
      24: a90487e3     	stp	x3, x1, [sp, #0x48]
      28: 5400152b     	b.lt	0x2cc <sgemm_full_blocked_8x8_prefetch+0x2cc>
      2c: f9402be8     	ldr	x8, [sp, #0x50]
      30: 7100051f     	cmp	w8, #0x1
      34: 540014cb     	b.lt	0x2cc <sgemm_full_blocked_8x8_prefetch+0x2cc>
      38: a944cbf4     	ldp	x20, x18, [sp, #0x48]
      3c: 531f784a     	lsl	w10, w2, #1
      40: 531e7450     	lsl	w16, w2, #2
      44: 531d704d     	lsl	w13, w2, #3
      48: 2a0203ee     	mov	w14, w2
      4c: 0b020141     	add	w1, w10, w2
      50: d37ef5c7     	lsl	x7, x14, #2
      54: 937e7c46     	sbfiz	x6, x2, #2, #32
      58: 93407e4b     	sxtw	x11, w18
      5c: 937f7e4c     	sbfiz	x12, x18, #1, #32
      60: 0b020203     	add	w3, w16, w2
      64: 4b0201a4     	sub	w4, w13, w2
      68: 8b100a90     	add	x16, x20, x16, lsl #2
      6c: 531f7825     	lsl	w5, w1, #1
      70: 8b040a84     	add	x4, x20, x4, lsl #2
      74: 8b0b018f     	add	x15, x12, x11
      78: 937d7e53     	sbfiz	x19, x18, #3, #32
      7c: f9000ff0     	str	x16, [sp, #0x18]
      80: 8b010a90     	add	x16, x20, x1, lsl #2
      84: 8b0a0a8a     	add	x10, x20, x10, lsl #2
      88: 290b03ed     	stp	w13, w0, [sp, #0x58]
      8c: 937e7e4d     	sbfiz	x13, x18, #2, #32
      90: d37ff9f1     	lsl	x17, x15, #1
      94: d37ef572     	lsl	x18, x11, #2
      98: f9001be4     	str	x4, [sp, #0x30]
      9c: 8b050a84     	add	x4, x20, x5, lsl #2
      a0: 8b030a83     	add	x3, x20, x3, lsl #2
      a4: 2a1f03e8     	mov	w8, wzr
      a8: 2a1f03e9     	mov	w9, wzr
      ac: a900c3ea     	stp	x10, x16, [sp, #0x8]
      b0: cb0b0279     	sub	x25, x19, x11
      b4: d1001d7a     	sub	x26, x11, #0x7
      b8: 8b07028a     	add	x10, x20, x7
      bc: a90213e3     	stp	x3, x4, [sp, #0x20]
      c0: f90003ea     	str	x10, [sp]
      c4: 14000006     	b	0xdc <sgemm_full_blocked_8x8_prefetch+0xdc>
      c8: 294b03ea     	ldp	w10, w0, [sp, #0x58]
      cc: 11002129     	add	w9, w9, #0x8
      d0: 6b00013f     	cmp	w9, w0
      d4: 0b0a0108     	add	w8, w8, w10
      d8: 54000faa     	b.ge	0x2cc <sgemm_full_blocked_8x8_prefetch+0x2cc>
      dc: 4b09000a     	sub	w10, w0, w9
      e0: 8b0b01a0     	add	x0, x13, x11
      e4: 7100215f     	cmp	w10, #0x8
      e8: 54ffff0b     	b.lt	0xc8 <sgemm_full_blocked_8x8_prefetch+0xc8>
      ec: 93407d2a     	sxtw	x10, w9
      f0: a944c3e1     	ldp	x1, x16, [sp, #0x48]
      f4: aa1f03fc     	mov	x28, xzr
      f8: 9b0a04dd     	madd	x29, x6, x10, x1
      fc: 937e7d0a     	sbfiz	x10, x8, #2, #32
     100: 8b0a003e     	add	x30, x1, x10
     104: a9428fe1     	ldp	x1, x3, [sp, #0x28]
     108: 1b107d30     	mul	w16, w9, w16
     10c: 8b0a007b     	add	x27, x3, x10
     110: 8b0a0033     	add	x19, x1, x10
     114: a9418fe1     	ldp	x1, x3, [sp, #0x18]
     118: 8b0a0065     	add	x5, x3, x10
     11c: 8b0a0034     	add	x20, x1, x10
     120: a9408fe1     	ldp	x1, x3, [sp, #0x8]
     124: 8b0a0075     	add	x21, x3, x10
     128: 8b0a0036     	add	x22, x1, x10
     12c: a94387e3     	ldp	x3, x1, [sp, #0x38]
     130: 8b30c837     	add	x23, x1, w16, sxtw #2
     134: f94003f0     	ldr	x16, [sp]
     138: 8b0a0218     	add	x24, x16, x10
     13c: 91004070     	add	x16, x3, #0x10
     140: 14000026     	b	0x1d8 <sgemm_full_blocked_8x8_prefetch+0x1d8>
     144: 6f00e400     	movi	v0.2d, #0000000000000000
     148: 6f00e401     	movi	v1.2d, #0000000000000000
     14c: 6f00e402     	movi	v2.2d, #0000000000000000
     150: 6f00e403     	movi	v3.2d, #0000000000000000
     154: 6f00e404     	movi	v4.2d, #0000000000000000
     158: 6f00e405     	movi	v5.2d, #0000000000000000
     15c: 6f00e406     	movi	v6.2d, #0000000000000000
     160: 6f00e407     	movi	v7.2d, #0000000000000000
     164: 6f00e410     	movi	v16.2d, #0000000000000000
     168: 6f00e411     	movi	v17.2d, #0000000000000000
     16c: 6f00e412     	movi	v18.2d, #0000000000000000
     170: 6f00e413     	movi	v19.2d, #0000000000000000
     174: 6f00e414     	movi	v20.2d, #0000000000000000
     178: 6f00e415     	movi	v21.2d, #0000000000000000
     17c: 6f00e416     	movi	v22.2d, #0000000000000000
     180: 6f00e417     	movi	v23.2d, #0000000000000000
     184: 8b1c0aea     	add	x10, x23, x28, lsl #2
     188: 8b0b0941     	add	x1, x10, x11, lsl #2
     18c: 8b0c0944     	add	x4, x10, x12, lsl #2
     190: ad005d56     	stp	q22, q23, [x10]
     194: ad005434     	stp	q20, q21, [x1]
     198: 8b0f0941     	add	x1, x10, x15, lsl #2
     19c: ad004c92     	stp	q18, q19, [x4]
     1a0: 8b0d0944     	add	x4, x10, x13, lsl #2
     1a4: ad004430     	stp	q16, q17, [x1]
     1a8: 8b000941     	add	x1, x10, x0, lsl #2
     1ac: ad001c86     	stp	q6, q7, [x4]
     1b0: 8b110944     	add	x4, x10, x17, lsl #2
     1b4: 8b19094a     	add	x10, x10, x25, lsl #2
     1b8: ad001424     	stp	q4, q5, [x1]
     1bc: ad000c82     	stp	q2, q3, [x4]
     1c0: ad000540     	stp	q0, q1, [x10]
     1c4: 9100239c     	add	x28, x28, #0x8
     1c8: 91008063     	add	x3, x3, #0x20
     1cc: 91008210     	add	x16, x16, #0x20
     1d0: eb0b039f     	cmp	x28, x11
     1d4: 54fff7aa     	b.ge	0xc8 <sgemm_full_blocked_8x8_prefetch+0xc8>
     1d8: eb1a039f     	cmp	x28, x26
     1dc: 54ffff4a     	b.ge	0x1c4 <sgemm_full_blocked_8x8_prefetch+0x1c4>
     1e0: 7100045f     	cmp	w2, #0x1
     1e4: aa0e03ea     	mov	x10, x14
     1e8: aa1d03e1     	mov	x1, x29
     1ec: aa0303e4     	mov	x4, x3
     1f0: 54fffaab     	b.lt	0x144 <sgemm_full_blocked_8x8_prefetch+0x144>
     1f4: f9800020     	prfm	pldl1keep, [x1]
     1f8: f100054a     	subs	x10, x10, #0x1
     1fc: f9800080     	prfm	pldl1keep, [x4]
     200: 8b120084     	add	x4, x4, x18
     204: 8b060021     	add	x1, x1, x6
     208: 54ffff61     	b.ne	0x1f4 <sgemm_full_blocked_8x8_prefetch+0x1f4>
     20c: 6f00e400     	movi	v0.2d, #0000000000000000
     210: 6f00e401     	movi	v1.2d, #0000000000000000
     214: aa1f03e1     	mov	x1, xzr
     218: 6f00e402     	movi	v2.2d, #0000000000000000
     21c: 6f00e403     	movi	v3.2d, #0000000000000000
     220: aa1003ea     	mov	x10, x16
     224: 6f00e404     	movi	v4.2d, #0000000000000000
     228: 6f00e405     	movi	v5.2d, #0000000000000000
     22c: 6f00e406     	movi	v6.2d, #0000000000000000
     230: 6f00e407     	movi	v7.2d, #0000000000000000
     234: 6f00e410     	movi	v16.2d, #0000000000000000
     238: 6f00e411     	movi	v17.2d, #0000000000000000
     23c: 6f00e412     	movi	v18.2d, #0000000000000000
     240: 6f00e413     	movi	v19.2d, #0000000000000000
     244: 6f00e414     	movi	v20.2d, #0000000000000000
     248: 6f00e415     	movi	v21.2d, #0000000000000000
     24c: 6f00e416     	movi	v22.2d, #0000000000000000
     250: 6f00e417     	movi	v23.2d, #0000000000000000
     254: ad7fe959     	ldp	q25, q26, [x10, #-0x10]
     258: 8b12014a     	add	x10, x10, x18
     25c: bc616bd8     	ldr	s24, [x30, x1]
     260: bc616b1b     	ldr	s27, [x24, x1]
     264: bc616adc     	ldr	s28, [x22, x1]
     268: 4f981336     	fmla	v22.4s, v25.4s, v24.s[0]
     26c: 4f981357     	fmla	v23.4s, v26.4s, v24.s[0]
     270: bc616ab8     	ldr	s24, [x21, x1]
     274: 4f9b1334     	fmla	v20.4s, v25.4s, v27.s[0]
     278: 4f9b1355     	fmla	v21.4s, v26.4s, v27.s[0]
     27c: bc616a9b     	ldr	s27, [x20, x1]
     280: 4f9c1332     	fmla	v18.4s, v25.4s, v28.s[0]
     284: 4f9c1353     	fmla	v19.4s, v26.4s, v28.s[0]
     288: bc6168bc     	ldr	s28, [x5, x1]
     28c: 4f981330     	fmla	v16.4s, v25.4s, v24.s[0]
     290: 4f981351     	fmla	v17.4s, v26.4s, v24.s[0]
     294: bc616a78     	ldr	s24, [x19, x1]
     298: 4f9b1326     	fmla	v6.4s, v25.4s, v27.s[0]
     29c: 4f9b1347     	fmla	v7.4s, v26.4s, v27.s[0]
     2a0: bc616b7b     	ldr	s27, [x27, x1]
     2a4: 4f9c1324     	fmla	v4.4s, v25.4s, v28.s[0]
     2a8: 4f9c1345     	fmla	v5.4s, v26.4s, v28.s[0]
     2ac: 91001021     	add	x1, x1, #0x4
     2b0: 4f981322     	fmla	v2.4s, v25.4s, v24.s[0]
     2b4: 4f981343     	fmla	v3.4s, v26.4s, v24.s[0]
     2b8: eb0100ff     	cmp	x7, x1
     2bc: 4f9b1320     	fmla	v0.4s, v25.4s, v27.s[0]
     2c0: 4f9b1341     	fmla	v1.4s, v26.4s, v27.s[0]
     2c4: 54fffc81     	b.ne	0x254 <sgemm_full_blocked_8x8_prefetch+0x254>
     2c8: 17ffffaf     	b	0x184 <sgemm_full_blocked_8x8_prefetch+0x184>
     2cc: a94b4ff4     	ldp	x20, x19, [sp, #0xb0]
     2d0: a94a57f6     	ldp	x22, x21, [sp, #0xa0]
     2d4: a9495ff8     	ldp	x24, x23, [sp, #0x90]
     2d8: a94867fa     	ldp	x26, x25, [sp, #0x80]
     2dc: a9476ffc     	ldp	x28, x27, [sp, #0x70]
     2e0: a9467bfd     	ldp	x29, x30, [sp, #0x60]
     2e4: 910303ff     	add	sp, sp, #0xc0
     2e8: d65f03c0     	ret
