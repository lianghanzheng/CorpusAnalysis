
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_restrict>:
       0: 7100041f     	cmp	w0, #0x1
       4: 54004f8b     	b.lt	0x9f4 <sgemm_full_blocked_8x8_restrict+0x9f4>
       8: 7100043f     	cmp	w1, #0x1
       c: 54004f4b     	b.lt	0x9f4 <sgemm_full_blocked_8x8_restrict+0x9f4>
      10: 6db83bef     	stp	d15, d14, [sp, #-0x80]!
      14: 6d0133ed     	stp	d13, d12, [sp, #0x10]
      18: 6d022beb     	stp	d11, d10, [sp, #0x20]
      1c: 6d0323e9     	stp	d9, d8, [sp, #0x30]
      20: f90023fd     	str	x29, [sp, #0x40]
      24: a9055ff8     	stp	x24, x23, [sp, #0x50]
      28: a90657f6     	stp	x22, x21, [sp, #0x60]
      2c: a9074ff4     	stp	x20, x19, [sp, #0x70]
      30: d10e83ff     	sub	sp, sp, #0x3a0
      34: 2a0203e9     	mov	w9, w2
      38: 2a0103ea     	mov	w10, w1
      3c: 937b7c4c     	sbfiz	x12, x2, #5, #32
      40: aa1f03e8     	mov	x8, xzr
      44: 2a0003eb     	mov	w11, w0
      48: d1001d4d     	sub	x13, x10, #0x7
      4c: 927e712e     	and	x14, x9, #0x7ffffffc
      50: 9100408f     	add	x15, x4, #0x10
      54: 91007070     	add	x16, x3, #0x1c
      58: 14000006     	b	0x70 <sgemm_full_blocked_8x8_restrict+0x70>
      5c: 91002108     	add	x8, x8, #0x8
      60: 8b0c0063     	add	x3, x3, x12
      64: 8b0c0210     	add	x16, x16, x12
      68: eb0b011f     	cmp	x8, x11
      6c: 54004b22     	b.hs	0x9d0 <sgemm_full_blocked_8x8_restrict+0x9d0>
      70: 4b080011     	sub	w17, w0, w8
      74: 7100223f     	cmp	w17, #0x8
      78: 54ffff2b     	b.lt	0x5c <sgemm_full_blocked_8x8_restrict+0x5c>
      7c: 9b0a7d12     	mul	x18, x8, x10
      80: aa1f03f1     	mov	x17, xzr
      84: aa0f03e1     	mov	x1, x15
      88: aa0403e6     	mov	x6, x4
      8c: 8b1208b2     	add	x18, x5, x18, lsl #2
      90: 1400001f     	b	0x10c <sgemm_full_blocked_8x8_restrict+0x10c>
      94: 6f00e401     	movi	v1.2d, #0000000000000000
      98: 6f00e413     	movi	v19.2d, #0000000000000000
      9c: 6f00e419     	movi	v25.2d, #0000000000000000
      a0: 6f00e41f     	movi	v31.2d, #0000000000000000
      a4: 6f00e406     	movi	v6.2d, #0000000000000000
      a8: 6f00e405     	movi	v5.2d, #0000000000000000
      ac: 6f00e403     	movi	v3.2d, #0000000000000000
      b0: 6f00e410     	movi	v16.2d, #0000000000000000
      b4: 6f00e407     	movi	v7.2d, #0000000000000000
      b8: 6f00e404     	movi	v4.2d, #0000000000000000
      bc: 6f00e412     	movi	v18.2d, #0000000000000000
      c0: 6f00e411     	movi	v17.2d, #0000000000000000
      c4: 6f00e402     	movi	v2.2d, #0000000000000000
      c8: 6f00e415     	movi	v21.2d, #0000000000000000
      cc: 6f00e414     	movi	v20.2d, #0000000000000000
      d0: 6f00e400     	movi	v0.2d, #0000000000000000
      d4: 8b110a47     	add	x7, x18, x17, lsl #2
      d8: ad004ce1     	stp	q1, q19, [x7]
      dc: ad017cf9     	stp	q25, q31, [x7, #0x20]
      e0: ad0214e6     	stp	q6, q5, [x7, #0x40]
      e4: ad0340e3     	stp	q3, q16, [x7, #0x60]
      e8: ad0410e7     	stp	q7, q4, [x7, #0x80]
      ec: ad0544f2     	stp	q18, q17, [x7, #0xa0]
      f0: ad0654e2     	stp	q2, q21, [x7, #0xc0]
      f4: ad0700f4     	stp	q20, q0, [x7, #0xe0]
      f8: 91002231     	add	x17, x17, #0x8
      fc: 910080c6     	add	x6, x6, #0x20
     100: 91008021     	add	x1, x1, #0x20
     104: eb0a023f     	cmp	x17, x10
     108: 54fffaa2     	b.hs	0x5c <sgemm_full_blocked_8x8_restrict+0x5c>
     10c: eb0d023f     	cmp	x17, x13
     110: 54ffff4a     	b.ge	0xf8 <sgemm_full_blocked_8x8_restrict+0xf8>
     114: 7100045f     	cmp	w2, #0x1
     118: 54fffbeb     	b.lt	0x94 <sgemm_full_blocked_8x8_restrict+0x94>
     11c: 7100105f     	cmp	w2, #0x4
     120: 54000262     	b.hs	0x16c <sgemm_full_blocked_8x8_restrict+0x16c>
     124: 6f00e401     	movi	v1.2d, #0000000000000000
     128: 6f00e413     	movi	v19.2d, #0000000000000000
     12c: aa1f03f3     	mov	x19, xzr
     130: 6f00e419     	movi	v25.2d, #0000000000000000
     134: 6f00e41f     	movi	v31.2d, #0000000000000000
     138: 6f00e406     	movi	v6.2d, #0000000000000000
     13c: 6f00e405     	movi	v5.2d, #0000000000000000
     140: 6f00e403     	movi	v3.2d, #0000000000000000
     144: 6f00e410     	movi	v16.2d, #0000000000000000
     148: 6f00e407     	movi	v7.2d, #0000000000000000
     14c: 6f00e404     	movi	v4.2d, #0000000000000000
     150: 6f00e412     	movi	v18.2d, #0000000000000000
     154: 6f00e411     	movi	v17.2d, #0000000000000000
     158: 6f00e402     	movi	v2.2d, #0000000000000000
     15c: 6f00e415     	movi	v21.2d, #0000000000000000
     160: 6f00e414     	movi	v20.2d, #0000000000000000
     164: 6f00e400     	movi	v0.2d, #0000000000000000
     168: 140001f6     	b	0x940 <sgemm_full_blocked_8x8_restrict+0x940>
     16c: 6f00e400     	movi	v0.2d, #0000000000000000
     170: 6f00e41f     	movi	v31.2d, #0000000000000000
     174: aa0e03e7     	mov	x7, x14
     178: 6f00e41c     	movi	v28.2d, #0000000000000000
     17c: 6f00e408     	movi	v8.2d, #0000000000000000
     180: aa0303f3     	mov	x19, x3
     184: 6f00e40e     	movi	v14.2d, #0000000000000000
     188: 6f00e40d     	movi	v13.2d, #0000000000000000
     18c: aa0603f4     	mov	x20, x6
     190: 6f00e409     	movi	v9.2d, #0000000000000000
     194: 6f00e40c     	movi	v12.2d, #0000000000000000
     198: 6f00e419     	movi	v25.2d, #0000000000000000
     19c: 6f00e40a     	movi	v10.2d, #0000000000000000
     1a0: ad0683e0     	stp	q0, q0, [sp, #0xd0]
     1a4: 6f00e401     	movi	v1.2d, #0000000000000000
     1a8: 6f00e411     	movi	v17.2d, #0000000000000000
     1ac: ad0783e0     	stp	q0, q0, [sp, #0xf0]
     1b0: 6f00e412     	movi	v18.2d, #0000000000000000
     1b4: 6f00e416     	movi	v22.2d, #0000000000000000
     1b8: 3d8073e0     	str	q0, [sp, #0x1c0]
     1bc: 6f00e414     	movi	v20.2d, #0000000000000000
     1c0: 6f00e415     	movi	v21.2d, #0000000000000000
     1c4: 3d8063e0     	str	q0, [sp, #0x180]
     1c8: 6f00e417     	movi	v23.2d, #0000000000000000
     1cc: 6f00e41a     	movi	v26.2d, #0000000000000000
     1d0: ad1b07e1     	stp	q1, q1, [sp, #0x360]
     1d4: 6f00e418     	movi	v24.2d, #0000000000000000
     1d8: 6f00e41b     	movi	v27.2d, #0000000000000000
     1dc: ad0a83e0     	stp	q0, q0, [sp, #0x150]
     1e0: 6f00e41d     	movi	v29.2d, #0000000000000000
     1e4: ad0c83e0     	stp	q0, q0, [sp, #0x190]
     1e8: ad0e87e1     	stp	q1, q1, [sp, #0x1d0]
     1ec: ad1007e1     	stp	q1, q1, [sp, #0x200]
     1f0: ad1187e1     	stp	q1, q1, [sp, #0x230]
     1f4: ad1287e1     	stp	q1, q1, [sp, #0x250]
     1f8: ad1387e1     	stp	q1, q1, [sp, #0x270]
     1fc: ad1487e1     	stp	q1, q1, [sp, #0x290]
     200: ad1607e1     	stp	q1, q1, [sp, #0x2c0]
     204: ad1907e1     	stp	q1, q1, [sp, #0x320]
     208: ad1a07e1     	stp	q1, q1, [sp, #0x340]
     20c: 3d806fe0     	str	q0, [sp, #0x1b0]
     210: 3d80c7e1     	str	q1, [sp, #0x310]
     214: 3d807fe1     	str	q1, [sp, #0x1f0]
     218: 3d80afe1     	str	q1, [sp, #0x2b0]
     21c: 3d808be1     	str	q1, [sp, #0x220]
     220: ad0883e0     	stp	q0, q0, [sp, #0x110]
     224: ad0983e0     	stp	q0, q0, [sp, #0x130]
     228: ad1787e1     	stp	q1, q1, [sp, #0x2f0]
     22c: ad1c07e1     	stp	q1, q1, [sp, #0x380]
     230: 3d80bbe1     	str	q1, [sp, #0x2e0]
     234: 3d805fe0     	str	q0, [sp, #0x170]
     238: ad431a85     	ldp	q5, q6, [x20, #0x60]
     23c: 4ea91d20     	mov	v0.16b, v9.16b
     240: 3dc01a70     	ldr	q16, [x19, #0x60]
     244: 3dc00a73     	ldr	q19, [x19, #0x20]
     248: 4eb91f2b     	mov	v11.16b, v25.16b
     24c: ad0037ee     	stp	q14, q13, [sp]
     250: 4ea81d0e     	mov	v14.16b, v8.16b
     254: 4ebf1fed     	mov	v13.16b, v31.16b
     258: ad0173fd     	stp	q29, q28, [sp, #0x20]
     25c: f10010e7     	subs	x7, x7, #0x4
     260: ad0257f7     	stp	q23, q21, [sp, #0x40]
     264: ad035bfa     	stp	q26, q22, [sp, #0x60]
     268: ad426a84     	ldp	q4, q26, [x20, #0x40]
     26c: 3dc01276     	ldr	q22, [x19, #0x40]
     270: ad0447f2     	stp	q18, q17, [sp, #0x80]
     274: 3dc00271     	ldr	q17, [x19]
     278: ad0563fb     	stp	q27, q24, [sp, #0xa0]
     27c: ad416e87     	ldp	q7, q27, [x20, #0x20]
     280: 4e903ac2     	zip1	v2.4s, v22.4s, v16.4s
     284: 4e85389c     	zip1	v28.4s, v4.4s, v5.4s
     288: 4e933a37     	zip1	v23.4s, v17.4s, v19.4s
     28c: acc47698     	ldp	q24, q29, [x20], #0x80
     290: 4e863b5f     	zip1	v31.4s, v26.4s, v6.4s
     294: 4eaa1d52     	mov	v18.16b, v10.16b
     298: 4e85788a     	zip2	v10.4s, v4.4s, v5.4s
     29c: 3d8033f4     	str	q20, [sp, #0xc0]
     2a0: 4e936a34     	trn2	v20.4s, v17.4s, v19.4s
     2a4: 4eb61ed5     	mov	v21.16b, v22.16b
     2a8: 4e907ad9     	zip2	v25.4s, v22.4s, v16.4s
     2ac: 6e0242c8     	ext	v8.16b, v22.16b, v2.16b, #0x8
     2b0: 4e873b03     	zip1	v3.4s, v24.4s, v7.4s
     2b4: 6e1c4089     	ext	v9.16b, v4.16b, v28.16b, #0x8
     2b8: 4e876b0f     	trn2	v15.4s, v24.4s, v7.4s
     2bc: 6e1c44a4     	mov	v4.s[3], v5.s[2]
     2c0: 4e9b3ba5     	zip1	v5.4s, v29.4s, v27.4s
     2c4: 6e1f4341     	ext	v1.16b, v26.16b, v31.16b, #0x8
     2c8: 4e875b1e     	uzp2	v30.4s, v24.4s, v7.4s
     2cc: 6e1c4615     	mov	v21.s[3], v16.s[2]
     2d0: 6e184454     	mov	v20.d[1], v2.d[1]
     2d4: 4e877b02     	zip2	v2.4s, v24.4s, v7.4s
     2d8: 4e9b6ba7     	trn2	v7.4s, v29.4s, v27.4s
     2dc: 6e184517     	mov	v23.d[1], v8.d[1]
     2e0: 6e184523     	mov	v3.d[1], v9.d[1]
     2e4: 4ea01c09     	mov	v9.16b, v0.16b
     2e8: 3dc03be0     	ldr	q0, [sp, #0xe0]
     2ec: 6e18478f     	mov	v15.d[1], v28.d[1]
     2f0: 4e867b48     	zip2	v8.4s, v26.4s, v6.4s
     2f4: 6e184425     	mov	v5.d[1], v1.d[1]
     2f8: 4e985bde     	uzp2	v30.4s, v30.4s, v24.4s
     2fc: 4e9b5bb8     	uzp2	v24.4s, v29.4s, v27.4s
     300: 6e1847e7     	mov	v7.d[1], v31.d[1]
     304: 6e184482     	mov	v2.d[1], v4.d[1]
     308: 4e937a24     	zip2	v4.4s, v17.4s, v19.4s
     30c: 4e37cc60     	fmla	v0.4s, v3.4s, v23.4s
     310: 6e1c44da     	mov	v26.s[3], v6.s[2]
     314: 4e9b7ba6     	zip2	v6.4s, v29.4s, v27.4s
     318: 4e935a21     	uzp2	v1.4s, v17.4s, v19.4s
     31c: 3dc01e7b     	ldr	q27, [x19, #0x70]
     320: 3dc01676     	ldr	q22, [x19, #0x50]
     324: 4e9d5b10     	uzp2	v16.4s, v24.4s, v29.4s
     328: 6e18455e     	mov	v30.d[1], v10.d[1]
     32c: 3dc00e78     	ldr	q24, [x19, #0x30]
     330: 6e1846a4     	mov	v4.d[1], v21.d[1]
     334: 4eb21e4a     	mov	v10.16b, v18.16b
     338: 4ead1dbf     	mov	v31.16b, v13.16b
     33c: 3d803be0     	str	q0, [sp, #0xe0]
     340: 3dc037e0     	ldr	q0, [sp, #0xd0]
     344: 6e184746     	mov	v6.d[1], v26.d[1]
     348: 4e91583a     	uzp2	v26.4s, v1.4s, v17.4s
     34c: 4e9b3ac1     	zip1	v1.4s, v22.4s, v27.4s
     350: 3dc00671     	ldr	q17, [x19, #0x10]
     354: 4e37cde0     	fmla	v0.4s, v15.4s, v23.4s
     358: 6e184510     	mov	v16.d[1], v8.d[1]
     35c: 4eae1dc8     	mov	v8.16b, v14.16b
     360: 4e983a35     	zip1	v21.4s, v17.4s, v24.4s
     364: ad4037ee     	ldp	q14, q13, [sp]
     368: 4e34cc49     	fmla	v9.4s, v2.4s, v20.4s
     36c: 4e34ccac     	fmla	v12.4s, v5.4s, v20.4s
     370: 4e986a32     	trn2	v18.4s, v17.4s, v24.4s
     374: 6e0142d3     	ext	v19.16b, v22.16b, v1.16b, #0x8
     378: 6e18473a     	mov	v26.d[1], v25.d[1]
     37c: 4eab1d79     	mov	v25.16b, v11.16b
     380: 3d8037e0     	str	q0, [sp, #0xd0]
     384: 3dc03fe0     	ldr	q0, [sp, #0xf0]
     388: 4e34cc6e     	fmla	v14.4s, v3.4s, v20.4s
     38c: 4e34cded     	fmla	v13.4s, v15.4s, v20.4s
     390: 4e34ccca     	fmla	v10.4s, v6.4s, v20.4s
     394: 4e37cca0     	fmla	v0.4s, v5.4s, v23.4s
     398: 4e34ccf9     	fmla	v25.4s, v7.4s, v20.4s
     39c: 6e184432     	mov	v18.d[1], v1.d[1]
     3a0: 6e184675     	mov	v21.d[1], v19.d[1]
     3a4: 3dc08ff3     	ldr	q19, [sp, #0x230]
     3a8: 4eb61ec1     	mov	v1.16b, v22.16b
     3ac: ad4173fd     	ldp	q29, q28, [sp, #0x20]
     3b0: 4e37cc5f     	fmla	v31.4s, v2.4s, v23.4s
     3b4: 4e24ccd3     	fmla	v19.4s, v6.4s, v4.4s
     3b8: 4e37ccc8     	fmla	v8.4s, v6.4s, v23.4s
     3bc: 91020273     	add	x19, x19, #0x80
     3c0: 3d803fe0     	str	q0, [sp, #0xf0]
     3c4: 3dc043e0     	ldr	q0, [sp, #0x100]
     3c8: 6e1c4761     	mov	v1.s[3], v27.s[2]
     3cc: 4e32cc7d     	fmla	v29.4s, v3.4s, v18.4s
     3d0: 4e37cfdc     	fmla	v28.4s, v30.4s, v23.4s
     3d4: 4e37cce0     	fmla	v0.4s, v7.4s, v23.4s
     3d8: 3d808ff3     	str	q19, [sp, #0x230]
     3dc: 3dc0b3f3     	ldr	q19, [sp, #0x2c0]
     3e0: 4e24ce13     	fmla	v19.4s, v16.4s, v4.4s
     3e4: 3d8043e0     	str	q0, [sp, #0x100]
     3e8: 3dc073e0     	ldr	q0, [sp, #0x1c0]
     3ec: 4e37ce00     	fmla	v0.4s, v16.4s, v23.4s
     3f0: 3dc013f7     	ldr	q23, [sp, #0x40]
     3f4: 3d8073e0     	str	q0, [sp, #0x1c0]
     3f8: 3dc06be0     	ldr	q0, [sp, #0x1a0]
     3fc: 4e34cfc0     	fmla	v0.4s, v30.4s, v20.4s
     400: 3d806be0     	str	q0, [sp, #0x1a0]
     404: 3dc067e0     	ldr	q0, [sp, #0x190]
     408: 4e34ce00     	fmla	v0.4s, v16.4s, v20.4s
     40c: 3dc08bf4     	ldr	q20, [sp, #0x220]
     410: 4e24cc54     	fmla	v20.4s, v2.4s, v4.4s
     414: 3d8067e0     	str	q0, [sp, #0x190]
     418: 3dc047e0     	ldr	q0, [sp, #0x110]
     41c: 4e24cc60     	fmla	v0.4s, v3.4s, v4.4s
     420: 3d808bf4     	str	q20, [sp, #0x220]
     424: 3dc0aff4     	ldr	q20, [sp, #0x2b0]
     428: 4e24cfd4     	fmla	v20.4s, v30.4s, v4.4s
     42c: 3d8047e0     	str	q0, [sp, #0x110]
     430: 3dc04be0     	ldr	q0, [sp, #0x120]
     434: 4e24cde0     	fmla	v0.4s, v15.4s, v4.4s
     438: ad15cff4     	stp	q20, q19, [sp, #0x2b0]
     43c: 4e985a33     	uzp2	v19.4s, v17.4s, v24.4s
     440: 3d804be0     	str	q0, [sp, #0x120]
     444: 3dc04fe0     	ldr	q0, [sp, #0x130]
     448: 4e24cca0     	fmla	v0.4s, v5.4s, v4.4s
     44c: 3d804fe0     	str	q0, [sp, #0x130]
     450: 3dc053e0     	ldr	q0, [sp, #0x140]
     454: 4e24cce0     	fmla	v0.4s, v7.4s, v4.4s
     458: 3dc093e4     	ldr	q4, [sp, #0x240]
     45c: 4e3acc44     	fmla	v4.4s, v2.4s, v26.4s
     460: 3d8053e0     	str	q0, [sp, #0x140]
     464: 3dc05be0     	ldr	q0, [sp, #0x160]
     468: 3d8093e4     	str	q4, [sp, #0x240]
     46c: 3dc0b7e4     	ldr	q4, [sp, #0x2d0]
     470: 4e3acc60     	fmla	v0.4s, v3.4s, v26.4s
     474: 4e3acfc4     	fmla	v4.4s, v30.4s, v26.4s
     478: 3d805be0     	str	q0, [sp, #0x160]
     47c: 3dc05fe0     	ldr	q0, [sp, #0x170]
     480: 3d80b7e4     	str	q4, [sp, #0x2d0]
     484: 3dc07fe4     	ldr	q4, [sp, #0x1f0]
     488: 4e3acde0     	fmla	v0.4s, v15.4s, v26.4s
     48c: 4e3acca4     	fmla	v4.4s, v5.4s, v26.4s
     490: 3d805fe0     	str	q0, [sp, #0x170]
     494: 3dc06fe0     	ldr	q0, [sp, #0x1b0]
     498: 3d807fe4     	str	q4, [sp, #0x1f0]
     49c: ad5053e4     	ldp	q4, q20, [sp, #0x200]
     4a0: 4e35cde0     	fmla	v0.4s, v15.4s, v21.4s
     4a4: 4e3acce4     	fmla	v4.4s, v7.4s, v26.4s
     4a8: 4e35cc74     	fmla	v20.4s, v3.4s, v21.4s
     4ac: 3d806fe0     	str	q0, [sp, #0x1b0]
     4b0: 3dc057e0     	ldr	q0, [sp, #0x150]
     4b4: ad1053e4     	stp	q4, q20, [sp, #0x200]
     4b8: ad52d3e4     	ldp	q4, q20, [sp, #0x250]
     4bc: 4e32cce0     	fmla	v0.4s, v7.4s, v18.4s
     4c0: 4e3accc4     	fmla	v4.4s, v6.4s, v26.4s
     4c4: 4e35cc54     	fmla	v20.4s, v2.4s, v21.4s
     4c8: 3d8057e0     	str	q0, [sp, #0x150]
     4cc: 3dc063e0     	ldr	q0, [sp, #0x180]
     4d0: ad12d3e4     	stp	q4, q20, [sp, #0x250]
     4d4: ad58d3e4     	ldp	q4, q20, [sp, #0x310]
     4d8: 4e3ace04     	fmla	v4.4s, v16.4s, v26.4s
     4dc: 3dc01bfa     	ldr	q26, [sp, #0x60]
     4e0: 4e35cfd4     	fmla	v20.4s, v30.4s, v21.4s
     4e4: ad18d3e4     	stp	q4, q20, [sp, #0x310]
     4e8: 4e987a24     	zip2	v4.4s, v17.4s, v24.4s
     4ec: 4e9b7ad4     	zip2	v20.4s, v22.4s, v27.4s
     4f0: 3dc077f6     	ldr	q22, [sp, #0x1d0]
     4f4: ad4563fb     	ldp	q27, q24, [sp, #0xa0]
     4f8: 4e35ccb6     	fmla	v22.4s, v5.4s, v21.4s
     4fc: 6e184424     	mov	v4.d[1], v1.d[1]
     500: 3dc09fe1     	ldr	q1, [sp, #0x270]
     504: 4e32cdfb     	fmla	v27.4s, v15.4s, v18.4s
     508: 4e32ccb8     	fmla	v24.4s, v5.4s, v18.4s
     50c: 4e35ccc1     	fmla	v1.4s, v6.4s, v21.4s
     510: 3d8077f6     	str	q22, [sp, #0x1d0]
     514: 3dc07bf6     	ldr	q22, [sp, #0x1e0]
     518: 4e24cc60     	fmla	v0.4s, v3.4s, v4.4s
     51c: 4e24cdfa     	fmla	v26.4s, v15.4s, v4.4s
     520: 4e35ccf6     	fmla	v22.4s, v7.4s, v21.4s
     524: 4e24ccb7     	fmla	v23.4s, v5.4s, v4.4s
     528: 3d809fe1     	str	q1, [sp, #0x270]
     52c: 3dc0cfe1     	ldr	q1, [sp, #0x330]
     530: 4e35ce01     	fmla	v1.4s, v16.4s, v21.4s
     534: 3dc017f5     	ldr	q21, [sp, #0x50]
     538: 3d8063e0     	str	q0, [sp, #0x180]
     53c: 3d807bf6     	str	q22, [sp, #0x1e0]
     540: 3dc01ff6     	ldr	q22, [sp, #0x70]
     544: 4e24ccf5     	fmla	v21.4s, v7.4s, v4.4s
     548: 3d80cfe1     	str	q1, [sp, #0x330]
     54c: 4e915a61     	uzp2	v1.4s, v19.4s, v17.4s
     550: 3dc0a3f1     	ldr	q17, [sp, #0x280]
     554: 4e32cc51     	fmla	v17.4s, v2.4s, v18.4s
     558: 6e184681     	mov	v1.d[1], v20.d[1]
     55c: 3dc033f4     	ldr	q20, [sp, #0xc0]
     560: 3d80a3f1     	str	q17, [sp, #0x280]
     564: 3dc0d3f1     	ldr	q17, [sp, #0x340]
     568: 4e32cfd1     	fmla	v17.4s, v30.4s, v18.4s
     56c: 4e21cc74     	fmla	v20.4s, v3.4s, v1.4s
     570: 3dc0bfe3     	ldr	q3, [sp, #0x2f0]
     574: 4e21cdf6     	fmla	v22.4s, v15.4s, v1.4s
     578: 4e21cc43     	fmla	v3.4s, v2.4s, v1.4s
     57c: 3d80d3f1     	str	q17, [sp, #0x340]
     580: 3dc0a7f1     	ldr	q17, [sp, #0x290]
     584: 4e32ccd1     	fmla	v17.4s, v6.4s, v18.4s
     588: 3d80a7f1     	str	q17, [sp, #0x290]
     58c: 3dc0d7f1     	ldr	q17, [sp, #0x350]
     590: 4e32ce11     	fmla	v17.4s, v16.4s, v18.4s
     594: 3dc023f2     	ldr	q18, [sp, #0x80]
     598: 4e21ccb2     	fmla	v18.4s, v5.4s, v1.4s
     59c: 3d80d7f1     	str	q17, [sp, #0x350]
     5a0: 3dc0abf1     	ldr	q17, [sp, #0x2a0]
     5a4: 4e24cc51     	fmla	v17.4s, v2.4s, v4.4s
     5a8: 3dc0e3e2     	ldr	q2, [sp, #0x380]
     5ac: 4e21cfc2     	fmla	v2.4s, v30.4s, v1.4s
     5b0: 3d80abf1     	str	q17, [sp, #0x2a0]
     5b4: 3dc0dbf1     	ldr	q17, [sp, #0x360]
     5b8: 4e24cfd1     	fmla	v17.4s, v30.4s, v4.4s
     5bc: 3d80e3e2     	str	q2, [sp, #0x380]
     5c0: 3dc0c3e2     	ldr	q2, [sp, #0x300]
     5c4: 4e21ccc2     	fmla	v2.4s, v6.4s, v1.4s
     5c8: 3d80dbf1     	str	q17, [sp, #0x360]
     5cc: 3dc0bbf1     	ldr	q17, [sp, #0x2e0]
     5d0: 4e24ccd1     	fmla	v17.4s, v6.4s, v4.4s
     5d4: ad178be3     	stp	q3, q2, [sp, #0x2f0]
     5d8: 3dc0e7e2     	ldr	q2, [sp, #0x390]
     5dc: 4e21ce02     	fmla	v2.4s, v16.4s, v1.4s
     5e0: 3d80bbf1     	str	q17, [sp, #0x2e0]
     5e4: 3dc0dff1     	ldr	q17, [sp, #0x370]
     5e8: 4e24ce11     	fmla	v17.4s, v16.4s, v4.4s
     5ec: 3d80e7e2     	str	q2, [sp, #0x390]
     5f0: 3d80dff1     	str	q17, [sp, #0x370]
     5f4: 3dc027f1     	ldr	q17, [sp, #0x90]
     5f8: 4e21ccf1     	fmla	v17.4s, v7.4s, v1.4s
     5fc: 54ffe1e1     	b.ne	0x238 <sgemm_full_blocked_8x8_restrict+0x238>
     600: ad468be0     	ldp	q0, q2, [sp, #0xd0]
     604: 6e2ed5c5     	faddp	v5.4s, v14.4s, v14.4s
     608: 6e2dd5a6     	faddp	v6.4s, v13.4s, v13.4s
     60c: 6e2cd587     	faddp	v7.4s, v12.4s, v12.4s
     610: 6e39d730     	faddp	v16.4s, v25.4s, v25.4s
     614: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     618: 6e29d529     	faddp	v9.4s, v9.4s, v9.4s
     61c: eb0901df     	cmp	x14, x9
     620: 6e22d441     	faddp	v1.4s, v2.4s, v2.4s
     624: 6e20d402     	faddp	v2.4s, v0.4s, v0.4s
     628: aa0e03f3     	mov	x19, x14
     62c: ad478fe0     	ldp	q0, q3, [sp, #0xf0]
     630: 7e30d8b9     	faddp	s25, v5.2s
     634: 7e30d8cc     	faddp	s12, v6.2s
     638: 7e30da0b     	faddp	s11, v16.2s
     63c: 6e2ad54a     	faddp	v10.4s, v10.4s, v10.4s
     640: 3dc073e6     	ldr	q6, [sp, #0x1c0]
     644: 6e34d694     	faddp	v20.4s, v20.4s, v20.4s
     648: 6e35d6b5     	faddp	v21.4s, v21.4s, v21.4s
     64c: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     650: 6e23d464     	faddp	v4.4s, v3.4s, v3.4s
     654: 7e30d821     	faddp	s1, v1.2s
     658: 7e30d843     	faddp	s3, v2.2s
     65c: 6e26d4c6     	faddp	v6.4s, v6.4s, v6.4s
     660: 6e0c0599     	mov	v25.s[1], v12.s[0]
     664: 7e30d945     	faddp	s5, v10.2s
     668: 7e30da94     	faddp	s20, v20.2s
     66c: 7e30d813     	faddp	s19, v0.2s
     670: 7e30d882     	faddp	s2, v4.2s
     674: 6e3fd7e0     	faddp	v0.4s, v31.4s, v31.4s
     678: 6e0c0461     	mov	v1.s[1], v3.s[0]
     67c: 7e30d8ff     	faddp	s31, v7.2s
     680: 7e30d903     	faddp	s3, v8.2s
     684: ad4c9ff0     	ldp	q16, q7, [sp, #0x190]
     688: 7e30d924     	faddp	s4, v9.2s
     68c: 6e0c0453     	mov	v19.s[1], v2.s[0]
     690: 7e30d800     	faddp	s0, v0.2s
     694: 6e3cd782     	faddp	v2.4s, v28.4s, v28.4s
     698: 6e0c057f     	mov	v31.s[1], v11.s[0]
     69c: 6e30d610     	faddp	v16.4s, v16.4s, v16.4s
     6a0: 6e27d4e7     	faddp	v7.4s, v7.4s, v7.4s
     6a4: 6e140499     	mov	v25.s[2], v4.s[0]
     6a8: 6e37d6fc     	faddp	v28.4s, v23.4s, v23.4s
     6ac: 6e3dd7b7     	faddp	v23.4s, v29.4s, v29.4s
     6b0: 6e140401     	mov	v1.s[2], v0.s[0]
     6b4: 7e30d840     	faddp	s0, v2.2s
     6b8: 6e140473     	mov	v19.s[2], v3.s[0]
     6bc: 6e1404bf     	mov	v31.s[2], v5.s[0]
     6c0: 7e30d8c2     	faddp	s2, v6.2s
     6c4: 7e30da04     	faddp	s4, v16.2s
     6c8: 6e31d625     	faddp	v5.4s, v17.4s, v17.4s
     6cc: 6e3ad750     	faddp	v16.4s, v26.4s, v26.4s
     6d0: 6e32d646     	faddp	v6.4s, v18.4s, v18.4s
     6d4: 7e30d8e3     	faddp	s3, v7.2s
     6d8: 6e36d6c7     	faddp	v7.4s, v22.4s, v22.4s
     6dc: 6e1c0401     	mov	v1.s[3], v0.s[0]
     6e0: 3dc063e0     	ldr	q0, [sp, #0x180]
     6e4: 6e1c0453     	mov	v19.s[3], v2.s[0]
     6e8: 6e1c049f     	mov	v31.s[3], v4.s[0]
     6ec: 6e20d411     	faddp	v17.4s, v0.4s, v0.4s
     6f0: 3dc057e0     	ldr	q0, [sp, #0x150]
     6f4: 7e30da08     	faddp	s8, v16.2s
     6f8: 7e30d8fa     	faddp	s26, v7.2s
     6fc: 7e30d8b6     	faddp	s22, v5.2s
     700: 3dc06fe5     	ldr	q5, [sp, #0x1b0]
     704: 6e20d412     	faddp	v18.4s, v0.4s, v0.4s
     708: 7e30d8c0     	faddp	s0, v6.2s
     70c: 6e1c0479     	mov	v25.s[3], v3.s[0]
     710: ad4b1be7     	ldp	q7, q6, [sp, #0x160]
     714: 6e25d4a5     	faddp	v5.4s, v5.4s, v5.4s
     718: ad4e8fe4     	ldp	q4, q3, [sp, #0x1d0]
     71c: 7e30da22     	faddp	s2, v17.2s
     720: 6e38d711     	faddp	v17.4s, v24.4s, v24.4s
     724: ad49c3f8     	ldp	q24, q16, [sp, #0x130]
     728: 7e30da49     	faddp	s9, v18.2s
     72c: 6e3bd772     	faddp	v18.4s, v27.4s, v27.4s
     730: 6e26d4c6     	faddp	v6.4s, v6.4s, v6.4s
     734: 6e23d463     	faddp	v3.4s, v3.4s, v3.4s
     738: 6e24d484     	faddp	v4.4s, v4.4s, v4.4s
     73c: 6e27d4e7     	faddp	v7.4s, v7.4s, v7.4s
     740: 6e38d71b     	faddp	v27.4s, v24.4s, v24.4s
     744: ad48fbf8     	ldp	q24, q30, [sp, #0x110]
     748: 6e30d610     	faddp	v16.4s, v16.4s, v16.4s
     74c: 7e30d8ad     	faddp	s13, v5.2s
     750: 7e30da31     	faddp	s17, v17.2s
     754: 7e30d8ce     	faddp	s14, v6.2s
     758: 6e0c0754     	mov	v20.s[1], v26.s[0]
     75c: 6e0c06c0     	mov	v0.s[1], v22.s[0]
     760: 6e3ed7dd     	faddp	v29.4s, v30.4s, v30.4s
     764: 6e38d71e     	faddp	v30.4s, v24.4s, v24.4s
     768: ad505bf8     	ldp	q24, q22, [sp, #0x200]
     76c: 7e30db65     	faddp	s5, v27.2s
     770: 7e30da5b     	faddp	s27, v18.2s
     774: 7e30daf2     	faddp	s18, v23.2s
     778: 6e36d6ca     	faddp	v10.4s, v22.4s, v22.4s
     77c: 7e30da0f     	faddp	s15, v16.2s
     780: 7e30dab7     	faddp	s23, v21.2s
     784: 7e30db95     	faddp	s21, v28.2s
     788: 3dc097fc     	ldr	q28, [sp, #0x250]
     78c: 6e38d70b     	faddp	v11.4s, v24.4s, v24.4s
     790: 3dc07ff8     	ldr	q24, [sp, #0x1f0]
     794: 7e30dbbd     	faddp	s29, v29.2s
     798: 7e30dbc6     	faddp	s6, v30.2s
     79c: 7e30d884     	faddp	s4, v4.2s
     7a0: 6e0c0772     	mov	v18.s[1], v27.s[0]
     7a4: ad536bfb     	ldp	q27, q26, [sp, #0x260]
     7a8: 6e38d70c     	faddp	v12.4s, v24.4s, v24.4s
     7ac: 7e30d878     	faddp	s24, v3.2s
     7b0: 7e30d8e3     	faddp	s3, v7.2s
     7b4: 7e30d947     	faddp	s7, v10.2s
     7b8: 7e30d97e     	faddp	s30, v11.2s
     7bc: 3dc0bbeb     	ldr	q11, [sp, #0x2e0]
     7c0: 6e0c0531     	mov	v17.s[1], v9.s[0]
     7c4: ad57a7ea     	ldp	q10, q9, [sp, #0x2f0]
     7c8: 6e0c07a6     	mov	v6.s[1], v29.s[0]
     7cc: 7e30d990     	faddp	s16, v12.2s
     7d0: 6e0c06f5     	mov	v21.s[1], v23.s[0]
     7d4: 6e0c0502     	mov	v2.s[1], v8.s[0]
     7d8: ad51dbf7     	ldp	q23, q22, [sp, #0x230]
     7dc: 3dc0a3e8     	ldr	q8, [sp, #0x280]
     7e0: 6e0c0704     	mov	v4.s[1], v24.s[0]
     7e4: 3dc08bf8     	ldr	q24, [sp, #0x220]
     7e8: 6e3ad75a     	faddp	v26.4s, v26.4s, v26.4s
     7ec: 6e3bd77b     	faddp	v27.4s, v27.4s, v27.4s
     7f0: 6e29d529     	faddp	v9.4s, v9.4s, v9.4s
     7f4: 6e2ad54a     	faddp	v10.4s, v10.4s, v10.4s
     7f8: 6e0c07d0     	mov	v16.s[1], v30.s[0]
     7fc: ad54f7fe     	ldp	q30, q29, [sp, #0x290]
     800: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
     804: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
     808: 6e38d718     	faddp	v24.4s, v24.4s, v24.4s
     80c: 6e3cd79c     	faddp	v28.4s, v28.4s, v28.4s
     810: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     814: 6e2bd56b     	faddp	v11.4s, v11.4s, v11.4s
     818: 6e3dd7bd     	faddp	v29.4s, v29.4s, v29.4s
     81c: 6e3ed7de     	faddp	v30.4s, v30.4s, v30.4s
     820: 6e0c05e5     	mov	v5.s[1], v15.s[0]
     824: 6e0c05c3     	mov	v3.s[1], v14.s[0]
     828: 6e0c05a7     	mov	v7.s[1], v13.s[0]
     82c: 7e30db5a     	faddp	s26, v26.2s
     830: 7e30dad6     	faddp	s22, v22.2s
     834: 7e30daf7     	faddp	s23, v23.2s
     838: 7e30db7b     	faddp	s27, v27.2s
     83c: 7e30d929     	faddp	s9, v9.2s
     840: 7e30d94a     	faddp	s10, v10.2s
     844: 7e30db18     	faddp	s24, v24.2s
     848: 7e30dbbd     	faddp	s29, v29.2s
     84c: 7e30dbde     	faddp	s30, v30.2s
     850: 7e30db9c     	faddp	s28, v28.2s
     854: 7e30d908     	faddp	s8, v8.2s
     858: 7e30d96b     	faddp	s11, v11.2s
     85c: 6e140744     	mov	v4.s[2], v26.s[0]
     860: 6e1406e5     	mov	v5.s[2], v23.s[0]
     864: 6e1406c3     	mov	v3.s[2], v22.s[0]
     868: 6e140767     	mov	v7.s[2], v27.s[0]
     86c: ad565bf7     	ldp	q23, q22, [sp, #0x2c0]
     870: 6e140554     	mov	v20.s[2], v10.s[0]
     874: ad596bfb     	ldp	q27, q26, [sp, #0x320]
     878: 6e1407d1     	mov	v17.s[2], v30.s[0]
     87c: 6e1407a2     	mov	v2.s[2], v29.s[0]
     880: ad5af7fe     	ldp	q30, q29, [sp, #0x350]
     884: 6e140520     	mov	v0.s[2], v9.s[0]
     888: ad5c27ea     	ldp	q10, q9, [sp, #0x380]
     88c: 6e140706     	mov	v6.s[2], v24.s[0]
     890: 3dc0aff8     	ldr	q24, [sp, #0x2b0]
     894: 6e140790     	mov	v16.s[2], v28.s[0]
     898: 3dc0c7fc     	ldr	q28, [sp, #0x310]
     89c: 6e140512     	mov	v18.s[2], v8.s[0]
     8a0: 3dc0d3e8     	ldr	q8, [sp, #0x340]
     8a4: 6e140575     	mov	v21.s[2], v11.s[0]
     8a8: 3dc0dfeb     	ldr	q11, [sp, #0x370]
     8ac: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
     8b0: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
     8b4: 6e38d718     	faddp	v24.4s, v24.4s, v24.4s
     8b8: 6e3ad75a     	faddp	v26.4s, v26.4s, v26.4s
     8bc: 6e3bd77b     	faddp	v27.4s, v27.4s, v27.4s
     8c0: 6e3cd79c     	faddp	v28.4s, v28.4s, v28.4s
     8c4: 6e3dd7bd     	faddp	v29.4s, v29.4s, v29.4s
     8c8: 6e3ed7de     	faddp	v30.4s, v30.4s, v30.4s
     8cc: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     8d0: 6e29d529     	faddp	v9.4s, v9.4s, v9.4s
     8d4: 6e2ad54a     	faddp	v10.4s, v10.4s, v10.4s
     8d8: 6e2bd56b     	faddp	v11.4s, v11.4s, v11.4s
     8dc: 7e30dad6     	faddp	s22, v22.2s
     8e0: 7e30daf7     	faddp	s23, v23.2s
     8e4: 7e30db18     	faddp	s24, v24.2s
     8e8: 7e30db5a     	faddp	s26, v26.2s
     8ec: 7e30db7b     	faddp	s27, v27.2s
     8f0: 7e30db9c     	faddp	s28, v28.2s
     8f4: 7e30dbbd     	faddp	s29, v29.2s
     8f8: 7e30dbde     	faddp	s30, v30.2s
     8fc: 7e30d908     	faddp	s8, v8.2s
     900: 7e30d929     	faddp	s9, v9.2s
     904: 7e30d94a     	faddp	s10, v10.2s
     908: 7e30d96b     	faddp	s11, v11.2s
     90c: 6e1c06c3     	mov	v3.s[3], v22.s[0]
     910: 6e1c0706     	mov	v6.s[3], v24.s[0]
     914: 6e1c06e5     	mov	v5.s[3], v23.s[0]
     918: 6e1c0744     	mov	v4.s[3], v26.s[0]
     91c: 6e1c0790     	mov	v16.s[3], v28.s[0]
     920: 6e1c0767     	mov	v7.s[3], v27.s[0]
     924: 6e1c07a2     	mov	v2.s[3], v29.s[0]
     928: 6e1c0512     	mov	v18.s[3], v8.s[0]
     92c: 6e1c07d1     	mov	v17.s[3], v30.s[0]
     930: 6e1c0520     	mov	v0.s[3], v9.s[0]
     934: 6e1c0575     	mov	v21.s[3], v11.s[0]
     938: 6e1c0554     	mov	v20.s[3], v10.s[0]
     93c: 54ffbcc0     	b.eq	0xd4 <sgemm_full_blocked_8x8_restrict+0xd4>
     940: cb130127     	sub	x7, x9, x19
     944: d37bea73     	lsl	x19, x19, #5
     948: aa0303f4     	mov	x20, x3
     94c: aa1003f5     	mov	x21, x16
     950: aa0103f6     	mov	x22, x1
     954: 8b1302d7     	add	x23, x22, x19
     958: 8b1302b8     	add	x24, x21, x19
     95c: f10004e7     	subs	x7, x7, #0x1
     960: ad7fdef6     	ldp	q22, q23, [x23, #-0x10]
     964: 8b130297     	add	x23, x20, x19
     968: 2d40eefa     	ldp	s26, s27, [x23, #0x4]
     96c: bc5e4318     	ldur	s24, [x24, #-0x1c]
     970: 910082d6     	add	x22, x22, #0x20
     974: 910082b5     	add	x21, x21, #0x20
     978: 91008294     	add	x20, x20, #0x20
     97c: 4f9812c1     	fmla	v1.4s, v22.4s, v24.s[0]
     980: 4f9812f3     	fmla	v19.4s, v23.4s, v24.s[0]
     984: 4f9a12d9     	fmla	v25.4s, v22.4s, v26.s[0]
     988: 4f9a12ff     	fmla	v31.4s, v23.4s, v26.s[0]
     98c: 2d41eaf8     	ldp	s24, s26, [x23, #0xc]
     990: 4f9b12c6     	fmla	v6.4s, v22.4s, v27.s[0]
     994: 4f9b12e5     	fmla	v5.4s, v23.4s, v27.s[0]
     998: 4f9812c3     	fmla	v3.4s, v22.4s, v24.s[0]
     99c: 4f9812f0     	fmla	v16.4s, v23.4s, v24.s[0]
     9a0: 2d42eef8     	ldp	s24, s27, [x23, #0x14]
     9a4: 4f9a12c7     	fmla	v7.4s, v22.4s, v26.s[0]
     9a8: 4f9a12e4     	fmla	v4.4s, v23.4s, v26.s[0]
     9ac: bd40031a     	ldr	s26, [x24]
     9b0: 4f9812d2     	fmla	v18.4s, v22.4s, v24.s[0]
     9b4: 4f9812f1     	fmla	v17.4s, v23.4s, v24.s[0]
     9b8: 4f9b12c2     	fmla	v2.4s, v22.4s, v27.s[0]
     9bc: 4f9b12f5     	fmla	v21.4s, v23.4s, v27.s[0]
     9c0: 4f9a12d4     	fmla	v20.4s, v22.4s, v26.s[0]
     9c4: 4f9a12e0     	fmla	v0.4s, v23.4s, v26.s[0]
     9c8: 54fffc61     	b.ne	0x954 <sgemm_full_blocked_8x8_restrict+0x954>
     9cc: 17fffdc2     	b	0xd4 <sgemm_full_blocked_8x8_restrict+0xd4>
     9d0: 910e83ff     	add	sp, sp, #0x3a0
     9d4: a9474ff4     	ldp	x20, x19, [sp, #0x70]
     9d8: f94023fd     	ldr	x29, [sp, #0x40]
     9dc: a94657f6     	ldp	x22, x21, [sp, #0x60]
     9e0: a9455ff8     	ldp	x24, x23, [sp, #0x50]
     9e4: 6d4323e9     	ldp	d9, d8, [sp, #0x30]
     9e8: 6d422beb     	ldp	d11, d10, [sp, #0x20]
     9ec: 6d4133ed     	ldp	d13, d12, [sp, #0x10]
     9f0: 6cc83bef     	ldp	d15, d14, [sp], #0x80
     9f4: d65f03c0     	ret
