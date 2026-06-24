
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive_polybench>:
       0: a9bd5ff8     	stp	x24, x23, [sp, #-0x30]!
       4: a90157f6     	stp	x22, x21, [sp, #0x10]
       8: a9024ff4     	stp	x20, x19, [sp, #0x20]
       c: 7100041f     	cmp	w0, #0x1
      10: 5400184b     	b.lt	0x318 <sgemm_full_naive_polybench+0x318>
      14: 7100045f     	cmp	w2, #0x1
      18: 2a0103e8     	mov	w8, w1
      1c: 54000cab     	b.lt	0x1b0 <sgemm_full_naive_polybench+0x1b0>
      20: 7100043f     	cmp	w1, #0x1
      24: 540017ab     	b.lt	0x318 <sgemm_full_naive_polybench+0x318>
      28: 2a0203ea     	mov	w10, w2
      2c: d3437912     	ubfx	x18, x8, #3, #28
      30: d37ef50b     	lsl	x11, x8, #2
      34: 9ba87d4f     	umull	x15, w10, w8
      38: d37ef54c     	lsl	x12, x10, #2
      3c: aa1f03e9     	mov	x9, xzr
      40: d37bea52     	lsl	x18, x18, #5
      44: 2a0003ed     	mov	w13, w0
      48: 8b0b006e     	add	x14, x3, x11
      4c: 8b0c0090     	add	x16, x4, x12
      50: 927d6d11     	and	x17, x8, #0x7ffffff8
      54: 91004060     	add	x0, x3, #0x10
      58: 8b0f08af     	add	x15, x5, x15, lsl #2
      5c: 910040a2     	add	x2, x5, #0x10
      60: aa0303e6     	mov	x6, x3
      64: 14000006     	b	0x7c <sgemm_full_naive_polybench+0x7c>
      68: 91000529     	add	x9, x9, #0x1
      6c: 8b0b0000     	add	x0, x0, x11
      70: 8b0b00c6     	add	x6, x6, x11
      74: eb0d013f     	cmp	x9, x13
      78: 54001500     	b.eq	0x318 <sgemm_full_naive_polybench+0x318>
      7c: 7100203f     	cmp	w1, #0x8
      80: 54000062     	b.hs	0x8c <sgemm_full_naive_polybench+0x8c>
      84: aa1f03f3     	mov	x19, xzr
      88: 1400000d     	b	0xbc <sgemm_full_naive_polybench+0xbc>
      8c: aa1103e7     	mov	x7, x17
      90: aa0003f3     	mov	x19, x0
      94: ad7f8e62     	ldp	q2, q3, [x19, #-0x10]
      98: f10020e7     	subs	x7, x7, #0x8
      9c: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
      a0: 4f819063     	fmul	v3.4s, v3.4s, v1.s[0]
      a4: ad3f8e62     	stp	q2, q3, [x19, #-0x10]
      a8: 91008273     	add	x19, x19, #0x20
      ac: 54ffff41     	b.ne	0x94 <sgemm_full_naive_polybench+0x94>
      b0: eb08023f     	cmp	x17, x8
      b4: aa1103f3     	mov	x19, x17
      b8: 54000100     	b.eq	0xd8 <sgemm_full_naive_polybench+0xd8>
      bc: 8b1308c7     	add	x7, x6, x19, lsl #2
      c0: cb130113     	sub	x19, x8, x19
      c4: bd4000e2     	ldr	s2, [x7]
      c8: f1000673     	subs	x19, x19, #0x1
      cc: 1e210842     	fmul	s2, s2, s1
      d0: bc0044e2     	str	s2, [x7], #0x4
      d4: 54ffff81     	b.ne	0xc4 <sgemm_full_naive_polybench+0xc4>
      d8: 9b097d73     	mul	x19, x11, x9
      dc: aa1f03e7     	mov	x7, xzr
      e0: 9b097d94     	mul	x20, x12, x9
      e4: 9b0a7d37     	mul	x23, x9, x10
      e8: 8b130075     	add	x21, x3, x19
      ec: 8b1301d3     	add	x19, x14, x19
      f0: 8b140216     	add	x22, x16, x20
      f4: 8b140094     	add	x20, x4, x20
      f8: eb1602bf     	cmp	x21, x22
      fc: aa0203f6     	mov	x22, x2
     100: fa533282     	ccmp	x20, x19, #0x2, lo
     104: 1a9f27f4     	cset	w20, lo
     108: eb0f02bf     	cmp	x21, x15
     10c: aa0503f5     	mov	x21, x5
     110: fa453260     	ccmp	x19, x5, #0x0, lo
     114: 8b170893     	add	x19, x4, x23, lsl #2
     118: 1a9f9694     	csinc	w20, w20, wzr, ls
     11c: 7100203f     	cmp	w1, #0x8
     120: 1a9f2694     	csinc	w20, w20, wzr, hs
     124: 14000006     	b	0x13c <sgemm_full_naive_polybench+0x13c>
     128: 910004e7     	add	x7, x7, #0x1
     12c: 8b0b02d6     	add	x22, x22, x11
     130: 8b0b02b5     	add	x21, x21, x11
     134: eb0a00ff     	cmp	x7, x10
     138: 54fff980     	b.eq	0x68 <sgemm_full_naive_polybench+0x68>
     13c: aa1f03f7     	mov	x23, xzr
     140: 37000254     	tbnz	w20, #0x0, 0x188 <sgemm_full_naive_polybench+0x188>
     144: bc677a62     	ldr	s2, [x19, x7, lsl #2]
     148: aa1603f8     	mov	x24, x22
     14c: 1e200842     	fmul	s2, s2, s0
     150: ad7f9704     	ldp	q4, q5, [x24, #-0x10]
     154: 91008318     	add	x24, x24, #0x20
     158: 3cf768c3     	ldr	q3, [x6, x23]
     15c: 3cf76806     	ldr	q6, [x0, x23]
     160: 4f821083     	fmla	v3.4s, v4.4s, v2.s[0]
     164: 4f8210a6     	fmla	v6.4s, v5.4s, v2.s[0]
     168: 3cb768c3     	str	q3, [x6, x23]
     16c: 3cb76806     	str	q6, [x0, x23]
     170: 910082f7     	add	x23, x23, #0x20
     174: eb17025f     	cmp	x18, x23
     178: 54fffec1     	b.ne	0x150 <sgemm_full_naive_polybench+0x150>
     17c: eb08023f     	cmp	x17, x8
     180: aa1103f7     	mov	x23, x17
     184: 54fffd20     	b.eq	0x128 <sgemm_full_naive_polybench+0x128>
     188: bc677a62     	ldr	s2, [x19, x7, lsl #2]
     18c: bc777aa3     	ldr	s3, [x21, x23, lsl #2]
     190: bc7778c4     	ldr	s4, [x6, x23, lsl #2]
     194: 1e200842     	fmul	s2, s2, s0
     198: 1f031042     	fmadd	s2, s2, s3, s4
     19c: bc3778c2     	str	s2, [x6, x23, lsl #2]
     1a0: 910006f7     	add	x23, x23, #0x1
     1a4: eb17011f     	cmp	x8, x23
     1a8: 54ffff01     	b.ne	0x188 <sgemm_full_naive_polybench+0x188>
     1ac: 17ffffdf     	b	0x128 <sgemm_full_naive_polybench+0x128>
     1b0: 7100043f     	cmp	w1, #0x1
     1b4: 54000b2b     	b.lt	0x318 <sgemm_full_naive_polybench+0x318>
     1b8: 71001c3f     	cmp	w1, #0x7
     1bc: 2a0003e9     	mov	w9, w0
     1c0: 54000528     	b.hi	0x264 <sgemm_full_naive_polybench+0x264>
     1c4: d37ef508     	lsl	x8, x8, #2
     1c8: 9100306a     	add	x10, x3, #0xc
     1cc: 14000004     	b	0x1dc <sgemm_full_naive_polybench+0x1dc>
     1d0: f1000529     	subs	x9, x9, #0x1
     1d4: 8b08014a     	add	x10, x10, x8
     1d8: 54000a00     	b.eq	0x318 <sgemm_full_naive_polybench+0x318>
     1dc: bc5f4140     	ldur	s0, [x10, #-0xc]
     1e0: 7100043f     	cmp	w1, #0x1
     1e4: 1e210800     	fmul	s0, s0, s1
     1e8: bc1f4140     	stur	s0, [x10, #-0xc]
     1ec: 54ffff20     	b.eq	0x1d0 <sgemm_full_naive_polybench+0x1d0>
     1f0: bc5f8140     	ldur	s0, [x10, #-0x8]
     1f4: 7100083f     	cmp	w1, #0x2
     1f8: 1e210800     	fmul	s0, s0, s1
     1fc: bc1f8140     	stur	s0, [x10, #-0x8]
     200: 54fffe80     	b.eq	0x1d0 <sgemm_full_naive_polybench+0x1d0>
     204: bc5fc140     	ldur	s0, [x10, #-0x4]
     208: 71000c3f     	cmp	w1, #0x3
     20c: 1e210800     	fmul	s0, s0, s1
     210: bc1fc140     	stur	s0, [x10, #-0x4]
     214: 54fffde0     	b.eq	0x1d0 <sgemm_full_naive_polybench+0x1d0>
     218: bd400140     	ldr	s0, [x10]
     21c: 7100103f     	cmp	w1, #0x4
     220: 1e210800     	fmul	s0, s0, s1
     224: bd000140     	str	s0, [x10]
     228: 54fffd40     	b.eq	0x1d0 <sgemm_full_naive_polybench+0x1d0>
     22c: bd400540     	ldr	s0, [x10, #0x4]
     230: 7100143f     	cmp	w1, #0x5
     234: 1e210800     	fmul	s0, s0, s1
     238: bd000540     	str	s0, [x10, #0x4]
     23c: 54fffca0     	b.eq	0x1d0 <sgemm_full_naive_polybench+0x1d0>
     240: bd400940     	ldr	s0, [x10, #0x8]
     244: 7100183f     	cmp	w1, #0x6
     248: 1e210800     	fmul	s0, s0, s1
     24c: bd000940     	str	s0, [x10, #0x8]
     250: 54fffc00     	b.eq	0x1d0 <sgemm_full_naive_polybench+0x1d0>
     254: bd400d40     	ldr	s0, [x10, #0xc]
     258: 1e210800     	fmul	s0, s0, s1
     25c: bd000d40     	str	s0, [x10, #0xc]
     260: 17ffffdc     	b	0x1d0 <sgemm_full_naive_polybench+0x1d0>
     264: 927d6d0a     	and	x10, x8, #0x7ffffff8
     268: eb0a010b     	subs	x11, x8, x10
     26c: 54000221     	b.ne	0x2b0 <sgemm_full_naive_polybench+0x2b0>
     270: d37ef508     	lsl	x8, x8, #2
     274: 9100406c     	add	x12, x3, #0x10
     278: aa0c03ed     	mov	x13, x12
     27c: aa0a03ee     	mov	x14, x10
     280: ad7f89a0     	ldp	q0, q2, [x13, #-0x10]
     284: f10021ce     	subs	x14, x14, #0x8
     288: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     28c: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     290: ad3f89a0     	stp	q0, q2, [x13, #-0x10]
     294: 910081ad     	add	x13, x13, #0x20
     298: 54ffff41     	b.ne	0x280 <sgemm_full_naive_polybench+0x280>
     29c: 9100056b     	add	x11, x11, #0x1
     2a0: 8b08018c     	add	x12, x12, x8
     2a4: eb09017f     	cmp	x11, x9
     2a8: 54fffe81     	b.ne	0x278 <sgemm_full_naive_polybench+0x278>
     2ac: 1400001b     	b	0x318 <sgemm_full_naive_polybench+0x318>
     2b0: d343790d     	ubfx	x13, x8, #3, #28
     2b4: d37ef508     	lsl	x8, x8, #2
     2b8: aa1f03ec     	mov	x12, xzr
     2bc: 9100406e     	add	x14, x3, #0x10
     2c0: 8b0d146d     	add	x13, x3, x13, lsl #5
     2c4: aa0a03ef     	mov	x15, x10
     2c8: aa0e03f0     	mov	x16, x14
     2cc: ad7f8a00     	ldp	q0, q2, [x16, #-0x10]
     2d0: f10021ef     	subs	x15, x15, #0x8
     2d4: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     2d8: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     2dc: ad3f8a00     	stp	q0, q2, [x16, #-0x10]
     2e0: 91008210     	add	x16, x16, #0x20
     2e4: 54ffff41     	b.ne	0x2cc <sgemm_full_naive_polybench+0x2cc>
     2e8: aa0b03ef     	mov	x15, x11
     2ec: aa0d03f0     	mov	x16, x13
     2f0: bd400200     	ldr	s0, [x16]
     2f4: f10005ef     	subs	x15, x15, #0x1
     2f8: 1e210800     	fmul	s0, s0, s1
     2fc: bc004600     	str	s0, [x16], #0x4
     300: 54ffff81     	b.ne	0x2f0 <sgemm_full_naive_polybench+0x2f0>
     304: 9100058c     	add	x12, x12, #0x1
     308: 8b0801ce     	add	x14, x14, x8
     30c: 8b0801ad     	add	x13, x13, x8
     310: eb09019f     	cmp	x12, x9
     314: 54fffd81     	b.ne	0x2c4 <sgemm_full_naive_polybench+0x2c4>
     318: a9424ff4     	ldp	x20, x19, [sp, #0x20]
     31c: a94157f6     	ldp	x22, x21, [sp, #0x10]
     320: a8c35ff8     	ldp	x24, x23, [sp], #0x30
     324: d65f03c0     	ret
