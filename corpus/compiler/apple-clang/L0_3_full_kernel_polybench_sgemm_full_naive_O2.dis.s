
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive_polybench>:
       0: 7100041f     	cmp	w0, #0x1
       4: 54000ecb     	b.lt	0x1dc <sgemm_full_naive_polybench+0x1dc>
       8: f81c0ff9     	str	x25, [sp, #-0x40]!
       c: a9015ff8     	stp	x24, x23, [sp, #0x10]
      10: a90257f6     	stp	x22, x21, [sp, #0x20]
      14: a9034ff4     	stp	x20, x19, [sp, #0x30]
      18: 2a0103e9     	mov	w9, w1
      1c: 2a0203ea     	mov	w10, w2
      20: 4e040402     	dup	v2.4s, v0.s[0]
      24: 9ba97d4f     	umull	x15, w10, w9
      28: d3437932     	ubfx	x18, x9, #3, #28
      2c: d37ef52b     	lsl	x11, x9, #2
      30: d37ef54d     	lsl	x13, x10, #2
      34: aa1f03e8     	mov	x8, xzr
      38: 2a0003ec     	mov	w12, w0
      3c: d37bea52     	lsl	x18, x18, #5
      40: 8b0b006e     	add	x14, x3, x11
      44: 927d6d31     	and	x17, x9, #0x7ffffff8
      48: 8b0f08af     	add	x15, x5, x15, lsl #2
      4c: 8b0d0090     	add	x16, x4, x13
      50: 91004060     	add	x0, x3, #0x10
      54: 910040a6     	add	x6, x5, #0x10
      58: aa0303e7     	mov	x7, x3
      5c: 14000006     	b	0x74 <sgemm_full_naive_polybench+0x74>
      60: 91000508     	add	x8, x8, #0x1
      64: 8b0b0000     	add	x0, x0, x11
      68: 8b0b00e7     	add	x7, x7, x11
      6c: eb0c011f     	cmp	x8, x12
      70: 54000ae0     	b.eq	0x1cc <sgemm_full_naive_polybench+0x1cc>
      74: 7100043f     	cmp	w1, #0x1
      78: 5400030b     	b.lt	0xd8 <sgemm_full_naive_polybench+0xd8>
      7c: 7100203f     	cmp	w1, #0x8
      80: aa1103f3     	mov	x19, x17
      84: aa0003f4     	mov	x20, x0
      88: 54000062     	b.hs	0x94 <sgemm_full_naive_polybench+0x94>
      8c: aa1f03f4     	mov	x20, xzr
      90: 1400000b     	b	0xbc <sgemm_full_naive_polybench+0xbc>
      94: ad7f9283     	ldp	q3, q4, [x20, #-0x10]
      98: f1002273     	subs	x19, x19, #0x8
      9c: 4f819063     	fmul	v3.4s, v3.4s, v1.s[0]
      a0: 4f819084     	fmul	v4.4s, v4.4s, v1.s[0]
      a4: ad3f9283     	stp	q3, q4, [x20, #-0x10]
      a8: 91008294     	add	x20, x20, #0x20
      ac: 54ffff41     	b.ne	0x94 <sgemm_full_naive_polybench+0x94>
      b0: eb09023f     	cmp	x17, x9
      b4: aa1103f4     	mov	x20, x17
      b8: 54000100     	b.eq	0xd8 <sgemm_full_naive_polybench+0xd8>
      bc: 8b1408f3     	add	x19, x7, x20, lsl #2
      c0: cb140134     	sub	x20, x9, x20
      c4: bd400263     	ldr	s3, [x19]
      c8: f1000694     	subs	x20, x20, #0x1
      cc: 1e210863     	fmul	s3, s3, s1
      d0: bc004663     	str	s3, [x19], #0x4
      d4: 54ffff81     	b.ne	0xc4 <sgemm_full_naive_polybench+0xc4>
      d8: 7100045f     	cmp	w2, #0x1
      dc: 54fffc2b     	b.lt	0x60 <sgemm_full_naive_polybench+0x60>
      e0: 9b087d74     	mul	x20, x11, x8
      e4: aa1f03f3     	mov	x19, xzr
      e8: 9b087db5     	mul	x21, x13, x8
      ec: 9b0a7d16     	mul	x22, x8, x10
      f0: 8b140077     	add	x23, x3, x20
      f4: 8b150218     	add	x24, x16, x21
      f8: eb1802ff     	cmp	x23, x24
      fc: 8b1401d8     	add	x24, x14, x20
     100: 8b150094     	add	x20, x4, x21
     104: fa583282     	ccmp	x20, x24, #0x2, lo
     108: 8b160894     	add	x20, x4, x22, lsl #2
     10c: aa0503f6     	mov	x22, x5
     110: 1a9f27f5     	cset	w21, lo
     114: eb0f02ff     	cmp	x23, x15
     118: aa0603f7     	mov	x23, x6
     11c: fa453300     	ccmp	x24, x5, #0x0, lo
     120: 1a9f96b5     	csinc	w21, w21, wzr, ls
     124: 14000006     	b	0x13c <sgemm_full_naive_polybench+0x13c>
     128: 91000673     	add	x19, x19, #0x1
     12c: 8b0b02f7     	add	x23, x23, x11
     130: 8b0b02d6     	add	x22, x22, x11
     134: eb0a027f     	cmp	x19, x10
     138: 54fff940     	b.eq	0x60 <sgemm_full_naive_polybench+0x60>
     13c: 7100043f     	cmp	w1, #0x1
     140: 54ffff4b     	b.lt	0x128 <sgemm_full_naive_polybench+0x128>
     144: 7100203f     	cmp	w1, #0x8
     148: 1a9f27f8     	cset	w24, lo
     14c: 2a150318     	orr	w24, w24, w21
     150: 36000078     	tbz	w24, #0x0, 0x15c <sgemm_full_naive_polybench+0x15c>
     154: aa1f03f8     	mov	x24, xzr
     158: 14000013     	b	0x1a4 <sgemm_full_naive_polybench+0x1a4>
     15c: bc737a83     	ldr	s3, [x20, x19, lsl #2]
     160: aa1f03f8     	mov	x24, xzr
     164: aa1703f9     	mov	x25, x23
     168: 4f839043     	fmul	v3.4s, v2.4s, v3.s[0]
     16c: ad7f9b25     	ldp	q5, q6, [x25, #-0x10]
     170: 91008339     	add	x25, x25, #0x20
     174: 3cf868e4     	ldr	q4, [x7, x24]
     178: 3cf86807     	ldr	q7, [x0, x24]
     17c: 4e23cca4     	fmla	v4.4s, v5.4s, v3.4s
     180: 4e23ccc7     	fmla	v7.4s, v6.4s, v3.4s
     184: 3cb868e4     	str	q4, [x7, x24]
     188: 3cb86807     	str	q7, [x0, x24]
     18c: 91008318     	add	x24, x24, #0x20
     190: eb18025f     	cmp	x18, x24
     194: 54fffec1     	b.ne	0x16c <sgemm_full_naive_polybench+0x16c>
     198: eb09023f     	cmp	x17, x9
     19c: aa1103f8     	mov	x24, x17
     1a0: 54fffc40     	b.eq	0x128 <sgemm_full_naive_polybench+0x128>
     1a4: bc737a83     	ldr	s3, [x20, x19, lsl #2]
     1a8: bc787ac4     	ldr	s4, [x22, x24, lsl #2]
     1ac: bc7878e5     	ldr	s5, [x7, x24, lsl #2]
     1b0: 1e200863     	fmul	s3, s3, s0
     1b4: 1f041463     	fmadd	s3, s3, s4, s5
     1b8: bc3878e3     	str	s3, [x7, x24, lsl #2]
     1bc: 91000718     	add	x24, x24, #0x1
     1c0: eb18013f     	cmp	x9, x24
     1c4: 54ffff01     	b.ne	0x1a4 <sgemm_full_naive_polybench+0x1a4>
     1c8: 17ffffd8     	b	0x128 <sgemm_full_naive_polybench+0x128>
     1cc: a9434ff4     	ldp	x20, x19, [sp, #0x30]
     1d0: a94257f6     	ldp	x22, x21, [sp, #0x20]
     1d4: a9415ff8     	ldp	x24, x23, [sp, #0x10]
     1d8: f84407f9     	ldr	x25, [sp], #0x40
     1dc: d65f03c0     	ret
