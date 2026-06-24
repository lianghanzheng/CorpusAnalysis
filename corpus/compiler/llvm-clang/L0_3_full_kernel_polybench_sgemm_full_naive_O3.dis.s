
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive_polybench>:
       0: f81d0ff7     	str	x23, [sp, #-0x30]!
       4: a90157f6     	stp	x22, x21, [sp, #0x10]
       8: a9024ff4     	stp	x20, x19, [sp, #0x20]
       c: 7100041f     	cmp	w0, #0x1
      10: 5400118b     	b.lt	0x240 <sgemm_full_naive_polybench+0x240>
      14: 7100045f     	cmp	w2, #0x1
      18: 2a0103e8     	mov	w8, w1
      1c: 54000c8b     	b.lt	0x1ac <sgemm_full_naive_polybench+0x1ac>
      20: 7100043f     	cmp	w1, #0x1
      24: 540010eb     	b.lt	0x240 <sgemm_full_naive_polybench+0x240>
      28: 2a0203ea     	mov	w10, w2
      2c: d37ef50b     	lsl	x11, x8, #2
      30: aa1f03e9     	mov	x9, xzr
      34: 9ba87d4e     	umull	x14, w10, w8
      38: d37ef54c     	lsl	x12, x10, #2
      3c: 2a0003ed     	mov	w13, w0
      40: 8b0b006f     	add	x15, x3, x11
      44: 927d6d11     	and	x17, x8, #0x7ffffff8
      48: 91004072     	add	x18, x3, #0x10
      4c: 8b0c0090     	add	x16, x4, x12
      50: aa0303e0     	mov	x0, x3
      54: 8b0e08ae     	add	x14, x5, x14, lsl #2
      58: 14000006     	b	0x70 <sgemm_full_naive_polybench+0x70>
      5c: 91000529     	add	x9, x9, #0x1
      60: 8b0b0252     	add	x18, x18, x11
      64: 8b0b0000     	add	x0, x0, x11
      68: eb0d013f     	cmp	x9, x13
      6c: 54000ea0     	b.eq	0x240 <sgemm_full_naive_polybench+0x240>
      70: 7100203f     	cmp	w1, #0x8
      74: 54000062     	b.hs	0x80 <sgemm_full_naive_polybench+0x80>
      78: aa1f03e6     	mov	x6, xzr
      7c: 1400000d     	b	0xb0 <sgemm_full_naive_polybench+0xb0>
      80: aa1203e2     	mov	x2, x18
      84: 927d6d06     	and	x6, x8, #0x7ffffff8
      88: ad7f8c42     	ldp	q2, q3, [x2, #-0x10]
      8c: f10020c6     	subs	x6, x6, #0x8
      90: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
      94: 4f819063     	fmul	v3.4s, v3.4s, v1.s[0]
      98: ad3f8c42     	stp	q2, q3, [x2, #-0x10]
      9c: 91008042     	add	x2, x2, #0x20
      a0: 54ffff41     	b.ne	0x88 <sgemm_full_naive_polybench+0x88>
      a4: eb08023f     	cmp	x17, x8
      a8: 927d6d06     	and	x6, x8, #0x7ffffff8
      ac: 54000100     	b.eq	0xcc <sgemm_full_naive_polybench+0xcc>
      b0: 8b060802     	add	x2, x0, x6, lsl #2
      b4: cb060106     	sub	x6, x8, x6
      b8: bd400042     	ldr	s2, [x2]
      bc: f10004c6     	subs	x6, x6, #0x1
      c0: 1e220822     	fmul	s2, s1, s2
      c4: bc004442     	str	s2, [x2], #0x4
      c8: 54ffff81     	b.ne	0xb8 <sgemm_full_naive_polybench+0xb8>
      cc: 9b097d66     	mul	x6, x11, x9
      d0: aa1f03e2     	mov	x2, xzr
      d4: 9b097d87     	mul	x7, x12, x9
      d8: 9b0a7d33     	mul	x19, x9, x10
      dc: 8b060074     	add	x20, x3, x6
      e0: 8b070215     	add	x21, x16, x7
      e4: eb15029f     	cmp	x20, x21
      e8: 8b0601f5     	add	x21, x15, x6
      ec: 8b070086     	add	x6, x4, x7
      f0: fa5530c2     	ccmp	x6, x21, #0x2, lo
      f4: 8b130886     	add	x6, x4, x19, lsl #2
      f8: aa0503f3     	mov	x19, x5
      fc: 1a9f27e7     	cset	w7, lo
     100: eb0e029f     	cmp	x20, x14
     104: 910040b4     	add	x20, x5, #0x10
     108: fa5530a2     	ccmp	x5, x21, #0x2, lo
     10c: 1a9f24e7     	csinc	w7, w7, wzr, hs
     110: 14000006     	b	0x128 <sgemm_full_naive_polybench+0x128>
     114: 91000442     	add	x2, x2, #0x1
     118: 8b0b0294     	add	x20, x20, x11
     11c: 8b0b0273     	add	x19, x19, x11
     120: eb0a005f     	cmp	x2, x10
     124: 54fff9c0     	b.eq	0x5c <sgemm_full_naive_polybench+0x5c>
     128: 7100203f     	cmp	w1, #0x8
     12c: 1a9f27f5     	cset	w21, lo
     130: 2a0702b5     	orr	w21, w21, w7
     134: 36000075     	tbz	w21, #0x0, 0x140 <sgemm_full_naive_polybench+0x140>
     138: aa1f03f5     	mov	x21, xzr
     13c: 14000012     	b	0x184 <sgemm_full_naive_polybench+0x184>
     140: bc6278c2     	ldr	s2, [x6, x2, lsl #2]
     144: aa1403f5     	mov	x21, x20
     148: aa1203f6     	mov	x22, x18
     14c: 927d6d17     	and	x23, x8, #0x7ffffff8
     150: 1e220802     	fmul	s2, s0, s2
     154: ad7f9ac3     	ldp	q3, q6, [x22, #-0x10]
     158: f10022f7     	subs	x23, x23, #0x8
     15c: ad7f96a4     	ldp	q4, q5, [x21, #-0x10]
     160: 910082b5     	add	x21, x21, #0x20
     164: 4f821083     	fmla	v3.4s, v4.4s, v2.s[0]
     168: 4f8210a6     	fmla	v6.4s, v5.4s, v2.s[0]
     16c: ad3f9ac3     	stp	q3, q6, [x22, #-0x10]
     170: 910082d6     	add	x22, x22, #0x20
     174: 54ffff01     	b.ne	0x154 <sgemm_full_naive_polybench+0x154>
     178: eb08023f     	cmp	x17, x8
     17c: 927d6d15     	and	x21, x8, #0x7ffffff8
     180: 54fffca0     	b.eq	0x114 <sgemm_full_naive_polybench+0x114>
     184: bc6278c2     	ldr	s2, [x6, x2, lsl #2]
     188: bc757a63     	ldr	s3, [x19, x21, lsl #2]
     18c: bc757804     	ldr	s4, [x0, x21, lsl #2]
     190: 1e220802     	fmul	s2, s0, s2
     194: 1f031042     	fmadd	s2, s2, s3, s4
     198: bc357802     	str	s2, [x0, x21, lsl #2]
     19c: 910006b5     	add	x21, x21, #0x1
     1a0: eb15011f     	cmp	x8, x21
     1a4: 54ffff01     	b.ne	0x184 <sgemm_full_naive_polybench+0x184>
     1a8: 17ffffdb     	b	0x114 <sgemm_full_naive_polybench+0x114>
     1ac: 7100043f     	cmp	w1, #0x1
     1b0: 5400048b     	b.lt	0x240 <sgemm_full_naive_polybench+0x240>
     1b4: d37ef50a     	lsl	x10, x8, #2
     1b8: aa1f03e9     	mov	x9, xzr
     1bc: 2a0003eb     	mov	w11, w0
     1c0: 927d6d0c     	and	x12, x8, #0x7ffffff8
     1c4: 9100406d     	add	x13, x3, #0x10
     1c8: 14000006     	b	0x1e0 <sgemm_full_naive_polybench+0x1e0>
     1cc: 91000529     	add	x9, x9, #0x1
     1d0: 8b0a01ad     	add	x13, x13, x10
     1d4: 8b0a0063     	add	x3, x3, x10
     1d8: eb0b013f     	cmp	x9, x11
     1dc: 54000320     	b.eq	0x240 <sgemm_full_naive_polybench+0x240>
     1e0: 7100203f     	cmp	w1, #0x8
     1e4: 54000062     	b.hs	0x1f0 <sgemm_full_naive_polybench+0x1f0>
     1e8: aa1f03ef     	mov	x15, xzr
     1ec: 1400000d     	b	0x220 <sgemm_full_naive_polybench+0x220>
     1f0: aa0d03ee     	mov	x14, x13
     1f4: 927d6d0f     	and	x15, x8, #0x7ffffff8
     1f8: ad7f89c0     	ldp	q0, q2, [x14, #-0x10]
     1fc: f10021ef     	subs	x15, x15, #0x8
     200: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     204: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     208: ad3f89c0     	stp	q0, q2, [x14, #-0x10]
     20c: 910081ce     	add	x14, x14, #0x20
     210: 54ffff41     	b.ne	0x1f8 <sgemm_full_naive_polybench+0x1f8>
     214: eb08019f     	cmp	x12, x8
     218: 927d6d0f     	and	x15, x8, #0x7ffffff8
     21c: 54fffd80     	b.eq	0x1cc <sgemm_full_naive_polybench+0x1cc>
     220: 8b0f086e     	add	x14, x3, x15, lsl #2
     224: cb0f010f     	sub	x15, x8, x15
     228: bd4001c0     	ldr	s0, [x14]
     22c: f10005ef     	subs	x15, x15, #0x1
     230: 1e200820     	fmul	s0, s1, s0
     234: bc0045c0     	str	s0, [x14], #0x4
     238: 54ffff81     	b.ne	0x228 <sgemm_full_naive_polybench+0x228>
     23c: 17ffffe4     	b	0x1cc <sgemm_full_naive_polybench+0x1cc>
     240: a9424ff4     	ldp	x20, x19, [sp, #0x20]
     244: a94157f6     	ldp	x22, x21, [sp, #0x10]
     248: f84307f7     	ldr	x23, [sp], #0x30
     24c: d65f03c0     	ret
