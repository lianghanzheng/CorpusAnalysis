
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_reference_axpy>:
       0: fc190fe8     	str	d8, [sp, #-0x70]!
       4: a9017bfd     	stp	x29, x30, [sp, #0x10]
       8: a9026ffc     	stp	x28, x27, [sp, #0x20]
       c: a90367fa     	stp	x26, x25, [sp, #0x30]
      10: a9045ff8     	stp	x24, x23, [sp, #0x40]
      14: a90557f6     	stp	x22, x21, [sp, #0x50]
      18: a9064ff4     	stp	x20, x19, [sp, #0x60]
      1c: 910043fd     	add	x29, sp, #0x10
      20: 1e204008     	fmov	s8, s0
      24: 1e202028     	fcmp	s1, #0.0
      28: aa0703f3     	mov	x19, x7
      2c: aa0503f4     	mov	x20, x5
      30: 2a0403f9     	mov	w25, w4
      34: aa0303f5     	mov	x21, x3
      38: 2a0203f6     	mov	w22, w2
      3c: 2a0103f7     	mov	w23, w1
      40: 2a0003fa     	mov	w26, w0
      44: f90007e6     	str	x6, [sp, #0x8]
      48: 54000221     	b.ne	0x8c <sgemm_full_reference_axpy+0x8c>
      4c: 7100075f     	cmp	w26, #0x1
      50: 54000cab     	b.lt	0x1e4 <sgemm_full_reference_axpy+0x1e4>
      54: d37e7efb     	ubfiz	x27, x23, #2, #32
      58: 2a1f03fc     	mov	w28, wzr
      5c: 2a1a03f8     	mov	w24, w26
      60: 14000004     	b	0x70 <sgemm_full_reference_axpy+0x70>
      64: f1000718     	subs	x24, x24, #0x1
      68: 0b19039c     	add	w28, w28, w25
      6c: 54000180     	b.eq	0x9c <sgemm_full_reference_axpy+0x9c>
      70: 710006ff     	cmp	w23, #0x1
      74: 54ffff8b     	b.lt	0x64 <sgemm_full_reference_axpy+0x64>
      78: 8b3ccaa0     	add	x0, x21, w28, sxtw #2
      7c: 2a1f03e1     	mov	w1, wzr
      80: aa1b03e2     	mov	x2, x27
      84: 94000000     	bl	0x84 <sgemm_full_reference_axpy+0x84>
      88: 17fffff7     	b	0x64 <sgemm_full_reference_axpy+0x64>
      8c: 1e2e1000     	fmov	s0, #1.00000000
      90: 1e202020     	fcmp	s1, s0
      94: 7a411b48     	ccmp	w26, #0x1, #0x8, ne
      98: 54000b6a     	b.ge	0x204 <sgemm_full_reference_axpy+0x204>
      9c: 7100075f     	cmp	w26, #0x1
      a0: 54000a2b     	b.lt	0x1e4 <sgemm_full_reference_axpy+0x1e4>
      a4: b94063a9     	ldr	w9, [x29, #0x60]
      a8: 2a1603ea     	mov	w10, w22
      ac: 2a1703eb     	mov	w11, w23
      b0: d100054d     	sub	x13, x10, #0x1
      b4: 937e7f2e     	sbfiz	x14, x25, #2, #32
      b8: 8b374ab0     	add	x16, x21, w23, uxtw #2
      bc: 93407d2c     	sxtw	x12, w9
      c0: 937e7d31     	sbfiz	x17, x9, #2, #32
      c4: aa1f03e8     	mov	x8, xzr
      c8: 927d6d72     	and	x18, x11, #0x7ffffff8
      cc: 910042a0     	add	x0, x21, #0x10
      d0: aa1503e1     	mov	x1, x21
      d4: 9b0c2daf     	madd	x15, x13, x12, x11
      d8: f94007ec     	ldr	x12, [sp, #0x8]
      dc: 2a1a03ed     	mov	w13, w26
      e0: 93407d8c     	sxtw	x12, w12
      e4: 8b0f0a6f     	add	x15, x19, x15, lsl #2
      e8: 14000006     	b	0x100 <sgemm_full_reference_axpy+0x100>
      ec: 91000508     	add	x8, x8, #0x1
      f0: 8b0e0000     	add	x0, x0, x14
      f4: 8b0e0021     	add	x1, x1, x14
      f8: eb0d011f     	cmp	x8, x13
      fc: 54000740     	b.eq	0x1e4 <sgemm_full_reference_axpy+0x1e4>
     100: 710006df     	cmp	w22, #0x1
     104: 54ffff4b     	b.lt	0xec <sgemm_full_reference_axpy+0xec>
     108: 9b087dc3     	mul	x3, x14, x8
     10c: aa1f03e2     	mov	x2, xzr
     110: 91004266     	add	x6, x19, #0x10
     114: 9b0c7d04     	mul	x4, x8, x12
     118: 8b0302a5     	add	x5, x21, x3
     11c: 8b030203     	add	x3, x16, x3
     120: eb0f00bf     	cmp	x5, x15
     124: aa1303e5     	mov	x5, x19
     128: fa433262     	ccmp	x19, x3, #0x2, lo
     12c: 8b040a83     	add	x3, x20, x4, lsl #2
     130: 7a402928     	ccmp	w9, #0x0, #0x8, hs
     134: 1a9f57e4     	cset	w4, mi
     138: 14000006     	b	0x150 <sgemm_full_reference_axpy+0x150>
     13c: 91000442     	add	x2, x2, #0x1
     140: 8b1100c6     	add	x6, x6, x17
     144: 8b1100a5     	add	x5, x5, x17
     148: eb0a005f     	cmp	x2, x10
     14c: 54fffd00     	b.eq	0xec <sgemm_full_reference_axpy+0xec>
     150: bc627860     	ldr	s0, [x3, x2, lsl #2]
     154: 1e202008     	fcmp	s0, #0.0
     158: 7a411ae8     	ccmp	w23, #0x1, #0x8, ne
     15c: 54ffff0b     	b.lt	0x13c <sgemm_full_reference_axpy+0x13c>
     160: 1e200900     	fmul	s0, s8, s0
     164: 710022ff     	cmp	w23, #0x8
     168: 1a9f27e7     	cset	w7, lo
     16c: 2a0400e7     	orr	w7, w7, w4
     170: 36000067     	tbz	w7, #0x0, 0x17c <sgemm_full_reference_axpy+0x17c>
     174: aa1f03f9     	mov	x25, xzr
     178: 14000010     	b	0x1b8 <sgemm_full_reference_axpy+0x1b8>
     17c: aa0603e7     	mov	x7, x6
     180: aa0003f8     	mov	x24, x0
     184: 927d6d79     	and	x25, x11, #0x7ffffff8
     188: ad7f9301     	ldp	q1, q4, [x24, #-0x10]
     18c: f1002339     	subs	x25, x25, #0x8
     190: ad7f8ce2     	ldp	q2, q3, [x7, #-0x10]
     194: 910080e7     	add	x7, x7, #0x20
     198: 4f801041     	fmla	v1.4s, v2.4s, v0.s[0]
     19c: 4f801064     	fmla	v4.4s, v3.4s, v0.s[0]
     1a0: ad3f9301     	stp	q1, q4, [x24, #-0x10]
     1a4: 91008318     	add	x24, x24, #0x20
     1a8: 54ffff01     	b.ne	0x188 <sgemm_full_reference_axpy+0x188>
     1ac: eb0b025f     	cmp	x18, x11
     1b0: 927d6d79     	and	x25, x11, #0x7ffffff8
     1b4: 54fffc40     	b.eq	0x13c <sgemm_full_reference_axpy+0x13c>
     1b8: d37ef738     	lsl	x24, x25, #2
     1bc: cb190179     	sub	x25, x11, x25
     1c0: 8b180027     	add	x7, x1, x24
     1c4: 8b1800b8     	add	x24, x5, x24
     1c8: bc404701     	ldr	s1, [x24], #0x4
     1cc: bd4000e2     	ldr	s2, [x7]
     1d0: f1000739     	subs	x25, x25, #0x1
     1d4: 1f010801     	fmadd	s1, s0, s1, s2
     1d8: bc0044e1     	str	s1, [x7], #0x4
     1dc: 54ffff61     	b.ne	0x1c8 <sgemm_full_reference_axpy+0x1c8>
     1e0: 17ffffd7     	b	0x13c <sgemm_full_reference_axpy+0x13c>
     1e4: a9464ff4     	ldp	x20, x19, [sp, #0x60]
     1e8: a94557f6     	ldp	x22, x21, [sp, #0x50]
     1ec: a9445ff8     	ldp	x24, x23, [sp, #0x40]
     1f0: a94367fa     	ldp	x26, x25, [sp, #0x30]
     1f4: a9426ffc     	ldp	x28, x27, [sp, #0x20]
     1f8: a9417bfd     	ldp	x29, x30, [sp, #0x10]
     1fc: fc4707e8     	ldr	d8, [sp], #0x70
     200: d65f03c0     	ret
     204: 2a1703ea     	mov	w10, w23
     208: 937e7f2b     	sbfiz	x11, x25, #2, #32
     20c: aa1f03e8     	mov	x8, xzr
     210: 2a1a03e9     	mov	w9, w26
     214: 927d6d4c     	and	x12, x10, #0x7ffffff8
     218: 910042ad     	add	x13, x21, #0x10
     21c: aa1503ee     	mov	x14, x21
     220: 14000006     	b	0x238 <sgemm_full_reference_axpy+0x238>
     224: 91000508     	add	x8, x8, #0x1
     228: 8b0b01ad     	add	x13, x13, x11
     22c: 8b0b01ce     	add	x14, x14, x11
     230: eb09011f     	cmp	x8, x9
     234: 54fff340     	b.eq	0x9c <sgemm_full_reference_axpy+0x9c>
     238: 710006ff     	cmp	w23, #0x1
     23c: 54ffff4b     	b.lt	0x224 <sgemm_full_reference_axpy+0x224>
     240: 710022ff     	cmp	w23, #0x8
     244: 54000062     	b.hs	0x250 <sgemm_full_reference_axpy+0x250>
     248: aa1f03f0     	mov	x16, xzr
     24c: 1400000d     	b	0x280 <sgemm_full_reference_axpy+0x280>
     250: aa0d03ef     	mov	x15, x13
     254: 927d6d50     	and	x16, x10, #0x7ffffff8
     258: ad7f89e0     	ldp	q0, q2, [x15, #-0x10]
     25c: f1002210     	subs	x16, x16, #0x8
     260: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     264: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     268: ad3f89e0     	stp	q0, q2, [x15, #-0x10]
     26c: 910081ef     	add	x15, x15, #0x20
     270: 54ffff41     	b.ne	0x258 <sgemm_full_reference_axpy+0x258>
     274: eb0a019f     	cmp	x12, x10
     278: 927d6d50     	and	x16, x10, #0x7ffffff8
     27c: 54fffd40     	b.eq	0x224 <sgemm_full_reference_axpy+0x224>
     280: 8b1009cf     	add	x15, x14, x16, lsl #2
     284: cb100150     	sub	x16, x10, x16
     288: bd4001e0     	ldr	s0, [x15]
     28c: f1000610     	subs	x16, x16, #0x1
     290: 1e200820     	fmul	s0, s1, s0
     294: bc0045e0     	str	s0, [x15], #0x4
     298: 54ffff81     	b.ne	0x288 <sgemm_full_reference_axpy+0x288>
     29c: 17ffffe2     	b	0x224 <sgemm_full_reference_axpy+0x224>
