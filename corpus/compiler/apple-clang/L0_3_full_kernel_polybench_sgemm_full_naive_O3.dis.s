
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive_polybench>:
       0: a9bc67fa     	stp	x26, x25, [sp, #-0x40]!
       4: a9015ff8     	stp	x24, x23, [sp, #0x10]
       8: a90257f6     	stp	x22, x21, [sp, #0x20]
       c: a9034ff4     	stp	x20, x19, [sp, #0x30]
      10: 7100041f     	cmp	w0, #0x1
      14: 540020eb     	b.lt	0x430 <sgemm_full_naive_polybench+0x430>
      18: 7100045f     	cmp	w2, #0x1
      1c: 2a0103e8     	mov	w8, w1
      20: 5400154b     	b.lt	0x2c8 <sgemm_full_naive_polybench+0x2c8>
      24: 7100043f     	cmp	w1, #0x1
      28: 5400204b     	b.lt	0x430 <sgemm_full_naive_polybench+0x430>
      2c: 2a0203ea     	mov	w10, w2
      30: d3437902     	ubfx	x2, x8, #3, #28
      34: d37ef50b     	lsl	x11, x8, #2
      38: 9ba87d51     	umull	x17, w10, w8
      3c: d37ef54c     	lsl	x12, x10, #2
      40: aa1f03e9     	mov	x9, xzr
      44: d37be842     	lsl	x2, x2, #5
      48: 2a0003ed     	mov	w13, w0
      4c: 927d6d0e     	and	x14, x8, #0x7ffffff8
      50: 8b0b006f     	add	x15, x3, x11
      54: 8b0c0090     	add	x16, x4, x12
      58: 91004072     	add	x18, x3, #0x10
      5c: 8b1108b1     	add	x17, x5, x17, lsl #2
      60: 910040a0     	add	x0, x5, #0x10
      64: 910030a6     	add	x6, x5, #0xc
      68: aa0403e7     	mov	x7, x4
      6c: aa0303f3     	mov	x19, x3
      70: 14000007     	b	0x8c <sgemm_full_naive_polybench+0x8c>
      74: 91000529     	add	x9, x9, #0x1
      78: 8b0b0252     	add	x18, x18, x11
      7c: 8b0b0273     	add	x19, x19, x11
      80: eb0d013f     	cmp	x9, x13
      84: 8b0c00e7     	add	x7, x7, x12
      88: 54001d40     	b.eq	0x430 <sgemm_full_naive_polybench+0x430>
      8c: 7100203f     	cmp	w1, #0x8
      90: 54000062     	b.hs	0x9c <sgemm_full_naive_polybench+0x9c>
      94: aa1f03f5     	mov	x21, xzr
      98: 1400000d     	b	0xcc <sgemm_full_naive_polybench+0xcc>
      9c: aa0e03f4     	mov	x20, x14
      a0: aa1203f5     	mov	x21, x18
      a4: ad7f8ea2     	ldp	q2, q3, [x21, #-0x10]
      a8: f1002294     	subs	x20, x20, #0x8
      ac: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
      b0: 4f819063     	fmul	v3.4s, v3.4s, v1.s[0]
      b4: ad3f8ea2     	stp	q2, q3, [x21, #-0x10]
      b8: 910082b5     	add	x21, x21, #0x20
      bc: 54ffff41     	b.ne	0xa4 <sgemm_full_naive_polybench+0xa4>
      c0: eb0801df     	cmp	x14, x8
      c4: aa0e03f5     	mov	x21, x14
      c8: 54000100     	b.eq	0xe8 <sgemm_full_naive_polybench+0xe8>
      cc: 8b150a74     	add	x20, x19, x21, lsl #2
      d0: cb150115     	sub	x21, x8, x21
      d4: bd400282     	ldr	s2, [x20]
      d8: f10006b5     	subs	x21, x21, #0x1
      dc: 1e210842     	fmul	s2, s2, s1
      e0: bc004682     	str	s2, [x20], #0x4
      e4: 54ffff81     	b.ne	0xd4 <sgemm_full_naive_polybench+0xd4>
      e8: 9b097d74     	mul	x20, x11, x9
      ec: 9b097d95     	mul	x21, x12, x9
      f0: 8b140076     	add	x22, x3, x20
      f4: 8b1401f4     	add	x20, x15, x20
      f8: 8b150217     	add	x23, x16, x21
      fc: 8b150095     	add	x21, x4, x21
     100: eb1702df     	cmp	x22, x23
     104: fa5432a2     	ccmp	x21, x20, #0x2, lo
     108: 1a9f27f5     	cset	w21, lo
     10c: eb1102df     	cmp	x22, x17
     110: fa453280     	ccmp	x20, x5, #0x0, lo
     114: 1a9f96b4     	csinc	w20, w21, wzr, ls
     118: 7100203f     	cmp	w1, #0x8
     11c: 54000842     	b.hs	0x224 <sgemm_full_naive_polybench+0x224>
     120: 9b087d34     	mul	x20, x9, x8
     124: aa0603f5     	mov	x21, x6
     128: aa0703f6     	mov	x22, x7
     12c: aa0a03f7     	mov	x23, x10
     130: 8b140874     	add	x20, x3, x20, lsl #2
     134: bd400282     	ldr	s2, [x20]
     138: 14000005     	b	0x14c <sgemm_full_naive_polybench+0x14c>
     13c: f10006f7     	subs	x23, x23, #0x1
     140: 910012d6     	add	x22, x22, #0x4
     144: 8b0b02b5     	add	x21, x21, x11
     148: 54fff960     	b.eq	0x74 <sgemm_full_naive_polybench+0x74>
     14c: bd4002c3     	ldr	s3, [x22]
     150: bc5f42a4     	ldur	s4, [x21, #-0xc]
     154: 7100043f     	cmp	w1, #0x1
     158: 1e200863     	fmul	s3, s3, s0
     15c: 1f040862     	fmadd	s2, s3, s4, s2
     160: bd000282     	str	s2, [x20]
     164: 54fffec0     	b.eq	0x13c <sgemm_full_naive_polybench+0x13c>
     168: bd4002c3     	ldr	s3, [x22]
     16c: bc5f82a4     	ldur	s4, [x21, #-0x8]
     170: 7100083f     	cmp	w1, #0x2
     174: bd400685     	ldr	s5, [x20, #0x4]
     178: 1e200863     	fmul	s3, s3, s0
     17c: 1f041463     	fmadd	s3, s3, s4, s5
     180: bd000683     	str	s3, [x20, #0x4]
     184: 54fffdc0     	b.eq	0x13c <sgemm_full_naive_polybench+0x13c>
     188: bd4002c3     	ldr	s3, [x22]
     18c: bc5fc2a4     	ldur	s4, [x21, #-0x4]
     190: 71000c3f     	cmp	w1, #0x3
     194: bd400a85     	ldr	s5, [x20, #0x8]
     198: 1e200863     	fmul	s3, s3, s0
     19c: 1f041463     	fmadd	s3, s3, s4, s5
     1a0: bd000a83     	str	s3, [x20, #0x8]
     1a4: 54fffcc0     	b.eq	0x13c <sgemm_full_naive_polybench+0x13c>
     1a8: bd4002c3     	ldr	s3, [x22]
     1ac: bd4002a4     	ldr	s4, [x21]
     1b0: 7100103f     	cmp	w1, #0x4
     1b4: bd400e85     	ldr	s5, [x20, #0xc]
     1b8: 1e200863     	fmul	s3, s3, s0
     1bc: 1f041463     	fmadd	s3, s3, s4, s5
     1c0: bd000e83     	str	s3, [x20, #0xc]
     1c4: 54fffbc0     	b.eq	0x13c <sgemm_full_naive_polybench+0x13c>
     1c8: bd4002c3     	ldr	s3, [x22]
     1cc: bd4006a4     	ldr	s4, [x21, #0x4]
     1d0: 7100143f     	cmp	w1, #0x5
     1d4: bd401285     	ldr	s5, [x20, #0x10]
     1d8: 1e200863     	fmul	s3, s3, s0
     1dc: 1f041463     	fmadd	s3, s3, s4, s5
     1e0: bd001283     	str	s3, [x20, #0x10]
     1e4: 54fffac0     	b.eq	0x13c <sgemm_full_naive_polybench+0x13c>
     1e8: bd4002c3     	ldr	s3, [x22]
     1ec: bd400aa4     	ldr	s4, [x21, #0x8]
     1f0: 7100183f     	cmp	w1, #0x6
     1f4: bd401685     	ldr	s5, [x20, #0x14]
     1f8: 1e200863     	fmul	s3, s3, s0
     1fc: 1f041463     	fmadd	s3, s3, s4, s5
     200: bd001683     	str	s3, [x20, #0x14]
     204: 54fff9c0     	b.eq	0x13c <sgemm_full_naive_polybench+0x13c>
     208: bd4002c3     	ldr	s3, [x22]
     20c: bd400ea4     	ldr	s4, [x21, #0xc]
     210: bd401a85     	ldr	s5, [x20, #0x18]
     214: 1e200863     	fmul	s3, s3, s0
     218: 1f041463     	fmadd	s3, s3, s4, s5
     21c: bd001a83     	str	s3, [x20, #0x18]
     220: 17ffffc7     	b	0x13c <sgemm_full_naive_polybench+0x13c>
     224: 9b0a7d36     	mul	x22, x9, x10
     228: aa1f03f5     	mov	x21, xzr
     22c: aa0503f7     	mov	x23, x5
     230: aa0003f8     	mov	x24, x0
     234: 8b160896     	add	x22, x4, x22, lsl #2
     238: 14000006     	b	0x250 <sgemm_full_naive_polybench+0x250>
     23c: 910006b5     	add	x21, x21, #0x1
     240: 8b0b0318     	add	x24, x24, x11
     244: 8b0b02f7     	add	x23, x23, x11
     248: eb0a02bf     	cmp	x21, x10
     24c: 54fff140     	b.eq	0x74 <sgemm_full_naive_polybench+0x74>
     250: aa1f03f9     	mov	x25, xzr
     254: 37000274     	tbnz	w20, #0x0, 0x2a0 <sgemm_full_naive_polybench+0x2a0>
     258: bc757ac2     	ldr	s2, [x22, x21, lsl #2]
     25c: aa1803fa     	mov	x26, x24
     260: 1e200842     	fmul	s2, s2, s0
     264: 4e040442     	dup	v2.4s, v2.s[0]
     268: ad7f9744     	ldp	q4, q5, [x26, #-0x10]
     26c: 9100835a     	add	x26, x26, #0x20
     270: 3cf96a63     	ldr	q3, [x19, x25]
     274: 3cf96a46     	ldr	q6, [x18, x25]
     278: 4e22cc83     	fmla	v3.4s, v4.4s, v2.4s
     27c: 4e22cca6     	fmla	v6.4s, v5.4s, v2.4s
     280: 3cb96a63     	str	q3, [x19, x25]
     284: 3cb96a46     	str	q6, [x18, x25]
     288: 91008339     	add	x25, x25, #0x20
     28c: eb19005f     	cmp	x2, x25
     290: 54fffec1     	b.ne	0x268 <sgemm_full_naive_polybench+0x268>
     294: eb0801df     	cmp	x14, x8
     298: aa0e03f9     	mov	x25, x14
     29c: 54fffd00     	b.eq	0x23c <sgemm_full_naive_polybench+0x23c>
     2a0: bc757ac2     	ldr	s2, [x22, x21, lsl #2]
     2a4: bc797ae3     	ldr	s3, [x23, x25, lsl #2]
     2a8: bc797a64     	ldr	s4, [x19, x25, lsl #2]
     2ac: 1e200842     	fmul	s2, s2, s0
     2b0: 1f031042     	fmadd	s2, s2, s3, s4
     2b4: bc397a62     	str	s2, [x19, x25, lsl #2]
     2b8: 91000739     	add	x25, x25, #0x1
     2bc: eb19011f     	cmp	x8, x25
     2c0: 54ffff01     	b.ne	0x2a0 <sgemm_full_naive_polybench+0x2a0>
     2c4: 17ffffde     	b	0x23c <sgemm_full_naive_polybench+0x23c>
     2c8: 7100043f     	cmp	w1, #0x1
     2cc: 54000b2b     	b.lt	0x430 <sgemm_full_naive_polybench+0x430>
     2d0: 71001c3f     	cmp	w1, #0x7
     2d4: 2a0003e9     	mov	w9, w0
     2d8: 54000528     	b.hi	0x37c <sgemm_full_naive_polybench+0x37c>
     2dc: d37ef508     	lsl	x8, x8, #2
     2e0: 9100306a     	add	x10, x3, #0xc
     2e4: 14000004     	b	0x2f4 <sgemm_full_naive_polybench+0x2f4>
     2e8: f1000529     	subs	x9, x9, #0x1
     2ec: 8b08014a     	add	x10, x10, x8
     2f0: 54000a00     	b.eq	0x430 <sgemm_full_naive_polybench+0x430>
     2f4: bc5f4140     	ldur	s0, [x10, #-0xc]
     2f8: 7100043f     	cmp	w1, #0x1
     2fc: 1e210800     	fmul	s0, s0, s1
     300: bc1f4140     	stur	s0, [x10, #-0xc]
     304: 54ffff20     	b.eq	0x2e8 <sgemm_full_naive_polybench+0x2e8>
     308: bc5f8140     	ldur	s0, [x10, #-0x8]
     30c: 7100083f     	cmp	w1, #0x2
     310: 1e210800     	fmul	s0, s0, s1
     314: bc1f8140     	stur	s0, [x10, #-0x8]
     318: 54fffe80     	b.eq	0x2e8 <sgemm_full_naive_polybench+0x2e8>
     31c: bc5fc140     	ldur	s0, [x10, #-0x4]
     320: 71000c3f     	cmp	w1, #0x3
     324: 1e210800     	fmul	s0, s0, s1
     328: bc1fc140     	stur	s0, [x10, #-0x4]
     32c: 54fffde0     	b.eq	0x2e8 <sgemm_full_naive_polybench+0x2e8>
     330: bd400140     	ldr	s0, [x10]
     334: 7100103f     	cmp	w1, #0x4
     338: 1e210800     	fmul	s0, s0, s1
     33c: bd000140     	str	s0, [x10]
     340: 54fffd40     	b.eq	0x2e8 <sgemm_full_naive_polybench+0x2e8>
     344: bd400540     	ldr	s0, [x10, #0x4]
     348: 7100143f     	cmp	w1, #0x5
     34c: 1e210800     	fmul	s0, s0, s1
     350: bd000540     	str	s0, [x10, #0x4]
     354: 54fffca0     	b.eq	0x2e8 <sgemm_full_naive_polybench+0x2e8>
     358: bd400940     	ldr	s0, [x10, #0x8]
     35c: 7100183f     	cmp	w1, #0x6
     360: 1e210800     	fmul	s0, s0, s1
     364: bd000940     	str	s0, [x10, #0x8]
     368: 54fffc00     	b.eq	0x2e8 <sgemm_full_naive_polybench+0x2e8>
     36c: bd400d40     	ldr	s0, [x10, #0xc]
     370: 1e210800     	fmul	s0, s0, s1
     374: bd000d40     	str	s0, [x10, #0xc]
     378: 17ffffdc     	b	0x2e8 <sgemm_full_naive_polybench+0x2e8>
     37c: 927d6d0a     	and	x10, x8, #0x7ffffff8
     380: eb0a010b     	subs	x11, x8, x10
     384: 54000221     	b.ne	0x3c8 <sgemm_full_naive_polybench+0x3c8>
     388: d37ef508     	lsl	x8, x8, #2
     38c: 9100406c     	add	x12, x3, #0x10
     390: aa0c03ed     	mov	x13, x12
     394: aa0a03ee     	mov	x14, x10
     398: ad7f89a0     	ldp	q0, q2, [x13, #-0x10]
     39c: f10021ce     	subs	x14, x14, #0x8
     3a0: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     3a4: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     3a8: ad3f89a0     	stp	q0, q2, [x13, #-0x10]
     3ac: 910081ad     	add	x13, x13, #0x20
     3b0: 54ffff41     	b.ne	0x398 <sgemm_full_naive_polybench+0x398>
     3b4: 9100056b     	add	x11, x11, #0x1
     3b8: 8b08018c     	add	x12, x12, x8
     3bc: eb09017f     	cmp	x11, x9
     3c0: 54fffe81     	b.ne	0x390 <sgemm_full_naive_polybench+0x390>
     3c4: 1400001b     	b	0x430 <sgemm_full_naive_polybench+0x430>
     3c8: d343790d     	ubfx	x13, x8, #3, #28
     3cc: d37ef508     	lsl	x8, x8, #2
     3d0: aa1f03ec     	mov	x12, xzr
     3d4: 9100406e     	add	x14, x3, #0x10
     3d8: 8b0d146d     	add	x13, x3, x13, lsl #5
     3dc: aa0a03ef     	mov	x15, x10
     3e0: aa0e03f0     	mov	x16, x14
     3e4: ad7f8a00     	ldp	q0, q2, [x16, #-0x10]
     3e8: f10021ef     	subs	x15, x15, #0x8
     3ec: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     3f0: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     3f4: ad3f8a00     	stp	q0, q2, [x16, #-0x10]
     3f8: 91008210     	add	x16, x16, #0x20
     3fc: 54ffff41     	b.ne	0x3e4 <sgemm_full_naive_polybench+0x3e4>
     400: aa0b03ef     	mov	x15, x11
     404: aa0d03f0     	mov	x16, x13
     408: bd400200     	ldr	s0, [x16]
     40c: f10005ef     	subs	x15, x15, #0x1
     410: 1e210800     	fmul	s0, s0, s1
     414: bc004600     	str	s0, [x16], #0x4
     418: 54ffff81     	b.ne	0x408 <sgemm_full_naive_polybench+0x408>
     41c: 9100058c     	add	x12, x12, #0x1
     420: 8b0801ce     	add	x14, x14, x8
     424: 8b0801ad     	add	x13, x13, x8
     428: eb09019f     	cmp	x12, x9
     42c: 54fffd81     	b.ne	0x3dc <sgemm_full_naive_polybench+0x3dc>
     430: a9434ff4     	ldp	x20, x19, [sp, #0x30]
     434: a94257f6     	ldp	x22, x21, [sp, #0x20]
     438: a9415ff8     	ldp	x24, x23, [sp, #0x10]
     43c: a8c467fa     	ldp	x26, x25, [sp], #0x40
     440: d65f03c0     	ret
