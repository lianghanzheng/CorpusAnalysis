
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_2x2>:
       0: a9bb6ffc     	stp	x28, x27, [sp, #-0x50]!
       4: a90167fa     	stp	x26, x25, [sp, #0x10]
       8: a9025ff8     	stp	x24, x23, [sp, #0x20]
       c: a90357f6     	stp	x22, x21, [sp, #0x30]
      10: a9044ff4     	stp	x20, x19, [sp, #0x40]
      14: 8b40fc08     	add	x8, x0, x0, lsr #63
      18: f100083f     	cmp	x1, #0x2
      1c: 5400170b     	b.lt	0x2fc <sgemm_micro_2x2+0x2fc>
      20: 2f00e401     	movi	d1, #0000000000000000
      24: 91000c4b     	add	x11, x2, #0x3
      28: f100005f     	cmp	x2, #0x0
      2c: 9a82b16c     	csel	x12, x11, x2, lt
      30: 8b41fc2a     	add	x10, x1, x1, lsr #63
      34: 9240044d     	and	x13, x2, #0x3
      38: 9342fd8c     	asr	x12, x12, #2
      3c: 927dec51     	and	x17, x2, #0x7ffffffffffffff8
      40: 9341fd0b     	asr	x11, x8, #1
      44: 9341fd4a     	asr	x10, x10, #1
      48: d37df04e     	lsl	x14, x2, #3
      4c: d37df0cf     	lsl	x15, x6, #3
      50: 1e210801     	fmul	s1, s0, s1
      54: d37be990     	lsl	x16, x12, #5
      58: d37df1b2     	lsl	x18, x13, #3
      5c: d37df227     	lsl	x7, x17, #3
      60: d37ef633     	lsl	x19, x17, #2
      64: aa1f03e9     	mov	x9, xzr
      68: 91008094     	add	x20, x4, #0x20
      6c: 1400000e     	b	0xa4 <sgemm_micro_2x2+0xa4>
      70: bd4002c2     	ldr	s2, [x22]
      74: 1e222822     	fadd	s2, s1, s2
      78: bd0002c2     	str	s2, [x22]
      7c: 1e204022     	fmov	s2, s1
      80: bd4002a3     	ldr	s3, [x21]
      84: 1e232842     	fadd	s2, s2, s3
      88: bd0002a2     	str	s2, [x21]
      8c: 91000529     	add	x9, x9, #0x1
      90: 8b0e0084     	add	x4, x4, x14
      94: 8b0f00a5     	add	x5, x5, x15
      98: eb0a013f     	cmp	x9, x10
      9c: 8b0e0294     	add	x20, x20, x14
      a0: 540012e0     	b.eq	0x2fc <sgemm_micro_2x2+0x2fc>
      a4: 8b0608b5     	add	x21, x5, x6, lsl #2
      a8: f100081f     	cmp	x0, #0x2
      ac: 5400090b     	b.lt	0x1cc <sgemm_micro_2x2+0x1cc>
      b0: aa1f03f8     	mov	x24, xzr
      b4: aa0303f7     	mov	x23, x3
      b8: aa0503f6     	mov	x22, x5
      bc: 14000011     	b	0x100 <sgemm_micro_2x2+0x100>
      c0: 8b1202f7     	add	x23, x23, x18
      c4: 1e220803     	fmul	s3, s0, s2
      c8: 5f829804     	fmul	s4, s0, v2.s[2]
      cc: 91000718     	add	x24, x24, #0x1
      d0: 2d401ac5     	ldp	s5, s6, [x22]
      d4: eb0b031f     	cmp	x24, x11
      d8: 1e252863     	fadd	s3, s3, s5
      dc: 1e262884     	fadd	s4, s4, s6
      e0: 5fa29005     	fmul	s5, s0, v2.s[1]
      e4: 5fa29802     	fmul	s2, s0, v2.s[3]
      e8: 2c8112c3     	stp	s3, s4, [x22], #0x8
      ec: 2d4012a3     	ldp	s3, s4, [x21]
      f0: 1e2328a3     	fadd	s3, s5, s3
      f4: 1e242842     	fadd	s2, s2, s4
      f8: 2c810aa3     	stp	s3, s2, [x21], #0x8
      fc: 540006c0     	b.eq	0x1d4 <sgemm_micro_2x2+0x1d4>
     100: 6f00e402     	movi	v2.2d, #0000000000000000
     104: f100105f     	cmp	x2, #0x4
     108: 5400036b     	b.lt	0x174 <sgemm_micro_2x2+0x174>
     10c: aa0c03fa     	mov	x26, x12
     110: aa0403f9     	mov	x25, x4
     114: aa1703fb     	mov	x27, x23
     118: 6d401b23     	ldp	d3, d6, [x25]
     11c: f100075a     	subs	x26, x26, #0x1
     120: 6d401764     	ldp	d4, d5, [x27]
     124: 6e180463     	mov	v3.d[1], v3.d[0]
     128: 6e1804c6     	mov	v6.d[1], v6.d[0]
     12c: 4e843884     	zip1	v4.4s, v4.4s, v4.4s
     130: 4e8538a5     	zip1	v5.4s, v5.4s, v5.4s
     134: 4e24cc62     	fmla	v2.4s, v3.4s, v4.4s
     138: 4e25ccc2     	fmla	v2.4s, v6.4s, v5.4s
     13c: 6d411764     	ldp	d4, d5, [x27, #0x10]
     140: 6d411b23     	ldp	d3, d6, [x25, #0x10]
     144: 9100837b     	add	x27, x27, #0x20
     148: 91008339     	add	x25, x25, #0x20
     14c: 4e843884     	zip1	v4.4s, v4.4s, v4.4s
     150: 6e180463     	mov	v3.d[1], v3.d[0]
     154: 6e1804c6     	mov	v6.d[1], v6.d[0]
     158: 4e24cc62     	fmla	v2.4s, v3.4s, v4.4s
     15c: 4e8538a3     	zip1	v3.4s, v5.4s, v5.4s
     160: 4e23ccc2     	fmla	v2.4s, v6.4s, v3.4s
     164: 54fffda1     	b.ne	0x118 <sgemm_micro_2x2+0x118>
     168: 8b1002f7     	add	x23, x23, x16
     16c: b500008d     	cbnz	x13, 0x17c <sgemm_micro_2x2+0x17c>
     170: 17ffffd5     	b	0xc4 <sgemm_micro_2x2+0xc4>
     174: aa0403f9     	mov	x25, x4
     178: b4fffa6d     	cbz	x13, 0xc4 <sgemm_micro_2x2+0xc4>
     17c: fd4002e3     	ldr	d3, [x23]
     180: fd400324     	ldr	d4, [x25]
     184: f10005bf     	cmp	x13, #0x1
     188: 4e833863     	zip1	v3.4s, v3.4s, v3.4s
     18c: 6e180484     	mov	v4.d[1], v4.d[0]
     190: 4e23cc82     	fmla	v2.4s, v4.4s, v3.4s
     194: 54fff960     	b.eq	0xc0 <sgemm_micro_2x2+0xc0>
     198: fd4006e3     	ldr	d3, [x23, #0x8]
     19c: fd400724     	ldr	d4, [x25, #0x8]
     1a0: f10009bf     	cmp	x13, #0x2
     1a4: 4e833863     	zip1	v3.4s, v3.4s, v3.4s
     1a8: 6e180484     	mov	v4.d[1], v4.d[0]
     1ac: 4e23cc82     	fmla	v2.4s, v4.4s, v3.4s
     1b0: 54fff880     	b.eq	0xc0 <sgemm_micro_2x2+0xc0>
     1b4: fd400ae3     	ldr	d3, [x23, #0x10]
     1b8: fd400b24     	ldr	d4, [x25, #0x10]
     1bc: 4e833863     	zip1	v3.4s, v3.4s, v3.4s
     1c0: 6e180484     	mov	v4.d[1], v4.d[0]
     1c4: 4e23cc82     	fmla	v2.4s, v4.4s, v3.4s
     1c8: 17ffffbe     	b	0xc0 <sgemm_micro_2x2+0xc0>
     1cc: aa0503f6     	mov	x22, x5
     1d0: aa0303f7     	mov	x23, x3
     1d4: 3607f5c0     	tbz	w0, #0x0, 0x8c <sgemm_micro_2x2+0x8c>
     1d8: f100045f     	cmp	x2, #0x1
     1dc: 54fff4ab     	b.lt	0x70 <sgemm_micro_2x2+0x70>
     1e0: f100205f     	cmp	x2, #0x8
     1e4: 540000e2     	b.hs	0x200 <sgemm_micro_2x2+0x200>
     1e8: aa1f03fa     	mov	x26, xzr
     1ec: 2f00e402     	movi	d2, #0000000000000000
     1f0: 2f00e403     	movi	d3, #0000000000000000
     1f4: aa0403f8     	mov	x24, x4
     1f8: aa1703f9     	mov	x25, x23
     1fc: 14000033     	b	0x2c8 <sgemm_micro_2x2+0x2c8>
     200: 2f00e402     	movi	d2, #0000000000000000
     204: 2f00e403     	movi	d3, #0000000000000000
     208: 8b070098     	add	x24, x4, x7
     20c: 8b1302f9     	add	x25, x23, x19
     210: 910042f7     	add	x23, x23, #0x10
     214: aa1103fa     	mov	x26, x17
     218: aa1403fb     	mov	x27, x20
     21c: d100837c     	sub	x28, x27, #0x20
     220: ad7f9ee6     	ldp	q6, q7, [x23, #-0x10]
     224: 4c408b84     	ld2	{ v4.4s, v5.4s }, [x28]
     228: f100235a     	subs	x26, x26, #0x8
     22c: 910082f7     	add	x23, x23, #0x20
     230: 6e24dcd0     	fmul	v16.4s, v6.4s, v4.4s
     234: 6e25dcc4     	fmul	v4.4s, v6.4s, v5.4s
     238: 5e0c0605     	mov	s5, v16.s[1]
     23c: 5e0c0486     	mov	s6, v4.s[1]
     240: 1e242842     	fadd	s2, s2, s4
     244: 1e302863     	fadd	s3, s3, s16
     248: 5e140611     	mov	s17, v16.s[2]
     24c: 5e140492     	mov	s18, v4.s[2]
     250: 5e1c0610     	mov	s16, v16.s[3]
     254: 5e1c0484     	mov	s4, v4.s[3]
     258: 1e262842     	fadd	s2, s2, s6
     25c: 1e252863     	fadd	s3, s3, s5
     260: 4c408b65     	ld2	{ v5.4s, v6.4s }, [x27]
     264: 9101037b     	add	x27, x27, #0x40
     268: 1e322842     	fadd	s2, s2, s18
     26c: 1e312863     	fadd	s3, s3, s17
     270: 6e25dcf1     	fmul	v17.4s, v7.4s, v5.4s
     274: 6e26dce5     	fmul	v5.4s, v7.4s, v6.4s
     278: 1e242842     	fadd	s2, s2, s4
     27c: 1e302863     	fadd	s3, s3, s16
     280: 5e0c0624     	mov	s4, v17.s[1]
     284: 5e0c04a6     	mov	s6, v5.s[1]
     288: 5e140627     	mov	s7, v17.s[2]
     28c: 1e252842     	fadd	s2, s2, s5
     290: 5e1404b0     	mov	s16, v5.s[2]
     294: 5e1c04a5     	mov	s5, v5.s[3]
     298: 1e312863     	fadd	s3, s3, s17
     29c: 1e262842     	fadd	s2, s2, s6
     2a0: 1e242863     	fadd	s3, s3, s4
     2a4: 5e1c0624     	mov	s4, v17.s[3]
     2a8: 1e302842     	fadd	s2, s2, s16
     2ac: 1e272863     	fadd	s3, s3, s7
     2b0: 1e252842     	fadd	s2, s2, s5
     2b4: 1e242863     	fadd	s3, s3, s4
     2b8: 54fffb21     	b.ne	0x21c <sgemm_micro_2x2+0x21c>
     2bc: eb02023f     	cmp	x17, x2
     2c0: aa1103fa     	mov	x26, x17
     2c4: 54000100     	b.eq	0x2e4 <sgemm_micro_2x2+0x2e4>
     2c8: cb1a0057     	sub	x23, x2, x26
     2cc: 2cc11b05     	ldp	s5, s6, [x24], #0x8
     2d0: bc404724     	ldr	s4, [x25], #0x4
     2d4: f10006f7     	subs	x23, x23, #0x1
     2d8: 1f050c83     	fmadd	s3, s4, s5, s3
     2dc: 1f060882     	fmadd	s2, s4, s6, s2
     2e0: 54ffff61     	b.ne	0x2cc <sgemm_micro_2x2+0x2cc>
     2e4: 1e200863     	fmul	s3, s3, s0
     2e8: bd4002c4     	ldr	s4, [x22]
     2ec: 1e200842     	fmul	s2, s2, s0
     2f0: 1e242863     	fadd	s3, s3, s4
     2f4: bd0002c3     	str	s3, [x22]
     2f8: 17ffff62     	b	0x80 <sgemm_micro_2x2+0x80>
     2fc: 36001be1     	tbz	w1, #0x0, 0x678 <sgemm_micro_2x2+0x678>
     300: 2f00e401     	movi	d1, #0000000000000000
     304: f100081f     	cmp	x0, #0x2
     308: 1e210801     	fmul	s1, s0, s1
     30c: 54000acb     	b.lt	0x464 <sgemm_micro_2x2+0x464>
     310: 9341fd08     	asr	x8, x8, #1
     314: f100005f     	cmp	x2, #0x0
     318: 54000bad     	b.le	0x48c <sgemm_micro_2x2+0x48c>
     31c: 927dec4a     	and	x10, x2, #0x7ffffffffffffff8
     320: d37df04b     	lsl	x11, x2, #3
     324: aa1f03e9     	mov	x9, xzr
     328: 8b0a088c     	add	x12, x4, x10, lsl #2
     32c: d37df14d     	lsl	x13, x10, #3
     330: 9100806e     	add	x14, x3, #0x20
     334: 9100408f     	add	x15, x4, #0x10
     338: 1400000a     	b	0x360 <sgemm_micro_2x2+0x360>
     33c: 0f809042     	fmul	v2.2s, v2.2s, v0.s[0]
     340: fd4000a3     	ldr	d3, [x5]
     344: 91000529     	add	x9, x9, #0x1
     348: 8b0b0063     	add	x3, x3, x11
     34c: eb08013f     	cmp	x9, x8
     350: 8b0b01ce     	add	x14, x14, x11
     354: 0e23d442     	fadd	v2.2s, v2.2s, v3.2s
     358: fc0084a2     	str	d2, [x5], #0x8
     35c: 54000d80     	b.eq	0x50c <sgemm_micro_2x2+0x50c>
     360: f100205f     	cmp	x2, #0x8
     364: 540000c2     	b.hs	0x37c <sgemm_micro_2x2+0x37c>
     368: aa1f03f2     	mov	x18, xzr
     36c: 2f00e402     	movi	d2, #0000000000000000
     370: aa0403f1     	mov	x17, x4
     374: aa0303f0     	mov	x16, x3
     378: 14000034     	b	0x448 <sgemm_micro_2x2+0x448>
     37c: 2f00e403     	movi	d3, #0000000000000000
     380: 2f00e402     	movi	d2, #0000000000000000
     384: 8b0d0070     	add	x16, x3, x13
     388: aa0a03f1     	mov	x17, x10
     38c: aa0f03f2     	mov	x18, x15
     390: aa0e03e1     	mov	x1, x14
     394: d1008026     	sub	x6, x1, #0x20
     398: ad7f9e46     	ldp	q6, q7, [x18, #-0x10]
     39c: 4c4088c4     	ld2	{ v4.4s, v5.4s }, [x6]
     3a0: f1002231     	subs	x17, x17, #0x8
     3a4: 91008252     	add	x18, x18, #0x20
     3a8: 6e26dc90     	fmul	v16.4s, v4.4s, v6.4s
     3ac: 6e26dca4     	fmul	v4.4s, v5.4s, v6.4s
     3b0: 5e0c0605     	mov	s5, v16.s[1]
     3b4: 5e0c0486     	mov	s6, v4.s[1]
     3b8: 1e242863     	fadd	s3, s3, s4
     3bc: 1e302842     	fadd	s2, s2, s16
     3c0: 5e140611     	mov	s17, v16.s[2]
     3c4: 5e140492     	mov	s18, v4.s[2]
     3c8: 5e1c0610     	mov	s16, v16.s[3]
     3cc: 5e1c0484     	mov	s4, v4.s[3]
     3d0: 1e262863     	fadd	s3, s3, s6
     3d4: 1e252842     	fadd	s2, s2, s5
     3d8: 4c408825     	ld2	{ v5.4s, v6.4s }, [x1]
     3dc: 91010021     	add	x1, x1, #0x40
     3e0: 1e322863     	fadd	s3, s3, s18
     3e4: 1e312842     	fadd	s2, s2, s17
     3e8: 6e27dcb1     	fmul	v17.4s, v5.4s, v7.4s
     3ec: 6e27dcc5     	fmul	v5.4s, v6.4s, v7.4s
     3f0: 1e242863     	fadd	s3, s3, s4
     3f4: 1e302842     	fadd	s2, s2, s16
     3f8: 5e0c0624     	mov	s4, v17.s[1]
     3fc: 5e0c04a6     	mov	s6, v5.s[1]
     400: 5e140627     	mov	s7, v17.s[2]
     404: 1e252863     	fadd	s3, s3, s5
     408: 5e1404b0     	mov	s16, v5.s[2]
     40c: 5e1c04a5     	mov	s5, v5.s[3]
     410: 1e312842     	fadd	s2, s2, s17
     414: 1e262863     	fadd	s3, s3, s6
     418: 1e242842     	fadd	s2, s2, s4
     41c: 5e1c0624     	mov	s4, v17.s[3]
     420: 1e302863     	fadd	s3, s3, s16
     424: 1e272842     	fadd	s2, s2, s7
     428: 1e252863     	fadd	s3, s3, s5
     42c: 1e242842     	fadd	s2, s2, s4
     430: 54fffb21     	b.ne	0x394 <sgemm_micro_2x2+0x394>
     434: 6e0c0462     	mov	v2.s[1], v3.s[0]
     438: eb02015f     	cmp	x10, x2
     43c: aa0c03f1     	mov	x17, x12
     440: aa0a03f2     	mov	x18, x10
     444: 54fff7c0     	b.eq	0x33c <sgemm_micro_2x2+0x33c>
     448: cb120052     	sub	x18, x2, x18
     44c: bc404623     	ldr	s3, [x17], #0x4
     450: f1000652     	subs	x18, x18, #0x1
     454: fc408604     	ldr	d4, [x16], #0x8
     458: 0f831082     	fmla	v2.2s, v4.2s, v3.s[0]
     45c: 54ffff81     	b.ne	0x44c <sgemm_micro_2x2+0x44c>
     460: 17ffffb7     	b	0x33c <sgemm_micro_2x2+0x33c>
     464: 360010a0     	tbz	w0, #0x0, 0x678 <sgemm_micro_2x2+0x678>
     468: f100045f     	cmp	x2, #0x1
     46c: 5400100b     	b.lt	0x66c <sgemm_micro_2x2+0x66c>
     470: f1001c5f     	cmp	x2, #0x7
     474: 54000608     	b.hi	0x534 <sgemm_micro_2x2+0x534>
     478: 2f00e401     	movi	d1, #0000000000000000
     47c: aa1f03ea     	mov	x10, xzr
     480: aa0403e8     	mov	x8, x4
     484: aa0303e9     	mov	x9, x3
     488: 1400004b     	b	0x5b4 <sgemm_micro_2x2+0x5b4>
     48c: f1001d1f     	cmp	x8, #0x7
     490: 54000088     	b.hi	0x4a0 <sgemm_micro_2x2+0x4a0>
     494: aa1f03e9     	mov	x9, xzr
     498: aa0503ea     	mov	x10, x5
     49c: 14000014     	b	0x4ec <sgemm_micro_2x2+0x4ec>
     4a0: 927de909     	and	x9, x8, #0x3ffffffffffffff8
     4a4: 4e040422     	dup	v2.4s, v1.s[0]
     4a8: 910080ab     	add	x11, x5, #0x20
     4ac: 8b090caa     	add	x10, x5, x9, lsl #3
     4b0: aa0903ec     	mov	x12, x9
     4b4: ad7f1163     	ldp	q3, q4, [x11, #-0x20]
     4b8: f100218c     	subs	x12, x12, #0x8
     4bc: ad401965     	ldp	q5, q6, [x11]
     4c0: 4e23d443     	fadd	v3.4s, v2.4s, v3.4s
     4c4: 4e24d444     	fadd	v4.4s, v2.4s, v4.4s
     4c8: 4e25d445     	fadd	v5.4s, v2.4s, v5.4s
     4cc: 4e26d446     	fadd	v6.4s, v2.4s, v6.4s
     4d0: ad3f1163     	stp	q3, q4, [x11, #-0x20]
     4d4: ac821965     	stp	q5, q6, [x11], #0x40
     4d8: 54fffee1     	b.ne	0x4b4 <sgemm_micro_2x2+0x4b4>
     4dc: eb09011f     	cmp	x8, x9
     4e0: 54000061     	b.ne	0x4ec <sgemm_micro_2x2+0x4ec>
     4e4: aa0a03e5     	mov	x5, x10
     4e8: 14000009     	b	0x50c <sgemm_micro_2x2+0x50c>
     4ec: 0e040422     	dup	v2.2s, v1.s[0]
     4f0: cb090108     	sub	x8, x8, x9
     4f4: aa0a03e5     	mov	x5, x10
     4f8: fd4000a3     	ldr	d3, [x5]
     4fc: f1000508     	subs	x8, x8, #0x1
     500: 0e23d443     	fadd	v3.2s, v2.2s, v3.2s
     504: fc0084a3     	str	d3, [x5], #0x8
     508: 54ffff81     	b.ne	0x4f8 <sgemm_micro_2x2+0x4f8>
     50c: 36000b60     	tbz	w0, #0x0, 0x678 <sgemm_micro_2x2+0x678>
     510: f100045f     	cmp	x2, #0x1
     514: 54000acb     	b.lt	0x66c <sgemm_micro_2x2+0x66c>
     518: f1001c5f     	cmp	x2, #0x7
     51c: 540005a8     	b.hi	0x5d0 <sgemm_micro_2x2+0x5d0>
     520: 2f00e401     	movi	d1, #0000000000000000
     524: aa1f03ea     	mov	x10, xzr
     528: aa0403e8     	mov	x8, x4
     52c: aa0303e9     	mov	x9, x3
     530: 14000048     	b	0x650 <sgemm_micro_2x2+0x650>
     534: 927dec4a     	and	x10, x2, #0x7ffffffffffffff8
     538: 2f00e401     	movi	d1, #0000000000000000
     53c: 9100406b     	add	x11, x3, #0x10
     540: d37ef549     	lsl	x9, x10, #2
     544: 9100408c     	add	x12, x4, #0x10
     548: aa0a03ed     	mov	x13, x10
     54c: 8b090088     	add	x8, x4, x9
     550: 8b090069     	add	x9, x3, x9
     554: ad7f9582     	ldp	q2, q5, [x12, #-0x10]
     558: f10021ad     	subs	x13, x13, #0x8
     55c: ad7f9163     	ldp	q3, q4, [x11, #-0x10]
     560: 9100816b     	add	x11, x11, #0x20
     564: 9100818c     	add	x12, x12, #0x20
     568: 6e22dc62     	fmul	v2.4s, v3.4s, v2.4s
     56c: 5e0c0443     	mov	s3, v2.s[1]
     570: 1e222821     	fadd	s1, s1, s2
     574: 5e140446     	mov	s6, v2.s[2]
     578: 5e1c0442     	mov	s2, v2.s[3]
     57c: 1e232821     	fadd	s1, s1, s3
     580: 6e25dc83     	fmul	v3.4s, v4.4s, v5.4s
     584: 1e262821     	fadd	s1, s1, s6
     588: 5e140464     	mov	s4, v3.s[2]
     58c: 1e222821     	fadd	s1, s1, s2
     590: 5e0c0462     	mov	s2, v3.s[1]
     594: 1e232821     	fadd	s1, s1, s3
     598: 1e222821     	fadd	s1, s1, s2
     59c: 5e1c0462     	mov	s2, v3.s[3]
     5a0: 1e242821     	fadd	s1, s1, s4
     5a4: 1e222821     	fadd	s1, s1, s2
     5a8: 54fffd61     	b.ne	0x554 <sgemm_micro_2x2+0x554>
     5ac: eb02015f     	cmp	x10, x2
     5b0: 540005c0     	b.eq	0x668 <sgemm_micro_2x2+0x668>
     5b4: cb0a004a     	sub	x10, x2, x10
     5b8: bc404522     	ldr	s2, [x9], #0x4
     5bc: f100054a     	subs	x10, x10, #0x1
     5c0: bc404503     	ldr	s3, [x8], #0x4
     5c4: 1f030441     	fmadd	s1, s2, s3, s1
     5c8: 54ffff81     	b.ne	0x5b8 <sgemm_micro_2x2+0x5b8>
     5cc: 14000027     	b	0x668 <sgemm_micro_2x2+0x668>
     5d0: 927dec4a     	and	x10, x2, #0x7ffffffffffffff8
     5d4: 2f00e401     	movi	d1, #0000000000000000
     5d8: 9100406b     	add	x11, x3, #0x10
     5dc: d37ef549     	lsl	x9, x10, #2
     5e0: 9100408c     	add	x12, x4, #0x10
     5e4: aa0a03ed     	mov	x13, x10
     5e8: 8b090088     	add	x8, x4, x9
     5ec: 8b090069     	add	x9, x3, x9
     5f0: ad7f9582     	ldp	q2, q5, [x12, #-0x10]
     5f4: f10021ad     	subs	x13, x13, #0x8
     5f8: ad7f9163     	ldp	q3, q4, [x11, #-0x10]
     5fc: 9100816b     	add	x11, x11, #0x20
     600: 9100818c     	add	x12, x12, #0x20
     604: 6e22dc62     	fmul	v2.4s, v3.4s, v2.4s
     608: 5e0c0443     	mov	s3, v2.s[1]
     60c: 1e222821     	fadd	s1, s1, s2
     610: 5e140446     	mov	s6, v2.s[2]
     614: 5e1c0442     	mov	s2, v2.s[3]
     618: 1e232821     	fadd	s1, s1, s3
     61c: 6e25dc83     	fmul	v3.4s, v4.4s, v5.4s
     620: 1e262821     	fadd	s1, s1, s6
     624: 5e140464     	mov	s4, v3.s[2]
     628: 1e222821     	fadd	s1, s1, s2
     62c: 5e0c0462     	mov	s2, v3.s[1]
     630: 1e232821     	fadd	s1, s1, s3
     634: 1e222821     	fadd	s1, s1, s2
     638: 5e1c0462     	mov	s2, v3.s[3]
     63c: 1e242821     	fadd	s1, s1, s4
     640: 1e222821     	fadd	s1, s1, s2
     644: 54fffd61     	b.ne	0x5f0 <sgemm_micro_2x2+0x5f0>
     648: eb02015f     	cmp	x10, x2
     64c: 540000e0     	b.eq	0x668 <sgemm_micro_2x2+0x668>
     650: cb0a004a     	sub	x10, x2, x10
     654: bc404522     	ldr	s2, [x9], #0x4
     658: f100054a     	subs	x10, x10, #0x1
     65c: bc404503     	ldr	s3, [x8], #0x4
     660: 1f030441     	fmadd	s1, s2, s3, s1
     664: 54ffff81     	b.ne	0x654 <sgemm_micro_2x2+0x654>
     668: 1e200821     	fmul	s1, s1, s0
     66c: bd4000a0     	ldr	s0, [x5]
     670: 1e202820     	fadd	s0, s1, s0
     674: bd0000a0     	str	s0, [x5]
     678: a9444ff4     	ldp	x20, x19, [sp, #0x40]
     67c: 2a1f03e0     	mov	w0, wzr
     680: a94357f6     	ldp	x22, x21, [sp, #0x30]
     684: a9425ff8     	ldp	x24, x23, [sp, #0x20]
     688: a94167fa     	ldp	x26, x25, [sp, #0x10]
     68c: a8c56ffc     	ldp	x28, x27, [sp], #0x50
     690: d65f03c0     	ret
