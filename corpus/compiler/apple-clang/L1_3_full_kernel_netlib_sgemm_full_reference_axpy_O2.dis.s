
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
      50: 54000ceb     	b.lt	0x1ec <sgemm_full_reference_axpy+0x1ec>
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
      98: 54000baa     	b.ge	0x20c <sgemm_full_reference_axpy+0x20c>
      9c: 7100075f     	cmp	w26, #0x1
      a0: 54000a6b     	b.lt	0x1ec <sgemm_full_reference_axpy+0x1ec>
      a4: b94063a9     	ldr	w9, [x29, #0x60]
      a8: 2a1603ea     	mov	w10, w22
      ac: 2a1703eb     	mov	w11, w23
      b0: d100054d     	sub	x13, x10, #0x1
      b4: 937e7f2e     	sbfiz	x14, x25, #2, #32
      b8: 8b374ab0     	add	x16, x21, w23, uxtw #2
      bc: 93407d2c     	sxtw	x12, w9
      c0: 937e7d32     	sbfiz	x18, x9, #2, #32
      c4: aa1f03e8     	mov	x8, xzr
      c8: 927d6d71     	and	x17, x11, #0x7ffffff8
      cc: 91004260     	add	x0, x19, #0x10
      d0: 910042a1     	add	x1, x21, #0x10
      d4: 9b0c2daf     	madd	x15, x13, x12, x11
      d8: f94007ec     	ldr	x12, [sp, #0x8]
      dc: 2a1a03ed     	mov	w13, w26
      e0: aa1503e2     	mov	x2, x21
      e4: 93407d8c     	sxtw	x12, w12
      e8: 8b0f0a6f     	add	x15, x19, x15, lsl #2
      ec: 14000006     	b	0x104 <sgemm_full_reference_axpy+0x104>
      f0: 91000508     	add	x8, x8, #0x1
      f4: 8b0e0021     	add	x1, x1, x14
      f8: 8b0e0042     	add	x2, x2, x14
      fc: eb0d011f     	cmp	x8, x13
     100: 54000760     	b.eq	0x1ec <sgemm_full_reference_axpy+0x1ec>
     104: 710006df     	cmp	w22, #0x1
     108: 54ffff4b     	b.lt	0xf0 <sgemm_full_reference_axpy+0xf0>
     10c: 9b087dc4     	mul	x4, x14, x8
     110: aa1f03e3     	mov	x3, xzr
     114: aa0003e7     	mov	x7, x0
     118: 9b0c7d05     	mul	x5, x8, x12
     11c: 8b0402a6     	add	x6, x21, x4
     120: 8b040204     	add	x4, x16, x4
     124: eb0f00df     	cmp	x6, x15
     128: aa1303e6     	mov	x6, x19
     12c: fa533080     	ccmp	x4, x19, #0x0, lo
     130: 8b050a84     	add	x4, x20, x5, lsl #2
     134: 7a409928     	ccmp	w9, #0x0, #0x8, ls
     138: 1a9fa7e5     	cset	w5, lt
     13c: 14000006     	b	0x154 <sgemm_full_reference_axpy+0x154>
     140: 91000463     	add	x3, x3, #0x1
     144: 8b1200e7     	add	x7, x7, x18
     148: 8b1200c6     	add	x6, x6, x18
     14c: eb0a007f     	cmp	x3, x10
     150: 54fffd00     	b.eq	0xf0 <sgemm_full_reference_axpy+0xf0>
     154: bc637880     	ldr	s0, [x4, x3, lsl #2]
     158: 1e202008     	fcmp	s0, #0.0
     15c: 7a411ae8     	ccmp	w23, #0x1, #0x8, ne
     160: 54ffff0b     	b.lt	0x140 <sgemm_full_reference_axpy+0x140>
     164: 1e280800     	fmul	s0, s0, s8
     168: 710022ff     	cmp	w23, #0x8
     16c: 1a9f27f8     	cset	w24, lo
     170: 2a050318     	orr	w24, w24, w5
     174: 36000078     	tbz	w24, #0x0, 0x180 <sgemm_full_reference_axpy+0x180>
     178: aa1f03fa     	mov	x26, xzr
     17c: 14000011     	b	0x1c0 <sgemm_full_reference_axpy+0x1c0>
     180: 4e040401     	dup	v1.4s, v0.s[0]
     184: aa1103f8     	mov	x24, x17
     188: aa0103f9     	mov	x25, x1
     18c: aa0703fa     	mov	x26, x7
     190: ad7f9722     	ldp	q2, q5, [x25, #-0x10]
     194: f1002318     	subs	x24, x24, #0x8
     198: ad7f9343     	ldp	q3, q4, [x26, #-0x10]
     19c: 9100835a     	add	x26, x26, #0x20
     1a0: 4e21cc62     	fmla	v2.4s, v3.4s, v1.4s
     1a4: 4e21cc85     	fmla	v5.4s, v4.4s, v1.4s
     1a8: ad3f9722     	stp	q2, q5, [x25, #-0x10]
     1ac: 91008339     	add	x25, x25, #0x20
     1b0: 54ffff01     	b.ne	0x190 <sgemm_full_reference_axpy+0x190>
     1b4: eb0b023f     	cmp	x17, x11
     1b8: aa1103fa     	mov	x26, x17
     1bc: 54fffc20     	b.eq	0x140 <sgemm_full_reference_axpy+0x140>
     1c0: d37ef759     	lsl	x25, x26, #2
     1c4: cb1a017a     	sub	x26, x11, x26
     1c8: 8b190058     	add	x24, x2, x25
     1cc: 8b1900d9     	add	x25, x6, x25
     1d0: bc404721     	ldr	s1, [x25], #0x4
     1d4: bd400302     	ldr	s2, [x24]
     1d8: f100075a     	subs	x26, x26, #0x1
     1dc: 1f010801     	fmadd	s1, s0, s1, s2
     1e0: bc004701     	str	s1, [x24], #0x4
     1e4: 54ffff61     	b.ne	0x1d0 <sgemm_full_reference_axpy+0x1d0>
     1e8: 17ffffd6     	b	0x140 <sgemm_full_reference_axpy+0x140>
     1ec: a9464ff4     	ldp	x20, x19, [sp, #0x60]
     1f0: a94557f6     	ldp	x22, x21, [sp, #0x50]
     1f4: a9445ff8     	ldp	x24, x23, [sp, #0x40]
     1f8: a94367fa     	ldp	x26, x25, [sp, #0x30]
     1fc: a9426ffc     	ldp	x28, x27, [sp, #0x20]
     200: a9417bfd     	ldp	x29, x30, [sp, #0x10]
     204: fc4707e8     	ldr	d8, [sp], #0x70
     208: d65f03c0     	ret
     20c: 2a1703ea     	mov	w10, w23
     210: 937e7f2b     	sbfiz	x11, x25, #2, #32
     214: aa1f03e8     	mov	x8, xzr
     218: 2a1a03e9     	mov	w9, w26
     21c: 927d6d4c     	and	x12, x10, #0x7ffffff8
     220: 910042ad     	add	x13, x21, #0x10
     224: aa1503ee     	mov	x14, x21
     228: 14000006     	b	0x240 <sgemm_full_reference_axpy+0x240>
     22c: 91000508     	add	x8, x8, #0x1
     230: 8b0b01ad     	add	x13, x13, x11
     234: 8b0b01ce     	add	x14, x14, x11
     238: eb09011f     	cmp	x8, x9
     23c: 54fff300     	b.eq	0x9c <sgemm_full_reference_axpy+0x9c>
     240: 710006ff     	cmp	w23, #0x1
     244: 54ffff4b     	b.lt	0x22c <sgemm_full_reference_axpy+0x22c>
     248: 710022ff     	cmp	w23, #0x8
     24c: aa0c03ef     	mov	x15, x12
     250: aa0d03f0     	mov	x16, x13
     254: 54000062     	b.hs	0x260 <sgemm_full_reference_axpy+0x260>
     258: aa1f03f0     	mov	x16, xzr
     25c: 1400000b     	b	0x288 <sgemm_full_reference_axpy+0x288>
     260: ad7f8a00     	ldp	q0, q2, [x16, #-0x10]
     264: f10021ef     	subs	x15, x15, #0x8
     268: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     26c: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     270: ad3f8a00     	stp	q0, q2, [x16, #-0x10]
     274: 91008210     	add	x16, x16, #0x20
     278: 54ffff41     	b.ne	0x260 <sgemm_full_reference_axpy+0x260>
     27c: eb0a019f     	cmp	x12, x10
     280: aa0c03f0     	mov	x16, x12
     284: 54fffd40     	b.eq	0x22c <sgemm_full_reference_axpy+0x22c>
     288: 8b1009cf     	add	x15, x14, x16, lsl #2
     28c: cb100150     	sub	x16, x10, x16
     290: bd4001e0     	ldr	s0, [x15]
     294: f1000610     	subs	x16, x16, #0x1
     298: 1e210800     	fmul	s0, s0, s1
     29c: bc0045e0     	str	s0, [x15], #0x4
     2a0: 54ffff81     	b.ne	0x290 <sgemm_full_reference_axpy+0x290>
     2a4: 17ffffe2     	b	0x22c <sgemm_full_reference_axpy+0x22c>
