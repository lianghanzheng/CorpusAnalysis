
/tmp/acl.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <kai_kernel_matmul_clamp_f32_f32_f32p16x1b_6x16_neon_mla_cortexa55>:
       0: a9b757f4     	stp	x20, x21, [sp, #-0x90]!
       4: a9015ff6     	stp	x22, x23, [sp, #0x10]
       8: a90267f8     	stp	x24, x25, [sp, #0x20]
       c: a9036ffa     	stp	x26, x27, [sp, #0x30]
      10: f90023fc     	str	x28, [sp, #0x40]
      14: 6d04a7e8     	stp	d8, d9, [sp, #0x48]
      18: 6d05afea     	stp	d10, d11, [sp, #0x58]
      1c: 6d06b7ec     	stp	d12, d13, [sp, #0x68]
      20: 6d07bfee     	stp	d14, d15, [sp, #0x78]

0000000000000024 <label_1>:
      24: f100183f     	cmp	x1, #0x6
      28: 5401338a     	b.ge	0x2698 <label_166>
      2c: f100103f     	cmp	x1, #0x4
      30: 5400db2c     	b.gt	0x1b94 <label_133>
      34: 54009040     	b.eq	0x123c <label_100>
      38: f100083f     	cmp	x1, #0x2
      3c: 540052ac     	b.gt	0xa90 <label_67>
      40: 54002280     	b.eq	0x490 <label_34>
      44: f9400c48     	ldr	x8, [x2, #0x18]
      48: f9401051     	ldr	x17, [x2, #0x20]
      4c: f9402050     	ldr	x16, [x2, #0x40]

0000000000000050 <label_2>:
      50: b40000f1     	cbz	x17, 0x6c <label_3>
      54: 3dc00228     	ldr	q8, [x17]
      58: 3dc00629     	ldr	q9, [x17, #0x10]
      5c: 3dc00a2a     	ldr	q10, [x17, #0x20]
      60: 3dc00e2b     	ldr	q11, [x17, #0x30]
      64: 91010231     	add	x17, x17, #0x40
      68: 1400003c     	b	0x158 <label_14>

000000000000006c <label_3>:
      6c: 360006e3     	tbz	w3, #0x0, 0x148 <label_13>
      70: f100411f     	cmp	x8, #0x10
      74: 5400060a     	b.ge	0x134 <label_12>
      78: 36180328     	tbz	w8, #0x3, 0xdc <label_7>
      7c: 4cdf7a08     	ld1	{ v8.4s }, [x16], #16
      80: 4cdf7a09     	ld1	{ v9.4s }, [x16], #16
      84: 36100188     	tbz	w8, #0x2, 0xb4 <label_5>
      88: 4cdf7a0a     	ld1	{ v10.4s }, [x16], #16
      8c: 360800c8     	tbz	w8, #0x1, 0xa4 <label_4>
      90: fc40860b     	ldr	d11, [x16], #0x8
      94: d2800714     	mov	x20, #0x38              // =56
      98: 360004a8     	tbz	w8, #0x0, 0x12c <label_11>
      9c: 4d40820b     	ld1	{ v11.s }[2], [x16]
      a0: 14000023     	b	0x12c <label_11>

00000000000000a4 <label_4>:
      a4: d2800614     	mov	x20, #0x30              // =48
      a8: 36000428     	tbz	w8, #0x0, 0x12c <label_11>
      ac: bd40020b     	ldr	s11, [x16]
      b0: 1400001f     	b	0x12c <label_11>

00000000000000b4 <label_5>:
      b4: 360800c8     	tbz	w8, #0x1, 0xcc <label_6>
      b8: fc40860a     	ldr	d10, [x16], #0x8
      bc: d2800514     	mov	x20, #0x28              // =40
      c0: 36000368     	tbz	w8, #0x0, 0x12c <label_11>
      c4: 4d40820a     	ld1	{ v10.s }[2], [x16]
      c8: 14000019     	b	0x12c <label_11>

00000000000000cc <label_6>:
      cc: d2800414     	mov	x20, #0x20              // =32
      d0: 360002e8     	tbz	w8, #0x0, 0x12c <label_11>
      d4: bd40020a     	ldr	s10, [x16]
      d8: 14000015     	b	0x12c <label_11>

00000000000000dc <label_7>:
      dc: 36100188     	tbz	w8, #0x2, 0x10c <label_9>
      e0: 4cdf7a08     	ld1	{ v8.4s }, [x16], #16
      e4: 360800c8     	tbz	w8, #0x1, 0xfc <label_8>
      e8: fc408609     	ldr	d9, [x16], #0x8
      ec: d2800314     	mov	x20, #0x18              // =24
      f0: 360001e8     	tbz	w8, #0x0, 0x12c <label_11>
      f4: 4d408209     	ld1	{ v9.s }[2], [x16]
      f8: 1400000d     	b	0x12c <label_11>

00000000000000fc <label_8>:
      fc: d2800214     	mov	x20, #0x10              // =16
     100: 36000168     	tbz	w8, #0x0, 0x12c <label_11>
     104: bd400209     	ldr	s9, [x16]
     108: 14000009     	b	0x12c <label_11>

000000000000010c <label_9>:
     10c: 360800c8     	tbz	w8, #0x1, 0x124 <label_10>
     110: fc408608     	ldr	d8, [x16], #0x8
     114: d2800114     	mov	x20, #0x8               // =8
     118: 360000a8     	tbz	w8, #0x0, 0x12c <label_11>
     11c: 4d408208     	ld1	{ v8.s }[2], [x16]
     120: 14000003     	b	0x12c <label_11>

0000000000000124 <label_10>:
     124: bd400208     	ldr	s8, [x16]
     128: d2800014     	mov	x20, #0x0               // =0

000000000000012c <label_11>:
     12c: cb140210     	sub	x16, x16, x20
     130: 1400000a     	b	0x158 <label_14>

0000000000000134 <label_12>:
     134: 3dc00208     	ldr	q8, [x16]
     138: 3dc00609     	ldr	q9, [x16, #0x10]
     13c: 3dc00a0a     	ldr	q10, [x16, #0x20]
     140: 3dc00e0b     	ldr	q11, [x16, #0x30]
     144: 14000005     	b	0x158 <label_14>

0000000000000148 <label_13>:
     148: 4f00e408     	movi	v8.16b, #0x0
     14c: 4f00e409     	movi	v9.16b, #0x0
     150: 4f00e40a     	movi	v10.16b, #0x0
     154: 4f00e40b     	movi	v11.16b, #0x0

0000000000000158 <label_14>:
     158: d280000f     	mov	x15, #0x0               // =0

000000000000015c <label_15>:
     15c: f9400854     	ldr	x20, [x2, #0x10]
     160: f9401c55     	ldr	x21, [x2, #0x38]
     164: b86f7a8e     	ldr	w14, [x20, x15, lsl #2]
     168: 36180103     	tbz	w3, #0x3, 0x188 <label_16>
     16c: f86f7814     	ldr	x20, [x0, x15, lsl #3]
     170: 8b150e94     	add	x20, x20, x21, lsl #3
     174: f940028d     	ldr	x13, [x20]
     178: b50000af     	cbnz	x15, 0x18c <label_17>
     17c: f9401854     	ldr	x20, [x2, #0x30]
     180: 8b1409ad     	add	x13, x13, x20, lsl #2
     184: 14000002     	b	0x18c <label_17>

0000000000000188 <label_16>:
     188: aa0003ed     	mov	x13, x0

000000000000018c <label_17>:
     18c: f10011df     	cmp	x14, #0x4
     190: 54000e2b     	b.lt	0x354 <label_20>
     194: 3dc001a0     	ldr	q0, [x13]
     198: f10021df     	cmp	x14, #0x8
     19c: 3dc00226     	ldr	q6, [x17]
     1a0: 3dc00627     	ldr	q7, [x17, #0x10]
     1a4: 5400094b     	b.lt	0x2cc <label_19>

00000000000001a8 <label_18>:
     1a8: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     1ac: fd401226     	ldr	d6, [x17, #0x20]
     1b0: f9401635     	ldr	x21, [x17, #0x28]
     1b4: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     1b8: fd401a27     	ldr	d7, [x17, #0x30]
     1bc: 910041ad     	add	x13, x13, #0x10
     1c0: f9401e34     	ldr	x20, [x17, #0x38]
     1c4: d10011ce     	sub	x14, x14, #0x4
     1c8: 4e181ea6     	mov	v6.d[1], x21
     1cc: f9402635     	ldr	x21, [x17, #0x48]
     1d0: f94005b6     	ldr	x22, [x13, #0x8]
     1d4: f10021df     	cmp	x14, #0x8
     1d8: 4e181e87     	mov	v7.d[1], x20
     1dc: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     1e0: fd402226     	ldr	d6, [x17, #0x40]
     1e4: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     1e8: fd402a27     	ldr	d7, [x17, #0x50]
     1ec: f9402e34     	ldr	x20, [x17, #0x58]
     1f0: 4e181ea6     	mov	v6.d[1], x21
     1f4: f9403635     	ldr	x21, [x17, #0x68]
     1f8: f98041a0     	prfm	pldl1keep, [x13, #0x80]
     1fc: 4e181e87     	mov	v7.d[1], x20
     200: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
     204: fd403226     	ldr	d6, [x17, #0x60]
     208: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
     20c: fd403a27     	ldr	d7, [x17, #0x70]
     210: f9403e34     	ldr	x20, [x17, #0x78]
     214: 4e181ea6     	mov	v6.d[1], x21
     218: f9404635     	ldr	x21, [x17, #0x88]
     21c: 4e181e87     	mov	v7.d[1], x20
     220: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
     224: fd404226     	ldr	d6, [x17, #0x80]
     228: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
     22c: fd404a27     	ldr	d7, [x17, #0x90]
     230: f9404e34     	ldr	x20, [x17, #0x98]
     234: 4e181ea6     	mov	v6.d[1], x21
     238: f9405635     	ldr	x21, [x17, #0xa8]
     23c: 4e181e87     	mov	v7.d[1], x20
     240: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
     244: fd405226     	ldr	d6, [x17, #0xa0]
     248: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
     24c: fd405a27     	ldr	d7, [x17, #0xb0]
     250: f9405e34     	ldr	x20, [x17, #0xb8]
     254: 4e181ea6     	mov	v6.d[1], x21
     258: f9406635     	ldr	x21, [x17, #0xc8]
     25c: 4e181e87     	mov	v7.d[1], x20
     260: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
     264: fd406226     	ldr	d6, [x17, #0xc0]
     268: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
     26c: fd406a27     	ldr	d7, [x17, #0xd0]
     270: f9406e34     	ldr	x20, [x17, #0xd8]
     274: 4e181ea6     	mov	v6.d[1], x21
     278: f9407635     	ldr	x21, [x17, #0xe8]
     27c: 4e181e87     	mov	v7.d[1], x20
     280: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
     284: fd407226     	ldr	d6, [x17, #0xe0]
     288: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
     28c: fd407a27     	ldr	d7, [x17, #0xf0]
     290: f9407e34     	ldr	x20, [x17, #0xf8]
     294: 91040231     	add	x17, x17, #0x100
     298: 4e181ea6     	mov	v6.d[1], x21
     29c: f9400635     	ldr	x21, [x17, #0x8]
     2a0: 4e181e87     	mov	v7.d[1], x20
     2a4: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
     2a8: fd400226     	ldr	d6, [x17]
     2ac: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
     2b0: fd4001a0     	ldr	d0, [x13]
     2b4: fd400a27     	ldr	d7, [x17, #0x10]
     2b8: f9400e34     	ldr	x20, [x17, #0x18]
     2bc: 4e181ea6     	mov	v6.d[1], x21
     2c0: 4e181ec0     	mov	v0.d[1], x22
     2c4: 4e181e87     	mov	v7.d[1], x20
     2c8: 54fff70a     	b.ge	0x1a8 <label_18>

00000000000002cc <label_19>:
     2cc: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     2d0: 3dc00a26     	ldr	q6, [x17, #0x20]
     2d4: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     2d8: 3dc00e27     	ldr	q7, [x17, #0x30]
     2dc: 910041ad     	add	x13, x13, #0x10
     2e0: d10011ce     	sub	x14, x14, #0x4
     2e4: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     2e8: 3dc01226     	ldr	q6, [x17, #0x40]
     2ec: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     2f0: 3dc01627     	ldr	q7, [x17, #0x50]
     2f4: f98041a0     	prfm	pldl1keep, [x13, #0x80]
     2f8: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
     2fc: 3dc01a26     	ldr	q6, [x17, #0x60]
     300: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
     304: 3dc01e27     	ldr	q7, [x17, #0x70]
     308: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
     30c: 3dc02226     	ldr	q6, [x17, #0x80]
     310: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
     314: 3dc02627     	ldr	q7, [x17, #0x90]
     318: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
     31c: 3dc02a26     	ldr	q6, [x17, #0xa0]
     320: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
     324: 3dc02e27     	ldr	q7, [x17, #0xb0]
     328: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
     32c: 3dc03226     	ldr	q6, [x17, #0xc0]
     330: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
     334: 3dc03627     	ldr	q7, [x17, #0xd0]
     338: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
     33c: 3dc03a26     	ldr	q6, [x17, #0xe0]
     340: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
     344: 3dc03e27     	ldr	q7, [x17, #0xf0]
     348: 91040231     	add	x17, x17, #0x100
     34c: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
     350: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]

0000000000000354 <label_20>:
     354: b40001ae     	cbz	x14, 0x388 <label_22>

0000000000000358 <label_21>:
     358: bc4045a0     	ldr	s0, [x13], #0x4
     35c: d10005ce     	sub	x14, x14, #0x1
     360: 3dc00226     	ldr	q6, [x17]
     364: 3dc00627     	ldr	q7, [x17, #0x10]
     368: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     36c: 3dc00a26     	ldr	q6, [x17, #0x20]
     370: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     374: 3dc00e27     	ldr	q7, [x17, #0x30]
     378: 91010231     	add	x17, x17, #0x40
     37c: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     380: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     384: b5fffeae     	cbnz	x14, 0x358 <label_21>

0000000000000388 <label_22>:
     388: b9400854     	ldr	w20, [x2, #0x8]
     38c: 910005ef     	add	x15, x15, #0x1
     390: eb1401ff     	cmp	x15, x20
     394: 54ffee41     	b.ne	0x15c <label_15>
     398: f9800210     	prfm	pstl1keep, [x16]
     39c: 360801a3     	tbz	w3, #0x1, 0x3d0 <label_23>
     3a0: 91000055     	add	x21, x2, #0x0
     3a4: 91001054     	add	x20, x2, #0x4
     3a8: 4d40cab1     	ld1r	{ v17.4s }, [x21]
     3ac: 4d40ca90     	ld1r	{ v16.4s }, [x20]
     3b0: 4eb1f508     	fmin	v8.4s, v8.4s, v17.4s
     3b4: 4eb1f529     	fmin	v9.4s, v9.4s, v17.4s
     3b8: 4eb1f54a     	fmin	v10.4s, v10.4s, v17.4s
     3bc: 4eb1f56b     	fmin	v11.4s, v11.4s, v17.4s
     3c0: 4e30f508     	fmax	v8.4s, v8.4s, v16.4s
     3c4: 4e30f529     	fmax	v9.4s, v9.4s, v16.4s
     3c8: 4e30f54a     	fmax	v10.4s, v10.4s, v16.4s
     3cc: 4e30f56b     	fmax	v11.4s, v11.4s, v16.4s

00000000000003d0 <label_23>:
     3d0: f100411f     	cmp	x8, #0x10
     3d4: 540004ea     	b.ge	0x470 <label_32>
     3d8: 361802a8     	tbz	w8, #0x3, 0x42c <label_27>
     3dc: 4c9f7a08     	st1	{ v8.4s }, [x16], #16
     3e0: 4c9f7a09     	st1	{ v9.4s }, [x16], #16
     3e4: 36100148     	tbz	w8, #0x2, 0x40c <label_25>
     3e8: 4c9f7a0a     	st1	{ v10.4s }, [x16], #16
     3ec: 360800a8     	tbz	w8, #0x1, 0x400 <label_24>
     3f0: fc00860b     	str	d11, [x16], #0x8
     3f4: 360003c8     	tbz	w8, #0x0, 0x46c <label_31>
     3f8: 4d00820b     	st1	{ v11.s }[2], [x16]
     3fc: 1400001c     	b	0x46c <label_31>

0000000000000400 <label_24>:
     400: 36000368     	tbz	w8, #0x0, 0x46c <label_31>
     404: bd00020b     	str	s11, [x16]
     408: 14000019     	b	0x46c <label_31>

000000000000040c <label_25>:
     40c: 360800a8     	tbz	w8, #0x1, 0x420 <label_26>
     410: fc00860a     	str	d10, [x16], #0x8
     414: 360002c8     	tbz	w8, #0x0, 0x46c <label_31>
     418: 4d00820a     	st1	{ v10.s }[2], [x16]
     41c: 14000014     	b	0x46c <label_31>

0000000000000420 <label_26>:
     420: 36000268     	tbz	w8, #0x0, 0x46c <label_31>
     424: bd00020a     	str	s10, [x16]
     428: 14000011     	b	0x46c <label_31>

000000000000042c <label_27>:
     42c: 36100148     	tbz	w8, #0x2, 0x454 <label_29>
     430: 4c9f7a08     	st1	{ v8.4s }, [x16], #16
     434: 360800a8     	tbz	w8, #0x1, 0x448 <label_28>
     438: fc008609     	str	d9, [x16], #0x8
     43c: 36000188     	tbz	w8, #0x0, 0x46c <label_31>
     440: 4d008209     	st1	{ v9.s }[2], [x16]
     444: 1400000a     	b	0x46c <label_31>

0000000000000448 <label_28>:
     448: 36000128     	tbz	w8, #0x0, 0x46c <label_31>
     44c: bd000209     	str	s9, [x16]
     450: 14000007     	b	0x46c <label_31>

0000000000000454 <label_29>:
     454: 360800a8     	tbz	w8, #0x1, 0x468 <label_30>
     458: fc008608     	str	d8, [x16], #0x8
     45c: 36000088     	tbz	w8, #0x0, 0x46c <label_31>
     460: 4d008208     	st1	{ v8.s }[2], [x16]
     464: 14000002     	b	0x46c <label_31>

0000000000000468 <label_30>:
     468: bd000208     	str	s8, [x16]

000000000000046c <label_31>:
     46c: 14000006     	b	0x484 <label_33>

0000000000000470 <label_32>:
     470: 3d800208     	str	q8, [x16]
     474: 3d800609     	str	q9, [x16, #0x10]
     478: 3d800a0a     	str	q10, [x16, #0x20]
     47c: 3d800e0b     	str	q11, [x16, #0x30]
     480: 91010210     	add	x16, x16, #0x40

0000000000000484 <label_33>:
     484: f1004108     	subs	x8, x8, #0x10
     488: 54ffde4c     	b.gt	0x50 <label_2>
     48c: 14000bbc     	b	0x337c <label_200>

0000000000000490 <label_34>:
     490: f9400c48     	ldr	x8, [x2, #0x18]
     494: f9401051     	ldr	x17, [x2, #0x20]
     498: f9402050     	ldr	x16, [x2, #0x40]

000000000000049c <label_35>:
     49c: b4000171     	cbz	x17, 0x4c8 <label_36>
     4a0: 3dc00228     	ldr	q8, [x17]
     4a4: 3dc00629     	ldr	q9, [x17, #0x10]
     4a8: 3dc00a2a     	ldr	q10, [x17, #0x20]
     4ac: 3dc00e2b     	ldr	q11, [x17, #0x30]
     4b0: 4ea81d0c     	mov	v12.16b, v8.16b
     4b4: 4ea91d2d     	mov	v13.16b, v9.16b
     4b8: 91010231     	add	x17, x17, #0x40
     4bc: 4eaa1d4e     	mov	v14.16b, v10.16b
     4c0: 4eab1d6f     	mov	v15.16b, v11.16b
     4c4: 14000056     	b	0x61c <label_47>

00000000000004c8 <label_36>:
     4c8: 360009a3     	tbz	w3, #0x0, 0x5fc <label_46>
     4cc: f9401454     	ldr	x20, [x2, #0x28]
     4d0: f100411f     	cmp	x8, #0x10
     4d4: 8b140a1a     	add	x26, x16, x20, lsl #2
     4d8: 5400080a     	b.ge	0x5d8 <label_45>
     4dc: 36180448     	tbz	w8, #0x3, 0x564 <label_40>
     4e0: 4cdf7a08     	ld1	{ v8.4s }, [x16], #16
     4e4: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
     4e8: 4cdf7a09     	ld1	{ v9.4s }, [x16], #16
     4ec: 4cdf7b4d     	ld1	{ v13.4s }, [x26], #16
     4f0: 36100208     	tbz	w8, #0x2, 0x530 <label_38>
     4f4: 4cdf7a0a     	ld1	{ v10.4s }, [x16], #16
     4f8: 4cdf7b4e     	ld1	{ v14.4s }, [x26], #16
     4fc: 36080108     	tbz	w8, #0x1, 0x51c <label_37>
     500: fc40860b     	ldr	d11, [x16], #0x8
     504: d2800714     	mov	x20, #0x38              // =56
     508: fc40874f     	ldr	d15, [x26], #0x8
     50c: 36000628     	tbz	w8, #0x0, 0x5d0 <label_44>
     510: 4d40820b     	ld1	{ v11.s }[2], [x16]
     514: 4d40834f     	ld1	{ v15.s }[2], [x26]
     518: 1400002e     	b	0x5d0 <label_44>

000000000000051c <label_37>:
     51c: d2800614     	mov	x20, #0x30              // =48
     520: 36000588     	tbz	w8, #0x0, 0x5d0 <label_44>
     524: bd40020b     	ldr	s11, [x16]
     528: bd40034f     	ldr	s15, [x26]
     52c: 14000029     	b	0x5d0 <label_44>

0000000000000530 <label_38>:
     530: 36080108     	tbz	w8, #0x1, 0x550 <label_39>
     534: fc40860a     	ldr	d10, [x16], #0x8
     538: d2800514     	mov	x20, #0x28              // =40
     53c: fc40874e     	ldr	d14, [x26], #0x8
     540: 36000488     	tbz	w8, #0x0, 0x5d0 <label_44>
     544: 4d40820a     	ld1	{ v10.s }[2], [x16]
     548: 4d40834e     	ld1	{ v14.s }[2], [x26]
     54c: 14000021     	b	0x5d0 <label_44>

0000000000000550 <label_39>:
     550: d2800414     	mov	x20, #0x20              // =32
     554: 360003e8     	tbz	w8, #0x0, 0x5d0 <label_44>
     558: bd40020a     	ldr	s10, [x16]
     55c: bd40034e     	ldr	s14, [x26]
     560: 1400001c     	b	0x5d0 <label_44>

0000000000000564 <label_40>:
     564: 36100208     	tbz	w8, #0x2, 0x5a4 <label_42>
     568: 4cdf7a08     	ld1	{ v8.4s }, [x16], #16
     56c: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
     570: 36080108     	tbz	w8, #0x1, 0x590 <label_41>
     574: fc408609     	ldr	d9, [x16], #0x8
     578: d2800314     	mov	x20, #0x18              // =24
     57c: fc40874d     	ldr	d13, [x26], #0x8
     580: 36000288     	tbz	w8, #0x0, 0x5d0 <label_44>
     584: 4d408209     	ld1	{ v9.s }[2], [x16]
     588: 4d40834d     	ld1	{ v13.s }[2], [x26]
     58c: 14000011     	b	0x5d0 <label_44>

0000000000000590 <label_41>:
     590: d2800214     	mov	x20, #0x10              // =16
     594: 360001e8     	tbz	w8, #0x0, 0x5d0 <label_44>
     598: bd400209     	ldr	s9, [x16]
     59c: bd40034d     	ldr	s13, [x26]
     5a0: 1400000c     	b	0x5d0 <label_44>

00000000000005a4 <label_42>:
     5a4: 36080108     	tbz	w8, #0x1, 0x5c4 <label_43>
     5a8: fc408608     	ldr	d8, [x16], #0x8
     5ac: d2800114     	mov	x20, #0x8               // =8
     5b0: fc40874c     	ldr	d12, [x26], #0x8
     5b4: 360000e8     	tbz	w8, #0x0, 0x5d0 <label_44>
     5b8: 4d408208     	ld1	{ v8.s }[2], [x16]
     5bc: 4d40834c     	ld1	{ v12.s }[2], [x26]
     5c0: 14000004     	b	0x5d0 <label_44>

00000000000005c4 <label_43>:
     5c4: bd400208     	ldr	s8, [x16]
     5c8: d2800014     	mov	x20, #0x0               // =0
     5cc: bd40034c     	ldr	s12, [x26]

00000000000005d0 <label_44>:
     5d0: cb140210     	sub	x16, x16, x20
     5d4: 14000012     	b	0x61c <label_47>

00000000000005d8 <label_45>:
     5d8: 3dc00208     	ldr	q8, [x16]
     5dc: 3dc00609     	ldr	q9, [x16, #0x10]
     5e0: 3dc00a0a     	ldr	q10, [x16, #0x20]
     5e4: 3dc00e0b     	ldr	q11, [x16, #0x30]
     5e8: 3dc0034c     	ldr	q12, [x26]
     5ec: 3dc0074d     	ldr	q13, [x26, #0x10]
     5f0: 3dc00b4e     	ldr	q14, [x26, #0x20]
     5f4: 3dc00f4f     	ldr	q15, [x26, #0x30]
     5f8: 14000009     	b	0x61c <label_47>

00000000000005fc <label_46>:
     5fc: 4f00e408     	movi	v8.16b, #0x0
     600: 4f00e409     	movi	v9.16b, #0x0
     604: 4f00e40a     	movi	v10.16b, #0x0
     608: 4f00e40b     	movi	v11.16b, #0x0
     60c: 4f00e40c     	movi	v12.16b, #0x0
     610: 4f00e40d     	movi	v13.16b, #0x0
     614: 4f00e40e     	movi	v14.16b, #0x0
     618: 4f00e40f     	movi	v15.16b, #0x0

000000000000061c <label_47>:
     61c: d280000f     	mov	x15, #0x0               // =0

0000000000000620 <label_48>:
     620: f9400854     	ldr	x20, [x2, #0x10]
     624: f9401c55     	ldr	x21, [x2, #0x38]
     628: b86f7a8e     	ldr	w14, [x20, x15, lsl #2]
     62c: 36180143     	tbz	w3, #0x3, 0x654 <label_49>
     630: f86f7814     	ldr	x20, [x0, x15, lsl #3]
     634: 8b150e94     	add	x20, x20, x21, lsl #3
     638: f940028d     	ldr	x13, [x20]
     63c: f940068c     	ldr	x12, [x20, #0x8]
     640: b50000ef     	cbnz	x15, 0x65c <label_50>
     644: f9401854     	ldr	x20, [x2, #0x30]
     648: 8b1409ad     	add	x13, x13, x20, lsl #2
     64c: 8b14098c     	add	x12, x12, x20, lsl #2
     650: 14000003     	b	0x65c <label_50>

0000000000000654 <label_49>:
     654: aa0003ed     	mov	x13, x0
     658: 8b1509ac     	add	x12, x13, x21, lsl #2

000000000000065c <label_50>:
     65c: f10011df     	cmp	x14, #0x4
     660: 5400132b     	b.lt	0x8c4 <label_53>
     664: 3dc001a0     	ldr	q0, [x13]
     668: f10021df     	cmp	x14, #0x8
     66c: 3dc00181     	ldr	q1, [x12]
     670: 3dc00226     	ldr	q6, [x17]
     674: 3dc00627     	ldr	q7, [x17, #0x10]
     678: 54000beb     	b.lt	0x7f4 <label_52>

000000000000067c <label_51>:
     67c: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     680: f9401634     	ldr	x20, [x17, #0x28]
     684: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
     688: fd401226     	ldr	d6, [x17, #0x20]
     68c: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     690: f9401e35     	ldr	x21, [x17, #0x38]
     694: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
     698: fd401a27     	ldr	d7, [x17, #0x30]
     69c: 4e181e86     	mov	v6.d[1], x20
     6a0: f9402634     	ldr	x20, [x17, #0x48]
     6a4: 910041ad     	add	x13, x13, #0x10
     6a8: 9100418c     	add	x12, x12, #0x10
     6ac: 4e181ea7     	mov	v7.d[1], x21
     6b0: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     6b4: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
     6b8: fd402226     	ldr	d6, [x17, #0x40]
     6bc: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     6c0: f9402e35     	ldr	x21, [x17, #0x58]
     6c4: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
     6c8: fd402a27     	ldr	d7, [x17, #0x50]
     6cc: 4e181e86     	mov	v6.d[1], x20
     6d0: f9403634     	ldr	x20, [x17, #0x68]
     6d4: f94005b7     	ldr	x23, [x13, #0x8]
     6d8: d10011ce     	sub	x14, x14, #0x4
     6dc: 4e181ea7     	mov	v7.d[1], x21
     6e0: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
     6e4: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
     6e8: fd403226     	ldr	d6, [x17, #0x60]
     6ec: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
     6f0: f9403e35     	ldr	x21, [x17, #0x78]
     6f4: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
     6f8: fd403a27     	ldr	d7, [x17, #0x70]
     6fc: 4e181e86     	mov	v6.d[1], x20
     700: f9404634     	ldr	x20, [x17, #0x88]
     704: f9400596     	ldr	x22, [x12, #0x8]
     708: f10021df     	cmp	x14, #0x8
     70c: 4e181ea7     	mov	v7.d[1], x21
     710: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
     714: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
     718: fd404226     	ldr	d6, [x17, #0x80]
     71c: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
     720: f9404e35     	ldr	x21, [x17, #0x98]
     724: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
     728: fd404a27     	ldr	d7, [x17, #0x90]
     72c: 4e181e86     	mov	v6.d[1], x20
     730: f9405634     	ldr	x20, [x17, #0xa8]
     734: f98041a0     	prfm	pldl1keep, [x13, #0x80]
     738: 4e181ea7     	mov	v7.d[1], x21
     73c: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
     740: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
     744: fd405226     	ldr	d6, [x17, #0xa0]
     748: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
     74c: f9405e35     	ldr	x21, [x17, #0xb8]
     750: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
     754: fd405a27     	ldr	d7, [x17, #0xb0]
     758: 4e181e86     	mov	v6.d[1], x20
     75c: f9406634     	ldr	x20, [x17, #0xc8]
     760: f9804180     	prfm	pldl1keep, [x12, #0x80]
     764: 4e181ea7     	mov	v7.d[1], x21
     768: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
     76c: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
     770: fd406226     	ldr	d6, [x17, #0xc0]
     774: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
     778: f9406e35     	ldr	x21, [x17, #0xd8]
     77c: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
     780: fd406a27     	ldr	d7, [x17, #0xd0]
     784: 4e181e86     	mov	v6.d[1], x20
     788: f9407634     	ldr	x20, [x17, #0xe8]
     78c: 4e181ea7     	mov	v7.d[1], x21
     790: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
     794: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
     798: fd407226     	ldr	d6, [x17, #0xe0]
     79c: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
     7a0: f9407e35     	ldr	x21, [x17, #0xf8]
     7a4: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
     7a8: fd407a27     	ldr	d7, [x17, #0xf0]
     7ac: 4e181e86     	mov	v6.d[1], x20
     7b0: 91040231     	add	x17, x17, #0x100
     7b4: f9400634     	ldr	x20, [x17, #0x8]
     7b8: 4e181ea7     	mov	v7.d[1], x21
     7bc: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
     7c0: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
     7c4: fd400226     	ldr	d6, [x17]
     7c8: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
     7cc: fd4001a0     	ldr	d0, [x13]
     7d0: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
     7d4: fd400181     	ldr	d1, [x12]
     7d8: fd400a27     	ldr	d7, [x17, #0x10]
     7dc: 4e181e86     	mov	v6.d[1], x20
     7e0: f9400e34     	ldr	x20, [x17, #0x18]
     7e4: 4e181ee0     	mov	v0.d[1], x23
     7e8: 4e181ec1     	mov	v1.d[1], x22
     7ec: 4e181e87     	mov	v7.d[1], x20
     7f0: 54fff46a     	b.ge	0x67c <label_51>

00000000000007f4 <label_52>:
     7f4: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     7f8: 910041ad     	add	x13, x13, #0x10
     7fc: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
     800: 3dc00a26     	ldr	q6, [x17, #0x20]
     804: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     808: 9100418c     	add	x12, x12, #0x10
     80c: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
     810: 3dc00e27     	ldr	q7, [x17, #0x30]
     814: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     818: d10011ce     	sub	x14, x14, #0x4
     81c: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
     820: 3dc01226     	ldr	q6, [x17, #0x40]
     824: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     828: f98041a0     	prfm	pldl1keep, [x13, #0x80]
     82c: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
     830: 3dc01627     	ldr	q7, [x17, #0x50]
     834: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
     838: f9804180     	prfm	pldl1keep, [x12, #0x80]
     83c: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
     840: 3dc01a26     	ldr	q6, [x17, #0x60]
     844: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
     848: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
     84c: 3dc01e27     	ldr	q7, [x17, #0x70]
     850: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
     854: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
     858: 3dc02226     	ldr	q6, [x17, #0x80]
     85c: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
     860: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
     864: 3dc02627     	ldr	q7, [x17, #0x90]
     868: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
     86c: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
     870: 3dc02a26     	ldr	q6, [x17, #0xa0]
     874: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
     878: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
     87c: 3dc02e27     	ldr	q7, [x17, #0xb0]
     880: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
     884: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
     888: 3dc03226     	ldr	q6, [x17, #0xc0]
     88c: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
     890: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
     894: 3dc03627     	ldr	q7, [x17, #0xd0]
     898: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
     89c: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
     8a0: 3dc03a26     	ldr	q6, [x17, #0xe0]
     8a4: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
     8a8: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
     8ac: 3dc03e27     	ldr	q7, [x17, #0xf0]
     8b0: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
     8b4: 91040231     	add	x17, x17, #0x100
     8b8: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
     8bc: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
     8c0: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]

00000000000008c4 <label_53>:
     8c4: b400024e     	cbz	x14, 0x90c <label_55>

00000000000008c8 <label_54>:
     8c8: bc4045a0     	ldr	s0, [x13], #0x4
     8cc: d10005ce     	sub	x14, x14, #0x1
     8d0: bc404581     	ldr	s1, [x12], #0x4
     8d4: 3dc00226     	ldr	q6, [x17]
     8d8: 3dc00627     	ldr	q7, [x17, #0x10]
     8dc: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     8e0: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
     8e4: 3dc00a26     	ldr	q6, [x17, #0x20]
     8e8: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     8ec: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
     8f0: 3dc00e27     	ldr	q7, [x17, #0x30]
     8f4: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     8f8: 91010231     	add	x17, x17, #0x40
     8fc: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
     900: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     904: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
     908: b5fffe0e     	cbnz	x14, 0x8c8 <label_54>

000000000000090c <label_55>:
     90c: b9400854     	ldr	w20, [x2, #0x8]
     910: 910005ef     	add	x15, x15, #0x1
     914: eb1401ff     	cmp	x15, x20
     918: 54ffe841     	b.ne	0x620 <label_48>
     91c: f9401454     	ldr	x20, [x2, #0x28]
     920: f9800210     	prfm	pstl1keep, [x16]
     924: 8b140a1a     	add	x26, x16, x20, lsl #2
     928: f9800350     	prfm	pstl1keep, [x26]
     92c: 360802a3     	tbz	w3, #0x1, 0x980 <label_56>
     930: 91000055     	add	x21, x2, #0x0
     934: 91001054     	add	x20, x2, #0x4
     938: 4d40cab1     	ld1r	{ v17.4s }, [x21]
     93c: 4d40ca90     	ld1r	{ v16.4s }, [x20]
     940: 4eb1f508     	fmin	v8.4s, v8.4s, v17.4s
     944: 4eb1f529     	fmin	v9.4s, v9.4s, v17.4s
     948: 4eb1f54a     	fmin	v10.4s, v10.4s, v17.4s
     94c: 4eb1f56b     	fmin	v11.4s, v11.4s, v17.4s
     950: 4eb1f58c     	fmin	v12.4s, v12.4s, v17.4s
     954: 4eb1f5ad     	fmin	v13.4s, v13.4s, v17.4s
     958: 4eb1f5ce     	fmin	v14.4s, v14.4s, v17.4s
     95c: 4eb1f5ef     	fmin	v15.4s, v15.4s, v17.4s
     960: 4e30f508     	fmax	v8.4s, v8.4s, v16.4s
     964: 4e30f529     	fmax	v9.4s, v9.4s, v16.4s
     968: 4e30f54a     	fmax	v10.4s, v10.4s, v16.4s
     96c: 4e30f56b     	fmax	v11.4s, v11.4s, v16.4s
     970: 4e30f58c     	fmax	v12.4s, v12.4s, v16.4s
     974: 4e30f5ad     	fmax	v13.4s, v13.4s, v16.4s
     978: 4e30f5ce     	fmax	v14.4s, v14.4s, v16.4s
     97c: 4e30f5ef     	fmax	v15.4s, v15.4s, v16.4s

0000000000000980 <label_56>:
     980: f100411f     	cmp	x8, #0x10
     984: 540006ea     	b.ge	0xa60 <label_65>
     988: 361803c8     	tbz	w8, #0x3, 0xa00 <label_60>
     98c: 4c9f7a08     	st1	{ v8.4s }, [x16], #16
     990: 4c9f7a09     	st1	{ v9.4s }, [x16], #16
     994: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
     998: 4c9f7b4d     	st1	{ v13.4s }, [x26], #16
     99c: 361001c8     	tbz	w8, #0x2, 0x9d4 <label_58>
     9a0: 4c9f7a0a     	st1	{ v10.4s }, [x16], #16
     9a4: 4c9f7b4e     	st1	{ v14.4s }, [x26], #16
     9a8: 360800e8     	tbz	w8, #0x1, 0x9c4 <label_57>
     9ac: fc00860b     	str	d11, [x16], #0x8
     9b0: fc00874f     	str	d15, [x26], #0x8
     9b4: 36000548     	tbz	w8, #0x0, 0xa5c <label_64>
     9b8: 4d00820b     	st1	{ v11.s }[2], [x16]
     9bc: 4d00834f     	st1	{ v15.s }[2], [x26]
     9c0: 14000027     	b	0xa5c <label_64>

00000000000009c4 <label_57>:
     9c4: 360004c8     	tbz	w8, #0x0, 0xa5c <label_64>
     9c8: bd00020b     	str	s11, [x16]
     9cc: bd00034f     	str	s15, [x26]
     9d0: 14000023     	b	0xa5c <label_64>

00000000000009d4 <label_58>:
     9d4: 360800e8     	tbz	w8, #0x1, 0x9f0 <label_59>
     9d8: fc00860a     	str	d10, [x16], #0x8
     9dc: fc00874e     	str	d14, [x26], #0x8
     9e0: 360003e8     	tbz	w8, #0x0, 0xa5c <label_64>
     9e4: 4d00820a     	st1	{ v10.s }[2], [x16]
     9e8: 4d00834e     	st1	{ v14.s }[2], [x26]
     9ec: 1400001c     	b	0xa5c <label_64>

00000000000009f0 <label_59>:
     9f0: 36000368     	tbz	w8, #0x0, 0xa5c <label_64>
     9f4: bd00020a     	str	s10, [x16]
     9f8: bd00034e     	str	s14, [x26]
     9fc: 14000018     	b	0xa5c <label_64>

0000000000000a00 <label_60>:
     a00: 361001c8     	tbz	w8, #0x2, 0xa38 <label_62>
     a04: 4c9f7a08     	st1	{ v8.4s }, [x16], #16
     a08: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
     a0c: 360800e8     	tbz	w8, #0x1, 0xa28 <label_61>
     a10: fc008609     	str	d9, [x16], #0x8
     a14: fc00874d     	str	d13, [x26], #0x8
     a18: 36000228     	tbz	w8, #0x0, 0xa5c <label_64>
     a1c: 4d008209     	st1	{ v9.s }[2], [x16]
     a20: 4d00834d     	st1	{ v13.s }[2], [x26]
     a24: 1400000e     	b	0xa5c <label_64>

0000000000000a28 <label_61>:
     a28: 360001a8     	tbz	w8, #0x0, 0xa5c <label_64>
     a2c: bd000209     	str	s9, [x16]
     a30: bd00034d     	str	s13, [x26]
     a34: 1400000a     	b	0xa5c <label_64>

0000000000000a38 <label_62>:
     a38: 360800e8     	tbz	w8, #0x1, 0xa54 <label_63>
     a3c: fc008608     	str	d8, [x16], #0x8
     a40: fc00874c     	str	d12, [x26], #0x8
     a44: 360000c8     	tbz	w8, #0x0, 0xa5c <label_64>
     a48: 4d008208     	st1	{ v8.s }[2], [x16]
     a4c: 4d00834c     	st1	{ v12.s }[2], [x26]
     a50: 14000003     	b	0xa5c <label_64>

0000000000000a54 <label_63>:
     a54: bd000208     	str	s8, [x16]
     a58: bd00034c     	str	s12, [x26]

0000000000000a5c <label_64>:
     a5c: 1400000a     	b	0xa84 <label_66>

0000000000000a60 <label_65>:
     a60: 3d800208     	str	q8, [x16]
     a64: 3d800609     	str	q9, [x16, #0x10]
     a68: 3d800a0a     	str	q10, [x16, #0x20]
     a6c: 3d800e0b     	str	q11, [x16, #0x30]
     a70: 91010210     	add	x16, x16, #0x40
     a74: 3d80034c     	str	q12, [x26]
     a78: 3d80074d     	str	q13, [x26, #0x10]
     a7c: 3d800b4e     	str	q14, [x26, #0x20]
     a80: 3d800f4f     	str	q15, [x26, #0x30]

0000000000000a84 <label_66>:
     a84: f1004108     	subs	x8, x8, #0x10
     a88: 54ffd0ac     	b.gt	0x49c <label_35>
     a8c: 14000a3c     	b	0x337c <label_200>

0000000000000a90 <label_67>:
     a90: f9400c48     	ldr	x8, [x2, #0x18]
     a94: f9401051     	ldr	x17, [x2, #0x20]
     a98: f9402050     	ldr	x16, [x2, #0x40]

0000000000000a9c <label_68>:
     a9c: b40001f1     	cbz	x17, 0xad8 <label_69>
     aa0: 3dc00228     	ldr	q8, [x17]
     aa4: 3dc00629     	ldr	q9, [x17, #0x10]
     aa8: 3dc00a2a     	ldr	q10, [x17, #0x20]
     aac: 3dc00e2b     	ldr	q11, [x17, #0x30]
     ab0: 4ea81d0c     	mov	v12.16b, v8.16b
     ab4: 4ea91d2d     	mov	v13.16b, v9.16b
     ab8: 91010231     	add	x17, x17, #0x40
     abc: 4eaa1d4e     	mov	v14.16b, v10.16b
     ac0: 4eab1d6f     	mov	v15.16b, v11.16b
     ac4: 4ea81d10     	mov	v16.16b, v8.16b
     ac8: 4ea91d31     	mov	v17.16b, v9.16b
     acc: 4eaa1d52     	mov	v18.16b, v10.16b
     ad0: 4eab1d73     	mov	v19.16b, v11.16b
     ad4: 1400006f     	b	0xc90 <label_80>

0000000000000ad8 <label_69>:
     ad8: 36000c43     	tbz	w3, #0x0, 0xc60 <label_79>
     adc: f9401454     	ldr	x20, [x2, #0x28]
     ae0: f100411f     	cmp	x8, #0x10
     ae4: 8b140a1a     	add	x26, x16, x20, lsl #2
     ae8: 8b140b59     	add	x25, x26, x20, lsl #2
     aec: 54000a0a     	b.ge	0xc2c <label_78>
     af0: 36180568     	tbz	w8, #0x3, 0xb9c <label_73>
     af4: 4cdf7a08     	ld1	{ v8.4s }, [x16], #16
     af8: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
     afc: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
     b00: 4cdf7a09     	ld1	{ v9.4s }, [x16], #16
     b04: 4cdf7b4d     	ld1	{ v13.4s }, [x26], #16
     b08: 4cdf7b31     	ld1	{ v17.4s }, [x25], #16
     b0c: 36100288     	tbz	w8, #0x2, 0xb5c <label_71>
     b10: 4cdf7a0a     	ld1	{ v10.4s }, [x16], #16
     b14: 4cdf7b4e     	ld1	{ v14.4s }, [x26], #16
     b18: 4cdf7b32     	ld1	{ v18.4s }, [x25], #16
     b1c: 36080148     	tbz	w8, #0x1, 0xb44 <label_70>
     b20: fc40860b     	ldr	d11, [x16], #0x8
     b24: d2800714     	mov	x20, #0x38              // =56
     b28: fc40874f     	ldr	d15, [x26], #0x8
     b2c: fc408733     	ldr	d19, [x25], #0x8
     b30: 360007a8     	tbz	w8, #0x0, 0xc24 <label_77>
     b34: 4d40820b     	ld1	{ v11.s }[2], [x16]
     b38: 4d40834f     	ld1	{ v15.s }[2], [x26]
     b3c: 4d408333     	ld1	{ v19.s }[2], [x25]
     b40: 14000039     	b	0xc24 <label_77>

0000000000000b44 <label_70>:
     b44: d2800614     	mov	x20, #0x30              // =48
     b48: 360006e8     	tbz	w8, #0x0, 0xc24 <label_77>
     b4c: bd40020b     	ldr	s11, [x16]
     b50: bd40034f     	ldr	s15, [x26]
     b54: bd400333     	ldr	s19, [x25]
     b58: 14000033     	b	0xc24 <label_77>

0000000000000b5c <label_71>:
     b5c: 36080148     	tbz	w8, #0x1, 0xb84 <label_72>
     b60: fc40860a     	ldr	d10, [x16], #0x8
     b64: d2800514     	mov	x20, #0x28              // =40
     b68: fc40874e     	ldr	d14, [x26], #0x8
     b6c: fc408732     	ldr	d18, [x25], #0x8
     b70: 360005a8     	tbz	w8, #0x0, 0xc24 <label_77>
     b74: 4d40820a     	ld1	{ v10.s }[2], [x16]
     b78: 4d40834e     	ld1	{ v14.s }[2], [x26]
     b7c: 4d408332     	ld1	{ v18.s }[2], [x25]
     b80: 14000029     	b	0xc24 <label_77>

0000000000000b84 <label_72>:
     b84: d2800414     	mov	x20, #0x20              // =32
     b88: 360004e8     	tbz	w8, #0x0, 0xc24 <label_77>
     b8c: bd40020a     	ldr	s10, [x16]
     b90: bd40034e     	ldr	s14, [x26]
     b94: bd400332     	ldr	s18, [x25]
     b98: 14000023     	b	0xc24 <label_77>

0000000000000b9c <label_73>:
     b9c: 36100288     	tbz	w8, #0x2, 0xbec <label_75>
     ba0: 4cdf7a08     	ld1	{ v8.4s }, [x16], #16
     ba4: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
     ba8: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
     bac: 36080148     	tbz	w8, #0x1, 0xbd4 <label_74>
     bb0: fc408609     	ldr	d9, [x16], #0x8
     bb4: d2800314     	mov	x20, #0x18              // =24
     bb8: fc40874d     	ldr	d13, [x26], #0x8
     bbc: fc408731     	ldr	d17, [x25], #0x8
     bc0: 36000328     	tbz	w8, #0x0, 0xc24 <label_77>
     bc4: 4d408209     	ld1	{ v9.s }[2], [x16]
     bc8: 4d40834d     	ld1	{ v13.s }[2], [x26]
     bcc: 4d408331     	ld1	{ v17.s }[2], [x25]
     bd0: 14000015     	b	0xc24 <label_77>

0000000000000bd4 <label_74>:
     bd4: d2800214     	mov	x20, #0x10              // =16
     bd8: 36000268     	tbz	w8, #0x0, 0xc24 <label_77>
     bdc: bd400209     	ldr	s9, [x16]
     be0: bd40034d     	ldr	s13, [x26]
     be4: bd400331     	ldr	s17, [x25]
     be8: 1400000f     	b	0xc24 <label_77>

0000000000000bec <label_75>:
     bec: 36080148     	tbz	w8, #0x1, 0xc14 <label_76>
     bf0: fc408608     	ldr	d8, [x16], #0x8
     bf4: d2800114     	mov	x20, #0x8               // =8
     bf8: fc40874c     	ldr	d12, [x26], #0x8
     bfc: fc408730     	ldr	d16, [x25], #0x8
     c00: 36000128     	tbz	w8, #0x0, 0xc24 <label_77>
     c04: 4d408208     	ld1	{ v8.s }[2], [x16]
     c08: 4d40834c     	ld1	{ v12.s }[2], [x26]
     c0c: 4d408330     	ld1	{ v16.s }[2], [x25]
     c10: 14000005     	b	0xc24 <label_77>

0000000000000c14 <label_76>:
     c14: bd400208     	ldr	s8, [x16]
     c18: d2800014     	mov	x20, #0x0               // =0
     c1c: bd40034c     	ldr	s12, [x26]
     c20: bd400330     	ldr	s16, [x25]

0000000000000c24 <label_77>:
     c24: cb140210     	sub	x16, x16, x20
     c28: 1400001a     	b	0xc90 <label_80>

0000000000000c2c <label_78>:
     c2c: 3dc00208     	ldr	q8, [x16]
     c30: 3dc00609     	ldr	q9, [x16, #0x10]
     c34: 3dc00a0a     	ldr	q10, [x16, #0x20]
     c38: 3dc00e0b     	ldr	q11, [x16, #0x30]
     c3c: 3dc0034c     	ldr	q12, [x26]
     c40: 3dc0074d     	ldr	q13, [x26, #0x10]
     c44: 3dc00b4e     	ldr	q14, [x26, #0x20]
     c48: 3dc00f4f     	ldr	q15, [x26, #0x30]
     c4c: 3dc00330     	ldr	q16, [x25]
     c50: 3dc00731     	ldr	q17, [x25, #0x10]
     c54: 3dc00b32     	ldr	q18, [x25, #0x20]
     c58: 3dc00f33     	ldr	q19, [x25, #0x30]
     c5c: 1400000d     	b	0xc90 <label_80>

0000000000000c60 <label_79>:
     c60: 4f00e408     	movi	v8.16b, #0x0
     c64: 4f00e409     	movi	v9.16b, #0x0
     c68: 4f00e40a     	movi	v10.16b, #0x0
     c6c: 4f00e40b     	movi	v11.16b, #0x0
     c70: 4f00e40c     	movi	v12.16b, #0x0
     c74: 4f00e40d     	movi	v13.16b, #0x0
     c78: 4f00e40e     	movi	v14.16b, #0x0
     c7c: 4f00e40f     	movi	v15.16b, #0x0
     c80: 4f00e410     	movi	v16.16b, #0x0
     c84: 4f00e411     	movi	v17.16b, #0x0
     c88: 4f00e412     	movi	v18.16b, #0x0
     c8c: 4f00e413     	movi	v19.16b, #0x0

0000000000000c90 <label_80>:
     c90: d280000f     	mov	x15, #0x0               // =0

0000000000000c94 <label_81>:
     c94: f9400854     	ldr	x20, [x2, #0x10]
     c98: f9401c55     	ldr	x21, [x2, #0x38]
     c9c: b86f7a8e     	ldr	w14, [x20, x15, lsl #2]
     ca0: 36180183     	tbz	w3, #0x3, 0xcd0 <label_82>
     ca4: f86f7814     	ldr	x20, [x0, x15, lsl #3]
     ca8: 8b150e94     	add	x20, x20, x21, lsl #3
     cac: f940028d     	ldr	x13, [x20]
     cb0: f940068c     	ldr	x12, [x20, #0x8]
     cb4: f9400a8b     	ldr	x11, [x20, #0x10]
     cb8: b500012f     	cbnz	x15, 0xcdc <label_83>
     cbc: f9401854     	ldr	x20, [x2, #0x30]
     cc0: 8b1409ad     	add	x13, x13, x20, lsl #2
     cc4: 8b14098c     	add	x12, x12, x20, lsl #2
     cc8: 8b14096b     	add	x11, x11, x20, lsl #2
     ccc: 14000004     	b	0xcdc <label_83>

0000000000000cd0 <label_82>:
     cd0: aa0003ed     	mov	x13, x0
     cd4: 8b1509ac     	add	x12, x13, x21, lsl #2
     cd8: 8b15098b     	add	x11, x12, x21, lsl #2

0000000000000cdc <label_83>:
     cdc: f10011df     	cmp	x14, #0x4
     ce0: 5400182b     	b.lt	0xfe4 <label_86>
     ce4: 3dc001a0     	ldr	q0, [x13]
     ce8: f10021df     	cmp	x14, #0x8
     cec: 3dc00181     	ldr	q1, [x12]
     cf0: 3dc00162     	ldr	q2, [x11]
     cf4: 3dc00226     	ldr	q6, [x17]
     cf8: 3dc00627     	ldr	q7, [x17, #0x10]
     cfc: 54000e8b     	b.lt	0xecc <label_85>

0000000000000d00 <label_84>:
     d00: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     d04: f9401635     	ldr	x21, [x17, #0x28]
     d08: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
     d0c: f9401e34     	ldr	x20, [x17, #0x38]
     d10: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
     d14: fd401226     	ldr	d6, [x17, #0x20]
     d18: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     d1c: 910041ad     	add	x13, x13, #0x10
     d20: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
     d24: 9100418c     	add	x12, x12, #0x10
     d28: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
     d2c: fd401a27     	ldr	d7, [x17, #0x30]
     d30: 4e181ea6     	mov	v6.d[1], x21
     d34: f9402635     	ldr	x21, [x17, #0x48]
     d38: 9100416b     	add	x11, x11, #0x10
     d3c: f94005b8     	ldr	x24, [x13, #0x8]
     d40: 4e181e87     	mov	v7.d[1], x20
     d44: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     d48: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
     d4c: f9402e34     	ldr	x20, [x17, #0x58]
     d50: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
     d54: fd402226     	ldr	d6, [x17, #0x40]
     d58: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     d5c: f9400597     	ldr	x23, [x12, #0x8]
     d60: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
     d64: f9400576     	ldr	x22, [x11, #0x8]
     d68: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
     d6c: fd402a27     	ldr	d7, [x17, #0x50]
     d70: 4e181ea6     	mov	v6.d[1], x21
     d74: f9403635     	ldr	x21, [x17, #0x68]
     d78: d10011ce     	sub	x14, x14, #0x4
     d7c: f98041a0     	prfm	pldl1keep, [x13, #0x80]
     d80: 4e181e87     	mov	v7.d[1], x20
     d84: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
     d88: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
     d8c: f9403e34     	ldr	x20, [x17, #0x78]
     d90: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
     d94: fd403226     	ldr	d6, [x17, #0x60]
     d98: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
     d9c: f10021df     	cmp	x14, #0x8
     da0: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
     da4: f9804180     	prfm	pldl1keep, [x12, #0x80]
     da8: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
     dac: fd403a27     	ldr	d7, [x17, #0x70]
     db0: 4e181ea6     	mov	v6.d[1], x21
     db4: f9404635     	ldr	x21, [x17, #0x88]
     db8: f9804160     	prfm	pldl1keep, [x11, #0x80]
     dbc: 4e181e87     	mov	v7.d[1], x20
     dc0: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
     dc4: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
     dc8: f9404e34     	ldr	x20, [x17, #0x98]
     dcc: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
     dd0: fd404226     	ldr	d6, [x17, #0x80]
     dd4: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
     dd8: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
     ddc: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
     de0: fd404a27     	ldr	d7, [x17, #0x90]
     de4: 4e181ea6     	mov	v6.d[1], x21
     de8: f9405635     	ldr	x21, [x17, #0xa8]
     dec: 4e181e87     	mov	v7.d[1], x20
     df0: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
     df4: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
     df8: f9405e34     	ldr	x20, [x17, #0xb8]
     dfc: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
     e00: fd405226     	ldr	d6, [x17, #0xa0]
     e04: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
     e08: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
     e0c: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
     e10: fd405a27     	ldr	d7, [x17, #0xb0]
     e14: 4e181ea6     	mov	v6.d[1], x21
     e18: f9406635     	ldr	x21, [x17, #0xc8]
     e1c: 4e181e87     	mov	v7.d[1], x20
     e20: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
     e24: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
     e28: f9406e34     	ldr	x20, [x17, #0xd8]
     e2c: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
     e30: fd406226     	ldr	d6, [x17, #0xc0]
     e34: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
     e38: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
     e3c: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
     e40: fd406a27     	ldr	d7, [x17, #0xd0]
     e44: 4e181ea6     	mov	v6.d[1], x21
     e48: f9407635     	ldr	x21, [x17, #0xe8]
     e4c: 4e181e87     	mov	v7.d[1], x20
     e50: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
     e54: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
     e58: f9407e34     	ldr	x20, [x17, #0xf8]
     e5c: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
     e60: fd407226     	ldr	d6, [x17, #0xe0]
     e64: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
     e68: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
     e6c: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
     e70: fd407a27     	ldr	d7, [x17, #0xf0]
     e74: 4e181ea6     	mov	v6.d[1], x21
     e78: 91040231     	add	x17, x17, #0x100
     e7c: f9400635     	ldr	x21, [x17, #0x8]
     e80: 4e181e87     	mov	v7.d[1], x20
     e84: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
     e88: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
     e8c: f9400e34     	ldr	x20, [x17, #0x18]
     e90: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
     e94: fd400226     	ldr	d6, [x17]
     e98: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
     e9c: fd4001a0     	ldr	d0, [x13]
     ea0: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
     ea4: fd400181     	ldr	d1, [x12]
     ea8: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]
     eac: fd400162     	ldr	d2, [x11]
     eb0: fd400a27     	ldr	d7, [x17, #0x10]
     eb4: 4e181ea6     	mov	v6.d[1], x21
     eb8: 4e181f00     	mov	v0.d[1], x24
     ebc: 4e181ee1     	mov	v1.d[1], x23
     ec0: 4e181ec2     	mov	v2.d[1], x22
     ec4: 4e181e87     	mov	v7.d[1], x20
     ec8: 54fff1ca     	b.ge	0xd00 <label_84>

0000000000000ecc <label_85>:
     ecc: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     ed0: 910041ad     	add	x13, x13, #0x10
     ed4: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
     ed8: 9100418c     	add	x12, x12, #0x10
     edc: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
     ee0: 3dc00a26     	ldr	q6, [x17, #0x20]
     ee4: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     ee8: 9100416b     	add	x11, x11, #0x10
     eec: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
     ef0: d10011ce     	sub	x14, x14, #0x4
     ef4: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
     ef8: 3dc00e27     	ldr	q7, [x17, #0x30]
     efc: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     f00: f98041a0     	prfm	pldl1keep, [x13, #0x80]
     f04: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
     f08: f9804180     	prfm	pldl1keep, [x12, #0x80]
     f0c: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
     f10: 3dc01226     	ldr	q6, [x17, #0x40]
     f14: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     f18: f9804160     	prfm	pldl1keep, [x11, #0x80]
     f1c: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
     f20: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
     f24: 3dc01627     	ldr	q7, [x17, #0x50]
     f28: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
     f2c: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
     f30: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
     f34: 3dc01a26     	ldr	q6, [x17, #0x60]
     f38: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
     f3c: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
     f40: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
     f44: 3dc01e27     	ldr	q7, [x17, #0x70]
     f48: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
     f4c: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
     f50: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
     f54: 3dc02226     	ldr	q6, [x17, #0x80]
     f58: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
     f5c: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
     f60: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
     f64: 3dc02627     	ldr	q7, [x17, #0x90]
     f68: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
     f6c: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
     f70: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
     f74: 3dc02a26     	ldr	q6, [x17, #0xa0]
     f78: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
     f7c: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
     f80: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
     f84: 3dc02e27     	ldr	q7, [x17, #0xb0]
     f88: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
     f8c: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
     f90: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
     f94: 3dc03226     	ldr	q6, [x17, #0xc0]
     f98: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
     f9c: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
     fa0: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
     fa4: 3dc03627     	ldr	q7, [x17, #0xd0]
     fa8: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
     fac: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
     fb0: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
     fb4: 3dc03a26     	ldr	q6, [x17, #0xe0]
     fb8: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
     fbc: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
     fc0: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
     fc4: 3dc03e27     	ldr	q7, [x17, #0xf0]
     fc8: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
     fcc: 91040231     	add	x17, x17, #0x100
     fd0: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
     fd4: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
     fd8: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
     fdc: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
     fe0: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]

0000000000000fe4 <label_86>:
     fe4: b40002ee     	cbz	x14, 0x1040 <label_88>

0000000000000fe8 <label_87>:
     fe8: bc4045a0     	ldr	s0, [x13], #0x4
     fec: d10005ce     	sub	x14, x14, #0x1
     ff0: bc404581     	ldr	s1, [x12], #0x4
     ff4: bc404562     	ldr	s2, [x11], #0x4
     ff8: 3dc00226     	ldr	q6, [x17]
     ffc: 3dc00627     	ldr	q7, [x17, #0x10]
    1000: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    1004: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    1008: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    100c: 3dc00a26     	ldr	q6, [x17, #0x20]
    1010: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    1014: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    1018: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    101c: 3dc00e27     	ldr	q7, [x17, #0x30]
    1020: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    1024: 91010231     	add	x17, x17, #0x40
    1028: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    102c: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    1030: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    1034: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    1038: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    103c: b5fffd6e     	cbnz	x14, 0xfe8 <label_87>

0000000000001040 <label_88>:
    1040: b9400854     	ldr	w20, [x2, #0x8]
    1044: 910005ef     	add	x15, x15, #0x1
    1048: eb1401ff     	cmp	x15, x20
    104c: 54ffe241     	b.ne	0xc94 <label_81>
    1050: f9401454     	ldr	x20, [x2, #0x28]
    1054: f9800210     	prfm	pstl1keep, [x16]
    1058: 8b140a1a     	add	x26, x16, x20, lsl #2
    105c: 8b140b59     	add	x25, x26, x20, lsl #2
    1060: f9800350     	prfm	pstl1keep, [x26]
    1064: f9800330     	prfm	pstl1keep, [x25]
    1068: 360803a3     	tbz	w3, #0x1, 0x10dc <label_89>
    106c: 91000055     	add	x21, x2, #0x0
    1070: 91001054     	add	x20, x2, #0x4
    1074: 4d40cab5     	ld1r	{ v21.4s }, [x21]
    1078: 4d40ca94     	ld1r	{ v20.4s }, [x20]
    107c: 4eb5f508     	fmin	v8.4s, v8.4s, v21.4s
    1080: 4eb5f529     	fmin	v9.4s, v9.4s, v21.4s
    1084: 4eb5f54a     	fmin	v10.4s, v10.4s, v21.4s
    1088: 4eb5f56b     	fmin	v11.4s, v11.4s, v21.4s
    108c: 4eb5f58c     	fmin	v12.4s, v12.4s, v21.4s
    1090: 4eb5f5ad     	fmin	v13.4s, v13.4s, v21.4s
    1094: 4eb5f5ce     	fmin	v14.4s, v14.4s, v21.4s
    1098: 4eb5f5ef     	fmin	v15.4s, v15.4s, v21.4s
    109c: 4eb5f610     	fmin	v16.4s, v16.4s, v21.4s
    10a0: 4eb5f631     	fmin	v17.4s, v17.4s, v21.4s
    10a4: 4eb5f652     	fmin	v18.4s, v18.4s, v21.4s
    10a8: 4eb5f673     	fmin	v19.4s, v19.4s, v21.4s
    10ac: 4e34f508     	fmax	v8.4s, v8.4s, v20.4s
    10b0: 4e34f529     	fmax	v9.4s, v9.4s, v20.4s
    10b4: 4e34f54a     	fmax	v10.4s, v10.4s, v20.4s
    10b8: 4e34f56b     	fmax	v11.4s, v11.4s, v20.4s
    10bc: 4e34f58c     	fmax	v12.4s, v12.4s, v20.4s
    10c0: 4e34f5ad     	fmax	v13.4s, v13.4s, v20.4s
    10c4: 4e34f5ce     	fmax	v14.4s, v14.4s, v20.4s
    10c8: 4e34f5ef     	fmax	v15.4s, v15.4s, v20.4s
    10cc: 4e34f610     	fmax	v16.4s, v16.4s, v20.4s
    10d0: 4e34f631     	fmax	v17.4s, v17.4s, v20.4s
    10d4: 4e34f652     	fmax	v18.4s, v18.4s, v20.4s
    10d8: 4e34f673     	fmax	v19.4s, v19.4s, v20.4s

00000000000010dc <label_89>:
    10dc: f100411f     	cmp	x8, #0x10
    10e0: 540008ea     	b.ge	0x11fc <label_98>
    10e4: 361804e8     	tbz	w8, #0x3, 0x1180 <label_93>
    10e8: 4c9f7a08     	st1	{ v8.4s }, [x16], #16
    10ec: 4c9f7a09     	st1	{ v9.4s }, [x16], #16
    10f0: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
    10f4: 4c9f7b4d     	st1	{ v13.4s }, [x26], #16
    10f8: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
    10fc: 4c9f7b31     	st1	{ v17.4s }, [x25], #16
    1100: 36100248     	tbz	w8, #0x2, 0x1148 <label_91>
    1104: 4c9f7a0a     	st1	{ v10.4s }, [x16], #16
    1108: 4c9f7b4e     	st1	{ v14.4s }, [x26], #16
    110c: 4c9f7b32     	st1	{ v18.4s }, [x25], #16
    1110: 36080128     	tbz	w8, #0x1, 0x1134 <label_90>
    1114: fc00860b     	str	d11, [x16], #0x8
    1118: fc00874f     	str	d15, [x26], #0x8
    111c: fc008733     	str	d19, [x25], #0x8
    1120: 360006c8     	tbz	w8, #0x0, 0x11f8 <label_97>
    1124: 4d00820b     	st1	{ v11.s }[2], [x16]
    1128: 4d00834f     	st1	{ v15.s }[2], [x26]
    112c: 4d008333     	st1	{ v19.s }[2], [x25]
    1130: 14000032     	b	0x11f8 <label_97>

0000000000001134 <label_90>:
    1134: 36000628     	tbz	w8, #0x0, 0x11f8 <label_97>
    1138: bd00020b     	str	s11, [x16]
    113c: bd00034f     	str	s15, [x26]
    1140: bd000333     	str	s19, [x25]
    1144: 1400002d     	b	0x11f8 <label_97>

0000000000001148 <label_91>:
    1148: 36080128     	tbz	w8, #0x1, 0x116c <label_92>
    114c: fc00860a     	str	d10, [x16], #0x8
    1150: fc00874e     	str	d14, [x26], #0x8
    1154: fc008732     	str	d18, [x25], #0x8
    1158: 36000508     	tbz	w8, #0x0, 0x11f8 <label_97>
    115c: 4d00820a     	st1	{ v10.s }[2], [x16]
    1160: 4d00834e     	st1	{ v14.s }[2], [x26]
    1164: 4d008332     	st1	{ v18.s }[2], [x25]
    1168: 14000024     	b	0x11f8 <label_97>

000000000000116c <label_92>:
    116c: 36000468     	tbz	w8, #0x0, 0x11f8 <label_97>
    1170: bd00020a     	str	s10, [x16]
    1174: bd00034e     	str	s14, [x26]
    1178: bd000332     	str	s18, [x25]
    117c: 1400001f     	b	0x11f8 <label_97>

0000000000001180 <label_93>:
    1180: 36100248     	tbz	w8, #0x2, 0x11c8 <label_95>
    1184: 4c9f7a08     	st1	{ v8.4s }, [x16], #16
    1188: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
    118c: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
    1190: 36080128     	tbz	w8, #0x1, 0x11b4 <label_94>
    1194: fc008609     	str	d9, [x16], #0x8
    1198: fc00874d     	str	d13, [x26], #0x8
    119c: fc008731     	str	d17, [x25], #0x8
    11a0: 360002c8     	tbz	w8, #0x0, 0x11f8 <label_97>
    11a4: 4d008209     	st1	{ v9.s }[2], [x16]
    11a8: 4d00834d     	st1	{ v13.s }[2], [x26]
    11ac: 4d008331     	st1	{ v17.s }[2], [x25]
    11b0: 14000012     	b	0x11f8 <label_97>

00000000000011b4 <label_94>:
    11b4: 36000228     	tbz	w8, #0x0, 0x11f8 <label_97>
    11b8: bd000209     	str	s9, [x16]
    11bc: bd00034d     	str	s13, [x26]
    11c0: bd000331     	str	s17, [x25]
    11c4: 1400000d     	b	0x11f8 <label_97>

00000000000011c8 <label_95>:
    11c8: 36080128     	tbz	w8, #0x1, 0x11ec <label_96>
    11cc: fc008608     	str	d8, [x16], #0x8
    11d0: fc00874c     	str	d12, [x26], #0x8
    11d4: fc008730     	str	d16, [x25], #0x8
    11d8: 36000108     	tbz	w8, #0x0, 0x11f8 <label_97>
    11dc: 4d008208     	st1	{ v8.s }[2], [x16]
    11e0: 4d00834c     	st1	{ v12.s }[2], [x26]
    11e4: 4d008330     	st1	{ v16.s }[2], [x25]
    11e8: 14000004     	b	0x11f8 <label_97>

00000000000011ec <label_96>:
    11ec: bd000208     	str	s8, [x16]
    11f0: bd00034c     	str	s12, [x26]
    11f4: bd000330     	str	s16, [x25]

00000000000011f8 <label_97>:
    11f8: 1400000e     	b	0x1230 <label_99>

00000000000011fc <label_98>:
    11fc: 3d800208     	str	q8, [x16]
    1200: 3d800609     	str	q9, [x16, #0x10]
    1204: 3d800a0a     	str	q10, [x16, #0x20]
    1208: 3d800e0b     	str	q11, [x16, #0x30]
    120c: 91010210     	add	x16, x16, #0x40
    1210: 3d80034c     	str	q12, [x26]
    1214: 3d80074d     	str	q13, [x26, #0x10]
    1218: 3d800b4e     	str	q14, [x26, #0x20]
    121c: 3d800f4f     	str	q15, [x26, #0x30]
    1220: 3d800330     	str	q16, [x25]
    1224: 3d800731     	str	q17, [x25, #0x10]
    1228: 3d800b32     	str	q18, [x25, #0x20]
    122c: 3d800f33     	str	q19, [x25, #0x30]

0000000000001230 <label_99>:
    1230: f1004108     	subs	x8, x8, #0x10
    1234: 54ffc34c     	b.gt	0xa9c <label_68>
    1238: 14000851     	b	0x337c <label_200>

000000000000123c <label_100>:
    123c: f9400c48     	ldr	x8, [x2, #0x18]
    1240: f9401051     	ldr	x17, [x2, #0x20]
    1244: f9402050     	ldr	x16, [x2, #0x40]

0000000000001248 <label_101>:
    1248: b4000271     	cbz	x17, 0x1294 <label_102>
    124c: 3dc00228     	ldr	q8, [x17]
    1250: 3dc00629     	ldr	q9, [x17, #0x10]
    1254: 3dc00a2a     	ldr	q10, [x17, #0x20]
    1258: 3dc00e2b     	ldr	q11, [x17, #0x30]
    125c: 4ea81d0c     	mov	v12.16b, v8.16b
    1260: 4ea91d2d     	mov	v13.16b, v9.16b
    1264: 91010231     	add	x17, x17, #0x40
    1268: 4eaa1d4e     	mov	v14.16b, v10.16b
    126c: 4eab1d6f     	mov	v15.16b, v11.16b
    1270: 4ea81d10     	mov	v16.16b, v8.16b
    1274: 4ea91d31     	mov	v17.16b, v9.16b
    1278: 4eaa1d52     	mov	v18.16b, v10.16b
    127c: 4eab1d73     	mov	v19.16b, v11.16b
    1280: 4ea81d14     	mov	v20.16b, v8.16b
    1284: 4ea91d35     	mov	v21.16b, v9.16b
    1288: 4eaa1d56     	mov	v22.16b, v10.16b
    128c: 4eab1d77     	mov	v23.16b, v11.16b
    1290: 14000088     	b	0x14b0 <label_113>

0000000000001294 <label_102>:
    1294: 36000ee3     	tbz	w3, #0x0, 0x1470 <label_112>
    1298: f9401454     	ldr	x20, [x2, #0x28]
    129c: f100411f     	cmp	x8, #0x10
    12a0: 8b140a1a     	add	x26, x16, x20, lsl #2
    12a4: 8b140b59     	add	x25, x26, x20, lsl #2
    12a8: 8b140b38     	add	x24, x25, x20, lsl #2
    12ac: 54000c0a     	b.ge	0x142c <label_111>
    12b0: 36180688     	tbz	w8, #0x3, 0x1380 <label_106>
    12b4: 4cdf7a08     	ld1	{ v8.4s }, [x16], #16
    12b8: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
    12bc: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
    12c0: 4cdf7b14     	ld1	{ v20.4s }, [x24], #16
    12c4: 4cdf7a09     	ld1	{ v9.4s }, [x16], #16
    12c8: 4cdf7b4d     	ld1	{ v13.4s }, [x26], #16
    12cc: 4cdf7b31     	ld1	{ v17.4s }, [x25], #16
    12d0: 4cdf7b15     	ld1	{ v21.4s }, [x24], #16
    12d4: 36100308     	tbz	w8, #0x2, 0x1334 <label_104>
    12d8: 4cdf7a0a     	ld1	{ v10.4s }, [x16], #16
    12dc: 4cdf7b4e     	ld1	{ v14.4s }, [x26], #16
    12e0: 4cdf7b32     	ld1	{ v18.4s }, [x25], #16
    12e4: 4cdf7b16     	ld1	{ v22.4s }, [x24], #16
    12e8: 36080188     	tbz	w8, #0x1, 0x1318 <label_103>
    12ec: fc40860b     	ldr	d11, [x16], #0x8
    12f0: d2800714     	mov	x20, #0x38              // =56
    12f4: fc40874f     	ldr	d15, [x26], #0x8
    12f8: fc408733     	ldr	d19, [x25], #0x8
    12fc: fc408717     	ldr	d23, [x24], #0x8
    1300: 36000928     	tbz	w8, #0x0, 0x1424 <label_110>
    1304: 4d40820b     	ld1	{ v11.s }[2], [x16]
    1308: 4d40834f     	ld1	{ v15.s }[2], [x26]
    130c: 4d408333     	ld1	{ v19.s }[2], [x25]
    1310: 4d408317     	ld1	{ v23.s }[2], [x24]
    1314: 14000044     	b	0x1424 <label_110>

0000000000001318 <label_103>:
    1318: d2800614     	mov	x20, #0x30              // =48
    131c: 36000848     	tbz	w8, #0x0, 0x1424 <label_110>
    1320: bd40020b     	ldr	s11, [x16]
    1324: bd40034f     	ldr	s15, [x26]
    1328: bd400333     	ldr	s19, [x25]
    132c: bd400317     	ldr	s23, [x24]
    1330: 1400003d     	b	0x1424 <label_110>

0000000000001334 <label_104>:
    1334: 36080188     	tbz	w8, #0x1, 0x1364 <label_105>
    1338: fc40860a     	ldr	d10, [x16], #0x8
    133c: d2800514     	mov	x20, #0x28              // =40
    1340: fc40874e     	ldr	d14, [x26], #0x8
    1344: fc408732     	ldr	d18, [x25], #0x8
    1348: fc408716     	ldr	d22, [x24], #0x8
    134c: 360006c8     	tbz	w8, #0x0, 0x1424 <label_110>
    1350: 4d40820a     	ld1	{ v10.s }[2], [x16]
    1354: 4d40834e     	ld1	{ v14.s }[2], [x26]
    1358: 4d408332     	ld1	{ v18.s }[2], [x25]
    135c: 4d408316     	ld1	{ v22.s }[2], [x24]
    1360: 14000031     	b	0x1424 <label_110>

0000000000001364 <label_105>:
    1364: d2800414     	mov	x20, #0x20              // =32
    1368: 360005e8     	tbz	w8, #0x0, 0x1424 <label_110>
    136c: bd40020a     	ldr	s10, [x16]
    1370: bd40034e     	ldr	s14, [x26]
    1374: bd400332     	ldr	s18, [x25]
    1378: bd400316     	ldr	s22, [x24]
    137c: 1400002a     	b	0x1424 <label_110>

0000000000001380 <label_106>:
    1380: 36100308     	tbz	w8, #0x2, 0x13e0 <label_108>
    1384: 4cdf7a08     	ld1	{ v8.4s }, [x16], #16
    1388: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
    138c: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
    1390: 4cdf7b14     	ld1	{ v20.4s }, [x24], #16
    1394: 36080188     	tbz	w8, #0x1, 0x13c4 <label_107>
    1398: fc408609     	ldr	d9, [x16], #0x8
    139c: d2800314     	mov	x20, #0x18              // =24
    13a0: fc40874d     	ldr	d13, [x26], #0x8
    13a4: fc408731     	ldr	d17, [x25], #0x8
    13a8: fc408715     	ldr	d21, [x24], #0x8
    13ac: 360003c8     	tbz	w8, #0x0, 0x1424 <label_110>
    13b0: 4d408209     	ld1	{ v9.s }[2], [x16]
    13b4: 4d40834d     	ld1	{ v13.s }[2], [x26]
    13b8: 4d408331     	ld1	{ v17.s }[2], [x25]
    13bc: 4d408315     	ld1	{ v21.s }[2], [x24]
    13c0: 14000019     	b	0x1424 <label_110>

00000000000013c4 <label_107>:
    13c4: d2800214     	mov	x20, #0x10              // =16
    13c8: 360002e8     	tbz	w8, #0x0, 0x1424 <label_110>
    13cc: bd400209     	ldr	s9, [x16]
    13d0: bd40034d     	ldr	s13, [x26]
    13d4: bd400331     	ldr	s17, [x25]
    13d8: bd400315     	ldr	s21, [x24]
    13dc: 14000012     	b	0x1424 <label_110>

00000000000013e0 <label_108>:
    13e0: 36080188     	tbz	w8, #0x1, 0x1410 <label_109>
    13e4: fc408608     	ldr	d8, [x16], #0x8
    13e8: d2800114     	mov	x20, #0x8               // =8
    13ec: fc40874c     	ldr	d12, [x26], #0x8
    13f0: fc408730     	ldr	d16, [x25], #0x8
    13f4: fc408714     	ldr	d20, [x24], #0x8
    13f8: 36000168     	tbz	w8, #0x0, 0x1424 <label_110>
    13fc: 4d408208     	ld1	{ v8.s }[2], [x16]
    1400: 4d40834c     	ld1	{ v12.s }[2], [x26]
    1404: 4d408330     	ld1	{ v16.s }[2], [x25]
    1408: 4d408314     	ld1	{ v20.s }[2], [x24]
    140c: 14000006     	b	0x1424 <label_110>

0000000000001410 <label_109>:
    1410: bd400208     	ldr	s8, [x16]
    1414: d2800014     	mov	x20, #0x0               // =0
    1418: bd40034c     	ldr	s12, [x26]
    141c: bd400330     	ldr	s16, [x25]
    1420: bd400314     	ldr	s20, [x24]

0000000000001424 <label_110>:
    1424: cb140210     	sub	x16, x16, x20
    1428: 14000022     	b	0x14b0 <label_113>

000000000000142c <label_111>:
    142c: 3dc00208     	ldr	q8, [x16]
    1430: 3dc00609     	ldr	q9, [x16, #0x10]
    1434: 3dc00a0a     	ldr	q10, [x16, #0x20]
    1438: 3dc00e0b     	ldr	q11, [x16, #0x30]
    143c: 3dc0034c     	ldr	q12, [x26]
    1440: 3dc0074d     	ldr	q13, [x26, #0x10]
    1444: 3dc00b4e     	ldr	q14, [x26, #0x20]
    1448: 3dc00f4f     	ldr	q15, [x26, #0x30]
    144c: 3dc00330     	ldr	q16, [x25]
    1450: 3dc00731     	ldr	q17, [x25, #0x10]
    1454: 3dc00b32     	ldr	q18, [x25, #0x20]
    1458: 3dc00f33     	ldr	q19, [x25, #0x30]
    145c: 3dc00314     	ldr	q20, [x24]
    1460: 3dc00715     	ldr	q21, [x24, #0x10]
    1464: 3dc00b16     	ldr	q22, [x24, #0x20]
    1468: 3dc00f17     	ldr	q23, [x24, #0x30]
    146c: 14000011     	b	0x14b0 <label_113>

0000000000001470 <label_112>:
    1470: 4f00e408     	movi	v8.16b, #0x0
    1474: 4f00e409     	movi	v9.16b, #0x0
    1478: 4f00e40a     	movi	v10.16b, #0x0
    147c: 4f00e40b     	movi	v11.16b, #0x0
    1480: 4f00e40c     	movi	v12.16b, #0x0
    1484: 4f00e40d     	movi	v13.16b, #0x0
    1488: 4f00e40e     	movi	v14.16b, #0x0
    148c: 4f00e40f     	movi	v15.16b, #0x0
    1490: 4f00e410     	movi	v16.16b, #0x0
    1494: 4f00e411     	movi	v17.16b, #0x0
    1498: 4f00e412     	movi	v18.16b, #0x0
    149c: 4f00e413     	movi	v19.16b, #0x0
    14a0: 4f00e414     	movi	v20.16b, #0x0
    14a4: 4f00e415     	movi	v21.16b, #0x0
    14a8: 4f00e416     	movi	v22.16b, #0x0
    14ac: 4f00e417     	movi	v23.16b, #0x0

00000000000014b0 <label_113>:
    14b0: d280000f     	mov	x15, #0x0               // =0

00000000000014b4 <label_114>:
    14b4: f9400854     	ldr	x20, [x2, #0x10]
    14b8: f9401c55     	ldr	x21, [x2, #0x38]
    14bc: b86f7a8e     	ldr	w14, [x20, x15, lsl #2]
    14c0: 361801c3     	tbz	w3, #0x3, 0x14f8 <label_115>
    14c4: f86f7814     	ldr	x20, [x0, x15, lsl #3]
    14c8: 8b150e94     	add	x20, x20, x21, lsl #3
    14cc: f940028d     	ldr	x13, [x20]
    14d0: f940068c     	ldr	x12, [x20, #0x8]
    14d4: f9400a8b     	ldr	x11, [x20, #0x10]
    14d8: f9400e8a     	ldr	x10, [x20, #0x18]
    14dc: b500016f     	cbnz	x15, 0x1508 <label_116>
    14e0: f9401854     	ldr	x20, [x2, #0x30]
    14e4: 8b1409ad     	add	x13, x13, x20, lsl #2
    14e8: 8b14098c     	add	x12, x12, x20, lsl #2
    14ec: 8b14096b     	add	x11, x11, x20, lsl #2
    14f0: 8b14094a     	add	x10, x10, x20, lsl #2
    14f4: 14000005     	b	0x1508 <label_116>

00000000000014f8 <label_115>:
    14f8: aa0003ed     	mov	x13, x0
    14fc: 8b1509ac     	add	x12, x13, x21, lsl #2
    1500: 8b15098b     	add	x11, x12, x21, lsl #2
    1504: 8b15096a     	add	x10, x11, x21, lsl #2

0000000000001508 <label_116>:
    1508: f10011df     	cmp	x14, #0x4
    150c: 54001d2b     	b.lt	0x18b0 <label_119>
    1510: 3dc001a0     	ldr	q0, [x13]
    1514: f10021df     	cmp	x14, #0x8
    1518: 3dc00181     	ldr	q1, [x12]
    151c: 3dc00162     	ldr	q2, [x11]
    1520: 3dc00143     	ldr	q3, [x10]
    1524: 3dc00226     	ldr	q6, [x17]
    1528: 3dc00627     	ldr	q7, [x17, #0x10]
    152c: 5400112b     	b.lt	0x1750 <label_118>

0000000000001530 <label_117>:
    1530: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    1534: f9401634     	ldr	x20, [x17, #0x28]
    1538: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    153c: f9401e35     	ldr	x21, [x17, #0x38]
    1540: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    1544: 910041ad     	add	x13, x13, #0x10
    1548: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    154c: fd401226     	ldr	d6, [x17, #0x20]
    1550: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    1554: 9100418c     	add	x12, x12, #0x10
    1558: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    155c: 9100416b     	add	x11, x11, #0x10
    1560: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    1564: 4e181e86     	mov	v6.d[1], x20
    1568: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    156c: fd401a27     	ldr	d7, [x17, #0x30]
    1570: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    1574: f9402634     	ldr	x20, [x17, #0x48]
    1578: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    157c: 9100414a     	add	x10, x10, #0x10
    1580: 4e181ea7     	mov	v7.d[1], x21
    1584: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    1588: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    158c: fd402226     	ldr	d6, [x17, #0x40]
    1590: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    1594: f9402e35     	ldr	x21, [x17, #0x58]
    1598: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    159c: f94005b9     	ldr	x25, [x13, #0x8]
    15a0: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    15a4: 4e181e86     	mov	v6.d[1], x20
    15a8: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    15ac: fd402a27     	ldr	d7, [x17, #0x50]
    15b0: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
    15b4: f9403634     	ldr	x20, [x17, #0x68]
    15b8: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
    15bc: f9400598     	ldr	x24, [x12, #0x8]
    15c0: 4e181ea7     	mov	v7.d[1], x21
    15c4: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
    15c8: 4fa310d4     	fmla	v20.4s, v6.4s, v3.s[1]
    15cc: fd403226     	ldr	d6, [x17, #0x60]
    15d0: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
    15d4: f9403e35     	ldr	x21, [x17, #0x78]
    15d8: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
    15dc: f9400577     	ldr	x23, [x11, #0x8]
    15e0: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
    15e4: 4e181e86     	mov	v6.d[1], x20
    15e8: 4fa310f5     	fmla	v21.4s, v7.4s, v3.s[1]
    15ec: fd403a27     	ldr	d7, [x17, #0x70]
    15f0: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
    15f4: f9404634     	ldr	x20, [x17, #0x88]
    15f8: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
    15fc: f9400556     	ldr	x22, [x10, #0x8]
    1600: 4e181ea7     	mov	v7.d[1], x21
    1604: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
    1608: 4fa310d6     	fmla	v22.4s, v6.4s, v3.s[1]
    160c: fd404226     	ldr	d6, [x17, #0x80]
    1610: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
    1614: f9404e35     	ldr	x21, [x17, #0x98]
    1618: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
    161c: d10011ce     	sub	x14, x14, #0x4
    1620: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
    1624: 4e181e86     	mov	v6.d[1], x20
    1628: 4fa310f7     	fmla	v23.4s, v7.4s, v3.s[1]
    162c: fd404a27     	ldr	d7, [x17, #0x90]
    1630: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
    1634: f9405634     	ldr	x20, [x17, #0xa8]
    1638: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
    163c: f10021df     	cmp	x14, #0x8
    1640: 4e181ea7     	mov	v7.d[1], x21
    1644: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
    1648: 4f8318d4     	fmla	v20.4s, v6.4s, v3.s[2]
    164c: fd405226     	ldr	d6, [x17, #0xa0]
    1650: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
    1654: f9405e35     	ldr	x21, [x17, #0xb8]
    1658: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
    165c: f98041a0     	prfm	pldl1keep, [x13, #0x80]
    1660: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
    1664: 4e181e86     	mov	v6.d[1], x20
    1668: 4f8318f5     	fmla	v21.4s, v7.4s, v3.s[2]
    166c: fd405a27     	ldr	d7, [x17, #0xb0]
    1670: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
    1674: f9406634     	ldr	x20, [x17, #0xc8]
    1678: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
    167c: f9804180     	prfm	pldl1keep, [x12, #0x80]
    1680: 4e181ea7     	mov	v7.d[1], x21
    1684: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
    1688: 4f8318d6     	fmla	v22.4s, v6.4s, v3.s[2]
    168c: fd406226     	ldr	d6, [x17, #0xc0]
    1690: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
    1694: f9406e35     	ldr	x21, [x17, #0xd8]
    1698: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
    169c: f9804160     	prfm	pldl1keep, [x11, #0x80]
    16a0: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
    16a4: 4e181e86     	mov	v6.d[1], x20
    16a8: 4f8318f7     	fmla	v23.4s, v7.4s, v3.s[2]
    16ac: fd406a27     	ldr	d7, [x17, #0xd0]
    16b0: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
    16b4: f9407634     	ldr	x20, [x17, #0xe8]
    16b8: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
    16bc: f9804140     	prfm	pldl1keep, [x10, #0x80]
    16c0: 4e181ea7     	mov	v7.d[1], x21
    16c4: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
    16c8: 4fa318d4     	fmla	v20.4s, v6.4s, v3.s[3]
    16cc: fd407226     	ldr	d6, [x17, #0xe0]
    16d0: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
    16d4: f9407e35     	ldr	x21, [x17, #0xf8]
    16d8: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
    16dc: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
    16e0: 4e181e86     	mov	v6.d[1], x20
    16e4: 4fa318f5     	fmla	v21.4s, v7.4s, v3.s[3]
    16e8: fd407a27     	ldr	d7, [x17, #0xf0]
    16ec: 91040231     	add	x17, x17, #0x100
    16f0: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
    16f4: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
    16f8: f9400634     	ldr	x20, [x17, #0x8]
    16fc: 4e181ea7     	mov	v7.d[1], x21
    1700: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
    1704: 4fa318d6     	fmla	v22.4s, v6.4s, v3.s[3]
    1708: fd400226     	ldr	d6, [x17]
    170c: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
    1710: fd4001a0     	ldr	d0, [x13]
    1714: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
    1718: fd400181     	ldr	d1, [x12]
    171c: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]
    1720: fd400162     	ldr	d2, [x11]
    1724: 4fa318f7     	fmla	v23.4s, v7.4s, v3.s[3]
    1728: fd400143     	ldr	d3, [x10]
    172c: fd400a27     	ldr	d7, [x17, #0x10]
    1730: 4e181e86     	mov	v6.d[1], x20
    1734: f9400e34     	ldr	x20, [x17, #0x18]
    1738: 4e181f20     	mov	v0.d[1], x25
    173c: 4e181f01     	mov	v1.d[1], x24
    1740: 4e181ee2     	mov	v2.d[1], x23
    1744: 4e181ec3     	mov	v3.d[1], x22
    1748: 4e181e87     	mov	v7.d[1], x20
    174c: 54ffef2a     	b.ge	0x1530 <label_117>

0000000000001750 <label_118>:
    1750: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    1754: 910041ad     	add	x13, x13, #0x10
    1758: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    175c: 9100418c     	add	x12, x12, #0x10
    1760: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    1764: 9100416b     	add	x11, x11, #0x10
    1768: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    176c: 3dc00a26     	ldr	q6, [x17, #0x20]
    1770: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    1774: 9100414a     	add	x10, x10, #0x10
    1778: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    177c: d10011ce     	sub	x14, x14, #0x4
    1780: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    1784: f98041a0     	prfm	pldl1keep, [x13, #0x80]
    1788: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    178c: 3dc00e27     	ldr	q7, [x17, #0x30]
    1790: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    1794: f9804180     	prfm	pldl1keep, [x12, #0x80]
    1798: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    179c: f9804160     	prfm	pldl1keep, [x11, #0x80]
    17a0: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    17a4: f9804140     	prfm	pldl1keep, [x10, #0x80]
    17a8: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    17ac: 3dc01226     	ldr	q6, [x17, #0x40]
    17b0: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    17b4: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    17b8: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    17bc: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    17c0: 3dc01627     	ldr	q7, [x17, #0x50]
    17c4: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
    17c8: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
    17cc: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
    17d0: 4fa310d4     	fmla	v20.4s, v6.4s, v3.s[1]
    17d4: 3dc01a26     	ldr	q6, [x17, #0x60]
    17d8: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
    17dc: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
    17e0: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
    17e4: 4fa310f5     	fmla	v21.4s, v7.4s, v3.s[1]
    17e8: 3dc01e27     	ldr	q7, [x17, #0x70]
    17ec: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
    17f0: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
    17f4: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
    17f8: 4fa310d6     	fmla	v22.4s, v6.4s, v3.s[1]
    17fc: 3dc02226     	ldr	q6, [x17, #0x80]
    1800: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
    1804: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
    1808: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
    180c: 4fa310f7     	fmla	v23.4s, v7.4s, v3.s[1]
    1810: 3dc02627     	ldr	q7, [x17, #0x90]
    1814: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
    1818: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
    181c: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
    1820: 4f8318d4     	fmla	v20.4s, v6.4s, v3.s[2]
    1824: 3dc02a26     	ldr	q6, [x17, #0xa0]
    1828: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
    182c: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
    1830: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
    1834: 4f8318f5     	fmla	v21.4s, v7.4s, v3.s[2]
    1838: 3dc02e27     	ldr	q7, [x17, #0xb0]
    183c: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
    1840: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
    1844: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
    1848: 4f8318d6     	fmla	v22.4s, v6.4s, v3.s[2]
    184c: 3dc03226     	ldr	q6, [x17, #0xc0]
    1850: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
    1854: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
    1858: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
    185c: 4f8318f7     	fmla	v23.4s, v7.4s, v3.s[2]
    1860: 3dc03627     	ldr	q7, [x17, #0xd0]
    1864: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
    1868: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
    186c: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
    1870: 4fa318d4     	fmla	v20.4s, v6.4s, v3.s[3]
    1874: 3dc03a26     	ldr	q6, [x17, #0xe0]
    1878: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
    187c: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
    1880: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
    1884: 4fa318f5     	fmla	v21.4s, v7.4s, v3.s[3]
    1888: 3dc03e27     	ldr	q7, [x17, #0xf0]
    188c: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
    1890: 91040231     	add	x17, x17, #0x100
    1894: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
    1898: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
    189c: 4fa318d6     	fmla	v22.4s, v6.4s, v3.s[3]
    18a0: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
    18a4: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
    18a8: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]
    18ac: 4fa318f7     	fmla	v23.4s, v7.4s, v3.s[3]

00000000000018b0 <label_119>:
    18b0: b400038e     	cbz	x14, 0x1920 <label_121>

00000000000018b4 <label_120>:
    18b4: bc4045a0     	ldr	s0, [x13], #0x4
    18b8: d10005ce     	sub	x14, x14, #0x1
    18bc: bc404581     	ldr	s1, [x12], #0x4
    18c0: bc404562     	ldr	s2, [x11], #0x4
    18c4: bc404543     	ldr	s3, [x10], #0x4
    18c8: 3dc00226     	ldr	q6, [x17]
    18cc: 3dc00627     	ldr	q7, [x17, #0x10]
    18d0: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    18d4: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    18d8: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    18dc: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    18e0: 3dc00a26     	ldr	q6, [x17, #0x20]
    18e4: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    18e8: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    18ec: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    18f0: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    18f4: 3dc00e27     	ldr	q7, [x17, #0x30]
    18f8: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    18fc: 91010231     	add	x17, x17, #0x40
    1900: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    1904: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    1908: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    190c: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    1910: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    1914: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    1918: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    191c: b5fffcce     	cbnz	x14, 0x18b4 <label_120>

0000000000001920 <label_121>:
    1920: b9400854     	ldr	w20, [x2, #0x8]
    1924: 910005ef     	add	x15, x15, #0x1
    1928: eb1401ff     	cmp	x15, x20
    192c: 54ffdc41     	b.ne	0x14b4 <label_114>
    1930: f9401454     	ldr	x20, [x2, #0x28]
    1934: f9800210     	prfm	pstl1keep, [x16]
    1938: 8b140a1a     	add	x26, x16, x20, lsl #2
    193c: 8b140b59     	add	x25, x26, x20, lsl #2
    1940: f9800350     	prfm	pstl1keep, [x26]
    1944: 8b140b38     	add	x24, x25, x20, lsl #2
    1948: f9800330     	prfm	pstl1keep, [x25]
    194c: f9800310     	prfm	pstl1keep, [x24]
    1950: 360804a3     	tbz	w3, #0x1, 0x19e4 <label_122>
    1954: 91000055     	add	x21, x2, #0x0
    1958: 91001054     	add	x20, x2, #0x4
    195c: 4d40cab9     	ld1r	{ v25.4s }, [x21]
    1960: 4d40ca98     	ld1r	{ v24.4s }, [x20]
    1964: 4eb9f508     	fmin	v8.4s, v8.4s, v25.4s
    1968: 4eb9f529     	fmin	v9.4s, v9.4s, v25.4s
    196c: 4eb9f54a     	fmin	v10.4s, v10.4s, v25.4s
    1970: 4eb9f56b     	fmin	v11.4s, v11.4s, v25.4s
    1974: 4eb9f58c     	fmin	v12.4s, v12.4s, v25.4s
    1978: 4eb9f5ad     	fmin	v13.4s, v13.4s, v25.4s
    197c: 4eb9f5ce     	fmin	v14.4s, v14.4s, v25.4s
    1980: 4eb9f5ef     	fmin	v15.4s, v15.4s, v25.4s
    1984: 4eb9f610     	fmin	v16.4s, v16.4s, v25.4s
    1988: 4eb9f631     	fmin	v17.4s, v17.4s, v25.4s
    198c: 4eb9f652     	fmin	v18.4s, v18.4s, v25.4s
    1990: 4eb9f673     	fmin	v19.4s, v19.4s, v25.4s
    1994: 4eb9f694     	fmin	v20.4s, v20.4s, v25.4s
    1998: 4eb9f6b5     	fmin	v21.4s, v21.4s, v25.4s
    199c: 4eb9f6d6     	fmin	v22.4s, v22.4s, v25.4s
    19a0: 4eb9f6f7     	fmin	v23.4s, v23.4s, v25.4s
    19a4: 4e38f508     	fmax	v8.4s, v8.4s, v24.4s
    19a8: 4e38f529     	fmax	v9.4s, v9.4s, v24.4s
    19ac: 4e38f54a     	fmax	v10.4s, v10.4s, v24.4s
    19b0: 4e38f56b     	fmax	v11.4s, v11.4s, v24.4s
    19b4: 4e38f58c     	fmax	v12.4s, v12.4s, v24.4s
    19b8: 4e38f5ad     	fmax	v13.4s, v13.4s, v24.4s
    19bc: 4e38f5ce     	fmax	v14.4s, v14.4s, v24.4s
    19c0: 4e38f5ef     	fmax	v15.4s, v15.4s, v24.4s
    19c4: 4e38f610     	fmax	v16.4s, v16.4s, v24.4s
    19c8: 4e38f631     	fmax	v17.4s, v17.4s, v24.4s
    19cc: 4e38f652     	fmax	v18.4s, v18.4s, v24.4s
    19d0: 4e38f673     	fmax	v19.4s, v19.4s, v24.4s
    19d4: 4e38f694     	fmax	v20.4s, v20.4s, v24.4s
    19d8: 4e38f6b5     	fmax	v21.4s, v21.4s, v24.4s
    19dc: 4e38f6d6     	fmax	v22.4s, v22.4s, v24.4s
    19e0: 4e38f6f7     	fmax	v23.4s, v23.4s, v24.4s

00000000000019e4 <label_122>:
    19e4: f100411f     	cmp	x8, #0x10
    19e8: 54000aea     	b.ge	0x1b44 <label_131>
    19ec: 36180608     	tbz	w8, #0x3, 0x1aac <label_126>
    19f0: 4c9f7a08     	st1	{ v8.4s }, [x16], #16
    19f4: 4c9f7a09     	st1	{ v9.4s }, [x16], #16
    19f8: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
    19fc: 4c9f7b4d     	st1	{ v13.4s }, [x26], #16
    1a00: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
    1a04: 4c9f7b31     	st1	{ v17.4s }, [x25], #16
    1a08: 4c9f7b14     	st1	{ v20.4s }, [x24], #16
    1a0c: 4c9f7b15     	st1	{ v21.4s }, [x24], #16
    1a10: 361002c8     	tbz	w8, #0x2, 0x1a68 <label_124>
    1a14: 4c9f7a0a     	st1	{ v10.4s }, [x16], #16
    1a18: 4c9f7b4e     	st1	{ v14.4s }, [x26], #16
    1a1c: 4c9f7b32     	st1	{ v18.4s }, [x25], #16
    1a20: 4c9f7b16     	st1	{ v22.4s }, [x24], #16
    1a24: 36080168     	tbz	w8, #0x1, 0x1a50 <label_123>
    1a28: fc00860b     	str	d11, [x16], #0x8
    1a2c: fc00874f     	str	d15, [x26], #0x8
    1a30: fc008733     	str	d19, [x25], #0x8
    1a34: fc008717     	str	d23, [x24], #0x8
    1a38: 36000848     	tbz	w8, #0x0, 0x1b40 <label_130>
    1a3c: 4d00820b     	st1	{ v11.s }[2], [x16]
    1a40: 4d00834f     	st1	{ v15.s }[2], [x26]
    1a44: 4d008333     	st1	{ v19.s }[2], [x25]
    1a48: 4d008317     	st1	{ v23.s }[2], [x24]
    1a4c: 1400003d     	b	0x1b40 <label_130>

0000000000001a50 <label_123>:
    1a50: 36000788     	tbz	w8, #0x0, 0x1b40 <label_130>
    1a54: bd00020b     	str	s11, [x16]
    1a58: bd00034f     	str	s15, [x26]
    1a5c: bd000333     	str	s19, [x25]
    1a60: bd000317     	str	s23, [x24]
    1a64: 14000037     	b	0x1b40 <label_130>

0000000000001a68 <label_124>:
    1a68: 36080168     	tbz	w8, #0x1, 0x1a94 <label_125>
    1a6c: fc00860a     	str	d10, [x16], #0x8
    1a70: fc00874e     	str	d14, [x26], #0x8
    1a74: fc008732     	str	d18, [x25], #0x8
    1a78: fc008716     	str	d22, [x24], #0x8
    1a7c: 36000628     	tbz	w8, #0x0, 0x1b40 <label_130>
    1a80: 4d00820a     	st1	{ v10.s }[2], [x16]
    1a84: 4d00834e     	st1	{ v14.s }[2], [x26]
    1a88: 4d008332     	st1	{ v18.s }[2], [x25]
    1a8c: 4d008316     	st1	{ v22.s }[2], [x24]
    1a90: 1400002c     	b	0x1b40 <label_130>

0000000000001a94 <label_125>:
    1a94: 36000568     	tbz	w8, #0x0, 0x1b40 <label_130>
    1a98: bd00020a     	str	s10, [x16]
    1a9c: bd00034e     	str	s14, [x26]
    1aa0: bd000332     	str	s18, [x25]
    1aa4: bd000316     	str	s22, [x24]
    1aa8: 14000026     	b	0x1b40 <label_130>

0000000000001aac <label_126>:
    1aac: 361002c8     	tbz	w8, #0x2, 0x1b04 <label_128>
    1ab0: 4c9f7a08     	st1	{ v8.4s }, [x16], #16
    1ab4: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
    1ab8: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
    1abc: 4c9f7b14     	st1	{ v20.4s }, [x24], #16
    1ac0: 36080168     	tbz	w8, #0x1, 0x1aec <label_127>
    1ac4: fc008609     	str	d9, [x16], #0x8
    1ac8: fc00874d     	str	d13, [x26], #0x8
    1acc: fc008731     	str	d17, [x25], #0x8
    1ad0: fc008715     	str	d21, [x24], #0x8
    1ad4: 36000368     	tbz	w8, #0x0, 0x1b40 <label_130>
    1ad8: 4d008209     	st1	{ v9.s }[2], [x16]
    1adc: 4d00834d     	st1	{ v13.s }[2], [x26]
    1ae0: 4d008331     	st1	{ v17.s }[2], [x25]
    1ae4: 4d008315     	st1	{ v21.s }[2], [x24]
    1ae8: 14000016     	b	0x1b40 <label_130>

0000000000001aec <label_127>:
    1aec: 360002a8     	tbz	w8, #0x0, 0x1b40 <label_130>
    1af0: bd000209     	str	s9, [x16]
    1af4: bd00034d     	str	s13, [x26]
    1af8: bd000331     	str	s17, [x25]
    1afc: bd000315     	str	s21, [x24]
    1b00: 14000010     	b	0x1b40 <label_130>

0000000000001b04 <label_128>:
    1b04: 36080168     	tbz	w8, #0x1, 0x1b30 <label_129>
    1b08: fc008608     	str	d8, [x16], #0x8
    1b0c: fc00874c     	str	d12, [x26], #0x8
    1b10: fc008730     	str	d16, [x25], #0x8
    1b14: fc008714     	str	d20, [x24], #0x8
    1b18: 36000148     	tbz	w8, #0x0, 0x1b40 <label_130>
    1b1c: 4d008208     	st1	{ v8.s }[2], [x16]
    1b20: 4d00834c     	st1	{ v12.s }[2], [x26]
    1b24: 4d008330     	st1	{ v16.s }[2], [x25]
    1b28: 4d008314     	st1	{ v20.s }[2], [x24]
    1b2c: 14000005     	b	0x1b40 <label_130>

0000000000001b30 <label_129>:
    1b30: bd000208     	str	s8, [x16]
    1b34: bd00034c     	str	s12, [x26]
    1b38: bd000330     	str	s16, [x25]
    1b3c: bd000314     	str	s20, [x24]

0000000000001b40 <label_130>:
    1b40: 14000012     	b	0x1b88 <label_132>

0000000000001b44 <label_131>:
    1b44: 3d800208     	str	q8, [x16]
    1b48: 3d800609     	str	q9, [x16, #0x10]
    1b4c: 3d800a0a     	str	q10, [x16, #0x20]
    1b50: 3d800e0b     	str	q11, [x16, #0x30]
    1b54: 91010210     	add	x16, x16, #0x40
    1b58: 3d80034c     	str	q12, [x26]
    1b5c: 3d80074d     	str	q13, [x26, #0x10]
    1b60: 3d800b4e     	str	q14, [x26, #0x20]
    1b64: 3d800f4f     	str	q15, [x26, #0x30]
    1b68: 3d800330     	str	q16, [x25]
    1b6c: 3d800731     	str	q17, [x25, #0x10]
    1b70: 3d800b32     	str	q18, [x25, #0x20]
    1b74: 3d800f33     	str	q19, [x25, #0x30]
    1b78: 3d800314     	str	q20, [x24]
    1b7c: 3d800715     	str	q21, [x24, #0x10]
    1b80: 3d800b16     	str	q22, [x24, #0x20]
    1b84: 3d800f17     	str	q23, [x24, #0x30]

0000000000001b88 <label_132>:
    1b88: f1004108     	subs	x8, x8, #0x10
    1b8c: 54ffb5ec     	b.gt	0x1248 <label_101>
    1b90: 140005fb     	b	0x337c <label_200>

0000000000001b94 <label_133>:
    1b94: f9400c48     	ldr	x8, [x2, #0x18]
    1b98: f9401051     	ldr	x17, [x2, #0x20]
    1b9c: f9402050     	ldr	x16, [x2, #0x40]

0000000000001ba0 <label_134>:
    1ba0: b40002f1     	cbz	x17, 0x1bfc <label_135>
    1ba4: 3dc00228     	ldr	q8, [x17]
    1ba8: 3dc00629     	ldr	q9, [x17, #0x10]
    1bac: 3dc00a2a     	ldr	q10, [x17, #0x20]
    1bb0: 3dc00e2b     	ldr	q11, [x17, #0x30]
    1bb4: 4ea81d0c     	mov	v12.16b, v8.16b
    1bb8: 4ea91d2d     	mov	v13.16b, v9.16b
    1bbc: 91010231     	add	x17, x17, #0x40
    1bc0: 4eaa1d4e     	mov	v14.16b, v10.16b
    1bc4: 4eab1d6f     	mov	v15.16b, v11.16b
    1bc8: 4ea81d10     	mov	v16.16b, v8.16b
    1bcc: 4ea91d31     	mov	v17.16b, v9.16b
    1bd0: 4eaa1d52     	mov	v18.16b, v10.16b
    1bd4: 4eab1d73     	mov	v19.16b, v11.16b
    1bd8: 4ea81d14     	mov	v20.16b, v8.16b
    1bdc: 4ea91d35     	mov	v21.16b, v9.16b
    1be0: 4eaa1d56     	mov	v22.16b, v10.16b
    1be4: 4eab1d77     	mov	v23.16b, v11.16b
    1be8: 4ea81d18     	mov	v24.16b, v8.16b
    1bec: 4ea91d39     	mov	v25.16b, v9.16b
    1bf0: 4eaa1d5a     	mov	v26.16b, v10.16b
    1bf4: 4eab1d7b     	mov	v27.16b, v11.16b
    1bf8: 140000a1     	b	0x1e7c <label_146>

0000000000001bfc <label_135>:
    1bfc: 36001183     	tbz	w3, #0x0, 0x1e2c <label_145>
    1c00: f9401454     	ldr	x20, [x2, #0x28]
    1c04: f100411f     	cmp	x8, #0x10
    1c08: 8b140a1a     	add	x26, x16, x20, lsl #2
    1c0c: 8b140b59     	add	x25, x26, x20, lsl #2
    1c10: 8b140b38     	add	x24, x25, x20, lsl #2
    1c14: 8b140b17     	add	x23, x24, x20, lsl #2
    1c18: 54000e0a     	b.ge	0x1dd8 <label_144>
    1c1c: 361807a8     	tbz	w8, #0x3, 0x1d10 <label_139>
    1c20: 4cdf7a08     	ld1	{ v8.4s }, [x16], #16
    1c24: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
    1c28: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
    1c2c: 4cdf7b14     	ld1	{ v20.4s }, [x24], #16
    1c30: 4cdf7af8     	ld1	{ v24.4s }, [x23], #16
    1c34: 4cdf7a09     	ld1	{ v9.4s }, [x16], #16
    1c38: 4cdf7b4d     	ld1	{ v13.4s }, [x26], #16
    1c3c: 4cdf7b31     	ld1	{ v17.4s }, [x25], #16
    1c40: 4cdf7b15     	ld1	{ v21.4s }, [x24], #16
    1c44: 4cdf7af9     	ld1	{ v25.4s }, [x23], #16
    1c48: 36100388     	tbz	w8, #0x2, 0x1cb8 <label_137>
    1c4c: 4cdf7a0a     	ld1	{ v10.4s }, [x16], #16
    1c50: 4cdf7b4e     	ld1	{ v14.4s }, [x26], #16
    1c54: 4cdf7b32     	ld1	{ v18.4s }, [x25], #16
    1c58: 4cdf7b16     	ld1	{ v22.4s }, [x24], #16
    1c5c: 4cdf7afa     	ld1	{ v26.4s }, [x23], #16
    1c60: 360801c8     	tbz	w8, #0x1, 0x1c98 <label_136>
    1c64: fc40860b     	ldr	d11, [x16], #0x8
    1c68: d2800714     	mov	x20, #0x38              // =56
    1c6c: fc40874f     	ldr	d15, [x26], #0x8
    1c70: fc408733     	ldr	d19, [x25], #0x8
    1c74: fc408717     	ldr	d23, [x24], #0x8
    1c78: fc4086fb     	ldr	d27, [x23], #0x8
    1c7c: 36000aa8     	tbz	w8, #0x0, 0x1dd0 <label_143>
    1c80: 4d40820b     	ld1	{ v11.s }[2], [x16]
    1c84: 4d40834f     	ld1	{ v15.s }[2], [x26]
    1c88: 4d408333     	ld1	{ v19.s }[2], [x25]
    1c8c: 4d408317     	ld1	{ v23.s }[2], [x24]
    1c90: 4d4082fb     	ld1	{ v27.s }[2], [x23]
    1c94: 1400004f     	b	0x1dd0 <label_143>

0000000000001c98 <label_136>:
    1c98: d2800614     	mov	x20, #0x30              // =48
    1c9c: 360009a8     	tbz	w8, #0x0, 0x1dd0 <label_143>
    1ca0: bd40020b     	ldr	s11, [x16]
    1ca4: bd40034f     	ldr	s15, [x26]
    1ca8: bd400333     	ldr	s19, [x25]
    1cac: bd400317     	ldr	s23, [x24]
    1cb0: bd4002fb     	ldr	s27, [x23]
    1cb4: 14000047     	b	0x1dd0 <label_143>

0000000000001cb8 <label_137>:
    1cb8: 360801c8     	tbz	w8, #0x1, 0x1cf0 <label_138>
    1cbc: fc40860a     	ldr	d10, [x16], #0x8
    1cc0: d2800514     	mov	x20, #0x28              // =40
    1cc4: fc40874e     	ldr	d14, [x26], #0x8
    1cc8: fc408732     	ldr	d18, [x25], #0x8
    1ccc: fc408716     	ldr	d22, [x24], #0x8
    1cd0: fc4086fa     	ldr	d26, [x23], #0x8
    1cd4: 360007e8     	tbz	w8, #0x0, 0x1dd0 <label_143>
    1cd8: 4d40820a     	ld1	{ v10.s }[2], [x16]
    1cdc: 4d40834e     	ld1	{ v14.s }[2], [x26]
    1ce0: 4d408332     	ld1	{ v18.s }[2], [x25]
    1ce4: 4d408316     	ld1	{ v22.s }[2], [x24]
    1ce8: 4d4082fa     	ld1	{ v26.s }[2], [x23]
    1cec: 14000039     	b	0x1dd0 <label_143>

0000000000001cf0 <label_138>:
    1cf0: d2800414     	mov	x20, #0x20              // =32
    1cf4: 360006e8     	tbz	w8, #0x0, 0x1dd0 <label_143>
    1cf8: bd40020a     	ldr	s10, [x16]
    1cfc: bd40034e     	ldr	s14, [x26]
    1d00: bd400332     	ldr	s18, [x25]
    1d04: bd400316     	ldr	s22, [x24]
    1d08: bd4002fa     	ldr	s26, [x23]
    1d0c: 14000031     	b	0x1dd0 <label_143>

0000000000001d10 <label_139>:
    1d10: 36100388     	tbz	w8, #0x2, 0x1d80 <label_141>
    1d14: 4cdf7a08     	ld1	{ v8.4s }, [x16], #16
    1d18: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
    1d1c: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
    1d20: 4cdf7b14     	ld1	{ v20.4s }, [x24], #16
    1d24: 4cdf7af8     	ld1	{ v24.4s }, [x23], #16
    1d28: 360801c8     	tbz	w8, #0x1, 0x1d60 <label_140>
    1d2c: fc408609     	ldr	d9, [x16], #0x8
    1d30: d2800314     	mov	x20, #0x18              // =24
    1d34: fc40874d     	ldr	d13, [x26], #0x8
    1d38: fc408731     	ldr	d17, [x25], #0x8
    1d3c: fc408715     	ldr	d21, [x24], #0x8
    1d40: fc4086f9     	ldr	d25, [x23], #0x8
    1d44: 36000468     	tbz	w8, #0x0, 0x1dd0 <label_143>
    1d48: 4d408209     	ld1	{ v9.s }[2], [x16]
    1d4c: 4d40834d     	ld1	{ v13.s }[2], [x26]
    1d50: 4d408331     	ld1	{ v17.s }[2], [x25]
    1d54: 4d408315     	ld1	{ v21.s }[2], [x24]
    1d58: 4d4082f9     	ld1	{ v25.s }[2], [x23]
    1d5c: 1400001d     	b	0x1dd0 <label_143>

0000000000001d60 <label_140>:
    1d60: d2800214     	mov	x20, #0x10              // =16
    1d64: 36000368     	tbz	w8, #0x0, 0x1dd0 <label_143>
    1d68: bd400209     	ldr	s9, [x16]
    1d6c: bd40034d     	ldr	s13, [x26]
    1d70: bd400331     	ldr	s17, [x25]
    1d74: bd400315     	ldr	s21, [x24]
    1d78: bd4002f9     	ldr	s25, [x23]
    1d7c: 14000015     	b	0x1dd0 <label_143>

0000000000001d80 <label_141>:
    1d80: 360801c8     	tbz	w8, #0x1, 0x1db8 <label_142>
    1d84: fc408608     	ldr	d8, [x16], #0x8
    1d88: d2800114     	mov	x20, #0x8               // =8
    1d8c: fc40874c     	ldr	d12, [x26], #0x8
    1d90: fc408730     	ldr	d16, [x25], #0x8
    1d94: fc408714     	ldr	d20, [x24], #0x8
    1d98: fc4086f8     	ldr	d24, [x23], #0x8
    1d9c: 360001a8     	tbz	w8, #0x0, 0x1dd0 <label_143>
    1da0: 4d408208     	ld1	{ v8.s }[2], [x16]
    1da4: 4d40834c     	ld1	{ v12.s }[2], [x26]
    1da8: 4d408330     	ld1	{ v16.s }[2], [x25]
    1dac: 4d408314     	ld1	{ v20.s }[2], [x24]
    1db0: 4d4082f8     	ld1	{ v24.s }[2], [x23]
    1db4: 14000007     	b	0x1dd0 <label_143>

0000000000001db8 <label_142>:
    1db8: bd400208     	ldr	s8, [x16]
    1dbc: d2800014     	mov	x20, #0x0               // =0
    1dc0: bd40034c     	ldr	s12, [x26]
    1dc4: bd400330     	ldr	s16, [x25]
    1dc8: bd400314     	ldr	s20, [x24]
    1dcc: bd4002f8     	ldr	s24, [x23]

0000000000001dd0 <label_143>:
    1dd0: cb140210     	sub	x16, x16, x20
    1dd4: 1400002a     	b	0x1e7c <label_146>

0000000000001dd8 <label_144>:
    1dd8: 3dc00208     	ldr	q8, [x16]
    1ddc: 3dc00609     	ldr	q9, [x16, #0x10]
    1de0: 3dc00a0a     	ldr	q10, [x16, #0x20]
    1de4: 3dc00e0b     	ldr	q11, [x16, #0x30]
    1de8: 3dc0034c     	ldr	q12, [x26]
    1dec: 3dc0074d     	ldr	q13, [x26, #0x10]
    1df0: 3dc00b4e     	ldr	q14, [x26, #0x20]
    1df4: 3dc00f4f     	ldr	q15, [x26, #0x30]
    1df8: 3dc00330     	ldr	q16, [x25]
    1dfc: 3dc00731     	ldr	q17, [x25, #0x10]
    1e00: 3dc00b32     	ldr	q18, [x25, #0x20]
    1e04: 3dc00f33     	ldr	q19, [x25, #0x30]
    1e08: 3dc00314     	ldr	q20, [x24]
    1e0c: 3dc00715     	ldr	q21, [x24, #0x10]
    1e10: 3dc00b16     	ldr	q22, [x24, #0x20]
    1e14: 3dc00f17     	ldr	q23, [x24, #0x30]
    1e18: 3dc002f8     	ldr	q24, [x23]
    1e1c: 3dc006f9     	ldr	q25, [x23, #0x10]
    1e20: 3dc00afa     	ldr	q26, [x23, #0x20]
    1e24: 3dc00efb     	ldr	q27, [x23, #0x30]
    1e28: 14000015     	b	0x1e7c <label_146>

0000000000001e2c <label_145>:
    1e2c: 4f00e408     	movi	v8.16b, #0x0
    1e30: 4f00e409     	movi	v9.16b, #0x0
    1e34: 4f00e40a     	movi	v10.16b, #0x0
    1e38: 4f00e40b     	movi	v11.16b, #0x0
    1e3c: 4f00e40c     	movi	v12.16b, #0x0
    1e40: 4f00e40d     	movi	v13.16b, #0x0
    1e44: 4f00e40e     	movi	v14.16b, #0x0
    1e48: 4f00e40f     	movi	v15.16b, #0x0
    1e4c: 4f00e410     	movi	v16.16b, #0x0
    1e50: 4f00e411     	movi	v17.16b, #0x0
    1e54: 4f00e412     	movi	v18.16b, #0x0
    1e58: 4f00e413     	movi	v19.16b, #0x0
    1e5c: 4f00e414     	movi	v20.16b, #0x0
    1e60: 4f00e415     	movi	v21.16b, #0x0
    1e64: 4f00e416     	movi	v22.16b, #0x0
    1e68: 4f00e417     	movi	v23.16b, #0x0
    1e6c: 4f00e418     	movi	v24.16b, #0x0
    1e70: 4f00e419     	movi	v25.16b, #0x0
    1e74: 4f00e41a     	movi	v26.16b, #0x0
    1e78: 4f00e41b     	movi	v27.16b, #0x0

0000000000001e7c <label_146>:
    1e7c: d280000f     	mov	x15, #0x0               // =0

0000000000001e80 <label_147>:
    1e80: f9400854     	ldr	x20, [x2, #0x10]
    1e84: f9401c55     	ldr	x21, [x2, #0x38]
    1e88: b86f7a8e     	ldr	w14, [x20, x15, lsl #2]
    1e8c: 36180203     	tbz	w3, #0x3, 0x1ecc <label_148>
    1e90: f86f7814     	ldr	x20, [x0, x15, lsl #3]
    1e94: 8b150e94     	add	x20, x20, x21, lsl #3
    1e98: f940028d     	ldr	x13, [x20]
    1e9c: f940068c     	ldr	x12, [x20, #0x8]
    1ea0: f9400a8b     	ldr	x11, [x20, #0x10]
    1ea4: f9400e8a     	ldr	x10, [x20, #0x18]
    1ea8: f9401289     	ldr	x9, [x20, #0x20]
    1eac: b50001af     	cbnz	x15, 0x1ee0 <label_149>
    1eb0: f9401854     	ldr	x20, [x2, #0x30]
    1eb4: 8b1409ad     	add	x13, x13, x20, lsl #2
    1eb8: 8b14098c     	add	x12, x12, x20, lsl #2
    1ebc: 8b14096b     	add	x11, x11, x20, lsl #2
    1ec0: 8b14094a     	add	x10, x10, x20, lsl #2
    1ec4: 8b140929     	add	x9, x9, x20, lsl #2
    1ec8: 14000006     	b	0x1ee0 <label_149>

0000000000001ecc <label_148>:
    1ecc: aa0003ed     	mov	x13, x0
    1ed0: 8b1509ac     	add	x12, x13, x21, lsl #2
    1ed4: 8b15098b     	add	x11, x12, x21, lsl #2
    1ed8: 8b15096a     	add	x10, x11, x21, lsl #2
    1edc: 8b150949     	add	x9, x10, x21, lsl #2

0000000000001ee0 <label_149>:
    1ee0: f10011df     	cmp	x14, #0x4
    1ee4: 5400222b     	b.lt	0x2328 <label_152>
    1ee8: 3dc001a0     	ldr	q0, [x13]
    1eec: f10021df     	cmp	x14, #0x8
    1ef0: 3dc00181     	ldr	q1, [x12]
    1ef4: 3dc00162     	ldr	q2, [x11]
    1ef8: 3dc00143     	ldr	q3, [x10]
    1efc: 3dc00124     	ldr	q4, [x9]
    1f00: 3dc00226     	ldr	q6, [x17]
    1f04: 3dc00627     	ldr	q7, [x17, #0x10]
    1f08: 540013cb     	b.lt	0x2180 <label_151>

0000000000001f0c <label_150>:
    1f0c: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    1f10: f9401635     	ldr	x21, [x17, #0x28]
    1f14: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    1f18: f9401e34     	ldr	x20, [x17, #0x38]
    1f1c: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    1f20: 910041ad     	add	x13, x13, #0x10
    1f24: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    1f28: 9100418c     	add	x12, x12, #0x10
    1f2c: 4f8410d8     	fmla	v24.4s, v6.4s, v4.s[0]
    1f30: fd401226     	ldr	d6, [x17, #0x20]
    1f34: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    1f38: 9100416b     	add	x11, x11, #0x10
    1f3c: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    1f40: 9100414a     	add	x10, x10, #0x10
    1f44: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    1f48: 4e181ea6     	mov	v6.d[1], x21
    1f4c: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    1f50: f9402635     	ldr	x21, [x17, #0x48]
    1f54: 4f8410f9     	fmla	v25.4s, v7.4s, v4.s[0]
    1f58: fd401a27     	ldr	d7, [x17, #0x30]
    1f5c: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    1f60: 91004129     	add	x9, x9, #0x10
    1f64: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    1f68: f94005ba     	ldr	x26, [x13, #0x8]
    1f6c: 4e181e87     	mov	v7.d[1], x20
    1f70: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    1f74: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    1f78: f9402e34     	ldr	x20, [x17, #0x58]
    1f7c: 4f8410da     	fmla	v26.4s, v6.4s, v4.s[0]
    1f80: fd402226     	ldr	d6, [x17, #0x40]
    1f84: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    1f88: f9400599     	ldr	x25, [x12, #0x8]
    1f8c: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    1f90: f9400578     	ldr	x24, [x11, #0x8]
    1f94: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    1f98: 4e181ea6     	mov	v6.d[1], x21
    1f9c: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    1fa0: f9403635     	ldr	x21, [x17, #0x68]
    1fa4: 4f8410fb     	fmla	v27.4s, v7.4s, v4.s[0]
    1fa8: fd402a27     	ldr	d7, [x17, #0x50]
    1fac: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
    1fb0: f9400557     	ldr	x23, [x10, #0x8]
    1fb4: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
    1fb8: f9400536     	ldr	x22, [x9, #0x8]
    1fbc: 4e181e87     	mov	v7.d[1], x20
    1fc0: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
    1fc4: 4fa310d4     	fmla	v20.4s, v6.4s, v3.s[1]
    1fc8: f9403e34     	ldr	x20, [x17, #0x78]
    1fcc: 4fa410d8     	fmla	v24.4s, v6.4s, v4.s[1]
    1fd0: fd403226     	ldr	d6, [x17, #0x60]
    1fd4: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
    1fd8: d10011ce     	sub	x14, x14, #0x4
    1fdc: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
    1fe0: f10021df     	cmp	x14, #0x8
    1fe4: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
    1fe8: 4e181ea6     	mov	v6.d[1], x21
    1fec: 4fa310f5     	fmla	v21.4s, v7.4s, v3.s[1]
    1ff0: f9404635     	ldr	x21, [x17, #0x88]
    1ff4: 4fa410f9     	fmla	v25.4s, v7.4s, v4.s[1]
    1ff8: fd403a27     	ldr	d7, [x17, #0x70]
    1ffc: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
    2000: f98041a0     	prfm	pldl1keep, [x13, #0x80]
    2004: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
    2008: f9804180     	prfm	pldl1keep, [x12, #0x80]
    200c: 4e181e87     	mov	v7.d[1], x20
    2010: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
    2014: 4fa310d6     	fmla	v22.4s, v6.4s, v3.s[1]
    2018: f9404e34     	ldr	x20, [x17, #0x98]
    201c: 4fa410da     	fmla	v26.4s, v6.4s, v4.s[1]
    2020: fd404226     	ldr	d6, [x17, #0x80]
    2024: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
    2028: f9804160     	prfm	pldl1keep, [x11, #0x80]
    202c: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
    2030: f9804140     	prfm	pldl1keep, [x10, #0x80]
    2034: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
    2038: 4e181ea6     	mov	v6.d[1], x21
    203c: 4fa310f7     	fmla	v23.4s, v7.4s, v3.s[1]
    2040: f9405635     	ldr	x21, [x17, #0xa8]
    2044: 4fa410fb     	fmla	v27.4s, v7.4s, v4.s[1]
    2048: fd404a27     	ldr	d7, [x17, #0x90]
    204c: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
    2050: f9804120     	prfm	pldl1keep, [x9, #0x80]
    2054: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
    2058: 4e181e87     	mov	v7.d[1], x20
    205c: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
    2060: 4f8318d4     	fmla	v20.4s, v6.4s, v3.s[2]
    2064: f9405e34     	ldr	x20, [x17, #0xb8]
    2068: 4f8418d8     	fmla	v24.4s, v6.4s, v4.s[2]
    206c: fd405226     	ldr	d6, [x17, #0xa0]
    2070: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
    2074: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
    2078: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
    207c: 4e181ea6     	mov	v6.d[1], x21
    2080: 4f8318f5     	fmla	v21.4s, v7.4s, v3.s[2]
    2084: f9406635     	ldr	x21, [x17, #0xc8]
    2088: 4f8418f9     	fmla	v25.4s, v7.4s, v4.s[2]
    208c: fd405a27     	ldr	d7, [x17, #0xb0]
    2090: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
    2094: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
    2098: 4e181e87     	mov	v7.d[1], x20
    209c: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
    20a0: 4f8318d6     	fmla	v22.4s, v6.4s, v3.s[2]
    20a4: f9406e34     	ldr	x20, [x17, #0xd8]
    20a8: 4f8418da     	fmla	v26.4s, v6.4s, v4.s[2]
    20ac: fd406226     	ldr	d6, [x17, #0xc0]
    20b0: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
    20b4: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
    20b8: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
    20bc: 4e181ea6     	mov	v6.d[1], x21
    20c0: 4f8318f7     	fmla	v23.4s, v7.4s, v3.s[2]
    20c4: f9407635     	ldr	x21, [x17, #0xe8]
    20c8: 4f8418fb     	fmla	v27.4s, v7.4s, v4.s[2]
    20cc: fd406a27     	ldr	d7, [x17, #0xd0]
    20d0: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
    20d4: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
    20d8: 4e181e87     	mov	v7.d[1], x20
    20dc: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
    20e0: 4fa318d4     	fmla	v20.4s, v6.4s, v3.s[3]
    20e4: f9407e34     	ldr	x20, [x17, #0xf8]
    20e8: 4fa418d8     	fmla	v24.4s, v6.4s, v4.s[3]
    20ec: fd407226     	ldr	d6, [x17, #0xe0]
    20f0: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
    20f4: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
    20f8: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
    20fc: 4e181ea6     	mov	v6.d[1], x21
    2100: 4fa318f5     	fmla	v21.4s, v7.4s, v3.s[3]
    2104: 4fa418f9     	fmla	v25.4s, v7.4s, v4.s[3]
    2108: fd407a27     	ldr	d7, [x17, #0xf0]
    210c: 91040231     	add	x17, x17, #0x100
    2110: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
    2114: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
    2118: f9400635     	ldr	x21, [x17, #0x8]
    211c: 4e181e87     	mov	v7.d[1], x20
    2120: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
    2124: 4fa318d6     	fmla	v22.4s, v6.4s, v3.s[3]
    2128: f9400e34     	ldr	x20, [x17, #0x18]
    212c: 4fa418da     	fmla	v26.4s, v6.4s, v4.s[3]
    2130: fd400226     	ldr	d6, [x17]
    2134: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
    2138: fd4001a0     	ldr	d0, [x13]
    213c: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
    2140: fd400181     	ldr	d1, [x12]
    2144: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]
    2148: fd400162     	ldr	d2, [x11]
    214c: 4fa318f7     	fmla	v23.4s, v7.4s, v3.s[3]
    2150: fd400143     	ldr	d3, [x10]
    2154: 4fa418fb     	fmla	v27.4s, v7.4s, v4.s[3]
    2158: fd400124     	ldr	d4, [x9]
    215c: fd400a27     	ldr	d7, [x17, #0x10]
    2160: 4e181ea6     	mov	v6.d[1], x21
    2164: 4e181f40     	mov	v0.d[1], x26
    2168: 4e181f21     	mov	v1.d[1], x25
    216c: 4e181f02     	mov	v2.d[1], x24
    2170: 4e181ee3     	mov	v3.d[1], x23
    2174: 4e181ec4     	mov	v4.d[1], x22
    2178: 4e181e87     	mov	v7.d[1], x20
    217c: 54ffec8a     	b.ge	0x1f0c <label_150>

0000000000002180 <label_151>:
    2180: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    2184: 910041ad     	add	x13, x13, #0x10
    2188: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    218c: 9100418c     	add	x12, x12, #0x10
    2190: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    2194: 9100416b     	add	x11, x11, #0x10
    2198: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    219c: 9100414a     	add	x10, x10, #0x10
    21a0: 4f8410d8     	fmla	v24.4s, v6.4s, v4.s[0]
    21a4: 3dc00a26     	ldr	q6, [x17, #0x20]
    21a8: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    21ac: 91004129     	add	x9, x9, #0x10
    21b0: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    21b4: d10011ce     	sub	x14, x14, #0x4
    21b8: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    21bc: f98041a0     	prfm	pldl1keep, [x13, #0x80]
    21c0: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    21c4: f9804180     	prfm	pldl1keep, [x12, #0x80]
    21c8: 4f8410f9     	fmla	v25.4s, v7.4s, v4.s[0]
    21cc: 3dc00e27     	ldr	q7, [x17, #0x30]
    21d0: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    21d4: f9804160     	prfm	pldl1keep, [x11, #0x80]
    21d8: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    21dc: f9804140     	prfm	pldl1keep, [x10, #0x80]
    21e0: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    21e4: f9804120     	prfm	pldl1keep, [x9, #0x80]
    21e8: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    21ec: 4f8410da     	fmla	v26.4s, v6.4s, v4.s[0]
    21f0: 3dc01226     	ldr	q6, [x17, #0x40]
    21f4: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    21f8: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    21fc: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    2200: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    2204: 4f8410fb     	fmla	v27.4s, v7.4s, v4.s[0]
    2208: 3dc01627     	ldr	q7, [x17, #0x50]
    220c: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
    2210: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
    2214: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
    2218: 4fa310d4     	fmla	v20.4s, v6.4s, v3.s[1]
    221c: 4fa410d8     	fmla	v24.4s, v6.4s, v4.s[1]
    2220: 3dc01a26     	ldr	q6, [x17, #0x60]
    2224: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
    2228: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
    222c: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
    2230: 4fa310f5     	fmla	v21.4s, v7.4s, v3.s[1]
    2234: 4fa410f9     	fmla	v25.4s, v7.4s, v4.s[1]
    2238: 3dc01e27     	ldr	q7, [x17, #0x70]
    223c: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
    2240: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
    2244: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
    2248: 4fa310d6     	fmla	v22.4s, v6.4s, v3.s[1]
    224c: 4fa410da     	fmla	v26.4s, v6.4s, v4.s[1]
    2250: 3dc02226     	ldr	q6, [x17, #0x80]
    2254: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
    2258: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
    225c: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
    2260: 4fa310f7     	fmla	v23.4s, v7.4s, v3.s[1]
    2264: 4fa410fb     	fmla	v27.4s, v7.4s, v4.s[1]
    2268: 3dc02627     	ldr	q7, [x17, #0x90]
    226c: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
    2270: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
    2274: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
    2278: 4f8318d4     	fmla	v20.4s, v6.4s, v3.s[2]
    227c: 4f8418d8     	fmla	v24.4s, v6.4s, v4.s[2]
    2280: 3dc02a26     	ldr	q6, [x17, #0xa0]
    2284: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
    2288: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
    228c: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
    2290: 4f8318f5     	fmla	v21.4s, v7.4s, v3.s[2]
    2294: 4f8418f9     	fmla	v25.4s, v7.4s, v4.s[2]
    2298: 3dc02e27     	ldr	q7, [x17, #0xb0]
    229c: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
    22a0: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
    22a4: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
    22a8: 4f8318d6     	fmla	v22.4s, v6.4s, v3.s[2]
    22ac: 4f8418da     	fmla	v26.4s, v6.4s, v4.s[2]
    22b0: 3dc03226     	ldr	q6, [x17, #0xc0]
    22b4: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
    22b8: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
    22bc: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
    22c0: 4f8318f7     	fmla	v23.4s, v7.4s, v3.s[2]
    22c4: 4f8418fb     	fmla	v27.4s, v7.4s, v4.s[2]
    22c8: 3dc03627     	ldr	q7, [x17, #0xd0]
    22cc: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
    22d0: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
    22d4: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
    22d8: 4fa318d4     	fmla	v20.4s, v6.4s, v3.s[3]
    22dc: 4fa418d8     	fmla	v24.4s, v6.4s, v4.s[3]
    22e0: 3dc03a26     	ldr	q6, [x17, #0xe0]
    22e4: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
    22e8: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
    22ec: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
    22f0: 4fa318f5     	fmla	v21.4s, v7.4s, v3.s[3]
    22f4: 4fa418f9     	fmla	v25.4s, v7.4s, v4.s[3]
    22f8: 3dc03e27     	ldr	q7, [x17, #0xf0]
    22fc: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
    2300: 91040231     	add	x17, x17, #0x100
    2304: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
    2308: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
    230c: 4fa318d6     	fmla	v22.4s, v6.4s, v3.s[3]
    2310: 4fa418da     	fmla	v26.4s, v6.4s, v4.s[3]
    2314: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
    2318: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
    231c: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]
    2320: 4fa318f7     	fmla	v23.4s, v7.4s, v3.s[3]
    2324: 4fa418fb     	fmla	v27.4s, v7.4s, v4.s[3]

0000000000002328 <label_152>:
    2328: b400042e     	cbz	x14, 0x23ac <label_154>

000000000000232c <label_153>:
    232c: bc4045a0     	ldr	s0, [x13], #0x4
    2330: d10005ce     	sub	x14, x14, #0x1
    2334: bc404581     	ldr	s1, [x12], #0x4
    2338: bc404562     	ldr	s2, [x11], #0x4
    233c: bc404543     	ldr	s3, [x10], #0x4
    2340: bc404524     	ldr	s4, [x9], #0x4
    2344: 3dc00226     	ldr	q6, [x17]
    2348: 3dc00627     	ldr	q7, [x17, #0x10]
    234c: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    2350: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    2354: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    2358: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    235c: 4f8410d8     	fmla	v24.4s, v6.4s, v4.s[0]
    2360: 3dc00a26     	ldr	q6, [x17, #0x20]
    2364: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    2368: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    236c: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    2370: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    2374: 4f8410f9     	fmla	v25.4s, v7.4s, v4.s[0]
    2378: 3dc00e27     	ldr	q7, [x17, #0x30]
    237c: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    2380: 91010231     	add	x17, x17, #0x40
    2384: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    2388: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    238c: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    2390: 4f8410da     	fmla	v26.4s, v6.4s, v4.s[0]
    2394: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    2398: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    239c: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    23a0: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    23a4: 4f8410fb     	fmla	v27.4s, v7.4s, v4.s[0]
    23a8: b5fffc2e     	cbnz	x14, 0x232c <label_153>

00000000000023ac <label_154>:
    23ac: b9400854     	ldr	w20, [x2, #0x8]
    23b0: 910005ef     	add	x15, x15, #0x1
    23b4: eb1401ff     	cmp	x15, x20
    23b8: 54ffd641     	b.ne	0x1e80 <label_147>
    23bc: f9401454     	ldr	x20, [x2, #0x28]
    23c0: f9800210     	prfm	pstl1keep, [x16]
    23c4: 8b140a1a     	add	x26, x16, x20, lsl #2
    23c8: 8b140b59     	add	x25, x26, x20, lsl #2
    23cc: f9800350     	prfm	pstl1keep, [x26]
    23d0: 8b140b38     	add	x24, x25, x20, lsl #2
    23d4: f9800330     	prfm	pstl1keep, [x25]
    23d8: 8b140b17     	add	x23, x24, x20, lsl #2
    23dc: f9800310     	prfm	pstl1keep, [x24]
    23e0: f98002f0     	prfm	pstl1keep, [x23]
    23e4: 360805a3     	tbz	w3, #0x1, 0x2498 <label_155>
    23e8: 91000055     	add	x21, x2, #0x0
    23ec: 91001054     	add	x20, x2, #0x4
    23f0: 4d40cabd     	ld1r	{ v29.4s }, [x21]
    23f4: 4d40ca9c     	ld1r	{ v28.4s }, [x20]
    23f8: 4ebdf508     	fmin	v8.4s, v8.4s, v29.4s
    23fc: 4ebdf529     	fmin	v9.4s, v9.4s, v29.4s
    2400: 4ebdf54a     	fmin	v10.4s, v10.4s, v29.4s
    2404: 4ebdf56b     	fmin	v11.4s, v11.4s, v29.4s
    2408: 4ebdf58c     	fmin	v12.4s, v12.4s, v29.4s
    240c: 4ebdf5ad     	fmin	v13.4s, v13.4s, v29.4s
    2410: 4ebdf5ce     	fmin	v14.4s, v14.4s, v29.4s
    2414: 4ebdf5ef     	fmin	v15.4s, v15.4s, v29.4s
    2418: 4ebdf610     	fmin	v16.4s, v16.4s, v29.4s
    241c: 4ebdf631     	fmin	v17.4s, v17.4s, v29.4s
    2420: 4ebdf652     	fmin	v18.4s, v18.4s, v29.4s
    2424: 4ebdf673     	fmin	v19.4s, v19.4s, v29.4s
    2428: 4ebdf694     	fmin	v20.4s, v20.4s, v29.4s
    242c: 4ebdf6b5     	fmin	v21.4s, v21.4s, v29.4s
    2430: 4ebdf6d6     	fmin	v22.4s, v22.4s, v29.4s
    2434: 4ebdf6f7     	fmin	v23.4s, v23.4s, v29.4s
    2438: 4ebdf718     	fmin	v24.4s, v24.4s, v29.4s
    243c: 4ebdf739     	fmin	v25.4s, v25.4s, v29.4s
    2440: 4ebdf75a     	fmin	v26.4s, v26.4s, v29.4s
    2444: 4ebdf77b     	fmin	v27.4s, v27.4s, v29.4s
    2448: 4e3cf508     	fmax	v8.4s, v8.4s, v28.4s
    244c: 4e3cf529     	fmax	v9.4s, v9.4s, v28.4s
    2450: 4e3cf54a     	fmax	v10.4s, v10.4s, v28.4s
    2454: 4e3cf56b     	fmax	v11.4s, v11.4s, v28.4s
    2458: 4e3cf58c     	fmax	v12.4s, v12.4s, v28.4s
    245c: 4e3cf5ad     	fmax	v13.4s, v13.4s, v28.4s
    2460: 4e3cf5ce     	fmax	v14.4s, v14.4s, v28.4s
    2464: 4e3cf5ef     	fmax	v15.4s, v15.4s, v28.4s
    2468: 4e3cf610     	fmax	v16.4s, v16.4s, v28.4s
    246c: 4e3cf631     	fmax	v17.4s, v17.4s, v28.4s
    2470: 4e3cf652     	fmax	v18.4s, v18.4s, v28.4s
    2474: 4e3cf673     	fmax	v19.4s, v19.4s, v28.4s
    2478: 4e3cf694     	fmax	v20.4s, v20.4s, v28.4s
    247c: 4e3cf6b5     	fmax	v21.4s, v21.4s, v28.4s
    2480: 4e3cf6d6     	fmax	v22.4s, v22.4s, v28.4s
    2484: 4e3cf6f7     	fmax	v23.4s, v23.4s, v28.4s
    2488: 4e3cf718     	fmax	v24.4s, v24.4s, v28.4s
    248c: 4e3cf739     	fmax	v25.4s, v25.4s, v28.4s
    2490: 4e3cf75a     	fmax	v26.4s, v26.4s, v28.4s
    2494: 4e3cf77b     	fmax	v27.4s, v27.4s, v28.4s

0000000000002498 <label_155>:
    2498: f100411f     	cmp	x8, #0x10
    249c: 54000cea     	b.ge	0x2638 <label_164>
    24a0: 36180728     	tbz	w8, #0x3, 0x2584 <label_159>
    24a4: 4c9f7a08     	st1	{ v8.4s }, [x16], #16
    24a8: 4c9f7a09     	st1	{ v9.4s }, [x16], #16
    24ac: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
    24b0: 4c9f7b4d     	st1	{ v13.4s }, [x26], #16
    24b4: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
    24b8: 4c9f7b31     	st1	{ v17.4s }, [x25], #16
    24bc: 4c9f7b14     	st1	{ v20.4s }, [x24], #16
    24c0: 4c9f7b15     	st1	{ v21.4s }, [x24], #16
    24c4: 4c9f7af8     	st1	{ v24.4s }, [x23], #16
    24c8: 4c9f7af9     	st1	{ v25.4s }, [x23], #16
    24cc: 36100348     	tbz	w8, #0x2, 0x2534 <label_157>
    24d0: 4c9f7a0a     	st1	{ v10.4s }, [x16], #16
    24d4: 4c9f7b4e     	st1	{ v14.4s }, [x26], #16
    24d8: 4c9f7b32     	st1	{ v18.4s }, [x25], #16
    24dc: 4c9f7b16     	st1	{ v22.4s }, [x24], #16
    24e0: 4c9f7afa     	st1	{ v26.4s }, [x23], #16
    24e4: 360801a8     	tbz	w8, #0x1, 0x2518 <label_156>
    24e8: fc00860b     	str	d11, [x16], #0x8
    24ec: fc00874f     	str	d15, [x26], #0x8
    24f0: fc008733     	str	d19, [x25], #0x8
    24f4: fc008717     	str	d23, [x24], #0x8
    24f8: fc0086fb     	str	d27, [x23], #0x8
    24fc: 360009c8     	tbz	w8, #0x0, 0x2634 <label_163>
    2500: 4d00820b     	st1	{ v11.s }[2], [x16]
    2504: 4d00834f     	st1	{ v15.s }[2], [x26]
    2508: 4d008333     	st1	{ v19.s }[2], [x25]
    250c: 4d008317     	st1	{ v23.s }[2], [x24]
    2510: 4d0082fb     	st1	{ v27.s }[2], [x23]
    2514: 14000048     	b	0x2634 <label_163>

0000000000002518 <label_156>:
    2518: 360008e8     	tbz	w8, #0x0, 0x2634 <label_163>
    251c: bd00020b     	str	s11, [x16]
    2520: bd00034f     	str	s15, [x26]
    2524: bd000333     	str	s19, [x25]
    2528: bd000317     	str	s23, [x24]
    252c: bd0002fb     	str	s27, [x23]
    2530: 14000041     	b	0x2634 <label_163>

0000000000002534 <label_157>:
    2534: 360801a8     	tbz	w8, #0x1, 0x2568 <label_158>
    2538: fc00860a     	str	d10, [x16], #0x8
    253c: fc00874e     	str	d14, [x26], #0x8
    2540: fc008732     	str	d18, [x25], #0x8
    2544: fc008716     	str	d22, [x24], #0x8
    2548: fc0086fa     	str	d26, [x23], #0x8
    254c: 36000748     	tbz	w8, #0x0, 0x2634 <label_163>
    2550: 4d00820a     	st1	{ v10.s }[2], [x16]
    2554: 4d00834e     	st1	{ v14.s }[2], [x26]
    2558: 4d008332     	st1	{ v18.s }[2], [x25]
    255c: 4d008316     	st1	{ v22.s }[2], [x24]
    2560: 4d0082fa     	st1	{ v26.s }[2], [x23]
    2564: 14000034     	b	0x2634 <label_163>

0000000000002568 <label_158>:
    2568: 36000668     	tbz	w8, #0x0, 0x2634 <label_163>
    256c: bd00020a     	str	s10, [x16]
    2570: bd00034e     	str	s14, [x26]
    2574: bd000332     	str	s18, [x25]
    2578: bd000316     	str	s22, [x24]
    257c: bd0002fa     	str	s26, [x23]
    2580: 1400002d     	b	0x2634 <label_163>

0000000000002584 <label_159>:
    2584: 36100348     	tbz	w8, #0x2, 0x25ec <label_161>
    2588: 4c9f7a08     	st1	{ v8.4s }, [x16], #16
    258c: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
    2590: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
    2594: 4c9f7b14     	st1	{ v20.4s }, [x24], #16
    2598: 4c9f7af8     	st1	{ v24.4s }, [x23], #16
    259c: 360801a8     	tbz	w8, #0x1, 0x25d0 <label_160>
    25a0: fc008609     	str	d9, [x16], #0x8
    25a4: fc00874d     	str	d13, [x26], #0x8
    25a8: fc008731     	str	d17, [x25], #0x8
    25ac: fc008715     	str	d21, [x24], #0x8
    25b0: fc0086f9     	str	d25, [x23], #0x8
    25b4: 36000408     	tbz	w8, #0x0, 0x2634 <label_163>
    25b8: 4d008209     	st1	{ v9.s }[2], [x16]
    25bc: 4d00834d     	st1	{ v13.s }[2], [x26]
    25c0: 4d008331     	st1	{ v17.s }[2], [x25]
    25c4: 4d008315     	st1	{ v21.s }[2], [x24]
    25c8: 4d0082f9     	st1	{ v25.s }[2], [x23]
    25cc: 1400001a     	b	0x2634 <label_163>

00000000000025d0 <label_160>:
    25d0: 36000328     	tbz	w8, #0x0, 0x2634 <label_163>
    25d4: bd000209     	str	s9, [x16]
    25d8: bd00034d     	str	s13, [x26]
    25dc: bd000331     	str	s17, [x25]
    25e0: bd000315     	str	s21, [x24]
    25e4: bd0002f9     	str	s25, [x23]
    25e8: 14000013     	b	0x2634 <label_163>

00000000000025ec <label_161>:
    25ec: 360801a8     	tbz	w8, #0x1, 0x2620 <label_162>
    25f0: fc008608     	str	d8, [x16], #0x8
    25f4: fc00874c     	str	d12, [x26], #0x8
    25f8: fc008730     	str	d16, [x25], #0x8
    25fc: fc008714     	str	d20, [x24], #0x8
    2600: fc0086f8     	str	d24, [x23], #0x8
    2604: 36000188     	tbz	w8, #0x0, 0x2634 <label_163>
    2608: 4d008208     	st1	{ v8.s }[2], [x16]
    260c: 4d00834c     	st1	{ v12.s }[2], [x26]
    2610: 4d008330     	st1	{ v16.s }[2], [x25]
    2614: 4d008314     	st1	{ v20.s }[2], [x24]
    2618: 4d0082f8     	st1	{ v24.s }[2], [x23]
    261c: 14000006     	b	0x2634 <label_163>

0000000000002620 <label_162>:
    2620: bd000208     	str	s8, [x16]
    2624: bd00034c     	str	s12, [x26]
    2628: bd000330     	str	s16, [x25]
    262c: bd000314     	str	s20, [x24]
    2630: bd0002f8     	str	s24, [x23]

0000000000002634 <label_163>:
    2634: 14000016     	b	0x268c <label_165>

0000000000002638 <label_164>:
    2638: 3d800208     	str	q8, [x16]
    263c: 3d800609     	str	q9, [x16, #0x10]
    2640: 3d800a0a     	str	q10, [x16, #0x20]
    2644: 3d800e0b     	str	q11, [x16, #0x30]
    2648: 91010210     	add	x16, x16, #0x40
    264c: 3d80034c     	str	q12, [x26]
    2650: 3d80074d     	str	q13, [x26, #0x10]
    2654: 3d800b4e     	str	q14, [x26, #0x20]
    2658: 3d800f4f     	str	q15, [x26, #0x30]
    265c: 3d800330     	str	q16, [x25]
    2660: 3d800731     	str	q17, [x25, #0x10]
    2664: 3d800b32     	str	q18, [x25, #0x20]
    2668: 3d800f33     	str	q19, [x25, #0x30]
    266c: 3d800314     	str	q20, [x24]
    2670: 3d800715     	str	q21, [x24, #0x10]
    2674: 3d800b16     	str	q22, [x24, #0x20]
    2678: 3d800f17     	str	q23, [x24, #0x30]
    267c: 3d8002f8     	str	q24, [x23]
    2680: 3d8006f9     	str	q25, [x23, #0x10]
    2684: 3d800afa     	str	q26, [x23, #0x20]
    2688: 3d800efb     	str	q27, [x23, #0x30]

000000000000268c <label_165>:
    268c: f1004108     	subs	x8, x8, #0x10
    2690: 54ffa88c     	b.gt	0x1ba0 <label_134>
    2694: 1400033a     	b	0x337c <label_200>

0000000000002698 <label_166>:
    2698: f9401455     	ldr	x21, [x2, #0x28]
    269c: d2800314     	mov	x20, #0x18              // =24
    26a0: f9402050     	ldr	x16, [x2, #0x40]
    26a4: f9400c48     	ldr	x8, [x2, #0x18]
    26a8: f9401051     	ldr	x17, [x2, #0x20]
    26ac: 9b1442b4     	madd	x20, x21, x20, x16
    26b0: f9002054     	str	x20, [x2, #0x40]

00000000000026b4 <label_167>:
    26b4: b4000371     	cbz	x17, 0x2720 <label_168>
    26b8: 3dc00228     	ldr	q8, [x17]
    26bc: 3dc00629     	ldr	q9, [x17, #0x10]
    26c0: 3dc00a2a     	ldr	q10, [x17, #0x20]
    26c4: 3dc00e2b     	ldr	q11, [x17, #0x30]
    26c8: 4ea81d0c     	mov	v12.16b, v8.16b
    26cc: 4ea91d2d     	mov	v13.16b, v9.16b
    26d0: 91010231     	add	x17, x17, #0x40
    26d4: 4eaa1d4e     	mov	v14.16b, v10.16b
    26d8: 4eab1d6f     	mov	v15.16b, v11.16b
    26dc: 4ea81d10     	mov	v16.16b, v8.16b
    26e0: 4ea91d31     	mov	v17.16b, v9.16b
    26e4: 4eaa1d52     	mov	v18.16b, v10.16b
    26e8: 4eab1d73     	mov	v19.16b, v11.16b
    26ec: 4ea81d14     	mov	v20.16b, v8.16b
    26f0: 4ea91d35     	mov	v21.16b, v9.16b
    26f4: 4eaa1d56     	mov	v22.16b, v10.16b
    26f8: 4eab1d77     	mov	v23.16b, v11.16b
    26fc: 4ea81d18     	mov	v24.16b, v8.16b
    2700: 4ea91d39     	mov	v25.16b, v9.16b
    2704: 4eaa1d5a     	mov	v26.16b, v10.16b
    2708: 4eab1d7b     	mov	v27.16b, v11.16b
    270c: 4ea81d1c     	mov	v28.16b, v8.16b
    2710: 4ea91d3d     	mov	v29.16b, v9.16b
    2714: 4eaa1d5e     	mov	v30.16b, v10.16b
    2718: 4eab1d7f     	mov	v31.16b, v11.16b
    271c: 140000ba     	b	0x2a04 <label_179>

0000000000002720 <label_168>:
    2720: 36001423     	tbz	w3, #0x0, 0x29a4 <label_178>
    2724: f9401454     	ldr	x20, [x2, #0x28]
    2728: f100411f     	cmp	x8, #0x10
    272c: 8b140a1a     	add	x26, x16, x20, lsl #2
    2730: 8b140b59     	add	x25, x26, x20, lsl #2
    2734: 8b140b38     	add	x24, x25, x20, lsl #2
    2738: 8b140b17     	add	x23, x24, x20, lsl #2
    273c: 8b140af6     	add	x22, x23, x20, lsl #2
    2740: 5400100a     	b.ge	0x2940 <label_177>
    2744: 361808c8     	tbz	w8, #0x3, 0x285c <label_172>
    2748: 4cdf7a08     	ld1	{ v8.4s }, [x16], #16
    274c: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
    2750: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
    2754: 4cdf7b14     	ld1	{ v20.4s }, [x24], #16
    2758: 4cdf7af8     	ld1	{ v24.4s }, [x23], #16
    275c: 4cdf7adc     	ld1	{ v28.4s }, [x22], #16
    2760: 4cdf7a09     	ld1	{ v9.4s }, [x16], #16
    2764: 4cdf7b4d     	ld1	{ v13.4s }, [x26], #16
    2768: 4cdf7b31     	ld1	{ v17.4s }, [x25], #16
    276c: 4cdf7b15     	ld1	{ v21.4s }, [x24], #16
    2770: 4cdf7af9     	ld1	{ v25.4s }, [x23], #16
    2774: 4cdf7add     	ld1	{ v29.4s }, [x22], #16
    2778: 36100408     	tbz	w8, #0x2, 0x27f8 <label_170>
    277c: 4cdf7a0a     	ld1	{ v10.4s }, [x16], #16
    2780: 4cdf7b4e     	ld1	{ v14.4s }, [x26], #16
    2784: 4cdf7b32     	ld1	{ v18.4s }, [x25], #16
    2788: 4cdf7b16     	ld1	{ v22.4s }, [x24], #16
    278c: 4cdf7afa     	ld1	{ v26.4s }, [x23], #16
    2790: 4cdf7ade     	ld1	{ v30.4s }, [x22], #16
    2794: 36080208     	tbz	w8, #0x1, 0x27d4 <label_169>
    2798: fc40860b     	ldr	d11, [x16], #0x8
    279c: d2800714     	mov	x20, #0x38              // =56
    27a0: fc40874f     	ldr	d15, [x26], #0x8
    27a4: fc408733     	ldr	d19, [x25], #0x8
    27a8: fc408717     	ldr	d23, [x24], #0x8
    27ac: fc4086fb     	ldr	d27, [x23], #0x8
    27b0: fc4086df     	ldr	d31, [x22], #0x8
    27b4: 36000c28     	tbz	w8, #0x0, 0x2938 <label_176>
    27b8: 4d40820b     	ld1	{ v11.s }[2], [x16]
    27bc: 4d40834f     	ld1	{ v15.s }[2], [x26]
    27c0: 4d408333     	ld1	{ v19.s }[2], [x25]
    27c4: 4d408317     	ld1	{ v23.s }[2], [x24]
    27c8: 4d4082fb     	ld1	{ v27.s }[2], [x23]
    27cc: 4d4082df     	ld1	{ v31.s }[2], [x22]
    27d0: 1400005a     	b	0x2938 <label_176>

00000000000027d4 <label_169>:
    27d4: d2800614     	mov	x20, #0x30              // =48
    27d8: 36000b08     	tbz	w8, #0x0, 0x2938 <label_176>
    27dc: bd40020b     	ldr	s11, [x16]
    27e0: bd40034f     	ldr	s15, [x26]
    27e4: bd400333     	ldr	s19, [x25]
    27e8: bd400317     	ldr	s23, [x24]
    27ec: bd4002fb     	ldr	s27, [x23]
    27f0: bd4002df     	ldr	s31, [x22]
    27f4: 14000051     	b	0x2938 <label_176>

00000000000027f8 <label_170>:
    27f8: 36080208     	tbz	w8, #0x1, 0x2838 <label_171>
    27fc: fc40860a     	ldr	d10, [x16], #0x8
    2800: d2800514     	mov	x20, #0x28              // =40
    2804: fc40874e     	ldr	d14, [x26], #0x8
    2808: fc408732     	ldr	d18, [x25], #0x8
    280c: fc408716     	ldr	d22, [x24], #0x8
    2810: fc4086fa     	ldr	d26, [x23], #0x8
    2814: fc4086de     	ldr	d30, [x22], #0x8
    2818: 36000908     	tbz	w8, #0x0, 0x2938 <label_176>
    281c: 4d40820a     	ld1	{ v10.s }[2], [x16]
    2820: 4d40834e     	ld1	{ v14.s }[2], [x26]
    2824: 4d408332     	ld1	{ v18.s }[2], [x25]
    2828: 4d408316     	ld1	{ v22.s }[2], [x24]
    282c: 4d4082fa     	ld1	{ v26.s }[2], [x23]
    2830: 4d4082de     	ld1	{ v30.s }[2], [x22]
    2834: 14000041     	b	0x2938 <label_176>

0000000000002838 <label_171>:
    2838: d2800414     	mov	x20, #0x20              // =32
    283c: 360007e8     	tbz	w8, #0x0, 0x2938 <label_176>
    2840: bd40020a     	ldr	s10, [x16]
    2844: bd40034e     	ldr	s14, [x26]
    2848: bd400332     	ldr	s18, [x25]
    284c: bd400316     	ldr	s22, [x24]
    2850: bd4002fa     	ldr	s26, [x23]
    2854: bd4002de     	ldr	s30, [x22]
    2858: 14000038     	b	0x2938 <label_176>

000000000000285c <label_172>:
    285c: 36100408     	tbz	w8, #0x2, 0x28dc <label_174>
    2860: 4cdf7a08     	ld1	{ v8.4s }, [x16], #16
    2864: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
    2868: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
    286c: 4cdf7b14     	ld1	{ v20.4s }, [x24], #16
    2870: 4cdf7af8     	ld1	{ v24.4s }, [x23], #16
    2874: 4cdf7adc     	ld1	{ v28.4s }, [x22], #16
    2878: 36080208     	tbz	w8, #0x1, 0x28b8 <label_173>
    287c: fc408609     	ldr	d9, [x16], #0x8
    2880: d2800314     	mov	x20, #0x18              // =24
    2884: fc40874d     	ldr	d13, [x26], #0x8
    2888: fc408731     	ldr	d17, [x25], #0x8
    288c: fc408715     	ldr	d21, [x24], #0x8
    2890: fc4086f9     	ldr	d25, [x23], #0x8
    2894: fc4086dd     	ldr	d29, [x22], #0x8
    2898: 36000508     	tbz	w8, #0x0, 0x2938 <label_176>
    289c: 4d408209     	ld1	{ v9.s }[2], [x16]
    28a0: 4d40834d     	ld1	{ v13.s }[2], [x26]
    28a4: 4d408331     	ld1	{ v17.s }[2], [x25]
    28a8: 4d408315     	ld1	{ v21.s }[2], [x24]
    28ac: 4d4082f9     	ld1	{ v25.s }[2], [x23]
    28b0: 4d4082dd     	ld1	{ v29.s }[2], [x22]
    28b4: 14000021     	b	0x2938 <label_176>

00000000000028b8 <label_173>:
    28b8: d2800214     	mov	x20, #0x10              // =16
    28bc: 360003e8     	tbz	w8, #0x0, 0x2938 <label_176>
    28c0: bd400209     	ldr	s9, [x16]
    28c4: bd40034d     	ldr	s13, [x26]
    28c8: bd400331     	ldr	s17, [x25]
    28cc: bd400315     	ldr	s21, [x24]
    28d0: bd4002f9     	ldr	s25, [x23]
    28d4: bd4002dd     	ldr	s29, [x22]
    28d8: 14000018     	b	0x2938 <label_176>

00000000000028dc <label_174>:
    28dc: 36080208     	tbz	w8, #0x1, 0x291c <label_175>
    28e0: fc408608     	ldr	d8, [x16], #0x8
    28e4: d2800114     	mov	x20, #0x8               // =8
    28e8: fc40874c     	ldr	d12, [x26], #0x8
    28ec: fc408730     	ldr	d16, [x25], #0x8
    28f0: fc408714     	ldr	d20, [x24], #0x8
    28f4: fc4086f8     	ldr	d24, [x23], #0x8
    28f8: fc4086dc     	ldr	d28, [x22], #0x8
    28fc: 360001e8     	tbz	w8, #0x0, 0x2938 <label_176>
    2900: 4d408208     	ld1	{ v8.s }[2], [x16]
    2904: 4d40834c     	ld1	{ v12.s }[2], [x26]
    2908: 4d408330     	ld1	{ v16.s }[2], [x25]
    290c: 4d408314     	ld1	{ v20.s }[2], [x24]
    2910: 4d4082f8     	ld1	{ v24.s }[2], [x23]
    2914: 4d4082dc     	ld1	{ v28.s }[2], [x22]
    2918: 14000008     	b	0x2938 <label_176>

000000000000291c <label_175>:
    291c: bd400208     	ldr	s8, [x16]
    2920: d2800014     	mov	x20, #0x0               // =0
    2924: bd40034c     	ldr	s12, [x26]
    2928: bd400330     	ldr	s16, [x25]
    292c: bd400314     	ldr	s20, [x24]
    2930: bd4002f8     	ldr	s24, [x23]
    2934: bd4002dc     	ldr	s28, [x22]

0000000000002938 <label_176>:
    2938: cb140210     	sub	x16, x16, x20
    293c: 14000032     	b	0x2a04 <label_179>

0000000000002940 <label_177>:
    2940: 3dc00208     	ldr	q8, [x16]
    2944: 3dc00609     	ldr	q9, [x16, #0x10]
    2948: 3dc00a0a     	ldr	q10, [x16, #0x20]
    294c: 3dc00e0b     	ldr	q11, [x16, #0x30]
    2950: 3dc0034c     	ldr	q12, [x26]
    2954: 3dc0074d     	ldr	q13, [x26, #0x10]
    2958: 3dc00b4e     	ldr	q14, [x26, #0x20]
    295c: 3dc00f4f     	ldr	q15, [x26, #0x30]
    2960: 3dc00330     	ldr	q16, [x25]
    2964: 3dc00731     	ldr	q17, [x25, #0x10]
    2968: 3dc00b32     	ldr	q18, [x25, #0x20]
    296c: 3dc00f33     	ldr	q19, [x25, #0x30]
    2970: 3dc00314     	ldr	q20, [x24]
    2974: 3dc00715     	ldr	q21, [x24, #0x10]
    2978: 3dc00b16     	ldr	q22, [x24, #0x20]
    297c: 3dc00f17     	ldr	q23, [x24, #0x30]
    2980: 3dc002f8     	ldr	q24, [x23]
    2984: 3dc006f9     	ldr	q25, [x23, #0x10]
    2988: 3dc00afa     	ldr	q26, [x23, #0x20]
    298c: 3dc00efb     	ldr	q27, [x23, #0x30]
    2990: 3dc002dc     	ldr	q28, [x22]
    2994: 3dc006dd     	ldr	q29, [x22, #0x10]
    2998: 3dc00ade     	ldr	q30, [x22, #0x20]
    299c: 3dc00edf     	ldr	q31, [x22, #0x30]
    29a0: 14000019     	b	0x2a04 <label_179>

00000000000029a4 <label_178>:
    29a4: 4f00e408     	movi	v8.16b, #0x0
    29a8: 4f00e409     	movi	v9.16b, #0x0
    29ac: 4f00e40a     	movi	v10.16b, #0x0
    29b0: 4f00e40b     	movi	v11.16b, #0x0
    29b4: 4f00e40c     	movi	v12.16b, #0x0
    29b8: 4f00e40d     	movi	v13.16b, #0x0
    29bc: 4f00e40e     	movi	v14.16b, #0x0
    29c0: 4f00e40f     	movi	v15.16b, #0x0
    29c4: 4f00e410     	movi	v16.16b, #0x0
    29c8: 4f00e411     	movi	v17.16b, #0x0
    29cc: 4f00e412     	movi	v18.16b, #0x0
    29d0: 4f00e413     	movi	v19.16b, #0x0
    29d4: 4f00e414     	movi	v20.16b, #0x0
    29d8: 4f00e415     	movi	v21.16b, #0x0
    29dc: 4f00e416     	movi	v22.16b, #0x0
    29e0: 4f00e417     	movi	v23.16b, #0x0
    29e4: 4f00e418     	movi	v24.16b, #0x0
    29e8: 4f00e419     	movi	v25.16b, #0x0
    29ec: 4f00e41a     	movi	v26.16b, #0x0
    29f0: 4f00e41b     	movi	v27.16b, #0x0
    29f4: 4f00e41c     	movi	v28.16b, #0x0
    29f8: 4f00e41d     	movi	v29.16b, #0x0
    29fc: 4f00e41e     	movi	v30.16b, #0x0
    2a00: 4f00e41f     	movi	v31.16b, #0x0

0000000000002a04 <label_179>:
    2a04: d280000f     	mov	x15, #0x0               // =0

0000000000002a08 <label_180>:
    2a08: f9400854     	ldr	x20, [x2, #0x10]
    2a0c: f9401c55     	ldr	x21, [x2, #0x38]
    2a10: b86f7a8e     	ldr	w14, [x20, x15, lsl #2]
    2a14: 36180243     	tbz	w3, #0x3, 0x2a5c <label_181>
    2a18: f86f7814     	ldr	x20, [x0, x15, lsl #3]
    2a1c: 8b150e94     	add	x20, x20, x21, lsl #3
    2a20: f940028d     	ldr	x13, [x20]
    2a24: f940068c     	ldr	x12, [x20, #0x8]
    2a28: f9400a8b     	ldr	x11, [x20, #0x10]
    2a2c: f9400e8a     	ldr	x10, [x20, #0x18]
    2a30: f9401289     	ldr	x9, [x20, #0x20]
    2a34: f940169c     	ldr	x28, [x20, #0x28]
    2a38: b50001ef     	cbnz	x15, 0x2a74 <label_182>
    2a3c: f9401854     	ldr	x20, [x2, #0x30]
    2a40: 8b1409ad     	add	x13, x13, x20, lsl #2
    2a44: 8b14098c     	add	x12, x12, x20, lsl #2
    2a48: 8b14096b     	add	x11, x11, x20, lsl #2
    2a4c: 8b14094a     	add	x10, x10, x20, lsl #2
    2a50: 8b140929     	add	x9, x9, x20, lsl #2
    2a54: 8b140b9c     	add	x28, x28, x20, lsl #2
    2a58: 14000007     	b	0x2a74 <label_182>

0000000000002a5c <label_181>:
    2a5c: aa0003ed     	mov	x13, x0
    2a60: 8b1509ac     	add	x12, x13, x21, lsl #2
    2a64: 8b15098b     	add	x11, x12, x21, lsl #2
    2a68: 8b15096a     	add	x10, x11, x21, lsl #2
    2a6c: 8b150949     	add	x9, x10, x21, lsl #2
    2a70: 8b15093c     	add	x28, x9, x21, lsl #2

0000000000002a74 <label_182>:
    2a74: f10011df     	cmp	x14, #0x4
    2a78: 5400272b     	b.lt	0x2f5c <label_185>
    2a7c: 3dc001a0     	ldr	q0, [x13]
    2a80: f10021df     	cmp	x14, #0x8
    2a84: 3dc00181     	ldr	q1, [x12]
    2a88: 3dc00162     	ldr	q2, [x11]
    2a8c: 3dc00143     	ldr	q3, [x10]
    2a90: 3dc00124     	ldr	q4, [x9]
    2a94: 3dc00385     	ldr	q5, [x28]
    2a98: 3dc00226     	ldr	q6, [x17]
    2a9c: 3dc00627     	ldr	q7, [x17, #0x10]
    2aa0: 5400166b     	b.lt	0x2d6c <label_184>

0000000000002aa4 <label_183>:
    2aa4: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    2aa8: f9401635     	ldr	x21, [x17, #0x28]
    2aac: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    2ab0: f9401e34     	ldr	x20, [x17, #0x38]
    2ab4: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    2ab8: 910041ad     	add	x13, x13, #0x10
    2abc: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    2ac0: 9100418c     	add	x12, x12, #0x10
    2ac4: 4f8410d8     	fmla	v24.4s, v6.4s, v4.s[0]
    2ac8: 9100416b     	add	x11, x11, #0x10
    2acc: 4f8510dc     	fmla	v28.4s, v6.4s, v5.s[0]
    2ad0: fd401226     	ldr	d6, [x17, #0x20]
    2ad4: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    2ad8: 9100414a     	add	x10, x10, #0x10
    2adc: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    2ae0: 91004129     	add	x9, x9, #0x10
    2ae4: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    2ae8: 4e181ea6     	mov	v6.d[1], x21
    2aec: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    2af0: f9402635     	ldr	x21, [x17, #0x48]
    2af4: 4f8410f9     	fmla	v25.4s, v7.4s, v4.s[0]
    2af8: 9100439c     	add	x28, x28, #0x10
    2afc: 4f8510fd     	fmla	v29.4s, v7.4s, v5.s[0]
    2b00: fd401a27     	ldr	d7, [x17, #0x30]
    2b04: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    2b08: f94005bb     	ldr	x27, [x13, #0x8]
    2b0c: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    2b10: f940059a     	ldr	x26, [x12, #0x8]
    2b14: 4e181e87     	mov	v7.d[1], x20
    2b18: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    2b1c: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    2b20: f9402e34     	ldr	x20, [x17, #0x58]
    2b24: 4f8410da     	fmla	v26.4s, v6.4s, v4.s[0]
    2b28: f9400579     	ldr	x25, [x11, #0x8]
    2b2c: 4f8510de     	fmla	v30.4s, v6.4s, v5.s[0]
    2b30: fd402226     	ldr	d6, [x17, #0x40]
    2b34: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    2b38: f9400558     	ldr	x24, [x10, #0x8]
    2b3c: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    2b40: f9400537     	ldr	x23, [x9, #0x8]
    2b44: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    2b48: 4e181ea6     	mov	v6.d[1], x21
    2b4c: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    2b50: f9403635     	ldr	x21, [x17, #0x68]
    2b54: 4f8410fb     	fmla	v27.4s, v7.4s, v4.s[0]
    2b58: f9400796     	ldr	x22, [x28, #0x8]
    2b5c: 4f8510ff     	fmla	v31.4s, v7.4s, v5.s[0]
    2b60: fd402a27     	ldr	d7, [x17, #0x50]
    2b64: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
    2b68: d10011ce     	sub	x14, x14, #0x4
    2b6c: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
    2b70: f10021df     	cmp	x14, #0x8
    2b74: 4e181e87     	mov	v7.d[1], x20
    2b78: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
    2b7c: 4fa310d4     	fmla	v20.4s, v6.4s, v3.s[1]
    2b80: f9403e34     	ldr	x20, [x17, #0x78]
    2b84: 4fa410d8     	fmla	v24.4s, v6.4s, v4.s[1]
    2b88: f98041a0     	prfm	pldl1keep, [x13, #0x80]
    2b8c: 4fa510dc     	fmla	v28.4s, v6.4s, v5.s[1]
    2b90: fd403226     	ldr	d6, [x17, #0x60]
    2b94: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
    2b98: f9804180     	prfm	pldl1keep, [x12, #0x80]
    2b9c: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
    2ba0: f9804160     	prfm	pldl1keep, [x11, #0x80]
    2ba4: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
    2ba8: 4e181ea6     	mov	v6.d[1], x21
    2bac: 4fa310f5     	fmla	v21.4s, v7.4s, v3.s[1]
    2bb0: f9404635     	ldr	x21, [x17, #0x88]
    2bb4: 4fa410f9     	fmla	v25.4s, v7.4s, v4.s[1]
    2bb8: f9804140     	prfm	pldl1keep, [x10, #0x80]
    2bbc: 4fa510fd     	fmla	v29.4s, v7.4s, v5.s[1]
    2bc0: fd403a27     	ldr	d7, [x17, #0x70]
    2bc4: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
    2bc8: f9804120     	prfm	pldl1keep, [x9, #0x80]
    2bcc: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
    2bd0: f9804380     	prfm	pldl1keep, [x28, #0x80]
    2bd4: 4e181e87     	mov	v7.d[1], x20
    2bd8: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
    2bdc: 4fa310d6     	fmla	v22.4s, v6.4s, v3.s[1]
    2be0: f9404e34     	ldr	x20, [x17, #0x98]
    2be4: 4fa410da     	fmla	v26.4s, v6.4s, v4.s[1]
    2be8: 4fa510de     	fmla	v30.4s, v6.4s, v5.s[1]
    2bec: fd404226     	ldr	d6, [x17, #0x80]
    2bf0: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
    2bf4: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
    2bf8: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
    2bfc: 4e181ea6     	mov	v6.d[1], x21
    2c00: 4fa310f7     	fmla	v23.4s, v7.4s, v3.s[1]
    2c04: f9405635     	ldr	x21, [x17, #0xa8]
    2c08: 4fa410fb     	fmla	v27.4s, v7.4s, v4.s[1]
    2c0c: 4fa510ff     	fmla	v31.4s, v7.4s, v5.s[1]
    2c10: fd404a27     	ldr	d7, [x17, #0x90]
    2c14: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
    2c18: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
    2c1c: 4e181e87     	mov	v7.d[1], x20
    2c20: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
    2c24: 4f8318d4     	fmla	v20.4s, v6.4s, v3.s[2]
    2c28: f9405e34     	ldr	x20, [x17, #0xb8]
    2c2c: 4f8418d8     	fmla	v24.4s, v6.4s, v4.s[2]
    2c30: 4f8518dc     	fmla	v28.4s, v6.4s, v5.s[2]
    2c34: fd405226     	ldr	d6, [x17, #0xa0]
    2c38: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
    2c3c: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
    2c40: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
    2c44: 4e181ea6     	mov	v6.d[1], x21
    2c48: 4f8318f5     	fmla	v21.4s, v7.4s, v3.s[2]
    2c4c: f9406635     	ldr	x21, [x17, #0xc8]
    2c50: 4f8418f9     	fmla	v25.4s, v7.4s, v4.s[2]
    2c54: 4f8518fd     	fmla	v29.4s, v7.4s, v5.s[2]
    2c58: fd405a27     	ldr	d7, [x17, #0xb0]
    2c5c: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
    2c60: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
    2c64: 4e181e87     	mov	v7.d[1], x20
    2c68: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
    2c6c: 4f8318d6     	fmla	v22.4s, v6.4s, v3.s[2]
    2c70: f9406e34     	ldr	x20, [x17, #0xd8]
    2c74: 4f8418da     	fmla	v26.4s, v6.4s, v4.s[2]
    2c78: 4f8518de     	fmla	v30.4s, v6.4s, v5.s[2]
    2c7c: fd406226     	ldr	d6, [x17, #0xc0]
    2c80: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
    2c84: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
    2c88: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
    2c8c: 4e181ea6     	mov	v6.d[1], x21
    2c90: 4f8318f7     	fmla	v23.4s, v7.4s, v3.s[2]
    2c94: f9407635     	ldr	x21, [x17, #0xe8]
    2c98: 4f8418fb     	fmla	v27.4s, v7.4s, v4.s[2]
    2c9c: 4f8518ff     	fmla	v31.4s, v7.4s, v5.s[2]
    2ca0: fd406a27     	ldr	d7, [x17, #0xd0]
    2ca4: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
    2ca8: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
    2cac: 4e181e87     	mov	v7.d[1], x20
    2cb0: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
    2cb4: 4fa318d4     	fmla	v20.4s, v6.4s, v3.s[3]
    2cb8: f9407e34     	ldr	x20, [x17, #0xf8]
    2cbc: 4fa418d8     	fmla	v24.4s, v6.4s, v4.s[3]
    2cc0: 4fa518dc     	fmla	v28.4s, v6.4s, v5.s[3]
    2cc4: fd407226     	ldr	d6, [x17, #0xe0]
    2cc8: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
    2ccc: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
    2cd0: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
    2cd4: 4e181ea6     	mov	v6.d[1], x21
    2cd8: 4fa318f5     	fmla	v21.4s, v7.4s, v3.s[3]
    2cdc: 4fa418f9     	fmla	v25.4s, v7.4s, v4.s[3]
    2ce0: 4fa518fd     	fmla	v29.4s, v7.4s, v5.s[3]
    2ce4: fd407a27     	ldr	d7, [x17, #0xf0]
    2ce8: 91040231     	add	x17, x17, #0x100
    2cec: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
    2cf0: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
    2cf4: f9400635     	ldr	x21, [x17, #0x8]
    2cf8: 4e181e87     	mov	v7.d[1], x20
    2cfc: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
    2d00: 4fa318d6     	fmla	v22.4s, v6.4s, v3.s[3]
    2d04: f9400e34     	ldr	x20, [x17, #0x18]
    2d08: 4fa418da     	fmla	v26.4s, v6.4s, v4.s[3]
    2d0c: 4fa518de     	fmla	v30.4s, v6.4s, v5.s[3]
    2d10: fd400226     	ldr	d6, [x17]
    2d14: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
    2d18: fd4001a0     	ldr	d0, [x13]
    2d1c: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
    2d20: fd400181     	ldr	d1, [x12]
    2d24: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]
    2d28: fd400162     	ldr	d2, [x11]
    2d2c: 4fa318f7     	fmla	v23.4s, v7.4s, v3.s[3]
    2d30: fd400143     	ldr	d3, [x10]
    2d34: 4fa418fb     	fmla	v27.4s, v7.4s, v4.s[3]
    2d38: fd400124     	ldr	d4, [x9]
    2d3c: 4fa518ff     	fmla	v31.4s, v7.4s, v5.s[3]
    2d40: fd400385     	ldr	d5, [x28]
    2d44: fd400a27     	ldr	d7, [x17, #0x10]
    2d48: 4e181ea6     	mov	v6.d[1], x21
    2d4c: 4e181f60     	mov	v0.d[1], x27
    2d50: 4e181f41     	mov	v1.d[1], x26
    2d54: 4e181f22     	mov	v2.d[1], x25
    2d58: 4e181f03     	mov	v3.d[1], x24
    2d5c: 4e181ee4     	mov	v4.d[1], x23
    2d60: 4e181ec5     	mov	v5.d[1], x22
    2d64: 4e181e87     	mov	v7.d[1], x20
    2d68: 54ffe9ea     	b.ge	0x2aa4 <label_183>

0000000000002d6c <label_184>:
    2d6c: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    2d70: 910041ad     	add	x13, x13, #0x10
    2d74: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    2d78: 9100418c     	add	x12, x12, #0x10
    2d7c: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    2d80: 9100416b     	add	x11, x11, #0x10
    2d84: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    2d88: 9100414a     	add	x10, x10, #0x10
    2d8c: 4f8410d8     	fmla	v24.4s, v6.4s, v4.s[0]
    2d90: 91004129     	add	x9, x9, #0x10
    2d94: 4f8510dc     	fmla	v28.4s, v6.4s, v5.s[0]
    2d98: 3dc00a26     	ldr	q6, [x17, #0x20]
    2d9c: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    2da0: 9100439c     	add	x28, x28, #0x10
    2da4: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    2da8: d10011ce     	sub	x14, x14, #0x4
    2dac: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    2db0: f98041a0     	prfm	pldl1keep, [x13, #0x80]
    2db4: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    2db8: f9804180     	prfm	pldl1keep, [x12, #0x80]
    2dbc: 4f8410f9     	fmla	v25.4s, v7.4s, v4.s[0]
    2dc0: f9804160     	prfm	pldl1keep, [x11, #0x80]
    2dc4: 4f8510fd     	fmla	v29.4s, v7.4s, v5.s[0]
    2dc8: 3dc00e27     	ldr	q7, [x17, #0x30]
    2dcc: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    2dd0: f9804140     	prfm	pldl1keep, [x10, #0x80]
    2dd4: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    2dd8: f9804120     	prfm	pldl1keep, [x9, #0x80]
    2ddc: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    2de0: f9804380     	prfm	pldl1keep, [x28, #0x80]
    2de4: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    2de8: 4f8410da     	fmla	v26.4s, v6.4s, v4.s[0]
    2dec: 4f8510de     	fmla	v30.4s, v6.4s, v5.s[0]
    2df0: 3dc01226     	ldr	q6, [x17, #0x40]
    2df4: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    2df8: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    2dfc: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    2e00: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    2e04: 4f8410fb     	fmla	v27.4s, v7.4s, v4.s[0]
    2e08: 4f8510ff     	fmla	v31.4s, v7.4s, v5.s[0]
    2e0c: 3dc01627     	ldr	q7, [x17, #0x50]
    2e10: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
    2e14: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
    2e18: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
    2e1c: 4fa310d4     	fmla	v20.4s, v6.4s, v3.s[1]
    2e20: 4fa410d8     	fmla	v24.4s, v6.4s, v4.s[1]
    2e24: 4fa510dc     	fmla	v28.4s, v6.4s, v5.s[1]
    2e28: 3dc01a26     	ldr	q6, [x17, #0x60]
    2e2c: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
    2e30: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
    2e34: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
    2e38: 4fa310f5     	fmla	v21.4s, v7.4s, v3.s[1]
    2e3c: 4fa410f9     	fmla	v25.4s, v7.4s, v4.s[1]
    2e40: 4fa510fd     	fmla	v29.4s, v7.4s, v5.s[1]
    2e44: 3dc01e27     	ldr	q7, [x17, #0x70]
    2e48: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
    2e4c: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
    2e50: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
    2e54: 4fa310d6     	fmla	v22.4s, v6.4s, v3.s[1]
    2e58: 4fa410da     	fmla	v26.4s, v6.4s, v4.s[1]
    2e5c: 4fa510de     	fmla	v30.4s, v6.4s, v5.s[1]
    2e60: 3dc02226     	ldr	q6, [x17, #0x80]
    2e64: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
    2e68: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
    2e6c: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
    2e70: 4fa310f7     	fmla	v23.4s, v7.4s, v3.s[1]
    2e74: 4fa410fb     	fmla	v27.4s, v7.4s, v4.s[1]
    2e78: 4fa510ff     	fmla	v31.4s, v7.4s, v5.s[1]
    2e7c: 3dc02627     	ldr	q7, [x17, #0x90]
    2e80: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
    2e84: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
    2e88: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
    2e8c: 4f8318d4     	fmla	v20.4s, v6.4s, v3.s[2]
    2e90: 4f8418d8     	fmla	v24.4s, v6.4s, v4.s[2]
    2e94: 4f8518dc     	fmla	v28.4s, v6.4s, v5.s[2]
    2e98: 3dc02a26     	ldr	q6, [x17, #0xa0]
    2e9c: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
    2ea0: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
    2ea4: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
    2ea8: 4f8318f5     	fmla	v21.4s, v7.4s, v3.s[2]
    2eac: 4f8418f9     	fmla	v25.4s, v7.4s, v4.s[2]
    2eb0: 4f8518fd     	fmla	v29.4s, v7.4s, v5.s[2]
    2eb4: 3dc02e27     	ldr	q7, [x17, #0xb0]
    2eb8: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
    2ebc: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
    2ec0: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
    2ec4: 4f8318d6     	fmla	v22.4s, v6.4s, v3.s[2]
    2ec8: 4f8418da     	fmla	v26.4s, v6.4s, v4.s[2]
    2ecc: 4f8518de     	fmla	v30.4s, v6.4s, v5.s[2]
    2ed0: 3dc03226     	ldr	q6, [x17, #0xc0]
    2ed4: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
    2ed8: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
    2edc: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
    2ee0: 4f8318f7     	fmla	v23.4s, v7.4s, v3.s[2]
    2ee4: 4f8418fb     	fmla	v27.4s, v7.4s, v4.s[2]
    2ee8: 4f8518ff     	fmla	v31.4s, v7.4s, v5.s[2]
    2eec: 3dc03627     	ldr	q7, [x17, #0xd0]
    2ef0: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
    2ef4: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
    2ef8: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
    2efc: 4fa318d4     	fmla	v20.4s, v6.4s, v3.s[3]
    2f00: 4fa418d8     	fmla	v24.4s, v6.4s, v4.s[3]
    2f04: 4fa518dc     	fmla	v28.4s, v6.4s, v5.s[3]
    2f08: 3dc03a26     	ldr	q6, [x17, #0xe0]
    2f0c: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
    2f10: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
    2f14: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
    2f18: 4fa318f5     	fmla	v21.4s, v7.4s, v3.s[3]
    2f1c: 4fa418f9     	fmla	v25.4s, v7.4s, v4.s[3]
    2f20: 4fa518fd     	fmla	v29.4s, v7.4s, v5.s[3]
    2f24: 3dc03e27     	ldr	q7, [x17, #0xf0]
    2f28: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
    2f2c: 91040231     	add	x17, x17, #0x100
    2f30: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
    2f34: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
    2f38: 4fa318d6     	fmla	v22.4s, v6.4s, v3.s[3]
    2f3c: 4fa418da     	fmla	v26.4s, v6.4s, v4.s[3]
    2f40: 4fa518de     	fmla	v30.4s, v6.4s, v5.s[3]
    2f44: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
    2f48: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
    2f4c: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]
    2f50: 4fa318f7     	fmla	v23.4s, v7.4s, v3.s[3]
    2f54: 4fa418fb     	fmla	v27.4s, v7.4s, v4.s[3]
    2f58: 4fa518ff     	fmla	v31.4s, v7.4s, v5.s[3]

0000000000002f5c <label_185>:
    2f5c: b40004ce     	cbz	x14, 0x2ff4 <label_187>

0000000000002f60 <label_186>:
    2f60: bc4045a0     	ldr	s0, [x13], #0x4
    2f64: d10005ce     	sub	x14, x14, #0x1
    2f68: bc404581     	ldr	s1, [x12], #0x4
    2f6c: bc404562     	ldr	s2, [x11], #0x4
    2f70: bc404543     	ldr	s3, [x10], #0x4
    2f74: bc404524     	ldr	s4, [x9], #0x4
    2f78: bc404785     	ldr	s5, [x28], #0x4
    2f7c: 3dc00226     	ldr	q6, [x17]
    2f80: 3dc00627     	ldr	q7, [x17, #0x10]
    2f84: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    2f88: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    2f8c: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    2f90: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    2f94: 4f8410d8     	fmla	v24.4s, v6.4s, v4.s[0]
    2f98: 4f8510dc     	fmla	v28.4s, v6.4s, v5.s[0]
    2f9c: 3dc00a26     	ldr	q6, [x17, #0x20]
    2fa0: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    2fa4: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    2fa8: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    2fac: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    2fb0: 4f8410f9     	fmla	v25.4s, v7.4s, v4.s[0]
    2fb4: 4f8510fd     	fmla	v29.4s, v7.4s, v5.s[0]
    2fb8: 3dc00e27     	ldr	q7, [x17, #0x30]
    2fbc: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    2fc0: 91010231     	add	x17, x17, #0x40
    2fc4: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    2fc8: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    2fcc: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    2fd0: 4f8410da     	fmla	v26.4s, v6.4s, v4.s[0]
    2fd4: 4f8510de     	fmla	v30.4s, v6.4s, v5.s[0]
    2fd8: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    2fdc: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    2fe0: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    2fe4: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    2fe8: 4f8410fb     	fmla	v27.4s, v7.4s, v4.s[0]
    2fec: 4f8510ff     	fmla	v31.4s, v7.4s, v5.s[0]
    2ff0: b5fffb8e     	cbnz	x14, 0x2f60 <label_186>

0000000000002ff4 <label_187>:
    2ff4: b9400854     	ldr	w20, [x2, #0x8]
    2ff8: 910005ef     	add	x15, x15, #0x1
    2ffc: eb1401ff     	cmp	x15, x20
    3000: 54ffd041     	b.ne	0x2a08 <label_180>
    3004: f9401454     	ldr	x20, [x2, #0x28]
    3008: f9800210     	prfm	pstl1keep, [x16]
    300c: 8b140a1a     	add	x26, x16, x20, lsl #2
    3010: 8b140b59     	add	x25, x26, x20, lsl #2
    3014: f9800350     	prfm	pstl1keep, [x26]
    3018: 8b140b38     	add	x24, x25, x20, lsl #2
    301c: f9800330     	prfm	pstl1keep, [x25]
    3020: 8b140b17     	add	x23, x24, x20, lsl #2
    3024: f9800310     	prfm	pstl1keep, [x24]
    3028: 8b140af6     	add	x22, x23, x20, lsl #2
    302c: f98002f0     	prfm	pstl1keep, [x23]
    3030: f98002d0     	prfm	pstl1keep, [x22]
    3034: 360806a3     	tbz	w3, #0x1, 0x3108 <label_188>
    3038: 91000055     	add	x21, x2, #0x0
    303c: 91001054     	add	x20, x2, #0x4
    3040: 4d40caa1     	ld1r	{ v1.4s }, [x21]
    3044: 4d40ca80     	ld1r	{ v0.4s }, [x20]
    3048: 4ea1f508     	fmin	v8.4s, v8.4s, v1.4s
    304c: 4ea1f529     	fmin	v9.4s, v9.4s, v1.4s
    3050: 4ea1f54a     	fmin	v10.4s, v10.4s, v1.4s
    3054: 4ea1f56b     	fmin	v11.4s, v11.4s, v1.4s
    3058: 4ea1f58c     	fmin	v12.4s, v12.4s, v1.4s
    305c: 4ea1f5ad     	fmin	v13.4s, v13.4s, v1.4s
    3060: 4ea1f5ce     	fmin	v14.4s, v14.4s, v1.4s
    3064: 4ea1f5ef     	fmin	v15.4s, v15.4s, v1.4s
    3068: 4ea1f610     	fmin	v16.4s, v16.4s, v1.4s
    306c: 4ea1f631     	fmin	v17.4s, v17.4s, v1.4s
    3070: 4ea1f652     	fmin	v18.4s, v18.4s, v1.4s
    3074: 4ea1f673     	fmin	v19.4s, v19.4s, v1.4s
    3078: 4ea1f694     	fmin	v20.4s, v20.4s, v1.4s
    307c: 4ea1f6b5     	fmin	v21.4s, v21.4s, v1.4s
    3080: 4ea1f6d6     	fmin	v22.4s, v22.4s, v1.4s
    3084: 4ea1f6f7     	fmin	v23.4s, v23.4s, v1.4s
    3088: 4ea1f718     	fmin	v24.4s, v24.4s, v1.4s
    308c: 4ea1f739     	fmin	v25.4s, v25.4s, v1.4s
    3090: 4ea1f75a     	fmin	v26.4s, v26.4s, v1.4s
    3094: 4ea1f77b     	fmin	v27.4s, v27.4s, v1.4s
    3098: 4ea1f79c     	fmin	v28.4s, v28.4s, v1.4s
    309c: 4ea1f7bd     	fmin	v29.4s, v29.4s, v1.4s
    30a0: 4ea1f7de     	fmin	v30.4s, v30.4s, v1.4s
    30a4: 4ea1f7ff     	fmin	v31.4s, v31.4s, v1.4s
    30a8: 4e20f508     	fmax	v8.4s, v8.4s, v0.4s
    30ac: 4e20f529     	fmax	v9.4s, v9.4s, v0.4s
    30b0: 4e20f54a     	fmax	v10.4s, v10.4s, v0.4s
    30b4: 4e20f56b     	fmax	v11.4s, v11.4s, v0.4s
    30b8: 4e20f58c     	fmax	v12.4s, v12.4s, v0.4s
    30bc: 4e20f5ad     	fmax	v13.4s, v13.4s, v0.4s
    30c0: 4e20f5ce     	fmax	v14.4s, v14.4s, v0.4s
    30c4: 4e20f5ef     	fmax	v15.4s, v15.4s, v0.4s
    30c8: 4e20f610     	fmax	v16.4s, v16.4s, v0.4s
    30cc: 4e20f631     	fmax	v17.4s, v17.4s, v0.4s
    30d0: 4e20f652     	fmax	v18.4s, v18.4s, v0.4s
    30d4: 4e20f673     	fmax	v19.4s, v19.4s, v0.4s
    30d8: 4e20f694     	fmax	v20.4s, v20.4s, v0.4s
    30dc: 4e20f6b5     	fmax	v21.4s, v21.4s, v0.4s
    30e0: 4e20f6d6     	fmax	v22.4s, v22.4s, v0.4s
    30e4: 4e20f6f7     	fmax	v23.4s, v23.4s, v0.4s
    30e8: 4e20f718     	fmax	v24.4s, v24.4s, v0.4s
    30ec: 4e20f739     	fmax	v25.4s, v25.4s, v0.4s
    30f0: 4e20f75a     	fmax	v26.4s, v26.4s, v0.4s
    30f4: 4e20f77b     	fmax	v27.4s, v27.4s, v0.4s
    30f8: 4e20f79c     	fmax	v28.4s, v28.4s, v0.4s
    30fc: 4e20f7bd     	fmax	v29.4s, v29.4s, v0.4s
    3100: 4e20f7de     	fmax	v30.4s, v30.4s, v0.4s
    3104: 4e20f7ff     	fmax	v31.4s, v31.4s, v0.4s

0000000000003108 <label_188>:
    3108: f100411f     	cmp	x8, #0x10
    310c: 54000eea     	b.ge	0x32e8 <label_197>
    3110: 36180848     	tbz	w8, #0x3, 0x3218 <label_192>
    3114: 4c9f7a08     	st1	{ v8.4s }, [x16], #16
    3118: 4c9f7a09     	st1	{ v9.4s }, [x16], #16
    311c: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
    3120: 4c9f7b4d     	st1	{ v13.4s }, [x26], #16
    3124: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
    3128: 4c9f7b31     	st1	{ v17.4s }, [x25], #16
    312c: 4c9f7b14     	st1	{ v20.4s }, [x24], #16
    3130: 4c9f7b15     	st1	{ v21.4s }, [x24], #16
    3134: 4c9f7af8     	st1	{ v24.4s }, [x23], #16
    3138: 4c9f7af9     	st1	{ v25.4s }, [x23], #16
    313c: 4c9f7adc     	st1	{ v28.4s }, [x22], #16
    3140: 4c9f7add     	st1	{ v29.4s }, [x22], #16
    3144: 361003c8     	tbz	w8, #0x2, 0x31bc <label_190>
    3148: 4c9f7a0a     	st1	{ v10.4s }, [x16], #16
    314c: 4c9f7b4e     	st1	{ v14.4s }, [x26], #16
    3150: 4c9f7b32     	st1	{ v18.4s }, [x25], #16
    3154: 4c9f7b16     	st1	{ v22.4s }, [x24], #16
    3158: 4c9f7afa     	st1	{ v26.4s }, [x23], #16
    315c: 4c9f7ade     	st1	{ v30.4s }, [x22], #16
    3160: 360801e8     	tbz	w8, #0x1, 0x319c <label_189>
    3164: fc00860b     	str	d11, [x16], #0x8
    3168: fc00874f     	str	d15, [x26], #0x8
    316c: fc008733     	str	d19, [x25], #0x8
    3170: fc008717     	str	d23, [x24], #0x8
    3174: fc0086fb     	str	d27, [x23], #0x8
    3178: fc0086df     	str	d31, [x22], #0x8
    317c: 36000b48     	tbz	w8, #0x0, 0x32e4 <label_196>
    3180: 4d00820b     	st1	{ v11.s }[2], [x16]
    3184: 4d00834f     	st1	{ v15.s }[2], [x26]
    3188: 4d008333     	st1	{ v19.s }[2], [x25]
    318c: 4d008317     	st1	{ v23.s }[2], [x24]
    3190: 4d0082fb     	st1	{ v27.s }[2], [x23]
    3194: 4d0082df     	st1	{ v31.s }[2], [x22]
    3198: 14000053     	b	0x32e4 <label_196>

000000000000319c <label_189>:
    319c: 36000a48     	tbz	w8, #0x0, 0x32e4 <label_196>
    31a0: bd00020b     	str	s11, [x16]
    31a4: bd00034f     	str	s15, [x26]
    31a8: bd000333     	str	s19, [x25]
    31ac: bd000317     	str	s23, [x24]
    31b0: bd0002fb     	str	s27, [x23]
    31b4: bd0002df     	str	s31, [x22]
    31b8: 1400004b     	b	0x32e4 <label_196>

00000000000031bc <label_190>:
    31bc: 360801e8     	tbz	w8, #0x1, 0x31f8 <label_191>
    31c0: fc00860a     	str	d10, [x16], #0x8
    31c4: fc00874e     	str	d14, [x26], #0x8
    31c8: fc008732     	str	d18, [x25], #0x8
    31cc: fc008716     	str	d22, [x24], #0x8
    31d0: fc0086fa     	str	d26, [x23], #0x8
    31d4: fc0086de     	str	d30, [x22], #0x8
    31d8: 36000868     	tbz	w8, #0x0, 0x32e4 <label_196>
    31dc: 4d00820a     	st1	{ v10.s }[2], [x16]
    31e0: 4d00834e     	st1	{ v14.s }[2], [x26]
    31e4: 4d008332     	st1	{ v18.s }[2], [x25]
    31e8: 4d008316     	st1	{ v22.s }[2], [x24]
    31ec: 4d0082fa     	st1	{ v26.s }[2], [x23]
    31f0: 4d0082de     	st1	{ v30.s }[2], [x22]
    31f4: 1400003c     	b	0x32e4 <label_196>

00000000000031f8 <label_191>:
    31f8: 36000768     	tbz	w8, #0x0, 0x32e4 <label_196>
    31fc: bd00020a     	str	s10, [x16]
    3200: bd00034e     	str	s14, [x26]
    3204: bd000332     	str	s18, [x25]
    3208: bd000316     	str	s22, [x24]
    320c: bd0002fa     	str	s26, [x23]
    3210: bd0002de     	str	s30, [x22]
    3214: 14000034     	b	0x32e4 <label_196>

0000000000003218 <label_192>:
    3218: 361003c8     	tbz	w8, #0x2, 0x3290 <label_194>
    321c: 4c9f7a08     	st1	{ v8.4s }, [x16], #16
    3220: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
    3224: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
    3228: 4c9f7b14     	st1	{ v20.4s }, [x24], #16
    322c: 4c9f7af8     	st1	{ v24.4s }, [x23], #16
    3230: 4c9f7adc     	st1	{ v28.4s }, [x22], #16
    3234: 360801e8     	tbz	w8, #0x1, 0x3270 <label_193>
    3238: fc008609     	str	d9, [x16], #0x8
    323c: fc00874d     	str	d13, [x26], #0x8
    3240: fc008731     	str	d17, [x25], #0x8
    3244: fc008715     	str	d21, [x24], #0x8
    3248: fc0086f9     	str	d25, [x23], #0x8
    324c: fc0086dd     	str	d29, [x22], #0x8
    3250: 360004a8     	tbz	w8, #0x0, 0x32e4 <label_196>
    3254: 4d008209     	st1	{ v9.s }[2], [x16]
    3258: 4d00834d     	st1	{ v13.s }[2], [x26]
    325c: 4d008331     	st1	{ v17.s }[2], [x25]
    3260: 4d008315     	st1	{ v21.s }[2], [x24]
    3264: 4d0082f9     	st1	{ v25.s }[2], [x23]
    3268: 4d0082dd     	st1	{ v29.s }[2], [x22]
    326c: 1400001e     	b	0x32e4 <label_196>

0000000000003270 <label_193>:
    3270: 360003a8     	tbz	w8, #0x0, 0x32e4 <label_196>
    3274: bd000209     	str	s9, [x16]
    3278: bd00034d     	str	s13, [x26]
    327c: bd000331     	str	s17, [x25]
    3280: bd000315     	str	s21, [x24]
    3284: bd0002f9     	str	s25, [x23]
    3288: bd0002dd     	str	s29, [x22]
    328c: 14000016     	b	0x32e4 <label_196>

0000000000003290 <label_194>:
    3290: 360801e8     	tbz	w8, #0x1, 0x32cc <label_195>
    3294: fc008608     	str	d8, [x16], #0x8
    3298: fc00874c     	str	d12, [x26], #0x8
    329c: fc008730     	str	d16, [x25], #0x8
    32a0: fc008714     	str	d20, [x24], #0x8
    32a4: fc0086f8     	str	d24, [x23], #0x8
    32a8: fc0086dc     	str	d28, [x22], #0x8
    32ac: 360001c8     	tbz	w8, #0x0, 0x32e4 <label_196>
    32b0: 4d008208     	st1	{ v8.s }[2], [x16]
    32b4: 4d00834c     	st1	{ v12.s }[2], [x26]
    32b8: 4d008330     	st1	{ v16.s }[2], [x25]
    32bc: 4d008314     	st1	{ v20.s }[2], [x24]
    32c0: 4d0082f8     	st1	{ v24.s }[2], [x23]
    32c4: 4d0082dc     	st1	{ v28.s }[2], [x22]
    32c8: 14000007     	b	0x32e4 <label_196>

00000000000032cc <label_195>:
    32cc: bd000208     	str	s8, [x16]
    32d0: bd00034c     	str	s12, [x26]
    32d4: bd000330     	str	s16, [x25]
    32d8: bd000314     	str	s20, [x24]
    32dc: bd0002f8     	str	s24, [x23]
    32e0: bd0002dc     	str	s28, [x22]

00000000000032e4 <label_196>:
    32e4: 1400001a     	b	0x334c <label_198>

00000000000032e8 <label_197>:
    32e8: 3d800208     	str	q8, [x16]
    32ec: 3d800609     	str	q9, [x16, #0x10]
    32f0: 3d800a0a     	str	q10, [x16, #0x20]
    32f4: 3d800e0b     	str	q11, [x16, #0x30]
    32f8: 91010210     	add	x16, x16, #0x40
    32fc: 3d80034c     	str	q12, [x26]
    3300: 3d80074d     	str	q13, [x26, #0x10]
    3304: 3d800b4e     	str	q14, [x26, #0x20]
    3308: 3d800f4f     	str	q15, [x26, #0x30]
    330c: 3d800330     	str	q16, [x25]
    3310: 3d800731     	str	q17, [x25, #0x10]
    3314: 3d800b32     	str	q18, [x25, #0x20]
    3318: 3d800f33     	str	q19, [x25, #0x30]
    331c: 3d800314     	str	q20, [x24]
    3320: 3d800715     	str	q21, [x24, #0x10]
    3324: 3d800b16     	str	q22, [x24, #0x20]
    3328: 3d800f17     	str	q23, [x24, #0x30]
    332c: 3d8002f8     	str	q24, [x23]
    3330: 3d8006f9     	str	q25, [x23, #0x10]
    3334: 3d800afa     	str	q26, [x23, #0x20]
    3338: 3d800efb     	str	q27, [x23, #0x30]
    333c: 3d8002dc     	str	q28, [x22]
    3340: 3d8006dd     	str	q29, [x22, #0x10]
    3344: 3d800ade     	str	q30, [x22, #0x20]
    3348: 3d800edf     	str	q31, [x22, #0x30]

000000000000334c <label_198>:
    334c: f1004108     	subs	x8, x8, #0x10
    3350: 54ff9b2c     	b.gt	0x26b4 <label_167>
    3354: f1001821     	subs	x1, x1, #0x6
    3358: 54000120     	b.eq	0x337c <label_200>
    335c: f9401c55     	ldr	x21, [x2, #0x38]
    3360: 36180083     	tbz	w3, #0x3, 0x3370 <label_199>
    3364: 91001ab5     	add	x21, x21, #0x6
    3368: f9001c55     	str	x21, [x2, #0x38]
    336c: 17fff32e     	b	0x24 <label_1>

0000000000003370 <label_199>:
    3370: d2800314     	mov	x20, #0x18              // =24
    3374: 9b150280     	madd	x0, x20, x21, x0
    3378: 17fff32b     	b	0x24 <label_1>

000000000000337c <label_200>:
    337c: a9415ff6     	ldp	x22, x23, [sp, #0x10]
    3380: a94267f8     	ldp	x24, x25, [sp, #0x20]
    3384: a9436ffa     	ldp	x26, x27, [sp, #0x30]
    3388: f94023fc     	ldr	x28, [sp, #0x40]
    338c: 6d44a7e8     	ldp	d8, d9, [sp, #0x48]
    3390: 6d45afea     	ldp	d10, d11, [sp, #0x58]
    3394: 6d46b7ec     	ldp	d12, d13, [sp, #0x68]
    3398: 6d47bfee     	ldp	d14, d15, [sp, #0x78]
    339c: a8c957f4     	ldp	x20, x21, [sp], #0x90
    33a0: d65f03c0     	ret
