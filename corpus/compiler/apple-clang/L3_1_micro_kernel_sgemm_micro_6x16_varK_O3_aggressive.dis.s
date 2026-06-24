
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_6x16_varK>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400048b     	b.lt	0x94 <sgemm_micro_6x16_varK+0x94>
       8: 6dbb3bef     	stp	d15, d14, [sp, #-0x50]!
       c: 6d0133ed     	stp	d13, d12, [sp, #0x10]
      10: 6d022beb     	stp	d11, d10, [sp, #0x20]
      14: 6d0323e9     	stp	d9, d8, [sp, #0x30]
      18: f90023fd     	str	x29, [sp, #0x40]
      1c: d116c3ff     	sub	sp, sp, #0x5b0
      20: 71000c1f     	cmp	w0, #0x3
      24: 2a0003e8     	mov	w8, w0
      28: 54000688     	b.hi	0xf8 <sgemm_micro_6x16_varK+0xf8>
      2c: 6f00e417     	movi	v23.2d, #0000000000000000
      30: 6f00e418     	movi	v24.2d, #0000000000000000
      34: aa1f03e9     	mov	x9, xzr
      38: 6f00e419     	movi	v25.2d, #0000000000000000
      3c: 6f00e41a     	movi	v26.2d, #0000000000000000
      40: 6f00e41b     	movi	v27.2d, #0000000000000000
      44: 6f00e41c     	movi	v28.2d, #0000000000000000
      48: 6f00e402     	movi	v2.2d, #0000000000000000
      4c: 6f00e401     	movi	v1.2d, #0000000000000000
      50: 6f00e400     	movi	v0.2d, #0000000000000000
      54: 6f00e405     	movi	v5.2d, #0000000000000000
      58: 6f00e404     	movi	v4.2d, #0000000000000000
      5c: 6f00e403     	movi	v3.2d, #0000000000000000
      60: 6f00e413     	movi	v19.2d, #0000000000000000
      64: 6f00e412     	movi	v18.2d, #0000000000000000
      68: 6f00e410     	movi	v16.2d, #0000000000000000
      6c: 6f00e415     	movi	v21.2d, #0000000000000000
      70: 6f00e414     	movi	v20.2d, #0000000000000000
      74: 6f00e411     	movi	v17.2d, #0000000000000000
      78: 6f00e41d     	movi	v29.2d, #0000000000000000
      7c: 6f00e416     	movi	v22.2d, #0000000000000000
      80: 6f00e407     	movi	v7.2d, #0000000000000000
      84: 6f00e41f     	movi	v31.2d, #0000000000000000
      88: 6f00e41e     	movi	v30.2d, #0000000000000000
      8c: 6f00e406     	movi	v6.2d, #0000000000000000
      90: 14000382     	b	0xe98 <sgemm_micro_6x16_varK+0xe98>
      94: 6f00e417     	movi	v23.2d, #0000000000000000
      98: 6f00e418     	movi	v24.2d, #0000000000000000
      9c: 6f00e419     	movi	v25.2d, #0000000000000000
      a0: 6f00e41a     	movi	v26.2d, #0000000000000000
      a4: 6f00e41b     	movi	v27.2d, #0000000000000000
      a8: 6f00e41c     	movi	v28.2d, #0000000000000000
      ac: 6f00e402     	movi	v2.2d, #0000000000000000
      b0: 6f00e401     	movi	v1.2d, #0000000000000000
      b4: 6f00e400     	movi	v0.2d, #0000000000000000
      b8: 6f00e405     	movi	v5.2d, #0000000000000000
      bc: 6f00e404     	movi	v4.2d, #0000000000000000
      c0: 6f00e403     	movi	v3.2d, #0000000000000000
      c4: 6f00e413     	movi	v19.2d, #0000000000000000
      c8: 6f00e412     	movi	v18.2d, #0000000000000000
      cc: 6f00e410     	movi	v16.2d, #0000000000000000
      d0: 6f00e415     	movi	v21.2d, #0000000000000000
      d4: 6f00e414     	movi	v20.2d, #0000000000000000
      d8: 6f00e411     	movi	v17.2d, #0000000000000000
      dc: 6f00e41d     	movi	v29.2d, #0000000000000000
      e0: 6f00e416     	movi	v22.2d, #0000000000000000
      e4: 6f00e407     	movi	v7.2d, #0000000000000000
      e8: 6f00e41f     	movi	v31.2d, #0000000000000000
      ec: 6f00e41e     	movi	v30.2d, #0000000000000000
      f0: 6f00e406     	movi	v6.2d, #0000000000000000
      f4: 14000398     	b	0xf54 <sgemm_micro_6x16_varK+0xf54>
      f8: 6f00e40d     	movi	v13.2d, #0000000000000000
      fc: 6f00e40e     	movi	v14.2d, #0000000000000000
     100: 927e7109     	and	x9, x8, #0x7ffffffc
     104: 6f00e400     	movi	v0.2d, #0000000000000000
     108: 6f00e401     	movi	v1.2d, #0000000000000000
     10c: 9102004a     	add	x10, x2, #0x80
     110: 6f00e40b     	movi	v11.2d, #0000000000000000
     114: 6f00e408     	movi	v8.2d, #0000000000000000
     118: aa0903eb     	mov	x11, x9
     11c: 6f00e40a     	movi	v10.2d, #0000000000000000
     120: 6f00e40f     	movi	v15.2d, #0000000000000000
     124: aa0103ec     	mov	x12, x1
     128: 6f00e41d     	movi	v29.2d, #0000000000000000
     12c: 6f00e40c     	movi	v12.2d, #0000000000000000
     130: ad0183e0     	stp	q0, q0, [sp, #0x30]
     134: ad0283e0     	stp	q0, q0, [sp, #0x50]
     138: ad0383e0     	stp	q0, q0, [sp, #0x70]
     13c: ad0483e0     	stp	q0, q0, [sp, #0x90]
     140: ad0603e0     	stp	q0, q0, [sp, #0xc0]
     144: ad0703e0     	stp	q0, q0, [sp, #0xe0]
     148: ad0803e0     	stp	q0, q0, [sp, #0x100]
     14c: 3d802fe0     	str	q0, [sp, #0xb0]
     150: 3d816be1     	str	q1, [sp, #0x5a0]
     154: 3d8147e1     	str	q1, [sp, #0x510]
     158: 3d8167e1     	str	q1, [sp, #0x590]
     15c: 3d8143e1     	str	q1, [sp, #0x500]
     160: 3d8163e1     	str	q1, [sp, #0x580]
     164: 3d813fe1     	str	q1, [sp, #0x4f0]
     168: 3d810be1     	str	q1, [sp, #0x420]
     16c: 3d8107e1     	str	q1, [sp, #0x410]
     170: 3d815fe1     	str	q1, [sp, #0x570]
     174: 3d812fe1     	str	q1, [sp, #0x4b0]
     178: 3d80d7e1     	str	q1, [sp, #0x350]
     17c: 3d815be1     	str	q1, [sp, #0x560]
     180: 3d812be1     	str	q1, [sp, #0x4a0]
     184: 3d80cbe1     	str	q1, [sp, #0x320]
     188: ad1807e1     	stp	q1, q1, [sp, #0x300]
     18c: ad1987e1     	stp	q1, q1, [sp, #0x330]
     190: ad1c87e1     	stp	q1, q1, [sp, #0x390]
     194: ad1d87e1     	stp	q1, q1, [sp, #0x3b0]
     198: ad1e87e1     	stp	q1, q1, [sp, #0x3d0]
     19c: ad1f87e1     	stp	q1, q1, [sp, #0x3f0]
     1a0: 3d8157e1     	str	q1, [sp, #0x550]
     1a4: 3d8127e1     	str	q1, [sp, #0x490]
     1a8: 3d8153e1     	str	q1, [sp, #0x540]
     1ac: 3d8123e1     	str	q1, [sp, #0x480]
     1b0: 3d814fe1     	str	q1, [sp, #0x530]
     1b4: 3d811fe1     	str	q1, [sp, #0x470]
     1b8: 3d80e3e1     	str	q1, [sp, #0x380]
     1bc: 3d814be1     	str	q1, [sp, #0x520]
     1c0: 3d811be1     	str	q1, [sp, #0x460]
     1c4: 3d813be1     	str	q1, [sp, #0x4e0]
     1c8: 3d8117e1     	str	q1, [sp, #0x450]
     1cc: 3d8137e1     	str	q1, [sp, #0x4d0]
     1d0: 3d8113e1     	str	q1, [sp, #0x440]
     1d4: 3d8133e1     	str	q1, [sp, #0x4c0]
     1d8: 3d810fe1     	str	q1, [sp, #0x430]
     1dc: ad1387e1     	stp	q1, q1, [sp, #0x270]
     1e0: ad1607e1     	stp	q1, q1, [sp, #0x2c0]
     1e4: ad1707e1     	stp	q1, q1, [sp, #0x2e0]
     1e8: 3d809be1     	str	q1, [sp, #0x260]
     1ec: ad1507e1     	stp	q1, q1, [sp, #0x2a0]
     1f0: 3d80a7e1     	str	q1, [sp, #0x290]
     1f4: ad0903e0     	stp	q0, q0, [sp, #0x120]
     1f8: ad0a03e0     	stp	q0, q0, [sp, #0x140]
     1fc: ad0b03e0     	stp	q0, q0, [sp, #0x160]
     200: ad0c03e0     	stp	q0, q0, [sp, #0x180]
     204: ad0d03e0     	stp	q0, q0, [sp, #0x1a0]
     208: ad0e03e0     	stp	q0, q0, [sp, #0x1c0]
     20c: ad0f03e0     	stp	q0, q0, [sp, #0x1e0]
     210: ad1003e0     	stp	q0, q0, [sp, #0x200]
     214: ad1107e1     	stp	q1, q1, [sp, #0x220]
     218: ad1203e1     	stp	q1, q0, [sp, #0x240]
     21c: ad1b07e1     	stp	q1, q1, [sp, #0x360]
     220: 3d800bef     	str	q15, [sp, #0x20]
     224: ad403d97     	ldp	q23, q15, [x12]
     228: 2d700941     	ldp	s1, s2, [x10, #-0x80]
     22c: d101014d     	sub	x13, x10, #0x40
     230: ad417190     	ldp	q16, q28, [x12, #0x20]
     234: d100f14e     	sub	x14, x10, #0x3c
     238: 4e9769e5     	trn2	v5.4s, v15.4s, v23.4s
     23c: ad0023fd     	stp	q29, q8, [sp]
     240: 4eb71ef1     	mov	v17.16b, v23.16b
     244: 0d4091a1     	ld1	{ v1.s }[1], [x13]
     248: aa0a03ed     	mov	x13, x10
     24c: d100d14f     	sub	x15, x10, #0x34
     250: ad421186     	ldp	q6, q4, [x12, #0x40]
     254: 4e9c1b87     	uzp1	v7.4s, v28.4s, v28.4s
     258: 6e0c45f1     	mov	v17.s[1], v15.s[2]
     25c: 4e901afa     	uzp1	v26.4s, v23.4s, v16.4s
     260: f100116b     	subs	x11, x11, #0x4
     264: 4ddf81a1     	ld1	{ v1.s }[2], [x13], #4
     268: 6e1720bd     	ext	v29.16b, v5.16b, v23.16b, #0x4
     26c: 2d711543     	ldp	s3, s5, [x10, #-0x78]
     270: 0d4091c2     	ld1	{ v2.s }[1], [x14]
     274: d100e14e     	sub	x14, x10, #0x38
     278: 4ea61cd3     	mov	v19.16b, v6.16b
     27c: 4e8628f2     	trn1	v18.4s, v7.4s, v6.4s
     280: bc590147     	ldur	s7, [x10, #-0x70]
     284: 3dc047e0     	ldr	q0, [sp, #0x110]
     288: bc5bc15b     	ldur	s27, [x10, #-0x44]
     28c: 0d4091c3     	ld1	{ v3.s }[1], [x14]
     290: 4d4081a2     	ld1	{ v2.s }[2], [x13]
     294: 9100214d     	add	x13, x10, #0x8
     298: 0d4091e5     	ld1	{ v5.s }[1], [x15]
     29c: 6e142793     	mov	v19.s[2], v28.s[1]
     2a0: 9100314f     	add	x15, x10, #0xc
     2a4: 6e184651     	mov	v17.d[1], v18.d[1]
     2a8: 9101014e     	add	x14, x10, #0x40
     2ac: 3dc097f5     	ldr	q21, [sp, #0x250]
     2b0: 4d4081a3     	ld1	{ v3.s }[2], [x13]
     2b4: 9101114d     	add	x13, x10, #0x44
     2b8: 4d4091c1     	ld1	{ v1.s }[3], [x14]
     2bc: 4d4091a2     	ld1	{ v2.s }[3], [x13]
     2c0: 9101214d     	add	x13, x10, #0x48
     2c4: 4d4081e5     	ld1	{ v5.s }[2], [x15]
     2c8: 6e18467d     	mov	v29.d[1], v19.d[1]
     2cc: 9101314e     	add	x14, x10, #0x4c
     2d0: d100914f     	sub	x15, x10, #0x24
     2d4: 4d4091a3     	ld1	{ v3.s }[3], [x13]
     2d8: d100c14d     	sub	x13, x10, #0x30
     2dc: 4e31cc2d     	fmla	v13.4s, v1.4s, v17.4s
     2e0: 0d4091a7     	ld1	{ v7.s }[1], [x13]
     2e4: 2d72cd52     	ldp	s18, s19, [x10, #-0x6c]
     2e8: 4d4091c5     	ld1	{ v5.s }[3], [x14]
     2ec: 9100414e     	add	x14, x10, #0x10
     2f0: d100b14d     	sub	x13, x10, #0x2c
     2f4: 4e31cc60     	fmla	v0.4s, v3.4s, v17.4s
     2f8: 2d73d954     	ldp	s20, s22, [x10, #-0x64]
     2fc: 4d4081c7     	ld1	{ v7.s }[2], [x14]
     300: 0d4091b2     	ld1	{ v18.s }[1], [x13]
     304: d100a14d     	sub	x13, x10, #0x28
     308: 0d4091b3     	ld1	{ v19.s }[1], [x13]
     30c: 9101414d     	add	x13, x10, #0x50
     310: 9100514e     	add	x14, x10, #0x14
     314: 0d4091f4     	ld1	{ v20.s }[1], [x15]
     318: 9100714f     	add	x15, x10, #0x1c
     31c: 4e31ccb5     	fmla	v21.4s, v5.4s, v17.4s
     320: 4d4091a7     	ld1	{ v7.s }[3], [x13]
     324: 3d8047e0     	str	q0, [sp, #0x110]
     328: 3dc00fe0     	ldr	q0, [sp, #0x30]
     32c: 4d4081d2     	ld1	{ v18.s }[2], [x14]
     330: 9101514d     	add	x13, x10, #0x54
     334: 9100614e     	add	x14, x10, #0x18
     338: 4d4081d3     	ld1	{ v19.s }[2], [x14]
     33c: d100814e     	sub	x14, x10, #0x20
     340: 4d4081f4     	ld1	{ v20.s }[2], [x15]
     344: 4e31cce0     	fmla	v0.4s, v7.4s, v17.4s
     348: 0d4091d6     	ld1	{ v22.s }[1], [x14]
     34c: 9101714e     	add	x14, x10, #0x5c
     350: 4d4091b2     	ld1	{ v18.s }[3], [x13]
     354: 9101614d     	add	x13, x10, #0x58
     358: d100614f     	sub	x15, x10, #0x18
     35c: 4d4091b3     	ld1	{ v19.s }[3], [x13]
     360: 9100814d     	add	x13, x10, #0x20
     364: 4d4091d4     	ld1	{ v20.s }[3], [x14]
     368: 4d4081b6     	ld1	{ v22.s }[2], [x13]
     36c: 2d74fd5e     	ldp	s30, s31, [x10, #-0x5c]
     370: 3d800fe0     	str	q0, [sp, #0x30]
     374: 3dc013e0     	ldr	q0, [sp, #0x40]
     378: 9101814d     	add	x13, x10, #0x60
     37c: d100714e     	sub	x14, x10, #0x1c
     380: 2d75a548     	ldp	s8, s9, [x10, #-0x54]
     384: 4e31ce40     	fmla	v0.4s, v18.4s, v17.4s
     388: 0d4091de     	ld1	{ v30.s }[1], [x14]
     38c: 4d4091b6     	ld1	{ v22.s }[3], [x13]
     390: 9100914d     	add	x13, x10, #0x24
     394: d100514e     	sub	x14, x10, #0x14
     398: 0d4091ff     	ld1	{ v31.s }[1], [x15]
     39c: 0d4091c8     	ld1	{ v8.s }[1], [x14]
     3a0: 9101914e     	add	x14, x10, #0x64
     3a4: 9100a14f     	add	x15, x10, #0x28
     3a8: 4d4081be     	ld1	{ v30.s }[2], [x13]
     3ac: 2d76e558     	ldp	s24, s25, [x10, #-0x4c]
     3b0: 3d8013e0     	str	q0, [sp, #0x40]
     3b4: 3dc043e0     	ldr	q0, [sp, #0x100]
     3b8: 4d4081ff     	ld1	{ v31.s }[2], [x15]
     3bc: d100414f     	sub	x15, x10, #0x10
     3c0: 9100b14d     	add	x13, x10, #0x2c
     3c4: 3d8097f5     	str	q21, [sp, #0x250]
     3c8: 4e31ce60     	fmla	v0.4s, v19.4s, v17.4s
     3cc: 4d4091de     	ld1	{ v30.s }[3], [x14]
     3d0: 0d4091e9     	ld1	{ v9.s }[1], [x15]
     3d4: 9101a14f     	add	x15, x10, #0x68
     3d8: 4d4081a8     	ld1	{ v8.s }[2], [x13]
     3dc: d100314d     	sub	x13, x10, #0xc
     3e0: 4d4091ff     	ld1	{ v31.s }[3], [x15]
     3e4: 0d4091b8     	ld1	{ v24.s }[1], [x13]
     3e8: 9100c14d     	add	x13, x10, #0x30
     3ec: 4d4081a9     	ld1	{ v9.s }[2], [x13]
     3f0: 9101b14e     	add	x14, x10, #0x6c
     3f4: 9100d14d     	add	x13, x10, #0x34
     3f8: 3d8043e0     	str	q0, [sp, #0x100]
     3fc: 3dc017e0     	ldr	q0, [sp, #0x50]
     400: 4d4091c8     	ld1	{ v8.s }[3], [x14]
     404: 9101c14e     	add	x14, x10, #0x70
     408: 4d4081b8     	ld1	{ v24.s }[2], [x13]
     40c: d100214d     	sub	x13, x10, #0x8
     410: 4e31cec0     	fmla	v0.4s, v22.4s, v17.4s
     414: 4d4091c9     	ld1	{ v9.s }[3], [x14]
     418: 0d4091b9     	ld1	{ v25.s }[1], [x13]
     41c: 9101d14d     	add	x13, x10, #0x74
     420: d100114e     	sub	x14, x10, #0x4
     424: 3dc093f5     	ldr	q21, [sp, #0x240]
     428: 4d4091b8     	ld1	{ v24.s }[3], [x13]
     42c: 9100e14d     	add	x13, x10, #0x38
     430: 0d4091db     	ld1	{ v27.s }[1], [x14]
     434: 4d4081b9     	ld1	{ v25.s }[2], [x13]
     438: 9101e14e     	add	x14, x10, #0x78
     43c: 9100f14d     	add	x13, x10, #0x3c
     440: 3d8017e0     	str	q0, [sp, #0x50]
     444: 3dc01be0     	ldr	q0, [sp, #0x60]
     448: 4e31ce95     	fmla	v21.4s, v20.4s, v17.4s
     44c: 4d4081bb     	ld1	{ v27.s }[2], [x13]
     450: 9101f14d     	add	x13, x10, #0x7c
     454: 4e31cc4e     	fmla	v14.4s, v2.4s, v17.4s
     458: 4e31cfc0     	fmla	v0.4s, v30.4s, v17.4s
     45c: 4d4091d9     	ld1	{ v25.s }[3], [x14]
     460: 4e9a7afa     	zip2	v26.4s, v23.4s, v26.4s
     464: 9101818c     	add	x12, x12, #0x60
     468: 9104014a     	add	x10, x10, #0x100
     46c: 4d4091bb     	ld1	{ v27.s }[3], [x13]
     470: 3d8093f5     	str	q21, [sp, #0x240]
     474: 3dc08ff5     	ldr	q21, [sp, #0x230]
     478: 3d801be0     	str	q0, [sp, #0x60]
     47c: 3dc03fe0     	ldr	q0, [sp, #0xf0]
     480: 4e31cd15     	fmla	v21.4s, v8.4s, v17.4s
     484: 4e31cfe0     	fmla	v0.4s, v31.4s, v17.4s
     488: 3d808ff5     	str	q21, [sp, #0x230]
     48c: 4ebc1f95     	mov	v21.16b, v28.16b
     490: 3d803fe0     	str	q0, [sp, #0xf0]
     494: 3dc01fe0     	ldr	q0, [sp, #0x70]
     498: 6e1c0495     	mov	v21.s[3], v4.s[0]
     49c: 4e31cd20     	fmla	v0.4s, v9.4s, v17.4s
     4a0: 6e1846ba     	mov	v26.d[1], v21.d[1]
     4a4: 6e044395     	ext	v21.16b, v28.16b, v4.16b, #0x8
     4a8: 3d801fe0     	str	q0, [sp, #0x70]
     4ac: 3dc023e0     	ldr	q0, [sp, #0x80]
     4b0: 4e31cf00     	fmla	v0.4s, v24.4s, v17.4s
     4b4: 4e957b95     	zip2	v21.4s, v28.4s, v21.4s
     4b8: 3d8023e0     	str	q0, [sp, #0x80]
     4bc: 3dc03be0     	ldr	q0, [sp, #0xe0]
     4c0: 4e31cf20     	fmla	v0.4s, v25.4s, v17.4s
     4c4: 3d803be0     	str	q0, [sp, #0xe0]
     4c8: 4eac1d80     	mov	v0.16b, v12.16b
     4cc: 4eab1d6c     	mov	v12.16b, v11.16b
     4d0: 3dc08beb     	ldr	q11, [sp, #0x220]
     4d4: 4e31cf6b     	fmla	v11.4s, v27.4s, v17.4s
     4d8: 3dc0a7f1     	ldr	q17, [sp, #0x290]
     4dc: 4e3dcd11     	fmla	v17.4s, v8.4s, v29.4s
     4e0: 3d808beb     	str	q11, [sp, #0x220]
     4e4: 4eac1d8b     	mov	v11.16b, v12.16b
     4e8: 4ea01c0c     	mov	v12.16b, v0.16b
     4ec: 3dc027e0     	ldr	q0, [sp, #0x90]
     4f0: 3d80a7f1     	str	q17, [sp, #0x290]
     4f4: 4eb01e11     	mov	v17.16b, v16.16b
     4f8: 4e3dcc20     	fmla	v0.4s, v1.4s, v29.4s
     4fc: 4e3dccab     	fmla	v11.4s, v5.4s, v29.4s
     500: 4e3acc6c     	fmla	v12.4s, v3.4s, v26.4s
     504: 6e0466f1     	mov	v17.s[0], v23.s[3]
     508: 3dc0abf7     	ldr	q23, [sp, #0x2a0]
     50c: 3d8027e0     	str	q0, [sp, #0x90]
     510: 3dc02be0     	ldr	q0, [sp, #0xa0]
     514: 4e3dcf77     	fmla	v23.4s, v27.4s, v29.4s
     518: 4e3dcc40     	fmla	v0.4s, v2.4s, v29.4s
     51c: 6e1846b1     	mov	v17.d[1], v21.d[1]
     520: 3dc09ff5     	ldr	q21, [sp, #0x270]
     524: 3d80abf7     	str	q23, [sp, #0x2a0]
     528: ad55f3f7     	ldp	q23, q28, [sp, #0x2b0]
     52c: 4e3acff5     	fmla	v21.4s, v31.4s, v26.4s
     530: 3d802be0     	str	q0, [sp, #0xa0]
     534: 3dc037e0     	ldr	q0, [sp, #0xd0]
     538: 4e3accb7     	fmla	v23.4s, v5.4s, v26.4s
     53c: 4e3ace9c     	fmla	v28.4s, v20.4s, v26.4s
     540: 4e3dcc60     	fmla	v0.4s, v3.4s, v29.4s
     544: 3d809ff5     	str	q21, [sp, #0x270]
     548: 3dc0b7f5     	ldr	q21, [sp, #0x2d0]
     54c: 3d80aff7     	str	q23, [sp, #0x2b0]
     550: 3dc09bf7     	ldr	q23, [sp, #0x260]
     554: 4e3acd15     	fmla	v21.4s, v8.4s, v26.4s
     558: 3d8037e0     	str	q0, [sp, #0xd0]
     55c: 3dc02fe0     	ldr	q0, [sp, #0xb0]
     560: 4e3ace77     	fmla	v23.4s, v19.4s, v26.4s
     564: 4e3dcce0     	fmla	v0.4s, v7.4s, v29.4s
     568: ad1657fc     	stp	q28, q21, [sp, #0x2c0]
     56c: 4eaf1df5     	mov	v21.16b, v15.16b
     570: 3dc0a3fc     	ldr	q28, [sp, #0x280]
     574: 3d809bf7     	str	q23, [sp, #0x260]
     578: 4e8618d7     	uzp1	v23.4s, v6.4s, v6.4s
     57c: 4e3acf3c     	fmla	v28.4s, v25.4s, v26.4s
     580: 3d802fe0     	str	q0, [sp, #0xb0]
     584: 3dc033e0     	ldr	q0, [sp, #0xc0]
     588: 6e0c4615     	mov	v21.s[1], v16.s[2]
     58c: 4e8f6a10     	trn2	v16.4s, v16.4s, v15.4s
     590: 4e3dce40     	fmla	v0.4s, v18.4s, v29.4s
     594: 4e842af7     	trn1	v23.4s, v23.4s, v4.4s
     598: 6e1424c4     	mov	v4.s[2], v6.s[1]
     59c: 3dc11be6     	ldr	q6, [sp, #0x460]
     5a0: 3d80a3fc     	str	q28, [sp, #0x280]
     5a4: 4e31cf26     	fmla	v6.4s, v25.4s, v17.4s
     5a8: 3d8033e0     	str	q0, [sp, #0xc0]
     5ac: 3dc04be0     	ldr	q0, [sp, #0x120]
     5b0: 6e1846f5     	mov	v21.d[1], v23.d[1]
     5b4: 3dc113f7     	ldr	q23, [sp, #0x440]
     5b8: 4e3dce60     	fmla	v0.4s, v19.4s, v29.4s
     5bc: 3d811be6     	str	q6, [sp, #0x460]
     5c0: 3dc14be6     	ldr	q6, [sp, #0x520]
     5c4: 4e31ce77     	fmla	v23.4s, v19.4s, v17.4s
     5c8: 4e31cf66     	fmla	v6.4s, v27.4s, v17.4s
     5cc: 3d804be0     	str	q0, [sp, #0x120]
     5d0: 3dc04fe0     	ldr	q0, [sp, #0x130]
     5d4: 3d8113f7     	str	q23, [sp, #0x440]
     5d8: 3dc137f7     	ldr	q23, [sp, #0x4d0]
     5dc: 4e3dce80     	fmla	v0.4s, v20.4s, v29.4s
     5e0: 3d814be6     	str	q6, [sp, #0x520]
     5e4: 6e0f2206     	ext	v6.16b, v16.16b, v15.16b, #0x4
     5e8: 3dc0fff0     	ldr	q16, [sp, #0x3f0]
     5ec: 4e31ce97     	fmla	v23.4s, v20.4s, v17.4s
     5f0: 3dc00bef     	ldr	q15, [sp, #0x20]
     5f4: 4e35cc30     	fmla	v16.4s, v1.4s, v21.4s
     5f8: 3d804fe0     	str	q0, [sp, #0x130]
     5fc: 3dc053e0     	ldr	q0, [sp, #0x140]
     600: 6e184486     	mov	v6.d[1], v4.d[1]
     604: 3dc0f7e4     	ldr	q4, [sp, #0x3d0]
     608: 4e3dcec0     	fmla	v0.4s, v22.4s, v29.4s
     60c: 3d8137f7     	str	q23, [sp, #0x4d0]
     610: 3dc0cff7     	ldr	q23, [sp, #0x330]
     614: 4e35cec4     	fmla	v4.4s, v22.4s, v21.4s
     618: 3d80fff0     	str	q16, [sp, #0x3f0]
     61c: 3dc0e3f0     	ldr	q16, [sp, #0x380]
     620: 4e31ced7     	fmla	v23.4s, v22.4s, v17.4s
     624: 4e35cc50     	fmla	v16.4s, v2.4s, v21.4s
     628: 4e26cecf     	fmla	v15.4s, v22.4s, v6.4s
     62c: 3d8053e0     	str	q0, [sp, #0x140]
     630: 3dc057e0     	ldr	q0, [sp, #0x150]
     634: 4e26cd2a     	fmla	v10.4s, v9.4s, v6.4s
     638: 3d80f7e4     	str	q4, [sp, #0x3d0]
     63c: 3dc0fbe4     	ldr	q4, [sp, #0x3e0]
     640: 4e3dcfc0     	fmla	v0.4s, v30.4s, v29.4s
     644: 3d80cff7     	str	q23, [sp, #0x330]
     648: 3dc0d3f7     	ldr	q23, [sp, #0x340]
     64c: 4e35cfc4     	fmla	v4.4s, v30.4s, v21.4s
     650: 3d80e3f0     	str	q16, [sp, #0x380]
     654: 3dc11ff0     	ldr	q16, [sp, #0x470]
     658: 4e31cfd7     	fmla	v23.4s, v30.4s, v17.4s
     65c: 4e35cc70     	fmla	v16.4s, v3.4s, v21.4s
     660: 3d8057e0     	str	q0, [sp, #0x150]
     664: 3dc083e0     	ldr	q0, [sp, #0x200]
     668: 3d80fbe4     	str	q4, [sp, #0x3e0]
     66c: 3dc127e4     	ldr	q4, [sp, #0x490]
     670: 4e3dcfe0     	fmla	v0.4s, v31.4s, v29.4s
     674: 3d80d3f7     	str	q23, [sp, #0x340]
     678: 3dc117f7     	ldr	q23, [sp, #0x450]
     67c: 4e35cfe4     	fmla	v4.4s, v31.4s, v21.4s
     680: 3d811ff0     	str	q16, [sp, #0x470]
     684: 3dc14ff0     	ldr	q16, [sp, #0x530]
     688: 4e31cff7     	fmla	v23.4s, v31.4s, v17.4s
     68c: 4e35ccb0     	fmla	v16.4s, v5.4s, v21.4s
     690: 3d8083e0     	str	q0, [sp, #0x200]
     694: 3dc05be0     	ldr	q0, [sp, #0x160]
     698: 3d8127e4     	str	q4, [sp, #0x490]
     69c: 3dc157e4     	ldr	q4, [sp, #0x550]
     6a0: 4e3dcd20     	fmla	v0.4s, v9.4s, v29.4s
     6a4: 3d8117f7     	str	q23, [sp, #0x450]
     6a8: 3dc13bf7     	ldr	q23, [sp, #0x4e0]
     6ac: 4e35cd04     	fmla	v4.4s, v8.4s, v21.4s
     6b0: 3d814ff0     	str	q16, [sp, #0x530]
     6b4: 3dc0e7f0     	ldr	q16, [sp, #0x390]
     6b8: 4e31cd17     	fmla	v23.4s, v8.4s, v17.4s
     6bc: 4e35ccf0     	fmla	v16.4s, v7.4s, v21.4s
     6c0: 3d805be0     	str	q0, [sp, #0x160]
     6c4: 3dc05fe0     	ldr	q0, [sp, #0x170]
     6c8: 3d8157e4     	str	q4, [sp, #0x550]
     6cc: 3dc103e4     	ldr	q4, [sp, #0x400]
     6d0: 4e3dcf00     	fmla	v0.4s, v24.4s, v29.4s
     6d4: 3d813bf7     	str	q23, [sp, #0x4e0]
     6d8: 4e35cd24     	fmla	v4.4s, v9.4s, v21.4s
     6dc: 3d80e7f0     	str	q16, [sp, #0x390]
     6e0: ad5d5ff0     	ldp	q16, q23, [sp, #0x3a0]
     6e4: 4e31cd37     	fmla	v23.4s, v9.4s, v17.4s
     6e8: 4e35ce50     	fmla	v16.4s, v18.4s, v21.4s
     6ec: 3d805fe0     	str	q0, [sp, #0x170]
     6f0: 3dc087e0     	ldr	q0, [sp, #0x210]
     6f4: 3d8103e4     	str	q4, [sp, #0x400]
     6f8: 3dc0cbe4     	ldr	q4, [sp, #0x320]
     6fc: 4e3dcf20     	fmla	v0.4s, v25.4s, v29.4s
     700: 3dc003fd     	ldr	q29, [sp]
     704: ad1d5ff0     	stp	q16, q23, [sp, #0x3a0]
     708: 4e35cf04     	fmla	v4.4s, v24.4s, v21.4s
     70c: 3dc123f0     	ldr	q16, [sp, #0x480]
     710: 4e3acf7d     	fmla	v29.4s, v27.4s, v26.4s
     714: 3dc0f3f7     	ldr	q23, [sp, #0x3c0]
     718: 4e35ce70     	fmla	v16.4s, v19.4s, v21.4s
     71c: 3d8087e0     	str	q0, [sp, #0x210]
     720: 3dc063e0     	ldr	q0, [sp, #0x180]
     724: 4e31cf17     	fmla	v23.4s, v24.4s, v17.4s
     728: 3d80cbe4     	str	q4, [sp, #0x320]
     72c: 3dc12be4     	ldr	q4, [sp, #0x4a0]
     730: 4e3acc20     	fmla	v0.4s, v1.4s, v26.4s
     734: 4e35cf24     	fmla	v4.4s, v25.4s, v21.4s
     738: 3d8123f0     	str	q16, [sp, #0x480]
     73c: 3dc153f0     	ldr	q16, [sp, #0x540]
     740: 3d80f3f7     	str	q23, [sp, #0x3c0]
     744: 4e35ce90     	fmla	v16.4s, v20.4s, v21.4s
     748: 3d8063e0     	str	q0, [sp, #0x180]
     74c: 3dc067e0     	ldr	q0, [sp, #0x190]
     750: 3d812be4     	str	q4, [sp, #0x4a0]
     754: 3dc15be4     	ldr	q4, [sp, #0x560]
     758: 4e3acc40     	fmla	v0.4s, v2.4s, v26.4s
     75c: 4e35cf64     	fmla	v4.4s, v27.4s, v21.4s
     760: 3d8153f0     	str	q16, [sp, #0x540]
     764: 3d8067e0     	str	q0, [sp, #0x190]
     768: 3dc06be0     	ldr	q0, [sp, #0x1a0]
     76c: 3d815be4     	str	q4, [sp, #0x560]
     770: 3dc0d7e4     	ldr	q4, [sp, #0x350]
     774: 4e3acce0     	fmla	v0.4s, v7.4s, v26.4s
     778: 4e26cc24     	fmla	v4.4s, v1.4s, v6.4s
     77c: 3d806be0     	str	q0, [sp, #0x1a0]
     780: 3dc06fe0     	ldr	q0, [sp, #0x1b0]
     784: 4e3ace40     	fmla	v0.4s, v18.4s, v26.4s
     788: 3d806fe0     	str	q0, [sp, #0x1b0]
     78c: 3dc073e0     	ldr	q0, [sp, #0x1c0]
     790: 4e3acec0     	fmla	v0.4s, v22.4s, v26.4s
     794: 3d8073e0     	str	q0, [sp, #0x1c0]
     798: 3dc077e0     	ldr	q0, [sp, #0x1d0]
     79c: 4e3acfc0     	fmla	v0.4s, v30.4s, v26.4s
     7a0: 3d8077e0     	str	q0, [sp, #0x1d0]
     7a4: 3dc07be0     	ldr	q0, [sp, #0x1e0]
     7a8: 4e3acd20     	fmla	v0.4s, v9.4s, v26.4s
     7ac: 3d807be0     	str	q0, [sp, #0x1e0]
     7b0: 3dc07fe0     	ldr	q0, [sp, #0x1f0]
     7b4: 4e3acf00     	fmla	v0.4s, v24.4s, v26.4s
     7b8: 3dc0bbfa     	ldr	q26, [sp, #0x2e0]
     7bc: 4e31cc3a     	fmla	v26.4s, v1.4s, v17.4s
     7c0: 3dc0dbe1     	ldr	q1, [sp, #0x360]
     7c4: 4e26cc41     	fmla	v1.4s, v2.4s, v6.4s
     7c8: 3d807fe0     	str	q0, [sp, #0x1f0]
     7cc: 3d80bbfa     	str	q26, [sp, #0x2e0]
     7d0: 3dc0bffa     	ldr	q26, [sp, #0x2f0]
     7d4: ad1a87e4     	stp	q4, q1, [sp, #0x350]
     7d8: 3dc12fe1     	ldr	q1, [sp, #0x4b0]
     7dc: 4e31cc5a     	fmla	v26.4s, v2.4s, v17.4s
     7e0: 4e26cc61     	fmla	v1.4s, v3.4s, v6.4s
     7e4: 3d80bffa     	str	q26, [sp, #0x2f0]
     7e8: 3dc10ffa     	ldr	q26, [sp, #0x430]
     7ec: 3d812fe1     	str	q1, [sp, #0x4b0]
     7f0: 3dc15fe1     	ldr	q1, [sp, #0x570]
     7f4: 4e31cc7a     	fmla	v26.4s, v3.4s, v17.4s
     7f8: 4e26cca1     	fmla	v1.4s, v5.4s, v6.4s
     7fc: 3d810ffa     	str	q26, [sp, #0x430]
     800: 3dc133fa     	ldr	q26, [sp, #0x4c0]
     804: 3d815fe1     	str	q1, [sp, #0x570]
     808: 3dc107e1     	ldr	q1, [sp, #0x410]
     80c: 4e31ccba     	fmla	v26.4s, v5.4s, v17.4s
     810: 4e26cce1     	fmla	v1.4s, v7.4s, v6.4s
     814: 3d8133fa     	str	q26, [sp, #0x4c0]
     818: 3dc0c3fa     	ldr	q26, [sp, #0x300]
     81c: 3d8107e1     	str	q1, [sp, #0x410]
     820: 3dc10be1     	ldr	q1, [sp, #0x420]
     824: 4e31ccfa     	fmla	v26.4s, v7.4s, v17.4s
     828: 4e26ce41     	fmla	v1.4s, v18.4s, v6.4s
     82c: 3d80c3fa     	str	q26, [sp, #0x300]
     830: 3dc0c7fa     	ldr	q26, [sp, #0x310]
     834: 3d810be1     	str	q1, [sp, #0x420]
     838: 3dc13fe1     	ldr	q1, [sp, #0x4f0]
     83c: 4e31ce5a     	fmla	v26.4s, v18.4s, v17.4s
     840: 4e26ce61     	fmla	v1.4s, v19.4s, v6.4s
     844: 3d80c7fa     	str	q26, [sp, #0x310]
     848: 3d813fe1     	str	q1, [sp, #0x4f0]
     84c: 3dc163e1     	ldr	q1, [sp, #0x580]
     850: 4e26ce81     	fmla	v1.4s, v20.4s, v6.4s
     854: 3d8163e1     	str	q1, [sp, #0x580]
     858: 3dc0dfe1     	ldr	q1, [sp, #0x370]
     85c: 4e26cfc1     	fmla	v1.4s, v30.4s, v6.4s
     860: 3d80dfe1     	str	q1, [sp, #0x370]
     864: 3dc143e1     	ldr	q1, [sp, #0x500]
     868: 4e26cfe1     	fmla	v1.4s, v31.4s, v6.4s
     86c: 3d8143e1     	str	q1, [sp, #0x500]
     870: 3dc167e1     	ldr	q1, [sp, #0x590]
     874: 4e26cd01     	fmla	v1.4s, v8.4s, v6.4s
     878: 3dc007e8     	ldr	q8, [sp, #0x10]
     87c: 4e26cf08     	fmla	v8.4s, v24.4s, v6.4s
     880: 3d8167e1     	str	q1, [sp, #0x590]
     884: 3dc147e1     	ldr	q1, [sp, #0x510]
     888: 4e26cf21     	fmla	v1.4s, v25.4s, v6.4s
     88c: 3d8147e1     	str	q1, [sp, #0x510]
     890: 3dc16be1     	ldr	q1, [sp, #0x5a0]
     894: 4e26cf61     	fmla	v1.4s, v27.4s, v6.4s
     898: 3d816be1     	str	q1, [sp, #0x5a0]
     89c: 54ffcc21     	b.ne	0x220 <sgemm_micro_6x16_varK+0x220>
     8a0: ad44c3f1     	ldp	q17, q16, [sp, #0x90]
     8a4: 6e2dd5a1     	faddp	v1.4s, v13.4s, v13.4s
     8a8: ad418fe0     	ldp	q0, q3, [sp, #0x30]
     8ac: 6e2ed5c2     	faddp	v2.4s, v14.4s, v14.4s
     8b0: ad4297e4     	ldp	q4, q5, [sp, #0x50]
     8b4: 6e3dd7bd     	faddp	v29.4s, v29.4s, v29.4s
     8b8: ad439fe6     	ldp	q6, q7, [sp, #0x70]
     8bc: 6e30d614     	faddp	v20.4s, v16.4s, v16.4s
     8c0: ad45c3f2     	ldp	q18, q16, [sp, #0xb0]
     8c4: 6e31d633     	faddp	v19.4s, v17.4s, v17.4s
     8c8: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     8cc: 6e23d463     	faddp	v3.4s, v3.4s, v3.4s
     8d0: 6e24d484     	faddp	v4.4s, v4.4s, v4.4s
     8d4: 6e25d4a5     	faddp	v5.4s, v5.4s, v5.4s
     8d8: 6e26d4c6     	faddp	v6.4s, v6.4s, v6.4s
     8dc: 6e27d4e7     	faddp	v7.4s, v7.4s, v7.4s
     8e0: 6e32d655     	faddp	v21.4s, v18.4s, v18.4s
     8e4: 6e30d616     	faddp	v22.4s, v16.4s, v16.4s
     8e8: 7e30d837     	faddp	s23, v1.2s
     8ec: 7e30da7b     	faddp	s27, v19.2s
     8f0: 3dc04bf3     	ldr	q19, [sp, #0x120]
     8f4: 7e30d852     	faddp	s18, v2.2s
     8f8: 7e30d818     	faddp	s24, v0.2s
     8fc: 7e30d871     	faddp	s17, v3.2s
     900: 7e30d899     	faddp	s25, v4.2s
     904: 7e30d8b0     	faddp	s16, v5.2s
     908: 7e30d8da     	faddp	s26, v6.2s
     90c: 7e30d8e7     	faddp	s7, v7.2s
     910: 7e30da86     	faddp	s6, v20.2s
     914: ad4803e1     	ldp	q1, q0, [sp, #0x100]
     918: ad470be3     	ldp	q3, q2, [sp, #0xe0]
     91c: 7e30dabc     	faddp	s28, v21.2s
     920: 7e30dac5     	faddp	s5, v22.2s
     924: 3dc037e4     	ldr	q4, [sp, #0xd0]
     928: 6e33d673     	faddp	v19.4s, v19.4s, v19.4s
     92c: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     930: 6e21d421     	faddp	v1.4s, v1.4s, v1.4s
     934: 6e0c0638     	mov	v24.s[1], v17.s[0]
     938: 6e22d442     	faddp	v2.4s, v2.4s, v2.4s
     93c: 6e23d463     	faddp	v3.4s, v3.4s, v3.4s
     940: 6e24d484     	faddp	v4.4s, v4.4s, v4.4s
     944: 6e0c0619     	mov	v25.s[1], v16.s[0]
     948: 6e0c04fa     	mov	v26.s[1], v7.s[0]
     94c: eb08013f     	cmp	x9, x8
     950: 6e0c04db     	mov	v27.s[1], v6.s[0]
     954: ad521be7     	ldp	q7, q6, [sp, #0x240]
     958: ad5143f1     	ldp	q17, q16, [sp, #0x220]
     95c: 6e0c04bc     	mov	v28.s[1], v5.s[0]
     960: 7e30da65     	faddp	s5, v19.2s
     964: 3dc04ff3     	ldr	q19, [sp, #0x130]
     968: 6e0c0657     	mov	v23.s[1], v18.s[0]
     96c: 7e30d800     	faddp	s0, v0.2s
     970: 7e30d821     	faddp	s1, v1.2s
     974: 7e30d842     	faddp	s2, v2.2s
     978: 7e30d863     	faddp	s3, v3.2s
     97c: 7e30d884     	faddp	s4, v4.2s
     980: 6e26d4c6     	faddp	v6.4s, v6.4s, v6.4s
     984: 6e27d4e7     	faddp	v7.4s, v7.4s, v7.4s
     988: 6e30d610     	faddp	v16.4s, v16.4s, v16.4s
     98c: 6e31d631     	faddp	v17.4s, v17.4s, v17.4s
     990: 6e2bd572     	faddp	v18.4s, v11.4s, v11.4s
     994: ad567bff     	ldp	q31, q30, [sp, #0x2c0]
     998: 6e33d673     	faddp	v19.4s, v19.4s, v19.4s
     99c: 6e140417     	mov	v23.s[2], v0.s[0]
     9a0: 6e140438     	mov	v24.s[2], v1.s[0]
     9a4: 6e140459     	mov	v25.s[2], v2.s[0]
     9a8: 6e14047a     	mov	v26.s[2], v3.s[0]
     9ac: 6e14049b     	mov	v27.s[2], v4.s[0]
     9b0: 6e1404bc     	mov	v28.s[2], v5.s[0]
     9b4: 7e30d8c0     	faddp	s0, v6.2s
     9b8: 7e30d8e1     	faddp	s1, v7.2s
     9bc: ad4f1be7     	ldp	q7, q6, [sp, #0x1e0]
     9c0: 7e30da02     	faddp	s2, v16.2s
     9c4: 7e30da23     	faddp	s3, v17.2s
     9c8: ad4e43f1     	ldp	q17, q16, [sp, #0x1c0]
     9cc: 7e30da44     	faddp	s4, v18.2s
     9d0: 7e30da65     	faddp	s5, v19.2s
     9d4: 6e3ed7de     	faddp	v30.4s, v30.4s, v30.4s
     9d8: ad4d4bf3     	ldp	q19, q18, [sp, #0x1a0]
     9dc: 6e1c0417     	mov	v23.s[3], v0.s[0]
     9e0: 6e1c0438     	mov	v24.s[3], v1.s[0]
     9e4: ad4c03e1     	ldp	q1, q0, [sp, #0x180]
     9e8: 6e1c0459     	mov	v25.s[3], v2.s[0]
     9ec: 6e1c047a     	mov	v26.s[3], v3.s[0]
     9f0: 6e27d4e7     	faddp	v7.4s, v7.4s, v7.4s
     9f4: 6e1c049b     	mov	v27.s[3], v4.s[0]
     9f8: ad4b0be3     	ldp	q3, q2, [sp, #0x160]
     9fc: 6e1c04bc     	mov	v28.s[3], v5.s[0]
     a00: ad4a13e5     	ldp	q5, q4, [sp, #0x140]
     a04: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     a08: 6e21d421     	faddp	v1.4s, v1.4s, v1.4s
     a0c: 6e30d610     	faddp	v16.4s, v16.4s, v16.4s
     a10: 6e22d442     	faddp	v2.4s, v2.4s, v2.4s
     a14: 6e23d463     	faddp	v3.4s, v3.4s, v3.4s
     a18: 6e32d652     	faddp	v18.4s, v18.4s, v18.4s
     a1c: 6e25d4a5     	faddp	v5.4s, v5.4s, v5.4s
     a20: 6e33d673     	faddp	v19.4s, v19.4s, v19.4s
     a24: 6e24d484     	faddp	v4.4s, v4.4s, v4.4s
     a28: 6e26d4c6     	faddp	v6.4s, v6.4s, v6.4s
     a2c: 6e31d631     	faddp	v17.4s, v17.4s, v17.4s
     a30: 6e3fd7ff     	faddp	v31.4s, v31.4s, v31.4s
     a34: 7e30d814     	faddp	s20, v0.2s
     a38: 7e30d820     	faddp	s0, v1.2s
     a3c: 6e2fd5ed     	faddp	v13.4s, v15.4s, v15.4s
     a40: 7e30d855     	faddp	s21, v2.2s
     a44: 7e30d861     	faddp	s1, v3.2s
     a48: 7e30d8e3     	faddp	s3, v7.2s
     a4c: 7e30d8a2     	faddp	s2, v5.2s
     a50: 7e30da07     	faddp	s7, v16.2s
     a54: 7e30da50     	faddp	s16, v18.2s
     a58: 7e30da65     	faddp	s5, v19.2s
     a5c: ad504bf3     	ldp	q19, q18, [sp, #0x200]
     a60: 7e30d896     	faddp	s22, v4.2s
     a64: 7e30d8c6     	faddp	s6, v6.2s
     a68: 7e30da24     	faddp	s4, v17.2s
     a6c: 6e2cd591     	faddp	v17.4s, v12.4s, v12.4s
     a70: 6e0c06a1     	mov	v1.s[1], v21.s[0]
     a74: 6e0c0680     	mov	v0.s[1], v20.s[0]
     a78: ad53d3f5     	ldp	q21, q20, [sp, #0x270]
     a7c: 6e32d652     	faddp	v18.4s, v18.4s, v18.4s
     a80: 6e33d673     	faddp	v19.4s, v19.4s, v19.4s
     a84: 6e0c0605     	mov	v5.s[1], v16.s[0]
     a88: 6e0c06c2     	mov	v2.s[1], v22.s[0]
     a8c: 3dc09bf6     	ldr	q22, [sp, #0x260]
     a90: 6e0c04e4     	mov	v4.s[1], v7.s[0]
     a94: 6e0c04c3     	mov	v3.s[1], v6.s[0]
     a98: 7e30da26     	faddp	s6, v17.2s
     a9c: 6e34d694     	faddp	v20.4s, v20.4s, v20.4s
     aa0: 7e30da47     	faddp	s7, v18.2s
     aa4: ad5547f2     	ldp	q18, q17, [sp, #0x2a0]
     aa8: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
     aac: 7e30da70     	faddp	s16, v19.2s
     ab0: 3dc0a7f3     	ldr	q19, [sp, #0x290]
     ab4: 6e35d6b5     	faddp	v21.4s, v21.4s, v21.4s
     ab8: 6e31d631     	faddp	v17.4s, v17.4s, v17.4s
     abc: 6e32d652     	faddp	v18.4s, v18.4s, v18.4s
     ac0: 6e33d673     	faddp	v19.4s, v19.4s, v19.4s
     ac4: 7e30da94     	faddp	s20, v20.2s
     ac8: 6e1404c0     	mov	v0.s[2], v6.s[0]
     acc: 6e1404e1     	mov	v1.s[2], v7.s[0]
     ad0: 7e30dad6     	faddp	s22, v22.2s
     ad4: 6e140602     	mov	v2.s[2], v16.s[0]
     ad8: 7e30dab5     	faddp	s21, v21.2s
     adc: 7e30da26     	faddp	s6, v17.2s
     ae0: 7e30da47     	faddp	s7, v18.2s
     ae4: 7e30da70     	faddp	s16, v19.2s
     ae8: 6e140683     	mov	v3.s[2], v20.s[0]
     aec: 7e30dbb1     	faddp	s17, v29.2s
     af0: 7e30dbd2     	faddp	s18, v30.2s
     af4: 3dc0fffe     	ldr	q30, [sp, #0x3f0]
     af8: 6e1406c5     	mov	v5.s[2], v22.s[0]
     afc: 3dc0dff6     	ldr	q22, [sp, #0x370]
     b00: 6e1406a4     	mov	v4.s[2], v21.s[0]
     b04: 6e28d514     	faddp	v20.4s, v8.4s, v8.4s
     b08: 6e2ad555     	faddp	v21.4s, v10.4s, v10.4s
     b0c: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
     b10: 6e1c04c0     	mov	v0.s[3], v6.s[0]
     b14: 3dc0dbe6     	ldr	q6, [sp, #0x360]
     b18: 6e1c04e1     	mov	v1.s[3], v7.s[0]
     b1c: 6e1c0602     	mov	v2.s[3], v16.s[0]
     b20: 6e1c0623     	mov	v3.s[3], v17.s[0]
     b24: 6e26d4c7     	faddp	v7.4s, v6.4s, v6.4s
     b28: 3dc0d7e6     	ldr	q6, [sp, #0x350]
     b2c: 7e30dbf3     	faddp	s19, v31.2s
     b30: ad5dffe8     	ldp	q8, q31, [sp, #0x3b0]
     b34: 6e1c0644     	mov	v4.s[3], v18.s[0]
     b38: 6e26d4d0     	faddp	v16.4s, v6.4s, v6.4s
     b3c: 3dc0cbe6     	ldr	q6, [sp, #0x320]
     b40: 7e30dad1     	faddp	s17, v22.2s
     b44: 6e3ed7de     	faddp	v30.4s, v30.4s, v30.4s
     b48: 6e26d4dd     	faddp	v29.4s, v6.4s, v6.4s
     b4c: 7e30d8e7     	faddp	s7, v7.2s
     b50: 7e30da86     	faddp	s6, v20.2s
     b54: 6e3fd7ff     	faddp	v31.4s, v31.4s, v31.4s
     b58: 6e1c0665     	mov	v5.s[3], v19.s[0]
     b5c: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     b60: ad1b1bf1     	stp	q17, q6, [sp, #0x360]
     b64: 3dc10bf1     	ldr	q17, [sp, #0x420]
     b68: ad59cff4     	ldp	q20, q19, [sp, #0x330]
     b6c: 3d810be7     	str	q7, [sp, #0x420]
     b70: 6e31d631     	faddp	v17.4s, v17.4s, v17.4s
     b74: 7e30da07     	faddp	s7, v16.2s
     b78: 7e30dbb0     	faddp	s16, v29.2s
     b7c: 7e30daa6     	faddp	s6, v21.2s
     b80: ad5857f6     	ldp	q22, q21, [sp, #0x300]
     b84: 6e33d673     	faddp	v19.4s, v19.4s, v19.4s
     b88: 6e34d694     	faddp	v20.4s, v20.4s, v20.4s
     b8c: 3d80d7f1     	str	q17, [sp, #0x350]
     b90: 3dc107f1     	ldr	q17, [sp, #0x410]
     b94: 3d8107f0     	str	q16, [sp, #0x410]
     b98: 3dc103f0     	ldr	q16, [sp, #0x400]
     b9c: 6e35d6b5     	faddp	v21.4s, v21.4s, v21.4s
     ba0: 6e31d62f     	faddp	v15.4s, v17.4s, v17.4s
     ba4: 6e36d6ce     	faddp	v14.4s, v22.4s, v22.4s
     ba8: 6e30d60a     	faddp	v10.4s, v16.4s, v16.4s
     bac: ad5ecbf0     	ldp	q16, q18, [sp, #0x3d0]
     bb0: ad575bfd     	ldp	q29, q22, [sp, #0x2e0]
     bb4: 7e30daa9     	faddp	s9, v21.2s
     bb8: 7e30dbf5     	faddp	s21, v31.2s
     bbc: 3dc0d7ff     	ldr	q31, [sp, #0x350]
     bc0: 6e30d60c     	faddp	v12.4s, v16.4s, v16.4s
     bc4: ad5cc3f1     	ldp	q17, q16, [sp, #0x390]
     bc8: 6e32d64b     	faddp	v11.4s, v18.4s, v18.4s
     bcc: 3dc0e3f2     	ldr	q18, [sp, #0x380]
     bd0: 6e3dd7bd     	faddp	v29.4s, v29.4s, v29.4s
     bd4: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
     bd8: 6e30d610     	faddp	v16.4s, v16.4s, v16.4s
     bdc: 6e32d652     	faddp	v18.4s, v18.4s, v18.4s
     be0: 3d80fbf5     	str	q21, [sp, #0x3e0]
     be4: 7e30d915     	faddp	s21, v8.2s
     be8: 6e31d631     	faddp	v17.4s, v17.4s, v17.4s
     bec: 7e30d968     	faddp	s8, v11.2s
     bf0: 7e30da10     	faddp	s16, v16.2s
     bf4: 7e30da31     	faddp	s17, v17.2s
     bf8: 3d8103f0     	str	q16, [sp, #0x400]
     bfc: 7e30da50     	faddp	s16, v18.2s
     c00: 7e30d9d2     	faddp	s18, v14.2s
     c04: 7e30dace     	faddp	s14, v22.2s
     c08: 7e30d956     	faddp	s22, v10.2s
     c0c: 3d80fff0     	str	q16, [sp, #0x3f0]
     c10: 7e30da70     	faddp	s16, v19.2s
     c14: 7e30dbb3     	faddp	s19, v29.2s
     c18: 7e30d99d     	faddp	s29, v12.2s
     c1c: 6e0c0532     	mov	v18.s[1], v9.s[0]
     c20: 7e30dbec     	faddp	s12, v31.2s
     c24: 7e30d9ff     	faddp	s31, v15.2s
     c28: 3d80f7f0     	str	q16, [sp, #0x3d0]
     c2c: 7e30da90     	faddp	s16, v20.2s
     c30: 7e30dbd4     	faddp	s20, v30.2s
     c34: 6e0c051d     	mov	v29.s[1], v8.s[0]
     c38: 3dc107e8     	ldr	q8, [sp, #0x410]
     c3c: 7e30d9be     	faddp	s30, v13.2s
     c40: 3dc0f7e9     	ldr	q9, [sp, #0x3d0]
     c44: 6e0c059f     	mov	v31.s[1], v12.s[0]
     c48: 6e0c05d3     	mov	v19.s[1], v14.s[0]
     c4c: 6e0c0516     	mov	v22.s[1], v8.s[0]
     c50: 3dc10be8     	ldr	q8, [sp, #0x420]
     c54: 6e0c0530     	mov	v16.s[1], v9.s[0]
     c58: 3dc0fbe9     	ldr	q9, [sp, #0x3e0]
     c5c: 6e0c0507     	mov	v7.s[1], v8.s[0]
     c60: 3dc0dbe8     	ldr	q8, [sp, #0x360]
     c64: 6e0c0535     	mov	v21.s[1], v9.s[0]
     c68: 3dc0ffe9     	ldr	q9, [sp, #0x3f0]
     c6c: 6e0c051e     	mov	v30.s[1], v8.s[0]
     c70: 3dc0dfe8     	ldr	q8, [sp, #0x370]
     c74: 6e0c0534     	mov	v20.s[1], v9.s[0]
     c78: 3dc103e9     	ldr	q9, [sp, #0x400]
     c7c: 6e0c0506     	mov	v6.s[1], v8.s[0]
     c80: 3dc117e8     	ldr	q8, [sp, #0x450]
     c84: 6e0c0531     	mov	v17.s[1], v9.s[0]
     c88: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     c8c: 3d8117e8     	str	q8, [sp, #0x450]
     c90: 3dc113e8     	ldr	q8, [sp, #0x440]
     c94: 6e28d509     	faddp	v9.4s, v8.4s, v8.4s
     c98: 3dc10fe8     	ldr	q8, [sp, #0x430]
     c9c: 6e28d50a     	faddp	v10.4s, v8.4s, v8.4s
     ca0: 3dc123e8     	ldr	q8, [sp, #0x480]
     ca4: 6e28d50b     	faddp	v11.4s, v8.4s, v8.4s
     ca8: 3dc11fe8     	ldr	q8, [sp, #0x470]
     cac: 6e28d50c     	faddp	v12.4s, v8.4s, v8.4s
     cb0: 3dc11be8     	ldr	q8, [sp, #0x460]
     cb4: 7e30d94a     	faddp	s10, v10.2s
     cb8: 6e28d50d     	faddp	v13.4s, v8.4s, v8.4s
     cbc: 3dc12fe8     	ldr	q8, [sp, #0x4b0]
     cc0: 6e28d50e     	faddp	v14.4s, v8.4s, v8.4s
     cc4: 3dc12be8     	ldr	q8, [sp, #0x4a0]
     cc8: 6e140553     	mov	v19.s[2], v10.s[0]
     ccc: 7e30d98c     	faddp	s12, v12.2s
     cd0: 6e28d50f     	faddp	v15.4s, v8.4s, v8.4s
     cd4: 3dc127e8     	ldr	q8, [sp, #0x490]
     cd8: 7e30d9ad     	faddp	s13, v13.2s
     cdc: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     ce0: 7e30d9ce     	faddp	s14, v14.2s
     ce4: 6e140594     	mov	v20.s[2], v12.s[0]
     ce8: 7e30d9ef     	faddp	s15, v15.2s
     cec: 6e1405b5     	mov	v21.s[2], v13.s[0]
     cf0: 3d8127e8     	str	q8, [sp, #0x490]
     cf4: 3dc147e8     	ldr	q8, [sp, #0x510]
     cf8: 6e1405c7     	mov	v7.s[2], v14.s[0]
     cfc: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     d00: 6e1405f6     	mov	v22.s[2], v15.s[0]
     d04: 3d8147e8     	str	q8, [sp, #0x510]
     d08: 3dc143e8     	ldr	q8, [sp, #0x500]
     d0c: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     d10: 3d812fe8     	str	q8, [sp, #0x4b0]
     d14: 3dc13fe8     	ldr	q8, [sp, #0x4f0]
     d18: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     d1c: 3d812be8     	str	q8, [sp, #0x4a0]
     d20: 3dc117e8     	ldr	q8, [sp, #0x450]
     d24: 7e30d908     	faddp	s8, v8.2s
     d28: 3d8143e8     	str	q8, [sp, #0x500]
     d2c: 7e30d928     	faddp	s8, v9.2s
     d30: 3dc147e9     	ldr	q9, [sp, #0x510]
     d34: 7e30d929     	faddp	s9, v9.2s
     d38: 3d8123e8     	str	q8, [sp, #0x480]
     d3c: 7e30d968     	faddp	s8, v11.2s
     d40: 3dc123ea     	ldr	q10, [sp, #0x480]
     d44: 3d8147e9     	str	q9, [sp, #0x510]
     d48: 3dc12fe9     	ldr	q9, [sp, #0x4b0]
     d4c: 6e140552     	mov	v18.s[2], v10.s[0]
     d50: 3dc143ea     	ldr	q10, [sp, #0x500]
     d54: 3d813fe8     	str	q8, [sp, #0x4f0]
     d58: 3dc127e8     	ldr	q8, [sp, #0x490]
     d5c: 7e30d92b     	faddp	s11, v9.2s
     d60: 3dc12be9     	ldr	q9, [sp, #0x4a0]
     d64: 6e140550     	mov	v16.s[2], v10.s[0]
     d68: 3dc13fea     	ldr	q10, [sp, #0x4f0]
     d6c: 7e30d908     	faddp	s8, v8.2s
     d70: 7e30d929     	faddp	s9, v9.2s
     d74: 6e140551     	mov	v17.s[2], v10.s[0]
     d78: 6e14057e     	mov	v30.s[2], v11.s[0]
     d7c: 6e14051d     	mov	v29.s[2], v8.s[0]
     d80: 3dc147e8     	ldr	q8, [sp, #0x510]
     d84: 6e14053f     	mov	v31.s[2], v9.s[0]
     d88: 6e140506     	mov	v6.s[2], v8.s[0]
     d8c: 3dc13be8     	ldr	q8, [sp, #0x4e0]
     d90: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     d94: 3d8147e8     	str	q8, [sp, #0x510]
     d98: 3dc137e8     	ldr	q8, [sp, #0x4d0]
     d9c: 6e28d509     	faddp	v9.4s, v8.4s, v8.4s
     da0: 3dc133e8     	ldr	q8, [sp, #0x4c0]
     da4: 6e28d50a     	faddp	v10.4s, v8.4s, v8.4s
     da8: 3dc153e8     	ldr	q8, [sp, #0x540]
     dac: 6e28d50b     	faddp	v11.4s, v8.4s, v8.4s
     db0: 3dc14fe8     	ldr	q8, [sp, #0x530]
     db4: 6e28d50c     	faddp	v12.4s, v8.4s, v8.4s
     db8: 3dc14be8     	ldr	q8, [sp, #0x520]
     dbc: 7e30d94a     	faddp	s10, v10.2s
     dc0: 6e28d50d     	faddp	v13.4s, v8.4s, v8.4s
     dc4: 3dc15fe8     	ldr	q8, [sp, #0x570]
     dc8: 6e28d50e     	faddp	v14.4s, v8.4s, v8.4s
     dcc: 3dc15be8     	ldr	q8, [sp, #0x560]
     dd0: 6e1c0553     	mov	v19.s[3], v10.s[0]
     dd4: 7e30d98c     	faddp	s12, v12.2s
     dd8: 6e28d50f     	faddp	v15.4s, v8.4s, v8.4s
     ddc: 3dc157e8     	ldr	q8, [sp, #0x550]
     de0: 7e30d9ad     	faddp	s13, v13.2s
     de4: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     de8: 7e30d9ce     	faddp	s14, v14.2s
     dec: 6e1c0594     	mov	v20.s[3], v12.s[0]
     df0: 7e30d9ef     	faddp	s15, v15.2s
     df4: 6e1c05b5     	mov	v21.s[3], v13.s[0]
     df8: 3d8157e8     	str	q8, [sp, #0x550]
     dfc: 3dc16be8     	ldr	q8, [sp, #0x5a0]
     e00: 6e1c05c7     	mov	v7.s[3], v14.s[0]
     e04: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     e08: 6e1c05f6     	mov	v22.s[3], v15.s[0]
     e0c: 3d816be8     	str	q8, [sp, #0x5a0]
     e10: 3dc167e8     	ldr	q8, [sp, #0x590]
     e14: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     e18: 3d815fe8     	str	q8, [sp, #0x570]
     e1c: 3dc163e8     	ldr	q8, [sp, #0x580]
     e20: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
     e24: 3d815be8     	str	q8, [sp, #0x560]
     e28: 3dc147e8     	ldr	q8, [sp, #0x510]
     e2c: 7e30d908     	faddp	s8, v8.2s
     e30: 3d8167e8     	str	q8, [sp, #0x590]
     e34: 7e30d928     	faddp	s8, v9.2s
     e38: 3dc16be9     	ldr	q9, [sp, #0x5a0]
     e3c: 7e30d929     	faddp	s9, v9.2s
     e40: 3d8153e8     	str	q8, [sp, #0x540]
     e44: 7e30d968     	faddp	s8, v11.2s
     e48: 3dc153ea     	ldr	q10, [sp, #0x540]
     e4c: 3d816be9     	str	q9, [sp, #0x5a0]
     e50: 3dc15fe9     	ldr	q9, [sp, #0x570]
     e54: 6e1c0552     	mov	v18.s[3], v10.s[0]
     e58: 3dc167ea     	ldr	q10, [sp, #0x590]
     e5c: 3d8163e8     	str	q8, [sp, #0x580]
     e60: 3dc157e8     	ldr	q8, [sp, #0x550]
     e64: 7e30d92b     	faddp	s11, v9.2s
     e68: 3dc15be9     	ldr	q9, [sp, #0x560]
     e6c: 6e1c0550     	mov	v16.s[3], v10.s[0]
     e70: 3dc163ea     	ldr	q10, [sp, #0x580]
     e74: 7e30d908     	faddp	s8, v8.2s
     e78: 7e30d929     	faddp	s9, v9.2s
     e7c: 6e1c0551     	mov	v17.s[3], v10.s[0]
     e80: 6e1c057e     	mov	v30.s[3], v11.s[0]
     e84: 6e1c051d     	mov	v29.s[3], v8.s[0]
     e88: 3dc16be8     	ldr	q8, [sp, #0x5a0]
     e8c: 6e1c053f     	mov	v31.s[3], v9.s[0]
     e90: 6e1c0506     	mov	v6.s[3], v8.s[0]
     e94: 54000540     	b.eq	0xf3c <sgemm_micro_6x16_varK+0xf3c>
     e98: 5280030a     	mov	w10, #0x18              // =24
     e9c: 8b09184b     	add	x11, x2, x9, lsl #6
     ea0: cb090108     	sub	x8, x8, x9
     ea4: 9baa052a     	umaddl	x10, w9, w10, x1
     ea8: 91008169     	add	x9, x11, #0x20
     eac: 9100314a     	add	x10, x10, #0xc
     eb0: aa0a03eb     	mov	x11, x10
     eb4: 2d7ea548     	ldp	s8, s9, [x10, #-0xc]
     eb8: bc5fc14a     	ldur	s10, [x10, #-0x4]
     ebc: 4ddfc96b     	ld1r	{ v11.4s }, [x11], #4
     ec0: ad7f352c     	ldp	q12, q13, [x9, #-0x20]
     ec4: f1000508     	subs	x8, x8, #0x1
     ec8: acc23d2e     	ldp	q14, q15, [x9], #0x40
     ecc: 4f881197     	fmla	v23.4s, v12.4s, v8.s[0]
     ed0: 4f8811b8     	fmla	v24.4s, v13.4s, v8.s[0]
     ed4: 4f8811d9     	fmla	v25.4s, v14.4s, v8.s[0]
     ed8: 4f8811fa     	fmla	v26.4s, v15.4s, v8.s[0]
     edc: bd400168     	ldr	s8, [x11]
     ee0: 4f89119b     	fmla	v27.4s, v12.4s, v9.s[0]
     ee4: 4f8911bc     	fmla	v28.4s, v13.4s, v9.s[0]
     ee8: 4f8911c2     	fmla	v2.4s, v14.4s, v9.s[0]
     eec: 4f8911e1     	fmla	v1.4s, v15.4s, v9.s[0]
     ef0: bd400949     	ldr	s9, [x10, #0x8]
     ef4: 4f8a1180     	fmla	v0.4s, v12.4s, v10.s[0]
     ef8: 4f8a11a5     	fmla	v5.4s, v13.4s, v10.s[0]
     efc: 9100614a     	add	x10, x10, #0x18
     f00: 4f8a11c4     	fmla	v4.4s, v14.4s, v10.s[0]
     f04: 4f8a11e3     	fmla	v3.4s, v15.4s, v10.s[0]
     f08: 4e2bcd93     	fmla	v19.4s, v12.4s, v11.4s
     f0c: 4e2bcdb2     	fmla	v18.4s, v13.4s, v11.4s
     f10: 4e2bcdd0     	fmla	v16.4s, v14.4s, v11.4s
     f14: 4e2bcdf5     	fmla	v21.4s, v15.4s, v11.4s
     f18: 4f881194     	fmla	v20.4s, v12.4s, v8.s[0]
     f1c: 4f8811b1     	fmla	v17.4s, v13.4s, v8.s[0]
     f20: 4f8811dd     	fmla	v29.4s, v14.4s, v8.s[0]
     f24: 4f8811f6     	fmla	v22.4s, v15.4s, v8.s[0]
     f28: 4f891187     	fmla	v7.4s, v12.4s, v9.s[0]
     f2c: 4f8911bf     	fmla	v31.4s, v13.4s, v9.s[0]
     f30: 4f8911de     	fmla	v30.4s, v14.4s, v9.s[0]
     f34: 4f8911e6     	fmla	v6.4s, v15.4s, v9.s[0]
     f38: 54fffbc1     	b.ne	0xeb0 <sgemm_micro_6x16_varK+0xeb0>
     f3c: 9116c3ff     	add	sp, sp, #0x5b0
     f40: 6d4323e9     	ldp	d9, d8, [sp, #0x30]
     f44: f94023fd     	ldr	x29, [sp, #0x40]
     f48: 6d422beb     	ldp	d11, d10, [sp, #0x20]
     f4c: 6d4133ed     	ldp	d13, d12, [sp, #0x10]
     f50: 6cc53bef     	ldp	d15, d14, [sp], #0x50
     f54: ad006077     	stp	q23, q24, [x3]
     f58: ad016879     	stp	q25, q26, [x3, #0x20]
     f5c: ad02707b     	stp	q27, q28, [x3, #0x40]
     f60: ad030462     	stp	q2, q1, [x3, #0x60]
     f64: ad041460     	stp	q0, q5, [x3, #0x80]
     f68: ad050c64     	stp	q4, q3, [x3, #0xa0]
     f6c: ad064873     	stp	q19, q18, [x3, #0xc0]
     f70: ad075470     	stp	q16, q21, [x3, #0xe0]
     f74: ad084474     	stp	q20, q17, [x3, #0x100]
     f78: ad09587d     	stp	q29, q22, [x3, #0x120]
     f7c: ad0a7c67     	stp	q7, q31, [x3, #0x140]
     f80: ad0b187e     	stp	q30, q6, [x3, #0x160]
     f84: d65f03c0     	ret
