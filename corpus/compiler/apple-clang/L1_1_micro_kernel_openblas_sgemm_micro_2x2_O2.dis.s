
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_2x2>:
       0: a9bb6ffc     	stp	x28, x27, [sp, #-0x50]!
       4: a90167fa     	stp	x26, x25, [sp, #0x10]
       8: a9025ff8     	stp	x24, x23, [sp, #0x20]
       c: a90357f6     	stp	x22, x21, [sp, #0x30]
      10: a9044ff4     	stp	x20, x19, [sp, #0x40]
      14: 8b40fc09     	add	x9, x0, x0, lsr #63
      18: d37df048     	lsl	x8, x2, #3
      1c: f100083f     	cmp	x1, #0x2
      20: 5400166b     	b.lt	0x2ec <sgemm_micro_2x2+0x2ec>
      24: 91000c4b     	add	x11, x2, #0x3
      28: f100005f     	cmp	x2, #0x0
      2c: 8b41fc30     	add	x16, x1, x1, lsr #63
      30: 9a82b16b     	csel	x11, x11, x2, lt
      34: 9240044d     	and	x13, x2, #0x3
      38: 927dec4f     	and	x15, x2, #0x7ffffffffffffff8
      3c: 9342fd6b     	asr	x11, x11, #2
      40: 9341fd2c     	asr	x12, x9, #1
      44: d37df0ce     	lsl	x14, x6, #3
      48: 9341fe10     	asr	x16, x16, #1
      4c: d37df1b2     	lsl	x18, x13, #3
      50: d37df1e7     	lsl	x7, x15, #3
      54: d37be971     	lsl	x17, x11, #5
      58: d37ef5f3     	lsl	x19, x15, #2
      5c: aa1f03ea     	mov	x10, xzr
      60: 91008094     	add	x20, x4, #0x20
      64: 14000011     	b	0xa8 <sgemm_micro_2x2+0xa8>
      68: 2f00e402     	movi	d2, #0000000000000000
      6c: 2f00e401     	movi	d1, #0000000000000000
      70: 1e200842     	fmul	s2, s2, s0
      74: bd4002c3     	ldr	s3, [x22]
      78: 1e200821     	fmul	s1, s1, s0
      7c: 1e232842     	fadd	s2, s2, s3
      80: bd0002c2     	str	s2, [x22]
      84: bd4002a2     	ldr	s2, [x21]
      88: 1e222821     	fadd	s1, s1, s2
      8c: bd0002a1     	str	s1, [x21]
      90: 9100054a     	add	x10, x10, #0x1
      94: 8b080084     	add	x4, x4, x8
      98: 8b0e00a5     	add	x5, x5, x14
      9c: eb10015f     	cmp	x10, x16
      a0: 8b080294     	add	x20, x20, x8
      a4: 54001240     	b.eq	0x2ec <sgemm_micro_2x2+0x2ec>
      a8: 8b0608b5     	add	x21, x5, x6, lsl #2
      ac: f100081f     	cmp	x0, #0x2
      b0: 5400090b     	b.lt	0x1d0 <sgemm_micro_2x2+0x1d0>
      b4: aa1f03f8     	mov	x24, xzr
      b8: aa0303f7     	mov	x23, x3
      bc: aa0503f6     	mov	x22, x5
      c0: 14000011     	b	0x104 <sgemm_micro_2x2+0x104>
      c4: 8b1202f7     	add	x23, x23, x18
      c8: 1e210802     	fmul	s2, s0, s1
      cc: 5f819803     	fmul	s3, s0, v1.s[2]
      d0: 91000718     	add	x24, x24, #0x1
      d4: 2d4016c4     	ldp	s4, s5, [x22]
      d8: eb0c031f     	cmp	x24, x12
      dc: 1e242842     	fadd	s2, s2, s4
      e0: 1e252863     	fadd	s3, s3, s5
      e4: 5fa19004     	fmul	s4, s0, v1.s[1]
      e8: 5fa19801     	fmul	s1, s0, v1.s[3]
      ec: 2c810ec2     	stp	s2, s3, [x22], #0x8
      f0: 2d400ea2     	ldp	s2, s3, [x21]
      f4: 1e222882     	fadd	s2, s4, s2
      f8: 1e232821     	fadd	s1, s1, s3
      fc: 2c8106a2     	stp	s2, s1, [x21], #0x8
     100: 540006c0     	b.eq	0x1d8 <sgemm_micro_2x2+0x1d8>
     104: 6f00e401     	movi	v1.2d, #0000000000000000
     108: f100105f     	cmp	x2, #0x4
     10c: 5400036b     	b.lt	0x178 <sgemm_micro_2x2+0x178>
     110: aa0b03fa     	mov	x26, x11
     114: aa0403f9     	mov	x25, x4
     118: aa1703fb     	mov	x27, x23
     11c: 6d401722     	ldp	d2, d5, [x25]
     120: f100075a     	subs	x26, x26, #0x1
     124: 6d401363     	ldp	d3, d4, [x27]
     128: 6e180442     	mov	v2.d[1], v2.d[0]
     12c: 6e1804a5     	mov	v5.d[1], v5.d[0]
     130: 4e833863     	zip1	v3.4s, v3.4s, v3.4s
     134: 4e843884     	zip1	v4.4s, v4.4s, v4.4s
     138: 4e23cc41     	fmla	v1.4s, v2.4s, v3.4s
     13c: 4e24cca1     	fmla	v1.4s, v5.4s, v4.4s
     140: 6d411363     	ldp	d3, d4, [x27, #0x10]
     144: 6d411722     	ldp	d2, d5, [x25, #0x10]
     148: 9100837b     	add	x27, x27, #0x20
     14c: 91008339     	add	x25, x25, #0x20
     150: 4e833863     	zip1	v3.4s, v3.4s, v3.4s
     154: 6e180442     	mov	v2.d[1], v2.d[0]
     158: 6e1804a5     	mov	v5.d[1], v5.d[0]
     15c: 4e23cc41     	fmla	v1.4s, v2.4s, v3.4s
     160: 4e843882     	zip1	v2.4s, v4.4s, v4.4s
     164: 4e22cca1     	fmla	v1.4s, v5.4s, v2.4s
     168: 54fffda1     	b.ne	0x11c <sgemm_micro_2x2+0x11c>
     16c: 8b1102f7     	add	x23, x23, x17
     170: b500008d     	cbnz	x13, 0x180 <sgemm_micro_2x2+0x180>
     174: 17ffffd5     	b	0xc8 <sgemm_micro_2x2+0xc8>
     178: aa0403f9     	mov	x25, x4
     17c: b4fffa6d     	cbz	x13, 0xc8 <sgemm_micro_2x2+0xc8>
     180: fd4002e2     	ldr	d2, [x23]
     184: fd400323     	ldr	d3, [x25]
     188: f10005bf     	cmp	x13, #0x1
     18c: 4e823842     	zip1	v2.4s, v2.4s, v2.4s
     190: 6e180463     	mov	v3.d[1], v3.d[0]
     194: 4e22cc61     	fmla	v1.4s, v3.4s, v2.4s
     198: 54fff960     	b.eq	0xc4 <sgemm_micro_2x2+0xc4>
     19c: fd4006e2     	ldr	d2, [x23, #0x8]
     1a0: fd400723     	ldr	d3, [x25, #0x8]
     1a4: f10009bf     	cmp	x13, #0x2
     1a8: 4e823842     	zip1	v2.4s, v2.4s, v2.4s
     1ac: 6e180463     	mov	v3.d[1], v3.d[0]
     1b0: 4e22cc61     	fmla	v1.4s, v3.4s, v2.4s
     1b4: 54fff880     	b.eq	0xc4 <sgemm_micro_2x2+0xc4>
     1b8: fd400ae2     	ldr	d2, [x23, #0x10]
     1bc: fd400b23     	ldr	d3, [x25, #0x10]
     1c0: 4e823842     	zip1	v2.4s, v2.4s, v2.4s
     1c4: 6e180463     	mov	v3.d[1], v3.d[0]
     1c8: 4e22cc61     	fmla	v1.4s, v3.4s, v2.4s
     1cc: 17ffffbe     	b	0xc4 <sgemm_micro_2x2+0xc4>
     1d0: aa0503f6     	mov	x22, x5
     1d4: aa0303f7     	mov	x23, x3
     1d8: 3607f5c0     	tbz	w0, #0x0, 0x90 <sgemm_micro_2x2+0x90>
     1dc: f100045f     	cmp	x2, #0x1
     1e0: 54fff44b     	b.lt	0x68 <sgemm_micro_2x2+0x68>
     1e4: f100205f     	cmp	x2, #0x8
     1e8: 540000e2     	b.hs	0x204 <sgemm_micro_2x2+0x204>
     1ec: aa1f03fa     	mov	x26, xzr
     1f0: 2f00e401     	movi	d1, #0000000000000000
     1f4: 2f00e402     	movi	d2, #0000000000000000
     1f8: aa0403f8     	mov	x24, x4
     1fc: aa1703f9     	mov	x25, x23
     200: 14000033     	b	0x2cc <sgemm_micro_2x2+0x2cc>
     204: 2f00e401     	movi	d1, #0000000000000000
     208: 2f00e402     	movi	d2, #0000000000000000
     20c: 8b070098     	add	x24, x4, x7
     210: 8b1302f9     	add	x25, x23, x19
     214: 910042f7     	add	x23, x23, #0x10
     218: aa0f03fa     	mov	x26, x15
     21c: aa1403fb     	mov	x27, x20
     220: d100837c     	sub	x28, x27, #0x20
     224: ad7f9ae5     	ldp	q5, q6, [x23, #-0x10]
     228: 4c408b83     	ld2	{ v3.4s, v4.4s }, [x28]
     22c: f100235a     	subs	x26, x26, #0x8
     230: 910082f7     	add	x23, x23, #0x20
     234: 6e23dca7     	fmul	v7.4s, v5.4s, v3.4s
     238: 6e24dca3     	fmul	v3.4s, v5.4s, v4.4s
     23c: 5e0c04e4     	mov	s4, v7.s[1]
     240: 5e0c0465     	mov	s5, v3.s[1]
     244: 1e232821     	fadd	s1, s1, s3
     248: 1e272842     	fadd	s2, s2, s7
     24c: 5e1404f0     	mov	s16, v7.s[2]
     250: 5e140471     	mov	s17, v3.s[2]
     254: 5e1c04e7     	mov	s7, v7.s[3]
     258: 5e1c0463     	mov	s3, v3.s[3]
     25c: 1e252821     	fadd	s1, s1, s5
     260: 1e242842     	fadd	s2, s2, s4
     264: 4c408b64     	ld2	{ v4.4s, v5.4s }, [x27]
     268: 9101037b     	add	x27, x27, #0x40
     26c: 1e312821     	fadd	s1, s1, s17
     270: 1e302842     	fadd	s2, s2, s16
     274: 6e24dcd0     	fmul	v16.4s, v6.4s, v4.4s
     278: 6e25dcc4     	fmul	v4.4s, v6.4s, v5.4s
     27c: 1e232821     	fadd	s1, s1, s3
     280: 1e272842     	fadd	s2, s2, s7
     284: 5e0c0603     	mov	s3, v16.s[1]
     288: 5e0c0485     	mov	s5, v4.s[1]
     28c: 5e140606     	mov	s6, v16.s[2]
     290: 1e242821     	fadd	s1, s1, s4
     294: 5e140487     	mov	s7, v4.s[2]
     298: 5e1c0484     	mov	s4, v4.s[3]
     29c: 1e302842     	fadd	s2, s2, s16
     2a0: 1e252821     	fadd	s1, s1, s5
     2a4: 1e232842     	fadd	s2, s2, s3
     2a8: 5e1c0603     	mov	s3, v16.s[3]
     2ac: 1e272821     	fadd	s1, s1, s7
     2b0: 1e262842     	fadd	s2, s2, s6
     2b4: 1e242821     	fadd	s1, s1, s4
     2b8: 1e232842     	fadd	s2, s2, s3
     2bc: 54fffb21     	b.ne	0x220 <sgemm_micro_2x2+0x220>
     2c0: eb0201ff     	cmp	x15, x2
     2c4: aa0f03fa     	mov	x26, x15
     2c8: 54ffed40     	b.eq	0x70 <sgemm_micro_2x2+0x70>
     2cc: cb1a0057     	sub	x23, x2, x26
     2d0: 2cc11704     	ldp	s4, s5, [x24], #0x8
     2d4: bc404723     	ldr	s3, [x25], #0x4
     2d8: f10006f7     	subs	x23, x23, #0x1
     2dc: 1f040862     	fmadd	s2, s3, s4, s2
     2e0: 1f050461     	fmadd	s1, s3, s5, s1
     2e4: 54ffff61     	b.ne	0x2d0 <sgemm_micro_2x2+0x2d0>
     2e8: 17ffff62     	b	0x70 <sgemm_micro_2x2+0x70>
     2ec: 36001181     	tbz	w1, #0x0, 0x51c <sgemm_micro_2x2+0x51c>
     2f0: f100081f     	cmp	x0, #0x2
     2f4: 54000a8b     	b.lt	0x444 <sgemm_micro_2x2+0x444>
     2f8: 927dec4b     	and	x11, x2, #0x7ffffffffffffff8
     2fc: 9341fd29     	asr	x9, x9, #1
     300: aa1f03ea     	mov	x10, xzr
     304: 8b0b088c     	add	x12, x4, x11, lsl #2
     308: d37df16d     	lsl	x13, x11, #3
     30c: 9100408e     	add	x14, x4, #0x10
     310: 14000009     	b	0x334 <sgemm_micro_2x2+0x334>
     314: 2f00e401     	movi	d1, #0000000000000000
     318: 0f809021     	fmul	v1.2s, v1.2s, v0.s[0]
     31c: fd4000a2     	ldr	d2, [x5]
     320: 9100054a     	add	x10, x10, #0x1
     324: eb09015f     	cmp	x10, x9
     328: 0e22d421     	fadd	v1.2s, v1.2s, v2.2s
     32c: fc0084a1     	str	d1, [x5], #0x8
     330: 540008a0     	b.eq	0x444 <sgemm_micro_2x2+0x444>
     334: f100045f     	cmp	x2, #0x1
     338: 54fffeeb     	b.lt	0x314 <sgemm_micro_2x2+0x314>
     33c: f100205f     	cmp	x2, #0x8
     340: 540000c2     	b.hs	0x358 <sgemm_micro_2x2+0x358>
     344: aa1f03f1     	mov	x17, xzr
     348: 2f00e401     	movi	d1, #0000000000000000
     34c: aa0403f0     	mov	x16, x4
     350: aa0303ef     	mov	x15, x3
     354: 14000034     	b	0x424 <sgemm_micro_2x2+0x424>
     358: 2f00e402     	movi	d2, #0000000000000000
     35c: 2f00e401     	movi	d1, #0000000000000000
     360: 8b0d006f     	add	x15, x3, x13
     364: 91008070     	add	x16, x3, #0x20
     368: aa0b03f1     	mov	x17, x11
     36c: aa0e03f2     	mov	x18, x14
     370: d1008201     	sub	x1, x16, #0x20
     374: ad7f9a45     	ldp	q5, q6, [x18, #-0x10]
     378: 4c408823     	ld2	{ v3.4s, v4.4s }, [x1]
     37c: f1002231     	subs	x17, x17, #0x8
     380: 91008252     	add	x18, x18, #0x20
     384: 6e25dc67     	fmul	v7.4s, v3.4s, v5.4s
     388: 6e25dc83     	fmul	v3.4s, v4.4s, v5.4s
     38c: 5e0c04e4     	mov	s4, v7.s[1]
     390: 5e0c0465     	mov	s5, v3.s[1]
     394: 1e232842     	fadd	s2, s2, s3
     398: 1e272821     	fadd	s1, s1, s7
     39c: 5e1404f0     	mov	s16, v7.s[2]
     3a0: 5e140471     	mov	s17, v3.s[2]
     3a4: 5e1c04e7     	mov	s7, v7.s[3]
     3a8: 5e1c0463     	mov	s3, v3.s[3]
     3ac: 1e252842     	fadd	s2, s2, s5
     3b0: 1e242821     	fadd	s1, s1, s4
     3b4: 4c408a04     	ld2	{ v4.4s, v5.4s }, [x16]
     3b8: 91010210     	add	x16, x16, #0x40
     3bc: 1e312842     	fadd	s2, s2, s17
     3c0: 1e302821     	fadd	s1, s1, s16
     3c4: 6e26dc90     	fmul	v16.4s, v4.4s, v6.4s
     3c8: 6e26dca4     	fmul	v4.4s, v5.4s, v6.4s
     3cc: 1e232842     	fadd	s2, s2, s3
     3d0: 1e272821     	fadd	s1, s1, s7
     3d4: 5e0c0603     	mov	s3, v16.s[1]
     3d8: 5e0c0485     	mov	s5, v4.s[1]
     3dc: 5e140606     	mov	s6, v16.s[2]
     3e0: 1e242842     	fadd	s2, s2, s4
     3e4: 5e140487     	mov	s7, v4.s[2]
     3e8: 5e1c0484     	mov	s4, v4.s[3]
     3ec: 1e302821     	fadd	s1, s1, s16
     3f0: 1e252842     	fadd	s2, s2, s5
     3f4: 1e232821     	fadd	s1, s1, s3
     3f8: 5e1c0603     	mov	s3, v16.s[3]
     3fc: 1e272842     	fadd	s2, s2, s7
     400: 1e262821     	fadd	s1, s1, s6
     404: 1e242842     	fadd	s2, s2, s4
     408: 1e232821     	fadd	s1, s1, s3
     40c: 54fffb21     	b.ne	0x370 <sgemm_micro_2x2+0x370>
     410: 6e0c0441     	mov	v1.s[1], v2.s[0]
     414: eb02017f     	cmp	x11, x2
     418: aa0c03f0     	mov	x16, x12
     41c: aa0b03f1     	mov	x17, x11
     420: 540000e0     	b.eq	0x43c <sgemm_micro_2x2+0x43c>
     424: cb110051     	sub	x17, x2, x17
     428: bc404602     	ldr	s2, [x16], #0x4
     42c: f1000631     	subs	x17, x17, #0x1
     430: fc4085e3     	ldr	d3, [x15], #0x8
     434: 0f821061     	fmla	v1.2s, v3.2s, v2.s[0]
     438: 54ffff81     	b.ne	0x428 <sgemm_micro_2x2+0x428>
     43c: 8b080063     	add	x3, x3, x8
     440: 17ffffb6     	b	0x318 <sgemm_micro_2x2+0x318>
     444: 360006c0     	tbz	w0, #0x0, 0x51c <sgemm_micro_2x2+0x51c>
     448: f100045f     	cmp	x2, #0x1
     44c: 5400010b     	b.lt	0x46c <sgemm_micro_2x2+0x46c>
     450: f100205f     	cmp	x2, #0x8
     454: 54000102     	b.hs	0x474 <sgemm_micro_2x2+0x474>
     458: aa1f03ea     	mov	x10, xzr
     45c: 2f00e401     	movi	d1, #0000000000000000
     460: aa0403e8     	mov	x8, x4
     464: aa0303e9     	mov	x9, x3
     468: 14000023     	b	0x4f4 <sgemm_micro_2x2+0x4f4>
     46c: 2f00e401     	movi	d1, #0000000000000000
     470: 14000027     	b	0x50c <sgemm_micro_2x2+0x50c>
     474: 927dec4a     	and	x10, x2, #0x7ffffffffffffff8
     478: 2f00e401     	movi	d1, #0000000000000000
     47c: 9100406b     	add	x11, x3, #0x10
     480: d37ef549     	lsl	x9, x10, #2
     484: 9100408c     	add	x12, x4, #0x10
     488: aa0a03ed     	mov	x13, x10
     48c: 8b090088     	add	x8, x4, x9
     490: 8b090069     	add	x9, x3, x9
     494: ad7f9582     	ldp	q2, q5, [x12, #-0x10]
     498: f10021ad     	subs	x13, x13, #0x8
     49c: ad7f9163     	ldp	q3, q4, [x11, #-0x10]
     4a0: 9100816b     	add	x11, x11, #0x20
     4a4: 9100818c     	add	x12, x12, #0x20
     4a8: 6e22dc62     	fmul	v2.4s, v3.4s, v2.4s
     4ac: 5e0c0443     	mov	s3, v2.s[1]
     4b0: 1e222821     	fadd	s1, s1, s2
     4b4: 5e140446     	mov	s6, v2.s[2]
     4b8: 5e1c0442     	mov	s2, v2.s[3]
     4bc: 1e232821     	fadd	s1, s1, s3
     4c0: 6e25dc83     	fmul	v3.4s, v4.4s, v5.4s
     4c4: 1e262821     	fadd	s1, s1, s6
     4c8: 5e140464     	mov	s4, v3.s[2]
     4cc: 1e222821     	fadd	s1, s1, s2
     4d0: 5e0c0462     	mov	s2, v3.s[1]
     4d4: 1e232821     	fadd	s1, s1, s3
     4d8: 1e222821     	fadd	s1, s1, s2
     4dc: 5e1c0462     	mov	s2, v3.s[3]
     4e0: 1e242821     	fadd	s1, s1, s4
     4e4: 1e222821     	fadd	s1, s1, s2
     4e8: 54fffd61     	b.ne	0x494 <sgemm_micro_2x2+0x494>
     4ec: eb02015f     	cmp	x10, x2
     4f0: 540000e0     	b.eq	0x50c <sgemm_micro_2x2+0x50c>
     4f4: cb0a004a     	sub	x10, x2, x10
     4f8: bc404522     	ldr	s2, [x9], #0x4
     4fc: f100054a     	subs	x10, x10, #0x1
     500: bc404503     	ldr	s3, [x8], #0x4
     504: 1f030441     	fmadd	s1, s2, s3, s1
     508: 54ffff81     	b.ne	0x4f8 <sgemm_micro_2x2+0x4f8>
     50c: 1e200820     	fmul	s0, s1, s0
     510: bd4000a1     	ldr	s1, [x5]
     514: 1e212800     	fadd	s0, s0, s1
     518: bd0000a0     	str	s0, [x5]
     51c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
     520: 2a1f03e0     	mov	w0, wzr
     524: a94357f6     	ldp	x22, x21, [sp, #0x30]
     528: a9425ff8     	ldp	x24, x23, [sp, #0x20]
     52c: a94167fa     	ldp	x26, x25, [sp, #0x10]
     530: a8c56ffc     	ldp	x28, x27, [sp], #0x50
     534: d65f03c0     	ret
