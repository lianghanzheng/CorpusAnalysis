
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <bli_sgemm_gen_ref>:
       0: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
       4: a9016ffc     	stp	x28, x27, [sp, #0x10]
       8: a90267fa     	stp	x26, x25, [sp, #0x20]
       c: a9035ff8     	stp	x24, x23, [sp, #0x30]
      10: a90457f6     	stp	x22, x21, [sp, #0x40]
      14: a9054ff4     	stp	x20, x19, [sp, #0x50]
      18: 910003fd     	mov	x29, sp
      1c: d11003ff     	sub	sp, sp, #0x400
      20: 9b007c3b     	mul	x27, x1, x0
      24: aa0703f3     	mov	x19, x7
      28: aa0603f6     	mov	x22, x6
      2c: aa0503f8     	mov	x24, x5
      30: aa0103f4     	mov	x20, x1
      34: aa0003f5     	mov	x21, x0
      38: aa0403f9     	mov	x25, x4
      3c: aa0303f7     	mov	x23, x3
      40: aa0203fa     	mov	x26, x2
      44: f100077f     	cmp	x27, #0x1
      48: 540000ab     	b.lt	0x5c <bli_sgemm_gen_ref+0x5c>
      4c: d37ef762     	lsl	x2, x27, #2
      50: 910003e0     	mov	x0, sp
      54: 2a1f03e1     	mov	w1, wzr
      58: 94000000     	bl	0x58 <bli_sgemm_gen_ref+0x58>
      5c: f100075f     	cmp	x26, #0x1
      60: 540007eb     	b.lt	0x15c <bli_sgemm_gen_ref+0x15c>
      64: d37ef6a9     	lsl	x9, x21, #2
      68: 927deeaa     	and	x10, x21, #0x7ffffffffffffff8
      6c: aa1f03e8     	mov	x8, xzr
      70: d37ef54b     	lsl	x11, x10, #2
      74: 9100432d     	add	x13, x25, #0x10
      78: 8b09032c     	add	x12, x25, x9
      7c: 14000007     	b	0x98 <bli_sgemm_gen_ref+0x98>
      80: 91000508     	add	x8, x8, #0x1
      84: 8b140b18     	add	x24, x24, x20, lsl #2
      88: 8b090339     	add	x25, x25, x9
      8c: eb1a011f     	cmp	x8, x26
      90: 8b0901ad     	add	x13, x13, x9
      94: 54000640     	b.eq	0x15c <bli_sgemm_gen_ref+0x15c>
      98: f100069f     	cmp	x20, #0x1
      9c: 54ffff2b     	b.lt	0x80 <bli_sgemm_gen_ref+0x80>
      a0: 9b08312f     	madd	x15, x9, x8, x12
      a4: aa1f03ee     	mov	x14, xzr
      a8: 910003f1     	mov	x17, sp
      ac: 14000006     	b	0xc4 <bli_sgemm_gen_ref+0xc4>
      b0: aa1103f0     	mov	x16, x17
      b4: 910005ce     	add	x14, x14, #0x1
      b8: aa1003f1     	mov	x17, x16
      bc: eb1401df     	cmp	x14, x20
      c0: 54fffe00     	b.eq	0x80 <bli_sgemm_gen_ref+0x80>
      c4: f10006bf     	cmp	x21, #0x1
      c8: 54ffff4b     	b.lt	0xb0 <bli_sgemm_gen_ref+0xb0>
      cc: bc6e7b00     	ldr	s0, [x24, x14, lsl #2]
      d0: f1001ebf     	cmp	x21, #0x7
      d4: 540000c9     	b.ls	0xec <bli_sgemm_gen_ref+0xec>
      d8: eb0f023f     	cmp	x17, x15
      dc: 540001c2     	b.hs	0x114 <bli_sgemm_gen_ref+0x114>
      e0: 8b090230     	add	x16, x17, x9
      e4: eb10033f     	cmp	x25, x16
      e8: 54000162     	b.hs	0x114 <bli_sgemm_gen_ref+0x114>
      ec: aa1f03f2     	mov	x18, xzr
      f0: aa1103f0     	mov	x16, x17
      f4: bc727b21     	ldr	s1, [x25, x18, lsl #2]
      f8: bd400202     	ldr	s2, [x16]
      fc: 91000652     	add	x18, x18, #0x1
     100: eb1202bf     	cmp	x21, x18
     104: 1f000821     	fmadd	s1, s1, s0, s2
     108: bc004601     	str	s1, [x16], #0x4
     10c: 54ffff41     	b.ne	0xf4 <bli_sgemm_gen_ref+0xf4>
     110: 17ffffe9     	b	0xb4 <bli_sgemm_gen_ref+0xb4>
     114: 4e040401     	dup	v1.4s, v0.s[0]
     118: 8b0b0230     	add	x16, x17, x11
     11c: 91004231     	add	x17, x17, #0x10
     120: aa0a03f2     	mov	x18, x10
     124: aa0d03e0     	mov	x0, x13
     128: ad7f9622     	ldp	q2, q5, [x17, #-0x10]
     12c: f1002252     	subs	x18, x18, #0x8
     130: ad7f9003     	ldp	q3, q4, [x0, #-0x10]
     134: 91008000     	add	x0, x0, #0x20
     138: 4e23cc22     	fmla	v2.4s, v1.4s, v3.4s
     13c: 4e24cc25     	fmla	v5.4s, v1.4s, v4.4s
     140: ad3f9622     	stp	q2, q5, [x17, #-0x10]
     144: 91008231     	add	x17, x17, #0x20
     148: 54ffff01     	b.ne	0x128 <bli_sgemm_gen_ref+0x128>
     14c: eb15015f     	cmp	x10, x21
     150: aa0a03f2     	mov	x18, x10
     154: 54fffd01     	b.ne	0xf4 <bli_sgemm_gen_ref+0xf4>
     158: 17ffffd7     	b	0xb4 <bli_sgemm_gen_ref+0xb4>
     15c: f100077f     	cmp	x27, #0x1
     160: 5400036b     	b.lt	0x1cc <bli_sgemm_gen_ref+0x1cc>
     164: bd4002e0     	ldr	s0, [x23]
     168: f1001f7f     	cmp	x27, #0x7
     16c: 54000068     	b.hi	0x178 <bli_sgemm_gen_ref+0x178>
     170: aa1f03e8     	mov	x8, xzr
     174: 1400000e     	b	0x1ac <bli_sgemm_gen_ref+0x1ac>
     178: 927def68     	and	x8, x27, #0x7ffffffffffffff8
     17c: 910003e9     	mov	x9, sp
     180: 91004129     	add	x9, x9, #0x10
     184: aa0803ea     	mov	x10, x8
     188: ad7f8921     	ldp	q1, q2, [x9, #-0x10]
     18c: f100214a     	subs	x10, x10, #0x8
     190: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
     194: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
     198: ad3f8921     	stp	q1, q2, [x9, #-0x10]
     19c: 91008129     	add	x9, x9, #0x20
     1a0: 54ffff41     	b.ne	0x188 <bli_sgemm_gen_ref+0x188>
     1a4: eb08037f     	cmp	x27, x8
     1a8: 54000120     	b.eq	0x1cc <bli_sgemm_gen_ref+0x1cc>
     1ac: 910003e9     	mov	x9, sp
     1b0: 8b080929     	add	x9, x9, x8, lsl #2
     1b4: cb080368     	sub	x8, x27, x8
     1b8: bd400121     	ldr	s1, [x9]
     1bc: f1000508     	subs	x8, x8, #0x1
     1c0: 1e210801     	fmul	s1, s0, s1
     1c4: bc004521     	str	s1, [x9], #0x4
     1c8: 54ffff81     	b.ne	0x1b8 <bli_sgemm_gen_ref+0x1b8>
     1cc: bd4002c0     	ldr	s0, [x22]
     1d0: a94633ae     	ldp	x14, x12, [x29, #0x60]
     1d4: 1e202008     	fcmp	s0, #0.0
     1d8: 54000641     	b.ne	0x2a0 <bli_sgemm_gen_ref+0x2a0>
     1dc: f100069f     	cmp	x20, #0x1
     1e0: 54000e0b     	b.lt	0x3a0 <bli_sgemm_gen_ref+0x3a0>
     1e4: f1001ebf     	cmp	x21, #0x7
     1e8: 910003ea     	mov	x10, sp
     1ec: d37ef6ab     	lsl	x11, x21, #2
     1f0: fa4189c0     	ccmp	x14, #0x1, #0x0, hi
     1f4: d37ef58c     	lsl	x12, x12, #2
     1f8: d37ef5cd     	lsl	x13, x14, #2
     1fc: aa1f03e8     	mov	x8, xzr
     200: aa1f03e9     	mov	x9, xzr
     204: 1a9f17ee     	cset	w14, eq
     208: 927deeaf     	and	x15, x21, #0x7ffffffffffffff8
     20c: 91004150     	add	x16, x10, #0x10
     210: 91004271     	add	x17, x19, #0x10
     214: 14000008     	b	0x234 <bli_sgemm_gen_ref+0x234>
     218: 91000529     	add	x9, x9, #0x1
     21c: 8b0b0210     	add	x16, x16, x11
     220: 8b0c0231     	add	x17, x17, x12
     224: eb14013f     	cmp	x9, x20
     228: 8b0c0273     	add	x19, x19, x12
     22c: 8b150108     	add	x8, x8, x21
     230: 54000b80     	b.eq	0x3a0 <bli_sgemm_gen_ref+0x3a0>
     234: f10006bf     	cmp	x21, #0x1
     238: 54ffff0b     	b.lt	0x218 <bli_sgemm_gen_ref+0x218>
     23c: aa0f03f2     	mov	x18, x15
     240: aa1103e0     	mov	x0, x17
     244: aa1003e1     	mov	x1, x16
     248: 3400016e     	cbz	w14, 0x274 <bli_sgemm_gen_ref+0x274>
     24c: ad7f8420     	ldp	q0, q1, [x1, #-0x10]
     250: f1002252     	subs	x18, x18, #0x8
     254: 91008021     	add	x1, x1, #0x20
     258: ad3f8400     	stp	q0, q1, [x0, #-0x10]
     25c: 91008000     	add	x0, x0, #0x20
     260: 54ffff61     	b.ne	0x24c <bli_sgemm_gen_ref+0x24c>
     264: eb1501ff     	cmp	x15, x21
     268: aa0f03e1     	mov	x1, x15
     26c: 54fffd60     	b.eq	0x218 <bli_sgemm_gen_ref+0x218>
     270: 14000002     	b	0x278 <bli_sgemm_gen_ref+0x278>
     274: aa1f03e1     	mov	x1, xzr
     278: 9b014db2     	madd	x18, x13, x1, x19
     27c: 8b080020     	add	x0, x1, x8
     280: cb0102a1     	sub	x1, x21, x1
     284: 8b000940     	add	x0, x10, x0, lsl #2
     288: bc404400     	ldr	s0, [x0], #0x4
     28c: f1000421     	subs	x1, x1, #0x1
     290: bd000240     	str	s0, [x18]
     294: 8b0d0252     	add	x18, x18, x13
     298: 54ffff81     	b.ne	0x288 <bli_sgemm_gen_ref+0x288>
     29c: 17ffffdf     	b	0x218 <bli_sgemm_gen_ref+0x218>
     2a0: f100068a     	subs	x10, x20, #0x1
     2a4: 540007eb     	b.lt	0x3a0 <bli_sgemm_gen_ref+0x3a0>
     2a8: 9b0c554a     	madd	x10, x10, x12, x21
     2ac: f1001ebf     	cmp	x21, #0x7
     2b0: 910012cb     	add	x11, x22, #0x4
     2b4: fa4189c0     	ccmp	x14, #0x1, #0x0, hi
     2b8: d37df58d     	ubfx	x13, x12, #61, #1
     2bc: d37ef5ce     	lsl	x14, x14, #2
     2c0: 1a9f17f0     	cset	w16, eq
     2c4: eb13017f     	cmp	x11, x19
     2c8: d37ef58b     	lsl	x11, x12, #2
     2cc: 910003ec     	mov	x12, sp
     2d0: aa1f03e8     	mov	x8, xzr
     2d4: aa1f03e9     	mov	x9, xzr
     2d8: 9100426f     	add	x15, x19, #0x10
     2dc: 8b0a0a6a     	add	x10, x19, x10, lsl #2
     2e0: fa568140     	ccmp	x10, x22, #0x0, hi
     2e4: 927deeaa     	and	x10, x21, #0x7ffffffffffffff8
     2e8: 1a9f95b1     	csinc	w17, w13, wzr, ls
     2ec: d37ef6ad     	lsl	x13, x21, #2
     2f0: 2a300230     	orn	w16, w17, w16
     2f4: 91004191     	add	x17, x12, #0x10
     2f8: 14000008     	b	0x318 <bli_sgemm_gen_ref+0x318>
     2fc: 91000529     	add	x9, x9, #0x1
     300: 8b0b01ef     	add	x15, x15, x11
     304: 8b0d0231     	add	x17, x17, x13
     308: eb14013f     	cmp	x9, x20
     30c: 8b150108     	add	x8, x8, x21
     310: 8b0b0273     	add	x19, x19, x11
     314: 54000460     	b.eq	0x3a0 <bli_sgemm_gen_ref+0x3a0>
     318: f10006bf     	cmp	x21, #0x1
     31c: 54ffff0b     	b.lt	0x2fc <bli_sgemm_gen_ref+0x2fc>
     320: 36000070     	tbz	w16, #0x0, 0x32c <bli_sgemm_gen_ref+0x32c>
     324: aa1f03e1     	mov	x1, xzr
     328: 14000011     	b	0x36c <bli_sgemm_gen_ref+0x36c>
     32c: 4d40cac0     	ld1r	{ v0.4s }, [x22]
     330: aa0a03f2     	mov	x18, x10
     334: aa1103e0     	mov	x0, x17
     338: aa0f03e1     	mov	x1, x15
     33c: ad7f9001     	ldp	q1, q4, [x0, #-0x10]
     340: f1002252     	subs	x18, x18, #0x8
     344: ad7f8c22     	ldp	q2, q3, [x1, #-0x10]
     348: 91008000     	add	x0, x0, #0x20
     34c: 4e22cc01     	fmla	v1.4s, v0.4s, v2.4s
     350: 4e23cc04     	fmla	v4.4s, v0.4s, v3.4s
     354: ad3f9021     	stp	q1, q4, [x1, #-0x10]
     358: 91008021     	add	x1, x1, #0x20
     35c: 54ffff01     	b.ne	0x33c <bli_sgemm_gen_ref+0x33c>
     360: eb15015f     	cmp	x10, x21
     364: aa0a03e1     	mov	x1, x10
     368: 54fffca0     	b.eq	0x2fc <bli_sgemm_gen_ref+0x2fc>
     36c: 9b014dd2     	madd	x18, x14, x1, x19
     370: 8b080020     	add	x0, x1, x8
     374: cb0102a1     	sub	x1, x21, x1
     378: 8b000980     	add	x0, x12, x0, lsl #2
     37c: bd400240     	ldr	s0, [x18]
     380: bd4002c1     	ldr	s1, [x22]
     384: f1000421     	subs	x1, x1, #0x1
     388: bc404402     	ldr	s2, [x0], #0x4
     38c: 1f010800     	fmadd	s0, s0, s1, s2
     390: bd000240     	str	s0, [x18]
     394: 8b0e0252     	add	x18, x18, x14
     398: 54ffff21     	b.ne	0x37c <bli_sgemm_gen_ref+0x37c>
     39c: 17ffffd8     	b	0x2fc <bli_sgemm_gen_ref+0x2fc>
     3a0: 911003ff     	add	sp, sp, #0x400
     3a4: a9454ff4     	ldp	x20, x19, [sp, #0x50]
     3a8: a94457f6     	ldp	x22, x21, [sp, #0x40]
     3ac: a9435ff8     	ldp	x24, x23, [sp, #0x30]
     3b0: a94267fa     	ldp	x26, x25, [sp, #0x20]
     3b4: a9416ffc     	ldp	x28, x27, [sp, #0x10]
     3b8: a8c67bfd     	ldp	x29, x30, [sp], #0x60
     3bc: d65f03c0     	ret
