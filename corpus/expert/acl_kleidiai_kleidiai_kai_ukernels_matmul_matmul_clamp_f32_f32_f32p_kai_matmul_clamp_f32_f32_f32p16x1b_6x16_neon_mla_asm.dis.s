
/tmp/acl.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <kai_kernel_matmul_clamp_f32_f32_f32p16x1b_6x16_neon_mla>:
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
      28: 54011bca     	b.ge	0x23a0 <label_166>
      2c: f100103f     	cmp	x1, #0x4
      30: 5400c8ac     	b.gt	0x1944 <label_133>
      34: 540082c0     	b.eq	0x108c <label_100>
      38: f100083f     	cmp	x1, #0x2
      3c: 540049ec     	b.gt	0x978 <label_67>
      40: 54001e40     	b.eq	0x408 <label_34>
      44: f9400c4b     	ldr	x11, [x2, #0x18]
      48: f940104a     	ldr	x10, [x2, #0x20]
      4c: f9402049     	ldr	x9, [x2, #0x40]

0000000000000050 <label_2>:
      50: b40000ea     	cbz	x10, 0x6c <label_3>
      54: 3dc00148     	ldr	q8, [x10]
      58: 3dc00549     	ldr	q9, [x10, #0x10]
      5c: 3dc0094a     	ldr	q10, [x10, #0x20]
      60: 3dc00d4b     	ldr	q11, [x10, #0x30]
      64: 9101014a     	add	x10, x10, #0x40
      68: 1400003c     	b	0x158 <label_14>

000000000000006c <label_3>:
      6c: 360006e3     	tbz	w3, #0x0, 0x148 <label_13>
      70: f100417f     	cmp	x11, #0x10
      74: 5400060a     	b.ge	0x134 <label_12>
      78: 3618032b     	tbz	w11, #0x3, 0xdc <label_7>
      7c: 4cdf7928     	ld1	{ v8.4s }, [x9], #16
      80: 4cdf7929     	ld1	{ v9.4s }, [x9], #16
      84: 3610018b     	tbz	w11, #0x2, 0xb4 <label_5>
      88: 4cdf792a     	ld1	{ v10.4s }, [x9], #16
      8c: 360800cb     	tbz	w11, #0x1, 0xa4 <label_4>
      90: fc40852b     	ldr	d11, [x9], #0x8
      94: d2800714     	mov	x20, #0x38              // =56
      98: 360004ab     	tbz	w11, #0x0, 0x12c <label_11>
      9c: 4d40812b     	ld1	{ v11.s }[2], [x9]
      a0: 14000023     	b	0x12c <label_11>

00000000000000a4 <label_4>:
      a4: d2800614     	mov	x20, #0x30              // =48
      a8: 3600042b     	tbz	w11, #0x0, 0x12c <label_11>
      ac: bd40012b     	ldr	s11, [x9]
      b0: 1400001f     	b	0x12c <label_11>

00000000000000b4 <label_5>:
      b4: 360800cb     	tbz	w11, #0x1, 0xcc <label_6>
      b8: fc40852a     	ldr	d10, [x9], #0x8
      bc: d2800514     	mov	x20, #0x28              // =40
      c0: 3600036b     	tbz	w11, #0x0, 0x12c <label_11>
      c4: 4d40812a     	ld1	{ v10.s }[2], [x9]
      c8: 14000019     	b	0x12c <label_11>

00000000000000cc <label_6>:
      cc: d2800414     	mov	x20, #0x20              // =32
      d0: 360002eb     	tbz	w11, #0x0, 0x12c <label_11>
      d4: bd40012a     	ldr	s10, [x9]
      d8: 14000015     	b	0x12c <label_11>

00000000000000dc <label_7>:
      dc: 3610018b     	tbz	w11, #0x2, 0x10c <label_9>
      e0: 4cdf7928     	ld1	{ v8.4s }, [x9], #16
      e4: 360800cb     	tbz	w11, #0x1, 0xfc <label_8>
      e8: fc408529     	ldr	d9, [x9], #0x8
      ec: d2800314     	mov	x20, #0x18              // =24
      f0: 360001eb     	tbz	w11, #0x0, 0x12c <label_11>
      f4: 4d408129     	ld1	{ v9.s }[2], [x9]
      f8: 1400000d     	b	0x12c <label_11>

00000000000000fc <label_8>:
      fc: d2800214     	mov	x20, #0x10              // =16
     100: 3600016b     	tbz	w11, #0x0, 0x12c <label_11>
     104: bd400129     	ldr	s9, [x9]
     108: 14000009     	b	0x12c <label_11>

000000000000010c <label_9>:
     10c: 360800cb     	tbz	w11, #0x1, 0x124 <label_10>
     110: fc408528     	ldr	d8, [x9], #0x8
     114: d2800114     	mov	x20, #0x8               // =8
     118: 360000ab     	tbz	w11, #0x0, 0x12c <label_11>
     11c: 4d408128     	ld1	{ v8.s }[2], [x9]
     120: 14000003     	b	0x12c <label_11>

0000000000000124 <label_10>:
     124: bd400128     	ldr	s8, [x9]
     128: d2800014     	mov	x20, #0x0               // =0

000000000000012c <label_11>:
     12c: cb140129     	sub	x9, x9, x20
     130: 1400000a     	b	0x158 <label_14>

0000000000000134 <label_12>:
     134: 3dc00128     	ldr	q8, [x9]
     138: 3dc00529     	ldr	q9, [x9, #0x10]
     13c: 3dc0092a     	ldr	q10, [x9, #0x20]
     140: 3dc00d2b     	ldr	q11, [x9, #0x30]
     144: 14000005     	b	0x158 <label_14>

0000000000000148 <label_13>:
     148: 4f00e408     	movi	v8.16b, #0x0
     14c: 4f00e409     	movi	v9.16b, #0x0
     150: 4f00e40a     	movi	v10.16b, #0x0
     154: 4f00e40b     	movi	v11.16b, #0x0

0000000000000158 <label_14>:
     158: d280001c     	mov	x28, #0x0               // =0

000000000000015c <label_15>:
     15c: f9400854     	ldr	x20, [x2, #0x10]
     160: f9401c55     	ldr	x21, [x2, #0x38]
     164: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
     168: 36180103     	tbz	w3, #0x3, 0x188 <label_16>
     16c: f87c7814     	ldr	x20, [x0, x28, lsl #3]
     170: 8b150e94     	add	x20, x20, x21, lsl #3
     174: f940029a     	ldr	x26, [x20]
     178: b50000bc     	cbnz	x28, 0x18c <label_17>
     17c: f9401854     	ldr	x20, [x2, #0x30]
     180: 8b140b5a     	add	x26, x26, x20, lsl #2
     184: 14000002     	b	0x18c <label_17>

0000000000000188 <label_16>:
     188: aa0003fa     	mov	x26, x0

000000000000018c <label_17>:
     18c: f100137f     	cmp	x27, #0x4
     190: 540009eb     	b.lt	0x2cc <label_20>
     194: 3dc00340     	ldr	q0, [x26]
     198: 3dc00146     	ldr	q6, [x10]
     19c: f100237f     	cmp	x27, #0x8
     1a0: 3dc00547     	ldr	q7, [x10, #0x10]
     1a4: 5400050b     	b.lt	0x244 <label_19>

00000000000001a8 <label_18>:
     1a8: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     1ac: 3dc00946     	ldr	q6, [x10, #0x20]
     1b0: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     1b4: 3dc00d47     	ldr	q7, [x10, #0x30]
     1b8: d100137b     	sub	x27, x27, #0x4
     1bc: 9100435a     	add	x26, x26, #0x10
     1c0: f100237f     	cmp	x27, #0x8
     1c4: f9804340     	prfm	pldl1keep, [x26, #0x80]
     1c8: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     1cc: 3dc01146     	ldr	q6, [x10, #0x40]
     1d0: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     1d4: 3dc01547     	ldr	q7, [x10, #0x50]
     1d8: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
     1dc: 3dc01946     	ldr	q6, [x10, #0x60]
     1e0: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
     1e4: 3dc01d47     	ldr	q7, [x10, #0x70]
     1e8: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
     1ec: 3dc02146     	ldr	q6, [x10, #0x80]
     1f0: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
     1f4: 3dc02547     	ldr	q7, [x10, #0x90]
     1f8: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
     1fc: 3dc02946     	ldr	q6, [x10, #0xa0]
     200: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
     204: 3dc02d47     	ldr	q7, [x10, #0xb0]
     208: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
     20c: 3dc03146     	ldr	q6, [x10, #0xc0]
     210: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
     214: 3dc03547     	ldr	q7, [x10, #0xd0]
     218: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
     21c: 3dc03946     	ldr	q6, [x10, #0xe0]
     220: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
     224: 3dc03d47     	ldr	q7, [x10, #0xf0]
     228: 9104014a     	add	x10, x10, #0x100
     22c: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
     230: 3dc00146     	ldr	q6, [x10]
     234: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
     238: 3dc00340     	ldr	q0, [x26]
     23c: 3dc00547     	ldr	q7, [x10, #0x10]
     240: 54fffb4a     	b.ge	0x1a8 <label_18>

0000000000000244 <label_19>:
     244: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     248: 3dc00946     	ldr	q6, [x10, #0x20]
     24c: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     250: 3dc00d47     	ldr	q7, [x10, #0x30]
     254: 9100435a     	add	x26, x26, #0x10
     258: d100137b     	sub	x27, x27, #0x4
     25c: f9804340     	prfm	pldl1keep, [x26, #0x80]
     260: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     264: 3dc01146     	ldr	q6, [x10, #0x40]
     268: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     26c: 3dc01547     	ldr	q7, [x10, #0x50]
     270: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
     274: 3dc01946     	ldr	q6, [x10, #0x60]
     278: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
     27c: 3dc01d47     	ldr	q7, [x10, #0x70]
     280: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
     284: 3dc02146     	ldr	q6, [x10, #0x80]
     288: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
     28c: 3dc02547     	ldr	q7, [x10, #0x90]
     290: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
     294: 3dc02946     	ldr	q6, [x10, #0xa0]
     298: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
     29c: 3dc02d47     	ldr	q7, [x10, #0xb0]
     2a0: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
     2a4: 3dc03146     	ldr	q6, [x10, #0xc0]
     2a8: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
     2ac: 3dc03547     	ldr	q7, [x10, #0xd0]
     2b0: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
     2b4: 3dc03946     	ldr	q6, [x10, #0xe0]
     2b8: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
     2bc: 3dc03d47     	ldr	q7, [x10, #0xf0]
     2c0: 9104014a     	add	x10, x10, #0x100
     2c4: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
     2c8: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]

00000000000002cc <label_20>:
     2cc: b40001bb     	cbz	x27, 0x300 <label_22>

00000000000002d0 <label_21>:
     2d0: bc404740     	ldr	s0, [x26], #0x4
     2d4: 3dc00146     	ldr	q6, [x10]
     2d8: d100077b     	sub	x27, x27, #0x1
     2dc: 3dc00547     	ldr	q7, [x10, #0x10]
     2e0: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     2e4: 3dc00946     	ldr	q6, [x10, #0x20]
     2e8: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     2ec: 3dc00d47     	ldr	q7, [x10, #0x30]
     2f0: 9101014a     	add	x10, x10, #0x40
     2f4: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     2f8: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     2fc: b5fffebb     	cbnz	x27, 0x2d0 <label_21>

0000000000000300 <label_22>:
     300: b9400854     	ldr	w20, [x2, #0x8]
     304: 9100079c     	add	x28, x28, #0x1
     308: eb14039f     	cmp	x28, x20
     30c: 54fff281     	b.ne	0x15c <label_15>
     310: f9800130     	prfm	pstl1keep, [x9]
     314: 360801a3     	tbz	w3, #0x1, 0x348 <label_23>
     318: 91000055     	add	x21, x2, #0x0
     31c: 91001054     	add	x20, x2, #0x4
     320: 4d40cab1     	ld1r	{ v17.4s }, [x21]
     324: 4d40ca90     	ld1r	{ v16.4s }, [x20]
     328: 4eb1f508     	fmin	v8.4s, v8.4s, v17.4s
     32c: 4eb1f529     	fmin	v9.4s, v9.4s, v17.4s
     330: 4eb1f54a     	fmin	v10.4s, v10.4s, v17.4s
     334: 4eb1f56b     	fmin	v11.4s, v11.4s, v17.4s
     338: 4e30f508     	fmax	v8.4s, v8.4s, v16.4s
     33c: 4e30f529     	fmax	v9.4s, v9.4s, v16.4s
     340: 4e30f54a     	fmax	v10.4s, v10.4s, v16.4s
     344: 4e30f56b     	fmax	v11.4s, v11.4s, v16.4s

0000000000000348 <label_23>:
     348: f100417f     	cmp	x11, #0x10
     34c: 540004ea     	b.ge	0x3e8 <label_32>
     350: 361802ab     	tbz	w11, #0x3, 0x3a4 <label_27>
     354: 4c9f7928     	st1	{ v8.4s }, [x9], #16
     358: 4c9f7929     	st1	{ v9.4s }, [x9], #16
     35c: 3610014b     	tbz	w11, #0x2, 0x384 <label_25>
     360: 4c9f792a     	st1	{ v10.4s }, [x9], #16
     364: 360800ab     	tbz	w11, #0x1, 0x378 <label_24>
     368: fc00852b     	str	d11, [x9], #0x8
     36c: 360003cb     	tbz	w11, #0x0, 0x3e4 <label_31>
     370: 4d00812b     	st1	{ v11.s }[2], [x9]
     374: 1400001c     	b	0x3e4 <label_31>

0000000000000378 <label_24>:
     378: 3600036b     	tbz	w11, #0x0, 0x3e4 <label_31>
     37c: bd00012b     	str	s11, [x9]
     380: 14000019     	b	0x3e4 <label_31>

0000000000000384 <label_25>:
     384: 360800ab     	tbz	w11, #0x1, 0x398 <label_26>
     388: fc00852a     	str	d10, [x9], #0x8
     38c: 360002cb     	tbz	w11, #0x0, 0x3e4 <label_31>
     390: 4d00812a     	st1	{ v10.s }[2], [x9]
     394: 14000014     	b	0x3e4 <label_31>

0000000000000398 <label_26>:
     398: 3600026b     	tbz	w11, #0x0, 0x3e4 <label_31>
     39c: bd00012a     	str	s10, [x9]
     3a0: 14000011     	b	0x3e4 <label_31>

00000000000003a4 <label_27>:
     3a4: 3610014b     	tbz	w11, #0x2, 0x3cc <label_29>
     3a8: 4c9f7928     	st1	{ v8.4s }, [x9], #16
     3ac: 360800ab     	tbz	w11, #0x1, 0x3c0 <label_28>
     3b0: fc008529     	str	d9, [x9], #0x8
     3b4: 3600018b     	tbz	w11, #0x0, 0x3e4 <label_31>
     3b8: 4d008129     	st1	{ v9.s }[2], [x9]
     3bc: 1400000a     	b	0x3e4 <label_31>

00000000000003c0 <label_28>:
     3c0: 3600012b     	tbz	w11, #0x0, 0x3e4 <label_31>
     3c4: bd000129     	str	s9, [x9]
     3c8: 14000007     	b	0x3e4 <label_31>

00000000000003cc <label_29>:
     3cc: 360800ab     	tbz	w11, #0x1, 0x3e0 <label_30>
     3d0: fc008528     	str	d8, [x9], #0x8
     3d4: 3600008b     	tbz	w11, #0x0, 0x3e4 <label_31>
     3d8: 4d008128     	st1	{ v8.s }[2], [x9]
     3dc: 14000002     	b	0x3e4 <label_31>

00000000000003e0 <label_30>:
     3e0: bd000128     	str	s8, [x9]

00000000000003e4 <label_31>:
     3e4: 14000006     	b	0x3fc <label_33>

00000000000003e8 <label_32>:
     3e8: 3d800128     	str	q8, [x9]
     3ec: 3d800529     	str	q9, [x9, #0x10]
     3f0: 3d80092a     	str	q10, [x9, #0x20]
     3f4: 3d800d2b     	str	q11, [x9, #0x30]
     3f8: 91010129     	add	x9, x9, #0x40

00000000000003fc <label_33>:
     3fc: f100416b     	subs	x11, x11, #0x10
     400: 54ffe28c     	b.gt	0x50 <label_2>
     404: 14000af4     	b	0x2fd4 <label_200>

0000000000000408 <label_34>:
     408: f9400c4b     	ldr	x11, [x2, #0x18]
     40c: f940104a     	ldr	x10, [x2, #0x20]
     410: f9402049     	ldr	x9, [x2, #0x40]

0000000000000414 <label_35>:
     414: b400016a     	cbz	x10, 0x440 <label_36>
     418: 3dc00148     	ldr	q8, [x10]
     41c: 3dc00549     	ldr	q9, [x10, #0x10]
     420: 3dc0094a     	ldr	q10, [x10, #0x20]
     424: 3dc00d4b     	ldr	q11, [x10, #0x30]
     428: 9101014a     	add	x10, x10, #0x40
     42c: 4ea81d0c     	mov	v12.16b, v8.16b
     430: 4ea91d2d     	mov	v13.16b, v9.16b
     434: 4eaa1d4e     	mov	v14.16b, v10.16b
     438: 4eab1d6f     	mov	v15.16b, v11.16b
     43c: 14000056     	b	0x594 <label_47>

0000000000000440 <label_36>:
     440: 360009a3     	tbz	w3, #0x0, 0x574 <label_46>
     444: f9401454     	ldr	x20, [x2, #0x28]
     448: f100417f     	cmp	x11, #0x10
     44c: 8b14093a     	add	x26, x9, x20, lsl #2
     450: 5400080a     	b.ge	0x550 <label_45>
     454: 3618044b     	tbz	w11, #0x3, 0x4dc <label_40>
     458: 4cdf7928     	ld1	{ v8.4s }, [x9], #16
     45c: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
     460: 4cdf7929     	ld1	{ v9.4s }, [x9], #16
     464: 4cdf7b4d     	ld1	{ v13.4s }, [x26], #16
     468: 3610020b     	tbz	w11, #0x2, 0x4a8 <label_38>
     46c: 4cdf792a     	ld1	{ v10.4s }, [x9], #16
     470: 4cdf7b4e     	ld1	{ v14.4s }, [x26], #16
     474: 3608010b     	tbz	w11, #0x1, 0x494 <label_37>
     478: fc40852b     	ldr	d11, [x9], #0x8
     47c: fc40874f     	ldr	d15, [x26], #0x8
     480: d2800714     	mov	x20, #0x38              // =56
     484: 3600062b     	tbz	w11, #0x0, 0x548 <label_44>
     488: 4d40812b     	ld1	{ v11.s }[2], [x9]
     48c: 4d40834f     	ld1	{ v15.s }[2], [x26]
     490: 1400002e     	b	0x548 <label_44>

0000000000000494 <label_37>:
     494: d2800614     	mov	x20, #0x30              // =48
     498: 3600058b     	tbz	w11, #0x0, 0x548 <label_44>
     49c: bd40012b     	ldr	s11, [x9]
     4a0: bd40034f     	ldr	s15, [x26]
     4a4: 14000029     	b	0x548 <label_44>

00000000000004a8 <label_38>:
     4a8: 3608010b     	tbz	w11, #0x1, 0x4c8 <label_39>
     4ac: fc40852a     	ldr	d10, [x9], #0x8
     4b0: fc40874e     	ldr	d14, [x26], #0x8
     4b4: d2800514     	mov	x20, #0x28              // =40
     4b8: 3600048b     	tbz	w11, #0x0, 0x548 <label_44>
     4bc: 4d40812a     	ld1	{ v10.s }[2], [x9]
     4c0: 4d40834e     	ld1	{ v14.s }[2], [x26]
     4c4: 14000021     	b	0x548 <label_44>

00000000000004c8 <label_39>:
     4c8: d2800414     	mov	x20, #0x20              // =32
     4cc: 360003eb     	tbz	w11, #0x0, 0x548 <label_44>
     4d0: bd40012a     	ldr	s10, [x9]
     4d4: bd40034e     	ldr	s14, [x26]
     4d8: 1400001c     	b	0x548 <label_44>

00000000000004dc <label_40>:
     4dc: 3610020b     	tbz	w11, #0x2, 0x51c <label_42>
     4e0: 4cdf7928     	ld1	{ v8.4s }, [x9], #16
     4e4: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
     4e8: 3608010b     	tbz	w11, #0x1, 0x508 <label_41>
     4ec: fc408529     	ldr	d9, [x9], #0x8
     4f0: fc40874d     	ldr	d13, [x26], #0x8
     4f4: d2800314     	mov	x20, #0x18              // =24
     4f8: 3600028b     	tbz	w11, #0x0, 0x548 <label_44>
     4fc: 4d408129     	ld1	{ v9.s }[2], [x9]
     500: 4d40834d     	ld1	{ v13.s }[2], [x26]
     504: 14000011     	b	0x548 <label_44>

0000000000000508 <label_41>:
     508: d2800214     	mov	x20, #0x10              // =16
     50c: 360001eb     	tbz	w11, #0x0, 0x548 <label_44>
     510: bd400129     	ldr	s9, [x9]
     514: bd40034d     	ldr	s13, [x26]
     518: 1400000c     	b	0x548 <label_44>

000000000000051c <label_42>:
     51c: 3608010b     	tbz	w11, #0x1, 0x53c <label_43>
     520: fc408528     	ldr	d8, [x9], #0x8
     524: fc40874c     	ldr	d12, [x26], #0x8
     528: d2800114     	mov	x20, #0x8               // =8
     52c: 360000eb     	tbz	w11, #0x0, 0x548 <label_44>
     530: 4d408128     	ld1	{ v8.s }[2], [x9]
     534: 4d40834c     	ld1	{ v12.s }[2], [x26]
     538: 14000004     	b	0x548 <label_44>

000000000000053c <label_43>:
     53c: bd400128     	ldr	s8, [x9]
     540: bd40034c     	ldr	s12, [x26]
     544: d2800014     	mov	x20, #0x0               // =0

0000000000000548 <label_44>:
     548: cb140129     	sub	x9, x9, x20
     54c: 14000012     	b	0x594 <label_47>

0000000000000550 <label_45>:
     550: 3dc00128     	ldr	q8, [x9]
     554: 3dc00529     	ldr	q9, [x9, #0x10]
     558: 3dc0092a     	ldr	q10, [x9, #0x20]
     55c: 3dc00d2b     	ldr	q11, [x9, #0x30]
     560: 3dc0034c     	ldr	q12, [x26]
     564: 3dc0074d     	ldr	q13, [x26, #0x10]
     568: 3dc00b4e     	ldr	q14, [x26, #0x20]
     56c: 3dc00f4f     	ldr	q15, [x26, #0x30]
     570: 14000009     	b	0x594 <label_47>

0000000000000574 <label_46>:
     574: 4f00e408     	movi	v8.16b, #0x0
     578: 4f00e409     	movi	v9.16b, #0x0
     57c: 4f00e40a     	movi	v10.16b, #0x0
     580: 4f00e40b     	movi	v11.16b, #0x0
     584: 4f00e40c     	movi	v12.16b, #0x0
     588: 4f00e40d     	movi	v13.16b, #0x0
     58c: 4f00e40e     	movi	v14.16b, #0x0
     590: 4f00e40f     	movi	v15.16b, #0x0

0000000000000594 <label_47>:
     594: d280001c     	mov	x28, #0x0               // =0

0000000000000598 <label_48>:
     598: f9400854     	ldr	x20, [x2, #0x10]
     59c: f9401c55     	ldr	x21, [x2, #0x38]
     5a0: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
     5a4: 36180143     	tbz	w3, #0x3, 0x5cc <label_49>
     5a8: f87c7814     	ldr	x20, [x0, x28, lsl #3]
     5ac: 8b150e94     	add	x20, x20, x21, lsl #3
     5b0: f940029a     	ldr	x26, [x20]
     5b4: f9400699     	ldr	x25, [x20, #0x8]
     5b8: b50000fc     	cbnz	x28, 0x5d4 <label_50>
     5bc: f9401854     	ldr	x20, [x2, #0x30]
     5c0: 8b140b5a     	add	x26, x26, x20, lsl #2
     5c4: 8b140b39     	add	x25, x25, x20, lsl #2
     5c8: 14000003     	b	0x5d4 <label_50>

00000000000005cc <label_49>:
     5cc: aa0003fa     	mov	x26, x0
     5d0: 8b150b59     	add	x25, x26, x21, lsl #2

00000000000005d4 <label_50>:
     5d4: f100137f     	cmp	x27, #0x4
     5d8: 54000eab     	b.lt	0x7ac <label_53>
     5dc: 3dc00340     	ldr	q0, [x26]
     5e0: 3dc00321     	ldr	q1, [x25]
     5e4: f100237f     	cmp	x27, #0x8
     5e8: 3dc00146     	ldr	q6, [x10]
     5ec: 3dc00547     	ldr	q7, [x10, #0x10]
     5f0: 5400076b     	b.lt	0x6dc <label_52>

00000000000005f4 <label_51>:
     5f4: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     5f8: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
     5fc: 3dc00946     	ldr	q6, [x10, #0x20]
     600: d100137b     	sub	x27, x27, #0x4
     604: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     608: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
     60c: 3dc00d47     	ldr	q7, [x10, #0x30]
     610: 9100435a     	add	x26, x26, #0x10
     614: 91004339     	add	x25, x25, #0x10
     618: f100237f     	cmp	x27, #0x8
     61c: f9804340     	prfm	pldl1keep, [x26, #0x80]
     620: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     624: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
     628: 3dc01146     	ldr	q6, [x10, #0x40]
     62c: f9804320     	prfm	pldl1keep, [x25, #0x80]
     630: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     634: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
     638: 3dc01547     	ldr	q7, [x10, #0x50]
     63c: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
     640: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
     644: 3dc01946     	ldr	q6, [x10, #0x60]
     648: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
     64c: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
     650: 3dc01d47     	ldr	q7, [x10, #0x70]
     654: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
     658: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
     65c: 3dc02146     	ldr	q6, [x10, #0x80]
     660: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
     664: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
     668: 3dc02547     	ldr	q7, [x10, #0x90]
     66c: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
     670: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
     674: 3dc02946     	ldr	q6, [x10, #0xa0]
     678: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
     67c: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
     680: 3dc02d47     	ldr	q7, [x10, #0xb0]
     684: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
     688: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
     68c: 3dc03146     	ldr	q6, [x10, #0xc0]
     690: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
     694: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
     698: 3dc03547     	ldr	q7, [x10, #0xd0]
     69c: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
     6a0: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
     6a4: 3dc03946     	ldr	q6, [x10, #0xe0]
     6a8: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
     6ac: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
     6b0: 3dc03d47     	ldr	q7, [x10, #0xf0]
     6b4: 9104014a     	add	x10, x10, #0x100
     6b8: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
     6bc: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
     6c0: 3dc00146     	ldr	q6, [x10]
     6c4: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
     6c8: 3dc00340     	ldr	q0, [x26]
     6cc: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
     6d0: 3dc00321     	ldr	q1, [x25]
     6d4: 3dc00547     	ldr	q7, [x10, #0x10]
     6d8: 54fff8ea     	b.ge	0x5f4 <label_51>

00000000000006dc <label_52>:
     6dc: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     6e0: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
     6e4: 3dc00946     	ldr	q6, [x10, #0x20]
     6e8: 9100435a     	add	x26, x26, #0x10
     6ec: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     6f0: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
     6f4: 3dc00d47     	ldr	q7, [x10, #0x30]
     6f8: 91004339     	add	x25, x25, #0x10
     6fc: d100137b     	sub	x27, x27, #0x4
     700: f9804340     	prfm	pldl1keep, [x26, #0x80]
     704: f9804320     	prfm	pldl1keep, [x25, #0x80]
     708: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     70c: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
     710: 3dc01146     	ldr	q6, [x10, #0x40]
     714: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     718: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
     71c: 3dc01547     	ldr	q7, [x10, #0x50]
     720: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
     724: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
     728: 3dc01946     	ldr	q6, [x10, #0x60]
     72c: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
     730: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
     734: 3dc01d47     	ldr	q7, [x10, #0x70]
     738: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
     73c: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
     740: 3dc02146     	ldr	q6, [x10, #0x80]
     744: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
     748: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
     74c: 3dc02547     	ldr	q7, [x10, #0x90]
     750: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
     754: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
     758: 3dc02946     	ldr	q6, [x10, #0xa0]
     75c: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
     760: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
     764: 3dc02d47     	ldr	q7, [x10, #0xb0]
     768: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
     76c: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
     770: 3dc03146     	ldr	q6, [x10, #0xc0]
     774: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
     778: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
     77c: 3dc03547     	ldr	q7, [x10, #0xd0]
     780: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
     784: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
     788: 3dc03946     	ldr	q6, [x10, #0xe0]
     78c: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
     790: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
     794: 3dc03d47     	ldr	q7, [x10, #0xf0]
     798: 9104014a     	add	x10, x10, #0x100
     79c: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
     7a0: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
     7a4: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
     7a8: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]

00000000000007ac <label_53>:
     7ac: b400025b     	cbz	x27, 0x7f4 <label_55>

00000000000007b0 <label_54>:
     7b0: bc404740     	ldr	s0, [x26], #0x4
     7b4: bc404721     	ldr	s1, [x25], #0x4
     7b8: d100077b     	sub	x27, x27, #0x1
     7bc: 3dc00146     	ldr	q6, [x10]
     7c0: 3dc00547     	ldr	q7, [x10, #0x10]
     7c4: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     7c8: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
     7cc: 3dc00946     	ldr	q6, [x10, #0x20]
     7d0: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     7d4: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
     7d8: 3dc00d47     	ldr	q7, [x10, #0x30]
     7dc: 9101014a     	add	x10, x10, #0x40
     7e0: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     7e4: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
     7e8: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     7ec: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
     7f0: b5fffe1b     	cbnz	x27, 0x7b0 <label_54>

00000000000007f4 <label_55>:
     7f4: b9400854     	ldr	w20, [x2, #0x8]
     7f8: 9100079c     	add	x28, x28, #0x1
     7fc: eb14039f     	cmp	x28, x20
     800: 54ffecc1     	b.ne	0x598 <label_48>
     804: f9401454     	ldr	x20, [x2, #0x28]
     808: f9800130     	prfm	pstl1keep, [x9]
     80c: 8b14093a     	add	x26, x9, x20, lsl #2
     810: f9800350     	prfm	pstl1keep, [x26]
     814: 360802a3     	tbz	w3, #0x1, 0x868 <label_56>
     818: 91000055     	add	x21, x2, #0x0
     81c: 91001054     	add	x20, x2, #0x4
     820: 4d40cab1     	ld1r	{ v17.4s }, [x21]
     824: 4d40ca90     	ld1r	{ v16.4s }, [x20]
     828: 4eb1f508     	fmin	v8.4s, v8.4s, v17.4s
     82c: 4eb1f529     	fmin	v9.4s, v9.4s, v17.4s
     830: 4eb1f54a     	fmin	v10.4s, v10.4s, v17.4s
     834: 4eb1f56b     	fmin	v11.4s, v11.4s, v17.4s
     838: 4eb1f58c     	fmin	v12.4s, v12.4s, v17.4s
     83c: 4eb1f5ad     	fmin	v13.4s, v13.4s, v17.4s
     840: 4eb1f5ce     	fmin	v14.4s, v14.4s, v17.4s
     844: 4eb1f5ef     	fmin	v15.4s, v15.4s, v17.4s
     848: 4e30f508     	fmax	v8.4s, v8.4s, v16.4s
     84c: 4e30f529     	fmax	v9.4s, v9.4s, v16.4s
     850: 4e30f54a     	fmax	v10.4s, v10.4s, v16.4s
     854: 4e30f56b     	fmax	v11.4s, v11.4s, v16.4s
     858: 4e30f58c     	fmax	v12.4s, v12.4s, v16.4s
     85c: 4e30f5ad     	fmax	v13.4s, v13.4s, v16.4s
     860: 4e30f5ce     	fmax	v14.4s, v14.4s, v16.4s
     864: 4e30f5ef     	fmax	v15.4s, v15.4s, v16.4s

0000000000000868 <label_56>:
     868: f100417f     	cmp	x11, #0x10
     86c: 540006ea     	b.ge	0x948 <label_65>
     870: 361803cb     	tbz	w11, #0x3, 0x8e8 <label_60>
     874: 4c9f7928     	st1	{ v8.4s }, [x9], #16
     878: 4c9f7929     	st1	{ v9.4s }, [x9], #16
     87c: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
     880: 4c9f7b4d     	st1	{ v13.4s }, [x26], #16
     884: 361001cb     	tbz	w11, #0x2, 0x8bc <label_58>
     888: 4c9f792a     	st1	{ v10.4s }, [x9], #16
     88c: 4c9f7b4e     	st1	{ v14.4s }, [x26], #16
     890: 360800eb     	tbz	w11, #0x1, 0x8ac <label_57>
     894: fc00852b     	str	d11, [x9], #0x8
     898: fc00874f     	str	d15, [x26], #0x8
     89c: 3600054b     	tbz	w11, #0x0, 0x944 <label_64>
     8a0: 4d00812b     	st1	{ v11.s }[2], [x9]
     8a4: 4d00834f     	st1	{ v15.s }[2], [x26]
     8a8: 14000027     	b	0x944 <label_64>

00000000000008ac <label_57>:
     8ac: 360004cb     	tbz	w11, #0x0, 0x944 <label_64>
     8b0: bd00012b     	str	s11, [x9]
     8b4: bd00034f     	str	s15, [x26]
     8b8: 14000023     	b	0x944 <label_64>

00000000000008bc <label_58>:
     8bc: 360800eb     	tbz	w11, #0x1, 0x8d8 <label_59>
     8c0: fc00852a     	str	d10, [x9], #0x8
     8c4: fc00874e     	str	d14, [x26], #0x8
     8c8: 360003eb     	tbz	w11, #0x0, 0x944 <label_64>
     8cc: 4d00812a     	st1	{ v10.s }[2], [x9]
     8d0: 4d00834e     	st1	{ v14.s }[2], [x26]
     8d4: 1400001c     	b	0x944 <label_64>

00000000000008d8 <label_59>:
     8d8: 3600036b     	tbz	w11, #0x0, 0x944 <label_64>
     8dc: bd00012a     	str	s10, [x9]
     8e0: bd00034e     	str	s14, [x26]
     8e4: 14000018     	b	0x944 <label_64>

00000000000008e8 <label_60>:
     8e8: 361001cb     	tbz	w11, #0x2, 0x920 <label_62>
     8ec: 4c9f7928     	st1	{ v8.4s }, [x9], #16
     8f0: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
     8f4: 360800eb     	tbz	w11, #0x1, 0x910 <label_61>
     8f8: fc008529     	str	d9, [x9], #0x8
     8fc: fc00874d     	str	d13, [x26], #0x8
     900: 3600022b     	tbz	w11, #0x0, 0x944 <label_64>
     904: 4d008129     	st1	{ v9.s }[2], [x9]
     908: 4d00834d     	st1	{ v13.s }[2], [x26]
     90c: 1400000e     	b	0x944 <label_64>

0000000000000910 <label_61>:
     910: 360001ab     	tbz	w11, #0x0, 0x944 <label_64>
     914: bd000129     	str	s9, [x9]
     918: bd00034d     	str	s13, [x26]
     91c: 1400000a     	b	0x944 <label_64>

0000000000000920 <label_62>:
     920: 360800eb     	tbz	w11, #0x1, 0x93c <label_63>
     924: fc008528     	str	d8, [x9], #0x8
     928: fc00874c     	str	d12, [x26], #0x8
     92c: 360000cb     	tbz	w11, #0x0, 0x944 <label_64>
     930: 4d008128     	st1	{ v8.s }[2], [x9]
     934: 4d00834c     	st1	{ v12.s }[2], [x26]
     938: 14000003     	b	0x944 <label_64>

000000000000093c <label_63>:
     93c: bd000128     	str	s8, [x9]
     940: bd00034c     	str	s12, [x26]

0000000000000944 <label_64>:
     944: 1400000a     	b	0x96c <label_66>

0000000000000948 <label_65>:
     948: 3d800128     	str	q8, [x9]
     94c: 3d800529     	str	q9, [x9, #0x10]
     950: 3d80092a     	str	q10, [x9, #0x20]
     954: 3d800d2b     	str	q11, [x9, #0x30]
     958: 91010129     	add	x9, x9, #0x40
     95c: 3d80034c     	str	q12, [x26]
     960: 3d80074d     	str	q13, [x26, #0x10]
     964: 3d800b4e     	str	q14, [x26, #0x20]
     968: 3d800f4f     	str	q15, [x26, #0x30]

000000000000096c <label_66>:
     96c: f100416b     	subs	x11, x11, #0x10
     970: 54ffd52c     	b.gt	0x414 <label_35>
     974: 14000998     	b	0x2fd4 <label_200>

0000000000000978 <label_67>:
     978: f9400c4b     	ldr	x11, [x2, #0x18]
     97c: f940104a     	ldr	x10, [x2, #0x20]
     980: f9402049     	ldr	x9, [x2, #0x40]

0000000000000984 <label_68>:
     984: b40001ea     	cbz	x10, 0x9c0 <label_69>
     988: 3dc00148     	ldr	q8, [x10]
     98c: 3dc00549     	ldr	q9, [x10, #0x10]
     990: 3dc0094a     	ldr	q10, [x10, #0x20]
     994: 3dc00d4b     	ldr	q11, [x10, #0x30]
     998: 9101014a     	add	x10, x10, #0x40
     99c: 4ea81d0c     	mov	v12.16b, v8.16b
     9a0: 4ea91d2d     	mov	v13.16b, v9.16b
     9a4: 4ea81d10     	mov	v16.16b, v8.16b
     9a8: 4ea91d31     	mov	v17.16b, v9.16b
     9ac: 4eaa1d4e     	mov	v14.16b, v10.16b
     9b0: 4eab1d6f     	mov	v15.16b, v11.16b
     9b4: 4eaa1d52     	mov	v18.16b, v10.16b
     9b8: 4eab1d73     	mov	v19.16b, v11.16b
     9bc: 1400006f     	b	0xb78 <label_80>

00000000000009c0 <label_69>:
     9c0: 36000c43     	tbz	w3, #0x0, 0xb48 <label_79>
     9c4: f9401454     	ldr	x20, [x2, #0x28]
     9c8: f100417f     	cmp	x11, #0x10
     9cc: 8b14093a     	add	x26, x9, x20, lsl #2
     9d0: 8b140b59     	add	x25, x26, x20, lsl #2
     9d4: 54000a0a     	b.ge	0xb14 <label_78>
     9d8: 3618056b     	tbz	w11, #0x3, 0xa84 <label_73>
     9dc: 4cdf7928     	ld1	{ v8.4s }, [x9], #16
     9e0: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
     9e4: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
     9e8: 4cdf7929     	ld1	{ v9.4s }, [x9], #16
     9ec: 4cdf7b4d     	ld1	{ v13.4s }, [x26], #16
     9f0: 4cdf7b31     	ld1	{ v17.4s }, [x25], #16
     9f4: 3610028b     	tbz	w11, #0x2, 0xa44 <label_71>
     9f8: 4cdf792a     	ld1	{ v10.4s }, [x9], #16
     9fc: 4cdf7b4e     	ld1	{ v14.4s }, [x26], #16
     a00: 4cdf7b32     	ld1	{ v18.4s }, [x25], #16
     a04: 3608014b     	tbz	w11, #0x1, 0xa2c <label_70>
     a08: fc40852b     	ldr	d11, [x9], #0x8
     a0c: fc40874f     	ldr	d15, [x26], #0x8
     a10: d2800714     	mov	x20, #0x38              // =56
     a14: fc408733     	ldr	d19, [x25], #0x8
     a18: 360007ab     	tbz	w11, #0x0, 0xb0c <label_77>
     a1c: 4d40812b     	ld1	{ v11.s }[2], [x9]
     a20: 4d40834f     	ld1	{ v15.s }[2], [x26]
     a24: 4d408333     	ld1	{ v19.s }[2], [x25]
     a28: 14000039     	b	0xb0c <label_77>

0000000000000a2c <label_70>:
     a2c: d2800614     	mov	x20, #0x30              // =48
     a30: 360006eb     	tbz	w11, #0x0, 0xb0c <label_77>
     a34: bd40012b     	ldr	s11, [x9]
     a38: bd40034f     	ldr	s15, [x26]
     a3c: bd400333     	ldr	s19, [x25]
     a40: 14000033     	b	0xb0c <label_77>

0000000000000a44 <label_71>:
     a44: 3608014b     	tbz	w11, #0x1, 0xa6c <label_72>
     a48: fc40852a     	ldr	d10, [x9], #0x8
     a4c: fc40874e     	ldr	d14, [x26], #0x8
     a50: d2800514     	mov	x20, #0x28              // =40
     a54: fc408732     	ldr	d18, [x25], #0x8
     a58: 360005ab     	tbz	w11, #0x0, 0xb0c <label_77>
     a5c: 4d40812a     	ld1	{ v10.s }[2], [x9]
     a60: 4d40834e     	ld1	{ v14.s }[2], [x26]
     a64: 4d408332     	ld1	{ v18.s }[2], [x25]
     a68: 14000029     	b	0xb0c <label_77>

0000000000000a6c <label_72>:
     a6c: d2800414     	mov	x20, #0x20              // =32
     a70: 360004eb     	tbz	w11, #0x0, 0xb0c <label_77>
     a74: bd40012a     	ldr	s10, [x9]
     a78: bd40034e     	ldr	s14, [x26]
     a7c: bd400332     	ldr	s18, [x25]
     a80: 14000023     	b	0xb0c <label_77>

0000000000000a84 <label_73>:
     a84: 3610028b     	tbz	w11, #0x2, 0xad4 <label_75>
     a88: 4cdf7928     	ld1	{ v8.4s }, [x9], #16
     a8c: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
     a90: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
     a94: 3608014b     	tbz	w11, #0x1, 0xabc <label_74>
     a98: fc408529     	ldr	d9, [x9], #0x8
     a9c: fc40874d     	ldr	d13, [x26], #0x8
     aa0: d2800314     	mov	x20, #0x18              // =24
     aa4: fc408731     	ldr	d17, [x25], #0x8
     aa8: 3600032b     	tbz	w11, #0x0, 0xb0c <label_77>
     aac: 4d408129     	ld1	{ v9.s }[2], [x9]
     ab0: 4d40834d     	ld1	{ v13.s }[2], [x26]
     ab4: 4d408331     	ld1	{ v17.s }[2], [x25]
     ab8: 14000015     	b	0xb0c <label_77>

0000000000000abc <label_74>:
     abc: d2800214     	mov	x20, #0x10              // =16
     ac0: 3600026b     	tbz	w11, #0x0, 0xb0c <label_77>
     ac4: bd400129     	ldr	s9, [x9]
     ac8: bd40034d     	ldr	s13, [x26]
     acc: bd400331     	ldr	s17, [x25]
     ad0: 1400000f     	b	0xb0c <label_77>

0000000000000ad4 <label_75>:
     ad4: 3608014b     	tbz	w11, #0x1, 0xafc <label_76>
     ad8: fc408528     	ldr	d8, [x9], #0x8
     adc: fc40874c     	ldr	d12, [x26], #0x8
     ae0: d2800114     	mov	x20, #0x8               // =8
     ae4: fc408730     	ldr	d16, [x25], #0x8
     ae8: 3600012b     	tbz	w11, #0x0, 0xb0c <label_77>
     aec: 4d408128     	ld1	{ v8.s }[2], [x9]
     af0: 4d40834c     	ld1	{ v12.s }[2], [x26]
     af4: 4d408330     	ld1	{ v16.s }[2], [x25]
     af8: 14000005     	b	0xb0c <label_77>

0000000000000afc <label_76>:
     afc: bd400128     	ldr	s8, [x9]
     b00: bd40034c     	ldr	s12, [x26]
     b04: d2800014     	mov	x20, #0x0               // =0
     b08: bd400330     	ldr	s16, [x25]

0000000000000b0c <label_77>:
     b0c: cb140129     	sub	x9, x9, x20
     b10: 1400001a     	b	0xb78 <label_80>

0000000000000b14 <label_78>:
     b14: 3dc00128     	ldr	q8, [x9]
     b18: 3dc00529     	ldr	q9, [x9, #0x10]
     b1c: 3dc0092a     	ldr	q10, [x9, #0x20]
     b20: 3dc00d2b     	ldr	q11, [x9, #0x30]
     b24: 3dc0034c     	ldr	q12, [x26]
     b28: 3dc0074d     	ldr	q13, [x26, #0x10]
     b2c: 3dc00b4e     	ldr	q14, [x26, #0x20]
     b30: 3dc00f4f     	ldr	q15, [x26, #0x30]
     b34: 3dc00330     	ldr	q16, [x25]
     b38: 3dc00731     	ldr	q17, [x25, #0x10]
     b3c: 3dc00b32     	ldr	q18, [x25, #0x20]
     b40: 3dc00f33     	ldr	q19, [x25, #0x30]
     b44: 1400000d     	b	0xb78 <label_80>

0000000000000b48 <label_79>:
     b48: 4f00e408     	movi	v8.16b, #0x0
     b4c: 4f00e409     	movi	v9.16b, #0x0
     b50: 4f00e40a     	movi	v10.16b, #0x0
     b54: 4f00e40b     	movi	v11.16b, #0x0
     b58: 4f00e40c     	movi	v12.16b, #0x0
     b5c: 4f00e40d     	movi	v13.16b, #0x0
     b60: 4f00e40e     	movi	v14.16b, #0x0
     b64: 4f00e40f     	movi	v15.16b, #0x0
     b68: 4f00e410     	movi	v16.16b, #0x0
     b6c: 4f00e411     	movi	v17.16b, #0x0
     b70: 4f00e412     	movi	v18.16b, #0x0
     b74: 4f00e413     	movi	v19.16b, #0x0

0000000000000b78 <label_80>:
     b78: d280001c     	mov	x28, #0x0               // =0

0000000000000b7c <label_81>:
     b7c: f9400854     	ldr	x20, [x2, #0x10]
     b80: f9401c55     	ldr	x21, [x2, #0x38]
     b84: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
     b88: 36180183     	tbz	w3, #0x3, 0xbb8 <label_82>
     b8c: f87c7814     	ldr	x20, [x0, x28, lsl #3]
     b90: 8b150e94     	add	x20, x20, x21, lsl #3
     b94: f940029a     	ldr	x26, [x20]
     b98: f9400699     	ldr	x25, [x20, #0x8]
     b9c: f9400a98     	ldr	x24, [x20, #0x10]
     ba0: b500013c     	cbnz	x28, 0xbc4 <label_83>
     ba4: f9401854     	ldr	x20, [x2, #0x30]
     ba8: 8b140b5a     	add	x26, x26, x20, lsl #2
     bac: 8b140b39     	add	x25, x25, x20, lsl #2
     bb0: 8b140b18     	add	x24, x24, x20, lsl #2
     bb4: 14000004     	b	0xbc4 <label_83>

0000000000000bb8 <label_82>:
     bb8: aa0003fa     	mov	x26, x0
     bbc: 8b150b59     	add	x25, x26, x21, lsl #2
     bc0: 8b150b38     	add	x24, x25, x21, lsl #2

0000000000000bc4 <label_83>:
     bc4: f100137f     	cmp	x27, #0x4
     bc8: 5400136b     	b.lt	0xe34 <label_86>
     bcc: 3dc00340     	ldr	q0, [x26]
     bd0: 3dc00321     	ldr	q1, [x25]
     bd4: f100237f     	cmp	x27, #0x8
     bd8: 3dc00302     	ldr	q2, [x24]
     bdc: 3dc00146     	ldr	q6, [x10]
     be0: 3dc00547     	ldr	q7, [x10, #0x10]
     be4: 540009cb     	b.lt	0xd1c <label_85>

0000000000000be8 <label_84>:
     be8: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     bec: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
     bf0: d100137b     	sub	x27, x27, #0x4
     bf4: 9100435a     	add	x26, x26, #0x10
     bf8: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
     bfc: 3dc00946     	ldr	q6, [x10, #0x20]
     c00: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     c04: 91004339     	add	x25, x25, #0x10
     c08: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
     c0c: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
     c10: 3dc00d47     	ldr	q7, [x10, #0x30]
     c14: 91004318     	add	x24, x24, #0x10
     c18: f100237f     	cmp	x27, #0x8
     c1c: f9804340     	prfm	pldl1keep, [x26, #0x80]
     c20: f9804320     	prfm	pldl1keep, [x25, #0x80]
     c24: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     c28: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
     c2c: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
     c30: 3dc01146     	ldr	q6, [x10, #0x40]
     c34: f9804300     	prfm	pldl1keep, [x24, #0x80]
     c38: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     c3c: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
     c40: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
     c44: 3dc01547     	ldr	q7, [x10, #0x50]
     c48: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
     c4c: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
     c50: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
     c54: 3dc01946     	ldr	q6, [x10, #0x60]
     c58: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
     c5c: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
     c60: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
     c64: 3dc01d47     	ldr	q7, [x10, #0x70]
     c68: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
     c6c: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
     c70: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
     c74: 3dc02146     	ldr	q6, [x10, #0x80]
     c78: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
     c7c: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
     c80: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
     c84: 3dc02547     	ldr	q7, [x10, #0x90]
     c88: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
     c8c: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
     c90: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
     c94: 3dc02946     	ldr	q6, [x10, #0xa0]
     c98: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
     c9c: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
     ca0: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
     ca4: 3dc02d47     	ldr	q7, [x10, #0xb0]
     ca8: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
     cac: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
     cb0: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
     cb4: 3dc03146     	ldr	q6, [x10, #0xc0]
     cb8: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
     cbc: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
     cc0: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
     cc4: 3dc03547     	ldr	q7, [x10, #0xd0]
     cc8: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
     ccc: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
     cd0: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
     cd4: 3dc03946     	ldr	q6, [x10, #0xe0]
     cd8: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
     cdc: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
     ce0: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
     ce4: 3dc03d47     	ldr	q7, [x10, #0xf0]
     ce8: 9104014a     	add	x10, x10, #0x100
     cec: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
     cf0: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
     cf4: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
     cf8: 3dc00146     	ldr	q6, [x10]
     cfc: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
     d00: 3dc00340     	ldr	q0, [x26]
     d04: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
     d08: 3dc00321     	ldr	q1, [x25]
     d0c: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]
     d10: 3dc00302     	ldr	q2, [x24]
     d14: 3dc00547     	ldr	q7, [x10, #0x10]
     d18: 54fff68a     	b.ge	0xbe8 <label_84>

0000000000000d1c <label_85>:
     d1c: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     d20: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
     d24: 9100435a     	add	x26, x26, #0x10
     d28: 91004339     	add	x25, x25, #0x10
     d2c: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
     d30: 3dc00946     	ldr	q6, [x10, #0x20]
     d34: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     d38: 91004318     	add	x24, x24, #0x10
     d3c: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
     d40: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
     d44: 3dc00d47     	ldr	q7, [x10, #0x30]
     d48: d100137b     	sub	x27, x27, #0x4
     d4c: f9804340     	prfm	pldl1keep, [x26, #0x80]
     d50: f9804320     	prfm	pldl1keep, [x25, #0x80]
     d54: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     d58: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
     d5c: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
     d60: 3dc01146     	ldr	q6, [x10, #0x40]
     d64: f9804300     	prfm	pldl1keep, [x24, #0x80]
     d68: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     d6c: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
     d70: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
     d74: 3dc01547     	ldr	q7, [x10, #0x50]
     d78: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
     d7c: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
     d80: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
     d84: 3dc01946     	ldr	q6, [x10, #0x60]
     d88: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
     d8c: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
     d90: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
     d94: 3dc01d47     	ldr	q7, [x10, #0x70]
     d98: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
     d9c: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
     da0: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
     da4: 3dc02146     	ldr	q6, [x10, #0x80]
     da8: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
     dac: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
     db0: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
     db4: 3dc02547     	ldr	q7, [x10, #0x90]
     db8: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
     dbc: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
     dc0: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
     dc4: 3dc02946     	ldr	q6, [x10, #0xa0]
     dc8: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
     dcc: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
     dd0: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
     dd4: 3dc02d47     	ldr	q7, [x10, #0xb0]
     dd8: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
     ddc: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
     de0: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
     de4: 3dc03146     	ldr	q6, [x10, #0xc0]
     de8: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
     dec: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
     df0: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
     df4: 3dc03547     	ldr	q7, [x10, #0xd0]
     df8: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
     dfc: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
     e00: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
     e04: 3dc03946     	ldr	q6, [x10, #0xe0]
     e08: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
     e0c: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
     e10: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
     e14: 3dc03d47     	ldr	q7, [x10, #0xf0]
     e18: 9104014a     	add	x10, x10, #0x100
     e1c: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
     e20: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
     e24: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
     e28: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
     e2c: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
     e30: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]

0000000000000e34 <label_86>:
     e34: b40002fb     	cbz	x27, 0xe90 <label_88>

0000000000000e38 <label_87>:
     e38: bc404740     	ldr	s0, [x26], #0x4
     e3c: bc404721     	ldr	s1, [x25], #0x4
     e40: d100077b     	sub	x27, x27, #0x1
     e44: bc404702     	ldr	s2, [x24], #0x4
     e48: 3dc00146     	ldr	q6, [x10]
     e4c: 3dc00547     	ldr	q7, [x10, #0x10]
     e50: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
     e54: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
     e58: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
     e5c: 3dc00946     	ldr	q6, [x10, #0x20]
     e60: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
     e64: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
     e68: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
     e6c: 3dc00d47     	ldr	q7, [x10, #0x30]
     e70: 9101014a     	add	x10, x10, #0x40
     e74: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
     e78: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
     e7c: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
     e80: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
     e84: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
     e88: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
     e8c: b5fffd7b     	cbnz	x27, 0xe38 <label_87>

0000000000000e90 <label_88>:
     e90: b9400854     	ldr	w20, [x2, #0x8]
     e94: 9100079c     	add	x28, x28, #0x1
     e98: eb14039f     	cmp	x28, x20
     e9c: 54ffe701     	b.ne	0xb7c <label_81>
     ea0: f9401454     	ldr	x20, [x2, #0x28]
     ea4: f9800130     	prfm	pstl1keep, [x9]
     ea8: 8b14093a     	add	x26, x9, x20, lsl #2
     eac: f9800350     	prfm	pstl1keep, [x26]
     eb0: 8b140b59     	add	x25, x26, x20, lsl #2
     eb4: f9800330     	prfm	pstl1keep, [x25]
     eb8: 360803a3     	tbz	w3, #0x1, 0xf2c <label_89>
     ebc: 91000055     	add	x21, x2, #0x0
     ec0: 91001054     	add	x20, x2, #0x4
     ec4: 4d40cab5     	ld1r	{ v21.4s }, [x21]
     ec8: 4d40ca94     	ld1r	{ v20.4s }, [x20]
     ecc: 4eb5f508     	fmin	v8.4s, v8.4s, v21.4s
     ed0: 4eb5f529     	fmin	v9.4s, v9.4s, v21.4s
     ed4: 4eb5f54a     	fmin	v10.4s, v10.4s, v21.4s
     ed8: 4eb5f56b     	fmin	v11.4s, v11.4s, v21.4s
     edc: 4eb5f58c     	fmin	v12.4s, v12.4s, v21.4s
     ee0: 4eb5f5ad     	fmin	v13.4s, v13.4s, v21.4s
     ee4: 4eb5f5ce     	fmin	v14.4s, v14.4s, v21.4s
     ee8: 4eb5f5ef     	fmin	v15.4s, v15.4s, v21.4s
     eec: 4eb5f610     	fmin	v16.4s, v16.4s, v21.4s
     ef0: 4eb5f631     	fmin	v17.4s, v17.4s, v21.4s
     ef4: 4eb5f652     	fmin	v18.4s, v18.4s, v21.4s
     ef8: 4eb5f673     	fmin	v19.4s, v19.4s, v21.4s
     efc: 4e34f508     	fmax	v8.4s, v8.4s, v20.4s
     f00: 4e34f529     	fmax	v9.4s, v9.4s, v20.4s
     f04: 4e34f54a     	fmax	v10.4s, v10.4s, v20.4s
     f08: 4e34f56b     	fmax	v11.4s, v11.4s, v20.4s
     f0c: 4e34f58c     	fmax	v12.4s, v12.4s, v20.4s
     f10: 4e34f5ad     	fmax	v13.4s, v13.4s, v20.4s
     f14: 4e34f5ce     	fmax	v14.4s, v14.4s, v20.4s
     f18: 4e34f5ef     	fmax	v15.4s, v15.4s, v20.4s
     f1c: 4e34f610     	fmax	v16.4s, v16.4s, v20.4s
     f20: 4e34f631     	fmax	v17.4s, v17.4s, v20.4s
     f24: 4e34f652     	fmax	v18.4s, v18.4s, v20.4s
     f28: 4e34f673     	fmax	v19.4s, v19.4s, v20.4s

0000000000000f2c <label_89>:
     f2c: f100417f     	cmp	x11, #0x10
     f30: 540008ea     	b.ge	0x104c <label_98>
     f34: 361804eb     	tbz	w11, #0x3, 0xfd0 <label_93>
     f38: 4c9f7928     	st1	{ v8.4s }, [x9], #16
     f3c: 4c9f7929     	st1	{ v9.4s }, [x9], #16
     f40: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
     f44: 4c9f7b4d     	st1	{ v13.4s }, [x26], #16
     f48: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
     f4c: 4c9f7b31     	st1	{ v17.4s }, [x25], #16
     f50: 3610024b     	tbz	w11, #0x2, 0xf98 <label_91>
     f54: 4c9f792a     	st1	{ v10.4s }, [x9], #16
     f58: 4c9f7b4e     	st1	{ v14.4s }, [x26], #16
     f5c: 4c9f7b32     	st1	{ v18.4s }, [x25], #16
     f60: 3608012b     	tbz	w11, #0x1, 0xf84 <label_90>
     f64: fc00852b     	str	d11, [x9], #0x8
     f68: fc00874f     	str	d15, [x26], #0x8
     f6c: fc008733     	str	d19, [x25], #0x8
     f70: 360006cb     	tbz	w11, #0x0, 0x1048 <label_97>
     f74: 4d00812b     	st1	{ v11.s }[2], [x9]
     f78: 4d00834f     	st1	{ v15.s }[2], [x26]
     f7c: 4d008333     	st1	{ v19.s }[2], [x25]
     f80: 14000032     	b	0x1048 <label_97>

0000000000000f84 <label_90>:
     f84: 3600062b     	tbz	w11, #0x0, 0x1048 <label_97>
     f88: bd00012b     	str	s11, [x9]
     f8c: bd00034f     	str	s15, [x26]
     f90: bd000333     	str	s19, [x25]
     f94: 1400002d     	b	0x1048 <label_97>

0000000000000f98 <label_91>:
     f98: 3608012b     	tbz	w11, #0x1, 0xfbc <label_92>
     f9c: fc00852a     	str	d10, [x9], #0x8
     fa0: fc00874e     	str	d14, [x26], #0x8
     fa4: fc008732     	str	d18, [x25], #0x8
     fa8: 3600050b     	tbz	w11, #0x0, 0x1048 <label_97>
     fac: 4d00812a     	st1	{ v10.s }[2], [x9]
     fb0: 4d00834e     	st1	{ v14.s }[2], [x26]
     fb4: 4d008332     	st1	{ v18.s }[2], [x25]
     fb8: 14000024     	b	0x1048 <label_97>

0000000000000fbc <label_92>:
     fbc: 3600046b     	tbz	w11, #0x0, 0x1048 <label_97>
     fc0: bd00012a     	str	s10, [x9]
     fc4: bd00034e     	str	s14, [x26]
     fc8: bd000332     	str	s18, [x25]
     fcc: 1400001f     	b	0x1048 <label_97>

0000000000000fd0 <label_93>:
     fd0: 3610024b     	tbz	w11, #0x2, 0x1018 <label_95>
     fd4: 4c9f7928     	st1	{ v8.4s }, [x9], #16
     fd8: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
     fdc: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
     fe0: 3608012b     	tbz	w11, #0x1, 0x1004 <label_94>
     fe4: fc008529     	str	d9, [x9], #0x8
     fe8: fc00874d     	str	d13, [x26], #0x8
     fec: fc008731     	str	d17, [x25], #0x8
     ff0: 360002cb     	tbz	w11, #0x0, 0x1048 <label_97>
     ff4: 4d008129     	st1	{ v9.s }[2], [x9]
     ff8: 4d00834d     	st1	{ v13.s }[2], [x26]
     ffc: 4d008331     	st1	{ v17.s }[2], [x25]
    1000: 14000012     	b	0x1048 <label_97>

0000000000001004 <label_94>:
    1004: 3600022b     	tbz	w11, #0x0, 0x1048 <label_97>
    1008: bd000129     	str	s9, [x9]
    100c: bd00034d     	str	s13, [x26]
    1010: bd000331     	str	s17, [x25]
    1014: 1400000d     	b	0x1048 <label_97>

0000000000001018 <label_95>:
    1018: 3608012b     	tbz	w11, #0x1, 0x103c <label_96>
    101c: fc008528     	str	d8, [x9], #0x8
    1020: fc00874c     	str	d12, [x26], #0x8
    1024: fc008730     	str	d16, [x25], #0x8
    1028: 3600010b     	tbz	w11, #0x0, 0x1048 <label_97>
    102c: 4d008128     	st1	{ v8.s }[2], [x9]
    1030: 4d00834c     	st1	{ v12.s }[2], [x26]
    1034: 4d008330     	st1	{ v16.s }[2], [x25]
    1038: 14000004     	b	0x1048 <label_97>

000000000000103c <label_96>:
    103c: bd000128     	str	s8, [x9]
    1040: bd00034c     	str	s12, [x26]
    1044: bd000330     	str	s16, [x25]

0000000000001048 <label_97>:
    1048: 1400000e     	b	0x1080 <label_99>

000000000000104c <label_98>:
    104c: 3d800128     	str	q8, [x9]
    1050: 3d800529     	str	q9, [x9, #0x10]
    1054: 3d80092a     	str	q10, [x9, #0x20]
    1058: 3d800d2b     	str	q11, [x9, #0x30]
    105c: 91010129     	add	x9, x9, #0x40
    1060: 3d80034c     	str	q12, [x26]
    1064: 3d80074d     	str	q13, [x26, #0x10]
    1068: 3d800b4e     	str	q14, [x26, #0x20]
    106c: 3d800f4f     	str	q15, [x26, #0x30]
    1070: 3d800330     	str	q16, [x25]
    1074: 3d800731     	str	q17, [x25, #0x10]
    1078: 3d800b32     	str	q18, [x25, #0x20]
    107c: 3d800f33     	str	q19, [x25, #0x30]

0000000000001080 <label_99>:
    1080: f100416b     	subs	x11, x11, #0x10
    1084: 54ffc80c     	b.gt	0x984 <label_68>
    1088: 140007d3     	b	0x2fd4 <label_200>

000000000000108c <label_100>:
    108c: f9400c4b     	ldr	x11, [x2, #0x18]
    1090: f940104a     	ldr	x10, [x2, #0x20]
    1094: f9402049     	ldr	x9, [x2, #0x40]

0000000000001098 <label_101>:
    1098: b400026a     	cbz	x10, 0x10e4 <label_102>
    109c: 3dc00148     	ldr	q8, [x10]
    10a0: 3dc00549     	ldr	q9, [x10, #0x10]
    10a4: 3dc0094a     	ldr	q10, [x10, #0x20]
    10a8: 3dc00d4b     	ldr	q11, [x10, #0x30]
    10ac: 9101014a     	add	x10, x10, #0x40
    10b0: 4ea81d0c     	mov	v12.16b, v8.16b
    10b4: 4ea91d2d     	mov	v13.16b, v9.16b
    10b8: 4ea81d10     	mov	v16.16b, v8.16b
    10bc: 4ea91d31     	mov	v17.16b, v9.16b
    10c0: 4ea81d14     	mov	v20.16b, v8.16b
    10c4: 4eaa1d4e     	mov	v14.16b, v10.16b
    10c8: 4eab1d6f     	mov	v15.16b, v11.16b
    10cc: 4eaa1d52     	mov	v18.16b, v10.16b
    10d0: 4eab1d73     	mov	v19.16b, v11.16b
    10d4: 4ea91d35     	mov	v21.16b, v9.16b
    10d8: 4eaa1d56     	mov	v22.16b, v10.16b
    10dc: 4eab1d77     	mov	v23.16b, v11.16b
    10e0: 14000088     	b	0x1300 <label_113>

00000000000010e4 <label_102>:
    10e4: 36000ee3     	tbz	w3, #0x0, 0x12c0 <label_112>
    10e8: f9401454     	ldr	x20, [x2, #0x28]
    10ec: f100417f     	cmp	x11, #0x10
    10f0: 8b14093a     	add	x26, x9, x20, lsl #2
    10f4: 8b140b59     	add	x25, x26, x20, lsl #2
    10f8: 8b140b38     	add	x24, x25, x20, lsl #2
    10fc: 54000c0a     	b.ge	0x127c <label_111>
    1100: 3618068b     	tbz	w11, #0x3, 0x11d0 <label_106>
    1104: 4cdf7928     	ld1	{ v8.4s }, [x9], #16
    1108: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
    110c: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
    1110: 4cdf7b14     	ld1	{ v20.4s }, [x24], #16
    1114: 4cdf7929     	ld1	{ v9.4s }, [x9], #16
    1118: 4cdf7b4d     	ld1	{ v13.4s }, [x26], #16
    111c: 4cdf7b31     	ld1	{ v17.4s }, [x25], #16
    1120: 4cdf7b15     	ld1	{ v21.4s }, [x24], #16
    1124: 3610030b     	tbz	w11, #0x2, 0x1184 <label_104>
    1128: 4cdf792a     	ld1	{ v10.4s }, [x9], #16
    112c: 4cdf7b4e     	ld1	{ v14.4s }, [x26], #16
    1130: 4cdf7b32     	ld1	{ v18.4s }, [x25], #16
    1134: 4cdf7b16     	ld1	{ v22.4s }, [x24], #16
    1138: 3608018b     	tbz	w11, #0x1, 0x1168 <label_103>
    113c: fc40852b     	ldr	d11, [x9], #0x8
    1140: fc40874f     	ldr	d15, [x26], #0x8
    1144: d2800714     	mov	x20, #0x38              // =56
    1148: fc408733     	ldr	d19, [x25], #0x8
    114c: fc408717     	ldr	d23, [x24], #0x8
    1150: 3600092b     	tbz	w11, #0x0, 0x1274 <label_110>
    1154: 4d40812b     	ld1	{ v11.s }[2], [x9]
    1158: 4d40834f     	ld1	{ v15.s }[2], [x26]
    115c: 4d408333     	ld1	{ v19.s }[2], [x25]
    1160: 4d408317     	ld1	{ v23.s }[2], [x24]
    1164: 14000044     	b	0x1274 <label_110>

0000000000001168 <label_103>:
    1168: d2800614     	mov	x20, #0x30              // =48
    116c: 3600084b     	tbz	w11, #0x0, 0x1274 <label_110>
    1170: bd40012b     	ldr	s11, [x9]
    1174: bd40034f     	ldr	s15, [x26]
    1178: bd400333     	ldr	s19, [x25]
    117c: bd400317     	ldr	s23, [x24]
    1180: 1400003d     	b	0x1274 <label_110>

0000000000001184 <label_104>:
    1184: 3608018b     	tbz	w11, #0x1, 0x11b4 <label_105>
    1188: fc40852a     	ldr	d10, [x9], #0x8
    118c: fc40874e     	ldr	d14, [x26], #0x8
    1190: d2800514     	mov	x20, #0x28              // =40
    1194: fc408732     	ldr	d18, [x25], #0x8
    1198: fc408716     	ldr	d22, [x24], #0x8
    119c: 360006cb     	tbz	w11, #0x0, 0x1274 <label_110>
    11a0: 4d40812a     	ld1	{ v10.s }[2], [x9]
    11a4: 4d40834e     	ld1	{ v14.s }[2], [x26]
    11a8: 4d408332     	ld1	{ v18.s }[2], [x25]
    11ac: 4d408316     	ld1	{ v22.s }[2], [x24]
    11b0: 14000031     	b	0x1274 <label_110>

00000000000011b4 <label_105>:
    11b4: d2800414     	mov	x20, #0x20              // =32
    11b8: 360005eb     	tbz	w11, #0x0, 0x1274 <label_110>
    11bc: bd40012a     	ldr	s10, [x9]
    11c0: bd40034e     	ldr	s14, [x26]
    11c4: bd400332     	ldr	s18, [x25]
    11c8: bd400316     	ldr	s22, [x24]
    11cc: 1400002a     	b	0x1274 <label_110>

00000000000011d0 <label_106>:
    11d0: 3610030b     	tbz	w11, #0x2, 0x1230 <label_108>
    11d4: 4cdf7928     	ld1	{ v8.4s }, [x9], #16
    11d8: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
    11dc: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
    11e0: 4cdf7b14     	ld1	{ v20.4s }, [x24], #16
    11e4: 3608018b     	tbz	w11, #0x1, 0x1214 <label_107>
    11e8: fc408529     	ldr	d9, [x9], #0x8
    11ec: fc40874d     	ldr	d13, [x26], #0x8
    11f0: d2800314     	mov	x20, #0x18              // =24
    11f4: fc408731     	ldr	d17, [x25], #0x8
    11f8: fc408715     	ldr	d21, [x24], #0x8
    11fc: 360003cb     	tbz	w11, #0x0, 0x1274 <label_110>
    1200: 4d408129     	ld1	{ v9.s }[2], [x9]
    1204: 4d40834d     	ld1	{ v13.s }[2], [x26]
    1208: 4d408331     	ld1	{ v17.s }[2], [x25]
    120c: 4d408315     	ld1	{ v21.s }[2], [x24]
    1210: 14000019     	b	0x1274 <label_110>

0000000000001214 <label_107>:
    1214: d2800214     	mov	x20, #0x10              // =16
    1218: 360002eb     	tbz	w11, #0x0, 0x1274 <label_110>
    121c: bd400129     	ldr	s9, [x9]
    1220: bd40034d     	ldr	s13, [x26]
    1224: bd400331     	ldr	s17, [x25]
    1228: bd400315     	ldr	s21, [x24]
    122c: 14000012     	b	0x1274 <label_110>

0000000000001230 <label_108>:
    1230: 3608018b     	tbz	w11, #0x1, 0x1260 <label_109>
    1234: fc408528     	ldr	d8, [x9], #0x8
    1238: fc40874c     	ldr	d12, [x26], #0x8
    123c: d2800114     	mov	x20, #0x8               // =8
    1240: fc408730     	ldr	d16, [x25], #0x8
    1244: fc408714     	ldr	d20, [x24], #0x8
    1248: 3600016b     	tbz	w11, #0x0, 0x1274 <label_110>
    124c: 4d408128     	ld1	{ v8.s }[2], [x9]
    1250: 4d40834c     	ld1	{ v12.s }[2], [x26]
    1254: 4d408330     	ld1	{ v16.s }[2], [x25]
    1258: 4d408314     	ld1	{ v20.s }[2], [x24]
    125c: 14000006     	b	0x1274 <label_110>

0000000000001260 <label_109>:
    1260: bd400128     	ldr	s8, [x9]
    1264: bd40034c     	ldr	s12, [x26]
    1268: d2800014     	mov	x20, #0x0               // =0
    126c: bd400330     	ldr	s16, [x25]
    1270: bd400314     	ldr	s20, [x24]

0000000000001274 <label_110>:
    1274: cb140129     	sub	x9, x9, x20
    1278: 14000022     	b	0x1300 <label_113>

000000000000127c <label_111>:
    127c: 3dc00128     	ldr	q8, [x9]
    1280: 3dc00529     	ldr	q9, [x9, #0x10]
    1284: 3dc0092a     	ldr	q10, [x9, #0x20]
    1288: 3dc00d2b     	ldr	q11, [x9, #0x30]
    128c: 3dc0034c     	ldr	q12, [x26]
    1290: 3dc0074d     	ldr	q13, [x26, #0x10]
    1294: 3dc00b4e     	ldr	q14, [x26, #0x20]
    1298: 3dc00f4f     	ldr	q15, [x26, #0x30]
    129c: 3dc00330     	ldr	q16, [x25]
    12a0: 3dc00731     	ldr	q17, [x25, #0x10]
    12a4: 3dc00b32     	ldr	q18, [x25, #0x20]
    12a8: 3dc00f33     	ldr	q19, [x25, #0x30]
    12ac: 3dc00314     	ldr	q20, [x24]
    12b0: 3dc00715     	ldr	q21, [x24, #0x10]
    12b4: 3dc00b16     	ldr	q22, [x24, #0x20]
    12b8: 3dc00f17     	ldr	q23, [x24, #0x30]
    12bc: 14000011     	b	0x1300 <label_113>

00000000000012c0 <label_112>:
    12c0: 4f00e408     	movi	v8.16b, #0x0
    12c4: 4f00e409     	movi	v9.16b, #0x0
    12c8: 4f00e40a     	movi	v10.16b, #0x0
    12cc: 4f00e40b     	movi	v11.16b, #0x0
    12d0: 4f00e40c     	movi	v12.16b, #0x0
    12d4: 4f00e40d     	movi	v13.16b, #0x0
    12d8: 4f00e40e     	movi	v14.16b, #0x0
    12dc: 4f00e40f     	movi	v15.16b, #0x0
    12e0: 4f00e410     	movi	v16.16b, #0x0
    12e4: 4f00e411     	movi	v17.16b, #0x0
    12e8: 4f00e412     	movi	v18.16b, #0x0
    12ec: 4f00e413     	movi	v19.16b, #0x0
    12f0: 4f00e414     	movi	v20.16b, #0x0
    12f4: 4f00e415     	movi	v21.16b, #0x0
    12f8: 4f00e416     	movi	v22.16b, #0x0
    12fc: 4f00e417     	movi	v23.16b, #0x0

0000000000001300 <label_113>:
    1300: d280001c     	mov	x28, #0x0               // =0

0000000000001304 <label_114>:
    1304: f9400854     	ldr	x20, [x2, #0x10]
    1308: f9401c55     	ldr	x21, [x2, #0x38]
    130c: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
    1310: 361801c3     	tbz	w3, #0x3, 0x1348 <label_115>
    1314: f87c7814     	ldr	x20, [x0, x28, lsl #3]
    1318: 8b150e94     	add	x20, x20, x21, lsl #3
    131c: f940029a     	ldr	x26, [x20]
    1320: f9400699     	ldr	x25, [x20, #0x8]
    1324: f9400a98     	ldr	x24, [x20, #0x10]
    1328: f9400e97     	ldr	x23, [x20, #0x18]
    132c: b500017c     	cbnz	x28, 0x1358 <label_116>
    1330: f9401854     	ldr	x20, [x2, #0x30]
    1334: 8b140b5a     	add	x26, x26, x20, lsl #2
    1338: 8b140b39     	add	x25, x25, x20, lsl #2
    133c: 8b140b18     	add	x24, x24, x20, lsl #2
    1340: 8b140af7     	add	x23, x23, x20, lsl #2
    1344: 14000005     	b	0x1358 <label_116>

0000000000001348 <label_115>:
    1348: aa0003fa     	mov	x26, x0
    134c: 8b150b59     	add	x25, x26, x21, lsl #2
    1350: 8b150b38     	add	x24, x25, x21, lsl #2
    1354: 8b150b17     	add	x23, x24, x21, lsl #2

0000000000001358 <label_116>:
    1358: f100137f     	cmp	x27, #0x4
    135c: 5400182b     	b.lt	0x1660 <label_119>
    1360: 3dc00340     	ldr	q0, [x26]
    1364: 3dc00321     	ldr	q1, [x25]
    1368: f100237f     	cmp	x27, #0x8
    136c: 3dc00302     	ldr	q2, [x24]
    1370: 3dc002e3     	ldr	q3, [x23]
    1374: 3dc00146     	ldr	q6, [x10]
    1378: 3dc00547     	ldr	q7, [x10, #0x10]
    137c: 54000c2b     	b.lt	0x1500 <label_118>

0000000000001380 <label_117>:
    1380: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    1384: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    1388: d100137b     	sub	x27, x27, #0x4
    138c: 9100435a     	add	x26, x26, #0x10
    1390: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    1394: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    1398: 3dc00946     	ldr	q6, [x10, #0x20]
    139c: 91004339     	add	x25, x25, #0x10
    13a0: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    13a4: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    13a8: 91004318     	add	x24, x24, #0x10
    13ac: 910042f7     	add	x23, x23, #0x10
    13b0: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    13b4: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    13b8: 3dc00d47     	ldr	q7, [x10, #0x30]
    13bc: f100237f     	cmp	x27, #0x8
    13c0: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    13c4: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    13c8: f9804340     	prfm	pldl1keep, [x26, #0x80]
    13cc: f9804320     	prfm	pldl1keep, [x25, #0x80]
    13d0: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    13d4: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    13d8: 3dc01146     	ldr	q6, [x10, #0x40]
    13dc: f9804300     	prfm	pldl1keep, [x24, #0x80]
    13e0: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    13e4: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    13e8: f98042e0     	prfm	pldl1keep, [x23, #0x80]
    13ec: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    13f0: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    13f4: 3dc01547     	ldr	q7, [x10, #0x50]
    13f8: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
    13fc: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
    1400: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
    1404: 4fa310d4     	fmla	v20.4s, v6.4s, v3.s[1]
    1408: 3dc01946     	ldr	q6, [x10, #0x60]
    140c: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
    1410: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
    1414: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
    1418: 4fa310f5     	fmla	v21.4s, v7.4s, v3.s[1]
    141c: 3dc01d47     	ldr	q7, [x10, #0x70]
    1420: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
    1424: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
    1428: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
    142c: 4fa310d6     	fmla	v22.4s, v6.4s, v3.s[1]
    1430: 3dc02146     	ldr	q6, [x10, #0x80]
    1434: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
    1438: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
    143c: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
    1440: 4fa310f7     	fmla	v23.4s, v7.4s, v3.s[1]
    1444: 3dc02547     	ldr	q7, [x10, #0x90]
    1448: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
    144c: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
    1450: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
    1454: 4f8318d4     	fmla	v20.4s, v6.4s, v3.s[2]
    1458: 3dc02946     	ldr	q6, [x10, #0xa0]
    145c: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
    1460: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
    1464: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
    1468: 4f8318f5     	fmla	v21.4s, v7.4s, v3.s[2]
    146c: 3dc02d47     	ldr	q7, [x10, #0xb0]
    1470: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
    1474: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
    1478: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
    147c: 4f8318d6     	fmla	v22.4s, v6.4s, v3.s[2]
    1480: 3dc03146     	ldr	q6, [x10, #0xc0]
    1484: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
    1488: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
    148c: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
    1490: 4f8318f7     	fmla	v23.4s, v7.4s, v3.s[2]
    1494: 3dc03547     	ldr	q7, [x10, #0xd0]
    1498: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
    149c: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
    14a0: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
    14a4: 4fa318d4     	fmla	v20.4s, v6.4s, v3.s[3]
    14a8: 3dc03946     	ldr	q6, [x10, #0xe0]
    14ac: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
    14b0: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
    14b4: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
    14b8: 4fa318f5     	fmla	v21.4s, v7.4s, v3.s[3]
    14bc: 3dc03d47     	ldr	q7, [x10, #0xf0]
    14c0: 9104014a     	add	x10, x10, #0x100
    14c4: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
    14c8: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
    14cc: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
    14d0: 4fa318d6     	fmla	v22.4s, v6.4s, v3.s[3]
    14d4: 3dc00146     	ldr	q6, [x10]
    14d8: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
    14dc: 3dc00340     	ldr	q0, [x26]
    14e0: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
    14e4: 3dc00321     	ldr	q1, [x25]
    14e8: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]
    14ec: 3dc00302     	ldr	q2, [x24]
    14f0: 4fa318f7     	fmla	v23.4s, v7.4s, v3.s[3]
    14f4: 3dc002e3     	ldr	q3, [x23]
    14f8: 3dc00547     	ldr	q7, [x10, #0x10]
    14fc: 54fff42a     	b.ge	0x1380 <label_117>

0000000000001500 <label_118>:
    1500: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    1504: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    1508: 9100435a     	add	x26, x26, #0x10
    150c: 91004339     	add	x25, x25, #0x10
    1510: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    1514: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    1518: 3dc00946     	ldr	q6, [x10, #0x20]
    151c: 91004318     	add	x24, x24, #0x10
    1520: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    1524: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    1528: 910042f7     	add	x23, x23, #0x10
    152c: f9804340     	prfm	pldl1keep, [x26, #0x80]
    1530: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    1534: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    1538: 3dc00d47     	ldr	q7, [x10, #0x30]
    153c: f9804320     	prfm	pldl1keep, [x25, #0x80]
    1540: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    1544: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    1548: d100137b     	sub	x27, x27, #0x4
    154c: f9804300     	prfm	pldl1keep, [x24, #0x80]
    1550: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    1554: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    1558: 3dc01146     	ldr	q6, [x10, #0x40]
    155c: f98042e0     	prfm	pldl1keep, [x23, #0x80]
    1560: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    1564: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    1568: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    156c: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    1570: 3dc01547     	ldr	q7, [x10, #0x50]
    1574: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
    1578: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
    157c: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
    1580: 4fa310d4     	fmla	v20.4s, v6.4s, v3.s[1]
    1584: 3dc01946     	ldr	q6, [x10, #0x60]
    1588: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
    158c: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
    1590: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
    1594: 4fa310f5     	fmla	v21.4s, v7.4s, v3.s[1]
    1598: 3dc01d47     	ldr	q7, [x10, #0x70]
    159c: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
    15a0: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
    15a4: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
    15a8: 4fa310d6     	fmla	v22.4s, v6.4s, v3.s[1]
    15ac: 3dc02146     	ldr	q6, [x10, #0x80]
    15b0: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
    15b4: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
    15b8: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
    15bc: 4fa310f7     	fmla	v23.4s, v7.4s, v3.s[1]
    15c0: 3dc02547     	ldr	q7, [x10, #0x90]
    15c4: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
    15c8: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
    15cc: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
    15d0: 4f8318d4     	fmla	v20.4s, v6.4s, v3.s[2]
    15d4: 3dc02946     	ldr	q6, [x10, #0xa0]
    15d8: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
    15dc: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
    15e0: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
    15e4: 4f8318f5     	fmla	v21.4s, v7.4s, v3.s[2]
    15e8: 3dc02d47     	ldr	q7, [x10, #0xb0]
    15ec: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
    15f0: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
    15f4: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
    15f8: 4f8318d6     	fmla	v22.4s, v6.4s, v3.s[2]
    15fc: 3dc03146     	ldr	q6, [x10, #0xc0]
    1600: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
    1604: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
    1608: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
    160c: 4f8318f7     	fmla	v23.4s, v7.4s, v3.s[2]
    1610: 3dc03547     	ldr	q7, [x10, #0xd0]
    1614: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
    1618: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
    161c: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
    1620: 4fa318d4     	fmla	v20.4s, v6.4s, v3.s[3]
    1624: 3dc03946     	ldr	q6, [x10, #0xe0]
    1628: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
    162c: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
    1630: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
    1634: 4fa318f5     	fmla	v21.4s, v7.4s, v3.s[3]
    1638: 3dc03d47     	ldr	q7, [x10, #0xf0]
    163c: 9104014a     	add	x10, x10, #0x100
    1640: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
    1644: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
    1648: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
    164c: 4fa318d6     	fmla	v22.4s, v6.4s, v3.s[3]
    1650: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
    1654: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
    1658: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]
    165c: 4fa318f7     	fmla	v23.4s, v7.4s, v3.s[3]

0000000000001660 <label_119>:
    1660: b400039b     	cbz	x27, 0x16d0 <label_121>

0000000000001664 <label_120>:
    1664: bc404740     	ldr	s0, [x26], #0x4
    1668: bc404721     	ldr	s1, [x25], #0x4
    166c: d100077b     	sub	x27, x27, #0x1
    1670: bc404702     	ldr	s2, [x24], #0x4
    1674: bc4046e3     	ldr	s3, [x23], #0x4
    1678: 3dc00146     	ldr	q6, [x10]
    167c: 3dc00547     	ldr	q7, [x10, #0x10]
    1680: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    1684: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    1688: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    168c: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    1690: 3dc00946     	ldr	q6, [x10, #0x20]
    1694: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    1698: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    169c: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    16a0: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    16a4: 3dc00d47     	ldr	q7, [x10, #0x30]
    16a8: 9101014a     	add	x10, x10, #0x40
    16ac: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    16b0: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    16b4: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    16b8: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    16bc: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    16c0: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    16c4: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    16c8: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    16cc: b5fffcdb     	cbnz	x27, 0x1664 <label_120>

00000000000016d0 <label_121>:
    16d0: b9400854     	ldr	w20, [x2, #0x8]
    16d4: 9100079c     	add	x28, x28, #0x1
    16d8: eb14039f     	cmp	x28, x20
    16dc: 54ffe141     	b.ne	0x1304 <label_114>
    16e0: f9401454     	ldr	x20, [x2, #0x28]
    16e4: f9800130     	prfm	pstl1keep, [x9]
    16e8: 8b14093a     	add	x26, x9, x20, lsl #2
    16ec: f9800350     	prfm	pstl1keep, [x26]
    16f0: 8b140b59     	add	x25, x26, x20, lsl #2
    16f4: f9800330     	prfm	pstl1keep, [x25]
    16f8: 8b140b38     	add	x24, x25, x20, lsl #2
    16fc: f9800310     	prfm	pstl1keep, [x24]
    1700: 360804a3     	tbz	w3, #0x1, 0x1794 <label_122>
    1704: 91000055     	add	x21, x2, #0x0
    1708: 91001054     	add	x20, x2, #0x4
    170c: 4d40cab9     	ld1r	{ v25.4s }, [x21]
    1710: 4d40ca98     	ld1r	{ v24.4s }, [x20]
    1714: 4eb9f508     	fmin	v8.4s, v8.4s, v25.4s
    1718: 4eb9f529     	fmin	v9.4s, v9.4s, v25.4s
    171c: 4eb9f54a     	fmin	v10.4s, v10.4s, v25.4s
    1720: 4eb9f56b     	fmin	v11.4s, v11.4s, v25.4s
    1724: 4eb9f58c     	fmin	v12.4s, v12.4s, v25.4s
    1728: 4eb9f5ad     	fmin	v13.4s, v13.4s, v25.4s
    172c: 4eb9f5ce     	fmin	v14.4s, v14.4s, v25.4s
    1730: 4eb9f5ef     	fmin	v15.4s, v15.4s, v25.4s
    1734: 4eb9f610     	fmin	v16.4s, v16.4s, v25.4s
    1738: 4eb9f631     	fmin	v17.4s, v17.4s, v25.4s
    173c: 4eb9f652     	fmin	v18.4s, v18.4s, v25.4s
    1740: 4eb9f673     	fmin	v19.4s, v19.4s, v25.4s
    1744: 4eb9f694     	fmin	v20.4s, v20.4s, v25.4s
    1748: 4eb9f6b5     	fmin	v21.4s, v21.4s, v25.4s
    174c: 4eb9f6d6     	fmin	v22.4s, v22.4s, v25.4s
    1750: 4eb9f6f7     	fmin	v23.4s, v23.4s, v25.4s
    1754: 4e38f508     	fmax	v8.4s, v8.4s, v24.4s
    1758: 4e38f529     	fmax	v9.4s, v9.4s, v24.4s
    175c: 4e38f54a     	fmax	v10.4s, v10.4s, v24.4s
    1760: 4e38f56b     	fmax	v11.4s, v11.4s, v24.4s
    1764: 4e38f58c     	fmax	v12.4s, v12.4s, v24.4s
    1768: 4e38f5ad     	fmax	v13.4s, v13.4s, v24.4s
    176c: 4e38f5ce     	fmax	v14.4s, v14.4s, v24.4s
    1770: 4e38f5ef     	fmax	v15.4s, v15.4s, v24.4s
    1774: 4e38f610     	fmax	v16.4s, v16.4s, v24.4s
    1778: 4e38f631     	fmax	v17.4s, v17.4s, v24.4s
    177c: 4e38f652     	fmax	v18.4s, v18.4s, v24.4s
    1780: 4e38f673     	fmax	v19.4s, v19.4s, v24.4s
    1784: 4e38f694     	fmax	v20.4s, v20.4s, v24.4s
    1788: 4e38f6b5     	fmax	v21.4s, v21.4s, v24.4s
    178c: 4e38f6d6     	fmax	v22.4s, v22.4s, v24.4s
    1790: 4e38f6f7     	fmax	v23.4s, v23.4s, v24.4s

0000000000001794 <label_122>:
    1794: f100417f     	cmp	x11, #0x10
    1798: 54000aea     	b.ge	0x18f4 <label_131>
    179c: 3618060b     	tbz	w11, #0x3, 0x185c <label_126>
    17a0: 4c9f7928     	st1	{ v8.4s }, [x9], #16
    17a4: 4c9f7929     	st1	{ v9.4s }, [x9], #16
    17a8: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
    17ac: 4c9f7b4d     	st1	{ v13.4s }, [x26], #16
    17b0: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
    17b4: 4c9f7b31     	st1	{ v17.4s }, [x25], #16
    17b8: 4c9f7b14     	st1	{ v20.4s }, [x24], #16
    17bc: 4c9f7b15     	st1	{ v21.4s }, [x24], #16
    17c0: 361002cb     	tbz	w11, #0x2, 0x1818 <label_124>
    17c4: 4c9f792a     	st1	{ v10.4s }, [x9], #16
    17c8: 4c9f7b4e     	st1	{ v14.4s }, [x26], #16
    17cc: 4c9f7b32     	st1	{ v18.4s }, [x25], #16
    17d0: 4c9f7b16     	st1	{ v22.4s }, [x24], #16
    17d4: 3608016b     	tbz	w11, #0x1, 0x1800 <label_123>
    17d8: fc00852b     	str	d11, [x9], #0x8
    17dc: fc00874f     	str	d15, [x26], #0x8
    17e0: fc008733     	str	d19, [x25], #0x8
    17e4: fc008717     	str	d23, [x24], #0x8
    17e8: 3600084b     	tbz	w11, #0x0, 0x18f0 <label_130>
    17ec: 4d00812b     	st1	{ v11.s }[2], [x9]
    17f0: 4d00834f     	st1	{ v15.s }[2], [x26]
    17f4: 4d008333     	st1	{ v19.s }[2], [x25]
    17f8: 4d008317     	st1	{ v23.s }[2], [x24]
    17fc: 1400003d     	b	0x18f0 <label_130>

0000000000001800 <label_123>:
    1800: 3600078b     	tbz	w11, #0x0, 0x18f0 <label_130>
    1804: bd00012b     	str	s11, [x9]
    1808: bd00034f     	str	s15, [x26]
    180c: bd000333     	str	s19, [x25]
    1810: bd000317     	str	s23, [x24]
    1814: 14000037     	b	0x18f0 <label_130>

0000000000001818 <label_124>:
    1818: 3608016b     	tbz	w11, #0x1, 0x1844 <label_125>
    181c: fc00852a     	str	d10, [x9], #0x8
    1820: fc00874e     	str	d14, [x26], #0x8
    1824: fc008732     	str	d18, [x25], #0x8
    1828: fc008716     	str	d22, [x24], #0x8
    182c: 3600062b     	tbz	w11, #0x0, 0x18f0 <label_130>
    1830: 4d00812a     	st1	{ v10.s }[2], [x9]
    1834: 4d00834e     	st1	{ v14.s }[2], [x26]
    1838: 4d008332     	st1	{ v18.s }[2], [x25]
    183c: 4d008316     	st1	{ v22.s }[2], [x24]
    1840: 1400002c     	b	0x18f0 <label_130>

0000000000001844 <label_125>:
    1844: 3600056b     	tbz	w11, #0x0, 0x18f0 <label_130>
    1848: bd00012a     	str	s10, [x9]
    184c: bd00034e     	str	s14, [x26]
    1850: bd000332     	str	s18, [x25]
    1854: bd000316     	str	s22, [x24]
    1858: 14000026     	b	0x18f0 <label_130>

000000000000185c <label_126>:
    185c: 361002cb     	tbz	w11, #0x2, 0x18b4 <label_128>
    1860: 4c9f7928     	st1	{ v8.4s }, [x9], #16
    1864: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
    1868: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
    186c: 4c9f7b14     	st1	{ v20.4s }, [x24], #16
    1870: 3608016b     	tbz	w11, #0x1, 0x189c <label_127>
    1874: fc008529     	str	d9, [x9], #0x8
    1878: fc00874d     	str	d13, [x26], #0x8
    187c: fc008731     	str	d17, [x25], #0x8
    1880: fc008715     	str	d21, [x24], #0x8
    1884: 3600036b     	tbz	w11, #0x0, 0x18f0 <label_130>
    1888: 4d008129     	st1	{ v9.s }[2], [x9]
    188c: 4d00834d     	st1	{ v13.s }[2], [x26]
    1890: 4d008331     	st1	{ v17.s }[2], [x25]
    1894: 4d008315     	st1	{ v21.s }[2], [x24]
    1898: 14000016     	b	0x18f0 <label_130>

000000000000189c <label_127>:
    189c: 360002ab     	tbz	w11, #0x0, 0x18f0 <label_130>
    18a0: bd000129     	str	s9, [x9]
    18a4: bd00034d     	str	s13, [x26]
    18a8: bd000331     	str	s17, [x25]
    18ac: bd000315     	str	s21, [x24]
    18b0: 14000010     	b	0x18f0 <label_130>

00000000000018b4 <label_128>:
    18b4: 3608016b     	tbz	w11, #0x1, 0x18e0 <label_129>
    18b8: fc008528     	str	d8, [x9], #0x8
    18bc: fc00874c     	str	d12, [x26], #0x8
    18c0: fc008730     	str	d16, [x25], #0x8
    18c4: fc008714     	str	d20, [x24], #0x8
    18c8: 3600014b     	tbz	w11, #0x0, 0x18f0 <label_130>
    18cc: 4d008128     	st1	{ v8.s }[2], [x9]
    18d0: 4d00834c     	st1	{ v12.s }[2], [x26]
    18d4: 4d008330     	st1	{ v16.s }[2], [x25]
    18d8: 4d008314     	st1	{ v20.s }[2], [x24]
    18dc: 14000005     	b	0x18f0 <label_130>

00000000000018e0 <label_129>:
    18e0: bd000128     	str	s8, [x9]
    18e4: bd00034c     	str	s12, [x26]
    18e8: bd000330     	str	s16, [x25]
    18ec: bd000314     	str	s20, [x24]

00000000000018f0 <label_130>:
    18f0: 14000012     	b	0x1938 <label_132>

00000000000018f4 <label_131>:
    18f4: 3d800128     	str	q8, [x9]
    18f8: 3d800529     	str	q9, [x9, #0x10]
    18fc: 3d80092a     	str	q10, [x9, #0x20]
    1900: 3d800d2b     	str	q11, [x9, #0x30]
    1904: 91010129     	add	x9, x9, #0x40
    1908: 3d80034c     	str	q12, [x26]
    190c: 3d80074d     	str	q13, [x26, #0x10]
    1910: 3d800b4e     	str	q14, [x26, #0x20]
    1914: 3d800f4f     	str	q15, [x26, #0x30]
    1918: 3d800330     	str	q16, [x25]
    191c: 3d800731     	str	q17, [x25, #0x10]
    1920: 3d800b32     	str	q18, [x25, #0x20]
    1924: 3d800f33     	str	q19, [x25, #0x30]
    1928: 3d800314     	str	q20, [x24]
    192c: 3d800715     	str	q21, [x24, #0x10]
    1930: 3d800b16     	str	q22, [x24, #0x20]
    1934: 3d800f17     	str	q23, [x24, #0x30]

0000000000001938 <label_132>:
    1938: f100416b     	subs	x11, x11, #0x10
    193c: 54ffbaec     	b.gt	0x1098 <label_101>
    1940: 140005a5     	b	0x2fd4 <label_200>

0000000000001944 <label_133>:
    1944: f9400c4b     	ldr	x11, [x2, #0x18]
    1948: f940104a     	ldr	x10, [x2, #0x20]
    194c: f9402049     	ldr	x9, [x2, #0x40]

0000000000001950 <label_134>:
    1950: b40002ea     	cbz	x10, 0x19ac <label_135>
    1954: 3dc00148     	ldr	q8, [x10]
    1958: 3dc00549     	ldr	q9, [x10, #0x10]
    195c: 3dc0094a     	ldr	q10, [x10, #0x20]
    1960: 3dc00d4b     	ldr	q11, [x10, #0x30]
    1964: 9101014a     	add	x10, x10, #0x40
    1968: 4ea81d0c     	mov	v12.16b, v8.16b
    196c: 4ea91d2d     	mov	v13.16b, v9.16b
    1970: 4ea81d10     	mov	v16.16b, v8.16b
    1974: 4ea91d31     	mov	v17.16b, v9.16b
    1978: 4ea81d14     	mov	v20.16b, v8.16b
    197c: 4eaa1d4e     	mov	v14.16b, v10.16b
    1980: 4eab1d6f     	mov	v15.16b, v11.16b
    1984: 4eaa1d52     	mov	v18.16b, v10.16b
    1988: 4eab1d73     	mov	v19.16b, v11.16b
    198c: 4ea91d35     	mov	v21.16b, v9.16b
    1990: 4eaa1d56     	mov	v22.16b, v10.16b
    1994: 4eab1d77     	mov	v23.16b, v11.16b
    1998: 4ea81d18     	mov	v24.16b, v8.16b
    199c: 4ea91d39     	mov	v25.16b, v9.16b
    19a0: 4eaa1d5a     	mov	v26.16b, v10.16b
    19a4: 4eab1d7b     	mov	v27.16b, v11.16b
    19a8: 140000a1     	b	0x1c2c <label_146>

00000000000019ac <label_135>:
    19ac: 36001183     	tbz	w3, #0x0, 0x1bdc <label_145>
    19b0: f9401454     	ldr	x20, [x2, #0x28]
    19b4: f100417f     	cmp	x11, #0x10
    19b8: 8b14093a     	add	x26, x9, x20, lsl #2
    19bc: 8b140b59     	add	x25, x26, x20, lsl #2
    19c0: 8b140b38     	add	x24, x25, x20, lsl #2
    19c4: 8b140b17     	add	x23, x24, x20, lsl #2
    19c8: 54000e0a     	b.ge	0x1b88 <label_144>
    19cc: 361807ab     	tbz	w11, #0x3, 0x1ac0 <label_139>
    19d0: 4cdf7928     	ld1	{ v8.4s }, [x9], #16
    19d4: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
    19d8: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
    19dc: 4cdf7b14     	ld1	{ v20.4s }, [x24], #16
    19e0: 4cdf7af8     	ld1	{ v24.4s }, [x23], #16
    19e4: 4cdf7929     	ld1	{ v9.4s }, [x9], #16
    19e8: 4cdf7b4d     	ld1	{ v13.4s }, [x26], #16
    19ec: 4cdf7b31     	ld1	{ v17.4s }, [x25], #16
    19f0: 4cdf7b15     	ld1	{ v21.4s }, [x24], #16
    19f4: 4cdf7af9     	ld1	{ v25.4s }, [x23], #16
    19f8: 3610038b     	tbz	w11, #0x2, 0x1a68 <label_137>
    19fc: 4cdf792a     	ld1	{ v10.4s }, [x9], #16
    1a00: 4cdf7b4e     	ld1	{ v14.4s }, [x26], #16
    1a04: 4cdf7b32     	ld1	{ v18.4s }, [x25], #16
    1a08: 4cdf7b16     	ld1	{ v22.4s }, [x24], #16
    1a0c: 4cdf7afa     	ld1	{ v26.4s }, [x23], #16
    1a10: 360801cb     	tbz	w11, #0x1, 0x1a48 <label_136>
    1a14: fc40852b     	ldr	d11, [x9], #0x8
    1a18: fc40874f     	ldr	d15, [x26], #0x8
    1a1c: d2800714     	mov	x20, #0x38              // =56
    1a20: fc408733     	ldr	d19, [x25], #0x8
    1a24: fc408717     	ldr	d23, [x24], #0x8
    1a28: fc4086fb     	ldr	d27, [x23], #0x8
    1a2c: 36000aab     	tbz	w11, #0x0, 0x1b80 <label_143>
    1a30: 4d40812b     	ld1	{ v11.s }[2], [x9]
    1a34: 4d40834f     	ld1	{ v15.s }[2], [x26]
    1a38: 4d408333     	ld1	{ v19.s }[2], [x25]
    1a3c: 4d408317     	ld1	{ v23.s }[2], [x24]
    1a40: 4d4082fb     	ld1	{ v27.s }[2], [x23]
    1a44: 1400004f     	b	0x1b80 <label_143>

0000000000001a48 <label_136>:
    1a48: d2800614     	mov	x20, #0x30              // =48
    1a4c: 360009ab     	tbz	w11, #0x0, 0x1b80 <label_143>
    1a50: bd40012b     	ldr	s11, [x9]
    1a54: bd40034f     	ldr	s15, [x26]
    1a58: bd400333     	ldr	s19, [x25]
    1a5c: bd400317     	ldr	s23, [x24]
    1a60: bd4002fb     	ldr	s27, [x23]
    1a64: 14000047     	b	0x1b80 <label_143>

0000000000001a68 <label_137>:
    1a68: 360801cb     	tbz	w11, #0x1, 0x1aa0 <label_138>
    1a6c: fc40852a     	ldr	d10, [x9], #0x8
    1a70: fc40874e     	ldr	d14, [x26], #0x8
    1a74: d2800514     	mov	x20, #0x28              // =40
    1a78: fc408732     	ldr	d18, [x25], #0x8
    1a7c: fc408716     	ldr	d22, [x24], #0x8
    1a80: fc4086fa     	ldr	d26, [x23], #0x8
    1a84: 360007eb     	tbz	w11, #0x0, 0x1b80 <label_143>
    1a88: 4d40812a     	ld1	{ v10.s }[2], [x9]
    1a8c: 4d40834e     	ld1	{ v14.s }[2], [x26]
    1a90: 4d408332     	ld1	{ v18.s }[2], [x25]
    1a94: 4d408316     	ld1	{ v22.s }[2], [x24]
    1a98: 4d4082fa     	ld1	{ v26.s }[2], [x23]
    1a9c: 14000039     	b	0x1b80 <label_143>

0000000000001aa0 <label_138>:
    1aa0: d2800414     	mov	x20, #0x20              // =32
    1aa4: 360006eb     	tbz	w11, #0x0, 0x1b80 <label_143>
    1aa8: bd40012a     	ldr	s10, [x9]
    1aac: bd40034e     	ldr	s14, [x26]
    1ab0: bd400332     	ldr	s18, [x25]
    1ab4: bd400316     	ldr	s22, [x24]
    1ab8: bd4002fa     	ldr	s26, [x23]
    1abc: 14000031     	b	0x1b80 <label_143>

0000000000001ac0 <label_139>:
    1ac0: 3610038b     	tbz	w11, #0x2, 0x1b30 <label_141>
    1ac4: 4cdf7928     	ld1	{ v8.4s }, [x9], #16
    1ac8: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
    1acc: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
    1ad0: 4cdf7b14     	ld1	{ v20.4s }, [x24], #16
    1ad4: 4cdf7af8     	ld1	{ v24.4s }, [x23], #16
    1ad8: 360801cb     	tbz	w11, #0x1, 0x1b10 <label_140>
    1adc: fc408529     	ldr	d9, [x9], #0x8
    1ae0: fc40874d     	ldr	d13, [x26], #0x8
    1ae4: d2800314     	mov	x20, #0x18              // =24
    1ae8: fc408731     	ldr	d17, [x25], #0x8
    1aec: fc408715     	ldr	d21, [x24], #0x8
    1af0: fc4086f9     	ldr	d25, [x23], #0x8
    1af4: 3600046b     	tbz	w11, #0x0, 0x1b80 <label_143>
    1af8: 4d408129     	ld1	{ v9.s }[2], [x9]
    1afc: 4d40834d     	ld1	{ v13.s }[2], [x26]
    1b00: 4d408331     	ld1	{ v17.s }[2], [x25]
    1b04: 4d408315     	ld1	{ v21.s }[2], [x24]
    1b08: 4d4082f9     	ld1	{ v25.s }[2], [x23]
    1b0c: 1400001d     	b	0x1b80 <label_143>

0000000000001b10 <label_140>:
    1b10: d2800214     	mov	x20, #0x10              // =16
    1b14: 3600036b     	tbz	w11, #0x0, 0x1b80 <label_143>
    1b18: bd400129     	ldr	s9, [x9]
    1b1c: bd40034d     	ldr	s13, [x26]
    1b20: bd400331     	ldr	s17, [x25]
    1b24: bd400315     	ldr	s21, [x24]
    1b28: bd4002f9     	ldr	s25, [x23]
    1b2c: 14000015     	b	0x1b80 <label_143>

0000000000001b30 <label_141>:
    1b30: 360801cb     	tbz	w11, #0x1, 0x1b68 <label_142>
    1b34: fc408528     	ldr	d8, [x9], #0x8
    1b38: fc40874c     	ldr	d12, [x26], #0x8
    1b3c: d2800114     	mov	x20, #0x8               // =8
    1b40: fc408730     	ldr	d16, [x25], #0x8
    1b44: fc408714     	ldr	d20, [x24], #0x8
    1b48: fc4086f8     	ldr	d24, [x23], #0x8
    1b4c: 360001ab     	tbz	w11, #0x0, 0x1b80 <label_143>
    1b50: 4d408128     	ld1	{ v8.s }[2], [x9]
    1b54: 4d40834c     	ld1	{ v12.s }[2], [x26]
    1b58: 4d408330     	ld1	{ v16.s }[2], [x25]
    1b5c: 4d408314     	ld1	{ v20.s }[2], [x24]
    1b60: 4d4082f8     	ld1	{ v24.s }[2], [x23]
    1b64: 14000007     	b	0x1b80 <label_143>

0000000000001b68 <label_142>:
    1b68: bd400128     	ldr	s8, [x9]
    1b6c: bd40034c     	ldr	s12, [x26]
    1b70: d2800014     	mov	x20, #0x0               // =0
    1b74: bd400330     	ldr	s16, [x25]
    1b78: bd400314     	ldr	s20, [x24]
    1b7c: bd4002f8     	ldr	s24, [x23]

0000000000001b80 <label_143>:
    1b80: cb140129     	sub	x9, x9, x20
    1b84: 1400002a     	b	0x1c2c <label_146>

0000000000001b88 <label_144>:
    1b88: 3dc00128     	ldr	q8, [x9]
    1b8c: 3dc00529     	ldr	q9, [x9, #0x10]
    1b90: 3dc0092a     	ldr	q10, [x9, #0x20]
    1b94: 3dc00d2b     	ldr	q11, [x9, #0x30]
    1b98: 3dc0034c     	ldr	q12, [x26]
    1b9c: 3dc0074d     	ldr	q13, [x26, #0x10]
    1ba0: 3dc00b4e     	ldr	q14, [x26, #0x20]
    1ba4: 3dc00f4f     	ldr	q15, [x26, #0x30]
    1ba8: 3dc00330     	ldr	q16, [x25]
    1bac: 3dc00731     	ldr	q17, [x25, #0x10]
    1bb0: 3dc00b32     	ldr	q18, [x25, #0x20]
    1bb4: 3dc00f33     	ldr	q19, [x25, #0x30]
    1bb8: 3dc00314     	ldr	q20, [x24]
    1bbc: 3dc00715     	ldr	q21, [x24, #0x10]
    1bc0: 3dc00b16     	ldr	q22, [x24, #0x20]
    1bc4: 3dc00f17     	ldr	q23, [x24, #0x30]
    1bc8: 3dc002f8     	ldr	q24, [x23]
    1bcc: 3dc006f9     	ldr	q25, [x23, #0x10]
    1bd0: 3dc00afa     	ldr	q26, [x23, #0x20]
    1bd4: 3dc00efb     	ldr	q27, [x23, #0x30]
    1bd8: 14000015     	b	0x1c2c <label_146>

0000000000001bdc <label_145>:
    1bdc: 4f00e408     	movi	v8.16b, #0x0
    1be0: 4f00e409     	movi	v9.16b, #0x0
    1be4: 4f00e40a     	movi	v10.16b, #0x0
    1be8: 4f00e40b     	movi	v11.16b, #0x0
    1bec: 4f00e40c     	movi	v12.16b, #0x0
    1bf0: 4f00e40d     	movi	v13.16b, #0x0
    1bf4: 4f00e40e     	movi	v14.16b, #0x0
    1bf8: 4f00e40f     	movi	v15.16b, #0x0
    1bfc: 4f00e410     	movi	v16.16b, #0x0
    1c00: 4f00e411     	movi	v17.16b, #0x0
    1c04: 4f00e412     	movi	v18.16b, #0x0
    1c08: 4f00e413     	movi	v19.16b, #0x0
    1c0c: 4f00e414     	movi	v20.16b, #0x0
    1c10: 4f00e415     	movi	v21.16b, #0x0
    1c14: 4f00e416     	movi	v22.16b, #0x0
    1c18: 4f00e417     	movi	v23.16b, #0x0
    1c1c: 4f00e418     	movi	v24.16b, #0x0
    1c20: 4f00e419     	movi	v25.16b, #0x0
    1c24: 4f00e41a     	movi	v26.16b, #0x0
    1c28: 4f00e41b     	movi	v27.16b, #0x0

0000000000001c2c <label_146>:
    1c2c: d280001c     	mov	x28, #0x0               // =0

0000000000001c30 <label_147>:
    1c30: f9400854     	ldr	x20, [x2, #0x10]
    1c34: f9401c55     	ldr	x21, [x2, #0x38]
    1c38: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
    1c3c: 36180203     	tbz	w3, #0x3, 0x1c7c <label_148>
    1c40: f87c7814     	ldr	x20, [x0, x28, lsl #3]
    1c44: 8b150e94     	add	x20, x20, x21, lsl #3
    1c48: f940029a     	ldr	x26, [x20]
    1c4c: f9400699     	ldr	x25, [x20, #0x8]
    1c50: f9400a98     	ldr	x24, [x20, #0x10]
    1c54: f9400e97     	ldr	x23, [x20, #0x18]
    1c58: f9401296     	ldr	x22, [x20, #0x20]
    1c5c: b50001bc     	cbnz	x28, 0x1c90 <label_149>
    1c60: f9401854     	ldr	x20, [x2, #0x30]
    1c64: 8b140b5a     	add	x26, x26, x20, lsl #2
    1c68: 8b140b39     	add	x25, x25, x20, lsl #2
    1c6c: 8b140b18     	add	x24, x24, x20, lsl #2
    1c70: 8b140af7     	add	x23, x23, x20, lsl #2
    1c74: 8b140ad6     	add	x22, x22, x20, lsl #2
    1c78: 14000006     	b	0x1c90 <label_149>

0000000000001c7c <label_148>:
    1c7c: aa0003fa     	mov	x26, x0
    1c80: 8b150b59     	add	x25, x26, x21, lsl #2
    1c84: 8b150b38     	add	x24, x25, x21, lsl #2
    1c88: 8b150b17     	add	x23, x24, x21, lsl #2
    1c8c: 8b150af6     	add	x22, x23, x21, lsl #2

0000000000001c90 <label_149>:
    1c90: f100137f     	cmp	x27, #0x4
    1c94: 54001ceb     	b.lt	0x2030 <label_152>
    1c98: 3dc00340     	ldr	q0, [x26]
    1c9c: 3dc00321     	ldr	q1, [x25]
    1ca0: f100237f     	cmp	x27, #0x8
    1ca4: 3dc00302     	ldr	q2, [x24]
    1ca8: 3dc002e3     	ldr	q3, [x23]
    1cac: 3dc002c4     	ldr	q4, [x22]
    1cb0: 3dc00146     	ldr	q6, [x10]
    1cb4: 3dc00547     	ldr	q7, [x10, #0x10]
    1cb8: 54000e8b     	b.lt	0x1e88 <label_151>

0000000000001cbc <label_150>:
    1cbc: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    1cc0: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    1cc4: d100137b     	sub	x27, x27, #0x4
    1cc8: 9100435a     	add	x26, x26, #0x10
    1ccc: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    1cd0: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    1cd4: 91004339     	add	x25, x25, #0x10
    1cd8: 91004318     	add	x24, x24, #0x10
    1cdc: 4f8410d8     	fmla	v24.4s, v6.4s, v4.s[0]
    1ce0: 3dc00946     	ldr	q6, [x10, #0x20]
    1ce4: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    1ce8: 910042f7     	add	x23, x23, #0x10
    1cec: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    1cf0: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    1cf4: 910042d6     	add	x22, x22, #0x10
    1cf8: f100237f     	cmp	x27, #0x8
    1cfc: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    1d00: 4f8410f9     	fmla	v25.4s, v7.4s, v4.s[0]
    1d04: 3dc00d47     	ldr	q7, [x10, #0x30]
    1d08: f9804340     	prfm	pldl1keep, [x26, #0x80]
    1d0c: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    1d10: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    1d14: f9804320     	prfm	pldl1keep, [x25, #0x80]
    1d18: f9804300     	prfm	pldl1keep, [x24, #0x80]
    1d1c: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    1d20: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    1d24: f98042e0     	prfm	pldl1keep, [x23, #0x80]
    1d28: f98042c0     	prfm	pldl1keep, [x22, #0x80]
    1d2c: 4f8410da     	fmla	v26.4s, v6.4s, v4.s[0]
    1d30: 3dc01146     	ldr	q6, [x10, #0x40]
    1d34: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    1d38: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    1d3c: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    1d40: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    1d44: 4f8410fb     	fmla	v27.4s, v7.4s, v4.s[0]
    1d48: 3dc01547     	ldr	q7, [x10, #0x50]
    1d4c: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
    1d50: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
    1d54: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
    1d58: 4fa310d4     	fmla	v20.4s, v6.4s, v3.s[1]
    1d5c: 4fa410d8     	fmla	v24.4s, v6.4s, v4.s[1]
    1d60: 3dc01946     	ldr	q6, [x10, #0x60]
    1d64: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
    1d68: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
    1d6c: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
    1d70: 4fa310f5     	fmla	v21.4s, v7.4s, v3.s[1]
    1d74: 4fa410f9     	fmla	v25.4s, v7.4s, v4.s[1]
    1d78: 3dc01d47     	ldr	q7, [x10, #0x70]
    1d7c: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
    1d80: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
    1d84: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
    1d88: 4fa310d6     	fmla	v22.4s, v6.4s, v3.s[1]
    1d8c: 4fa410da     	fmla	v26.4s, v6.4s, v4.s[1]
    1d90: 3dc02146     	ldr	q6, [x10, #0x80]
    1d94: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
    1d98: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
    1d9c: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
    1da0: 4fa310f7     	fmla	v23.4s, v7.4s, v3.s[1]
    1da4: 4fa410fb     	fmla	v27.4s, v7.4s, v4.s[1]
    1da8: 3dc02547     	ldr	q7, [x10, #0x90]
    1dac: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
    1db0: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
    1db4: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
    1db8: 4f8318d4     	fmla	v20.4s, v6.4s, v3.s[2]
    1dbc: 4f8418d8     	fmla	v24.4s, v6.4s, v4.s[2]
    1dc0: 3dc02946     	ldr	q6, [x10, #0xa0]
    1dc4: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
    1dc8: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
    1dcc: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
    1dd0: 4f8318f5     	fmla	v21.4s, v7.4s, v3.s[2]
    1dd4: 4f8418f9     	fmla	v25.4s, v7.4s, v4.s[2]
    1dd8: 3dc02d47     	ldr	q7, [x10, #0xb0]
    1ddc: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
    1de0: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
    1de4: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
    1de8: 4f8318d6     	fmla	v22.4s, v6.4s, v3.s[2]
    1dec: 4f8418da     	fmla	v26.4s, v6.4s, v4.s[2]
    1df0: 3dc03146     	ldr	q6, [x10, #0xc0]
    1df4: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
    1df8: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
    1dfc: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
    1e00: 4f8318f7     	fmla	v23.4s, v7.4s, v3.s[2]
    1e04: 4f8418fb     	fmla	v27.4s, v7.4s, v4.s[2]
    1e08: 3dc03547     	ldr	q7, [x10, #0xd0]
    1e0c: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
    1e10: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
    1e14: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
    1e18: 4fa318d4     	fmla	v20.4s, v6.4s, v3.s[3]
    1e1c: 4fa418d8     	fmla	v24.4s, v6.4s, v4.s[3]
    1e20: 3dc03946     	ldr	q6, [x10, #0xe0]
    1e24: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
    1e28: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
    1e2c: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
    1e30: 4fa318f5     	fmla	v21.4s, v7.4s, v3.s[3]
    1e34: 4fa418f9     	fmla	v25.4s, v7.4s, v4.s[3]
    1e38: 3dc03d47     	ldr	q7, [x10, #0xf0]
    1e3c: 9104014a     	add	x10, x10, #0x100
    1e40: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
    1e44: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
    1e48: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
    1e4c: 4fa318d6     	fmla	v22.4s, v6.4s, v3.s[3]
    1e50: 4fa418da     	fmla	v26.4s, v6.4s, v4.s[3]
    1e54: 3dc00146     	ldr	q6, [x10]
    1e58: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
    1e5c: 3dc00340     	ldr	q0, [x26]
    1e60: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
    1e64: 3dc00321     	ldr	q1, [x25]
    1e68: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]
    1e6c: 3dc00302     	ldr	q2, [x24]
    1e70: 4fa318f7     	fmla	v23.4s, v7.4s, v3.s[3]
    1e74: 3dc002e3     	ldr	q3, [x23]
    1e78: 4fa418fb     	fmla	v27.4s, v7.4s, v4.s[3]
    1e7c: 3dc002c4     	ldr	q4, [x22]
    1e80: 3dc00547     	ldr	q7, [x10, #0x10]
    1e84: 54fff1ca     	b.ge	0x1cbc <label_150>

0000000000001e88 <label_151>:
    1e88: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    1e8c: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    1e90: 9100435a     	add	x26, x26, #0x10
    1e94: 91004339     	add	x25, x25, #0x10
    1e98: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    1e9c: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    1ea0: 91004318     	add	x24, x24, #0x10
    1ea4: 910042f7     	add	x23, x23, #0x10
    1ea8: 4f8410d8     	fmla	v24.4s, v6.4s, v4.s[0]
    1eac: 3dc00946     	ldr	q6, [x10, #0x20]
    1eb0: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    1eb4: 910042d6     	add	x22, x22, #0x10
    1eb8: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    1ebc: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    1ec0: f9804340     	prfm	pldl1keep, [x26, #0x80]
    1ec4: f9804320     	prfm	pldl1keep, [x25, #0x80]
    1ec8: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    1ecc: 4f8410f9     	fmla	v25.4s, v7.4s, v4.s[0]
    1ed0: 3dc00d47     	ldr	q7, [x10, #0x30]
    1ed4: d100137b     	sub	x27, x27, #0x4
    1ed8: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    1edc: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    1ee0: f9804300     	prfm	pldl1keep, [x24, #0x80]
    1ee4: f98042e0     	prfm	pldl1keep, [x23, #0x80]
    1ee8: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    1eec: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    1ef0: f98042c0     	prfm	pldl1keep, [x22, #0x80]
    1ef4: 4f8410da     	fmla	v26.4s, v6.4s, v4.s[0]
    1ef8: 3dc01146     	ldr	q6, [x10, #0x40]
    1efc: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    1f00: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    1f04: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    1f08: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    1f0c: 4f8410fb     	fmla	v27.4s, v7.4s, v4.s[0]
    1f10: 3dc01547     	ldr	q7, [x10, #0x50]
    1f14: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
    1f18: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
    1f1c: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
    1f20: 4fa310d4     	fmla	v20.4s, v6.4s, v3.s[1]
    1f24: 4fa410d8     	fmla	v24.4s, v6.4s, v4.s[1]
    1f28: 3dc01946     	ldr	q6, [x10, #0x60]
    1f2c: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
    1f30: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
    1f34: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
    1f38: 4fa310f5     	fmla	v21.4s, v7.4s, v3.s[1]
    1f3c: 4fa410f9     	fmla	v25.4s, v7.4s, v4.s[1]
    1f40: 3dc01d47     	ldr	q7, [x10, #0x70]
    1f44: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
    1f48: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
    1f4c: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
    1f50: 4fa310d6     	fmla	v22.4s, v6.4s, v3.s[1]
    1f54: 4fa410da     	fmla	v26.4s, v6.4s, v4.s[1]
    1f58: 3dc02146     	ldr	q6, [x10, #0x80]
    1f5c: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
    1f60: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
    1f64: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
    1f68: 4fa310f7     	fmla	v23.4s, v7.4s, v3.s[1]
    1f6c: 4fa410fb     	fmla	v27.4s, v7.4s, v4.s[1]
    1f70: 3dc02547     	ldr	q7, [x10, #0x90]
    1f74: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
    1f78: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
    1f7c: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
    1f80: 4f8318d4     	fmla	v20.4s, v6.4s, v3.s[2]
    1f84: 4f8418d8     	fmla	v24.4s, v6.4s, v4.s[2]
    1f88: 3dc02946     	ldr	q6, [x10, #0xa0]
    1f8c: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
    1f90: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
    1f94: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
    1f98: 4f8318f5     	fmla	v21.4s, v7.4s, v3.s[2]
    1f9c: 4f8418f9     	fmla	v25.4s, v7.4s, v4.s[2]
    1fa0: 3dc02d47     	ldr	q7, [x10, #0xb0]
    1fa4: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
    1fa8: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
    1fac: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
    1fb0: 4f8318d6     	fmla	v22.4s, v6.4s, v3.s[2]
    1fb4: 4f8418da     	fmla	v26.4s, v6.4s, v4.s[2]
    1fb8: 3dc03146     	ldr	q6, [x10, #0xc0]
    1fbc: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
    1fc0: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
    1fc4: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
    1fc8: 4f8318f7     	fmla	v23.4s, v7.4s, v3.s[2]
    1fcc: 4f8418fb     	fmla	v27.4s, v7.4s, v4.s[2]
    1fd0: 3dc03547     	ldr	q7, [x10, #0xd0]
    1fd4: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
    1fd8: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
    1fdc: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
    1fe0: 4fa318d4     	fmla	v20.4s, v6.4s, v3.s[3]
    1fe4: 4fa418d8     	fmla	v24.4s, v6.4s, v4.s[3]
    1fe8: 3dc03946     	ldr	q6, [x10, #0xe0]
    1fec: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
    1ff0: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
    1ff4: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
    1ff8: 4fa318f5     	fmla	v21.4s, v7.4s, v3.s[3]
    1ffc: 4fa418f9     	fmla	v25.4s, v7.4s, v4.s[3]
    2000: 3dc03d47     	ldr	q7, [x10, #0xf0]
    2004: 9104014a     	add	x10, x10, #0x100
    2008: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
    200c: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
    2010: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
    2014: 4fa318d6     	fmla	v22.4s, v6.4s, v3.s[3]
    2018: 4fa418da     	fmla	v26.4s, v6.4s, v4.s[3]
    201c: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
    2020: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
    2024: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]
    2028: 4fa318f7     	fmla	v23.4s, v7.4s, v3.s[3]
    202c: 4fa418fb     	fmla	v27.4s, v7.4s, v4.s[3]

0000000000002030 <label_152>:
    2030: b400043b     	cbz	x27, 0x20b4 <label_154>

0000000000002034 <label_153>:
    2034: bc404740     	ldr	s0, [x26], #0x4
    2038: bc404721     	ldr	s1, [x25], #0x4
    203c: d100077b     	sub	x27, x27, #0x1
    2040: bc404702     	ldr	s2, [x24], #0x4
    2044: bc4046e3     	ldr	s3, [x23], #0x4
    2048: bc4046c4     	ldr	s4, [x22], #0x4
    204c: 3dc00146     	ldr	q6, [x10]
    2050: 3dc00547     	ldr	q7, [x10, #0x10]
    2054: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    2058: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    205c: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    2060: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    2064: 4f8410d8     	fmla	v24.4s, v6.4s, v4.s[0]
    2068: 3dc00946     	ldr	q6, [x10, #0x20]
    206c: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    2070: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    2074: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    2078: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    207c: 4f8410f9     	fmla	v25.4s, v7.4s, v4.s[0]
    2080: 3dc00d47     	ldr	q7, [x10, #0x30]
    2084: 9101014a     	add	x10, x10, #0x40
    2088: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    208c: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    2090: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    2094: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    2098: 4f8410da     	fmla	v26.4s, v6.4s, v4.s[0]
    209c: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    20a0: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    20a4: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    20a8: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    20ac: 4f8410fb     	fmla	v27.4s, v7.4s, v4.s[0]
    20b0: b5fffc3b     	cbnz	x27, 0x2034 <label_153>

00000000000020b4 <label_154>:
    20b4: b9400854     	ldr	w20, [x2, #0x8]
    20b8: 9100079c     	add	x28, x28, #0x1
    20bc: eb14039f     	cmp	x28, x20
    20c0: 54ffdb81     	b.ne	0x1c30 <label_147>
    20c4: f9401454     	ldr	x20, [x2, #0x28]
    20c8: f9800130     	prfm	pstl1keep, [x9]
    20cc: 8b14093a     	add	x26, x9, x20, lsl #2
    20d0: f9800350     	prfm	pstl1keep, [x26]
    20d4: 8b140b59     	add	x25, x26, x20, lsl #2
    20d8: f9800330     	prfm	pstl1keep, [x25]
    20dc: 8b140b38     	add	x24, x25, x20, lsl #2
    20e0: f9800310     	prfm	pstl1keep, [x24]
    20e4: 8b140b17     	add	x23, x24, x20, lsl #2
    20e8: f98002f0     	prfm	pstl1keep, [x23]
    20ec: 360805a3     	tbz	w3, #0x1, 0x21a0 <label_155>
    20f0: 91000055     	add	x21, x2, #0x0
    20f4: 91001054     	add	x20, x2, #0x4
    20f8: 4d40cabd     	ld1r	{ v29.4s }, [x21]
    20fc: 4d40ca9c     	ld1r	{ v28.4s }, [x20]
    2100: 4ebdf508     	fmin	v8.4s, v8.4s, v29.4s
    2104: 4ebdf529     	fmin	v9.4s, v9.4s, v29.4s
    2108: 4ebdf54a     	fmin	v10.4s, v10.4s, v29.4s
    210c: 4ebdf56b     	fmin	v11.4s, v11.4s, v29.4s
    2110: 4ebdf58c     	fmin	v12.4s, v12.4s, v29.4s
    2114: 4ebdf5ad     	fmin	v13.4s, v13.4s, v29.4s
    2118: 4ebdf5ce     	fmin	v14.4s, v14.4s, v29.4s
    211c: 4ebdf5ef     	fmin	v15.4s, v15.4s, v29.4s
    2120: 4ebdf610     	fmin	v16.4s, v16.4s, v29.4s
    2124: 4ebdf631     	fmin	v17.4s, v17.4s, v29.4s
    2128: 4ebdf652     	fmin	v18.4s, v18.4s, v29.4s
    212c: 4ebdf673     	fmin	v19.4s, v19.4s, v29.4s
    2130: 4ebdf694     	fmin	v20.4s, v20.4s, v29.4s
    2134: 4ebdf6b5     	fmin	v21.4s, v21.4s, v29.4s
    2138: 4ebdf6d6     	fmin	v22.4s, v22.4s, v29.4s
    213c: 4ebdf6f7     	fmin	v23.4s, v23.4s, v29.4s
    2140: 4ebdf718     	fmin	v24.4s, v24.4s, v29.4s
    2144: 4ebdf739     	fmin	v25.4s, v25.4s, v29.4s
    2148: 4ebdf75a     	fmin	v26.4s, v26.4s, v29.4s
    214c: 4ebdf77b     	fmin	v27.4s, v27.4s, v29.4s
    2150: 4e3cf508     	fmax	v8.4s, v8.4s, v28.4s
    2154: 4e3cf529     	fmax	v9.4s, v9.4s, v28.4s
    2158: 4e3cf54a     	fmax	v10.4s, v10.4s, v28.4s
    215c: 4e3cf56b     	fmax	v11.4s, v11.4s, v28.4s
    2160: 4e3cf58c     	fmax	v12.4s, v12.4s, v28.4s
    2164: 4e3cf5ad     	fmax	v13.4s, v13.4s, v28.4s
    2168: 4e3cf5ce     	fmax	v14.4s, v14.4s, v28.4s
    216c: 4e3cf5ef     	fmax	v15.4s, v15.4s, v28.4s
    2170: 4e3cf610     	fmax	v16.4s, v16.4s, v28.4s
    2174: 4e3cf631     	fmax	v17.4s, v17.4s, v28.4s
    2178: 4e3cf652     	fmax	v18.4s, v18.4s, v28.4s
    217c: 4e3cf673     	fmax	v19.4s, v19.4s, v28.4s
    2180: 4e3cf694     	fmax	v20.4s, v20.4s, v28.4s
    2184: 4e3cf6b5     	fmax	v21.4s, v21.4s, v28.4s
    2188: 4e3cf6d6     	fmax	v22.4s, v22.4s, v28.4s
    218c: 4e3cf6f7     	fmax	v23.4s, v23.4s, v28.4s
    2190: 4e3cf718     	fmax	v24.4s, v24.4s, v28.4s
    2194: 4e3cf739     	fmax	v25.4s, v25.4s, v28.4s
    2198: 4e3cf75a     	fmax	v26.4s, v26.4s, v28.4s
    219c: 4e3cf77b     	fmax	v27.4s, v27.4s, v28.4s

00000000000021a0 <label_155>:
    21a0: f100417f     	cmp	x11, #0x10
    21a4: 54000cea     	b.ge	0x2340 <label_164>
    21a8: 3618072b     	tbz	w11, #0x3, 0x228c <label_159>
    21ac: 4c9f7928     	st1	{ v8.4s }, [x9], #16
    21b0: 4c9f7929     	st1	{ v9.4s }, [x9], #16
    21b4: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
    21b8: 4c9f7b4d     	st1	{ v13.4s }, [x26], #16
    21bc: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
    21c0: 4c9f7b31     	st1	{ v17.4s }, [x25], #16
    21c4: 4c9f7b14     	st1	{ v20.4s }, [x24], #16
    21c8: 4c9f7b15     	st1	{ v21.4s }, [x24], #16
    21cc: 4c9f7af8     	st1	{ v24.4s }, [x23], #16
    21d0: 4c9f7af9     	st1	{ v25.4s }, [x23], #16
    21d4: 3610034b     	tbz	w11, #0x2, 0x223c <label_157>
    21d8: 4c9f792a     	st1	{ v10.4s }, [x9], #16
    21dc: 4c9f7b4e     	st1	{ v14.4s }, [x26], #16
    21e0: 4c9f7b32     	st1	{ v18.4s }, [x25], #16
    21e4: 4c9f7b16     	st1	{ v22.4s }, [x24], #16
    21e8: 4c9f7afa     	st1	{ v26.4s }, [x23], #16
    21ec: 360801ab     	tbz	w11, #0x1, 0x2220 <label_156>
    21f0: fc00852b     	str	d11, [x9], #0x8
    21f4: fc00874f     	str	d15, [x26], #0x8
    21f8: fc008733     	str	d19, [x25], #0x8
    21fc: fc008717     	str	d23, [x24], #0x8
    2200: fc0086fb     	str	d27, [x23], #0x8
    2204: 360009cb     	tbz	w11, #0x0, 0x233c <label_163>
    2208: 4d00812b     	st1	{ v11.s }[2], [x9]
    220c: 4d00834f     	st1	{ v15.s }[2], [x26]
    2210: 4d008333     	st1	{ v19.s }[2], [x25]
    2214: 4d008317     	st1	{ v23.s }[2], [x24]
    2218: 4d0082fb     	st1	{ v27.s }[2], [x23]
    221c: 14000048     	b	0x233c <label_163>

0000000000002220 <label_156>:
    2220: 360008eb     	tbz	w11, #0x0, 0x233c <label_163>
    2224: bd00012b     	str	s11, [x9]
    2228: bd00034f     	str	s15, [x26]
    222c: bd000333     	str	s19, [x25]
    2230: bd000317     	str	s23, [x24]
    2234: bd0002fb     	str	s27, [x23]
    2238: 14000041     	b	0x233c <label_163>

000000000000223c <label_157>:
    223c: 360801ab     	tbz	w11, #0x1, 0x2270 <label_158>
    2240: fc00852a     	str	d10, [x9], #0x8
    2244: fc00874e     	str	d14, [x26], #0x8
    2248: fc008732     	str	d18, [x25], #0x8
    224c: fc008716     	str	d22, [x24], #0x8
    2250: fc0086fa     	str	d26, [x23], #0x8
    2254: 3600074b     	tbz	w11, #0x0, 0x233c <label_163>
    2258: 4d00812a     	st1	{ v10.s }[2], [x9]
    225c: 4d00834e     	st1	{ v14.s }[2], [x26]
    2260: 4d008332     	st1	{ v18.s }[2], [x25]
    2264: 4d008316     	st1	{ v22.s }[2], [x24]
    2268: 4d0082fa     	st1	{ v26.s }[2], [x23]
    226c: 14000034     	b	0x233c <label_163>

0000000000002270 <label_158>:
    2270: 3600066b     	tbz	w11, #0x0, 0x233c <label_163>
    2274: bd00012a     	str	s10, [x9]
    2278: bd00034e     	str	s14, [x26]
    227c: bd000332     	str	s18, [x25]
    2280: bd000316     	str	s22, [x24]
    2284: bd0002fa     	str	s26, [x23]
    2288: 1400002d     	b	0x233c <label_163>

000000000000228c <label_159>:
    228c: 3610034b     	tbz	w11, #0x2, 0x22f4 <label_161>
    2290: 4c9f7928     	st1	{ v8.4s }, [x9], #16
    2294: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
    2298: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
    229c: 4c9f7b14     	st1	{ v20.4s }, [x24], #16
    22a0: 4c9f7af8     	st1	{ v24.4s }, [x23], #16
    22a4: 360801ab     	tbz	w11, #0x1, 0x22d8 <label_160>
    22a8: fc008529     	str	d9, [x9], #0x8
    22ac: fc00874d     	str	d13, [x26], #0x8
    22b0: fc008731     	str	d17, [x25], #0x8
    22b4: fc008715     	str	d21, [x24], #0x8
    22b8: fc0086f9     	str	d25, [x23], #0x8
    22bc: 3600040b     	tbz	w11, #0x0, 0x233c <label_163>
    22c0: 4d008129     	st1	{ v9.s }[2], [x9]
    22c4: 4d00834d     	st1	{ v13.s }[2], [x26]
    22c8: 4d008331     	st1	{ v17.s }[2], [x25]
    22cc: 4d008315     	st1	{ v21.s }[2], [x24]
    22d0: 4d0082f9     	st1	{ v25.s }[2], [x23]
    22d4: 1400001a     	b	0x233c <label_163>

00000000000022d8 <label_160>:
    22d8: 3600032b     	tbz	w11, #0x0, 0x233c <label_163>
    22dc: bd000129     	str	s9, [x9]
    22e0: bd00034d     	str	s13, [x26]
    22e4: bd000331     	str	s17, [x25]
    22e8: bd000315     	str	s21, [x24]
    22ec: bd0002f9     	str	s25, [x23]
    22f0: 14000013     	b	0x233c <label_163>

00000000000022f4 <label_161>:
    22f4: 360801ab     	tbz	w11, #0x1, 0x2328 <label_162>
    22f8: fc008528     	str	d8, [x9], #0x8
    22fc: fc00874c     	str	d12, [x26], #0x8
    2300: fc008730     	str	d16, [x25], #0x8
    2304: fc008714     	str	d20, [x24], #0x8
    2308: fc0086f8     	str	d24, [x23], #0x8
    230c: 3600018b     	tbz	w11, #0x0, 0x233c <label_163>
    2310: 4d008128     	st1	{ v8.s }[2], [x9]
    2314: 4d00834c     	st1	{ v12.s }[2], [x26]
    2318: 4d008330     	st1	{ v16.s }[2], [x25]
    231c: 4d008314     	st1	{ v20.s }[2], [x24]
    2320: 4d0082f8     	st1	{ v24.s }[2], [x23]
    2324: 14000006     	b	0x233c <label_163>

0000000000002328 <label_162>:
    2328: bd000128     	str	s8, [x9]
    232c: bd00034c     	str	s12, [x26]
    2330: bd000330     	str	s16, [x25]
    2334: bd000314     	str	s20, [x24]
    2338: bd0002f8     	str	s24, [x23]

000000000000233c <label_163>:
    233c: 14000016     	b	0x2394 <label_165>

0000000000002340 <label_164>:
    2340: 3d800128     	str	q8, [x9]
    2344: 3d800529     	str	q9, [x9, #0x10]
    2348: 3d80092a     	str	q10, [x9, #0x20]
    234c: 3d800d2b     	str	q11, [x9, #0x30]
    2350: 91010129     	add	x9, x9, #0x40
    2354: 3d80034c     	str	q12, [x26]
    2358: 3d80074d     	str	q13, [x26, #0x10]
    235c: 3d800b4e     	str	q14, [x26, #0x20]
    2360: 3d800f4f     	str	q15, [x26, #0x30]
    2364: 3d800330     	str	q16, [x25]
    2368: 3d800731     	str	q17, [x25, #0x10]
    236c: 3d800b32     	str	q18, [x25, #0x20]
    2370: 3d800f33     	str	q19, [x25, #0x30]
    2374: 3d800314     	str	q20, [x24]
    2378: 3d800715     	str	q21, [x24, #0x10]
    237c: 3d800b16     	str	q22, [x24, #0x20]
    2380: 3d800f17     	str	q23, [x24, #0x30]
    2384: 3d8002f8     	str	q24, [x23]
    2388: 3d8006f9     	str	q25, [x23, #0x10]
    238c: 3d800afa     	str	q26, [x23, #0x20]
    2390: 3d800efb     	str	q27, [x23, #0x30]

0000000000002394 <label_165>:
    2394: f100416b     	subs	x11, x11, #0x10
    2398: 54ffadcc     	b.gt	0x1950 <label_134>
    239c: 1400030e     	b	0x2fd4 <label_200>

00000000000023a0 <label_166>:
    23a0: f9401455     	ldr	x21, [x2, #0x28]
    23a4: f9402049     	ldr	x9, [x2, #0x40]
    23a8: d2800314     	mov	x20, #0x18              // =24
    23ac: f9400c4b     	ldr	x11, [x2, #0x18]
    23b0: f940104a     	ldr	x10, [x2, #0x20]
    23b4: 9b1426b4     	madd	x20, x21, x20, x9
    23b8: f9002054     	str	x20, [x2, #0x40]

00000000000023bc <label_167>:
    23bc: b400036a     	cbz	x10, 0x2428 <label_168>
    23c0: 3dc00148     	ldr	q8, [x10]
    23c4: 3dc00549     	ldr	q9, [x10, #0x10]
    23c8: 3dc0094a     	ldr	q10, [x10, #0x20]
    23cc: 3dc00d4b     	ldr	q11, [x10, #0x30]
    23d0: 9101014a     	add	x10, x10, #0x40
    23d4: 4ea81d0c     	mov	v12.16b, v8.16b
    23d8: 4ea91d2d     	mov	v13.16b, v9.16b
    23dc: 4ea81d10     	mov	v16.16b, v8.16b
    23e0: 4ea91d31     	mov	v17.16b, v9.16b
    23e4: 4ea81d14     	mov	v20.16b, v8.16b
    23e8: 4eaa1d4e     	mov	v14.16b, v10.16b
    23ec: 4eab1d6f     	mov	v15.16b, v11.16b
    23f0: 4eaa1d52     	mov	v18.16b, v10.16b
    23f4: 4eab1d73     	mov	v19.16b, v11.16b
    23f8: 4ea91d35     	mov	v21.16b, v9.16b
    23fc: 4eaa1d56     	mov	v22.16b, v10.16b
    2400: 4eab1d77     	mov	v23.16b, v11.16b
    2404: 4ea81d18     	mov	v24.16b, v8.16b
    2408: 4ea91d39     	mov	v25.16b, v9.16b
    240c: 4eaa1d5a     	mov	v26.16b, v10.16b
    2410: 4eab1d7b     	mov	v27.16b, v11.16b
    2414: 4ea81d1c     	mov	v28.16b, v8.16b
    2418: 4ea91d3d     	mov	v29.16b, v9.16b
    241c: 4eaa1d5e     	mov	v30.16b, v10.16b
    2420: 4eab1d7f     	mov	v31.16b, v11.16b
    2424: 140000ba     	b	0x270c <label_179>

0000000000002428 <label_168>:
    2428: 36001423     	tbz	w3, #0x0, 0x26ac <label_178>
    242c: f9401454     	ldr	x20, [x2, #0x28]
    2430: f100417f     	cmp	x11, #0x10
    2434: 8b14093a     	add	x26, x9, x20, lsl #2
    2438: 8b140b59     	add	x25, x26, x20, lsl #2
    243c: 8b140b38     	add	x24, x25, x20, lsl #2
    2440: 8b140b17     	add	x23, x24, x20, lsl #2
    2444: 8b140af6     	add	x22, x23, x20, lsl #2
    2448: 5400100a     	b.ge	0x2648 <label_177>
    244c: 361808cb     	tbz	w11, #0x3, 0x2564 <label_172>
    2450: 4cdf7928     	ld1	{ v8.4s }, [x9], #16
    2454: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
    2458: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
    245c: 4cdf7b14     	ld1	{ v20.4s }, [x24], #16
    2460: 4cdf7af8     	ld1	{ v24.4s }, [x23], #16
    2464: 4cdf7adc     	ld1	{ v28.4s }, [x22], #16
    2468: 4cdf7929     	ld1	{ v9.4s }, [x9], #16
    246c: 4cdf7b4d     	ld1	{ v13.4s }, [x26], #16
    2470: 4cdf7b31     	ld1	{ v17.4s }, [x25], #16
    2474: 4cdf7b15     	ld1	{ v21.4s }, [x24], #16
    2478: 4cdf7af9     	ld1	{ v25.4s }, [x23], #16
    247c: 4cdf7add     	ld1	{ v29.4s }, [x22], #16
    2480: 3610040b     	tbz	w11, #0x2, 0x2500 <label_170>
    2484: 4cdf792a     	ld1	{ v10.4s }, [x9], #16
    2488: 4cdf7b4e     	ld1	{ v14.4s }, [x26], #16
    248c: 4cdf7b32     	ld1	{ v18.4s }, [x25], #16
    2490: 4cdf7b16     	ld1	{ v22.4s }, [x24], #16
    2494: 4cdf7afa     	ld1	{ v26.4s }, [x23], #16
    2498: 4cdf7ade     	ld1	{ v30.4s }, [x22], #16
    249c: 3608020b     	tbz	w11, #0x1, 0x24dc <label_169>
    24a0: fc40852b     	ldr	d11, [x9], #0x8
    24a4: fc40874f     	ldr	d15, [x26], #0x8
    24a8: d2800714     	mov	x20, #0x38              // =56
    24ac: fc408733     	ldr	d19, [x25], #0x8
    24b0: fc408717     	ldr	d23, [x24], #0x8
    24b4: fc4086fb     	ldr	d27, [x23], #0x8
    24b8: fc4086df     	ldr	d31, [x22], #0x8
    24bc: 36000c2b     	tbz	w11, #0x0, 0x2640 <label_176>
    24c0: 4d40812b     	ld1	{ v11.s }[2], [x9]
    24c4: 4d40834f     	ld1	{ v15.s }[2], [x26]
    24c8: 4d408333     	ld1	{ v19.s }[2], [x25]
    24cc: 4d408317     	ld1	{ v23.s }[2], [x24]
    24d0: 4d4082fb     	ld1	{ v27.s }[2], [x23]
    24d4: 4d4082df     	ld1	{ v31.s }[2], [x22]
    24d8: 1400005a     	b	0x2640 <label_176>

00000000000024dc <label_169>:
    24dc: d2800614     	mov	x20, #0x30              // =48
    24e0: 36000b0b     	tbz	w11, #0x0, 0x2640 <label_176>
    24e4: bd40012b     	ldr	s11, [x9]
    24e8: bd40034f     	ldr	s15, [x26]
    24ec: bd400333     	ldr	s19, [x25]
    24f0: bd400317     	ldr	s23, [x24]
    24f4: bd4002fb     	ldr	s27, [x23]
    24f8: bd4002df     	ldr	s31, [x22]
    24fc: 14000051     	b	0x2640 <label_176>

0000000000002500 <label_170>:
    2500: 3608020b     	tbz	w11, #0x1, 0x2540 <label_171>
    2504: fc40852a     	ldr	d10, [x9], #0x8
    2508: fc40874e     	ldr	d14, [x26], #0x8
    250c: d2800514     	mov	x20, #0x28              // =40
    2510: fc408732     	ldr	d18, [x25], #0x8
    2514: fc408716     	ldr	d22, [x24], #0x8
    2518: fc4086fa     	ldr	d26, [x23], #0x8
    251c: fc4086de     	ldr	d30, [x22], #0x8
    2520: 3600090b     	tbz	w11, #0x0, 0x2640 <label_176>
    2524: 4d40812a     	ld1	{ v10.s }[2], [x9]
    2528: 4d40834e     	ld1	{ v14.s }[2], [x26]
    252c: 4d408332     	ld1	{ v18.s }[2], [x25]
    2530: 4d408316     	ld1	{ v22.s }[2], [x24]
    2534: 4d4082fa     	ld1	{ v26.s }[2], [x23]
    2538: 4d4082de     	ld1	{ v30.s }[2], [x22]
    253c: 14000041     	b	0x2640 <label_176>

0000000000002540 <label_171>:
    2540: d2800414     	mov	x20, #0x20              // =32
    2544: 360007eb     	tbz	w11, #0x0, 0x2640 <label_176>
    2548: bd40012a     	ldr	s10, [x9]
    254c: bd40034e     	ldr	s14, [x26]
    2550: bd400332     	ldr	s18, [x25]
    2554: bd400316     	ldr	s22, [x24]
    2558: bd4002fa     	ldr	s26, [x23]
    255c: bd4002de     	ldr	s30, [x22]
    2560: 14000038     	b	0x2640 <label_176>

0000000000002564 <label_172>:
    2564: 3610040b     	tbz	w11, #0x2, 0x25e4 <label_174>
    2568: 4cdf7928     	ld1	{ v8.4s }, [x9], #16
    256c: 4cdf7b4c     	ld1	{ v12.4s }, [x26], #16
    2570: 4cdf7b30     	ld1	{ v16.4s }, [x25], #16
    2574: 4cdf7b14     	ld1	{ v20.4s }, [x24], #16
    2578: 4cdf7af8     	ld1	{ v24.4s }, [x23], #16
    257c: 4cdf7adc     	ld1	{ v28.4s }, [x22], #16
    2580: 3608020b     	tbz	w11, #0x1, 0x25c0 <label_173>
    2584: fc408529     	ldr	d9, [x9], #0x8
    2588: fc40874d     	ldr	d13, [x26], #0x8
    258c: d2800314     	mov	x20, #0x18              // =24
    2590: fc408731     	ldr	d17, [x25], #0x8
    2594: fc408715     	ldr	d21, [x24], #0x8
    2598: fc4086f9     	ldr	d25, [x23], #0x8
    259c: fc4086dd     	ldr	d29, [x22], #0x8
    25a0: 3600050b     	tbz	w11, #0x0, 0x2640 <label_176>
    25a4: 4d408129     	ld1	{ v9.s }[2], [x9]
    25a8: 4d40834d     	ld1	{ v13.s }[2], [x26]
    25ac: 4d408331     	ld1	{ v17.s }[2], [x25]
    25b0: 4d408315     	ld1	{ v21.s }[2], [x24]
    25b4: 4d4082f9     	ld1	{ v25.s }[2], [x23]
    25b8: 4d4082dd     	ld1	{ v29.s }[2], [x22]
    25bc: 14000021     	b	0x2640 <label_176>

00000000000025c0 <label_173>:
    25c0: d2800214     	mov	x20, #0x10              // =16
    25c4: 360003eb     	tbz	w11, #0x0, 0x2640 <label_176>
    25c8: bd400129     	ldr	s9, [x9]
    25cc: bd40034d     	ldr	s13, [x26]
    25d0: bd400331     	ldr	s17, [x25]
    25d4: bd400315     	ldr	s21, [x24]
    25d8: bd4002f9     	ldr	s25, [x23]
    25dc: bd4002dd     	ldr	s29, [x22]
    25e0: 14000018     	b	0x2640 <label_176>

00000000000025e4 <label_174>:
    25e4: 3608020b     	tbz	w11, #0x1, 0x2624 <label_175>
    25e8: fc408528     	ldr	d8, [x9], #0x8
    25ec: fc40874c     	ldr	d12, [x26], #0x8
    25f0: d2800114     	mov	x20, #0x8               // =8
    25f4: fc408730     	ldr	d16, [x25], #0x8
    25f8: fc408714     	ldr	d20, [x24], #0x8
    25fc: fc4086f8     	ldr	d24, [x23], #0x8
    2600: fc4086dc     	ldr	d28, [x22], #0x8
    2604: 360001eb     	tbz	w11, #0x0, 0x2640 <label_176>
    2608: 4d408128     	ld1	{ v8.s }[2], [x9]
    260c: 4d40834c     	ld1	{ v12.s }[2], [x26]
    2610: 4d408330     	ld1	{ v16.s }[2], [x25]
    2614: 4d408314     	ld1	{ v20.s }[2], [x24]
    2618: 4d4082f8     	ld1	{ v24.s }[2], [x23]
    261c: 4d4082dc     	ld1	{ v28.s }[2], [x22]
    2620: 14000008     	b	0x2640 <label_176>

0000000000002624 <label_175>:
    2624: bd400128     	ldr	s8, [x9]
    2628: bd40034c     	ldr	s12, [x26]
    262c: d2800014     	mov	x20, #0x0               // =0
    2630: bd400330     	ldr	s16, [x25]
    2634: bd400314     	ldr	s20, [x24]
    2638: bd4002f8     	ldr	s24, [x23]
    263c: bd4002dc     	ldr	s28, [x22]

0000000000002640 <label_176>:
    2640: cb140129     	sub	x9, x9, x20
    2644: 14000032     	b	0x270c <label_179>

0000000000002648 <label_177>:
    2648: 3dc00128     	ldr	q8, [x9]
    264c: 3dc00529     	ldr	q9, [x9, #0x10]
    2650: 3dc0092a     	ldr	q10, [x9, #0x20]
    2654: 3dc00d2b     	ldr	q11, [x9, #0x30]
    2658: 3dc0034c     	ldr	q12, [x26]
    265c: 3dc0074d     	ldr	q13, [x26, #0x10]
    2660: 3dc00b4e     	ldr	q14, [x26, #0x20]
    2664: 3dc00f4f     	ldr	q15, [x26, #0x30]
    2668: 3dc00330     	ldr	q16, [x25]
    266c: 3dc00731     	ldr	q17, [x25, #0x10]
    2670: 3dc00b32     	ldr	q18, [x25, #0x20]
    2674: 3dc00f33     	ldr	q19, [x25, #0x30]
    2678: 3dc00314     	ldr	q20, [x24]
    267c: 3dc00715     	ldr	q21, [x24, #0x10]
    2680: 3dc00b16     	ldr	q22, [x24, #0x20]
    2684: 3dc00f17     	ldr	q23, [x24, #0x30]
    2688: 3dc002f8     	ldr	q24, [x23]
    268c: 3dc006f9     	ldr	q25, [x23, #0x10]
    2690: 3dc00afa     	ldr	q26, [x23, #0x20]
    2694: 3dc00efb     	ldr	q27, [x23, #0x30]
    2698: 3dc002dc     	ldr	q28, [x22]
    269c: 3dc006dd     	ldr	q29, [x22, #0x10]
    26a0: 3dc00ade     	ldr	q30, [x22, #0x20]
    26a4: 3dc00edf     	ldr	q31, [x22, #0x30]
    26a8: 14000019     	b	0x270c <label_179>

00000000000026ac <label_178>:
    26ac: 4f00e408     	movi	v8.16b, #0x0
    26b0: 4f00e409     	movi	v9.16b, #0x0
    26b4: 4f00e40a     	movi	v10.16b, #0x0
    26b8: 4f00e40b     	movi	v11.16b, #0x0
    26bc: 4f00e40c     	movi	v12.16b, #0x0
    26c0: 4f00e40d     	movi	v13.16b, #0x0
    26c4: 4f00e40e     	movi	v14.16b, #0x0
    26c8: 4f00e40f     	movi	v15.16b, #0x0
    26cc: 4f00e410     	movi	v16.16b, #0x0
    26d0: 4f00e411     	movi	v17.16b, #0x0
    26d4: 4f00e412     	movi	v18.16b, #0x0
    26d8: 4f00e413     	movi	v19.16b, #0x0
    26dc: 4f00e414     	movi	v20.16b, #0x0
    26e0: 4f00e415     	movi	v21.16b, #0x0
    26e4: 4f00e416     	movi	v22.16b, #0x0
    26e8: 4f00e417     	movi	v23.16b, #0x0
    26ec: 4f00e418     	movi	v24.16b, #0x0
    26f0: 4f00e419     	movi	v25.16b, #0x0
    26f4: 4f00e41a     	movi	v26.16b, #0x0
    26f8: 4f00e41b     	movi	v27.16b, #0x0
    26fc: 4f00e41c     	movi	v28.16b, #0x0
    2700: 4f00e41d     	movi	v29.16b, #0x0
    2704: 4f00e41e     	movi	v30.16b, #0x0
    2708: 4f00e41f     	movi	v31.16b, #0x0

000000000000270c <label_179>:
    270c: d280001c     	mov	x28, #0x0               // =0

0000000000002710 <label_180>:
    2710: f9400854     	ldr	x20, [x2, #0x10]
    2714: f9401c55     	ldr	x21, [x2, #0x38]
    2718: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
    271c: 36180243     	tbz	w3, #0x3, 0x2764 <label_181>
    2720: f87c7814     	ldr	x20, [x0, x28, lsl #3]
    2724: 8b150e94     	add	x20, x20, x21, lsl #3
    2728: f940029a     	ldr	x26, [x20]
    272c: f9400699     	ldr	x25, [x20, #0x8]
    2730: f9400a98     	ldr	x24, [x20, #0x10]
    2734: f9400e97     	ldr	x23, [x20, #0x18]
    2738: f9401296     	ldr	x22, [x20, #0x20]
    273c: f9401695     	ldr	x21, [x20, #0x28]
    2740: b50001fc     	cbnz	x28, 0x277c <label_182>
    2744: f9401854     	ldr	x20, [x2, #0x30]
    2748: 8b140b5a     	add	x26, x26, x20, lsl #2
    274c: 8b140b39     	add	x25, x25, x20, lsl #2
    2750: 8b140b18     	add	x24, x24, x20, lsl #2
    2754: 8b140af7     	add	x23, x23, x20, lsl #2
    2758: 8b140ad6     	add	x22, x22, x20, lsl #2
    275c: 8b140ab5     	add	x21, x21, x20, lsl #2
    2760: 14000007     	b	0x277c <label_182>

0000000000002764 <label_181>:
    2764: aa0003fa     	mov	x26, x0
    2768: 8b150b59     	add	x25, x26, x21, lsl #2
    276c: 8b150b38     	add	x24, x25, x21, lsl #2
    2770: 8b150b17     	add	x23, x24, x21, lsl #2
    2774: 8b150af6     	add	x22, x23, x21, lsl #2
    2778: 8b150ad5     	add	x21, x22, x21, lsl #2

000000000000277c <label_182>:
    277c: f100137f     	cmp	x27, #0x4
    2780: 540021ab     	b.lt	0x2bb4 <label_185>
    2784: 3dc00340     	ldr	q0, [x26]
    2788: 3dc00321     	ldr	q1, [x25]
    278c: f100237f     	cmp	x27, #0x8
    2790: 3dc00302     	ldr	q2, [x24]
    2794: 3dc002e3     	ldr	q3, [x23]
    2798: 3dc002c4     	ldr	q4, [x22]
    279c: 3dc002a5     	ldr	q5, [x21]
    27a0: 3dc00146     	ldr	q6, [x10]
    27a4: 3dc00547     	ldr	q7, [x10, #0x10]
    27a8: 540010eb     	b.lt	0x29c4 <label_184>

00000000000027ac <label_183>:
    27ac: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    27b0: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    27b4: d100137b     	sub	x27, x27, #0x4
    27b8: 9100435a     	add	x26, x26, #0x10
    27bc: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    27c0: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    27c4: 91004339     	add	x25, x25, #0x10
    27c8: 91004318     	add	x24, x24, #0x10
    27cc: 4f8410d8     	fmla	v24.4s, v6.4s, v4.s[0]
    27d0: 4f8510dc     	fmla	v28.4s, v6.4s, v5.s[0]
    27d4: 3dc00946     	ldr	q6, [x10, #0x20]
    27d8: 910042f7     	add	x23, x23, #0x10
    27dc: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    27e0: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    27e4: 910042d6     	add	x22, x22, #0x10
    27e8: 910042b5     	add	x21, x21, #0x10
    27ec: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    27f0: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    27f4: f100237f     	cmp	x27, #0x8
    27f8: f9804340     	prfm	pldl1keep, [x26, #0x80]
    27fc: 4f8410f9     	fmla	v25.4s, v7.4s, v4.s[0]
    2800: 4f8510fd     	fmla	v29.4s, v7.4s, v5.s[0]
    2804: 3dc00d47     	ldr	q7, [x10, #0x30]
    2808: f9804320     	prfm	pldl1keep, [x25, #0x80]
    280c: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    2810: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    2814: f9804300     	prfm	pldl1keep, [x24, #0x80]
    2818: f98042e0     	prfm	pldl1keep, [x23, #0x80]
    281c: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    2820: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    2824: f98042c0     	prfm	pldl1keep, [x22, #0x80]
    2828: f98042a0     	prfm	pldl1keep, [x21, #0x80]
    282c: 4f8410da     	fmla	v26.4s, v6.4s, v4.s[0]
    2830: 4f8510de     	fmla	v30.4s, v6.4s, v5.s[0]
    2834: 3dc01146     	ldr	q6, [x10, #0x40]
    2838: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    283c: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    2840: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    2844: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    2848: 4f8410fb     	fmla	v27.4s, v7.4s, v4.s[0]
    284c: 4f8510ff     	fmla	v31.4s, v7.4s, v5.s[0]
    2850: 3dc01547     	ldr	q7, [x10, #0x50]
    2854: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
    2858: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
    285c: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
    2860: 4fa310d4     	fmla	v20.4s, v6.4s, v3.s[1]
    2864: 4fa410d8     	fmla	v24.4s, v6.4s, v4.s[1]
    2868: 4fa510dc     	fmla	v28.4s, v6.4s, v5.s[1]
    286c: 3dc01946     	ldr	q6, [x10, #0x60]
    2870: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
    2874: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
    2878: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
    287c: 4fa310f5     	fmla	v21.4s, v7.4s, v3.s[1]
    2880: 4fa410f9     	fmla	v25.4s, v7.4s, v4.s[1]
    2884: 4fa510fd     	fmla	v29.4s, v7.4s, v5.s[1]
    2888: 3dc01d47     	ldr	q7, [x10, #0x70]
    288c: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
    2890: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
    2894: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
    2898: 4fa310d6     	fmla	v22.4s, v6.4s, v3.s[1]
    289c: 4fa410da     	fmla	v26.4s, v6.4s, v4.s[1]
    28a0: 4fa510de     	fmla	v30.4s, v6.4s, v5.s[1]
    28a4: 3dc02146     	ldr	q6, [x10, #0x80]
    28a8: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
    28ac: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
    28b0: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
    28b4: 4fa310f7     	fmla	v23.4s, v7.4s, v3.s[1]
    28b8: 4fa410fb     	fmla	v27.4s, v7.4s, v4.s[1]
    28bc: 4fa510ff     	fmla	v31.4s, v7.4s, v5.s[1]
    28c0: 3dc02547     	ldr	q7, [x10, #0x90]
    28c4: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
    28c8: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
    28cc: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
    28d0: 4f8318d4     	fmla	v20.4s, v6.4s, v3.s[2]
    28d4: 4f8418d8     	fmla	v24.4s, v6.4s, v4.s[2]
    28d8: 4f8518dc     	fmla	v28.4s, v6.4s, v5.s[2]
    28dc: 3dc02946     	ldr	q6, [x10, #0xa0]
    28e0: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
    28e4: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
    28e8: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
    28ec: 4f8318f5     	fmla	v21.4s, v7.4s, v3.s[2]
    28f0: 4f8418f9     	fmla	v25.4s, v7.4s, v4.s[2]
    28f4: 4f8518fd     	fmla	v29.4s, v7.4s, v5.s[2]
    28f8: 3dc02d47     	ldr	q7, [x10, #0xb0]
    28fc: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
    2900: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
    2904: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
    2908: 4f8318d6     	fmla	v22.4s, v6.4s, v3.s[2]
    290c: 4f8418da     	fmla	v26.4s, v6.4s, v4.s[2]
    2910: 4f8518de     	fmla	v30.4s, v6.4s, v5.s[2]
    2914: 3dc03146     	ldr	q6, [x10, #0xc0]
    2918: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
    291c: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
    2920: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
    2924: 4f8318f7     	fmla	v23.4s, v7.4s, v3.s[2]
    2928: 4f8418fb     	fmla	v27.4s, v7.4s, v4.s[2]
    292c: 4f8518ff     	fmla	v31.4s, v7.4s, v5.s[2]
    2930: 3dc03547     	ldr	q7, [x10, #0xd0]
    2934: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
    2938: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
    293c: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
    2940: 4fa318d4     	fmla	v20.4s, v6.4s, v3.s[3]
    2944: 4fa418d8     	fmla	v24.4s, v6.4s, v4.s[3]
    2948: 4fa518dc     	fmla	v28.4s, v6.4s, v5.s[3]
    294c: 3dc03946     	ldr	q6, [x10, #0xe0]
    2950: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
    2954: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
    2958: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
    295c: 4fa318f5     	fmla	v21.4s, v7.4s, v3.s[3]
    2960: 4fa418f9     	fmla	v25.4s, v7.4s, v4.s[3]
    2964: 4fa518fd     	fmla	v29.4s, v7.4s, v5.s[3]
    2968: 3dc03d47     	ldr	q7, [x10, #0xf0]
    296c: 9104014a     	add	x10, x10, #0x100
    2970: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
    2974: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
    2978: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
    297c: 4fa318d6     	fmla	v22.4s, v6.4s, v3.s[3]
    2980: 4fa418da     	fmla	v26.4s, v6.4s, v4.s[3]
    2984: 4fa518de     	fmla	v30.4s, v6.4s, v5.s[3]
    2988: 3dc00146     	ldr	q6, [x10]
    298c: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
    2990: 3dc00340     	ldr	q0, [x26]
    2994: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
    2998: 3dc00321     	ldr	q1, [x25]
    299c: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]
    29a0: 3dc00302     	ldr	q2, [x24]
    29a4: 4fa318f7     	fmla	v23.4s, v7.4s, v3.s[3]
    29a8: 3dc002e3     	ldr	q3, [x23]
    29ac: 4fa418fb     	fmla	v27.4s, v7.4s, v4.s[3]
    29b0: 3dc002c4     	ldr	q4, [x22]
    29b4: 4fa518ff     	fmla	v31.4s, v7.4s, v5.s[3]
    29b8: 3dc002a5     	ldr	q5, [x21]
    29bc: 3dc00547     	ldr	q7, [x10, #0x10]
    29c0: 54ffef6a     	b.ge	0x27ac <label_183>

00000000000029c4 <label_184>:
    29c4: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    29c8: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    29cc: 9100435a     	add	x26, x26, #0x10
    29d0: 91004339     	add	x25, x25, #0x10
    29d4: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    29d8: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    29dc: 91004318     	add	x24, x24, #0x10
    29e0: 910042f7     	add	x23, x23, #0x10
    29e4: 4f8410d8     	fmla	v24.4s, v6.4s, v4.s[0]
    29e8: 4f8510dc     	fmla	v28.4s, v6.4s, v5.s[0]
    29ec: 3dc00946     	ldr	q6, [x10, #0x20]
    29f0: 910042d6     	add	x22, x22, #0x10
    29f4: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    29f8: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    29fc: 910042b5     	add	x21, x21, #0x10
    2a00: f9804340     	prfm	pldl1keep, [x26, #0x80]
    2a04: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    2a08: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    2a0c: f9804320     	prfm	pldl1keep, [x25, #0x80]
    2a10: f9804300     	prfm	pldl1keep, [x24, #0x80]
    2a14: 4f8410f9     	fmla	v25.4s, v7.4s, v4.s[0]
    2a18: 4f8510fd     	fmla	v29.4s, v7.4s, v5.s[0]
    2a1c: 3dc00d47     	ldr	q7, [x10, #0x30]
    2a20: f98042e0     	prfm	pldl1keep, [x23, #0x80]
    2a24: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    2a28: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    2a2c: d100137b     	sub	x27, x27, #0x4
    2a30: f98042c0     	prfm	pldl1keep, [x22, #0x80]
    2a34: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    2a38: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    2a3c: f98042a0     	prfm	pldl1keep, [x21, #0x80]
    2a40: 4f8410da     	fmla	v26.4s, v6.4s, v4.s[0]
    2a44: 4f8510de     	fmla	v30.4s, v6.4s, v5.s[0]
    2a48: 3dc01146     	ldr	q6, [x10, #0x40]
    2a4c: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    2a50: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    2a54: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    2a58: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    2a5c: 4f8410fb     	fmla	v27.4s, v7.4s, v4.s[0]
    2a60: 4f8510ff     	fmla	v31.4s, v7.4s, v5.s[0]
    2a64: 3dc01547     	ldr	q7, [x10, #0x50]
    2a68: 4fa010c8     	fmla	v8.4s, v6.4s, v0.s[1]
    2a6c: 4fa110cc     	fmla	v12.4s, v6.4s, v1.s[1]
    2a70: 4fa210d0     	fmla	v16.4s, v6.4s, v2.s[1]
    2a74: 4fa310d4     	fmla	v20.4s, v6.4s, v3.s[1]
    2a78: 4fa410d8     	fmla	v24.4s, v6.4s, v4.s[1]
    2a7c: 4fa510dc     	fmla	v28.4s, v6.4s, v5.s[1]
    2a80: 3dc01946     	ldr	q6, [x10, #0x60]
    2a84: 4fa010e9     	fmla	v9.4s, v7.4s, v0.s[1]
    2a88: 4fa110ed     	fmla	v13.4s, v7.4s, v1.s[1]
    2a8c: 4fa210f1     	fmla	v17.4s, v7.4s, v2.s[1]
    2a90: 4fa310f5     	fmla	v21.4s, v7.4s, v3.s[1]
    2a94: 4fa410f9     	fmla	v25.4s, v7.4s, v4.s[1]
    2a98: 4fa510fd     	fmla	v29.4s, v7.4s, v5.s[1]
    2a9c: 3dc01d47     	ldr	q7, [x10, #0x70]
    2aa0: 4fa010ca     	fmla	v10.4s, v6.4s, v0.s[1]
    2aa4: 4fa110ce     	fmla	v14.4s, v6.4s, v1.s[1]
    2aa8: 4fa210d2     	fmla	v18.4s, v6.4s, v2.s[1]
    2aac: 4fa310d6     	fmla	v22.4s, v6.4s, v3.s[1]
    2ab0: 4fa410da     	fmla	v26.4s, v6.4s, v4.s[1]
    2ab4: 4fa510de     	fmla	v30.4s, v6.4s, v5.s[1]
    2ab8: 3dc02146     	ldr	q6, [x10, #0x80]
    2abc: 4fa010eb     	fmla	v11.4s, v7.4s, v0.s[1]
    2ac0: 4fa110ef     	fmla	v15.4s, v7.4s, v1.s[1]
    2ac4: 4fa210f3     	fmla	v19.4s, v7.4s, v2.s[1]
    2ac8: 4fa310f7     	fmla	v23.4s, v7.4s, v3.s[1]
    2acc: 4fa410fb     	fmla	v27.4s, v7.4s, v4.s[1]
    2ad0: 4fa510ff     	fmla	v31.4s, v7.4s, v5.s[1]
    2ad4: 3dc02547     	ldr	q7, [x10, #0x90]
    2ad8: 4f8018c8     	fmla	v8.4s, v6.4s, v0.s[2]
    2adc: 4f8118cc     	fmla	v12.4s, v6.4s, v1.s[2]
    2ae0: 4f8218d0     	fmla	v16.4s, v6.4s, v2.s[2]
    2ae4: 4f8318d4     	fmla	v20.4s, v6.4s, v3.s[2]
    2ae8: 4f8418d8     	fmla	v24.4s, v6.4s, v4.s[2]
    2aec: 4f8518dc     	fmla	v28.4s, v6.4s, v5.s[2]
    2af0: 3dc02946     	ldr	q6, [x10, #0xa0]
    2af4: 4f8018e9     	fmla	v9.4s, v7.4s, v0.s[2]
    2af8: 4f8118ed     	fmla	v13.4s, v7.4s, v1.s[2]
    2afc: 4f8218f1     	fmla	v17.4s, v7.4s, v2.s[2]
    2b00: 4f8318f5     	fmla	v21.4s, v7.4s, v3.s[2]
    2b04: 4f8418f9     	fmla	v25.4s, v7.4s, v4.s[2]
    2b08: 4f8518fd     	fmla	v29.4s, v7.4s, v5.s[2]
    2b0c: 3dc02d47     	ldr	q7, [x10, #0xb0]
    2b10: 4f8018ca     	fmla	v10.4s, v6.4s, v0.s[2]
    2b14: 4f8118ce     	fmla	v14.4s, v6.4s, v1.s[2]
    2b18: 4f8218d2     	fmla	v18.4s, v6.4s, v2.s[2]
    2b1c: 4f8318d6     	fmla	v22.4s, v6.4s, v3.s[2]
    2b20: 4f8418da     	fmla	v26.4s, v6.4s, v4.s[2]
    2b24: 4f8518de     	fmla	v30.4s, v6.4s, v5.s[2]
    2b28: 3dc03146     	ldr	q6, [x10, #0xc0]
    2b2c: 4f8018eb     	fmla	v11.4s, v7.4s, v0.s[2]
    2b30: 4f8118ef     	fmla	v15.4s, v7.4s, v1.s[2]
    2b34: 4f8218f3     	fmla	v19.4s, v7.4s, v2.s[2]
    2b38: 4f8318f7     	fmla	v23.4s, v7.4s, v3.s[2]
    2b3c: 4f8418fb     	fmla	v27.4s, v7.4s, v4.s[2]
    2b40: 4f8518ff     	fmla	v31.4s, v7.4s, v5.s[2]
    2b44: 3dc03547     	ldr	q7, [x10, #0xd0]
    2b48: 4fa018c8     	fmla	v8.4s, v6.4s, v0.s[3]
    2b4c: 4fa118cc     	fmla	v12.4s, v6.4s, v1.s[3]
    2b50: 4fa218d0     	fmla	v16.4s, v6.4s, v2.s[3]
    2b54: 4fa318d4     	fmla	v20.4s, v6.4s, v3.s[3]
    2b58: 4fa418d8     	fmla	v24.4s, v6.4s, v4.s[3]
    2b5c: 4fa518dc     	fmla	v28.4s, v6.4s, v5.s[3]
    2b60: 3dc03946     	ldr	q6, [x10, #0xe0]
    2b64: 4fa018e9     	fmla	v9.4s, v7.4s, v0.s[3]
    2b68: 4fa118ed     	fmla	v13.4s, v7.4s, v1.s[3]
    2b6c: 4fa218f1     	fmla	v17.4s, v7.4s, v2.s[3]
    2b70: 4fa318f5     	fmla	v21.4s, v7.4s, v3.s[3]
    2b74: 4fa418f9     	fmla	v25.4s, v7.4s, v4.s[3]
    2b78: 4fa518fd     	fmla	v29.4s, v7.4s, v5.s[3]
    2b7c: 3dc03d47     	ldr	q7, [x10, #0xf0]
    2b80: 9104014a     	add	x10, x10, #0x100
    2b84: 4fa018ca     	fmla	v10.4s, v6.4s, v0.s[3]
    2b88: 4fa118ce     	fmla	v14.4s, v6.4s, v1.s[3]
    2b8c: 4fa218d2     	fmla	v18.4s, v6.4s, v2.s[3]
    2b90: 4fa318d6     	fmla	v22.4s, v6.4s, v3.s[3]
    2b94: 4fa418da     	fmla	v26.4s, v6.4s, v4.s[3]
    2b98: 4fa518de     	fmla	v30.4s, v6.4s, v5.s[3]
    2b9c: 4fa018eb     	fmla	v11.4s, v7.4s, v0.s[3]
    2ba0: 4fa118ef     	fmla	v15.4s, v7.4s, v1.s[3]
    2ba4: 4fa218f3     	fmla	v19.4s, v7.4s, v2.s[3]
    2ba8: 4fa318f7     	fmla	v23.4s, v7.4s, v3.s[3]
    2bac: 4fa418fb     	fmla	v27.4s, v7.4s, v4.s[3]
    2bb0: 4fa518ff     	fmla	v31.4s, v7.4s, v5.s[3]

0000000000002bb4 <label_185>:
    2bb4: b40004db     	cbz	x27, 0x2c4c <label_187>

0000000000002bb8 <label_186>:
    2bb8: bc404740     	ldr	s0, [x26], #0x4
    2bbc: bc404721     	ldr	s1, [x25], #0x4
    2bc0: d100077b     	sub	x27, x27, #0x1
    2bc4: bc404702     	ldr	s2, [x24], #0x4
    2bc8: bc4046e3     	ldr	s3, [x23], #0x4
    2bcc: bc4046c4     	ldr	s4, [x22], #0x4
    2bd0: bc4046a5     	ldr	s5, [x21], #0x4
    2bd4: 3dc00146     	ldr	q6, [x10]
    2bd8: 3dc00547     	ldr	q7, [x10, #0x10]
    2bdc: 4f8010c8     	fmla	v8.4s, v6.4s, v0.s[0]
    2be0: 4f8110cc     	fmla	v12.4s, v6.4s, v1.s[0]
    2be4: 4f8210d0     	fmla	v16.4s, v6.4s, v2.s[0]
    2be8: 4f8310d4     	fmla	v20.4s, v6.4s, v3.s[0]
    2bec: 4f8410d8     	fmla	v24.4s, v6.4s, v4.s[0]
    2bf0: 4f8510dc     	fmla	v28.4s, v6.4s, v5.s[0]
    2bf4: 3dc00946     	ldr	q6, [x10, #0x20]
    2bf8: 4f8010e9     	fmla	v9.4s, v7.4s, v0.s[0]
    2bfc: 4f8110ed     	fmla	v13.4s, v7.4s, v1.s[0]
    2c00: 4f8210f1     	fmla	v17.4s, v7.4s, v2.s[0]
    2c04: 4f8310f5     	fmla	v21.4s, v7.4s, v3.s[0]
    2c08: 4f8410f9     	fmla	v25.4s, v7.4s, v4.s[0]
    2c0c: 4f8510fd     	fmla	v29.4s, v7.4s, v5.s[0]
    2c10: 3dc00d47     	ldr	q7, [x10, #0x30]
    2c14: 9101014a     	add	x10, x10, #0x40
    2c18: 4f8010ca     	fmla	v10.4s, v6.4s, v0.s[0]
    2c1c: 4f8110ce     	fmla	v14.4s, v6.4s, v1.s[0]
    2c20: 4f8210d2     	fmla	v18.4s, v6.4s, v2.s[0]
    2c24: 4f8310d6     	fmla	v22.4s, v6.4s, v3.s[0]
    2c28: 4f8410da     	fmla	v26.4s, v6.4s, v4.s[0]
    2c2c: 4f8510de     	fmla	v30.4s, v6.4s, v5.s[0]
    2c30: 4f8010eb     	fmla	v11.4s, v7.4s, v0.s[0]
    2c34: 4f8110ef     	fmla	v15.4s, v7.4s, v1.s[0]
    2c38: 4f8210f3     	fmla	v19.4s, v7.4s, v2.s[0]
    2c3c: 4f8310f7     	fmla	v23.4s, v7.4s, v3.s[0]
    2c40: 4f8410fb     	fmla	v27.4s, v7.4s, v4.s[0]
    2c44: 4f8510ff     	fmla	v31.4s, v7.4s, v5.s[0]
    2c48: b5fffb9b     	cbnz	x27, 0x2bb8 <label_186>

0000000000002c4c <label_187>:
    2c4c: b9400854     	ldr	w20, [x2, #0x8]
    2c50: 9100079c     	add	x28, x28, #0x1
    2c54: eb14039f     	cmp	x28, x20
    2c58: 54ffd5c1     	b.ne	0x2710 <label_180>
    2c5c: f9401454     	ldr	x20, [x2, #0x28]
    2c60: f9800130     	prfm	pstl1keep, [x9]
    2c64: 8b14093a     	add	x26, x9, x20, lsl #2
    2c68: f9800350     	prfm	pstl1keep, [x26]
    2c6c: 8b140b59     	add	x25, x26, x20, lsl #2
    2c70: f9800330     	prfm	pstl1keep, [x25]
    2c74: 8b140b38     	add	x24, x25, x20, lsl #2
    2c78: f9800310     	prfm	pstl1keep, [x24]
    2c7c: 8b140b17     	add	x23, x24, x20, lsl #2
    2c80: 8b140af6     	add	x22, x23, x20, lsl #2
    2c84: f98002f0     	prfm	pstl1keep, [x23]
    2c88: f98002d0     	prfm	pstl1keep, [x22]
    2c8c: 360806a3     	tbz	w3, #0x1, 0x2d60 <label_188>
    2c90: 91000055     	add	x21, x2, #0x0
    2c94: 91001054     	add	x20, x2, #0x4
    2c98: 4d40caa1     	ld1r	{ v1.4s }, [x21]
    2c9c: 4d40ca80     	ld1r	{ v0.4s }, [x20]
    2ca0: 4ea1f508     	fmin	v8.4s, v8.4s, v1.4s
    2ca4: 4ea1f529     	fmin	v9.4s, v9.4s, v1.4s
    2ca8: 4ea1f54a     	fmin	v10.4s, v10.4s, v1.4s
    2cac: 4ea1f56b     	fmin	v11.4s, v11.4s, v1.4s
    2cb0: 4ea1f58c     	fmin	v12.4s, v12.4s, v1.4s
    2cb4: 4ea1f5ad     	fmin	v13.4s, v13.4s, v1.4s
    2cb8: 4ea1f5ce     	fmin	v14.4s, v14.4s, v1.4s
    2cbc: 4ea1f5ef     	fmin	v15.4s, v15.4s, v1.4s
    2cc0: 4ea1f610     	fmin	v16.4s, v16.4s, v1.4s
    2cc4: 4ea1f631     	fmin	v17.4s, v17.4s, v1.4s
    2cc8: 4ea1f652     	fmin	v18.4s, v18.4s, v1.4s
    2ccc: 4ea1f673     	fmin	v19.4s, v19.4s, v1.4s
    2cd0: 4ea1f694     	fmin	v20.4s, v20.4s, v1.4s
    2cd4: 4ea1f6b5     	fmin	v21.4s, v21.4s, v1.4s
    2cd8: 4ea1f6d6     	fmin	v22.4s, v22.4s, v1.4s
    2cdc: 4ea1f6f7     	fmin	v23.4s, v23.4s, v1.4s
    2ce0: 4ea1f718     	fmin	v24.4s, v24.4s, v1.4s
    2ce4: 4ea1f739     	fmin	v25.4s, v25.4s, v1.4s
    2ce8: 4ea1f75a     	fmin	v26.4s, v26.4s, v1.4s
    2cec: 4ea1f77b     	fmin	v27.4s, v27.4s, v1.4s
    2cf0: 4ea1f79c     	fmin	v28.4s, v28.4s, v1.4s
    2cf4: 4ea1f7bd     	fmin	v29.4s, v29.4s, v1.4s
    2cf8: 4ea1f7de     	fmin	v30.4s, v30.4s, v1.4s
    2cfc: 4ea1f7ff     	fmin	v31.4s, v31.4s, v1.4s
    2d00: 4e20f508     	fmax	v8.4s, v8.4s, v0.4s
    2d04: 4e20f529     	fmax	v9.4s, v9.4s, v0.4s
    2d08: 4e20f54a     	fmax	v10.4s, v10.4s, v0.4s
    2d0c: 4e20f56b     	fmax	v11.4s, v11.4s, v0.4s
    2d10: 4e20f58c     	fmax	v12.4s, v12.4s, v0.4s
    2d14: 4e20f5ad     	fmax	v13.4s, v13.4s, v0.4s
    2d18: 4e20f5ce     	fmax	v14.4s, v14.4s, v0.4s
    2d1c: 4e20f5ef     	fmax	v15.4s, v15.4s, v0.4s
    2d20: 4e20f610     	fmax	v16.4s, v16.4s, v0.4s
    2d24: 4e20f631     	fmax	v17.4s, v17.4s, v0.4s
    2d28: 4e20f652     	fmax	v18.4s, v18.4s, v0.4s
    2d2c: 4e20f673     	fmax	v19.4s, v19.4s, v0.4s
    2d30: 4e20f694     	fmax	v20.4s, v20.4s, v0.4s
    2d34: 4e20f6b5     	fmax	v21.4s, v21.4s, v0.4s
    2d38: 4e20f6d6     	fmax	v22.4s, v22.4s, v0.4s
    2d3c: 4e20f6f7     	fmax	v23.4s, v23.4s, v0.4s
    2d40: 4e20f718     	fmax	v24.4s, v24.4s, v0.4s
    2d44: 4e20f739     	fmax	v25.4s, v25.4s, v0.4s
    2d48: 4e20f75a     	fmax	v26.4s, v26.4s, v0.4s
    2d4c: 4e20f77b     	fmax	v27.4s, v27.4s, v0.4s
    2d50: 4e20f79c     	fmax	v28.4s, v28.4s, v0.4s
    2d54: 4e20f7bd     	fmax	v29.4s, v29.4s, v0.4s
    2d58: 4e20f7de     	fmax	v30.4s, v30.4s, v0.4s
    2d5c: 4e20f7ff     	fmax	v31.4s, v31.4s, v0.4s

0000000000002d60 <label_188>:
    2d60: f100417f     	cmp	x11, #0x10
    2d64: 54000eea     	b.ge	0x2f40 <label_197>
    2d68: 3618084b     	tbz	w11, #0x3, 0x2e70 <label_192>
    2d6c: 4c9f7928     	st1	{ v8.4s }, [x9], #16
    2d70: 4c9f7929     	st1	{ v9.4s }, [x9], #16
    2d74: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
    2d78: 4c9f7b4d     	st1	{ v13.4s }, [x26], #16
    2d7c: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
    2d80: 4c9f7b31     	st1	{ v17.4s }, [x25], #16
    2d84: 4c9f7b14     	st1	{ v20.4s }, [x24], #16
    2d88: 4c9f7b15     	st1	{ v21.4s }, [x24], #16
    2d8c: 4c9f7af8     	st1	{ v24.4s }, [x23], #16
    2d90: 4c9f7af9     	st1	{ v25.4s }, [x23], #16
    2d94: 4c9f7adc     	st1	{ v28.4s }, [x22], #16
    2d98: 4c9f7add     	st1	{ v29.4s }, [x22], #16
    2d9c: 361003cb     	tbz	w11, #0x2, 0x2e14 <label_190>
    2da0: 4c9f792a     	st1	{ v10.4s }, [x9], #16
    2da4: 4c9f7b4e     	st1	{ v14.4s }, [x26], #16
    2da8: 4c9f7b32     	st1	{ v18.4s }, [x25], #16
    2dac: 4c9f7b16     	st1	{ v22.4s }, [x24], #16
    2db0: 4c9f7afa     	st1	{ v26.4s }, [x23], #16
    2db4: 4c9f7ade     	st1	{ v30.4s }, [x22], #16
    2db8: 360801eb     	tbz	w11, #0x1, 0x2df4 <label_189>
    2dbc: fc00852b     	str	d11, [x9], #0x8
    2dc0: fc00874f     	str	d15, [x26], #0x8
    2dc4: fc008733     	str	d19, [x25], #0x8
    2dc8: fc008717     	str	d23, [x24], #0x8
    2dcc: fc0086fb     	str	d27, [x23], #0x8
    2dd0: fc0086df     	str	d31, [x22], #0x8
    2dd4: 36000b4b     	tbz	w11, #0x0, 0x2f3c <label_196>
    2dd8: 4d00812b     	st1	{ v11.s }[2], [x9]
    2ddc: 4d00834f     	st1	{ v15.s }[2], [x26]
    2de0: 4d008333     	st1	{ v19.s }[2], [x25]
    2de4: 4d008317     	st1	{ v23.s }[2], [x24]
    2de8: 4d0082fb     	st1	{ v27.s }[2], [x23]
    2dec: 4d0082df     	st1	{ v31.s }[2], [x22]
    2df0: 14000053     	b	0x2f3c <label_196>

0000000000002df4 <label_189>:
    2df4: 36000a4b     	tbz	w11, #0x0, 0x2f3c <label_196>
    2df8: bd00012b     	str	s11, [x9]
    2dfc: bd00034f     	str	s15, [x26]
    2e00: bd000333     	str	s19, [x25]
    2e04: bd000317     	str	s23, [x24]
    2e08: bd0002fb     	str	s27, [x23]
    2e0c: bd0002df     	str	s31, [x22]
    2e10: 1400004b     	b	0x2f3c <label_196>

0000000000002e14 <label_190>:
    2e14: 360801eb     	tbz	w11, #0x1, 0x2e50 <label_191>
    2e18: fc00852a     	str	d10, [x9], #0x8
    2e1c: fc00874e     	str	d14, [x26], #0x8
    2e20: fc008732     	str	d18, [x25], #0x8
    2e24: fc008716     	str	d22, [x24], #0x8
    2e28: fc0086fa     	str	d26, [x23], #0x8
    2e2c: fc0086de     	str	d30, [x22], #0x8
    2e30: 3600086b     	tbz	w11, #0x0, 0x2f3c <label_196>
    2e34: 4d00812a     	st1	{ v10.s }[2], [x9]
    2e38: 4d00834e     	st1	{ v14.s }[2], [x26]
    2e3c: 4d008332     	st1	{ v18.s }[2], [x25]
    2e40: 4d008316     	st1	{ v22.s }[2], [x24]
    2e44: 4d0082fa     	st1	{ v26.s }[2], [x23]
    2e48: 4d0082de     	st1	{ v30.s }[2], [x22]
    2e4c: 1400003c     	b	0x2f3c <label_196>

0000000000002e50 <label_191>:
    2e50: 3600076b     	tbz	w11, #0x0, 0x2f3c <label_196>
    2e54: bd00012a     	str	s10, [x9]
    2e58: bd00034e     	str	s14, [x26]
    2e5c: bd000332     	str	s18, [x25]
    2e60: bd000316     	str	s22, [x24]
    2e64: bd0002fa     	str	s26, [x23]
    2e68: bd0002de     	str	s30, [x22]
    2e6c: 14000034     	b	0x2f3c <label_196>

0000000000002e70 <label_192>:
    2e70: 361003cb     	tbz	w11, #0x2, 0x2ee8 <label_194>
    2e74: 4c9f7928     	st1	{ v8.4s }, [x9], #16
    2e78: 4c9f7b4c     	st1	{ v12.4s }, [x26], #16
    2e7c: 4c9f7b30     	st1	{ v16.4s }, [x25], #16
    2e80: 4c9f7b14     	st1	{ v20.4s }, [x24], #16
    2e84: 4c9f7af8     	st1	{ v24.4s }, [x23], #16
    2e88: 4c9f7adc     	st1	{ v28.4s }, [x22], #16
    2e8c: 360801eb     	tbz	w11, #0x1, 0x2ec8 <label_193>
    2e90: fc008529     	str	d9, [x9], #0x8
    2e94: fc00874d     	str	d13, [x26], #0x8
    2e98: fc008731     	str	d17, [x25], #0x8
    2e9c: fc008715     	str	d21, [x24], #0x8
    2ea0: fc0086f9     	str	d25, [x23], #0x8
    2ea4: fc0086dd     	str	d29, [x22], #0x8
    2ea8: 360004ab     	tbz	w11, #0x0, 0x2f3c <label_196>
    2eac: 4d008129     	st1	{ v9.s }[2], [x9]
    2eb0: 4d00834d     	st1	{ v13.s }[2], [x26]
    2eb4: 4d008331     	st1	{ v17.s }[2], [x25]
    2eb8: 4d008315     	st1	{ v21.s }[2], [x24]
    2ebc: 4d0082f9     	st1	{ v25.s }[2], [x23]
    2ec0: 4d0082dd     	st1	{ v29.s }[2], [x22]
    2ec4: 1400001e     	b	0x2f3c <label_196>

0000000000002ec8 <label_193>:
    2ec8: 360003ab     	tbz	w11, #0x0, 0x2f3c <label_196>
    2ecc: bd000129     	str	s9, [x9]
    2ed0: bd00034d     	str	s13, [x26]
    2ed4: bd000331     	str	s17, [x25]
    2ed8: bd000315     	str	s21, [x24]
    2edc: bd0002f9     	str	s25, [x23]
    2ee0: bd0002dd     	str	s29, [x22]
    2ee4: 14000016     	b	0x2f3c <label_196>

0000000000002ee8 <label_194>:
    2ee8: 360801eb     	tbz	w11, #0x1, 0x2f24 <label_195>
    2eec: fc008528     	str	d8, [x9], #0x8
    2ef0: fc00874c     	str	d12, [x26], #0x8
    2ef4: fc008730     	str	d16, [x25], #0x8
    2ef8: fc008714     	str	d20, [x24], #0x8
    2efc: fc0086f8     	str	d24, [x23], #0x8
    2f00: fc0086dc     	str	d28, [x22], #0x8
    2f04: 360001cb     	tbz	w11, #0x0, 0x2f3c <label_196>
    2f08: 4d008128     	st1	{ v8.s }[2], [x9]
    2f0c: 4d00834c     	st1	{ v12.s }[2], [x26]
    2f10: 4d008330     	st1	{ v16.s }[2], [x25]
    2f14: 4d008314     	st1	{ v20.s }[2], [x24]
    2f18: 4d0082f8     	st1	{ v24.s }[2], [x23]
    2f1c: 4d0082dc     	st1	{ v28.s }[2], [x22]
    2f20: 14000007     	b	0x2f3c <label_196>

0000000000002f24 <label_195>:
    2f24: bd000128     	str	s8, [x9]
    2f28: bd00034c     	str	s12, [x26]
    2f2c: bd000330     	str	s16, [x25]
    2f30: bd000314     	str	s20, [x24]
    2f34: bd0002f8     	str	s24, [x23]
    2f38: bd0002dc     	str	s28, [x22]

0000000000002f3c <label_196>:
    2f3c: 1400001a     	b	0x2fa4 <label_198>

0000000000002f40 <label_197>:
    2f40: 3d800128     	str	q8, [x9]
    2f44: 3d800529     	str	q9, [x9, #0x10]
    2f48: 3d80092a     	str	q10, [x9, #0x20]
    2f4c: 3d800d2b     	str	q11, [x9, #0x30]
    2f50: 91010129     	add	x9, x9, #0x40
    2f54: 3d80034c     	str	q12, [x26]
    2f58: 3d80074d     	str	q13, [x26, #0x10]
    2f5c: 3d800b4e     	str	q14, [x26, #0x20]
    2f60: 3d800f4f     	str	q15, [x26, #0x30]
    2f64: 3d800330     	str	q16, [x25]
    2f68: 3d800731     	str	q17, [x25, #0x10]
    2f6c: 3d800b32     	str	q18, [x25, #0x20]
    2f70: 3d800f33     	str	q19, [x25, #0x30]
    2f74: 3d800314     	str	q20, [x24]
    2f78: 3d800715     	str	q21, [x24, #0x10]
    2f7c: 3d800b16     	str	q22, [x24, #0x20]
    2f80: 3d800f17     	str	q23, [x24, #0x30]
    2f84: 3d8002f8     	str	q24, [x23]
    2f88: 3d8006f9     	str	q25, [x23, #0x10]
    2f8c: 3d800afa     	str	q26, [x23, #0x20]
    2f90: 3d800efb     	str	q27, [x23, #0x30]
    2f94: 3d8002dc     	str	q28, [x22]
    2f98: 3d8006dd     	str	q29, [x22, #0x10]
    2f9c: 3d800ade     	str	q30, [x22, #0x20]
    2fa0: 3d800edf     	str	q31, [x22, #0x30]

0000000000002fa4 <label_198>:
    2fa4: f100416b     	subs	x11, x11, #0x10
    2fa8: 54ffa0ac     	b.gt	0x23bc <label_167>
    2fac: f1001821     	subs	x1, x1, #0x6
    2fb0: 54000120     	b.eq	0x2fd4 <label_200>
    2fb4: f9401c55     	ldr	x21, [x2, #0x38]
    2fb8: 36180083     	tbz	w3, #0x3, 0x2fc8 <label_199>
    2fbc: 91001ab5     	add	x21, x21, #0x6
    2fc0: f9001c55     	str	x21, [x2, #0x38]
    2fc4: 17fff418     	b	0x24 <label_1>

0000000000002fc8 <label_199>:
    2fc8: d2800314     	mov	x20, #0x18              // =24
    2fcc: 9b150280     	madd	x0, x20, x21, x0
    2fd0: 17fff415     	b	0x24 <label_1>

0000000000002fd4 <label_200>:
    2fd4: a9415ff6     	ldp	x22, x23, [sp, #0x10]
    2fd8: a94267f8     	ldp	x24, x25, [sp, #0x20]
    2fdc: a9436ffa     	ldp	x26, x27, [sp, #0x30]
    2fe0: f94023fc     	ldr	x28, [sp, #0x40]
    2fe4: 6d44a7e8     	ldp	d8, d9, [sp, #0x48]
    2fe8: 6d45afea     	ldp	d10, d11, [sp, #0x58]
    2fec: 6d46b7ec     	ldp	d12, d13, [sp, #0x68]
    2ff0: 6d47bfee     	ldp	d14, d15, [sp, #0x78]
    2ff4: a8c957f4     	ldp	x20, x21, [sp], #0x90
    2ff8: d65f03c0     	ret
