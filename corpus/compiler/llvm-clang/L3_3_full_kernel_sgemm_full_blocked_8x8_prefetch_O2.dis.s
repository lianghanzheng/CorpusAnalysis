
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_prefetch>:
       0: d10243ff     	sub	sp, sp, #0x90
       4: a9037bfd     	stp	x29, x30, [sp, #0x30]
       8: a9046ffc     	stp	x28, x27, [sp, #0x40]
       c: a90567fa     	stp	x26, x25, [sp, #0x50]
      10: a9065ff8     	stp	x24, x23, [sp, #0x60]
      14: a90757f6     	stp	x22, x21, [sp, #0x70]
      18: a9084ff4     	stp	x20, x19, [sp, #0x80]
      1c: 7100041f     	cmp	w0, #0x1
      20: a90097e4     	stp	x4, x5, [sp, #0x8]
      24: f90017e1     	str	x1, [sp, #0x28]
      28: 5400142b     	b.lt	0x2ac <sgemm_full_blocked_8x8_prefetch+0x2ac>
      2c: 531f784d     	lsl	w13, w2, #1
      30: f94017e7     	ldr	x7, [sp, #0x28]
      34: 531e7450     	lsl	w16, w2, #2
      38: 531d704b     	lsl	w11, w2, #3
      3c: 2a0003f2     	mov	w18, w0
      40: 937b7c53     	sbfiz	x19, x2, #5, #32
      44: 93407ce9     	sxtw	x9, w7
      48: 937f7cea     	sbfiz	x10, x7, #1, #32
      4c: 0b0201a4     	add	w4, w13, w2
      50: 937e7cec     	sbfiz	x12, x7, #2, #32
      54: 937d7cf1     	sbfiz	x17, x7, #3, #32
      58: d37e7ce0     	ubfiz	x0, x7, #2, #32
      5c: d37b7c47     	ubfiz	x7, x2, #5, #32
      60: 531f7895     	lsl	w21, w4, #1
      64: 0b020205     	add	w5, w16, w2
      68: 4b020166     	sub	w6, w11, w2
      6c: 8b090141     	add	x1, x10, x9
      70: 8b254876     	add	x22, x3, w5, uxtw #2
      74: f9000fe7     	str	x7, [sp, #0x18]
      78: d37e7c47     	ubfiz	x7, x2, #2, #32
      7c: d37ff82f     	lsl	x15, x1, #1
      80: 8b264874     	add	x20, x3, w6, uxtw #2
      84: 8b354875     	add	x21, x3, w21, uxtw #2
      88: 8b304877     	add	x23, x3, w16, uxtw #2
      8c: 8b244878     	add	x24, x3, w4, uxtw #2
      90: 8b2d4879     	add	x25, x3, w13, uxtw #2
      94: aa1f03e8     	mov	x8, xzr
      98: 2a0203eb     	mov	w11, w2
      9c: 8b09018e     	add	x14, x12, x9
      a0: cb090231     	sub	x17, x17, x9
      a4: f90013f2     	str	x18, [sp, #0x20]
      a8: d1001e52     	sub	x18, x18, #0x7
      ac: d1001d3a     	sub	x26, x9, #0x7
      b0: 8b07007b     	add	x27, x3, x7
      b4: aa0303fc     	mov	x28, x3
      b8: 1400000f     	b	0xf4 <sgemm_full_blocked_8x8_prefetch+0xf4>
      bc: f9400fed     	ldr	x13, [sp, #0x18]
      c0: 91002108     	add	x8, x8, #0x8
      c4: 8b13039c     	add	x28, x28, x19
      c8: 8b130294     	add	x20, x20, x19
      cc: 8b1302b5     	add	x21, x21, x19
      d0: 8b1302d6     	add	x22, x22, x19
      d4: 8b0d0063     	add	x3, x3, x13
      d8: f94013ed     	ldr	x13, [sp, #0x20]
      dc: 8b1302f7     	add	x23, x23, x19
      e0: 8b130318     	add	x24, x24, x19
      e4: 8b130339     	add	x25, x25, x19
      e8: 8b13037b     	add	x27, x27, x19
      ec: eb0d011f     	cmp	x8, x13
      f0: 54000de2     	b.hs	0x2ac <sgemm_full_blocked_8x8_prefetch+0x2ac>
      f4: f94017ed     	ldr	x13, [sp, #0x28]
      f8: 710005bf     	cmp	w13, #0x1
      fc: 54fffe0b     	b.lt	0xbc <sgemm_full_blocked_8x8_prefetch+0xbc>
     100: f94017ed     	ldr	x13, [sp, #0x28]
     104: f9400bf0     	ldr	x16, [sp, #0x10]
     108: aa1f03fd     	mov	x29, xzr
     10c: 1b087dad     	mul	w13, w13, w8
     110: 8b2d4a1e     	add	x30, x16, w13, uxtw #2
     114: f94007ed     	ldr	x13, [sp, #0x8]
     118: 910041a5     	add	x5, x13, #0x10
     11c: 14000026     	b	0x1b4 <sgemm_full_blocked_8x8_prefetch+0x1b4>
     120: 6f00e400     	movi	v0.2d, #0000000000000000
     124: 6f00e401     	movi	v1.2d, #0000000000000000
     128: 6f00e402     	movi	v2.2d, #0000000000000000
     12c: 6f00e403     	movi	v3.2d, #0000000000000000
     130: 6f00e404     	movi	v4.2d, #0000000000000000
     134: 6f00e405     	movi	v5.2d, #0000000000000000
     138: 6f00e406     	movi	v6.2d, #0000000000000000
     13c: 6f00e407     	movi	v7.2d, #0000000000000000
     140: 6f00e410     	movi	v16.2d, #0000000000000000
     144: 6f00e411     	movi	v17.2d, #0000000000000000
     148: 6f00e412     	movi	v18.2d, #0000000000000000
     14c: 6f00e413     	movi	v19.2d, #0000000000000000
     150: 6f00e414     	movi	v20.2d, #0000000000000000
     154: 6f00e415     	movi	v21.2d, #0000000000000000
     158: 6f00e416     	movi	v22.2d, #0000000000000000
     15c: 6f00e417     	movi	v23.2d, #0000000000000000
     160: 8b1d0bd0     	add	x16, x30, x29, lsl #2
     164: 8b090a04     	add	x4, x16, x9, lsl #2
     168: 8b0a0a06     	add	x6, x16, x10, lsl #2
     16c: ad005e16     	stp	q22, q23, [x16]
     170: ad005494     	stp	q20, q21, [x4]
     174: 8b010a04     	add	x4, x16, x1, lsl #2
     178: ad004cd2     	stp	q18, q19, [x6]
     17c: 8b0c0a06     	add	x6, x16, x12, lsl #2
     180: ad004490     	stp	q16, q17, [x4]
     184: 8b0e0a04     	add	x4, x16, x14, lsl #2
     188: ad001cc6     	stp	q6, q7, [x6]
     18c: 8b0f0a06     	add	x6, x16, x15, lsl #2
     190: 8b110a10     	add	x16, x16, x17, lsl #2
     194: ad001484     	stp	q4, q5, [x4]
     198: ad000cc2     	stp	q2, q3, [x6]
     19c: ad000600     	stp	q0, q1, [x16]
     1a0: 910023bd     	add	x29, x29, #0x8
     1a4: 910081ad     	add	x13, x13, #0x20
     1a8: 910080a5     	add	x5, x5, #0x20
     1ac: eb0903bf     	cmp	x29, x9
     1b0: 54fff86a     	b.ge	0xbc <sgemm_full_blocked_8x8_prefetch+0xbc>
     1b4: eb12011f     	cmp	x8, x18
     1b8: 54ffff4a     	b.ge	0x1a0 <sgemm_full_blocked_8x8_prefetch+0x1a0>
     1bc: eb1a03bf     	cmp	x29, x26
     1c0: 54ffff0a     	b.ge	0x1a0 <sgemm_full_blocked_8x8_prefetch+0x1a0>
     1c4: 7100045f     	cmp	w2, #0x1
     1c8: aa0b03f0     	mov	x16, x11
     1cc: aa0303e6     	mov	x6, x3
     1d0: aa0d03e4     	mov	x4, x13
     1d4: 54fffa6b     	b.lt	0x120 <sgemm_full_blocked_8x8_prefetch+0x120>
     1d8: f98000c0     	prfm	pldl1keep, [x6]
     1dc: f1000610     	subs	x16, x16, #0x1
     1e0: f9800080     	prfm	pldl1keep, [x4]
     1e4: 8b000084     	add	x4, x4, x0
     1e8: 8b0700c6     	add	x6, x6, x7
     1ec: 54ffff61     	b.ne	0x1d8 <sgemm_full_blocked_8x8_prefetch+0x1d8>
     1f0: 6f00e400     	movi	v0.2d, #0000000000000000
     1f4: 6f00e401     	movi	v1.2d, #0000000000000000
     1f8: aa0503e6     	mov	x6, x5
     1fc: 6f00e402     	movi	v2.2d, #0000000000000000
     200: 6f00e403     	movi	v3.2d, #0000000000000000
     204: 6f00e404     	movi	v4.2d, #0000000000000000
     208: 6f00e405     	movi	v5.2d, #0000000000000000
     20c: 6f00e406     	movi	v6.2d, #0000000000000000
     210: 6f00e407     	movi	v7.2d, #0000000000000000
     214: 6f00e410     	movi	v16.2d, #0000000000000000
     218: 6f00e411     	movi	v17.2d, #0000000000000000
     21c: 6f00e412     	movi	v18.2d, #0000000000000000
     220: 6f00e413     	movi	v19.2d, #0000000000000000
     224: 6f00e414     	movi	v20.2d, #0000000000000000
     228: 6f00e415     	movi	v21.2d, #0000000000000000
     22c: 6f00e416     	movi	v22.2d, #0000000000000000
     230: 6f00e417     	movi	v23.2d, #0000000000000000
     234: ad7fe8d9     	ldp	q25, q26, [x6, #-0x10]
     238: 8b0c00c6     	add	x6, x6, x12
     23c: bc706b98     	ldr	s24, [x28, x16]
     240: bc706b7b     	ldr	s27, [x27, x16]
     244: bc706b3c     	ldr	s28, [x25, x16]
     248: 4f981336     	fmla	v22.4s, v25.4s, v24.s[0]
     24c: 4f981357     	fmla	v23.4s, v26.4s, v24.s[0]
     250: bc706b18     	ldr	s24, [x24, x16]
     254: 4f9b1334     	fmla	v20.4s, v25.4s, v27.s[0]
     258: 4f9b1355     	fmla	v21.4s, v26.4s, v27.s[0]
     25c: bc706afb     	ldr	s27, [x23, x16]
     260: 4f9c1332     	fmla	v18.4s, v25.4s, v28.s[0]
     264: 4f9c1353     	fmla	v19.4s, v26.4s, v28.s[0]
     268: bc706adc     	ldr	s28, [x22, x16]
     26c: 4f981330     	fmla	v16.4s, v25.4s, v24.s[0]
     270: 4f981351     	fmla	v17.4s, v26.4s, v24.s[0]
     274: bc706ab8     	ldr	s24, [x21, x16]
     278: 4f9b1326     	fmla	v6.4s, v25.4s, v27.s[0]
     27c: 4f9b1347     	fmla	v7.4s, v26.4s, v27.s[0]
     280: bc706a9b     	ldr	s27, [x20, x16]
     284: 4f9c1324     	fmla	v4.4s, v25.4s, v28.s[0]
     288: 4f9c1345     	fmla	v5.4s, v26.4s, v28.s[0]
     28c: 91001210     	add	x16, x16, #0x4
     290: 4f981322     	fmla	v2.4s, v25.4s, v24.s[0]
     294: 4f981343     	fmla	v3.4s, v26.4s, v24.s[0]
     298: eb1000ff     	cmp	x7, x16
     29c: 4f9b1320     	fmla	v0.4s, v25.4s, v27.s[0]
     2a0: 4f9b1341     	fmla	v1.4s, v26.4s, v27.s[0]
     2a4: 54fffc81     	b.ne	0x234 <sgemm_full_blocked_8x8_prefetch+0x234>
     2a8: 17ffffae     	b	0x160 <sgemm_full_blocked_8x8_prefetch+0x160>
     2ac: a9484ff4     	ldp	x20, x19, [sp, #0x80]
     2b0: a94757f6     	ldp	x22, x21, [sp, #0x70]
     2b4: a9465ff8     	ldp	x24, x23, [sp, #0x60]
     2b8: a94567fa     	ldp	x26, x25, [sp, #0x50]
     2bc: a9446ffc     	ldp	x28, x27, [sp, #0x40]
     2c0: a9437bfd     	ldp	x29, x30, [sp, #0x30]
     2c4: 910243ff     	add	sp, sp, #0x90
     2c8: d65f03c0     	ret
