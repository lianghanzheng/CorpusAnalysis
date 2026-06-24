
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
      60: 5400104b     	b.lt	0x268 <bli_sgemm_gen_ref+0x268>
      64: f100067f     	cmp	x19, #0x1
      68: 5400100b     	b.lt	0x268 <bli_sgemm_gen_ref+0x268>
      6c: f100069f     	cmp	x20, #0x1
      70: 54000fcb     	b.lt	0x268 <bli_sgemm_gen_ref+0x268>
      74: f100229f     	cmp	x20, #0x8
      78: 540008c2     	b.hs	0x190 <bli_sgemm_gen_ref+0x190>
      7c: d37ef668     	lsl	x8, x19, #2
      80: aa1f03e9     	mov	x9, xzr
      84: 14000006     	b	0x9c <bli_sgemm_gen_ref+0x9c>
      88: 91000529     	add	x9, x9, #0x1
      8c: 8b140b39     	add	x25, x25, x20, lsl #2
      90: 8b080318     	add	x24, x24, x8
      94: eb1a013f     	cmp	x9, x26
      98: 54000e80     	b.eq	0x268 <bli_sgemm_gen_ref+0x268>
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
     1c0: 54000540     	b.eq	0x268 <bli_sgemm_gen_ref+0x268>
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
     204: 14000011     	b	0x248 <bli_sgemm_gen_ref+0x248>
     208: 8b0b0250     	add	x16, x18, x11
     20c: 91004251     	add	x17, x18, #0x10
     210: aa0a03f2     	mov	x18, x10
     214: aa0d03e0     	mov	x0, x13
     218: ad7f9221     	ldp	q1, q4, [x17, #-0x10]
     21c: f1002252     	subs	x18, x18, #0x8
     220: ad7f8c02     	ldp	q2, q3, [x0, #-0x10]
     224: 91008000     	add	x0, x0, #0x20
     228: 4f801041     	fmla	v1.4s, v2.4s, v0.s[0]
     22c: 4f801064     	fmla	v4.4s, v3.4s, v0.s[0]
     230: ad3f9221     	stp	q1, q4, [x17, #-0x10]
     234: 91008231     	add	x17, x17, #0x20
     238: 54ffff01     	b.ne	0x218 <bli_sgemm_gen_ref+0x218>
     23c: eb14015f     	cmp	x10, x20
     240: aa0a03f1     	mov	x17, x10
     244: 54fffc80     	b.eq	0x1d4 <bli_sgemm_gen_ref+0x1d4>
     248: bc717b21     	ldr	s1, [x25, x17, lsl #2]
     24c: bd400202     	ldr	s2, [x16]
     250: 91000631     	add	x17, x17, #0x1
     254: eb11029f     	cmp	x20, x17
     258: 1f000821     	fmadd	s1, s1, s0, s2
     25c: bc004601     	str	s1, [x16], #0x4
     260: 54ffff41     	b.ne	0x248 <bli_sgemm_gen_ref+0x248>
     264: 17ffffdc     	b	0x1d4 <bli_sgemm_gen_ref+0x1d4>
     268: f100077f     	cmp	x27, #0x1
     26c: 5400036b     	b.lt	0x2d8 <bli_sgemm_gen_ref+0x2d8>
     270: bd4002e0     	ldr	s0, [x23]
     274: f1001f7f     	cmp	x27, #0x7
     278: 54000068     	b.hi	0x284 <bli_sgemm_gen_ref+0x284>
     27c: aa1f03e8     	mov	x8, xzr
     280: 1400000e     	b	0x2b8 <bli_sgemm_gen_ref+0x2b8>
     284: 927def68     	and	x8, x27, #0x7ffffffffffffff8
     288: 910003e9     	mov	x9, sp
     28c: 91004129     	add	x9, x9, #0x10
     290: aa0803ea     	mov	x10, x8
     294: ad7f8921     	ldp	q1, q2, [x9, #-0x10]
     298: f100214a     	subs	x10, x10, #0x8
     29c: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
     2a0: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
     2a4: ad3f8921     	stp	q1, q2, [x9, #-0x10]
     2a8: 91008129     	add	x9, x9, #0x20
     2ac: 54ffff41     	b.ne	0x294 <bli_sgemm_gen_ref+0x294>
     2b0: eb08037f     	cmp	x27, x8
     2b4: 54000120     	b.eq	0x2d8 <bli_sgemm_gen_ref+0x2d8>
     2b8: 910003e9     	mov	x9, sp
     2bc: 8b080929     	add	x9, x9, x8, lsl #2
     2c0: cb080368     	sub	x8, x27, x8
     2c4: bd400121     	ldr	s1, [x9]
     2c8: f1000508     	subs	x8, x8, #0x1
     2cc: 1e200821     	fmul	s1, s1, s0
     2d0: bc004521     	str	s1, [x9], #0x4
     2d4: 54ffff81     	b.ne	0x2c4 <bli_sgemm_gen_ref+0x2c4>
     2d8: f100027f     	cmp	x19, #0x0
     2dc: bd4002c0     	ldr	s0, [x22]
     2e0: fa40ca84     	ccmp	x20, #0x0, #0x4, gt
     2e4: a94633a8     	ldp	x8, x12, [x29, #0x60]
     2e8: 1a9fd7e9     	cset	w9, gt
     2ec: 1e202008     	fcmp	s0, #0.0
     2f0: 540005e1     	b.ne	0x3ac <bli_sgemm_gen_ref+0x3ac>
     2f4: 34001509     	cbz	w9, 0x594 <bli_sgemm_gen_ref+0x594>
     2f8: f1001e9f     	cmp	x20, #0x7
     2fc: 54000d28     	b.hi	0x4a0 <bli_sgemm_gen_ref+0x4a0>
     300: 8b08050e     	add	x14, x8, x8, lsl #1
     304: 8b08090d     	add	x13, x8, x8, lsl #2
     308: d37df109     	lsl	x9, x8, #3
     30c: d37ced0a     	lsl	x10, x8, #4
     310: d37ef58c     	lsl	x12, x12, #2
     314: 910003f0     	mov	x16, sp
     318: d37ef5cb     	lsl	x11, x14, #2
     31c: d37ef5ad     	lsl	x13, x13, #2
     320: d37df1ce     	lsl	x14, x14, #3
     324: d37ef68f     	lsl	x15, x20, #2
     328: 91003210     	add	x16, x16, #0xc
     32c: 14000005     	b	0x340 <bli_sgemm_gen_ref+0x340>
     330: f1000673     	subs	x19, x19, #0x1
     334: 8b0c02b5     	add	x21, x21, x12
     338: 8b0f0210     	add	x16, x16, x15
     33c: 540012c0     	b.eq	0x594 <bli_sgemm_gen_ref+0x594>
     340: bc5f4200     	ldur	s0, [x16, #-0xc]
     344: f100069f     	cmp	x20, #0x1
     348: bd0002a0     	str	s0, [x21]
     34c: 54ffff20     	b.eq	0x330 <bli_sgemm_gen_ref+0x330>
     350: bc5f8200     	ldur	s0, [x16, #-0x8]
     354: f1000a9f     	cmp	x20, #0x2
     358: bc287aa0     	str	s0, [x21, x8, lsl #2]
     35c: 54fffea0     	b.eq	0x330 <bli_sgemm_gen_ref+0x330>
     360: bc5fc200     	ldur	s0, [x16, #-0x4]
     364: f1000e9f     	cmp	x20, #0x3
     368: bc296aa0     	str	s0, [x21, x9]
     36c: 54fffe20     	b.eq	0x330 <bli_sgemm_gen_ref+0x330>
     370: bd400200     	ldr	s0, [x16]
     374: f100129f     	cmp	x20, #0x4
     378: bc2b6aa0     	str	s0, [x21, x11]
     37c: 54fffda0     	b.eq	0x330 <bli_sgemm_gen_ref+0x330>
     380: bd400600     	ldr	s0, [x16, #0x4]
     384: f100169f     	cmp	x20, #0x5
     388: bc2a6aa0     	str	s0, [x21, x10]
     38c: 54fffd20     	b.eq	0x330 <bli_sgemm_gen_ref+0x330>
     390: bd400a00     	ldr	s0, [x16, #0x8]
     394: f1001a9f     	cmp	x20, #0x6
     398: bc2d6aa0     	str	s0, [x21, x13]
     39c: 54fffca0     	b.eq	0x330 <bli_sgemm_gen_ref+0x330>
     3a0: bd400e00     	ldr	s0, [x16, #0xc]
     3a4: bc2e6aa0     	str	s0, [x21, x14]
     3a8: 17ffffe2     	b	0x330 <bli_sgemm_gen_ref+0x330>
     3ac: 34000f49     	cbz	w9, 0x594 <bli_sgemm_gen_ref+0x594>
     3b0: d100066b     	sub	x11, x19, #0x1
     3b4: 910012cd     	add	x13, x22, #0x4
     3b8: d37df58e     	ubfx	x14, x12, #61, #1
     3bc: 9b0c516b     	madd	x11, x11, x12, x20
     3c0: eb1501bf     	cmp	x13, x21
     3c4: d37ef58c     	lsl	x12, x12, #2
     3c8: 910003ed     	mov	x13, sp
     3cc: aa1f03e9     	mov	x9, xzr
     3d0: aa1f03ea     	mov	x10, xzr
     3d4: 910042b0     	add	x16, x21, #0x10
     3d8: 910041b1     	add	x17, x13, #0x10
     3dc: 8b0b0aab     	add	x11, x21, x11, lsl #2
     3e0: fa568160     	ccmp	x11, x22, #0x0, hi
     3e4: 927dee8b     	and	x11, x20, #0x7ffffffffffffff8
     3e8: 1a9f95cf     	csinc	w15, w14, wzr, ls
     3ec: f100229f     	cmp	x20, #0x8
     3f0: d37ef68e     	lsl	x14, x20, #2
     3f4: fa412900     	ccmp	x8, #0x1, #0x0, hs
     3f8: d37ef508     	lsl	x8, x8, #2
     3fc: 1a9f05ef     	csinc	w15, w15, wzr, eq
     400: 14000008     	b	0x420 <bli_sgemm_gen_ref+0x420>
     404: 9100054a     	add	x10, x10, #0x1
     408: 8b0c0210     	add	x16, x16, x12
     40c: 8b0e0231     	add	x17, x17, x14
     410: eb13015f     	cmp	x10, x19
     414: 8b140129     	add	x9, x9, x20
     418: 8b0c02b5     	add	x21, x21, x12
     41c: 54000bc0     	b.eq	0x594 <bli_sgemm_gen_ref+0x594>
     420: 3600006f     	tbz	w15, #0x0, 0x42c <bli_sgemm_gen_ref+0x42c>
     424: aa1f03e1     	mov	x1, xzr
     428: 14000011     	b	0x46c <bli_sgemm_gen_ref+0x46c>
     42c: 4d40cac0     	ld1r	{ v0.4s }, [x22]
     430: aa0b03f2     	mov	x18, x11
     434: aa1103e0     	mov	x0, x17
     438: aa1003e1     	mov	x1, x16
     43c: ad7f9001     	ldp	q1, q4, [x0, #-0x10]
     440: f1002252     	subs	x18, x18, #0x8
     444: ad7f8c22     	ldp	q2, q3, [x1, #-0x10]
     448: 91008000     	add	x0, x0, #0x20
     44c: 4e22cc01     	fmla	v1.4s, v0.4s, v2.4s
     450: 4e23cc04     	fmla	v4.4s, v0.4s, v3.4s
     454: ad3f9021     	stp	q1, q4, [x1, #-0x10]
     458: 91008021     	add	x1, x1, #0x20
     45c: 54ffff01     	b.ne	0x43c <bli_sgemm_gen_ref+0x43c>
     460: eb14017f     	cmp	x11, x20
     464: aa0b03e1     	mov	x1, x11
     468: 54fffce0     	b.eq	0x404 <bli_sgemm_gen_ref+0x404>
     46c: 9b015512     	madd	x18, x8, x1, x21
     470: 8b090020     	add	x0, x1, x9
     474: cb010281     	sub	x1, x20, x1
     478: 8b0009a0     	add	x0, x13, x0, lsl #2
     47c: bd400240     	ldr	s0, [x18]
     480: bd4002c1     	ldr	s1, [x22]
     484: f1000421     	subs	x1, x1, #0x1
     488: bc404402     	ldr	s2, [x0], #0x4
     48c: 1f000820     	fmadd	s0, s1, s0, s2
     490: bd000240     	str	s0, [x18]
     494: 8b080252     	add	x18, x18, x8
     498: 54ffff21     	b.ne	0x47c <bli_sgemm_gen_ref+0x47c>
     49c: 17ffffda     	b	0x404 <bli_sgemm_gen_ref+0x404>
     4a0: f100051f     	cmp	x8, #0x1
     4a4: 54000541     	b.ne	0x54c <bli_sgemm_gen_ref+0x54c>
     4a8: d343fe8e     	lsr	x14, x20, #3
     4ac: 910003f0     	mov	x16, sp
     4b0: 927dee8a     	and	x10, x20, #0x7ffffffffffffff8
     4b4: d37ef58b     	lsl	x11, x12, #2
     4b8: d37ef68c     	lsl	x12, x20, #2
     4bc: aa1f03e9     	mov	x9, xzr
     4c0: 9b0e7d0d     	mul	x13, x8, x14
     4c4: d37ef508     	lsl	x8, x8, #2
     4c8: 8b0e160e     	add	x14, x16, x14, lsl #5
     4cc: 910042af     	add	x15, x21, #0x10
     4d0: 91004210     	add	x16, x16, #0x10
     4d4: cb0a0291     	sub	x17, x20, x10
     4d8: 8b0d16ad     	add	x13, x21, x13, lsl #5
     4dc: 14000008     	b	0x4fc <bli_sgemm_gen_ref+0x4fc>
     4e0: 91000529     	add	x9, x9, #0x1
     4e4: 8b0b01ef     	add	x15, x15, x11
     4e8: 8b0c0210     	add	x16, x16, x12
     4ec: eb13013f     	cmp	x9, x19
     4f0: 8b0b01ad     	add	x13, x13, x11
     4f4: 8b0c01ce     	add	x14, x14, x12
     4f8: 540004e0     	b.eq	0x594 <bli_sgemm_gen_ref+0x594>
     4fc: aa1003f2     	mov	x18, x16
     500: aa0f03e0     	mov	x0, x15
     504: aa0a03e1     	mov	x1, x10
     508: ad7f8640     	ldp	q0, q1, [x18, #-0x10]
     50c: f1002021     	subs	x1, x1, #0x8
     510: 91008252     	add	x18, x18, #0x20
     514: ad3f8400     	stp	q0, q1, [x0, #-0x10]
     518: 91008000     	add	x0, x0, #0x20
     51c: 54ffff61     	b.ne	0x508 <bli_sgemm_gen_ref+0x508>
     520: eb0a029f     	cmp	x20, x10
     524: aa0e03f2     	mov	x18, x14
     528: aa0d03e0     	mov	x0, x13
     52c: aa1103e1     	mov	x1, x17
     530: 54fffd80     	b.eq	0x4e0 <bli_sgemm_gen_ref+0x4e0>
     534: bc404640     	ldr	s0, [x18], #0x4
     538: f1000421     	subs	x1, x1, #0x1
     53c: bd000000     	str	s0, [x0]
     540: 8b080000     	add	x0, x0, x8
     544: 54ffff81     	b.ne	0x534 <bli_sgemm_gen_ref+0x534>
     548: 17ffffe6     	b	0x4e0 <bli_sgemm_gen_ref+0x4e0>
     54c: d37ef58a     	lsl	x10, x12, #2
     550: d37ef508     	lsl	x8, x8, #2
     554: d37ef68b     	lsl	x11, x20, #2
     558: aa1f03e9     	mov	x9, xzr
     55c: 910003ec     	mov	x12, sp
     560: aa0c03ed     	mov	x13, x12
     564: aa1503ee     	mov	x14, x21
     568: aa1403ef     	mov	x15, x20
     56c: bc4045a0     	ldr	s0, [x13], #0x4
     570: f10005ef     	subs	x15, x15, #0x1
     574: bd0001c0     	str	s0, [x14]
     578: 8b0801ce     	add	x14, x14, x8
     57c: 54ffff81     	b.ne	0x56c <bli_sgemm_gen_ref+0x56c>
     580: 91000529     	add	x9, x9, #0x1
     584: 8b0a02b5     	add	x21, x21, x10
     588: 8b0b018c     	add	x12, x12, x11
     58c: eb13013f     	cmp	x9, x19
     590: 54fffe81     	b.ne	0x560 <bli_sgemm_gen_ref+0x560>
     594: 911003ff     	add	sp, sp, #0x400
     598: a9454ff4     	ldp	x20, x19, [sp, #0x50]
     59c: a94457f6     	ldp	x22, x21, [sp, #0x40]
     5a0: a9435ff8     	ldp	x24, x23, [sp, #0x30]
     5a4: a94267fa     	ldp	x26, x25, [sp, #0x20]
     5a8: a9416ffc     	ldp	x28, x27, [sp, #0x10]
     5ac: a8c67bfd     	ldp	x29, x30, [sp], #0x60
     5b0: d65f03c0     	ret
