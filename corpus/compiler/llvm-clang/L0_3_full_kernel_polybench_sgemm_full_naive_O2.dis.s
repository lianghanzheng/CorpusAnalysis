
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive_polybench>:
       0: 7100041f     	cmp	w0, #0x1
       4: 54000deb     	b.lt	0x1c0 <sgemm_full_naive_polybench+0x1c0>
       8: a9bd5ff8     	stp	x24, x23, [sp, #-0x30]!
       c: a90157f6     	stp	x22, x21, [sp, #0x10]
      10: a9024ff4     	stp	x20, x19, [sp, #0x20]
      14: 2a0103e9     	mov	w9, w1
      18: 2a0203ea     	mov	w10, w2
      1c: aa1f03e8     	mov	x8, xzr
      20: 9ba97d4e     	umull	x14, w10, w9
      24: d37ef52b     	lsl	x11, x9, #2
      28: d37ef54c     	lsl	x12, x10, #2
      2c: 2a0003ed     	mov	w13, w0
      30: 927d6d31     	and	x17, x9, #0x7ffffff8
      34: 91004072     	add	x18, x3, #0x10
      38: 8b0b006f     	add	x15, x3, x11
      3c: 8b0c0090     	add	x16, x4, x12
      40: aa0303e0     	mov	x0, x3
      44: 8b0e08ae     	add	x14, x5, x14, lsl #2
      48: 14000006     	b	0x60 <sgemm_full_naive_polybench+0x60>
      4c: 91000508     	add	x8, x8, #0x1
      50: 8b0b0252     	add	x18, x18, x11
      54: 8b0b0000     	add	x0, x0, x11
      58: eb0d011f     	cmp	x8, x13
      5c: 54000ac0     	b.eq	0x1b4 <sgemm_full_naive_polybench+0x1b4>
      60: 7100043f     	cmp	w1, #0x1
      64: 5400030b     	b.lt	0xc4 <sgemm_full_naive_polybench+0xc4>
      68: 7100203f     	cmp	w1, #0x8
      6c: 54000062     	b.hs	0x78 <sgemm_full_naive_polybench+0x78>
      70: aa1f03e7     	mov	x7, xzr
      74: 1400000d     	b	0xa8 <sgemm_full_naive_polybench+0xa8>
      78: aa1203e6     	mov	x6, x18
      7c: 927d6d27     	and	x7, x9, #0x7ffffff8
      80: ad7f8cc2     	ldp	q2, q3, [x6, #-0x10]
      84: f10020e7     	subs	x7, x7, #0x8
      88: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
      8c: 4f819063     	fmul	v3.4s, v3.4s, v1.s[0]
      90: ad3f8cc2     	stp	q2, q3, [x6, #-0x10]
      94: 910080c6     	add	x6, x6, #0x20
      98: 54ffff41     	b.ne	0x80 <sgemm_full_naive_polybench+0x80>
      9c: eb09023f     	cmp	x17, x9
      a0: 927d6d27     	and	x7, x9, #0x7ffffff8
      a4: 54000100     	b.eq	0xc4 <sgemm_full_naive_polybench+0xc4>
      a8: 8b070806     	add	x6, x0, x7, lsl #2
      ac: cb070127     	sub	x7, x9, x7
      b0: bd4000c2     	ldr	s2, [x6]
      b4: f10004e7     	subs	x7, x7, #0x1
      b8: 1e220822     	fmul	s2, s1, s2
      bc: bc0044c2     	str	s2, [x6], #0x4
      c0: 54ffff81     	b.ne	0xb0 <sgemm_full_naive_polybench+0xb0>
      c4: 7100045f     	cmp	w2, #0x1
      c8: 54fffc2b     	b.lt	0x4c <sgemm_full_naive_polybench+0x4c>
      cc: 9b087d67     	mul	x7, x11, x8
      d0: aa1f03e6     	mov	x6, xzr
      d4: 9b087d93     	mul	x19, x12, x8
      d8: 9b0a7d14     	mul	x20, x8, x10
      dc: 8b070075     	add	x21, x3, x7
      e0: 8b130216     	add	x22, x16, x19
      e4: eb1602bf     	cmp	x21, x22
      e8: 8b0701f6     	add	x22, x15, x7
      ec: 8b130087     	add	x7, x4, x19
      f0: fa5630e2     	ccmp	x7, x22, #0x2, lo
      f4: 8b140887     	add	x7, x4, x20, lsl #2
      f8: aa0503f4     	mov	x20, x5
      fc: 1a9f27f3     	cset	w19, lo
     100: eb0e02bf     	cmp	x21, x14
     104: 910040b5     	add	x21, x5, #0x10
     108: fa5630a2     	ccmp	x5, x22, #0x2, lo
     10c: 1a9f2673     	csinc	w19, w19, wzr, hs
     110: 14000006     	b	0x128 <sgemm_full_naive_polybench+0x128>
     114: 910004c6     	add	x6, x6, #0x1
     118: 8b0b02b5     	add	x21, x21, x11
     11c: 8b0b0294     	add	x20, x20, x11
     120: eb0a00df     	cmp	x6, x10
     124: 54fff940     	b.eq	0x4c <sgemm_full_naive_polybench+0x4c>
     128: 7100043f     	cmp	w1, #0x1
     12c: 54ffff4b     	b.lt	0x114 <sgemm_full_naive_polybench+0x114>
     130: 7100203f     	cmp	w1, #0x8
     134: 1a9f27f6     	cset	w22, lo
     138: 2a1302d6     	orr	w22, w22, w19
     13c: 36000076     	tbz	w22, #0x0, 0x148 <sgemm_full_naive_polybench+0x148>
     140: aa1f03f6     	mov	x22, xzr
     144: 14000012     	b	0x18c <sgemm_full_naive_polybench+0x18c>
     148: bc6678e2     	ldr	s2, [x7, x6, lsl #2]
     14c: aa1503f6     	mov	x22, x21
     150: aa1203f7     	mov	x23, x18
     154: 927d6d38     	and	x24, x9, #0x7ffffff8
     158: 1e220802     	fmul	s2, s0, s2
     15c: ad7f9ae3     	ldp	q3, q6, [x23, #-0x10]
     160: f1002318     	subs	x24, x24, #0x8
     164: ad7f96c4     	ldp	q4, q5, [x22, #-0x10]
     168: 910082d6     	add	x22, x22, #0x20
     16c: 4f821083     	fmla	v3.4s, v4.4s, v2.s[0]
     170: 4f8210a6     	fmla	v6.4s, v5.4s, v2.s[0]
     174: ad3f9ae3     	stp	q3, q6, [x23, #-0x10]
     178: 910082f7     	add	x23, x23, #0x20
     17c: 54ffff01     	b.ne	0x15c <sgemm_full_naive_polybench+0x15c>
     180: eb09023f     	cmp	x17, x9
     184: 927d6d36     	and	x22, x9, #0x7ffffff8
     188: 54fffc60     	b.eq	0x114 <sgemm_full_naive_polybench+0x114>
     18c: bc6678e2     	ldr	s2, [x7, x6, lsl #2]
     190: bc767a83     	ldr	s3, [x20, x22, lsl #2]
     194: bc767804     	ldr	s4, [x0, x22, lsl #2]
     198: 1e220802     	fmul	s2, s0, s2
     19c: 1f031042     	fmadd	s2, s2, s3, s4
     1a0: bc367802     	str	s2, [x0, x22, lsl #2]
     1a4: 910006d6     	add	x22, x22, #0x1
     1a8: eb16013f     	cmp	x9, x22
     1ac: 54ffff01     	b.ne	0x18c <sgemm_full_naive_polybench+0x18c>
     1b0: 17ffffd9     	b	0x114 <sgemm_full_naive_polybench+0x114>
     1b4: a9424ff4     	ldp	x20, x19, [sp, #0x20]
     1b8: a94157f6     	ldp	x22, x21, [sp, #0x10]
     1bc: a8c35ff8     	ldp	x24, x23, [sp], #0x30
     1c0: d65f03c0     	ret
