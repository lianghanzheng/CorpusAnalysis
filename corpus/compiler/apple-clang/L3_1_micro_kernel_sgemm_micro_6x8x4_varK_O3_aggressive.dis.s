
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_6x8x4_varK>:
       0: 6dbb3bef     	stp	d15, d14, [sp, #-0x50]!
       4: 6d0133ed     	stp	d13, d12, [sp, #0x10]
       8: 6d022beb     	stp	d11, d10, [sp, #0x20]
       c: 6d0323e9     	stp	d9, d8, [sp, #0x30]
      10: f90023fd     	str	x29, [sp, #0x40]
      14: d10b43ff     	sub	sp, sp, #0x2d0
      18: 7100041f     	cmp	w0, #0x1
      1c: 5400024b     	b.lt	0x64 <sgemm_micro_6x8x4_varK+0x64>
      20: 71000c1f     	cmp	w0, #0x3
      24: 2a0003e8     	mov	w8, w0
      28: 54000388     	b.hi	0x98 <sgemm_micro_6x8x4_varK+0x98>
      2c: 6f00e40b     	movi	v11.2d, #0000000000000000
      30: 6f00e400     	movi	v0.2d, #0000000000000000
      34: aa1f03e9     	mov	x9, xzr
      38: 6f00e402     	movi	v2.2d, #0000000000000000
      3c: 6f00e404     	movi	v4.2d, #0000000000000000
      40: 6f00e406     	movi	v6.2d, #0000000000000000
      44: 6f00e401     	movi	v1.2d, #0000000000000000
      48: 6f00e410     	movi	v16.2d, #0000000000000000
      4c: 6f00e407     	movi	v7.2d, #0000000000000000
      50: 6f00e403     	movi	v3.2d, #0000000000000000
      54: 6f00e412     	movi	v18.2d, #0000000000000000
      58: 6f00e411     	movi	v17.2d, #0000000000000000
      5c: 6f00e405     	movi	v5.2d, #0000000000000000
      60: 14000197     	b	0x6bc <sgemm_micro_6x8x4_varK+0x6bc>
      64: 6f00e40b     	movi	v11.2d, #0000000000000000
      68: 6f00e400     	movi	v0.2d, #0000000000000000
      6c: 6f00e402     	movi	v2.2d, #0000000000000000
      70: 6f00e404     	movi	v4.2d, #0000000000000000
      74: 6f00e406     	movi	v6.2d, #0000000000000000
      78: 6f00e401     	movi	v1.2d, #0000000000000000
      7c: 6f00e410     	movi	v16.2d, #0000000000000000
      80: 6f00e407     	movi	v7.2d, #0000000000000000
      84: 6f00e403     	movi	v3.2d, #0000000000000000
      88: 6f00e412     	movi	v18.2d, #0000000000000000
      8c: 6f00e411     	movi	v17.2d, #0000000000000000
      90: 6f00e405     	movi	v5.2d, #0000000000000000
      94: 140001a7     	b	0x730 <sgemm_micro_6x8x4_varK+0x730>
      98: 6f00e400     	movi	v0.2d, #0000000000000000
      9c: 6f00e40b     	movi	v11.2d, #0000000000000000
      a0: 927e7109     	and	x9, x8, #0x7ffffffc
      a4: 6f00e40e     	movi	v14.2d, #0000000000000000
      a8: 6f00e415     	movi	v21.2d, #0000000000000000
      ac: aa0903ea     	mov	x10, x9
      b0: 6f00e416     	movi	v22.2d, #0000000000000000
      b4: 6f00e413     	movi	v19.2d, #0000000000000000
      b8: aa0103eb     	mov	x11, x1
      bc: 6f00e417     	movi	v23.2d, #0000000000000000
      c0: 6f00e40c     	movi	v12.2d, #0000000000000000
      c4: aa0203ec     	mov	x12, x2
      c8: 6f00e40d     	movi	v13.2d, #0000000000000000
      cc: 6f00e412     	movi	v18.2d, #0000000000000000
      d0: ad0683e0     	stp	q0, q0, [sp, #0xd0]
      d4: 6f00e418     	movi	v24.2d, #0000000000000000
      d8: 6f00e40f     	movi	v15.2d, #0000000000000000
      dc: 3d808be0     	str	q0, [sp, #0x220]
      e0: 6f00e419     	movi	v25.2d, #0000000000000000
      e4: 6f00e41b     	movi	v27.2d, #0000000000000000
      e8: ad0783e0     	stp	q0, q0, [sp, #0xf0]
      ec: 6f00e41d     	movi	v29.2d, #0000000000000000
      f0: 6f00e41f     	movi	v31.2d, #0000000000000000
      f4: ad0883e0     	stp	q0, q0, [sp, #0x110]
      f8: 6f00e41a     	movi	v26.2d, #0000000000000000
      fc: 6f00e409     	movi	v9.2d, #0000000000000000
     100: ad0983e0     	stp	q0, q0, [sp, #0x130]
     104: 6f00e40a     	movi	v10.2d, #0000000000000000
     108: ad0a83e0     	stp	q0, q0, [sp, #0x150]
     10c: ad0b83e0     	stp	q0, q0, [sp, #0x170]
     110: ad0c83e0     	stp	q0, q0, [sp, #0x190]
     114: ad0d83e0     	stp	q0, q0, [sp, #0x1b0]
     118: ad0e83e0     	stp	q0, q0, [sp, #0x1d0]
     11c: ad0f83e0     	stp	q0, q0, [sp, #0x1f0]
     120: ad1183e0     	stp	q0, q0, [sp, #0x230]
     124: ad1283e0     	stp	q0, q0, [sp, #0x250]
     128: ad1383e0     	stp	q0, q0, [sp, #0x270]
     12c: ad1483e0     	stp	q0, q0, [sp, #0x290]
     130: 3d8087e0     	str	q0, [sp, #0x210]
     134: ad400163     	ldp	q3, q0, [x11]
     138: 4eb31e61     	mov	v1.16b, v19.16b
     13c: ad404188     	ldp	q8, q16, [x12]
     140: f100114a     	subs	x10, x10, #0x4
     144: ad00d7e9     	stp	q9, q21, [sp, #0x10]
     148: ad01dff6     	stp	q22, q23, [sp, #0x30]
     14c: 4eae1dd6     	mov	v22.16b, v14.16b
     150: 4ea31c6e     	mov	v14.16b, v3.16b
     154: ad02eff2     	stp	q18, q27, [sp, #0x50]
     158: ad03ebff     	stp	q31, q26, [sp, #0x70]
     15c: ad437d86     	ldp	q6, q31, [x12, #0x60]
     160: ad04f7ea     	stp	q10, q29, [sp, #0x90]
     164: ad417567     	ldp	q7, q29, [x11, #0x20]
     168: ad42299b     	ldp	q27, q10, [x12, #0x40]
     16c: ad05b7ef     	stp	q15, q13, [sp, #0xb0]
     170: ad15b3f9     	stp	q25, q12, [sp, #0x2b0]
     174: 4e836819     	trn2	v25.4s, v0.4s, v3.4s
     178: 6e0c440e     	mov	v14.s[1], v0.s[2]
     17c: 4e9d1bbc     	uzp1	v28.4s, v29.4s, v29.4s
     180: ad426964     	ldp	q4, q26, [x11, #0x40]
     184: 4e863b71     	zip1	v17.4s, v27.4s, v6.4s
     188: ad41319e     	ldp	q30, q12, [x12, #0x20]
     18c: 3d8003e0     	str	q0, [sp]
     190: 4eb81f00     	mov	v0.16b, v24.16b
     194: 4eab1d78     	mov	v24.16b, v11.16b
     198: 6e03232f     	ext	v15.16b, v25.16b, v3.16b, #0x4
     19c: 4e9f394b     	zip1	v11.4s, v10.4s, v31.4s
     1a0: 4e867b75     	zip2	v21.4s, v27.4s, v6.4s
     1a4: 4e842b8d     	trn1	v13.4s, v28.4s, v4.4s
     1a8: 4e9e3919     	zip1	v25.4s, v8.4s, v30.4s
     1ac: 4e9e5902     	uzp2	v2.4s, v8.4s, v30.4s
     1b0: 6e11437c     	ext	v28.16b, v27.16b, v17.16b, #0x8
     1b4: 4e9e6905     	trn2	v5.4s, v8.4s, v30.4s
     1b8: 6e1c44db     	mov	v27.s[3], v6.s[2]
     1bc: 4ea41c89     	mov	v9.16b, v4.16b
     1c0: 4e871877     	uzp1	v23.4s, v3.4s, v7.4s
     1c4: 4e9f7953     	zip2	v19.4s, v10.4s, v31.4s
     1c8: 4e8c7a14     	zip2	v20.4s, v16.4s, v12.4s
     1cc: 4e8c5a12     	uzp2	v18.4s, v16.4s, v12.4s
     1d0: 9102018c     	add	x12, x12, #0x80
     1d4: 6e1845ae     	mov	v14.d[1], v13.d[1]
     1d8: 4e8c6a0d     	trn2	v13.4s, v16.4s, v12.4s
     1dc: 9101816b     	add	x11, x11, #0x60
     1e0: 6e184799     	mov	v25.d[1], v28.d[1]
     1e4: 4e9e791c     	zip2	v28.4s, v8.4s, v30.4s
     1e8: 4e885848     	uzp2	v8.4s, v2.4s, v8.4s
     1ec: 4e8c3a1e     	zip1	v30.4s, v16.4s, v12.4s
     1f0: 6e0b4142     	ext	v2.16b, v10.16b, v11.16b, #0x8
     1f4: 6e1c47ea     	mov	v10.s[3], v31.s[2]
     1f8: 4ea71cff     	mov	v31.16b, v7.16b
     1fc: 6e1427a9     	mov	v9.s[2], v29.s[1]
     200: 4e977866     	zip2	v6.4s, v3.4s, v23.4s
     204: 6e184625     	mov	v5.d[1], v17.d[1]
     208: 4ea01c11     	mov	v17.16b, v0.16b
     20c: 6e1a43a0     	ext	v0.16b, v29.16b, v26.16b, #0x8
     210: 6e18477c     	mov	v28.d[1], v27.d[1]
     214: 6e1846a8     	mov	v8.d[1], v21.d[1]
     218: 4e905a4c     	uzp2	v12.4s, v18.4s, v16.4s
     21c: 6e18445e     	mov	v30.d[1], v2.d[1]
     220: 4ebd1fa2     	mov	v2.16b, v29.16b
     224: 6e04647f     	mov	v31.s[0], v3.s[3]
     228: 3dc08be3     	ldr	q3, [sp, #0x220]
     22c: 6e18452f     	mov	v15.d[1], v9.d[1]
     230: 6e184554     	mov	v20.d[1], v10.d[1]
     234: 4e807ba0     	zip2	v0.4s, v29.4s, v0.4s
     238: 6e18456d     	mov	v13.d[1], v11.d[1]
     23c: 4eb81f0b     	mov	v11.16b, v24.16b
     240: 6e1c0742     	mov	v2.s[3], v26.s[0]
     244: 4e2ecf83     	fmla	v3.4s, v28.4s, v14.4s
     248: 6e18466c     	mov	v12.d[1], v19.d[1]
     24c: 3dc003f8     	ldr	q24, [sp]
     250: 4ea11c33     	mov	v19.16b, v1.16b
     254: 3dc03be1     	ldr	q1, [sp, #0xe0]
     258: ad40d7e9     	ldp	q9, q21, [sp, #0x10]
     25c: 3dc01bfb     	ldr	q27, [sp, #0x60]
     260: 6e18441f     	mov	v31.d[1], v0.d[1]
     264: 4e2ecf21     	fmla	v1.4s, v25.4s, v14.4s
     268: 6e184446     	mov	v6.d[1], v2.d[1]
     26c: 3dc07fe2     	ldr	q2, [sp, #0x1f0]
     270: 3d808be3     	str	q3, [sp, #0x220]
     274: ad548fe0     	ldp	q0, q3, [sp, #0x290]
     278: 4e2fcd00     	fmla	v0.4s, v8.4s, v15.4s
     27c: 4e2ecd96     	fmla	v22.4s, v12.4s, v14.4s
     280: 4e2fcf82     	fmla	v2.4s, v28.4s, v15.4s
     284: ad44f7ea     	ldp	q10, q29, [sp, #0x90]
     288: 4e2ecd03     	fmla	v3.4s, v8.4s, v14.4s
     28c: 3d803be1     	str	q1, [sp, #0xe0]
     290: 3dc037e1     	ldr	q1, [sp, #0xd0]
     294: 4e3fcfc9     	fmla	v9.4s, v30.4s, v31.4s
     298: 4e2fcf35     	fmla	v21.4s, v25.4s, v15.4s
     29c: ad148fe0     	stp	q0, q3, [sp, #0x290]
     2a0: 4eb81f00     	mov	v0.16b, v24.16b
     2a4: 4e2ecca1     	fmla	v1.4s, v5.4s, v14.4s
     2a8: 3d807fe2     	str	q2, [sp, #0x1f0]
     2ac: 3dc05fe2     	ldr	q2, [sp, #0x170]
     2b0: 4e3fccaa     	fmla	v10.4s, v5.4s, v31.4s
     2b4: 3dc083e3     	ldr	q3, [sp, #0x200]
     2b8: 4e2ecdab     	fmla	v11.4s, v13.4s, v14.4s
     2bc: 4e2fce82     	fmla	v2.4s, v20.4s, v15.4s
     2c0: 6e0c44e0     	mov	v0.s[1], v7.s[2]
     2c4: 4e2fcfd3     	fmla	v19.4s, v30.4s, v15.4s
     2c8: 4e2ece83     	fmla	v3.4s, v20.4s, v14.4s
     2cc: 3d8037e1     	str	q1, [sp, #0xd0]
     2d0: ad47c3e1     	ldp	q1, q16, [sp, #0xf0]
     2d4: ad424bf7     	ldp	q23, q18, [sp, #0x40]
     2d8: 4e2ecfc1     	fmla	v1.4s, v30.4s, v14.4s
     2dc: 4eb61ece     	mov	v14.16b, v22.16b
     2e0: 3dc00ff6     	ldr	q22, [sp, #0x30]
     2e4: 3d805fe2     	str	q2, [sp, #0x170]
     2e8: 3dc087e2     	ldr	q2, [sp, #0x210]
     2ec: 3d8083e3     	str	q3, [sp, #0x200]
     2f0: 4e841883     	uzp1	v3.4s, v4.4s, v4.4s
     2f4: 4e2fccb6     	fmla	v22.4s, v5.4s, v15.4s
     2f8: 4e2fcd82     	fmla	v2.4s, v12.4s, v15.4s
     2fc: 4e2fcdb7     	fmla	v23.4s, v13.4s, v15.4s
     300: 3dc02fef     	ldr	q15, [sp, #0xb0]
     304: 3d803fe1     	str	q1, [sp, #0xf0]
     308: 4e9868e1     	trn2	v1.4s, v7.4s, v24.4s
     30c: 3d8087e2     	str	q2, [sp, #0x210]
     310: 4e9a2862     	trn1	v2.4s, v3.4s, v26.4s
     314: 3dc057e3     	ldr	q3, [sp, #0x150]
     318: 6e14249a     	mov	v26.s[2], v4.s[1]
     31c: 6e182021     	ext	v1.16b, v1.16b, v24.16b, #0x4
     320: 4e26cf23     	fmla	v3.4s, v25.4s, v6.4s
     324: 6e184440     	mov	v0.d[1], v2.d[1]
     328: 3dc067e2     	ldr	q2, [sp, #0x190]
     32c: 6e184741     	mov	v1.d[1], v26.d[1]
     330: 4e26ce82     	fmla	v2.4s, v20.4s, v6.4s
     334: 3d8057e3     	str	q3, [sp, #0x150]
     338: 3dc053e3     	ldr	q3, [sp, #0x140]
     33c: 4e26cca3     	fmla	v3.4s, v5.4s, v6.4s
     340: 4e20cfdd     	fmla	v29.4s, v30.4s, v0.4s
     344: 4e20cdbb     	fmla	v27.4s, v13.4s, v0.4s
     348: 4e21cfd1     	fmla	v17.4s, v30.4s, v1.4s
     34c: 3d8067e2     	str	q2, [sp, #0x190]
     350: 3dc093e2     	ldr	q2, [sp, #0x240]
     354: 4e21cdb2     	fmla	v18.4s, v13.4s, v1.4s
     358: 4e21ccb0     	fmla	v16.4s, v5.4s, v1.4s
     35c: 4e21cd0f     	fmla	v15.4s, v8.4s, v1.4s
     360: 4e26cd82     	fmla	v2.4s, v12.4s, v6.4s
     364: 3d8053e3     	str	q3, [sp, #0x140]
     368: 3dc063e3     	ldr	q3, [sp, #0x180]
     36c: 4eb11e38     	mov	v24.16b, v17.16b
     370: 4e26cf83     	fmla	v3.4s, v28.4s, v6.4s
     374: 3d8043f0     	str	q16, [sp, #0x100]
     378: 3d8093e2     	str	q2, [sp, #0x240]
     37c: 3dc05be2     	ldr	q2, [sp, #0x160]
     380: 4e3fcf22     	fmla	v2.4s, v25.4s, v31.4s
     384: 3d8063e3     	str	q3, [sp, #0x180]
     388: 3dc08fe3     	ldr	q3, [sp, #0x230]
     38c: 4e26cd03     	fmla	v3.4s, v8.4s, v6.4s
     390: 3d805be2     	str	q2, [sp, #0x160]
     394: 3dc06be2     	ldr	q2, [sp, #0x1a0]
     398: 4e3fcf82     	fmla	v2.4s, v28.4s, v31.4s
     39c: 3d808fe3     	str	q3, [sp, #0x230]
     3a0: 3dc04fe3     	ldr	q3, [sp, #0x130]
     3a4: 4e26cfc3     	fmla	v3.4s, v30.4s, v6.4s
     3a8: 3d806be2     	str	q2, [sp, #0x1a0]
     3ac: 3dc097e2     	ldr	q2, [sp, #0x250]
     3b0: 4e3fcd02     	fmla	v2.4s, v8.4s, v31.4s
     3b4: 3d804fe3     	str	q3, [sp, #0x130]
     3b8: 3dc04be3     	ldr	q3, [sp, #0x120]
     3bc: 4e26cda3     	fmla	v3.4s, v13.4s, v6.4s
     3c0: 3d8097e2     	str	q2, [sp, #0x250]
     3c4: 3dc047e2     	ldr	q2, [sp, #0x110]
     3c8: 4e3fcda2     	fmla	v2.4s, v13.4s, v31.4s
     3cc: 3dc033ed     	ldr	q13, [sp, #0xc0]
     3d0: ad088fe2     	stp	q2, q3, [sp, #0x110]
     3d4: 4e21ce8d     	fmla	v13.4s, v20.4s, v1.4s
     3d8: 3dc06fe2     	ldr	q2, [sp, #0x1b0]
     3dc: 4e3fce82     	fmla	v2.4s, v20.4s, v31.4s
     3e0: 3d806fe2     	str	q2, [sp, #0x1b0]
     3e4: 3dc09be2     	ldr	q2, [sp, #0x260]
     3e8: 4e3fcd82     	fmla	v2.4s, v12.4s, v31.4s
     3ec: ad43ebff     	ldp	q31, q26, [sp, #0x70]
     3f0: 4e20cf3a     	fmla	v26.4s, v25.4s, v0.4s
     3f4: 4e20ccbf     	fmla	v31.4s, v5.4s, v0.4s
     3f8: 3d809be2     	str	q2, [sp, #0x260]
     3fc: 3dc073e2     	ldr	q2, [sp, #0x1c0]
     400: 4e20cf82     	fmla	v2.4s, v28.4s, v0.4s
     404: 3d8073e2     	str	q2, [sp, #0x1c0]
     408: 3dc09fe2     	ldr	q2, [sp, #0x270]
     40c: 4e20cd02     	fmla	v2.4s, v8.4s, v0.4s
     410: 3d809fe2     	str	q2, [sp, #0x270]
     414: 3dc077e2     	ldr	q2, [sp, #0x1d0]
     418: 4e20ce82     	fmla	v2.4s, v20.4s, v0.4s
     41c: 3d8077e2     	str	q2, [sp, #0x1d0]
     420: 3dc0a3e2     	ldr	q2, [sp, #0x280]
     424: 4e20cd82     	fmla	v2.4s, v12.4s, v0.4s
     428: 3dc0afe0     	ldr	q0, [sp, #0x2b0]
     42c: 4e21cf20     	fmla	v0.4s, v25.4s, v1.4s
     430: 3d80a3e2     	str	q2, [sp, #0x280]
     434: 3d80afe0     	str	q0, [sp, #0x2b0]
     438: 3dc07be0     	ldr	q0, [sp, #0x1e0]
     43c: 4e21cf80     	fmla	v0.4s, v28.4s, v1.4s
     440: 3d807be0     	str	q0, [sp, #0x1e0]
     444: ad5583f9     	ldp	q25, q0, [sp, #0x2b0]
     448: 4e21cd80     	fmla	v0.4s, v12.4s, v1.4s
     44c: 3d80b3e0     	str	q0, [sp, #0x2c0]
     450: 3dc0b3ec     	ldr	q12, [sp, #0x2c0]
     454: 54ffe701     	b.ne	0x134 <sgemm_micro_6x8x4_varK+0x134>
     458: ad4683e1     	ldp	q1, q0, [sp, #0xd0]
     45c: 6e2bd563     	faddp	v3.4s, v11.4s, v11.4s
     460: 3dc03fe2     	ldr	q2, [sp, #0xf0]
     464: 6e35d6a4     	faddp	v4.4s, v21.4s, v21.4s
     468: 6e33d666     	faddp	v6.4s, v19.4s, v19.4s
     46c: 6e37d6e7     	faddp	v7.4s, v23.4s, v23.4s
     470: 6e32d650     	faddp	v16.4s, v18.4s, v18.4s
     474: 6e36d6c5     	faddp	v5.4s, v22.4s, v22.4s
     478: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     47c: 6e22d442     	faddp	v2.4s, v2.4s, v2.4s
     480: eb08013f     	cmp	x9, x8
     484: 6e38d711     	faddp	v17.4s, v24.4s, v24.4s
     488: 6e21d421     	faddp	v1.4s, v1.4s, v1.4s
     48c: 7e30d877     	faddp	s23, v3.2s
     490: 6e3ad743     	faddp	v3.4s, v26.4s, v26.4s
     494: 6e29d53c     	faddp	v28.4s, v9.4s, v9.4s
     498: 6e3bd768     	faddp	v8.4s, v27.4s, v27.4s
     49c: 7e30d8f5     	faddp	s21, v7.2s
     4a0: 7e30da13     	faddp	s19, v16.2s
     4a4: 7e30d8b6     	faddp	s22, v5.2s
     4a8: 7e30d80b     	faddp	s11, v0.2s
     4ac: 3dc043e0     	ldr	q0, [sp, #0x100]
     4b0: 6e3dd7a9     	faddp	v9.4s, v29.4s, v29.4s
     4b4: 7e30da25     	faddp	s5, v17.2s
     4b8: 6e39d731     	faddp	v17.4s, v25.4s, v25.4s
     4bc: ad4ae7f4     	ldp	q20, q25, [sp, #0x150]
     4c0: 6e20d412     	faddp	v18.4s, v0.4s, v0.4s
     4c4: 7e30d840     	faddp	s0, v2.2s
     4c8: 7e30d882     	faddp	s2, v4.2s
     4cc: 7e30d8c4     	faddp	s4, v6.2s
     4d0: ad489fe6     	ldp	q6, q7, [sp, #0x110]
     4d4: 7e30d838     	faddp	s24, v1.2s
     4d8: 6e3fd7e1     	faddp	v1.4s, v31.4s, v31.4s
     4dc: 6e34d69a     	faddp	v26.4s, v20.4s, v20.4s
     4e0: 6e2ad55e     	faddp	v30.4s, v10.4s, v10.4s
     4e4: 7e30d863     	faddp	s3, v3.2s
     4e8: 7e30da54     	faddp	s20, v18.2s
     4ec: ad49cbf0     	ldp	q16, q18, [sp, #0x130]
     4f0: 6e26d4c6     	faddp	v6.4s, v6.4s, v6.4s
     4f4: 6e27d4e7     	faddp	v7.4s, v7.4s, v7.4s
     4f8: 6e39d73f     	faddp	v31.4s, v25.4s, v25.4s
     4fc: 7e30d839     	faddp	s25, v1.2s
     500: 7e30da31     	faddp	s17, v17.2s
     504: 6e0c06e0     	mov	v0.s[1], v23.s[0]
     508: 6e32d652     	faddp	v18.4s, v18.4s, v18.4s
     50c: 6e30d610     	faddp	v16.4s, v16.4s, v16.4s
     510: 6e0c06c2     	mov	v2.s[1], v22.s[0]
     514: ad4c5bf7     	ldp	q23, q22, [sp, #0x180]
     518: 6e0c06a4     	mov	v4.s[1], v21.s[0]
     51c: 7e30d8db     	faddp	s27, v6.2s
     520: 7e30db46     	faddp	s6, v26.2s
     524: 7e30d91a     	faddp	s26, v8.2s
     528: 7e30d8fd     	faddp	s29, v7.2s
     52c: 7e30db87     	faddp	s7, v28.2s
     530: 6e0c0723     	mov	v3.s[1], v25.s[0]
     534: 7e30da4a     	faddp	s10, v18.2s
     538: 7e30d932     	faddp	s18, v9.2s
     53c: 7e30da01     	faddp	s1, v16.2s
     540: 6e0c0691     	mov	v17.s[1], v20.s[0]
     544: ad4fd3f5     	ldp	q21, q20, [sp, #0x1f0]
     548: 7e30dbdc     	faddp	s28, v30.2s
     54c: 6e0c0665     	mov	v5.s[1], v19.s[0]
     550: 3dc08bf3     	ldr	q19, [sp, #0x220]
     554: 7e30dbf0     	faddp	s16, v31.2s
     558: 6e0c070b     	mov	v11.s[1], v24.s[0]
     55c: 3dc05ff8     	ldr	q24, [sp, #0x170]
     560: 6e0c0752     	mov	v18.s[1], v26.s[0]
     564: ad4de7fa     	ldp	q26, q25, [sp, #0x1b0]
     568: 6e0c07a1     	mov	v1.s[1], v29.s[0]
     56c: ad4ef7fe     	ldp	q30, q29, [sp, #0x1d0]
     570: 6e0c0767     	mov	v7.s[1], v27.s[0]
     574: 3dc06bfb     	ldr	q27, [sp, #0x1a0]
     578: 6e33d673     	faddp	v19.4s, v19.4s, v19.4s
     57c: 6e35d6b5     	faddp	v21.4s, v21.4s, v21.4s
     580: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
     584: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
     588: 6e39d739     	faddp	v25.4s, v25.4s, v25.4s
     58c: 6e3ad75a     	faddp	v26.4s, v26.4s, v26.4s
     590: 6e38d718     	faddp	v24.4s, v24.4s, v24.4s
     594: 6e3bd77b     	faddp	v27.4s, v27.4s, v27.4s
     598: 6e3ed7de     	faddp	v30.4s, v30.4s, v30.4s
     59c: 6e0c0790     	mov	v16.s[1], v28.s[0]
     5a0: 6e34d694     	faddp	v20.4s, v20.4s, v20.4s
     5a4: 6e2dd5bc     	faddp	v28.4s, v13.4s, v13.4s
     5a8: 6e3dd7bd     	faddp	v29.4s, v29.4s, v29.4s
     5ac: 6e0c0546     	mov	v6.s[1], v10.s[0]
     5b0: 7e30da73     	faddp	s19, v19.2s
     5b4: 7e30dab5     	faddp	s21, v21.2s
     5b8: 7e30dad6     	faddp	s22, v22.2s
     5bc: 7e30daf7     	faddp	s23, v23.2s
     5c0: 7e30db39     	faddp	s25, v25.2s
     5c4: 7e30db5a     	faddp	s26, v26.2s
     5c8: 7e30db18     	faddp	s24, v24.2s
     5cc: 7e30db7b     	faddp	s27, v27.2s
     5d0: 7e30dbde     	faddp	s30, v30.2s
     5d4: 7e30da94     	faddp	s20, v20.2s
     5d8: 7e30db9c     	faddp	s28, v28.2s
     5dc: 7e30dbbd     	faddp	s29, v29.2s
     5e0: 6e14066b     	mov	v11.s[2], v19.s[0]
     5e4: 6e1406a2     	mov	v2.s[2], v21.s[0]
     5e8: ad54cff5     	ldp	q21, q19, [sp, #0x290]
     5ec: 6e1406e6     	mov	v6.s[2], v23.s[0]
     5f0: 6e1406c1     	mov	v1.s[2], v22.s[0]
     5f4: ad51dbf7     	ldp	q23, q22, [sp, #0x230]
     5f8: 6e140747     	mov	v7.s[2], v26.s[0]
     5fc: 6e140723     	mov	v3.s[2], v25.s[0]
     600: 6e140704     	mov	v4.s[2], v24.s[0]
     604: ad5367fa     	ldp	q26, q25, [sp, #0x260]
     608: 3dc087f8     	ldr	q24, [sp, #0x210]
     60c: 6e140770     	mov	v16.s[2], v27.s[0]
     610: 3dc097fb     	ldr	q27, [sp, #0x250]
     614: 6e1407d2     	mov	v18.s[2], v30.s[0]
     618: 3dc0a3fe     	ldr	q30, [sp, #0x280]
     61c: 6e140680     	mov	v0.s[2], v20.s[0]
     620: 6e1407b1     	mov	v17.s[2], v29.s[0]
     624: 6e140785     	mov	v5.s[2], v28.s[0]
     628: 6e33d673     	faddp	v19.4s, v19.4s, v19.4s
     62c: 6e2ed5d4     	faddp	v20.4s, v14.4s, v14.4s
     630: 6e35d6b5     	faddp	v21.4s, v21.4s, v21.4s
     634: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
     638: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
     63c: 6e38d718     	faddp	v24.4s, v24.4s, v24.4s
     640: 6e39d739     	faddp	v25.4s, v25.4s, v25.4s
     644: 6e3ad75a     	faddp	v26.4s, v26.4s, v26.4s
     648: 6e3bd77b     	faddp	v27.4s, v27.4s, v27.4s
     64c: 6e2cd59c     	faddp	v28.4s, v12.4s, v12.4s
     650: 6e2fd5fd     	faddp	v29.4s, v15.4s, v15.4s
     654: 6e3ed7de     	faddp	v30.4s, v30.4s, v30.4s
     658: 7e30da73     	faddp	s19, v19.2s
     65c: 7e30da94     	faddp	s20, v20.2s
     660: 7e30dab5     	faddp	s21, v21.2s
     664: 7e30dad6     	faddp	s22, v22.2s
     668: 7e30daf7     	faddp	s23, v23.2s
     66c: 7e30db18     	faddp	s24, v24.2s
     670: 7e30db39     	faddp	s25, v25.2s
     674: 7e30db5a     	faddp	s26, v26.2s
     678: 7e30db7b     	faddp	s27, v27.2s
     67c: 7e30db9c     	faddp	s28, v28.2s
     680: 7e30dbbd     	faddp	s29, v29.2s
     684: 7e30dbde     	faddp	s30, v30.2s
     688: 6e1c066b     	mov	v11.s[3], v19.s[0]
     68c: 6e1c0680     	mov	v0.s[3], v20.s[0]
     690: 6e1c06a2     	mov	v2.s[3], v21.s[0]
     694: 6e1c06e6     	mov	v6.s[3], v23.s[0]
     698: 6e1c06c1     	mov	v1.s[3], v22.s[0]
     69c: 6e1c0704     	mov	v4.s[3], v24.s[0]
     6a0: 6e1c0747     	mov	v7.s[3], v26.s[0]
     6a4: 6e1c0723     	mov	v3.s[3], v25.s[0]
     6a8: 6e1c0770     	mov	v16.s[3], v27.s[0]
     6ac: 6e1c07b1     	mov	v17.s[3], v29.s[0]
     6b0: 6e1c0785     	mov	v5.s[3], v28.s[0]
     6b4: 6e1c07d2     	mov	v18.s[3], v30.s[0]
     6b8: 540003c0     	b.eq	0x730 <sgemm_micro_6x8x4_varK+0x730>
     6bc: 5280030a     	mov	w10, #0x18              // =24
     6c0: 8b09144b     	add	x11, x2, x9, lsl #5
     6c4: cb090108     	sub	x8, x8, x9
     6c8: 9baa052a     	umaddl	x10, w9, w10, x1
     6cc: 91004169     	add	x9, x11, #0x10
     6d0: 9100314a     	add	x10, x10, #0xc
     6d4: aa0a03eb     	mov	x11, x10
     6d8: 2d7ed153     	ldp	s19, s20, [x10, #-0xc]
     6dc: bc5fc155     	ldur	s21, [x10, #-0x4]
     6e0: 4ddfc976     	ld1r	{ v22.4s }, [x11], #4
     6e4: ad7fe137     	ldp	q23, q24, [x9, #-0x10]
     6e8: f1000508     	subs	x8, x8, #0x1
     6ec: 91008129     	add	x9, x9, #0x20
     6f0: 4f9312eb     	fmla	v11.4s, v23.4s, v19.s[0]
     6f4: 4f931300     	fmla	v0.4s, v24.4s, v19.s[0]
     6f8: bd400173     	ldr	s19, [x11]
     6fc: 4f9412e2     	fmla	v2.4s, v23.4s, v20.s[0]
     700: 4f941304     	fmla	v4.4s, v24.4s, v20.s[0]
     704: bd400954     	ldr	s20, [x10, #0x8]
     708: 4f9512e6     	fmla	v6.4s, v23.4s, v21.s[0]
     70c: 4f951301     	fmla	v1.4s, v24.4s, v21.s[0]
     710: 9100614a     	add	x10, x10, #0x18
     714: 4e36cef0     	fmla	v16.4s, v23.4s, v22.4s
     718: 4e36cf07     	fmla	v7.4s, v24.4s, v22.4s
     71c: 4f9312e3     	fmla	v3.4s, v23.4s, v19.s[0]
     720: 4f931312     	fmla	v18.4s, v24.4s, v19.s[0]
     724: 4f9412f1     	fmla	v17.4s, v23.4s, v20.s[0]
     728: 4f941305     	fmla	v5.4s, v24.4s, v20.s[0]
     72c: 54fffd41     	b.ne	0x6d4 <sgemm_micro_6x8x4_varK+0x6d4>
     730: ad00006b     	stp	q11, q0, [x3]
     734: ad011062     	stp	q2, q4, [x3, #0x20]
     738: ad020466     	stp	q6, q1, [x3, #0x40]
     73c: ad031c70     	stp	q16, q7, [x3, #0x60]
     740: ad044863     	stp	q3, q18, [x3, #0x80]
     744: ad051471     	stp	q17, q5, [x3, #0xa0]
     748: 910b43ff     	add	sp, sp, #0x2d0
     74c: 6d4323e9     	ldp	d9, d8, [sp, #0x30]
     750: f94023fd     	ldr	x29, [sp, #0x40]
     754: 6d422beb     	ldp	d11, d10, [sp, #0x20]
     758: 6d4133ed     	ldp	d13, d12, [sp, #0x10]
     75c: 6cc53bef     	ldp	d15, d14, [sp], #0x50
     760: d65f03c0     	ret
