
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
      24: aa0703f5     	mov	x21, x7
      28: aa0603f6     	mov	x22, x6
      2c: aa0503f8     	mov	x24, x5
      30: aa0103f3     	mov	x19, x1
      34: aa0003f4     	mov	x20, x0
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
      60: 5400106b     	b.lt	0x26c <bli_sgemm_gen_ref+0x26c>
      64: f100067f     	cmp	x19, #0x1
      68: 5400102b     	b.lt	0x26c <bli_sgemm_gen_ref+0x26c>
      6c: f100069f     	cmp	x20, #0x1
      70: 54000feb     	b.lt	0x26c <bli_sgemm_gen_ref+0x26c>
      74: f100229f     	cmp	x20, #0x8
      78: 540008c2     	b.hs	0x190 <bli_sgemm_gen_ref+0x190>
      7c: d37ef668     	lsl	x8, x19, #2
      80: aa1f03e9     	mov	x9, xzr
      84: 14000006     	b	0x9c <bli_sgemm_gen_ref+0x9c>
      88: 91000529     	add	x9, x9, #0x1
      8c: 8b140b39     	add	x25, x25, x20, lsl #2
      90: 8b080318     	add	x24, x24, x8
      94: eb1a013f     	cmp	x9, x26
      98: 54000ea0     	b.eq	0x26c <bli_sgemm_gen_ref+0x26c>
      9c: aa1f03ea     	mov	x10, xzr
      a0: 910003eb     	mov	x11, sp
      a4: 14000005     	b	0xb8 <bli_sgemm_gen_ref+0xb8>
      a8: aa0c03eb     	mov	x11, x12
      ac: 9100054a     	add	x10, x10, #0x1
      b0: eb0a027f     	cmp	x19, x10
      b4: 54fffea0     	b.eq	0x88 <bli_sgemm_gen_ref+0x88>
      b8: bc6a7b00     	ldr	s0, [x24, x10, lsl #2]
      bc: bd400321     	ldr	s1, [x25]
      c0: aa0b03ec     	mov	x12, x11
      c4: bd400162     	ldr	s2, [x11]
      c8: f100069f     	cmp	x20, #0x1
      cc: 1f000821     	fmadd	s1, s1, s0, s2
      d0: bc004581     	str	s1, [x12], #0x4
      d4: 54fffea0     	b.eq	0xa8 <bli_sgemm_gen_ref+0xa8>
      d8: bd400721     	ldr	s1, [x25, #0x4]
      dc: bd400562     	ldr	s2, [x11, #0x4]
      e0: f1000a9f     	cmp	x20, #0x2
      e4: 1f000821     	fmadd	s1, s1, s0, s2
      e8: bd000561     	str	s1, [x11, #0x4]
      ec: 54000061     	b.ne	0xf8 <bli_sgemm_gen_ref+0xf8>
      f0: 9100216b     	add	x11, x11, #0x8
      f4: 17ffffee     	b	0xac <bli_sgemm_gen_ref+0xac>
      f8: bd400b21     	ldr	s1, [x25, #0x8]
      fc: bd400962     	ldr	s2, [x11, #0x8]
     100: f1000e9f     	cmp	x20, #0x3
     104: 1f000821     	fmadd	s1, s1, s0, s2
     108: bd000961     	str	s1, [x11, #0x8]
     10c: 54000061     	b.ne	0x118 <bli_sgemm_gen_ref+0x118>
     110: 9100316b     	add	x11, x11, #0xc
     114: 17ffffe6     	b	0xac <bli_sgemm_gen_ref+0xac>
     118: bd400f21     	ldr	s1, [x25, #0xc]
     11c: bd400d62     	ldr	s2, [x11, #0xc]
     120: f100129f     	cmp	x20, #0x4
     124: 1f000821     	fmadd	s1, s1, s0, s2
     128: bd000d61     	str	s1, [x11, #0xc]
     12c: 54000061     	b.ne	0x138 <bli_sgemm_gen_ref+0x138>
     130: 9100416b     	add	x11, x11, #0x10
     134: 17ffffde     	b	0xac <bli_sgemm_gen_ref+0xac>
     138: bd401321     	ldr	s1, [x25, #0x10]
     13c: bd401162     	ldr	s2, [x11, #0x10]
     140: f100169f     	cmp	x20, #0x5
     144: 1f000821     	fmadd	s1, s1, s0, s2
     148: bd001161     	str	s1, [x11, #0x10]
     14c: 54000061     	b.ne	0x158 <bli_sgemm_gen_ref+0x158>
     150: 9100516b     	add	x11, x11, #0x14
     154: 17ffffd6     	b	0xac <bli_sgemm_gen_ref+0xac>
     158: bd401721     	ldr	s1, [x25, #0x14]
     15c: bd401562     	ldr	s2, [x11, #0x14]
     160: f1001a9f     	cmp	x20, #0x6
     164: 1f000821     	fmadd	s1, s1, s0, s2
     168: bd001561     	str	s1, [x11, #0x14]
     16c: 54000061     	b.ne	0x178 <bli_sgemm_gen_ref+0x178>
     170: 9100616b     	add	x11, x11, #0x18
     174: 17ffffce     	b	0xac <bli_sgemm_gen_ref+0xac>
     178: bd401b21     	ldr	s1, [x25, #0x18]
     17c: bd401962     	ldr	s2, [x11, #0x18]
     180: 1f000820     	fmadd	s0, s1, s0, s2
     184: bd001960     	str	s0, [x11, #0x18]
     188: 9100716b     	add	x11, x11, #0x1c
     18c: 17ffffc8     	b	0xac <bli_sgemm_gen_ref+0xac>
     190: d37ef689     	lsl	x9, x20, #2
     194: 927dee8a     	and	x10, x20, #0x7ffffffffffffff8
     198: aa1f03e8     	mov	x8, xzr
     19c: d37ef54b     	lsl	x11, x10, #2
     1a0: 9100432d     	add	x13, x25, #0x10
     1a4: 8b09032c     	add	x12, x25, x9
     1a8: 14000007     	b	0x1c4 <bli_sgemm_gen_ref+0x1c4>
     1ac: 91000508     	add	x8, x8, #0x1
     1b0: 8b130b18     	add	x24, x24, x19, lsl #2
     1b4: 8b090339     	add	x25, x25, x9
     1b8: eb1a011f     	cmp	x8, x26
     1bc: 8b0901ad     	add	x13, x13, x9
     1c0: 54000560     	b.eq	0x26c <bli_sgemm_gen_ref+0x26c>
     1c4: 9b08312f     	madd	x15, x9, x8, x12
     1c8: aa1f03ee     	mov	x14, xzr
     1cc: 910003f2     	mov	x18, sp
     1d0: 14000005     	b	0x1e4 <bli_sgemm_gen_ref+0x1e4>
     1d4: 910005ce     	add	x14, x14, #0x1
     1d8: aa1003f2     	mov	x18, x16
     1dc: eb1301df     	cmp	x14, x19
     1e0: 54fffe60     	b.eq	0x1ac <bli_sgemm_gen_ref+0x1ac>
     1e4: bc6e7b00     	ldr	s0, [x24, x14, lsl #2]
     1e8: eb0f025f     	cmp	x18, x15
     1ec: 540000e2     	b.hs	0x208 <bli_sgemm_gen_ref+0x208>
     1f0: 8b090250     	add	x16, x18, x9
     1f4: eb10033f     	cmp	x25, x16
     1f8: 54000082     	b.hs	0x208 <bli_sgemm_gen_ref+0x208>
     1fc: aa1f03f1     	mov	x17, xzr
     200: aa1203f0     	mov	x16, x18
     204: 14000012     	b	0x24c <bli_sgemm_gen_ref+0x24c>
     208: 4e040401     	dup	v1.4s, v0.s[0]
     20c: 8b0b0250     	add	x16, x18, x11
     210: 91004251     	add	x17, x18, #0x10
     214: aa0a03f2     	mov	x18, x10
     218: aa0d03e0     	mov	x0, x13
     21c: ad7f9622     	ldp	q2, q5, [x17, #-0x10]
     220: f1002252     	subs	x18, x18, #0x8
     224: ad7f9003     	ldp	q3, q4, [x0, #-0x10]
     228: 91008000     	add	x0, x0, #0x20
     22c: 4e23cc22     	fmla	v2.4s, v1.4s, v3.4s
     230: 4e24cc25     	fmla	v5.4s, v1.4s, v4.4s
     234: ad3f9622     	stp	q2, q5, [x17, #-0x10]
     238: 91008231     	add	x17, x17, #0x20
     23c: 54ffff01     	b.ne	0x21c <bli_sgemm_gen_ref+0x21c>
     240: eb14015f     	cmp	x10, x20
     244: aa0a03f1     	mov	x17, x10
     248: 54fffc60     	b.eq	0x1d4 <bli_sgemm_gen_ref+0x1d4>
     24c: bc717b21     	ldr	s1, [x25, x17, lsl #2]
     250: bd400202     	ldr	s2, [x16]
     254: 91000631     	add	x17, x17, #0x1
     258: eb11029f     	cmp	x20, x17
     25c: 1f000821     	fmadd	s1, s1, s0, s2
     260: bc004601     	str	s1, [x16], #0x4
     264: 54ffff41     	b.ne	0x24c <bli_sgemm_gen_ref+0x24c>
     268: 17ffffdb     	b	0x1d4 <bli_sgemm_gen_ref+0x1d4>
     26c: f100077f     	cmp	x27, #0x1
     270: 5400036b     	b.lt	0x2dc <bli_sgemm_gen_ref+0x2dc>
     274: bd4002e0     	ldr	s0, [x23]
     278: f1001f7f     	cmp	x27, #0x7
     27c: 54000068     	b.hi	0x288 <bli_sgemm_gen_ref+0x288>
     280: aa1f03e8     	mov	x8, xzr
     284: 1400000e     	b	0x2bc <bli_sgemm_gen_ref+0x2bc>
     288: 927def68     	and	x8, x27, #0x7ffffffffffffff8
     28c: 910003e9     	mov	x9, sp
     290: 91004129     	add	x9, x9, #0x10
     294: aa0803ea     	mov	x10, x8
     298: ad7f8921     	ldp	q1, q2, [x9, #-0x10]
     29c: f100214a     	subs	x10, x10, #0x8
     2a0: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
     2a4: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
     2a8: ad3f8921     	stp	q1, q2, [x9, #-0x10]
     2ac: 91008129     	add	x9, x9, #0x20
     2b0: 54ffff41     	b.ne	0x298 <bli_sgemm_gen_ref+0x298>
     2b4: eb08037f     	cmp	x27, x8
     2b8: 54000120     	b.eq	0x2dc <bli_sgemm_gen_ref+0x2dc>
     2bc: 910003e9     	mov	x9, sp
     2c0: 8b080929     	add	x9, x9, x8, lsl #2
     2c4: cb080368     	sub	x8, x27, x8
     2c8: bd400121     	ldr	s1, [x9]
     2cc: f1000508     	subs	x8, x8, #0x1
     2d0: 1e210801     	fmul	s1, s0, s1
     2d4: bc004521     	str	s1, [x9], #0x4
     2d8: 54ffff81     	b.ne	0x2c8 <bli_sgemm_gen_ref+0x2c8>
     2dc: f100027f     	cmp	x19, #0x0
     2e0: bd4002c0     	ldr	s0, [x22]
     2e4: fa40ca84     	ccmp	x20, #0x0, #0x4, gt
     2e8: a94633a8     	ldp	x8, x12, [x29, #0x60]
     2ec: 1a9fd7e9     	cset	w9, gt
     2f0: 1e202008     	fcmp	s0, #0.0
     2f4: 540005e1     	b.ne	0x3b0 <bli_sgemm_gen_ref+0x3b0>
     2f8: 34001509     	cbz	w9, 0x598 <bli_sgemm_gen_ref+0x598>
     2fc: f1001e9f     	cmp	x20, #0x7
     300: 54000d28     	b.hi	0x4a4 <bli_sgemm_gen_ref+0x4a4>
     304: 8b08050e     	add	x14, x8, x8, lsl #1
     308: 8b08090d     	add	x13, x8, x8, lsl #2
     30c: d37df109     	lsl	x9, x8, #3
     310: d37ced0a     	lsl	x10, x8, #4
     314: d37ef58c     	lsl	x12, x12, #2
     318: 910003f0     	mov	x16, sp
     31c: d37ef5cb     	lsl	x11, x14, #2
     320: d37ef5ad     	lsl	x13, x13, #2
     324: d37df1ce     	lsl	x14, x14, #3
     328: d37ef68f     	lsl	x15, x20, #2
     32c: 91003210     	add	x16, x16, #0xc
     330: 14000005     	b	0x344 <bli_sgemm_gen_ref+0x344>
     334: f1000673     	subs	x19, x19, #0x1
     338: 8b0c02b5     	add	x21, x21, x12
     33c: 8b0f0210     	add	x16, x16, x15
     340: 540012c0     	b.eq	0x598 <bli_sgemm_gen_ref+0x598>
     344: bc5f4200     	ldur	s0, [x16, #-0xc]
     348: f100069f     	cmp	x20, #0x1
     34c: bd0002a0     	str	s0, [x21]
     350: 54ffff20     	b.eq	0x334 <bli_sgemm_gen_ref+0x334>
     354: bc5f8200     	ldur	s0, [x16, #-0x8]
     358: f1000a9f     	cmp	x20, #0x2
     35c: bc287aa0     	str	s0, [x21, x8, lsl #2]
     360: 54fffea0     	b.eq	0x334 <bli_sgemm_gen_ref+0x334>
     364: bc5fc200     	ldur	s0, [x16, #-0x4]
     368: f1000e9f     	cmp	x20, #0x3
     36c: bc296aa0     	str	s0, [x21, x9]
     370: 54fffe20     	b.eq	0x334 <bli_sgemm_gen_ref+0x334>
     374: bd400200     	ldr	s0, [x16]
     378: f100129f     	cmp	x20, #0x4
     37c: bc2b6aa0     	str	s0, [x21, x11]
     380: 54fffda0     	b.eq	0x334 <bli_sgemm_gen_ref+0x334>
     384: bd400600     	ldr	s0, [x16, #0x4]
     388: f100169f     	cmp	x20, #0x5
     38c: bc2a6aa0     	str	s0, [x21, x10]
     390: 54fffd20     	b.eq	0x334 <bli_sgemm_gen_ref+0x334>
     394: bd400a00     	ldr	s0, [x16, #0x8]
     398: f1001a9f     	cmp	x20, #0x6
     39c: bc2d6aa0     	str	s0, [x21, x13]
     3a0: 54fffca0     	b.eq	0x334 <bli_sgemm_gen_ref+0x334>
     3a4: bd400e00     	ldr	s0, [x16, #0xc]
     3a8: bc2e6aa0     	str	s0, [x21, x14]
     3ac: 17ffffe2     	b	0x334 <bli_sgemm_gen_ref+0x334>
     3b0: 34000f49     	cbz	w9, 0x598 <bli_sgemm_gen_ref+0x598>
     3b4: d100066b     	sub	x11, x19, #0x1
     3b8: 910012cd     	add	x13, x22, #0x4
     3bc: d37df58e     	ubfx	x14, x12, #61, #1
     3c0: 9b0c516b     	madd	x11, x11, x12, x20
     3c4: eb1501bf     	cmp	x13, x21
     3c8: d37ef58c     	lsl	x12, x12, #2
     3cc: 910003ed     	mov	x13, sp
     3d0: aa1f03e9     	mov	x9, xzr
     3d4: aa1f03ea     	mov	x10, xzr
     3d8: 910042b0     	add	x16, x21, #0x10
     3dc: 910041b1     	add	x17, x13, #0x10
     3e0: 8b0b0aab     	add	x11, x21, x11, lsl #2
     3e4: fa568160     	ccmp	x11, x22, #0x0, hi
     3e8: 927dee8b     	and	x11, x20, #0x7ffffffffffffff8
     3ec: 1a9f95cf     	csinc	w15, w14, wzr, ls
     3f0: f100229f     	cmp	x20, #0x8
     3f4: d37ef68e     	lsl	x14, x20, #2
     3f8: fa412900     	ccmp	x8, #0x1, #0x0, hs
     3fc: d37ef508     	lsl	x8, x8, #2
     400: 1a9f05ef     	csinc	w15, w15, wzr, eq
     404: 14000008     	b	0x424 <bli_sgemm_gen_ref+0x424>
     408: 9100054a     	add	x10, x10, #0x1
     40c: 8b0c0210     	add	x16, x16, x12
     410: 8b0e0231     	add	x17, x17, x14
     414: eb13015f     	cmp	x10, x19
     418: 8b140129     	add	x9, x9, x20
     41c: 8b0c02b5     	add	x21, x21, x12
     420: 54000bc0     	b.eq	0x598 <bli_sgemm_gen_ref+0x598>
     424: 3600006f     	tbz	w15, #0x0, 0x430 <bli_sgemm_gen_ref+0x430>
     428: aa1f03e1     	mov	x1, xzr
     42c: 14000011     	b	0x470 <bli_sgemm_gen_ref+0x470>
     430: 4d40cac0     	ld1r	{ v0.4s }, [x22]
     434: aa0b03f2     	mov	x18, x11
     438: aa1103e0     	mov	x0, x17
     43c: aa1003e1     	mov	x1, x16
     440: ad7f9001     	ldp	q1, q4, [x0, #-0x10]
     444: f1002252     	subs	x18, x18, #0x8
     448: ad7f8c22     	ldp	q2, q3, [x1, #-0x10]
     44c: 91008000     	add	x0, x0, #0x20
     450: 4e22cc01     	fmla	v1.4s, v0.4s, v2.4s
     454: 4e23cc04     	fmla	v4.4s, v0.4s, v3.4s
     458: ad3f9021     	stp	q1, q4, [x1, #-0x10]
     45c: 91008021     	add	x1, x1, #0x20
     460: 54ffff01     	b.ne	0x440 <bli_sgemm_gen_ref+0x440>
     464: eb14017f     	cmp	x11, x20
     468: aa0b03e1     	mov	x1, x11
     46c: 54fffce0     	b.eq	0x408 <bli_sgemm_gen_ref+0x408>
     470: 9b015512     	madd	x18, x8, x1, x21
     474: 8b090020     	add	x0, x1, x9
     478: cb010281     	sub	x1, x20, x1
     47c: 8b0009a0     	add	x0, x13, x0, lsl #2
     480: bd400240     	ldr	s0, [x18]
     484: bd4002c1     	ldr	s1, [x22]
     488: f1000421     	subs	x1, x1, #0x1
     48c: bc404402     	ldr	s2, [x0], #0x4
     490: 1f010800     	fmadd	s0, s0, s1, s2
     494: bd000240     	str	s0, [x18]
     498: 8b080252     	add	x18, x18, x8
     49c: 54ffff21     	b.ne	0x480 <bli_sgemm_gen_ref+0x480>
     4a0: 17ffffda     	b	0x408 <bli_sgemm_gen_ref+0x408>
     4a4: f100051f     	cmp	x8, #0x1
     4a8: 54000541     	b.ne	0x550 <bli_sgemm_gen_ref+0x550>
     4ac: d343fe8e     	lsr	x14, x20, #3
     4b0: 910003f0     	mov	x16, sp
     4b4: 927dee8a     	and	x10, x20, #0x7ffffffffffffff8
     4b8: d37ef58b     	lsl	x11, x12, #2
     4bc: d37ef68c     	lsl	x12, x20, #2
     4c0: aa1f03e9     	mov	x9, xzr
     4c4: 9b0e7d0d     	mul	x13, x8, x14
     4c8: d37ef508     	lsl	x8, x8, #2
     4cc: 8b0e160e     	add	x14, x16, x14, lsl #5
     4d0: 910042af     	add	x15, x21, #0x10
     4d4: 91004210     	add	x16, x16, #0x10
     4d8: cb0a0291     	sub	x17, x20, x10
     4dc: 8b0d16ad     	add	x13, x21, x13, lsl #5
     4e0: 14000008     	b	0x500 <bli_sgemm_gen_ref+0x500>
     4e4: 91000529     	add	x9, x9, #0x1
     4e8: 8b0b01ef     	add	x15, x15, x11
     4ec: 8b0c0210     	add	x16, x16, x12
     4f0: eb13013f     	cmp	x9, x19
     4f4: 8b0b01ad     	add	x13, x13, x11
     4f8: 8b0c01ce     	add	x14, x14, x12
     4fc: 540004e0     	b.eq	0x598 <bli_sgemm_gen_ref+0x598>
     500: aa1003f2     	mov	x18, x16
     504: aa0f03e0     	mov	x0, x15
     508: aa0a03e1     	mov	x1, x10
     50c: ad7f8640     	ldp	q0, q1, [x18, #-0x10]
     510: f1002021     	subs	x1, x1, #0x8
     514: 91008252     	add	x18, x18, #0x20
     518: ad3f8400     	stp	q0, q1, [x0, #-0x10]
     51c: 91008000     	add	x0, x0, #0x20
     520: 54ffff61     	b.ne	0x50c <bli_sgemm_gen_ref+0x50c>
     524: eb0a029f     	cmp	x20, x10
     528: aa0e03f2     	mov	x18, x14
     52c: aa0d03e0     	mov	x0, x13
     530: aa1103e1     	mov	x1, x17
     534: 54fffd80     	b.eq	0x4e4 <bli_sgemm_gen_ref+0x4e4>
     538: bc404640     	ldr	s0, [x18], #0x4
     53c: f1000421     	subs	x1, x1, #0x1
     540: bd000000     	str	s0, [x0]
     544: 8b080000     	add	x0, x0, x8
     548: 54ffff81     	b.ne	0x538 <bli_sgemm_gen_ref+0x538>
     54c: 17ffffe6     	b	0x4e4 <bli_sgemm_gen_ref+0x4e4>
     550: d37ef58a     	lsl	x10, x12, #2
     554: d37ef508     	lsl	x8, x8, #2
     558: d37ef68b     	lsl	x11, x20, #2
     55c: aa1f03e9     	mov	x9, xzr
     560: 910003ec     	mov	x12, sp
     564: aa0c03ed     	mov	x13, x12
     568: aa1503ee     	mov	x14, x21
     56c: aa1403ef     	mov	x15, x20
     570: bc4045a0     	ldr	s0, [x13], #0x4
     574: f10005ef     	subs	x15, x15, #0x1
     578: bd0001c0     	str	s0, [x14]
     57c: 8b0801ce     	add	x14, x14, x8
     580: 54ffff81     	b.ne	0x570 <bli_sgemm_gen_ref+0x570>
     584: 91000529     	add	x9, x9, #0x1
     588: 8b0a02b5     	add	x21, x21, x10
     58c: 8b0b018c     	add	x12, x12, x11
     590: eb13013f     	cmp	x9, x19
     594: 54fffe81     	b.ne	0x564 <bli_sgemm_gen_ref+0x564>
     598: 911003ff     	add	sp, sp, #0x400
     59c: a9454ff4     	ldp	x20, x19, [sp, #0x50]
     5a0: a94457f6     	ldp	x22, x21, [sp, #0x40]
     5a4: a9435ff8     	ldp	x24, x23, [sp, #0x30]
     5a8: a94267fa     	ldp	x26, x25, [sp, #0x20]
     5ac: a9416ffc     	ldp	x28, x27, [sp, #0x10]
     5b0: a8c67bfd     	ldp	x29, x30, [sp], #0x60
     5b4: d65f03c0     	ret
