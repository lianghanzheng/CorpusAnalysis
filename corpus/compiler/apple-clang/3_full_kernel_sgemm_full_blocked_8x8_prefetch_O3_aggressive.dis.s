
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_prefetch>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400508b     	b.lt	0xa14 <sgemm_full_blocked_8x8_prefetch+0xa14>
       8: 7100043f     	cmp	w1, #0x1
       c: 5400504b     	b.lt	0xa14 <sgemm_full_blocked_8x8_prefetch+0xa14>
      10: 6db73bef     	stp	d15, d14, [sp, #-0x90]!
      14: 6d0133ed     	stp	d13, d12, [sp, #0x10]
      18: 6d022beb     	stp	d11, d10, [sp, #0x20]
      1c: 6d0323e9     	stp	d9, d8, [sp, #0x30]
      20: f90023fd     	str	x29, [sp, #0x40]
      24: a90567fa     	stp	x26, x25, [sp, #0x50]
      28: a9065ff8     	stp	x24, x23, [sp, #0x60]
      2c: a90757f6     	stp	x22, x21, [sp, #0x70]
      30: a9084ff4     	stp	x20, x19, [sp, #0x80]
      34: d10e43ff     	sub	sp, sp, #0x390
      38: 2a0203ea     	mov	w10, w2
      3c: 2a0103eb     	mov	w11, w1
      40: d37e7c2c     	ubfiz	x12, x1, #2, #32
      44: d342794f     	ubfx	x15, x10, #2, #29
      48: 937e7c4d     	sbfiz	x13, x2, #2, #32
      4c: 531d704e     	lsl	w14, w2, #3
      50: 2a1f03e8     	mov	w8, wzr
      54: 2a1f03e9     	mov	w9, wzr
      58: d1001d70     	sub	x16, x11, #0x7
      5c: d379e1ef     	lsl	x15, x15, #7
      60: 927e7151     	and	x17, x10, #0x7ffffffc
      64: 91004072     	add	x18, x3, #0x10
      68: 14000005     	b	0x7c <sgemm_full_blocked_8x8_prefetch+0x7c>
      6c: 11002129     	add	w9, w9, #0x8
      70: 0b0e0108     	add	w8, w8, w14
      74: 6b00013f     	cmp	w9, w0
      78: 54004baa     	b.ge	0x9ec <sgemm_full_blocked_8x8_prefetch+0x9ec>
      7c: 4b090006     	sub	w6, w0, w9
      80: 710020df     	cmp	w6, #0x8
      84: 54ffff4b     	b.lt	0x6c <sgemm_full_blocked_8x8_prefetch+0x6c>
      88: 93407d27     	sxtw	x7, w9
      8c: 1b017d33     	mul	w19, w9, w1
      90: 937e7d15     	sbfiz	x21, x8, #2, #32
      94: aa1f03e6     	mov	x6, xzr
      98: aa0403f6     	mov	x22, x4
      9c: 9b070da7     	madd	x7, x13, x7, x3
      a0: 8b150074     	add	x20, x3, x21
      a4: 8b150255     	add	x21, x18, x21
      a8: 8b33c8b3     	add	x19, x5, w19, sxtw #2
      ac: 1400001e     	b	0x124 <sgemm_full_blocked_8x8_prefetch+0x124>
      b0: 6f00e405     	movi	v5.2d, #0000000000000000
      b4: 6f00e418     	movi	v24.2d, #0000000000000000
      b8: 6f00e41c     	movi	v28.2d, #0000000000000000
      bc: 6f00e41f     	movi	v31.2d, #0000000000000000
      c0: 6f00e406     	movi	v6.2d, #0000000000000000
      c4: 6f00e404     	movi	v4.2d, #0000000000000000
      c8: 6f00e402     	movi	v2.2d, #0000000000000000
      cc: 6f00e410     	movi	v16.2d, #0000000000000000
      d0: 6f00e407     	movi	v7.2d, #0000000000000000
      d4: 6f00e403     	movi	v3.2d, #0000000000000000
      d8: 6f00e412     	movi	v18.2d, #0000000000000000
      dc: 6f00e411     	movi	v17.2d, #0000000000000000
      e0: 6f00e401     	movi	v1.2d, #0000000000000000
      e4: 6f00e414     	movi	v20.2d, #0000000000000000
      e8: 6f00e413     	movi	v19.2d, #0000000000000000
      ec: 6f00e400     	movi	v0.2d, #0000000000000000
      f0: 8b060a77     	add	x23, x19, x6, lsl #2
      f4: ad0062e5     	stp	q5, q24, [x23]
      f8: ad017efc     	stp	q28, q31, [x23, #0x20]
      fc: ad0212e6     	stp	q6, q4, [x23, #0x40]
     100: ad0342e2     	stp	q2, q16, [x23, #0x60]
     104: ad040ee7     	stp	q7, q3, [x23, #0x80]
     108: ad0546f2     	stp	q18, q17, [x23, #0xa0]
     10c: ad0652e1     	stp	q1, q20, [x23, #0xc0]
     110: ad0702f3     	stp	q19, q0, [x23, #0xe0]
     114: 910020c6     	add	x6, x6, #0x8
     118: 910082d6     	add	x22, x22, #0x20
     11c: eb0b00df     	cmp	x6, x11
     120: 54fffa62     	b.hs	0x6c <sgemm_full_blocked_8x8_prefetch+0x6c>
     124: eb1000df     	cmp	x6, x16
     128: 54ffff6a     	b.ge	0x114 <sgemm_full_blocked_8x8_prefetch+0x114>
     12c: 7100045f     	cmp	w2, #0x1
     130: aa0a03f7     	mov	x23, x10
     134: aa0703f8     	mov	x24, x7
     138: aa1603f9     	mov	x25, x22
     13c: 54fffbab     	b.lt	0xb0 <sgemm_full_blocked_8x8_prefetch+0xb0>
     140: f9800300     	prfm	pldl1keep, [x24]
     144: f10006f7     	subs	x23, x23, #0x1
     148: f9800320     	prfm	pldl1keep, [x25]
     14c: 8b0c0339     	add	x25, x25, x12
     150: 8b0d0318     	add	x24, x24, x13
     154: 54ffff61     	b.ne	0x140 <sgemm_full_blocked_8x8_prefetch+0x140>
     158: 7100105f     	cmp	w2, #0x4
     15c: 54000262     	b.hs	0x1a8 <sgemm_full_blocked_8x8_prefetch+0x1a8>
     160: 6f00e405     	movi	v5.2d, #0000000000000000
     164: 6f00e418     	movi	v24.2d, #0000000000000000
     168: aa1f03f7     	mov	x23, xzr
     16c: 6f00e41c     	movi	v28.2d, #0000000000000000
     170: 6f00e41f     	movi	v31.2d, #0000000000000000
     174: 6f00e406     	movi	v6.2d, #0000000000000000
     178: 6f00e404     	movi	v4.2d, #0000000000000000
     17c: 6f00e402     	movi	v2.2d, #0000000000000000
     180: 6f00e410     	movi	v16.2d, #0000000000000000
     184: 6f00e407     	movi	v7.2d, #0000000000000000
     188: 6f00e403     	movi	v3.2d, #0000000000000000
     18c: 6f00e412     	movi	v18.2d, #0000000000000000
     190: 6f00e411     	movi	v17.2d, #0000000000000000
     194: 6f00e401     	movi	v1.2d, #0000000000000000
     198: 6f00e414     	movi	v20.2d, #0000000000000000
     19c: 6f00e413     	movi	v19.2d, #0000000000000000
     1a0: 6f00e400     	movi	v0.2d, #0000000000000000
     1a4: 140001f3     	b	0x970 <sgemm_full_blocked_8x8_prefetch+0x970>
     1a8: 6f00e400     	movi	v0.2d, #0000000000000000
     1ac: 6f00e41f     	movi	v31.2d, #0000000000000000
     1b0: aa1f03f7     	mov	x23, xzr
     1b4: 6f00e40c     	movi	v12.2d, #0000000000000000
     1b8: 6f00e408     	movi	v8.2d, #0000000000000000
     1bc: 6f00e409     	movi	v9.2d, #0000000000000000
     1c0: 6f00e41c     	movi	v28.2d, #0000000000000000
     1c4: 6f00e418     	movi	v24.2d, #0000000000000000
     1c8: 6f00e40a     	movi	v10.2d, #0000000000000000
     1cc: 6f00e401     	movi	v1.2d, #0000000000000000
     1d0: 6f00e412     	movi	v18.2d, #0000000000000000
     1d4: 6f00e415     	movi	v21.2d, #0000000000000000
     1d8: ad0603e0     	stp	q0, q0, [sp, #0xc0]
     1dc: 6f00e41b     	movi	v27.2d, #0000000000000000
     1e0: 6f00e413     	movi	v19.2d, #0000000000000000
     1e4: ad0703e0     	stp	q0, q0, [sp, #0xe0]
     1e8: 6f00e414     	movi	v20.2d, #0000000000000000
     1ec: 6f00e416     	movi	v22.2d, #0000000000000000
     1f0: ad0803e0     	stp	q0, q0, [sp, #0x100]
     1f4: 6f00e40b     	movi	v11.2d, #0000000000000000
     1f8: 6f00e417     	movi	v23.2d, #0000000000000000
     1fc: ad1707e1     	stp	q1, q1, [sp, #0x2e0]
     200: 6f00e41a     	movi	v26.2d, #0000000000000000
     204: 6f00e41e     	movi	v30.2d, #0000000000000000
     208: ad1a87e1     	stp	q1, q1, [sp, #0x350]
     20c: 6f00e40e     	movi	v14.2d, #0000000000000000
     210: 6f00e40d     	movi	v13.2d, #0000000000000000
     214: 3d80b7e1     	str	q1, [sp, #0x2d0]
     218: ad0903e0     	stp	q0, q0, [sp, #0x120]
     21c: ad0b83e0     	stp	q0, q0, [sp, #0x170]
     220: ad0d03e0     	stp	q0, q0, [sp, #0x1a0]
     224: ad0e03e0     	stp	q0, q0, [sp, #0x1c0]
     228: ad0f87e1     	stp	q1, q1, [sp, #0x1f0]
     22c: ad1107e1     	stp	q1, q1, [sp, #0x220]
     230: ad1207e1     	stp	q1, q1, [sp, #0x240]
     234: ad1307e1     	stp	q1, q1, [sp, #0x260]
     238: ad1407e1     	stp	q1, q1, [sp, #0x280]
     23c: ad1587e1     	stp	q1, q1, [sp, #0x2b0]
     240: ad1887e1     	stp	q1, q1, [sp, #0x310]
     244: ad1987e1     	stp	q1, q1, [sp, #0x330]
     248: 3d80c3e1     	str	q1, [sp, #0x300]
     24c: 3d807be1     	str	q1, [sp, #0x1e0]
     250: 3d8067e0     	str	q0, [sp, #0x190]
     254: ad0a83e0     	stp	q0, q0, [sp, #0x150]
     258: ad1b87e1     	stp	q1, q1, [sp, #0x370]
     25c: 3d80abe1     	str	q1, [sp, #0x2a0]
     260: 3d8087e1     	str	q1, [sp, #0x210]
     264: 3d8053e0     	str	q0, [sp, #0x140]
     268: 8b1702d9     	add	x25, x22, x23
     26c: 8b170298     	add	x24, x20, x23
     270: ad002bfe     	stp	q30, q10, [sp]
     274: ad431b27     	ldp	q7, q6, [x25, #0x60]
     278: 3dc01b10     	ldr	q16, [x24, #0x60]
     27c: 3dc0130a     	ldr	q10, [x24, #0x40]
     280: ad016ffa     	stp	q26, q27, [sp, #0x20]
     284: 4ea91d20     	mov	v0.16b, v9.16b
     288: ad022fed     	stp	q13, q11, [sp, #0x40]
     28c: ad407739     	ldp	q25, q29, [x25]
     290: ad034bf5     	stp	q21, q18, [sp, #0x60]
     294: 4e903943     	zip1	v3.4s, v10.4s, v16.4s
     298: 4eac1d8d     	mov	v13.16b, v12.16b
     29c: ad045bf7     	stp	q23, q22, [sp, #0x80]
     2a0: ad416b37     	ldp	q23, q26, [x25, #0x20]
     2a4: ad054ff4     	stp	q20, q19, [sp, #0xa0]
     2a8: 4ebc1f8c     	mov	v12.16b, v28.16b
     2ac: 4eb81f1c     	mov	v28.16b, v24.16b
     2b0: ad424f24     	ldp	q4, q19, [x25, #0x40]
     2b4: 4ebf1ff8     	mov	v24.16b, v31.16b
     2b8: 3dc00b16     	ldr	q22, [x24, #0x20]
     2bc: 3dc00314     	ldr	q20, [x24]
     2c0: 4e973b22     	zip1	v2.4s, v25.4s, v23.4s
     2c4: 6e03415f     	ext	v31.16b, v10.16b, v3.16b, #0x8
     2c8: 4e976b21     	trn2	v1.4s, v25.4s, v23.4s
     2cc: 4ea81d0b     	mov	v11.16b, v8.16b
     2d0: 4e87389b     	zip1	v27.4s, v4.4s, v7.4s
     2d4: 4e963a95     	zip1	v21.4s, v20.4s, v22.4s
     2d8: 4e966a91     	trn2	v17.4s, v20.4s, v22.4s
     2dc: 4e863a68     	zip1	v8.4s, v19.4s, v6.4s
     2e0: 4e975b3e     	uzp2	v30.4s, v25.4s, v23.4s
     2e4: 4e977b2f     	zip2	v15.4s, v25.4s, v23.4s
     2e8: 4e877897     	zip2	v23.4s, v4.4s, v7.4s
     2ec: 4eaa1d52     	mov	v18.16b, v10.16b
     2f0: 4e867a65     	zip2	v5.4s, v19.4s, v6.4s
     2f4: 910202f7     	add	x23, x23, #0x80
     2f8: 6e1b4089     	ext	v9.16b, v4.16b, v27.16b, #0x8
     2fc: 6e1847f5     	mov	v21.d[1], v31.d[1]
     300: 6e184761     	mov	v1.d[1], v27.d[1]
     304: 6e184471     	mov	v17.d[1], v3.d[1]
     308: 4e9a3ba3     	zip1	v3.4s, v29.4s, v26.4s
     30c: 6e08427f     	ext	v31.16b, v19.16b, v8.16b, #0x8
     310: 6e1c44e4     	mov	v4.s[3], v7.s[2]
     314: 4e9a6ba7     	trn2	v7.4s, v29.4s, v26.4s
     318: 4e995bd9     	uzp2	v25.4s, v30.4s, v25.4s
     31c: 4e9a5bbe     	uzp2	v30.4s, v29.4s, v26.4s
     320: 6e1c44d3     	mov	v19.s[3], v6.s[2]
     324: 4e9a7ba6     	zip2	v6.4s, v29.4s, v26.4s
     328: 6e184522     	mov	v2.d[1], v9.d[1]
     32c: 4ea01c09     	mov	v9.16b, v0.16b
     330: 3dc037e0     	ldr	q0, [sp, #0xd0]
     334: 6e1847e3     	mov	v3.d[1], v31.d[1]
     338: 4e90795a     	zip2	v26.4s, v10.4s, v16.4s
     33c: 6e1c4612     	mov	v18.s[3], v16.s[2]
     340: 6e184507     	mov	v7.d[1], v8.d[1]
     344: 4e965a9b     	uzp2	v27.4s, v20.4s, v22.4s
     348: 6e18448f     	mov	v15.d[1], v4.d[1]
     34c: 4e9d5bd0     	uzp2	v16.4s, v30.4s, v29.4s
     350: 3dc01f04     	ldr	q4, [x24, #0x70]
     354: 6e184666     	mov	v6.d[1], v19.d[1]
     358: 4e35cc40     	fmla	v0.4s, v2.4s, v21.4s
     35c: 3dc01713     	ldr	q19, [x24, #0x50]
     360: 6e1846f9     	mov	v25.d[1], v23.d[1]
     364: 4eb81f1f     	mov	v31.16b, v24.16b
     368: 4eab1d68     	mov	v8.16b, v11.16b
     36c: 3dc00f17     	ldr	q23, [x24, #0x30]
     370: ad402bfe     	ldp	q30, q10, [sp]
     374: 4ebc1f98     	mov	v24.16b, v28.16b
     378: 6e1844b0     	mov	v16.d[1], v5.d[1]
     37c: 4e967a85     	zip2	v5.4s, v20.4s, v22.4s
     380: 4e945b76     	uzp2	v22.4s, v27.4s, v20.4s
     384: 3d8037e0     	str	q0, [sp, #0xd0]
     388: 3dc033e0     	ldr	q0, [sp, #0xc0]
     38c: 4e843a7b     	zip1	v27.4s, v19.4s, v4.4s
     390: 3dc00714     	ldr	q20, [x24, #0x10]
     394: 4e35cdff     	fmla	v31.4s, v15.4s, v21.4s
     398: 4e35cf2d     	fmla	v13.4s, v25.4s, v21.4s
     39c: 4e35cc20     	fmla	v0.4s, v1.4s, v21.4s
     3a0: 4e35ccc8     	fmla	v8.4s, v6.4s, v21.4s
     3a4: 4eac1d9c     	mov	v28.16b, v12.16b
     3a8: 6e184645     	mov	v5.d[1], v18.d[1]
     3ac: 6e184756     	mov	v22.d[1], v26.d[1]
     3b0: 3dc087fa     	ldr	q26, [sp, #0x210]
     3b4: 6e1b4272     	ext	v18.16b, v19.16b, v27.16b, #0x8
     3b8: 4e31cde9     	fmla	v9.4s, v15.4s, v17.4s
     3bc: 4e31ccf8     	fmla	v24.4s, v7.4s, v17.4s
     3c0: 4e31cc7c     	fmla	v28.4s, v3.4s, v17.4s
     3c4: 4e31ccca     	fmla	v10.4s, v6.4s, v17.4s
     3c8: 4ead1dac     	mov	v12.16b, v13.16b
     3cc: 3d8033e0     	str	q0, [sp, #0xc0]
     3d0: 3dc03be0     	ldr	q0, [sp, #0xe0]
     3d4: 3dc04bfd     	ldr	q29, [sp, #0x120]
     3d8: 4e25cdfa     	fmla	v26.4s, v15.4s, v5.4s
     3dc: ad422fed     	ldp	q13, q11, [sp, #0x40]
     3e0: 4e35cc60     	fmla	v0.4s, v3.4s, v21.4s
     3e4: eb1701ff     	cmp	x15, x23
     3e8: 3d8087fa     	str	q26, [sp, #0x210]
     3ec: 3dc0abfa     	ldr	q26, [sp, #0x2a0]
     3f0: 3d803be0     	str	q0, [sp, #0xe0]
     3f4: 3dc03fe0     	ldr	q0, [sp, #0xf0]
     3f8: 4e25cf3a     	fmla	v26.4s, v25.4s, v5.4s
     3fc: 4e35cce0     	fmla	v0.4s, v7.4s, v21.4s
     400: 3d80abfa     	str	q26, [sp, #0x2a0]
     404: 3d803fe0     	str	q0, [sp, #0xf0]
     408: 3dc077e0     	ldr	q0, [sp, #0x1d0]
     40c: 4e35ce00     	fmla	v0.4s, v16.4s, v21.4s
     410: 4e973a95     	zip1	v21.4s, v20.4s, v23.4s
     414: 6e184655     	mov	v21.d[1], v18.d[1]
     418: 3dc08bf2     	ldr	q18, [sp, #0x220]
     41c: 3d8077e0     	str	q0, [sp, #0x1d0]
     420: 3dc043e0     	ldr	q0, [sp, #0x100]
     424: 4e25ccd2     	fmla	v18.4s, v6.4s, v5.4s
     428: 4e31cc40     	fmla	v0.4s, v2.4s, v17.4s
     42c: 4e35cc2d     	fmla	v13.4s, v1.4s, v21.4s
     430: 4e35cc6e     	fmla	v14.4s, v3.4s, v21.4s
     434: 4e35ccfd     	fmla	v29.4s, v7.4s, v21.4s
     438: 3d808bf2     	str	q18, [sp, #0x220]
     43c: 3dc0aff2     	ldr	q18, [sp, #0x2b0]
     440: 3d8043e0     	str	q0, [sp, #0x100]
     444: 3dc047e0     	ldr	q0, [sp, #0x110]
     448: 4e25ce12     	fmla	v18.4s, v16.4s, v5.4s
     44c: 4e31cc20     	fmla	v0.4s, v1.4s, v17.4s
     450: ad08f7e0     	stp	q0, q29, [sp, #0x110]
     454: 3d80aff2     	str	q18, [sp, #0x2b0]
     458: 3dc08ff2     	ldr	q18, [sp, #0x230]
     45c: 3dc073e0     	ldr	q0, [sp, #0x1c0]
     460: 4e36cdf2     	fmla	v18.4s, v15.4s, v22.4s
     464: 4e31cf20     	fmla	v0.4s, v25.4s, v17.4s
     468: 3d808ff2     	str	q18, [sp, #0x230]
     46c: 3dc0b3f2     	ldr	q18, [sp, #0x2c0]
     470: 3d8073e0     	str	q0, [sp, #0x1c0]
     474: 3dc06fe0     	ldr	q0, [sp, #0x1b0]
     478: 4e36cf32     	fmla	v18.4s, v25.4s, v22.4s
     47c: 4e31ce00     	fmla	v0.4s, v16.4s, v17.4s
     480: 4e976a91     	trn2	v17.4s, v20.4s, v23.4s
     484: 3d80b3f2     	str	q18, [sp, #0x2c0]
     488: 3dc07bf2     	ldr	q18, [sp, #0x1e0]
     48c: 3d806fe0     	str	q0, [sp, #0x1b0]
     490: 3dc04fe0     	ldr	q0, [sp, #0x130]
     494: 6e184771     	mov	v17.d[1], v27.d[1]
     498: 4e36cc72     	fmla	v18.4s, v3.4s, v22.4s
     49c: ad416ffa     	ldp	q26, q27, [sp, #0x20]
     4a0: 4e25cc40     	fmla	v0.4s, v2.4s, v5.4s
     4a4: 4e31cc3a     	fmla	v26.4s, v1.4s, v17.4s
     4a8: 4e31cc5e     	fmla	v30.4s, v2.4s, v17.4s
     4ac: 3d807bf2     	str	q18, [sp, #0x1e0]
     4b0: 3dc07ff2     	ldr	q18, [sp, #0x1f0]
     4b4: 3d804fe0     	str	q0, [sp, #0x130]
     4b8: 3dc053e0     	ldr	q0, [sp, #0x140]
     4bc: 4e36ccf2     	fmla	v18.4s, v7.4s, v22.4s
     4c0: 4e25cc20     	fmla	v0.4s, v1.4s, v5.4s
     4c4: 3d807ff2     	str	q18, [sp, #0x1f0]
     4c8: 3dc093f2     	ldr	q18, [sp, #0x240]
     4cc: 3d8053e0     	str	q0, [sp, #0x140]
     4d0: 3dc057e0     	ldr	q0, [sp, #0x150]
     4d4: 4e36ccd2     	fmla	v18.4s, v6.4s, v22.4s
     4d8: 4e25cc60     	fmla	v0.4s, v3.4s, v5.4s
     4dc: 3d8093f2     	str	q18, [sp, #0x240]
     4e0: 3dc0c3f2     	ldr	q18, [sp, #0x300]
     4e4: 3d8057e0     	str	q0, [sp, #0x150]
     4e8: 3dc05be0     	ldr	q0, [sp, #0x160]
     4ec: 4e36ce12     	fmla	v18.4s, v16.4s, v22.4s
     4f0: 4e25cce0     	fmla	v0.4s, v7.4s, v5.4s
     4f4: 4eb31e65     	mov	v5.16b, v19.16b
     4f8: 6e1c4485     	mov	v5.s[3], v4.s[2]
     4fc: 3d80c3f2     	str	q18, [sp, #0x300]
     500: 4e977a92     	zip2	v18.4s, v20.4s, v23.4s
     504: 4e847a64     	zip2	v4.4s, v19.4s, v4.4s
     508: 3d805be0     	str	q0, [sp, #0x160]
     50c: 3dc063e0     	ldr	q0, [sp, #0x180]
     510: 4e36cc40     	fmla	v0.4s, v2.4s, v22.4s
     514: 6e1844b2     	mov	v18.d[1], v5.d[1]
     518: ad534fe5     	ldp	q5, q19, [sp, #0x260]
     51c: 4e35ccc5     	fmla	v5.4s, v6.4s, v21.4s
     520: 3d8063e0     	str	q0, [sp, #0x180]
     524: 3dc067e0     	ldr	q0, [sp, #0x190]
     528: 4e31cdf3     	fmla	v19.4s, v15.4s, v17.4s
     52c: 4e32cc2b     	fmla	v11.4s, v1.4s, v18.4s
     530: 4e36cc20     	fmla	v0.4s, v1.4s, v22.4s
     534: 4e975a96     	uzp2	v22.4s, v20.4s, v23.4s
     538: 3dc083f7     	ldr	q23, [sp, #0x200]
     53c: ad134fe5     	stp	q5, q19, [sp, #0x260]
     540: ad594fe5     	ldp	q5, q19, [sp, #0x320]
     544: 4e35cc57     	fmla	v23.4s, v2.4s, v21.4s
     548: 4e35ce05     	fmla	v5.4s, v16.4s, v21.4s
     54c: 3d8067e0     	str	q0, [sp, #0x190]
     550: 3dc05fe0     	ldr	q0, [sp, #0x170]
     554: 4e31cf33     	fmla	v19.4s, v25.4s, v17.4s
     558: 3d8083f7     	str	q23, [sp, #0x200]
     55c: 3dc097f7     	ldr	q23, [sp, #0x250]
     560: 4e31cce0     	fmla	v0.4s, v7.4s, v17.4s
     564: ad194fe5     	stp	q5, q19, [sp, #0x320]
     568: 4e945ac5     	uzp2	v5.4s, v22.4s, v20.4s
     56c: 4e35cdf7     	fmla	v23.4s, v15.4s, v21.4s
     570: 3dc0a3f3     	ldr	q19, [sp, #0x280]
     574: 3d805fe0     	str	q0, [sp, #0x170]
     578: 3dc06be0     	ldr	q0, [sp, #0x1a0]
     57c: 4e31ccd3     	fmla	v19.4s, v6.4s, v17.4s
     580: 6e184485     	mov	v5.d[1], v4.d[1]
     584: 3dc0a7e4     	ldr	q4, [sp, #0x290]
     588: 3d8097f7     	str	q23, [sp, #0x250]
     58c: 3dc0c7f7     	ldr	q23, [sp, #0x310]
     590: 4e32cc40     	fmla	v0.4s, v2.4s, v18.4s
     594: 4e32cde4     	fmla	v4.4s, v15.4s, v18.4s
     598: ad1413f3     	stp	q19, q4, [sp, #0x280]
     59c: ad5a13f3     	ldp	q19, q4, [sp, #0x340]
     5a0: 4e35cf37     	fmla	v23.4s, v25.4s, v21.4s
     5a4: 4e25cc3b     	fmla	v27.4s, v1.4s, v5.4s
     5a8: 3dc0bbe1     	ldr	q1, [sp, #0x2e0]
     5ac: 3dc01bf5     	ldr	q21, [sp, #0x60]
     5b0: 4e31ce13     	fmla	v19.4s, v16.4s, v17.4s
     5b4: 3d806be0     	str	q0, [sp, #0x1a0]
     5b8: 4e25cde1     	fmla	v1.4s, v15.4s, v5.4s
     5bc: 3d80c7f7     	str	q23, [sp, #0x310]
     5c0: ad445bf7     	ldp	q23, q22, [sp, #0x80]
     5c4: 4e32cf24     	fmla	v4.4s, v25.4s, v18.4s
     5c8: 4e25cc75     	fmla	v21.4s, v3.4s, v5.4s
     5cc: ad1a13f3     	stp	q19, q4, [sp, #0x340]
     5d0: ad454ff4     	ldp	q20, q19, [sp, #0xa0]
     5d4: 3d80bbe1     	str	q1, [sp, #0x2e0]
     5d8: 3dc0dfe1     	ldr	q1, [sp, #0x370]
     5dc: 4e32cc76     	fmla	v22.4s, v3.4s, v18.4s
     5e0: 4e31cc77     	fmla	v23.4s, v3.4s, v17.4s
     5e4: 3dc0b7e4     	ldr	q4, [sp, #0x2d0]
     5e8: 4e25cf21     	fmla	v1.4s, v25.4s, v5.4s
     5ec: 4e32ccf4     	fmla	v20.4s, v7.4s, v18.4s
     5f0: 4e25cc53     	fmla	v19.4s, v2.4s, v5.4s
     5f4: 4e32ccc4     	fmla	v4.4s, v6.4s, v18.4s
     5f8: 3d80b7e4     	str	q4, [sp, #0x2d0]
     5fc: 3dc0dbe4     	ldr	q4, [sp, #0x360]
     600: 4e32ce04     	fmla	v4.4s, v16.4s, v18.4s
     604: 3dc01ff2     	ldr	q18, [sp, #0x70]
     608: 4e25ccf2     	fmla	v18.4s, v7.4s, v5.4s
     60c: ad1b07e4     	stp	q4, q1, [sp, #0x360]
     610: 3dc0bfe1     	ldr	q1, [sp, #0x2f0]
     614: 4e25ccc1     	fmla	v1.4s, v6.4s, v5.4s
     618: 3d80bfe1     	str	q1, [sp, #0x2f0]
     61c: 3dc0e3e1     	ldr	q1, [sp, #0x380]
     620: 4e25ce01     	fmla	v1.4s, v16.4s, v5.4s
     624: 3d80e3e1     	str	q1, [sp, #0x380]
     628: 54ffe201     	b.ne	0x268 <sgemm_full_blocked_8x8_prefetch+0x268>
     62c: ad460be0     	ldp	q0, q2, [sp, #0xc0]
     630: 6e3cd790     	faddp	v16.4s, v28.4s, v28.4s
     634: 6e38d711     	faddp	v17.4s, v24.4s, v24.4s
     638: ad4813e5     	ldp	q5, q4, [sp, #0x100]
     63c: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     640: 6e29d529     	faddp	v9.4s, v9.4s, v9.4s
     644: 6e2ad54a     	faddp	v10.4s, v10.4s, v10.4s
     648: 6e22d441     	faddp	v1.4s, v2.4s, v2.4s
     64c: 6e20d402     	faddp	v2.4s, v0.4s, v0.4s
     650: 6e33d673     	faddp	v19.4s, v19.4s, v19.4s
     654: ad470fe0     	ldp	q0, q3, [sp, #0xe0]
     658: 6e25d4a6     	faddp	v6.4s, v5.4s, v5.4s
     65c: 6e24d487     	faddp	v7.4s, v4.4s, v4.4s
     660: 6e34d694     	faddp	v20.4s, v20.4s, v20.4s
     664: eb0a023f     	cmp	x17, x10
     668: aa1103f7     	mov	x23, x17
     66c: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     670: 7e30d825     	faddp	s5, v1.2s
     674: 7e30d844     	faddp	s4, v2.2s
     678: 7e30da21     	faddp	s1, v17.2s
     67c: 6e23d463     	faddp	v3.4s, v3.4s, v3.4s
     680: 7e30d8dc     	faddp	s28, v6.2s
     684: 7e30d8e2     	faddp	s2, v7.2s
     688: ad4e1be7     	ldp	q7, q6, [sp, #0x1c0]
     68c: 7e30da73     	faddp	s19, v19.2s
     690: 7e30d818     	faddp	s24, v0.2s
     694: 6e3fd7e0     	faddp	v0.4s, v31.4s, v31.4s
     698: 7e30da1f     	faddp	s31, v16.2s
     69c: 6e0c0485     	mov	v5.s[1], v4.s[0]
     6a0: 7e30d863     	faddp	s3, v3.2s
     6a4: 3dc06ff0     	ldr	q16, [sp, #0x1b0]
     6a8: 6e0c045c     	mov	v28.s[1], v2.s[0]
     6ac: 7e30d902     	faddp	s2, v8.2s
     6b0: 6e26d4c6     	faddp	v6.4s, v6.4s, v6.4s
     6b4: 6e30d610     	faddp	v16.4s, v16.4s, v16.4s
     6b8: 7e30d944     	faddp	s4, v10.2s
     6bc: 6e27d4e7     	faddp	v7.4s, v7.4s, v7.4s
     6c0: 6e0c043f     	mov	v31.s[1], v1.s[0]
     6c4: 7e30d800     	faddp	s0, v0.2s
     6c8: 6e2cd581     	faddp	v1.4s, v12.4s, v12.4s
     6cc: 6e0c0478     	mov	v24.s[1], v3.s[0]
     6d0: 7e30d923     	faddp	s3, v9.2s
     6d4: 6e140405     	mov	v5.s[2], v0.s[0]
     6d8: 7e30d820     	faddp	s0, v1.2s
     6dc: 7e30d8c1     	faddp	s1, v6.2s
     6e0: 6e140458     	mov	v24.s[2], v2.s[0]
     6e4: 6e14047c     	mov	v28.s[2], v3.s[0]
     6e8: 7e30da03     	faddp	s3, v16.2s
     6ec: 6e2bd570     	faddp	v16.4s, v11.4s, v11.4s
     6f0: 6e14049f     	mov	v31.s[2], v4.s[0]
     6f4: 6e32d644     	faddp	v4.4s, v18.4s, v18.4s
     6f8: 7e30d8e2     	faddp	s2, v7.2s
     6fc: 6e35d6a6     	faddp	v6.4s, v21.4s, v21.4s
     700: 6e3bd767     	faddp	v7.4s, v27.4s, v27.4s
     704: 6e1c0405     	mov	v5.s[3], v0.s[0]
     708: 3dc06be0     	ldr	q0, [sp, #0x1a0]
     70c: 6e36d6db     	faddp	v27.4s, v22.4s, v22.4s
     710: 6e1c0438     	mov	v24.s[3], v1.s[0]
     714: 6e3ed7d6     	faddp	v22.4s, v30.4s, v30.4s
     718: 6e20d411     	faddp	v17.4s, v0.4s, v0.4s
     71c: 3dc05fe0     	ldr	q0, [sp, #0x170]
     720: 7e30da08     	faddp	s8, v16.2s
     724: 7e30d8f9     	faddp	s25, v7.2s
     728: 6e1c045c     	mov	v28.s[3], v2.s[0]
     72c: 3dc04be2     	ldr	q2, [sp, #0x120]
     730: 6e20d412     	faddp	v18.4s, v0.4s, v0.4s
     734: 7e30d8c0     	faddp	s0, v6.2s
     738: 7e30d895     	faddp	s21, v4.2s
     73c: ad4c1be7     	ldp	q7, q6, [sp, #0x180]
     740: 6e2dd5a4     	faddp	v4.4s, v13.4s, v13.4s
     744: 7e30da21     	faddp	s1, v17.2s
     748: 6e37d6f1     	faddp	v17.4s, v23.4s, v23.4s
     74c: 6e1c047f     	mov	v31.s[3], v3.s[0]
     750: ad4ac3f7     	ldp	q23, q16, [sp, #0x150]
     754: 6e22d442     	faddp	v2.4s, v2.4s, v2.4s
     758: 7e30da49     	faddp	s9, v18.2s
     75c: 6e3ad752     	faddp	v18.4s, v26.4s, v26.4s
     760: 6e26d4c6     	faddp	v6.4s, v6.4s, v6.4s
     764: 6e2ed5c3     	faddp	v3.4s, v14.4s, v14.4s
     768: 6e27d4e7     	faddp	v7.4s, v7.4s, v7.4s
     76c: 7e30d88d     	faddp	s13, v4.2s
     770: 6e37d6fa     	faddp	v26.4s, v23.4s, v23.4s
     774: 3dc053f7     	ldr	q23, [sp, #0x140]
     778: 6e30d610     	faddp	v16.4s, v16.4s, v16.4s
     77c: 7e30da31     	faddp	s17, v17.2s
     780: 6e0c0733     	mov	v19.s[1], v25.s[0]
     784: 6e0c06a0     	mov	v0.s[1], v21.s[0]
     788: 6e37d6fd     	faddp	v29.4s, v23.4s, v23.4s
     78c: 3dc04ff7     	ldr	q23, [sp, #0x130]
     790: 7e30d8ce     	faddp	s14, v6.2s
     794: 7e30d863     	faddp	s3, v3.2s
     798: 6e0c0501     	mov	v1.s[1], v8.s[0]
     79c: 3dc09fe8     	ldr	q8, [sp, #0x270]
     7a0: 6e37d6fe     	faddp	v30.4s, v23.4s, v23.4s
     7a4: ad4fd7f7     	ldp	q23, q21, [sp, #0x1f0]
     7a8: 7e30da0f     	faddp	s15, v16.2s
     7ac: 7e30db44     	faddp	s4, v26.2s
     7b0: 7e30da5a     	faddp	s26, v18.2s
     7b4: 7e30dad2     	faddp	s18, v22.2s
     7b8: 6e35d6aa     	faddp	v10.4s, v21.4s, v21.4s
     7bc: 7e30dbbd     	faddp	s29, v29.2s
     7c0: 7e30da96     	faddp	s22, v20.2s
     7c4: 7e30db74     	faddp	s20, v27.2s
     7c8: 3dc093fb     	ldr	q27, [sp, #0x240]
     7cc: 6e37d6eb     	faddp	v11.4s, v23.4s, v23.4s
     7d0: 3dc07bf7     	ldr	q23, [sp, #0x1e0]
     7d4: 7e30dbc6     	faddp	s6, v30.2s
     7d8: 6e0c0752     	mov	v18.s[1], v26.s[0]
     7dc: ad52e7fa     	ldp	q26, q25, [sp, #0x250]
     7e0: 6e37d6ec     	faddp	v12.4s, v23.4s, v23.4s
     7e4: 7e30d857     	faddp	s23, v2.2s
     7e8: 7e30d8e2     	faddp	s2, v7.2s
     7ec: 7e30d947     	faddp	s7, v10.2s
     7f0: 6e0c0531     	mov	v17.s[1], v9.s[0]
     7f4: 6e0c06d4     	mov	v20.s[1], v22.s[0]
     7f8: ad5157f6     	ldp	q22, q21, [sp, #0x220]
     7fc: 7e30d97e     	faddp	s30, v11.2s
     800: ad5727ea     	ldp	q10, q9, [sp, #0x2e0]
     804: 3dc0b7eb     	ldr	q11, [sp, #0x2d0]
     808: 7e30d990     	faddp	s16, v12.2s
     80c: 6e0c07a6     	mov	v6.s[1], v29.s[0]
     810: 6e0c06e3     	mov	v3.s[1], v23.s[0]
     814: 3dc087f7     	ldr	q23, [sp, #0x210]
     818: 6e35d6b5     	faddp	v21.4s, v21.4s, v21.4s
     81c: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
     820: 6e39d739     	faddp	v25.4s, v25.4s, v25.4s
     824: 6e3ad75a     	faddp	v26.4s, v26.4s, v26.4s
     828: 6e29d529     	faddp	v9.4s, v9.4s, v9.4s
     82c: 6e2ad54a     	faddp	v10.4s, v10.4s, v10.4s
     830: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
     834: 6e3bd77b     	faddp	v27.4s, v27.4s, v27.4s
     838: 6e0c07d0     	mov	v16.s[1], v30.s[0]
     83c: ad5477fe     	ldp	q30, q29, [sp, #0x280]
     840: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     844: 6e2bd56b     	faddp	v11.4s, v11.4s, v11.4s
     848: 6e0c05e4     	mov	v4.s[1], v15.s[0]
     84c: 6e0c05c2     	mov	v2.s[1], v14.s[0]
     850: 6e0c05a7     	mov	v7.s[1], v13.s[0]
     854: 7e30dab5     	faddp	s21, v21.2s
     858: 6e3dd7bd     	faddp	v29.4s, v29.4s, v29.4s
     85c: 6e3ed7de     	faddp	v30.4s, v30.4s, v30.4s
     860: 7e30dad6     	faddp	s22, v22.2s
     864: 7e30db39     	faddp	s25, v25.2s
     868: 7e30db5a     	faddp	s26, v26.2s
     86c: 7e30d929     	faddp	s9, v9.2s
     870: 7e30d94a     	faddp	s10, v10.2s
     874: 7e30daf7     	faddp	s23, v23.2s
     878: 7e30db7b     	faddp	s27, v27.2s
     87c: 7e30d908     	faddp	s8, v8.2s
     880: 7e30d96b     	faddp	s11, v11.2s
     884: 6e1406a2     	mov	v2.s[2], v21.s[0]
     888: 7e30dbbd     	faddp	s29, v29.2s
     88c: 7e30dbde     	faddp	s30, v30.2s
     890: 6e1406c4     	mov	v4.s[2], v22.s[0]
     894: ad55d7f6     	ldp	q22, q21, [sp, #0x2b0]
     898: 6e140747     	mov	v7.s[2], v26.s[0]
     89c: 6e140723     	mov	v3.s[2], v25.s[0]
     8a0: ad58e7fa     	ldp	q26, q25, [sp, #0x310]
     8a4: 6e140553     	mov	v19.s[2], v10.s[0]
     8a8: 6e140520     	mov	v0.s[2], v9.s[0]
     8ac: 6e1406e6     	mov	v6.s[2], v23.s[0]
     8b0: ad5ba7ea     	ldp	q10, q9, [sp, #0x370]
     8b4: 3dc0abf7     	ldr	q23, [sp, #0x2a0]
     8b8: 6e1407d1     	mov	v17.s[2], v30.s[0]
     8bc: 6e1407a1     	mov	v1.s[2], v29.s[0]
     8c0: 6e140770     	mov	v16.s[2], v27.s[0]
     8c4: ad5a77fe     	ldp	q30, q29, [sp, #0x340]
     8c8: 3dc0c3fb     	ldr	q27, [sp, #0x300]
     8cc: 6e140512     	mov	v18.s[2], v8.s[0]
     8d0: 3dc0cfe8     	ldr	q8, [sp, #0x330]
     8d4: 6e140574     	mov	v20.s[2], v11.s[0]
     8d8: 3dc0dbeb     	ldr	q11, [sp, #0x360]
     8dc: 6e35d6b5     	faddp	v21.4s, v21.4s, v21.4s
     8e0: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
     8e4: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
     8e8: 6e39d739     	faddp	v25.4s, v25.4s, v25.4s
     8ec: 6e3ad75a     	faddp	v26.4s, v26.4s, v26.4s
     8f0: 6e3bd77b     	faddp	v27.4s, v27.4s, v27.4s
     8f4: 6e3dd7bd     	faddp	v29.4s, v29.4s, v29.4s
     8f8: 6e3ed7de     	faddp	v30.4s, v30.4s, v30.4s
     8fc: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     900: 6e29d529     	faddp	v9.4s, v9.4s, v9.4s
     904: 6e2ad54a     	faddp	v10.4s, v10.4s, v10.4s
     908: 6e2bd56b     	faddp	v11.4s, v11.4s, v11.4s
     90c: 7e30dab5     	faddp	s21, v21.2s
     910: 7e30dad6     	faddp	s22, v22.2s
     914: 7e30daf7     	faddp	s23, v23.2s
     918: 7e30db39     	faddp	s25, v25.2s
     91c: 7e30db5a     	faddp	s26, v26.2s
     920: 7e30db7b     	faddp	s27, v27.2s
     924: 7e30dbbd     	faddp	s29, v29.2s
     928: 7e30dbde     	faddp	s30, v30.2s
     92c: 7e30d908     	faddp	s8, v8.2s
     930: 7e30d929     	faddp	s9, v9.2s
     934: 7e30d94a     	faddp	s10, v10.2s
     938: 7e30d96b     	faddp	s11, v11.2s
     93c: 6e1c06c4     	mov	v4.s[3], v22.s[0]
     940: 6e1c06a2     	mov	v2.s[3], v21.s[0]
     944: 6e1c06e6     	mov	v6.s[3], v23.s[0]
     948: 6e1c0747     	mov	v7.s[3], v26.s[0]
     94c: 6e1c0723     	mov	v3.s[3], v25.s[0]
     950: 6e1c0770     	mov	v16.s[3], v27.s[0]
     954: 6e1c07d1     	mov	v17.s[3], v30.s[0]
     958: 6e1c07a1     	mov	v1.s[3], v29.s[0]
     95c: 6e1c0512     	mov	v18.s[3], v8.s[0]
     960: 6e1c0553     	mov	v19.s[3], v10.s[0]
     964: 6e1c0520     	mov	v0.s[3], v9.s[0]
     968: 6e1c0574     	mov	v20.s[3], v11.s[0]
     96c: 54ffbc20     	b.eq	0xf0 <sgemm_full_blocked_8x8_prefetch+0xf0>
     970: d37beaf9     	lsl	x25, x23, #5
     974: cb170157     	sub	x23, x10, x23
     978: 8b1902d8     	add	x24, x22, x25
     97c: 8b1902b9     	add	x25, x21, x25
     980: aa1903fa     	mov	x26, x25
     984: 2d7e5b35     	ldp	s21, s22, [x25, #-0x10]
     988: 2d7f6737     	ldp	s23, s25, [x25, #-0x8]
     98c: f10006f7     	subs	x23, x23, #0x1
     990: 4ddfcb5a     	ld1r	{ v26.4s }, [x26], #4
     994: acc1771b     	ldp	q27, q29, [x24], #0x20
     998: 4f96137c     	fmla	v28.4s, v27.4s, v22.s[0]
     99c: 4f9613bf     	fmla	v31.4s, v29.4s, v22.s[0]
     9a0: 4f971366     	fmla	v6.4s, v27.4s, v23.s[0]
     9a4: 4f9713a4     	fmla	v4.4s, v29.4s, v23.s[0]
     9a8: 2d415f36     	ldp	s22, s23, [x25, #0x8]
     9ac: 4f951365     	fmla	v5.4s, v27.4s, v21.s[0]
     9b0: 4f9513b8     	fmla	v24.4s, v29.4s, v21.s[0]
     9b4: bd400355     	ldr	s21, [x26]
     9b8: 4f991362     	fmla	v2.4s, v27.4s, v25.s[0]
     9bc: 4f9913b0     	fmla	v16.4s, v29.4s, v25.s[0]
     9c0: 4e3acf67     	fmla	v7.4s, v27.4s, v26.4s
     9c4: 91008339     	add	x25, x25, #0x20
     9c8: 4e3acfa3     	fmla	v3.4s, v29.4s, v26.4s
     9cc: 4f951372     	fmla	v18.4s, v27.4s, v21.s[0]
     9d0: 4f9513b1     	fmla	v17.4s, v29.4s, v21.s[0]
     9d4: 4f961361     	fmla	v1.4s, v27.4s, v22.s[0]
     9d8: 4f9613b4     	fmla	v20.4s, v29.4s, v22.s[0]
     9dc: 4f971373     	fmla	v19.4s, v27.4s, v23.s[0]
     9e0: 4f9713a0     	fmla	v0.4s, v29.4s, v23.s[0]
     9e4: 54fffce1     	b.ne	0x980 <sgemm_full_blocked_8x8_prefetch+0x980>
     9e8: 17fffdc2     	b	0xf0 <sgemm_full_blocked_8x8_prefetch+0xf0>
     9ec: 910e43ff     	add	sp, sp, #0x390
     9f0: a9484ff4     	ldp	x20, x19, [sp, #0x80]
     9f4: f94023fd     	ldr	x29, [sp, #0x40]
     9f8: a94757f6     	ldp	x22, x21, [sp, #0x70]
     9fc: a9465ff8     	ldp	x24, x23, [sp, #0x60]
     a00: a94567fa     	ldp	x26, x25, [sp, #0x50]
     a04: 6d4323e9     	ldp	d9, d8, [sp, #0x30]
     a08: 6d422beb     	ldp	d11, d10, [sp, #0x20]
     a0c: 6d4133ed     	ldp	d13, d12, [sp, #0x10]
     a10: 6cc93bef     	ldp	d15, d14, [sp], #0x90
     a14: d65f03c0     	ret
