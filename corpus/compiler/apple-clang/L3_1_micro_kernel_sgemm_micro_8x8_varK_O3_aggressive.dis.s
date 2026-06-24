
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_8x8_varK>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400038b     	b.lt	0x74 <sgemm_micro_8x8_varK+0x74>
       8: 6dbb3bef     	stp	d15, d14, [sp, #-0x50]!
       c: 6d0133ed     	stp	d13, d12, [sp, #0x10]
      10: 6d022beb     	stp	d11, d10, [sp, #0x20]
      14: 6d0323e9     	stp	d9, d8, [sp, #0x30]
      18: f90023fd     	str	x29, [sp, #0x40]
      1c: d10e83ff     	sub	sp, sp, #0x3a0
      20: 71000c1f     	cmp	w0, #0x3
      24: 2a0003e8     	mov	w8, w0
      28: 54000488     	b.hi	0xb8 <sgemm_micro_8x8_varK+0xb8>
      2c: 6f00e412     	movi	v18.2d, #0000000000000000
      30: 6f00e41d     	movi	v29.2d, #0000000000000000
      34: aa1f03e9     	mov	x9, xzr
      38: 6f00e41e     	movi	v30.2d, #0000000000000000
      3c: 6f00e41f     	movi	v31.2d, #0000000000000000
      40: 6f00e405     	movi	v5.2d, #0000000000000000
      44: 6f00e404     	movi	v4.2d, #0000000000000000
      48: 6f00e402     	movi	v2.2d, #0000000000000000
      4c: 6f00e407     	movi	v7.2d, #0000000000000000
      50: 6f00e406     	movi	v6.2d, #0000000000000000
      54: 6f00e403     	movi	v3.2d, #0000000000000000
      58: 6f00e411     	movi	v17.2d, #0000000000000000
      5c: 6f00e410     	movi	v16.2d, #0000000000000000
      60: 6f00e401     	movi	v1.2d, #0000000000000000
      64: 6f00e414     	movi	v20.2d, #0000000000000000
      68: 6f00e413     	movi	v19.2d, #0000000000000000
      6c: 6f00e400     	movi	v0.2d, #0000000000000000
      70: 14000206     	b	0x888 <sgemm_micro_8x8_varK+0x888>
      74: 6f00e412     	movi	v18.2d, #0000000000000000
      78: 6f00e41d     	movi	v29.2d, #0000000000000000
      7c: 6f00e41e     	movi	v30.2d, #0000000000000000
      80: 6f00e41f     	movi	v31.2d, #0000000000000000
      84: 6f00e405     	movi	v5.2d, #0000000000000000
      88: 6f00e404     	movi	v4.2d, #0000000000000000
      8c: 6f00e402     	movi	v2.2d, #0000000000000000
      90: 6f00e407     	movi	v7.2d, #0000000000000000
      94: 6f00e406     	movi	v6.2d, #0000000000000000
      98: 6f00e403     	movi	v3.2d, #0000000000000000
      9c: 6f00e411     	movi	v17.2d, #0000000000000000
      a0: 6f00e410     	movi	v16.2d, #0000000000000000
      a4: 6f00e401     	movi	v1.2d, #0000000000000000
      a8: 6f00e414     	movi	v20.2d, #0000000000000000
      ac: 6f00e413     	movi	v19.2d, #0000000000000000
      b0: 6f00e400     	movi	v0.2d, #0000000000000000
      b4: 1400021b     	b	0x920 <sgemm_micro_8x8_varK+0x920>
      b8: 6f00e400     	movi	v0.2d, #0000000000000000
      bc: 6f00e41f     	movi	v31.2d, #0000000000000000
      c0: 927e7109     	and	x9, x8, #0x7ffffffc
      c4: 6f00e41a     	movi	v26.2d, #0000000000000000
      c8: 6f00e41d     	movi	v29.2d, #0000000000000000
      cc: aa0903ea     	mov	x10, x9
      d0: 6f00e40e     	movi	v14.2d, #0000000000000000
      d4: 6f00e408     	movi	v8.2d, #0000000000000000
      d8: aa0103eb     	mov	x11, x1
      dc: 6f00e401     	movi	v1.2d, #0000000000000000
      e0: 6f00e40d     	movi	v13.2d, #0000000000000000
      e4: aa0203ec     	mov	x12, x2
      e8: 6f00e40c     	movi	v12.2d, #0000000000000000
      ec: 6f00e409     	movi	v9.2d, #0000000000000000
      f0: ad0703e0     	stp	q0, q0, [sp, #0xe0]
      f4: 6f00e40b     	movi	v11.2d, #0000000000000000
      f8: 6f00e40a     	movi	v10.2d, #0000000000000000
      fc: 3d8043e0     	str	q0, [sp, #0x100]
     100: 6f00e410     	movi	v16.2d, #0000000000000000
     104: 6f00e411     	movi	v17.2d, #0000000000000000
     108: 6f00e415     	movi	v21.2d, #0000000000000000
     10c: 6f00e413     	movi	v19.2d, #0000000000000000
     110: ad0d87e1     	stp	q1, q1, [sp, #0x1b0]
     114: 6f00e414     	movi	v20.2d, #0000000000000000
     118: 6f00e416     	movi	v22.2d, #0000000000000000
     11c: 3d80bbe1     	str	q1, [sp, #0x2e0]
     120: 6f00e418     	movi	v24.2d, #0000000000000000
     124: 6f00e417     	movi	v23.2d, #0000000000000000
     128: ad0a87e1     	stp	q1, q1, [sp, #0x150]
     12c: 6f00e419     	movi	v25.2d, #0000000000000000
     130: 6f00e41b     	movi	v27.2d, #0000000000000000
     134: ad0e87e1     	stp	q1, q1, [sp, #0x1d0]
     138: ad1007e1     	stp	q1, q1, [sp, #0x200]
     13c: ad1287e1     	stp	q1, q1, [sp, #0x250]
     140: ad1387e1     	stp	q1, q1, [sp, #0x270]
     144: ad1487e1     	stp	q1, q1, [sp, #0x290]
     148: ad0b87e1     	stp	q1, q1, [sp, #0x170]
     14c: ad1607e1     	stp	q1, q1, [sp, #0x2c0]
     150: ad1907e1     	stp	q1, q1, [sp, #0x320]
     154: ad1a07e1     	stp	q1, q1, [sp, #0x340]
     158: 3d80c7e1     	str	q1, [sp, #0x310]
     15c: 3d807fe1     	str	q1, [sp, #0x1f0]
     160: 3d80afe1     	str	q1, [sp, #0x2b0]
     164: ad0887e1     	stp	q1, q1, [sp, #0x110]
     168: ad0987e1     	stp	q1, q1, [sp, #0x130]
     16c: ad0c87e1     	stp	q1, q1, [sp, #0x190]
     170: ad1187e1     	stp	q1, q1, [sp, #0x230]
     174: ad1787e1     	stp	q1, q1, [sp, #0x2f0]
     178: ad1b07e1     	stp	q1, q1, [sp, #0x360]
     17c: ad1c07e1     	stp	q1, q1, [sp, #0x380]
     180: 3d808be1     	str	q1, [sp, #0x220]
     184: ad431584     	ldp	q4, q5, [x12, #0x60]
     188: 4eae1dc0     	mov	v0.16b, v14.16b
     18c: 3dc01967     	ldr	q7, [x11, #0x60]
     190: ad0037fd     	stp	q29, q13, [sp]
     194: 4ea81d0d     	mov	v13.16b, v8.16b
     198: ad016fec     	stp	q12, q27, [sp, #0x20]
     19c: 3dc0097d     	ldr	q29, [x11, #0x20]
     1a0: 4ea91d2e     	mov	v14.16b, v9.16b
     1a4: ad0253fa     	stp	q26, q20, [sp, #0x40]
     1a8: 4ebf1fec     	mov	v12.16b, v31.16b
     1ac: f100114a     	subs	x10, x10, #0x4
     1b0: ad0357f8     	stp	q24, q21, [sp, #0x60]
     1b4: ad426183     	ldp	q3, q24, [x12, #0x40]
     1b8: 3dc01175     	ldr	q21, [x11, #0x40]
     1bc: ad0443f1     	stp	q17, q16, [sp, #0x80]
     1c0: 4eaa1d51     	mov	v17.16b, v10.16b
     1c4: ad055ff9     	stp	q25, q23, [sp, #0xa0]
     1c8: ad416586     	ldp	q6, q25, [x12, #0x20]
     1cc: 4e873aa1     	zip1	v1.4s, v21.4s, v7.4s
     1d0: 4e84387a     	zip1	v26.4s, v3.4s, v4.4s
     1d4: 3dc00170     	ldr	q16, [x11]
     1d8: acc46d97     	ldp	q23, q27, [x12], #0x80
     1dc: 4e853b1f     	zip1	v31.4s, v24.4s, v5.4s
     1e0: ad064ff6     	stp	q22, q19, [sp, #0xc0]
     1e4: 4e9d3a16     	zip1	v22.4s, v16.4s, v29.4s
     1e8: 4e9d6a13     	trn2	v19.4s, v16.4s, v29.4s
     1ec: 4e84786a     	zip2	v10.4s, v3.4s, v4.4s
     1f0: 4eb51eb4     	mov	v20.16b, v21.16b
     1f4: 4e877abe     	zip2	v30.4s, v21.4s, v7.4s
     1f8: 6e0142a8     	ext	v8.16b, v21.16b, v1.16b, #0x8
     1fc: 4e863ae2     	zip1	v2.4s, v23.4s, v6.4s
     200: 6e1a4069     	ext	v9.16b, v3.16b, v26.16b, #0x8
     204: 4e865afc     	uzp2	v28.4s, v23.4s, v6.4s
     208: 4e866aef     	trn2	v15.4s, v23.4s, v6.4s
     20c: 6e1c4483     	mov	v3.s[3], v4.s[2]
     210: 6e184433     	mov	v19.d[1], v1.d[1]
     214: 4e867ae1     	zip2	v1.4s, v23.4s, v6.4s
     218: 4e993b64     	zip1	v4.4s, v27.4s, v25.4s
     21c: 6e1f4312     	ext	v18.16b, v24.16b, v31.16b, #0x8
     220: 4e996b66     	trn2	v6.4s, v27.4s, v25.4s
     224: 6e1c44f4     	mov	v20.s[3], v7.s[2]
     228: 6e184516     	mov	v22.d[1], v8.d[1]
     22c: 6e184522     	mov	v2.d[1], v9.d[1]
     230: 4eae1dc9     	mov	v9.16b, v14.16b
     234: 4e975b9c     	uzp2	v28.4s, v28.4s, v23.4s
     238: 4ea01c0e     	mov	v14.16b, v0.16b
     23c: 3dc03fe0     	ldr	q0, [sp, #0xf0]
     240: 4e995b77     	uzp2	v23.4s, v27.4s, v25.4s
     244: 6e18474f     	mov	v15.d[1], v26.d[1]
     248: 4e857b08     	zip2	v8.4s, v24.4s, v5.4s
     24c: 6e1c44b8     	mov	v24.s[3], v5.s[2]
     250: 4e997b65     	zip2	v5.4s, v27.4s, v25.4s
     254: 6e184644     	mov	v4.d[1], v18.d[1]
     258: 4e36cc40     	fmla	v0.4s, v2.4s, v22.4s
     25c: 4e9d7a12     	zip2	v18.4s, v16.4s, v29.4s
     260: 6e184461     	mov	v1.d[1], v3.d[1]
     264: 6e18455c     	mov	v28.d[1], v10.d[1]
     268: 4eb11e2a     	mov	v10.16b, v17.16b
     26c: 3dc06bf1     	ldr	q17, [sp, #0x1a0]
     270: 4e9b5ae7     	uzp2	v7.4s, v23.4s, v27.4s
     274: 6e1847e6     	mov	v6.d[1], v31.d[1]
     278: 4eac1d9f     	mov	v31.16b, v12.16b
     27c: 6e184705     	mov	v5.d[1], v24.d[1]
     280: 4e33cc8b     	fmla	v11.4s, v4.4s, v19.4s
     284: 4e9d5a03     	uzp2	v3.4s, v16.4s, v29.4s
     288: 3d803fe0     	str	q0, [sp, #0xf0]
     28c: 3dc03be0     	ldr	q0, [sp, #0xe0]
     290: 6e184692     	mov	v18.d[1], v20.d[1]
     294: 4e33cf91     	fmla	v17.4s, v28.4s, v19.4s
     298: 4e33cc29     	fmla	v9.4s, v1.4s, v19.4s
     29c: 3dc01d79     	ldr	q25, [x11, #0x70]
     2a0: 4e36cde0     	fmla	v0.4s, v15.4s, v22.4s
     2a4: 6e184507     	mov	v7.d[1], v8.d[1]
     2a8: 4ead1da8     	mov	v8.16b, v13.16b
     2ac: ad40b3ed     	ldp	q13, q12, [sp, #0x10]
     2b0: 4e33ccaa     	fmla	v10.4s, v5.4s, v19.4s
     2b4: 4e905878     	uzp2	v24.4s, v3.4s, v16.4s
     2b8: 3dc073e3     	ldr	q3, [sp, #0x1c0]
     2bc: 3dc01575     	ldr	q21, [x11, #0x50]
     2c0: 3d806bf1     	str	q17, [sp, #0x1a0]
     2c4: 3dc067f1     	ldr	q17, [sp, #0x190]
     2c8: 3dc00d77     	ldr	q23, [x11, #0x30]
     2cc: 3d803be0     	str	q0, [sp, #0xe0]
     2d0: 3dc043e0     	ldr	q0, [sp, #0x100]
     2d4: 4e33cc4d     	fmla	v13.4s, v2.4s, v19.4s
     2d8: 4e33cdec     	fmla	v12.4s, v15.4s, v19.4s
     2dc: 4e33ccf1     	fmla	v17.4s, v7.4s, v19.4s
     2e0: 3dc003fd     	ldr	q29, [sp]
     2e4: 4e33ccc0     	fmla	v0.4s, v6.4s, v19.4s
     2e8: 3dc047f3     	ldr	q19, [sp, #0x110]
     2ec: 6e1847d8     	mov	v24.d[1], v30.d[1]
     2f0: 4e36cce3     	fmla	v3.4s, v7.4s, v22.4s
     2f4: ad41ebfb     	ldp	q27, q26, [sp, #0x30]
     2f8: 4e32cc53     	fmla	v19.4s, v2.4s, v18.4s
     2fc: 3dc00570     	ldr	q16, [x11, #0x10]
     300: 4e36cc3f     	fmla	v31.4s, v1.4s, v22.4s
     304: 4e36cc9d     	fmla	v29.4s, v4.4s, v22.4s
     308: 4e36ccce     	fmla	v14.4s, v6.4s, v22.4s
     30c: 3d8067f1     	str	q17, [sp, #0x190]
     310: 4e36cf9a     	fmla	v26.4s, v28.4s, v22.4s
     314: 4e36cca8     	fmla	v8.4s, v5.4s, v22.4s
     318: 4e973a14     	zip1	v20.4s, v16.4s, v23.4s
     31c: 3d8073e3     	str	q3, [sp, #0x1c0]
     320: 4e993aa3     	zip1	v3.4s, v21.4s, v25.4s
     324: 4e976a11     	trn2	v17.4s, v16.4s, v23.4s
     328: ad084fe0     	stp	q0, q19, [sp, #0x100]
     32c: 3dc04bf3     	ldr	q19, [sp, #0x120]
     330: 9102016b     	add	x11, x11, #0x80
     334: 4e32cdf3     	fmla	v19.4s, v15.4s, v18.4s
     338: 6e0342b6     	ext	v22.16b, v21.16b, v3.16b, #0x8
     33c: 6e184471     	mov	v17.d[1], v3.d[1]
     340: 3dc05be3     	ldr	q3, [sp, #0x160]
     344: 4e38cc43     	fmla	v3.4s, v2.4s, v24.4s
     348: 3d804bf3     	str	q19, [sp, #0x120]
     34c: 3dc08bf3     	ldr	q19, [sp, #0x220]
     350: 6e1846d4     	mov	v20.d[1], v22.d[1]
     354: 4e31cc5b     	fmla	v27.4s, v2.4s, v17.4s
     358: 4e32cc33     	fmla	v19.4s, v1.4s, v18.4s
     35c: 3d805be3     	str	q3, [sp, #0x160]
     360: 3dc05fe3     	ldr	q3, [sp, #0x170]
     364: 4e38cde3     	fmla	v3.4s, v15.4s, v24.4s
     368: 3d808bf3     	str	q19, [sp, #0x220]
     36c: 3dc0aff3     	ldr	q19, [sp, #0x2b0]
     370: 4e32cf93     	fmla	v19.4s, v28.4s, v18.4s
     374: 3d805fe3     	str	q3, [sp, #0x170]
     378: 4eb51ea3     	mov	v3.16b, v21.16b
     37c: 4e997ab5     	zip2	v21.4s, v21.4s, v25.4s
     380: 3d80aff3     	str	q19, [sp, #0x2b0]
     384: 3dc04ff3     	ldr	q19, [sp, #0x130]
     388: 6e1c4723     	mov	v3.s[3], v25.s[2]
     38c: 3dc02bf9     	ldr	q25, [sp, #0xa0]
     390: 4e32cc93     	fmla	v19.4s, v4.4s, v18.4s
     394: 4e31cdf9     	fmla	v25.4s, v15.4s, v17.4s
     398: 3d804ff3     	str	q19, [sp, #0x130]
     39c: 3dc053f3     	ldr	q19, [sp, #0x140]
     3a0: 4e32ccd3     	fmla	v19.4s, v6.4s, v18.4s
     3a4: 3d8053f3     	str	q19, [sp, #0x140]
     3a8: 3dc08ff3     	ldr	q19, [sp, #0x230]
     3ac: 4e32ccb3     	fmla	v19.4s, v5.4s, v18.4s
     3b0: 3d808ff3     	str	q19, [sp, #0x230]
     3b4: 3dc0b3f3     	ldr	q19, [sp, #0x2c0]
     3b8: 4e32ccf3     	fmla	v19.4s, v7.4s, v18.4s
     3bc: 3dc093f2     	ldr	q18, [sp, #0x240]
     3c0: 4e38cc32     	fmla	v18.4s, v1.4s, v24.4s
     3c4: 3d8093f2     	str	q18, [sp, #0x240]
     3c8: 3dc0b7f2     	ldr	q18, [sp, #0x2d0]
     3cc: 4e38cf92     	fmla	v18.4s, v28.4s, v24.4s
     3d0: ad164bf3     	stp	q19, q18, [sp, #0x2c0]
     3d4: 3dc07ff2     	ldr	q18, [sp, #0x1f0]
     3d8: 4e975a13     	uzp2	v19.4s, v16.4s, v23.4s
     3dc: 4e38cc92     	fmla	v18.4s, v4.4s, v24.4s
     3e0: 3d807ff2     	str	q18, [sp, #0x1f0]
     3e4: ad505bf2     	ldp	q18, q22, [sp, #0x200]
     3e8: 4e38ccd2     	fmla	v18.4s, v6.4s, v24.4s
     3ec: 4e34cc56     	fmla	v22.4s, v2.4s, v20.4s
     3f0: ad105bf2     	stp	q18, q22, [sp, #0x200]
     3f4: 3dc097f2     	ldr	q18, [sp, #0x250]
     3f8: 3dc06ff6     	ldr	q22, [sp, #0x1b0]
     3fc: 4e38ccb2     	fmla	v18.4s, v5.4s, v24.4s
     400: 4e34cdf6     	fmla	v22.4s, v15.4s, v20.4s
     404: 3d8097f2     	str	q18, [sp, #0x250]
     408: 3dc0c7f2     	ldr	q18, [sp, #0x310]
     40c: 3d806ff6     	str	q22, [sp, #0x1b0]
     410: 3dc09bf6     	ldr	q22, [sp, #0x260]
     414: 4e38ccf2     	fmla	v18.4s, v7.4s, v24.4s
     418: 3dc077f8     	ldr	q24, [sp, #0x1d0]
     41c: 4e34cc36     	fmla	v22.4s, v1.4s, v20.4s
     420: 4e34cc98     	fmla	v24.4s, v4.4s, v20.4s
     424: 3d80c7f2     	str	q18, [sp, #0x310]
     428: 4e977a12     	zip2	v18.4s, v16.4s, v23.4s
     42c: 3d809bf6     	str	q22, [sp, #0x260]
     430: 3dc0cbf6     	ldr	q22, [sp, #0x320]
     434: 3d8077f8     	str	q24, [sp, #0x1d0]
     438: 3dc07bf8     	ldr	q24, [sp, #0x1e0]
     43c: 4e34cf96     	fmla	v22.4s, v28.4s, v20.4s
     440: 6e184472     	mov	v18.d[1], v3.d[1]
     444: 3dc09fe3     	ldr	q3, [sp, #0x270]
     448: 4e34ccd8     	fmla	v24.4s, v6.4s, v20.4s
     44c: 4e34cca3     	fmla	v3.4s, v5.4s, v20.4s
     450: 3d80cbf6     	str	q22, [sp, #0x320]
     454: ad45dbf7     	ldp	q23, q22, [sp, #0xb0]
     458: 3d807bf8     	str	q24, [sp, #0x1e0]
     45c: 3d809fe3     	str	q3, [sp, #0x270]
     460: 3dc0cfe3     	ldr	q3, [sp, #0x330]
     464: 4e31cc97     	fmla	v23.4s, v4.4s, v17.4s
     468: 4e32cc96     	fmla	v22.4s, v4.4s, v18.4s
     46c: 4e34cce3     	fmla	v3.4s, v7.4s, v20.4s
     470: ad42e3f4     	ldp	q20, q24, [sp, #0x50]
     474: 4e32cdf8     	fmla	v24.4s, v15.4s, v18.4s
     478: 4e32ccd4     	fmla	v20.4s, v6.4s, v18.4s
     47c: 3d80cfe3     	str	q3, [sp, #0x330]
     480: 4e905a63     	uzp2	v3.4s, v19.4s, v16.4s
     484: 3dc0a3f0     	ldr	q16, [sp, #0x280]
     488: 3dc037f3     	ldr	q19, [sp, #0xd0]
     48c: 4e31cc30     	fmla	v16.4s, v1.4s, v17.4s
     490: 6e1846a3     	mov	v3.d[1], v21.d[1]
     494: 3d80a3f0     	str	q16, [sp, #0x280]
     498: 3dc0d3f0     	ldr	q16, [sp, #0x340]
     49c: 4e31cf90     	fmla	v16.4s, v28.4s, v17.4s
     4a0: 4e23cc53     	fmla	v19.4s, v2.4s, v3.4s
     4a4: 3d80d3f0     	str	q16, [sp, #0x340]
     4a8: 3dc057f0     	ldr	q16, [sp, #0x150]
     4ac: 4e31ccd0     	fmla	v16.4s, v6.4s, v17.4s
     4b0: 3d8057f0     	str	q16, [sp, #0x150]
     4b4: 3dc0a7f0     	ldr	q16, [sp, #0x290]
     4b8: 4e31ccb0     	fmla	v16.4s, v5.4s, v17.4s
     4bc: 3d80a7f0     	str	q16, [sp, #0x290]
     4c0: 3dc0d7f0     	ldr	q16, [sp, #0x350]
     4c4: 4e31ccf0     	fmla	v16.4s, v7.4s, v17.4s
     4c8: ad43c7f5     	ldp	q21, q17, [sp, #0x70]
     4cc: 4e23cdf5     	fmla	v21.4s, v15.4s, v3.4s
     4d0: 4e23cc91     	fmla	v17.4s, v4.4s, v3.4s
     4d4: 3d80d7f0     	str	q16, [sp, #0x350]
     4d8: 3dc063f0     	ldr	q16, [sp, #0x180]
     4dc: 4e32cc50     	fmla	v16.4s, v2.4s, v18.4s
     4e0: 3dc0bfe2     	ldr	q2, [sp, #0x2f0]
     4e4: 4e23cc22     	fmla	v2.4s, v1.4s, v3.4s
     4e8: 3d8063f0     	str	q16, [sp, #0x180]
     4ec: 3dc0abf0     	ldr	q16, [sp, #0x2a0]
     4f0: 4e32cc30     	fmla	v16.4s, v1.4s, v18.4s
     4f4: 3dc0e3e1     	ldr	q1, [sp, #0x380]
     4f8: 4e23cf81     	fmla	v1.4s, v28.4s, v3.4s
     4fc: 3d80abf0     	str	q16, [sp, #0x2a0]
     500: 3dc0dbf0     	ldr	q16, [sp, #0x360]
     504: 4e32cf90     	fmla	v16.4s, v28.4s, v18.4s
     508: 3d80e3e1     	str	q1, [sp, #0x380]
     50c: 3dc0c3e1     	ldr	q1, [sp, #0x300]
     510: 4e23cca1     	fmla	v1.4s, v5.4s, v3.4s
     514: 3d80dbf0     	str	q16, [sp, #0x360]
     518: 3dc0bbf0     	ldr	q16, [sp, #0x2e0]
     51c: 4e32ccb0     	fmla	v16.4s, v5.4s, v18.4s
     520: ad1787e2     	stp	q2, q1, [sp, #0x2f0]
     524: 3dc0e7e1     	ldr	q1, [sp, #0x390]
     528: 4e23cce1     	fmla	v1.4s, v7.4s, v3.4s
     52c: 3d80bbf0     	str	q16, [sp, #0x2e0]
     530: 3dc0dff0     	ldr	q16, [sp, #0x370]
     534: 4e32ccf0     	fmla	v16.4s, v7.4s, v18.4s
     538: 3d80e7e1     	str	q1, [sp, #0x390]
     53c: 3d80dff0     	str	q16, [sp, #0x370]
     540: 3dc027f0     	ldr	q16, [sp, #0x90]
     544: 4e23ccd0     	fmla	v16.4s, v6.4s, v3.4s
     548: 54ffe1e1     	b.ne	0x184 <sgemm_micro_8x8_varK+0x184>
     54c: ad470be0     	ldp	q0, q2, [sp, #0xe0]
     550: 6e2ed5c3     	faddp	v3.4s, v14.4s, v14.4s
     554: 3dc043e7     	ldr	q7, [sp, #0x100]
     558: 6e2dd5a4     	faddp	v4.4s, v13.4s, v13.4s
     55c: 6e2cd585     	faddp	v5.4s, v12.4s, v12.4s
     560: 6e2bd566     	faddp	v6.4s, v11.4s, v11.4s
     564: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     568: 6e29d529     	faddp	v9.4s, v9.4s, v9.4s
     56c: 6e22d441     	faddp	v1.4s, v2.4s, v2.4s
     570: 6e20d402     	faddp	v2.4s, v0.4s, v0.4s
     574: eb08013f     	cmp	x9, x8
     578: 6e3dd7a0     	faddp	v0.4s, v29.4s, v29.4s
     57c: 6e27d4e7     	faddp	v7.4s, v7.4s, v7.4s
     580: 6e2ad54a     	faddp	v10.4s, v10.4s, v10.4s
     584: 7e30d89e     	faddp	s30, v4.2s
     588: 7e30d8ac     	faddp	s12, v5.2s
     58c: 3dc073e5     	ldr	q5, [sp, #0x1c0]
     590: 6e33d673     	faddp	v19.4s, v19.4s, v19.4s
     594: 6e34d694     	faddp	v20.4s, v20.4s, v20.4s
     598: 7e30d832     	faddp	s18, v1.2s
     59c: 7e30d842     	faddp	s2, v2.2s
     5a0: 7e30d861     	faddp	s1, v3.2s
     5a4: 7e30d81d     	faddp	s29, v0.2s
     5a8: 6e3fd7e0     	faddp	v0.4s, v31.4s, v31.4s
     5ac: 7e30d8df     	faddp	s31, v6.2s
     5b0: 7e30d8eb     	faddp	s11, v7.2s
     5b4: ad4c9be7     	ldp	q7, q6, [sp, #0x190]
     5b8: 6e0c059e     	mov	v30.s[1], v12.s[0]
     5bc: 7e30d923     	faddp	s3, v9.2s
     5c0: 7e30d944     	faddp	s4, v10.2s
     5c4: 6e0c0452     	mov	v18.s[1], v2.s[0]
     5c8: 7e30d902     	faddp	s2, v8.2s
     5cc: 6e25d4a5     	faddp	v5.4s, v5.4s, v5.4s
     5d0: 6e0c043d     	mov	v29.s[1], v1.s[0]
     5d4: 7e30d800     	faddp	s0, v0.2s
     5d8: 6e3ad741     	faddp	v1.4s, v26.4s, v26.4s
     5dc: 6e0c057f     	mov	v31.s[1], v11.s[0]
     5e0: 6e27d4e7     	faddp	v7.4s, v7.4s, v7.4s
     5e4: 6e26d4c6     	faddp	v6.4s, v6.4s, v6.4s
     5e8: 6e14047e     	mov	v30.s[2], v3.s[0]
     5ec: 6e36d6da     	faddp	v26.4s, v22.4s, v22.4s
     5f0: 6e3bd776     	faddp	v22.4s, v27.4s, v27.4s
     5f4: 7e30da73     	faddp	s19, v19.2s
     5f8: 6e140412     	mov	v18.s[2], v0.s[0]
     5fc: 7e30d820     	faddp	s0, v1.2s
     600: 6e14045d     	mov	v29.s[2], v2.s[0]
     604: 6e14049f     	mov	v31.s[2], v4.s[0]
     608: 7e30d8a1     	faddp	s1, v5.2s
     60c: 7e30d8e3     	faddp	s3, v7.2s
     610: 6e30d604     	faddp	v4.4s, v16.4s, v16.4s
     614: 6e38d707     	faddp	v7.4s, v24.4s, v24.4s
     618: 6e31d625     	faddp	v5.4s, v17.4s, v17.4s
     61c: 7e30d8c2     	faddp	s2, v6.2s
     620: 6e35d6a6     	faddp	v6.4s, v21.4s, v21.4s
     624: 6e1c0412     	mov	v18.s[3], v0.s[0]
     628: 3dc063e0     	ldr	q0, [sp, #0x180]
     62c: 6e1c043d     	mov	v29.s[3], v1.s[0]
     630: 6e1c047f     	mov	v31.s[3], v3.s[0]
     634: 6e20d410     	faddp	v16.4s, v0.4s, v0.4s
     638: 3dc057e0     	ldr	q0, [sp, #0x150]
     63c: 7e30d8e8     	faddp	s8, v7.2s
     640: 7e30d8d8     	faddp	s24, v6.2s
     644: 7e30d895     	faddp	s21, v4.2s
     648: 3dc06fe4     	ldr	q4, [sp, #0x1b0]
     64c: 6e20d411     	faddp	v17.4s, v0.4s, v0.4s
     650: 7e30d8a0     	faddp	s0, v5.2s
     654: 6e1c045e     	mov	v30.s[3], v2.s[0]
     658: ad4b17e6     	ldp	q6, q5, [sp, #0x160]
     65c: 6e24d484     	faddp	v4.4s, v4.4s, v4.4s
     660: ad4e8be3     	ldp	q3, q2, [sp, #0x1d0]
     664: 7e30da01     	faddp	s1, v16.2s
     668: 6e37d6f0     	faddp	v16.4s, v23.4s, v23.4s
     66c: ad499ff7     	ldp	q23, q7, [sp, #0x130]
     670: 7e30da29     	faddp	s9, v17.2s
     674: 6e39d731     	faddp	v17.4s, v25.4s, v25.4s
     678: 6e25d4a5     	faddp	v5.4s, v5.4s, v5.4s
     67c: 6e22d442     	faddp	v2.4s, v2.4s, v2.4s
     680: 6e23d463     	faddp	v3.4s, v3.4s, v3.4s
     684: 6e26d4c6     	faddp	v6.4s, v6.4s, v6.4s
     688: 6e37d6f9     	faddp	v25.4s, v23.4s, v23.4s
     68c: ad48f3f7     	ldp	q23, q28, [sp, #0x110]
     690: 6e27d4e7     	faddp	v7.4s, v7.4s, v7.4s
     694: 7e30d88d     	faddp	s13, v4.2s
     698: 7e30da10     	faddp	s16, v16.2s
     69c: 7e30d8ae     	faddp	s14, v5.2s
     6a0: 6e0c0713     	mov	v19.s[1], v24.s[0]
     6a4: 6e0c06a0     	mov	v0.s[1], v21.s[0]
     6a8: 6e3cd79b     	faddp	v27.4s, v28.4s, v28.4s
     6ac: 6e37d6fc     	faddp	v28.4s, v23.4s, v23.4s
     6b0: ad5057f7     	ldp	q23, q21, [sp, #0x200]
     6b4: 7e30db24     	faddp	s4, v25.2s
     6b8: 7e30da39     	faddp	s25, v17.2s
     6bc: 7e30dad1     	faddp	s17, v22.2s
     6c0: 6e35d6aa     	faddp	v10.4s, v21.4s, v21.4s
     6c4: 7e30d8ef     	faddp	s15, v7.2s
     6c8: 7e30da96     	faddp	s22, v20.2s
     6cc: 7e30db54     	faddp	s20, v26.2s
     6d0: 3dc097fa     	ldr	q26, [sp, #0x250]
     6d4: 6e37d6eb     	faddp	v11.4s, v23.4s, v23.4s
     6d8: 3dc07ff7     	ldr	q23, [sp, #0x1f0]
     6dc: 7e30db7b     	faddp	s27, v27.2s
     6e0: 7e30db85     	faddp	s5, v28.2s
     6e4: 7e30d863     	faddp	s3, v3.2s
     6e8: 6e0c0731     	mov	v17.s[1], v25.s[0]
     6ec: ad5363f9     	ldp	q25, q24, [sp, #0x260]
     6f0: 6e37d6ec     	faddp	v12.4s, v23.4s, v23.4s
     6f4: 7e30d857     	faddp	s23, v2.2s
     6f8: 7e30d8c2     	faddp	s2, v6.2s
     6fc: 7e30d946     	faddp	s6, v10.2s
     700: 7e30d97c     	faddp	s28, v11.2s
     704: 3dc0bbeb     	ldr	q11, [sp, #0x2e0]
     708: 6e0c0530     	mov	v16.s[1], v9.s[0]
     70c: ad57a7ea     	ldp	q10, q9, [sp, #0x2f0]
     710: 6e0c0765     	mov	v5.s[1], v27.s[0]
     714: 7e30d987     	faddp	s7, v12.2s
     718: 6e0c06d4     	mov	v20.s[1], v22.s[0]
     71c: 6e0c0501     	mov	v1.s[1], v8.s[0]
     720: ad51d7f6     	ldp	q22, q21, [sp, #0x230]
     724: 3dc0a3e8     	ldr	q8, [sp, #0x280]
     728: 6e0c06e3     	mov	v3.s[1], v23.s[0]
     72c: 3dc08bf7     	ldr	q23, [sp, #0x220]
     730: 6e38d718     	faddp	v24.4s, v24.4s, v24.4s
     734: 6e39d739     	faddp	v25.4s, v25.4s, v25.4s
     738: 6e29d529     	faddp	v9.4s, v9.4s, v9.4s
     73c: 6e2ad54a     	faddp	v10.4s, v10.4s, v10.4s
     740: 6e0c0787     	mov	v7.s[1], v28.s[0]
     744: ad54effc     	ldp	q28, q27, [sp, #0x290]
     748: 6e35d6b5     	faddp	v21.4s, v21.4s, v21.4s
     74c: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
     750: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
     754: 6e3ad75a     	faddp	v26.4s, v26.4s, v26.4s
     758: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     75c: 6e2bd56b     	faddp	v11.4s, v11.4s, v11.4s
     760: 6e3bd77b     	faddp	v27.4s, v27.4s, v27.4s
     764: 6e3cd79c     	faddp	v28.4s, v28.4s, v28.4s
     768: 6e0c05e4     	mov	v4.s[1], v15.s[0]
     76c: 6e0c05c2     	mov	v2.s[1], v14.s[0]
     770: 6e0c05a6     	mov	v6.s[1], v13.s[0]
     774: 7e30db18     	faddp	s24, v24.2s
     778: 7e30dab5     	faddp	s21, v21.2s
     77c: 7e30dad6     	faddp	s22, v22.2s
     780: 7e30db39     	faddp	s25, v25.2s
     784: 7e30d929     	faddp	s9, v9.2s
     788: 7e30d94a     	faddp	s10, v10.2s
     78c: 7e30daf7     	faddp	s23, v23.2s
     790: 7e30db7b     	faddp	s27, v27.2s
     794: 7e30db9c     	faddp	s28, v28.2s
     798: 7e30db5a     	faddp	s26, v26.2s
     79c: 7e30d908     	faddp	s8, v8.2s
     7a0: 7e30d96b     	faddp	s11, v11.2s
     7a4: 6e140703     	mov	v3.s[2], v24.s[0]
     7a8: 6e1406c4     	mov	v4.s[2], v22.s[0]
     7ac: 6e1406a2     	mov	v2.s[2], v21.s[0]
     7b0: 6e140726     	mov	v6.s[2], v25.s[0]
     7b4: ad5657f6     	ldp	q22, q21, [sp, #0x2c0]
     7b8: 6e140553     	mov	v19.s[2], v10.s[0]
     7bc: ad5963f9     	ldp	q25, q24, [sp, #0x320]
     7c0: 6e140790     	mov	v16.s[2], v28.s[0]
     7c4: 6e140761     	mov	v1.s[2], v27.s[0]
     7c8: ad5aeffc     	ldp	q28, q27, [sp, #0x350]
     7cc: 6e140520     	mov	v0.s[2], v9.s[0]
     7d0: ad5c27ea     	ldp	q10, q9, [sp, #0x380]
     7d4: 6e1406e5     	mov	v5.s[2], v23.s[0]
     7d8: 3dc0aff7     	ldr	q23, [sp, #0x2b0]
     7dc: 6e140747     	mov	v7.s[2], v26.s[0]
     7e0: 3dc0c7fa     	ldr	q26, [sp, #0x310]
     7e4: 6e140511     	mov	v17.s[2], v8.s[0]
     7e8: 3dc0d3e8     	ldr	q8, [sp, #0x340]
     7ec: 6e140574     	mov	v20.s[2], v11.s[0]
     7f0: 3dc0dfeb     	ldr	q11, [sp, #0x370]
     7f4: 6e35d6b5     	faddp	v21.4s, v21.4s, v21.4s
     7f8: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
     7fc: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
     800: 6e38d718     	faddp	v24.4s, v24.4s, v24.4s
     804: 6e39d739     	faddp	v25.4s, v25.4s, v25.4s
     808: 6e3ad75a     	faddp	v26.4s, v26.4s, v26.4s
     80c: 6e3bd77b     	faddp	v27.4s, v27.4s, v27.4s
     810: 6e3cd79c     	faddp	v28.4s, v28.4s, v28.4s
     814: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     818: 6e29d529     	faddp	v9.4s, v9.4s, v9.4s
     81c: 6e2ad54a     	faddp	v10.4s, v10.4s, v10.4s
     820: 6e2bd56b     	faddp	v11.4s, v11.4s, v11.4s
     824: 7e30dab5     	faddp	s21, v21.2s
     828: 7e30dad6     	faddp	s22, v22.2s
     82c: 7e30daf7     	faddp	s23, v23.2s
     830: 7e30db18     	faddp	s24, v24.2s
     834: 7e30db39     	faddp	s25, v25.2s
     838: 7e30db5a     	faddp	s26, v26.2s
     83c: 7e30db7b     	faddp	s27, v27.2s
     840: 7e30db9c     	faddp	s28, v28.2s
     844: 7e30d908     	faddp	s8, v8.2s
     848: 7e30d929     	faddp	s9, v9.2s
     84c: 7e30d94a     	faddp	s10, v10.2s
     850: 7e30d96b     	faddp	s11, v11.2s
     854: 6e1c06a2     	mov	v2.s[3], v21.s[0]
     858: 6e1c06e5     	mov	v5.s[3], v23.s[0]
     85c: 6e1c06c4     	mov	v4.s[3], v22.s[0]
     860: 6e1c0703     	mov	v3.s[3], v24.s[0]
     864: 6e1c0747     	mov	v7.s[3], v26.s[0]
     868: 6e1c0726     	mov	v6.s[3], v25.s[0]
     86c: 6e1c0761     	mov	v1.s[3], v27.s[0]
     870: 6e1c0511     	mov	v17.s[3], v8.s[0]
     874: 6e1c0790     	mov	v16.s[3], v28.s[0]
     878: 6e1c0520     	mov	v0.s[3], v9.s[0]
     87c: 6e1c0574     	mov	v20.s[3], v11.s[0]
     880: 6e1c0553     	mov	v19.s[3], v10.s[0]
     884: 54000420     	b.eq	0x908 <sgemm_micro_8x8_varK+0x908>
     888: 5280020a     	mov	w10, #0x10              // =16
     88c: cb090108     	sub	x8, x8, x9
     890: aa09154a     	orr	x10, x10, x9, lsl #5
     894: 8b0a0049     	add	x9, x2, x10
     898: 8b0a002a     	add	x10, x1, x10
     89c: aa0a03eb     	mov	x11, x10
     8a0: 2d7e5955     	ldp	s21, s22, [x10, #-0x10]
     8a4: 2d7f6157     	ldp	s23, s24, [x10, #-0x8]
     8a8: f1000508     	subs	x8, x8, #0x1
     8ac: 4ddfc979     	ld1r	{ v25.4s }, [x11], #4
     8b0: ad7fed3a     	ldp	q26, q27, [x9, #-0x10]
     8b4: 91008129     	add	x9, x9, #0x20
     8b8: 4f96135e     	fmla	v30.4s, v26.4s, v22.s[0]
     8bc: 4f96137f     	fmla	v31.4s, v27.4s, v22.s[0]
     8c0: 4f971345     	fmla	v5.4s, v26.4s, v23.s[0]
     8c4: 4f971364     	fmla	v4.4s, v27.4s, v23.s[0]
     8c8: 2d415d56     	ldp	s22, s23, [x10, #0x8]
     8cc: 4f951352     	fmla	v18.4s, v26.4s, v21.s[0]
     8d0: 4f95137d     	fmla	v29.4s, v27.4s, v21.s[0]
     8d4: bd400175     	ldr	s21, [x11]
     8d8: 4f981342     	fmla	v2.4s, v26.4s, v24.s[0]
     8dc: 4f981367     	fmla	v7.4s, v27.4s, v24.s[0]
     8e0: 4e39cf46     	fmla	v6.4s, v26.4s, v25.4s
     8e4: 9100814a     	add	x10, x10, #0x20
     8e8: 4e39cf63     	fmla	v3.4s, v27.4s, v25.4s
     8ec: 4f951351     	fmla	v17.4s, v26.4s, v21.s[0]
     8f0: 4f951370     	fmla	v16.4s, v27.4s, v21.s[0]
     8f4: 4f961341     	fmla	v1.4s, v26.4s, v22.s[0]
     8f8: 4f961374     	fmla	v20.4s, v27.4s, v22.s[0]
     8fc: 4f971353     	fmla	v19.4s, v26.4s, v23.s[0]
     900: 4f971360     	fmla	v0.4s, v27.4s, v23.s[0]
     904: 54fffcc1     	b.ne	0x89c <sgemm_micro_8x8_varK+0x89c>
     908: 910e83ff     	add	sp, sp, #0x3a0
     90c: 6d4323e9     	ldp	d9, d8, [sp, #0x30]
     910: f94023fd     	ldr	x29, [sp, #0x40]
     914: 6d422beb     	ldp	d11, d10, [sp, #0x20]
     918: 6d4133ed     	ldp	d13, d12, [sp, #0x10]
     91c: 6cc53bef     	ldp	d15, d14, [sp], #0x50
     920: ad007472     	stp	q18, q29, [x3]
     924: ad017c7e     	stp	q30, q31, [x3, #0x20]
     928: ad021065     	stp	q5, q4, [x3, #0x40]
     92c: ad031c62     	stp	q2, q7, [x3, #0x60]
     930: ad040c66     	stp	q6, q3, [x3, #0x80]
     934: ad054071     	stp	q17, q16, [x3, #0xa0]
     938: ad065061     	stp	q1, q20, [x3, #0xc0]
     93c: ad070073     	stp	q19, q0, [x3, #0xe0]
     940: d65f03c0     	ret
