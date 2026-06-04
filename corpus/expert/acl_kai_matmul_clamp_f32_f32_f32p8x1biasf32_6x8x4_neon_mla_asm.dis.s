
/tmp/acl.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <kai_matmul_clamp_f32_f32_f32p8x1biasf32_6x8x4_neon_mla_impl>:
       0: a9b757f4     	stp	x20, x21, [sp, #-0x90]!
       4: a9015ff6     	stp	x22, x23, [sp, #0x10]
       8: a90267f8     	stp	x24, x25, [sp, #0x20]
       c: a9036ffa     	stp	x26, x27, [sp, #0x30]
      10: f90023fc     	str	x28, [sp, #0x40]
      14: 6d04afea     	stp	d10, d11, [sp, #0x48]
      18: 6d05b7ec     	stp	d12, d13, [sp, #0x58]
      1c: 6d06bfee     	stp	d14, d15, [sp, #0x68]
      20: 6d07a7e8     	stp	d8, d9, [sp, #0x78]

0000000000000024 <label_1>:
      24: f100183f     	cmp	x1, #0x6
      28: 5400a50a     	b.ge	0x14c8 <label_126>
      2c: f100103f     	cmp	x1, #0x4
      30: 540075ac     	b.gt	0xee4 <label_101>
      34: 54004d80     	b.eq	0x9e4 <label_76>
      38: f100083f     	cmp	x1, #0x2
      3c: 54002c6c     	b.gt	0x5c8 <label_51>
      40: 54001280     	b.eq	0x290 <label_26>
      44: f9400c4b     	ldr	x11, [x2, #0x18]
      48: f940104a     	ldr	x10, [x2, #0x20]
      4c: f9402049     	ldr	x9, [x2, #0x40]

0000000000000050 <label_2>:
      50: b40000aa     	cbz	x10, 0x64 <label_3>
      54: 3dc00154     	ldr	q20, [x10]
      58: 3dc00555     	ldr	q21, [x10, #0x10]
      5c: 9100814a     	add	x10, x10, #0x20
      60: 1400001f     	b	0xdc <label_10>

0000000000000064 <label_3>:
      64: 36000383     	tbz	w3, #0x0, 0xd4 <label_9>
      68: f100217f     	cmp	x11, #0x8
      6c: 540002ea     	b.ge	0xc8 <label_8>
      70: 3610018b     	tbz	w11, #0x2, 0xa0 <label_5>
      74: 4cdf7934     	ld1	{ v20.4s }, [x9], #16
      78: 360800cb     	tbz	w11, #0x1, 0x90 <label_4>
      7c: fc408535     	ldr	d21, [x9], #0x8
      80: d2800314     	mov	x20, #0x18              // =24
      84: 360001eb     	tbz	w11, #0x0, 0xc0 <label_7>
      88: 4d408135     	ld1	{ v21.s }[2], [x9]
      8c: 1400000d     	b	0xc0 <label_7>

0000000000000090 <label_4>:
      90: d2800214     	mov	x20, #0x10              // =16
      94: 3600016b     	tbz	w11, #0x0, 0xc0 <label_7>
      98: bd400135     	ldr	s21, [x9]
      9c: 14000009     	b	0xc0 <label_7>

00000000000000a0 <label_5>:
      a0: 360800cb     	tbz	w11, #0x1, 0xb8 <label_6>
      a4: fc408534     	ldr	d20, [x9], #0x8
      a8: d2800114     	mov	x20, #0x8               // =8
      ac: 360000ab     	tbz	w11, #0x0, 0xc0 <label_7>
      b0: 4d408134     	ld1	{ v20.s }[2], [x9]
      b4: 14000003     	b	0xc0 <label_7>

00000000000000b8 <label_6>:
      b8: bd400134     	ldr	s20, [x9]
      bc: d2800014     	mov	x20, #0x0               // =0

00000000000000c0 <label_7>:
      c0: cb140129     	sub	x9, x9, x20
      c4: 14000006     	b	0xdc <label_10>

00000000000000c8 <label_8>:
      c8: 3dc00134     	ldr	q20, [x9]
      cc: 3dc00535     	ldr	q21, [x9, #0x10]
      d0: 14000003     	b	0xdc <label_10>

00000000000000d4 <label_9>:
      d4: 4f00e414     	movi	v20.16b, #0x0
      d8: 4f00e415     	movi	v21.16b, #0x0

00000000000000dc <label_10>:
      dc: d280001c     	mov	x28, #0x0               // =0

00000000000000e0 <label_11>:
      e0: f9400854     	ldr	x20, [x2, #0x10]
      e4: f9401c55     	ldr	x21, [x2, #0x38]
      e8: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
      ec: 36180103     	tbz	w3, #0x3, 0x10c <label_12>
      f0: f87c7814     	ldr	x20, [x0, x28, lsl #3]
      f4: 8b150e94     	add	x20, x20, x21, lsl #3
      f8: f940029a     	ldr	x26, [x20]
      fc: b50000bc     	cbnz	x28, 0x110 <label_13>
     100: f9401854     	ldr	x20, [x2, #0x30]
     104: 8b140b5a     	add	x26, x26, x20, lsl #2
     108: 14000002     	b	0x110 <label_13>

000000000000010c <label_12>:
     10c: aa0003fa     	mov	x26, x0

0000000000000110 <label_13>:
     110: f100137f     	cmp	x27, #0x4
     114: 540005eb     	b.lt	0x1d0 <label_16>
     118: 3dc00340     	ldr	q0, [x26]
     11c: 3dc00146     	ldr	q6, [x10]
     120: f100237f     	cmp	x27, #0x8
     124: 3dc00547     	ldr	q7, [x10, #0x10]
     128: 3dc00948     	ldr	q8, [x10, #0x20]
     12c: 3dc00d49     	ldr	q9, [x10, #0x30]
     130: 3dc0114a     	ldr	q10, [x10, #0x40]
     134: 3dc0154b     	ldr	q11, [x10, #0x50]
     138: 3dc0194c     	ldr	q12, [x10, #0x60]
     13c: 3dc01d4d     	ldr	q13, [x10, #0x70]
     140: 5400030b     	b.lt	0x1a0 <label_15>

0000000000000144 <label_14>:
     144: 4f8010d4     	fmla	v20.4s, v6.4s, v0.s[0]
     148: 4f8010f5     	fmla	v21.4s, v7.4s, v0.s[0]
     14c: d100137b     	sub	x27, x27, #0x4
     150: 9100435a     	add	x26, x26, #0x10
     154: f100237f     	cmp	x27, #0x8
     158: 9102014a     	add	x10, x10, #0x80
     15c: f9804340     	prfm	pldl1keep, [x26, #0x80]
     160: 3dc00146     	ldr	q6, [x10]
     164: 3dc00547     	ldr	q7, [x10, #0x10]
     168: 4fa01114     	fmla	v20.4s, v8.4s, v0.s[1]
     16c: 3dc00948     	ldr	q8, [x10, #0x20]
     170: 4fa01135     	fmla	v21.4s, v9.4s, v0.s[1]
     174: 3dc00d49     	ldr	q9, [x10, #0x30]
     178: 4f801954     	fmla	v20.4s, v10.4s, v0.s[2]
     17c: 3dc0114a     	ldr	q10, [x10, #0x40]
     180: 4f801975     	fmla	v21.4s, v11.4s, v0.s[2]
     184: 3dc0154b     	ldr	q11, [x10, #0x50]
     188: 4fa01994     	fmla	v20.4s, v12.4s, v0.s[3]
     18c: 3dc0194c     	ldr	q12, [x10, #0x60]
     190: 4fa019b5     	fmla	v21.4s, v13.4s, v0.s[3]
     194: 3dc00340     	ldr	q0, [x26]
     198: 3dc01d4d     	ldr	q13, [x10, #0x70]
     19c: 54fffd4a     	b.ge	0x144 <label_14>

00000000000001a0 <label_15>:
     1a0: 4f8010d4     	fmla	v20.4s, v6.4s, v0.s[0]
     1a4: 4f8010f5     	fmla	v21.4s, v7.4s, v0.s[0]
     1a8: 9100435a     	add	x26, x26, #0x10
     1ac: d100137b     	sub	x27, x27, #0x4
     1b0: 9102014a     	add	x10, x10, #0x80
     1b4: f9804340     	prfm	pldl1keep, [x26, #0x80]
     1b8: 4fa01114     	fmla	v20.4s, v8.4s, v0.s[1]
     1bc: 4fa01135     	fmla	v21.4s, v9.4s, v0.s[1]
     1c0: 4f801954     	fmla	v20.4s, v10.4s, v0.s[2]
     1c4: 4f801975     	fmla	v21.4s, v11.4s, v0.s[2]
     1c8: 4fa01994     	fmla	v20.4s, v12.4s, v0.s[3]
     1cc: 4fa019b5     	fmla	v21.4s, v13.4s, v0.s[3]

00000000000001d0 <label_16>:
     1d0: b400013b     	cbz	x27, 0x1f4 <label_18>

00000000000001d4 <label_17>:
     1d4: bc404740     	ldr	s0, [x26], #0x4
     1d8: 3dc0014e     	ldr	q14, [x10]
     1dc: d100077b     	sub	x27, x27, #0x1
     1e0: 3dc0054f     	ldr	q15, [x10, #0x10]
     1e4: 9100814a     	add	x10, x10, #0x20
     1e8: 4f8011d4     	fmla	v20.4s, v14.4s, v0.s[0]
     1ec: 4f8011f5     	fmla	v21.4s, v15.4s, v0.s[0]
     1f0: b5ffff3b     	cbnz	x27, 0x1d4 <label_17>

00000000000001f4 <label_18>:
     1f4: b9400854     	ldr	w20, [x2, #0x8]
     1f8: 9100079c     	add	x28, x28, #0x1
     1fc: eb14039f     	cmp	x28, x20
     200: 54fff701     	b.ne	0xe0 <label_11>
     204: f9800130     	prfm	pstl1keep, [x9]
     208: 36080123     	tbz	w3, #0x1, 0x22c <label_19>
     20c: 91000055     	add	x21, x2, #0x0
     210: 91001054     	add	x20, x2, #0x4
     214: 4d40cab1     	ld1r	{ v17.4s }, [x21]
     218: 4d40ca90     	ld1r	{ v16.4s }, [x20]
     21c: 4eb1f694     	fmin	v20.4s, v20.4s, v17.4s
     220: 4eb1f6b5     	fmin	v21.4s, v21.4s, v17.4s
     224: 4e30f694     	fmax	v20.4s, v20.4s, v16.4s
     228: 4e30f6b5     	fmax	v21.4s, v21.4s, v16.4s

000000000000022c <label_19>:
     22c: f100217f     	cmp	x11, #0x8
     230: 5400024a     	b.ge	0x278 <label_24>
     234: 3610014b     	tbz	w11, #0x2, 0x25c <label_21>
     238: 4c9f7934     	st1	{ v20.4s }, [x9], #16
     23c: 360800ab     	tbz	w11, #0x1, 0x250 <label_20>
     240: fc008535     	str	d21, [x9], #0x8
     244: 3600018b     	tbz	w11, #0x0, 0x274 <label_23>
     248: 4d008135     	st1	{ v21.s }[2], [x9]
     24c: 1400000a     	b	0x274 <label_23>

0000000000000250 <label_20>:
     250: 3600012b     	tbz	w11, #0x0, 0x274 <label_23>
     254: bd000135     	str	s21, [x9]
     258: 14000007     	b	0x274 <label_23>

000000000000025c <label_21>:
     25c: 360800ab     	tbz	w11, #0x1, 0x270 <label_22>
     260: fc008534     	str	d20, [x9], #0x8
     264: 3600008b     	tbz	w11, #0x0, 0x274 <label_23>
     268: 4d008134     	st1	{ v20.s }[2], [x9]
     26c: 14000002     	b	0x274 <label_23>

0000000000000270 <label_22>:
     270: bd000134     	str	s20, [x9]

0000000000000274 <label_23>:
     274: 14000004     	b	0x284 <label_25>

0000000000000278 <label_24>:
     278: 3d800134     	str	q20, [x9]
     27c: 3d800535     	str	q21, [x9, #0x10]
     280: 91008129     	add	x9, x9, #0x20

0000000000000284 <label_25>:
     284: f100216b     	subs	x11, x11, #0x8
     288: 54ffee4c     	b.gt	0x50 <label_2>
     28c: 1400064e     	b	0x1bc4 <label_152>

0000000000000290 <label_26>:
     290: f9400c4b     	ldr	x11, [x2, #0x18]
     294: f940104a     	ldr	x10, [x2, #0x20]
     298: f9402049     	ldr	x9, [x2, #0x40]

000000000000029c <label_27>:
     29c: b40000ea     	cbz	x10, 0x2b8 <label_28>
     2a0: 3dc00154     	ldr	q20, [x10]
     2a4: 3dc00555     	ldr	q21, [x10, #0x10]
     2a8: 9100814a     	add	x10, x10, #0x20
     2ac: 4eb41e96     	mov	v22.16b, v20.16b
     2b0: 4eb51eb7     	mov	v23.16b, v21.16b
     2b4: 1400002c     	b	0x364 <label_35>

00000000000002b8 <label_28>:
     2b8: 360004e3     	tbz	w3, #0x0, 0x354 <label_34>
     2bc: f9401454     	ldr	x20, [x2, #0x28]
     2c0: f100217f     	cmp	x11, #0x8
     2c4: 8b14093a     	add	x26, x9, x20, lsl #2
     2c8: 540003ca     	b.ge	0x340 <label_33>
     2cc: 3610020b     	tbz	w11, #0x2, 0x30c <label_30>
     2d0: 4cdf7934     	ld1	{ v20.4s }, [x9], #16
     2d4: 4cdf7b56     	ld1	{ v22.4s }, [x26], #16
     2d8: 3608010b     	tbz	w11, #0x1, 0x2f8 <label_29>
     2dc: fc408535     	ldr	d21, [x9], #0x8
     2e0: fc408757     	ldr	d23, [x26], #0x8
     2e4: d2800314     	mov	x20, #0x18              // =24
     2e8: 3600028b     	tbz	w11, #0x0, 0x338 <label_32>
     2ec: 4d408135     	ld1	{ v21.s }[2], [x9]
     2f0: 4d408357     	ld1	{ v23.s }[2], [x26]
     2f4: 14000011     	b	0x338 <label_32>

00000000000002f8 <label_29>:
     2f8: d2800214     	mov	x20, #0x10              // =16
     2fc: 360001eb     	tbz	w11, #0x0, 0x338 <label_32>
     300: bd400135     	ldr	s21, [x9]
     304: bd400357     	ldr	s23, [x26]
     308: 1400000c     	b	0x338 <label_32>

000000000000030c <label_30>:
     30c: 3608010b     	tbz	w11, #0x1, 0x32c <label_31>
     310: fc408534     	ldr	d20, [x9], #0x8
     314: fc408756     	ldr	d22, [x26], #0x8
     318: d2800114     	mov	x20, #0x8               // =8
     31c: 360000eb     	tbz	w11, #0x0, 0x338 <label_32>
     320: 4d408134     	ld1	{ v20.s }[2], [x9]
     324: 4d408356     	ld1	{ v22.s }[2], [x26]
     328: 14000004     	b	0x338 <label_32>

000000000000032c <label_31>:
     32c: bd400134     	ldr	s20, [x9]
     330: bd400356     	ldr	s22, [x26]
     334: d2800014     	mov	x20, #0x0               // =0

0000000000000338 <label_32>:
     338: cb140129     	sub	x9, x9, x20
     33c: 1400000a     	b	0x364 <label_35>

0000000000000340 <label_33>:
     340: 3dc00134     	ldr	q20, [x9]
     344: 3dc00535     	ldr	q21, [x9, #0x10]
     348: 3dc00356     	ldr	q22, [x26]
     34c: 3dc00757     	ldr	q23, [x26, #0x10]
     350: 14000005     	b	0x364 <label_35>

0000000000000354 <label_34>:
     354: 4f00e414     	movi	v20.16b, #0x0
     358: 4f00e415     	movi	v21.16b, #0x0
     35c: 4f00e416     	movi	v22.16b, #0x0
     360: 4f00e417     	movi	v23.16b, #0x0

0000000000000364 <label_35>:
     364: d280001c     	mov	x28, #0x0               // =0

0000000000000368 <label_36>:
     368: f9400854     	ldr	x20, [x2, #0x10]
     36c: f9401c55     	ldr	x21, [x2, #0x38]
     370: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
     374: 36180143     	tbz	w3, #0x3, 0x39c <label_37>
     378: f87c7814     	ldr	x20, [x0, x28, lsl #3]
     37c: 8b150e94     	add	x20, x20, x21, lsl #3
     380: f940029a     	ldr	x26, [x20]
     384: f9400699     	ldr	x25, [x20, #0x8]
     388: b50000fc     	cbnz	x28, 0x3a4 <label_38>
     38c: f9401854     	ldr	x20, [x2, #0x30]
     390: 8b140b5a     	add	x26, x26, x20, lsl #2
     394: 8b140b39     	add	x25, x25, x20, lsl #2
     398: 14000003     	b	0x3a4 <label_38>

000000000000039c <label_37>:
     39c: aa0003fa     	mov	x26, x0
     3a0: 8b150b59     	add	x25, x26, x21, lsl #2

00000000000003a4 <label_38>:
     3a4: f100137f     	cmp	x27, #0x4
     3a8: 540008ab     	b.lt	0x4bc <label_41>
     3ac: 3dc00340     	ldr	q0, [x26]
     3b0: 3dc00321     	ldr	q1, [x25]
     3b4: f100237f     	cmp	x27, #0x8
     3b8: 3dc00146     	ldr	q6, [x10]
     3bc: 3dc00547     	ldr	q7, [x10, #0x10]
     3c0: 3dc00948     	ldr	q8, [x10, #0x20]
     3c4: 3dc00d49     	ldr	q9, [x10, #0x30]
     3c8: 3dc0114a     	ldr	q10, [x10, #0x40]
     3cc: 3dc0154b     	ldr	q11, [x10, #0x50]
     3d0: 3dc0194c     	ldr	q12, [x10, #0x60]
     3d4: 3dc01d4d     	ldr	q13, [x10, #0x70]
     3d8: 5400046b     	b.lt	0x464 <label_40>

00000000000003dc <label_39>:
     3dc: 4f8010d4     	fmla	v20.4s, v6.4s, v0.s[0]
     3e0: 4f8110d6     	fmla	v22.4s, v6.4s, v1.s[0]
     3e4: d100137b     	sub	x27, x27, #0x4
     3e8: 9100435a     	add	x26, x26, #0x10
     3ec: 4f8010f5     	fmla	v21.4s, v7.4s, v0.s[0]
     3f0: 4f8110f7     	fmla	v23.4s, v7.4s, v1.s[0]
     3f4: 91004339     	add	x25, x25, #0x10
     3f8: f100237f     	cmp	x27, #0x8
     3fc: 9102014a     	add	x10, x10, #0x80
     400: f9804340     	prfm	pldl1keep, [x26, #0x80]
     404: f9804320     	prfm	pldl1keep, [x25, #0x80]
     408: 3dc00146     	ldr	q6, [x10]
     40c: 3dc00547     	ldr	q7, [x10, #0x10]
     410: 4fa01114     	fmla	v20.4s, v8.4s, v0.s[1]
     414: 4fa11116     	fmla	v22.4s, v8.4s, v1.s[1]
     418: 3dc00948     	ldr	q8, [x10, #0x20]
     41c: 4fa01135     	fmla	v21.4s, v9.4s, v0.s[1]
     420: 4fa11137     	fmla	v23.4s, v9.4s, v1.s[1]
     424: 3dc00d49     	ldr	q9, [x10, #0x30]
     428: 4f801954     	fmla	v20.4s, v10.4s, v0.s[2]
     42c: 4f811956     	fmla	v22.4s, v10.4s, v1.s[2]
     430: 3dc0114a     	ldr	q10, [x10, #0x40]
     434: 4f801975     	fmla	v21.4s, v11.4s, v0.s[2]
     438: 4f811977     	fmla	v23.4s, v11.4s, v1.s[2]
     43c: 3dc0154b     	ldr	q11, [x10, #0x50]
     440: 4fa01994     	fmla	v20.4s, v12.4s, v0.s[3]
     444: 4fa11996     	fmla	v22.4s, v12.4s, v1.s[3]
     448: 3dc0194c     	ldr	q12, [x10, #0x60]
     44c: 4fa019b5     	fmla	v21.4s, v13.4s, v0.s[3]
     450: 3dc00340     	ldr	q0, [x26]
     454: 4fa119b7     	fmla	v23.4s, v13.4s, v1.s[3]
     458: 3dc00321     	ldr	q1, [x25]
     45c: 3dc01d4d     	ldr	q13, [x10, #0x70]
     460: 54fffbea     	b.ge	0x3dc <label_39>

0000000000000464 <label_40>:
     464: 4f8010d4     	fmla	v20.4s, v6.4s, v0.s[0]
     468: 4f8110d6     	fmla	v22.4s, v6.4s, v1.s[0]
     46c: 9100435a     	add	x26, x26, #0x10
     470: 91004339     	add	x25, x25, #0x10
     474: 4f8010f5     	fmla	v21.4s, v7.4s, v0.s[0]
     478: 4f8110f7     	fmla	v23.4s, v7.4s, v1.s[0]
     47c: d100137b     	sub	x27, x27, #0x4
     480: f9804340     	prfm	pldl1keep, [x26, #0x80]
     484: f9804320     	prfm	pldl1keep, [x25, #0x80]
     488: 9102014a     	add	x10, x10, #0x80
     48c: 4fa01114     	fmla	v20.4s, v8.4s, v0.s[1]
     490: 4fa11116     	fmla	v22.4s, v8.4s, v1.s[1]
     494: 4fa01135     	fmla	v21.4s, v9.4s, v0.s[1]
     498: 4fa11137     	fmla	v23.4s, v9.4s, v1.s[1]
     49c: 4f801954     	fmla	v20.4s, v10.4s, v0.s[2]
     4a0: 4f811956     	fmla	v22.4s, v10.4s, v1.s[2]
     4a4: 4f801975     	fmla	v21.4s, v11.4s, v0.s[2]
     4a8: 4f811977     	fmla	v23.4s, v11.4s, v1.s[2]
     4ac: 4fa01994     	fmla	v20.4s, v12.4s, v0.s[3]
     4b0: 4fa11996     	fmla	v22.4s, v12.4s, v1.s[3]
     4b4: 4fa019b5     	fmla	v21.4s, v13.4s, v0.s[3]
     4b8: 4fa119b7     	fmla	v23.4s, v13.4s, v1.s[3]

00000000000004bc <label_41>:
     4bc: b400019b     	cbz	x27, 0x4ec <label_43>

00000000000004c0 <label_42>:
     4c0: bc404740     	ldr	s0, [x26], #0x4
     4c4: bc404721     	ldr	s1, [x25], #0x4
     4c8: d100077b     	sub	x27, x27, #0x1
     4cc: 3dc0014e     	ldr	q14, [x10]
     4d0: 3dc0054f     	ldr	q15, [x10, #0x10]
     4d4: 9100814a     	add	x10, x10, #0x20
     4d8: 4f8011d4     	fmla	v20.4s, v14.4s, v0.s[0]
     4dc: 4f8111d6     	fmla	v22.4s, v14.4s, v1.s[0]
     4e0: 4f8011f5     	fmla	v21.4s, v15.4s, v0.s[0]
     4e4: 4f8111f7     	fmla	v23.4s, v15.4s, v1.s[0]
     4e8: b5fffedb     	cbnz	x27, 0x4c0 <label_42>

00000000000004ec <label_43>:
     4ec: b9400854     	ldr	w20, [x2, #0x8]
     4f0: 9100079c     	add	x28, x28, #0x1
     4f4: eb14039f     	cmp	x28, x20
     4f8: 54fff381     	b.ne	0x368 <label_36>
     4fc: f9401454     	ldr	x20, [x2, #0x28]
     500: f9800130     	prfm	pstl1keep, [x9]
     504: 8b14093a     	add	x26, x9, x20, lsl #2
     508: f9800350     	prfm	pstl1keep, [x26]
     50c: 360801a3     	tbz	w3, #0x1, 0x540 <label_44>
     510: 91000055     	add	x21, x2, #0x0
     514: 91001054     	add	x20, x2, #0x4
     518: 4d40cab1     	ld1r	{ v17.4s }, [x21]
     51c: 4d40ca90     	ld1r	{ v16.4s }, [x20]
     520: 4eb1f694     	fmin	v20.4s, v20.4s, v17.4s
     524: 4eb1f6b5     	fmin	v21.4s, v21.4s, v17.4s
     528: 4eb1f6d6     	fmin	v22.4s, v22.4s, v17.4s
     52c: 4eb1f6f7     	fmin	v23.4s, v23.4s, v17.4s
     530: 4e30f694     	fmax	v20.4s, v20.4s, v16.4s
     534: 4e30f6b5     	fmax	v21.4s, v21.4s, v16.4s
     538: 4e30f6d6     	fmax	v22.4s, v22.4s, v16.4s
     53c: 4e30f6f7     	fmax	v23.4s, v23.4s, v16.4s

0000000000000540 <label_44>:
     540: f100217f     	cmp	x11, #0x8
     544: 5400032a     	b.ge	0x5a8 <label_49>
     548: 361001cb     	tbz	w11, #0x2, 0x580 <label_46>
     54c: 4c9f7934     	st1	{ v20.4s }, [x9], #16
     550: 4c9f7b56     	st1	{ v22.4s }, [x26], #16
     554: 360800eb     	tbz	w11, #0x1, 0x570 <label_45>
     558: fc008535     	str	d21, [x9], #0x8
     55c: fc008757     	str	d23, [x26], #0x8
     560: 3600022b     	tbz	w11, #0x0, 0x5a4 <label_48>
     564: 4d008135     	st1	{ v21.s }[2], [x9]
     568: 4d008357     	st1	{ v23.s }[2], [x26]
     56c: 1400000e     	b	0x5a4 <label_48>

0000000000000570 <label_45>:
     570: 360001ab     	tbz	w11, #0x0, 0x5a4 <label_48>
     574: bd000135     	str	s21, [x9]
     578: bd000357     	str	s23, [x26]
     57c: 1400000a     	b	0x5a4 <label_48>

0000000000000580 <label_46>:
     580: 360800eb     	tbz	w11, #0x1, 0x59c <label_47>
     584: fc008534     	str	d20, [x9], #0x8
     588: fc008756     	str	d22, [x26], #0x8
     58c: 360000cb     	tbz	w11, #0x0, 0x5a4 <label_48>
     590: 4d008134     	st1	{ v20.s }[2], [x9]
     594: 4d008356     	st1	{ v22.s }[2], [x26]
     598: 14000003     	b	0x5a4 <label_48>

000000000000059c <label_47>:
     59c: bd000134     	str	s20, [x9]
     5a0: bd000356     	str	s22, [x26]

00000000000005a4 <label_48>:
     5a4: 14000006     	b	0x5bc <label_50>

00000000000005a8 <label_49>:
     5a8: 3d800134     	str	q20, [x9]
     5ac: 3d800535     	str	q21, [x9, #0x10]
     5b0: 91008129     	add	x9, x9, #0x20
     5b4: 3d800356     	str	q22, [x26]
     5b8: 3d800757     	str	q23, [x26, #0x10]

00000000000005bc <label_50>:
     5bc: f100216b     	subs	x11, x11, #0x8
     5c0: 54ffe6ec     	b.gt	0x29c <label_27>
     5c4: 14000580     	b	0x1bc4 <label_152>

00000000000005c8 <label_51>:
     5c8: f9400c4b     	ldr	x11, [x2, #0x18]
     5cc: f940104a     	ldr	x10, [x2, #0x20]
     5d0: f9402049     	ldr	x9, [x2, #0x40]

00000000000005d4 <label_52>:
     5d4: b400012a     	cbz	x10, 0x5f8 <label_53>
     5d8: 3dc00154     	ldr	q20, [x10]
     5dc: 3dc00555     	ldr	q21, [x10, #0x10]
     5e0: 9100814a     	add	x10, x10, #0x20
     5e4: 4eb41e96     	mov	v22.16b, v20.16b
     5e8: 4eb51eb7     	mov	v23.16b, v21.16b
     5ec: 4eb41e98     	mov	v24.16b, v20.16b
     5f0: 4eb51eb9     	mov	v25.16b, v21.16b
     5f4: 14000038     	b	0x6d4 <label_60>

00000000000005f8 <label_53>:
     5f8: 36000623     	tbz	w3, #0x0, 0x6bc <label_59>
     5fc: f9401454     	ldr	x20, [x2, #0x28]
     600: f100217f     	cmp	x11, #0x8
     604: 8b14093a     	add	x26, x9, x20, lsl #2
     608: 8b140b59     	add	x25, x26, x20, lsl #2
     60c: 540004aa     	b.ge	0x6a0 <label_58>
     610: 3610028b     	tbz	w11, #0x2, 0x660 <label_55>
     614: 4cdf7934     	ld1	{ v20.4s }, [x9], #16
     618: 4cdf7b56     	ld1	{ v22.4s }, [x26], #16
     61c: 4cdf7b38     	ld1	{ v24.4s }, [x25], #16
     620: 3608014b     	tbz	w11, #0x1, 0x648 <label_54>
     624: fc408535     	ldr	d21, [x9], #0x8
     628: fc408757     	ldr	d23, [x26], #0x8
     62c: d2800314     	mov	x20, #0x18              // =24
     630: fc408739     	ldr	d25, [x25], #0x8
     634: 3600032b     	tbz	w11, #0x0, 0x698 <label_57>
     638: 4d408135     	ld1	{ v21.s }[2], [x9]
     63c: 4d408357     	ld1	{ v23.s }[2], [x26]
     640: 4d408339     	ld1	{ v25.s }[2], [x25]
     644: 14000015     	b	0x698 <label_57>

0000000000000648 <label_54>:
     648: d2800214     	mov	x20, #0x10              // =16
     64c: 3600026b     	tbz	w11, #0x0, 0x698 <label_57>
     650: bd400135     	ldr	s21, [x9]
     654: bd400357     	ldr	s23, [x26]
     658: bd400339     	ldr	s25, [x25]
     65c: 1400000f     	b	0x698 <label_57>

0000000000000660 <label_55>:
     660: 3608014b     	tbz	w11, #0x1, 0x688 <label_56>
     664: fc408534     	ldr	d20, [x9], #0x8
     668: fc408756     	ldr	d22, [x26], #0x8
     66c: d2800114     	mov	x20, #0x8               // =8
     670: fc408738     	ldr	d24, [x25], #0x8
     674: 3600012b     	tbz	w11, #0x0, 0x698 <label_57>
     678: 4d408134     	ld1	{ v20.s }[2], [x9]
     67c: 4d408356     	ld1	{ v22.s }[2], [x26]
     680: 4d408338     	ld1	{ v24.s }[2], [x25]
     684: 14000005     	b	0x698 <label_57>

0000000000000688 <label_56>:
     688: bd400134     	ldr	s20, [x9]
     68c: bd400356     	ldr	s22, [x26]
     690: d2800014     	mov	x20, #0x0               // =0
     694: bd400338     	ldr	s24, [x25]

0000000000000698 <label_57>:
     698: cb140129     	sub	x9, x9, x20
     69c: 1400000e     	b	0x6d4 <label_60>

00000000000006a0 <label_58>:
     6a0: 3dc00134     	ldr	q20, [x9]
     6a4: 3dc00535     	ldr	q21, [x9, #0x10]
     6a8: 3dc00356     	ldr	q22, [x26]
     6ac: 3dc00757     	ldr	q23, [x26, #0x10]
     6b0: 3dc00338     	ldr	q24, [x25]
     6b4: 3dc00739     	ldr	q25, [x25, #0x10]
     6b8: 14000007     	b	0x6d4 <label_60>

00000000000006bc <label_59>:
     6bc: 4f00e414     	movi	v20.16b, #0x0
     6c0: 4f00e415     	movi	v21.16b, #0x0
     6c4: 4f00e416     	movi	v22.16b, #0x0
     6c8: 4f00e417     	movi	v23.16b, #0x0
     6cc: 4f00e418     	movi	v24.16b, #0x0
     6d0: 4f00e419     	movi	v25.16b, #0x0

00000000000006d4 <label_60>:
     6d4: d280001c     	mov	x28, #0x0               // =0

00000000000006d8 <label_61>:
     6d8: f9400854     	ldr	x20, [x2, #0x10]
     6dc: f9401c55     	ldr	x21, [x2, #0x38]
     6e0: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
     6e4: 36180183     	tbz	w3, #0x3, 0x714 <label_62>
     6e8: f87c7814     	ldr	x20, [x0, x28, lsl #3]
     6ec: 8b150e94     	add	x20, x20, x21, lsl #3
     6f0: f940029a     	ldr	x26, [x20]
     6f4: f9400699     	ldr	x25, [x20, #0x8]
     6f8: f9400a98     	ldr	x24, [x20, #0x10]
     6fc: b500013c     	cbnz	x28, 0x720 <label_63>
     700: f9401854     	ldr	x20, [x2, #0x30]
     704: 8b140b5a     	add	x26, x26, x20, lsl #2
     708: 8b140b39     	add	x25, x25, x20, lsl #2
     70c: 8b140b18     	add	x24, x24, x20, lsl #2
     710: 14000004     	b	0x720 <label_63>

0000000000000714 <label_62>:
     714: aa0003fa     	mov	x26, x0
     718: 8b150b59     	add	x25, x26, x21, lsl #2
     71c: 8b150b38     	add	x24, x25, x21, lsl #2

0000000000000720 <label_63>:
     720: f100137f     	cmp	x27, #0x4
     724: 54000b6b     	b.lt	0x890 <label_66>
     728: 3dc00340     	ldr	q0, [x26]
     72c: 3dc00321     	ldr	q1, [x25]
     730: f100237f     	cmp	x27, #0x8
     734: 3dc00302     	ldr	q2, [x24]
     738: 3dc00146     	ldr	q6, [x10]
     73c: 3dc00547     	ldr	q7, [x10, #0x10]
     740: 3dc00948     	ldr	q8, [x10, #0x20]
     744: 3dc00d49     	ldr	q9, [x10, #0x30]
     748: 3dc0114a     	ldr	q10, [x10, #0x40]
     74c: 3dc0154b     	ldr	q11, [x10, #0x50]
     750: 3dc0194c     	ldr	q12, [x10, #0x60]
     754: 3dc01d4d     	ldr	q13, [x10, #0x70]
     758: 540005cb     	b.lt	0x810 <label_65>

000000000000075c <label_64>:
     75c: 4f8010d4     	fmla	v20.4s, v6.4s, v0.s[0]
     760: 4f8110d6     	fmla	v22.4s, v6.4s, v1.s[0]
     764: d100137b     	sub	x27, x27, #0x4
     768: 9100435a     	add	x26, x26, #0x10
     76c: 4f8210d8     	fmla	v24.4s, v6.4s, v2.s[0]
     770: 4f8010f5     	fmla	v21.4s, v7.4s, v0.s[0]
     774: 91004339     	add	x25, x25, #0x10
     778: 91004318     	add	x24, x24, #0x10
     77c: 4f8110f7     	fmla	v23.4s, v7.4s, v1.s[0]
     780: 4f8210f9     	fmla	v25.4s, v7.4s, v2.s[0]
     784: f100237f     	cmp	x27, #0x8
     788: 9102014a     	add	x10, x10, #0x80
     78c: 3dc00146     	ldr	q6, [x10]
     790: 3dc00547     	ldr	q7, [x10, #0x10]
     794: 4fa01114     	fmla	v20.4s, v8.4s, v0.s[1]
     798: 4fa11116     	fmla	v22.4s, v8.4s, v1.s[1]
     79c: f9804340     	prfm	pldl1keep, [x26, #0x80]
     7a0: f9804320     	prfm	pldl1keep, [x25, #0x80]
     7a4: 4fa21118     	fmla	v24.4s, v8.4s, v2.s[1]
     7a8: 3dc00948     	ldr	q8, [x10, #0x20]
     7ac: 4fa01135     	fmla	v21.4s, v9.4s, v0.s[1]
     7b0: f9804300     	prfm	pldl1keep, [x24, #0x80]
     7b4: 4fa11137     	fmla	v23.4s, v9.4s, v1.s[1]
     7b8: 4fa21139     	fmla	v25.4s, v9.4s, v2.s[1]
     7bc: 3dc00d49     	ldr	q9, [x10, #0x30]
     7c0: 4f801954     	fmla	v20.4s, v10.4s, v0.s[2]
     7c4: 4f811956     	fmla	v22.4s, v10.4s, v1.s[2]
     7c8: 4f821958     	fmla	v24.4s, v10.4s, v2.s[2]
     7cc: 3dc0114a     	ldr	q10, [x10, #0x40]
     7d0: 4f801975     	fmla	v21.4s, v11.4s, v0.s[2]
     7d4: 4f811977     	fmla	v23.4s, v11.4s, v1.s[2]
     7d8: 4f821979     	fmla	v25.4s, v11.4s, v2.s[2]
     7dc: 3dc0154b     	ldr	q11, [x10, #0x50]
     7e0: 4fa01994     	fmla	v20.4s, v12.4s, v0.s[3]
     7e4: 4fa11996     	fmla	v22.4s, v12.4s, v1.s[3]
     7e8: 4fa21998     	fmla	v24.4s, v12.4s, v2.s[3]
     7ec: 3dc0194c     	ldr	q12, [x10, #0x60]
     7f0: 4fa019b5     	fmla	v21.4s, v13.4s, v0.s[3]
     7f4: 3dc00340     	ldr	q0, [x26]
     7f8: 4fa119b7     	fmla	v23.4s, v13.4s, v1.s[3]
     7fc: 3dc00321     	ldr	q1, [x25]
     800: 4fa219b9     	fmla	v25.4s, v13.4s, v2.s[3]
     804: 3dc00302     	ldr	q2, [x24]
     808: 3dc01d4d     	ldr	q13, [x10, #0x70]
     80c: 54fffa8a     	b.ge	0x75c <label_64>

0000000000000810 <label_65>:
     810: 4f8010d4     	fmla	v20.4s, v6.4s, v0.s[0]
     814: 4f8110d6     	fmla	v22.4s, v6.4s, v1.s[0]
     818: 9100435a     	add	x26, x26, #0x10
     81c: 91004339     	add	x25, x25, #0x10
     820: 4f8210d8     	fmla	v24.4s, v6.4s, v2.s[0]
     824: 4f8010f5     	fmla	v21.4s, v7.4s, v0.s[0]
     828: 91004318     	add	x24, x24, #0x10
     82c: f9804340     	prfm	pldl1keep, [x26, #0x80]
     830: 4f8110f7     	fmla	v23.4s, v7.4s, v1.s[0]
     834: 4f8210f9     	fmla	v25.4s, v7.4s, v2.s[0]
     838: d100137b     	sub	x27, x27, #0x4
     83c: f9804320     	prfm	pldl1keep, [x25, #0x80]
     840: 9102014a     	add	x10, x10, #0x80
     844: f9804300     	prfm	pldl1keep, [x24, #0x80]
     848: 4fa01114     	fmla	v20.4s, v8.4s, v0.s[1]
     84c: 4fa11116     	fmla	v22.4s, v8.4s, v1.s[1]
     850: 4fa21118     	fmla	v24.4s, v8.4s, v2.s[1]
     854: 4fa01135     	fmla	v21.4s, v9.4s, v0.s[1]
     858: 4fa11137     	fmla	v23.4s, v9.4s, v1.s[1]
     85c: 4fa21139     	fmla	v25.4s, v9.4s, v2.s[1]
     860: 4f801954     	fmla	v20.4s, v10.4s, v0.s[2]
     864: 4f811956     	fmla	v22.4s, v10.4s, v1.s[2]
     868: 4f821958     	fmla	v24.4s, v10.4s, v2.s[2]
     86c: 4f801975     	fmla	v21.4s, v11.4s, v0.s[2]
     870: 4f811977     	fmla	v23.4s, v11.4s, v1.s[2]
     874: 4f821979     	fmla	v25.4s, v11.4s, v2.s[2]
     878: 4fa01994     	fmla	v20.4s, v12.4s, v0.s[3]
     87c: 4fa11996     	fmla	v22.4s, v12.4s, v1.s[3]
     880: 4fa21998     	fmla	v24.4s, v12.4s, v2.s[3]
     884: 4fa019b5     	fmla	v21.4s, v13.4s, v0.s[3]
     888: 4fa119b7     	fmla	v23.4s, v13.4s, v1.s[3]
     88c: 4fa219b9     	fmla	v25.4s, v13.4s, v2.s[3]

0000000000000890 <label_66>:
     890: b40001fb     	cbz	x27, 0x8cc <label_68>

0000000000000894 <label_67>:
     894: bc404740     	ldr	s0, [x26], #0x4
     898: bc404721     	ldr	s1, [x25], #0x4
     89c: d100077b     	sub	x27, x27, #0x1
     8a0: bc404702     	ldr	s2, [x24], #0x4
     8a4: 3dc0014e     	ldr	q14, [x10]
     8a8: 3dc0054f     	ldr	q15, [x10, #0x10]
     8ac: 9100814a     	add	x10, x10, #0x20
     8b0: 4f8011d4     	fmla	v20.4s, v14.4s, v0.s[0]
     8b4: 4f8111d6     	fmla	v22.4s, v14.4s, v1.s[0]
     8b8: 4f8211d8     	fmla	v24.4s, v14.4s, v2.s[0]
     8bc: 4f8011f5     	fmla	v21.4s, v15.4s, v0.s[0]
     8c0: 4f8111f7     	fmla	v23.4s, v15.4s, v1.s[0]
     8c4: 4f8211f9     	fmla	v25.4s, v15.4s, v2.s[0]
     8c8: b5fffe7b     	cbnz	x27, 0x894 <label_67>

00000000000008cc <label_68>:
     8cc: b9400854     	ldr	w20, [x2, #0x8]
     8d0: 9100079c     	add	x28, x28, #0x1
     8d4: eb14039f     	cmp	x28, x20
     8d8: 54fff001     	b.ne	0x6d8 <label_61>
     8dc: f9401454     	ldr	x20, [x2, #0x28]
     8e0: f9800130     	prfm	pstl1keep, [x9]
     8e4: 8b14093a     	add	x26, x9, x20, lsl #2
     8e8: f9800350     	prfm	pstl1keep, [x26]
     8ec: 8b140b59     	add	x25, x26, x20, lsl #2
     8f0: f9800330     	prfm	pstl1keep, [x25]
     8f4: 36080223     	tbz	w3, #0x1, 0x938 <label_69>
     8f8: 91000055     	add	x21, x2, #0x0
     8fc: 91001054     	add	x20, x2, #0x4
     900: 4d40cab1     	ld1r	{ v17.4s }, [x21]
     904: 4d40ca90     	ld1r	{ v16.4s }, [x20]
     908: 4eb1f694     	fmin	v20.4s, v20.4s, v17.4s
     90c: 4eb1f6b5     	fmin	v21.4s, v21.4s, v17.4s
     910: 4eb1f6d6     	fmin	v22.4s, v22.4s, v17.4s
     914: 4eb1f6f7     	fmin	v23.4s, v23.4s, v17.4s
     918: 4eb1f718     	fmin	v24.4s, v24.4s, v17.4s
     91c: 4eb1f739     	fmin	v25.4s, v25.4s, v17.4s
     920: 4e30f694     	fmax	v20.4s, v20.4s, v16.4s
     924: 4e30f6b5     	fmax	v21.4s, v21.4s, v16.4s
     928: 4e30f6d6     	fmax	v22.4s, v22.4s, v16.4s
     92c: 4e30f6f7     	fmax	v23.4s, v23.4s, v16.4s
     930: 4e30f718     	fmax	v24.4s, v24.4s, v16.4s
     934: 4e30f739     	fmax	v25.4s, v25.4s, v16.4s

0000000000000938 <label_69>:
     938: f100217f     	cmp	x11, #0x8
     93c: 5400040a     	b.ge	0x9bc <label_74>
     940: 3610024b     	tbz	w11, #0x2, 0x988 <label_71>
     944: 4c9f7934     	st1	{ v20.4s }, [x9], #16
     948: 4c9f7b56     	st1	{ v22.4s }, [x26], #16
     94c: 4c9f7b38     	st1	{ v24.4s }, [x25], #16
     950: 3608012b     	tbz	w11, #0x1, 0x974 <label_70>
     954: fc008535     	str	d21, [x9], #0x8
     958: fc008757     	str	d23, [x26], #0x8
     95c: fc008739     	str	d25, [x25], #0x8
     960: 360002cb     	tbz	w11, #0x0, 0x9b8 <label_73>
     964: 4d008135     	st1	{ v21.s }[2], [x9]
     968: 4d008357     	st1	{ v23.s }[2], [x26]
     96c: 4d008339     	st1	{ v25.s }[2], [x25]
     970: 14000012     	b	0x9b8 <label_73>

0000000000000974 <label_70>:
     974: 3600022b     	tbz	w11, #0x0, 0x9b8 <label_73>
     978: bd000135     	str	s21, [x9]
     97c: bd000357     	str	s23, [x26]
     980: bd000339     	str	s25, [x25]
     984: 1400000d     	b	0x9b8 <label_73>

0000000000000988 <label_71>:
     988: 3608012b     	tbz	w11, #0x1, 0x9ac <label_72>
     98c: fc008534     	str	d20, [x9], #0x8
     990: fc008756     	str	d22, [x26], #0x8
     994: fc008738     	str	d24, [x25], #0x8
     998: 3600010b     	tbz	w11, #0x0, 0x9b8 <label_73>
     99c: 4d008134     	st1	{ v20.s }[2], [x9]
     9a0: 4d008356     	st1	{ v22.s }[2], [x26]
     9a4: 4d008338     	st1	{ v24.s }[2], [x25]
     9a8: 14000004     	b	0x9b8 <label_73>

00000000000009ac <label_72>:
     9ac: bd000134     	str	s20, [x9]
     9b0: bd000356     	str	s22, [x26]
     9b4: bd000338     	str	s24, [x25]

00000000000009b8 <label_73>:
     9b8: 14000008     	b	0x9d8 <label_75>

00000000000009bc <label_74>:
     9bc: 3d800134     	str	q20, [x9]
     9c0: 3d800535     	str	q21, [x9, #0x10]
     9c4: 91008129     	add	x9, x9, #0x20
     9c8: 3d800356     	str	q22, [x26]
     9cc: 3d800757     	str	q23, [x26, #0x10]
     9d0: 3d800338     	str	q24, [x25]
     9d4: 3d800739     	str	q25, [x25, #0x10]

00000000000009d8 <label_75>:
     9d8: f100216b     	subs	x11, x11, #0x8
     9dc: 54ffdfcc     	b.gt	0x5d4 <label_52>
     9e0: 14000479     	b	0x1bc4 <label_152>

00000000000009e4 <label_76>:
     9e4: f9400c4b     	ldr	x11, [x2, #0x18]
     9e8: f940104a     	ldr	x10, [x2, #0x20]
     9ec: f9402049     	ldr	x9, [x2, #0x40]

00000000000009f0 <label_77>:
     9f0: b400016a     	cbz	x10, 0xa1c <label_78>
     9f4: 3dc00154     	ldr	q20, [x10]
     9f8: 3dc00555     	ldr	q21, [x10, #0x10]
     9fc: 9100814a     	add	x10, x10, #0x20
     a00: 4eb41e96     	mov	v22.16b, v20.16b
     a04: 4eb51eb7     	mov	v23.16b, v21.16b
     a08: 4eb41e98     	mov	v24.16b, v20.16b
     a0c: 4eb51eb9     	mov	v25.16b, v21.16b
     a10: 4eb41e9a     	mov	v26.16b, v20.16b
     a14: 4eb51ebb     	mov	v27.16b, v21.16b
     a18: 14000044     	b	0xb28 <label_85>

0000000000000a1c <label_78>:
     a1c: 36000763     	tbz	w3, #0x0, 0xb08 <label_84>
     a20: f9401454     	ldr	x20, [x2, #0x28]
     a24: f100217f     	cmp	x11, #0x8
     a28: 8b14093a     	add	x26, x9, x20, lsl #2
     a2c: 8b140b59     	add	x25, x26, x20, lsl #2
     a30: 8b140b38     	add	x24, x25, x20, lsl #2
     a34: 5400058a     	b.ge	0xae4 <label_83>
     a38: 3610030b     	tbz	w11, #0x2, 0xa98 <label_80>
     a3c: 4cdf7934     	ld1	{ v20.4s }, [x9], #16
     a40: 4cdf7b56     	ld1	{ v22.4s }, [x26], #16
     a44: 4cdf7b38     	ld1	{ v24.4s }, [x25], #16
     a48: 4cdf7b1a     	ld1	{ v26.4s }, [x24], #16
     a4c: 3608018b     	tbz	w11, #0x1, 0xa7c <label_79>
     a50: fc408535     	ldr	d21, [x9], #0x8
     a54: fc408757     	ldr	d23, [x26], #0x8
     a58: d2800314     	mov	x20, #0x18              // =24
     a5c: fc408739     	ldr	d25, [x25], #0x8
     a60: fc40871b     	ldr	d27, [x24], #0x8
     a64: 360003cb     	tbz	w11, #0x0, 0xadc <label_82>
     a68: 4d408135     	ld1	{ v21.s }[2], [x9]
     a6c: 4d408357     	ld1	{ v23.s }[2], [x26]
     a70: 4d408339     	ld1	{ v25.s }[2], [x25]
     a74: 4d40831b     	ld1	{ v27.s }[2], [x24]
     a78: 14000019     	b	0xadc <label_82>

0000000000000a7c <label_79>:
     a7c: d2800214     	mov	x20, #0x10              // =16
     a80: 360002eb     	tbz	w11, #0x0, 0xadc <label_82>
     a84: bd400135     	ldr	s21, [x9]
     a88: bd400357     	ldr	s23, [x26]
     a8c: bd400339     	ldr	s25, [x25]
     a90: bd40031b     	ldr	s27, [x24]
     a94: 14000012     	b	0xadc <label_82>

0000000000000a98 <label_80>:
     a98: 3608018b     	tbz	w11, #0x1, 0xac8 <label_81>
     a9c: fc408534     	ldr	d20, [x9], #0x8
     aa0: fc408756     	ldr	d22, [x26], #0x8
     aa4: d2800114     	mov	x20, #0x8               // =8
     aa8: fc408738     	ldr	d24, [x25], #0x8
     aac: fc40871a     	ldr	d26, [x24], #0x8
     ab0: 3600016b     	tbz	w11, #0x0, 0xadc <label_82>
     ab4: 4d408134     	ld1	{ v20.s }[2], [x9]
     ab8: 4d408356     	ld1	{ v22.s }[2], [x26]
     abc: 4d408338     	ld1	{ v24.s }[2], [x25]
     ac0: 4d40831a     	ld1	{ v26.s }[2], [x24]
     ac4: 14000006     	b	0xadc <label_82>

0000000000000ac8 <label_81>:
     ac8: bd400134     	ldr	s20, [x9]
     acc: bd400356     	ldr	s22, [x26]
     ad0: d2800014     	mov	x20, #0x0               // =0
     ad4: bd400338     	ldr	s24, [x25]
     ad8: bd40031a     	ldr	s26, [x24]

0000000000000adc <label_82>:
     adc: cb140129     	sub	x9, x9, x20
     ae0: 14000012     	b	0xb28 <label_85>

0000000000000ae4 <label_83>:
     ae4: 3dc00134     	ldr	q20, [x9]
     ae8: 3dc00535     	ldr	q21, [x9, #0x10]
     aec: 3dc00356     	ldr	q22, [x26]
     af0: 3dc00757     	ldr	q23, [x26, #0x10]
     af4: 3dc00338     	ldr	q24, [x25]
     af8: 3dc00739     	ldr	q25, [x25, #0x10]
     afc: 3dc0031a     	ldr	q26, [x24]
     b00: 3dc0071b     	ldr	q27, [x24, #0x10]
     b04: 14000009     	b	0xb28 <label_85>

0000000000000b08 <label_84>:
     b08: 4f00e414     	movi	v20.16b, #0x0
     b0c: 4f00e415     	movi	v21.16b, #0x0
     b10: 4f00e416     	movi	v22.16b, #0x0
     b14: 4f00e417     	movi	v23.16b, #0x0
     b18: 4f00e418     	movi	v24.16b, #0x0
     b1c: 4f00e419     	movi	v25.16b, #0x0
     b20: 4f00e41a     	movi	v26.16b, #0x0
     b24: 4f00e41b     	movi	v27.16b, #0x0

0000000000000b28 <label_85>:
     b28: d280001c     	mov	x28, #0x0               // =0

0000000000000b2c <label_86>:
     b2c: f9400854     	ldr	x20, [x2, #0x10]
     b30: f9401c55     	ldr	x21, [x2, #0x38]
     b34: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
     b38: 361801c3     	tbz	w3, #0x3, 0xb70 <label_87>
     b3c: f87c7814     	ldr	x20, [x0, x28, lsl #3]
     b40: 8b150e94     	add	x20, x20, x21, lsl #3
     b44: f940029a     	ldr	x26, [x20]
     b48: f9400699     	ldr	x25, [x20, #0x8]
     b4c: f9400a98     	ldr	x24, [x20, #0x10]
     b50: f9400e97     	ldr	x23, [x20, #0x18]
     b54: b500017c     	cbnz	x28, 0xb80 <label_88>
     b58: f9401854     	ldr	x20, [x2, #0x30]
     b5c: 8b140b5a     	add	x26, x26, x20, lsl #2
     b60: 8b140b39     	add	x25, x25, x20, lsl #2
     b64: 8b140b18     	add	x24, x24, x20, lsl #2
     b68: 8b140af7     	add	x23, x23, x20, lsl #2
     b6c: 14000005     	b	0xb80 <label_88>

0000000000000b70 <label_87>:
     b70: aa0003fa     	mov	x26, x0
     b74: 8b150b59     	add	x25, x26, x21, lsl #2
     b78: 8b150b38     	add	x24, x25, x21, lsl #2
     b7c: 8b150b17     	add	x23, x24, x21, lsl #2

0000000000000b80 <label_88>:
     b80: f100137f     	cmp	x27, #0x4
     b84: 54000e2b     	b.lt	0xd48 <label_91>
     b88: 3dc00340     	ldr	q0, [x26]
     b8c: 3dc00321     	ldr	q1, [x25]
     b90: f100237f     	cmp	x27, #0x8
     b94: 3dc00302     	ldr	q2, [x24]
     b98: 3dc002e3     	ldr	q3, [x23]
     b9c: 3dc00146     	ldr	q6, [x10]
     ba0: 3dc00547     	ldr	q7, [x10, #0x10]
     ba4: 3dc00948     	ldr	q8, [x10, #0x20]
     ba8: 3dc00d49     	ldr	q9, [x10, #0x30]
     bac: 3dc0114a     	ldr	q10, [x10, #0x40]
     bb0: 3dc0154b     	ldr	q11, [x10, #0x50]
     bb4: 3dc0194c     	ldr	q12, [x10, #0x60]
     bb8: 3dc01d4d     	ldr	q13, [x10, #0x70]
     bbc: 5400072b     	b.lt	0xca0 <label_90>

0000000000000bc0 <label_89>:
     bc0: 4f8010d4     	fmla	v20.4s, v6.4s, v0.s[0]
     bc4: 4f8110d6     	fmla	v22.4s, v6.4s, v1.s[0]
     bc8: d100137b     	sub	x27, x27, #0x4
     bcc: 9100435a     	add	x26, x26, #0x10
     bd0: 4f8210d8     	fmla	v24.4s, v6.4s, v2.s[0]
     bd4: 4f8310da     	fmla	v26.4s, v6.4s, v3.s[0]
     bd8: 91004339     	add	x25, x25, #0x10
     bdc: 91004318     	add	x24, x24, #0x10
     be0: 4f8010f5     	fmla	v21.4s, v7.4s, v0.s[0]
     be4: 4f8110f7     	fmla	v23.4s, v7.4s, v1.s[0]
     be8: 910042f7     	add	x23, x23, #0x10
     bec: f100237f     	cmp	x27, #0x8
     bf0: 4f8210f9     	fmla	v25.4s, v7.4s, v2.s[0]
     bf4: 4f8310fb     	fmla	v27.4s, v7.4s, v3.s[0]
     bf8: 9102014a     	add	x10, x10, #0x80
     bfc: f9804340     	prfm	pldl1keep, [x26, #0x80]
     c00: 3dc00146     	ldr	q6, [x10]
     c04: 3dc00547     	ldr	q7, [x10, #0x10]
     c08: 4fa01114     	fmla	v20.4s, v8.4s, v0.s[1]
     c0c: 4fa11116     	fmla	v22.4s, v8.4s, v1.s[1]
     c10: 4fa21118     	fmla	v24.4s, v8.4s, v2.s[1]
     c14: 4fa3111a     	fmla	v26.4s, v8.4s, v3.s[1]
     c18: 3dc00948     	ldr	q8, [x10, #0x20]
     c1c: f9804320     	prfm	pldl1keep, [x25, #0x80]
     c20: 4fa01135     	fmla	v21.4s, v9.4s, v0.s[1]
     c24: 4fa11137     	fmla	v23.4s, v9.4s, v1.s[1]
     c28: f9804300     	prfm	pldl1keep, [x24, #0x80]
     c2c: f98042e0     	prfm	pldl1keep, [x23, #0x80]
     c30: 4fa21139     	fmla	v25.4s, v9.4s, v2.s[1]
     c34: 4fa3113b     	fmla	v27.4s, v9.4s, v3.s[1]
     c38: 3dc00d49     	ldr	q9, [x10, #0x30]
     c3c: 4f801954     	fmla	v20.4s, v10.4s, v0.s[2]
     c40: 4f811956     	fmla	v22.4s, v10.4s, v1.s[2]
     c44: 4f821958     	fmla	v24.4s, v10.4s, v2.s[2]
     c48: 4f83195a     	fmla	v26.4s, v10.4s, v3.s[2]
     c4c: 3dc0114a     	ldr	q10, [x10, #0x40]
     c50: 4f801975     	fmla	v21.4s, v11.4s, v0.s[2]
     c54: 4f811977     	fmla	v23.4s, v11.4s, v1.s[2]
     c58: 4f821979     	fmla	v25.4s, v11.4s, v2.s[2]
     c5c: 4f83197b     	fmla	v27.4s, v11.4s, v3.s[2]
     c60: 3dc0154b     	ldr	q11, [x10, #0x50]
     c64: 4fa01994     	fmla	v20.4s, v12.4s, v0.s[3]
     c68: 4fa11996     	fmla	v22.4s, v12.4s, v1.s[3]
     c6c: 4fa21998     	fmla	v24.4s, v12.4s, v2.s[3]
     c70: 4fa3199a     	fmla	v26.4s, v12.4s, v3.s[3]
     c74: 3dc0194c     	ldr	q12, [x10, #0x60]
     c78: 4fa019b5     	fmla	v21.4s, v13.4s, v0.s[3]
     c7c: 3dc00340     	ldr	q0, [x26]
     c80: 4fa119b7     	fmla	v23.4s, v13.4s, v1.s[3]
     c84: 3dc00321     	ldr	q1, [x25]
     c88: 4fa219b9     	fmla	v25.4s, v13.4s, v2.s[3]
     c8c: 3dc00302     	ldr	q2, [x24]
     c90: 4fa319bb     	fmla	v27.4s, v13.4s, v3.s[3]
     c94: 3dc002e3     	ldr	q3, [x23]
     c98: 3dc01d4d     	ldr	q13, [x10, #0x70]
     c9c: 54fff92a     	b.ge	0xbc0 <label_89>

0000000000000ca0 <label_90>:
     ca0: 4f8010d4     	fmla	v20.4s, v6.4s, v0.s[0]
     ca4: 4f8110d6     	fmla	v22.4s, v6.4s, v1.s[0]
     ca8: 9100435a     	add	x26, x26, #0x10
     cac: 91004339     	add	x25, x25, #0x10
     cb0: 4f8210d8     	fmla	v24.4s, v6.4s, v2.s[0]
     cb4: 4f8310da     	fmla	v26.4s, v6.4s, v3.s[0]
     cb8: 91004318     	add	x24, x24, #0x10
     cbc: 910042f7     	add	x23, x23, #0x10
     cc0: 4f8010f5     	fmla	v21.4s, v7.4s, v0.s[0]
     cc4: 4f8110f7     	fmla	v23.4s, v7.4s, v1.s[0]
     cc8: d100137b     	sub	x27, x27, #0x4
     ccc: f9804340     	prfm	pldl1keep, [x26, #0x80]
     cd0: 4f8210f9     	fmla	v25.4s, v7.4s, v2.s[0]
     cd4: 4f8310fb     	fmla	v27.4s, v7.4s, v3.s[0]
     cd8: f9804320     	prfm	pldl1keep, [x25, #0x80]
     cdc: f9804300     	prfm	pldl1keep, [x24, #0x80]
     ce0: 4fa01114     	fmla	v20.4s, v8.4s, v0.s[1]
     ce4: 4fa11116     	fmla	v22.4s, v8.4s, v1.s[1]
     ce8: f98042e0     	prfm	pldl1keep, [x23, #0x80]
     cec: 9102014a     	add	x10, x10, #0x80
     cf0: 4fa21118     	fmla	v24.4s, v8.4s, v2.s[1]
     cf4: 4fa3111a     	fmla	v26.4s, v8.4s, v3.s[1]
     cf8: 4fa01135     	fmla	v21.4s, v9.4s, v0.s[1]
     cfc: 4fa11137     	fmla	v23.4s, v9.4s, v1.s[1]
     d00: 4fa21139     	fmla	v25.4s, v9.4s, v2.s[1]
     d04: 4fa3113b     	fmla	v27.4s, v9.4s, v3.s[1]
     d08: 4f801954     	fmla	v20.4s, v10.4s, v0.s[2]
     d0c: 4f811956     	fmla	v22.4s, v10.4s, v1.s[2]
     d10: 4f821958     	fmla	v24.4s, v10.4s, v2.s[2]
     d14: 4f83195a     	fmla	v26.4s, v10.4s, v3.s[2]
     d18: 4f801975     	fmla	v21.4s, v11.4s, v0.s[2]
     d1c: 4f811977     	fmla	v23.4s, v11.4s, v1.s[2]
     d20: 4f821979     	fmla	v25.4s, v11.4s, v2.s[2]
     d24: 4f83197b     	fmla	v27.4s, v11.4s, v3.s[2]
     d28: 4fa01994     	fmla	v20.4s, v12.4s, v0.s[3]
     d2c: 4fa11996     	fmla	v22.4s, v12.4s, v1.s[3]
     d30: 4fa21998     	fmla	v24.4s, v12.4s, v2.s[3]
     d34: 4fa3199a     	fmla	v26.4s, v12.4s, v3.s[3]
     d38: 4fa019b5     	fmla	v21.4s, v13.4s, v0.s[3]
     d3c: 4fa119b7     	fmla	v23.4s, v13.4s, v1.s[3]
     d40: 4fa219b9     	fmla	v25.4s, v13.4s, v2.s[3]
     d44: 4fa319bb     	fmla	v27.4s, v13.4s, v3.s[3]

0000000000000d48 <label_91>:
     d48: b400025b     	cbz	x27, 0xd90 <label_93>

0000000000000d4c <label_92>:
     d4c: bc404740     	ldr	s0, [x26], #0x4
     d50: bc404721     	ldr	s1, [x25], #0x4
     d54: d100077b     	sub	x27, x27, #0x1
     d58: bc404702     	ldr	s2, [x24], #0x4
     d5c: bc4046e3     	ldr	s3, [x23], #0x4
     d60: 3dc0014e     	ldr	q14, [x10]
     d64: 3dc0054f     	ldr	q15, [x10, #0x10]
     d68: 9100814a     	add	x10, x10, #0x20
     d6c: 4f8011d4     	fmla	v20.4s, v14.4s, v0.s[0]
     d70: 4f8111d6     	fmla	v22.4s, v14.4s, v1.s[0]
     d74: 4f8211d8     	fmla	v24.4s, v14.4s, v2.s[0]
     d78: 4f8311da     	fmla	v26.4s, v14.4s, v3.s[0]
     d7c: 4f8011f5     	fmla	v21.4s, v15.4s, v0.s[0]
     d80: 4f8111f7     	fmla	v23.4s, v15.4s, v1.s[0]
     d84: 4f8211f9     	fmla	v25.4s, v15.4s, v2.s[0]
     d88: 4f8311fb     	fmla	v27.4s, v15.4s, v3.s[0]
     d8c: b5fffe1b     	cbnz	x27, 0xd4c <label_92>

0000000000000d90 <label_93>:
     d90: b9400854     	ldr	w20, [x2, #0x8]
     d94: 9100079c     	add	x28, x28, #0x1
     d98: eb14039f     	cmp	x28, x20
     d9c: 54ffec81     	b.ne	0xb2c <label_86>
     da0: f9401454     	ldr	x20, [x2, #0x28]
     da4: f9800130     	prfm	pstl1keep, [x9]
     da8: 8b14093a     	add	x26, x9, x20, lsl #2
     dac: f9800350     	prfm	pstl1keep, [x26]
     db0: 8b140b59     	add	x25, x26, x20, lsl #2
     db4: f9800330     	prfm	pstl1keep, [x25]
     db8: 8b140b38     	add	x24, x25, x20, lsl #2
     dbc: f9800310     	prfm	pstl1keep, [x24]
     dc0: 360802a3     	tbz	w3, #0x1, 0xe14 <label_94>
     dc4: 91000055     	add	x21, x2, #0x0
     dc8: 91001054     	add	x20, x2, #0x4
     dcc: 4d40cab1     	ld1r	{ v17.4s }, [x21]
     dd0: 4d40ca90     	ld1r	{ v16.4s }, [x20]
     dd4: 4eb1f694     	fmin	v20.4s, v20.4s, v17.4s
     dd8: 4eb1f6b5     	fmin	v21.4s, v21.4s, v17.4s
     ddc: 4eb1f6d6     	fmin	v22.4s, v22.4s, v17.4s
     de0: 4eb1f6f7     	fmin	v23.4s, v23.4s, v17.4s
     de4: 4eb1f718     	fmin	v24.4s, v24.4s, v17.4s
     de8: 4eb1f739     	fmin	v25.4s, v25.4s, v17.4s
     dec: 4eb1f75a     	fmin	v26.4s, v26.4s, v17.4s
     df0: 4eb1f77b     	fmin	v27.4s, v27.4s, v17.4s
     df4: 4e30f694     	fmax	v20.4s, v20.4s, v16.4s
     df8: 4e30f6b5     	fmax	v21.4s, v21.4s, v16.4s
     dfc: 4e30f6d6     	fmax	v22.4s, v22.4s, v16.4s
     e00: 4e30f6f7     	fmax	v23.4s, v23.4s, v16.4s
     e04: 4e30f718     	fmax	v24.4s, v24.4s, v16.4s
     e08: 4e30f739     	fmax	v25.4s, v25.4s, v16.4s
     e0c: 4e30f75a     	fmax	v26.4s, v26.4s, v16.4s
     e10: 4e30f77b     	fmax	v27.4s, v27.4s, v16.4s

0000000000000e14 <label_94>:
     e14: f100217f     	cmp	x11, #0x8
     e18: 540004ea     	b.ge	0xeb4 <label_99>
     e1c: 361002cb     	tbz	w11, #0x2, 0xe74 <label_96>
     e20: 4c9f7934     	st1	{ v20.4s }, [x9], #16
     e24: 4c9f7b56     	st1	{ v22.4s }, [x26], #16
     e28: 4c9f7b38     	st1	{ v24.4s }, [x25], #16
     e2c: 4c9f7b1a     	st1	{ v26.4s }, [x24], #16
     e30: 3608016b     	tbz	w11, #0x1, 0xe5c <label_95>
     e34: fc008535     	str	d21, [x9], #0x8
     e38: fc008757     	str	d23, [x26], #0x8
     e3c: fc008739     	str	d25, [x25], #0x8
     e40: fc00871b     	str	d27, [x24], #0x8
     e44: 3600036b     	tbz	w11, #0x0, 0xeb0 <label_98>
     e48: 4d008135     	st1	{ v21.s }[2], [x9]
     e4c: 4d008357     	st1	{ v23.s }[2], [x26]
     e50: 4d008339     	st1	{ v25.s }[2], [x25]
     e54: 4d00831b     	st1	{ v27.s }[2], [x24]
     e58: 14000016     	b	0xeb0 <label_98>

0000000000000e5c <label_95>:
     e5c: 360002ab     	tbz	w11, #0x0, 0xeb0 <label_98>
     e60: bd000135     	str	s21, [x9]
     e64: bd000357     	str	s23, [x26]
     e68: bd000339     	str	s25, [x25]
     e6c: bd00031b     	str	s27, [x24]
     e70: 14000010     	b	0xeb0 <label_98>

0000000000000e74 <label_96>:
     e74: 3608016b     	tbz	w11, #0x1, 0xea0 <label_97>
     e78: fc008534     	str	d20, [x9], #0x8
     e7c: fc008756     	str	d22, [x26], #0x8
     e80: fc008738     	str	d24, [x25], #0x8
     e84: fc00871a     	str	d26, [x24], #0x8
     e88: 3600014b     	tbz	w11, #0x0, 0xeb0 <label_98>
     e8c: 4d008134     	st1	{ v20.s }[2], [x9]
     e90: 4d008356     	st1	{ v22.s }[2], [x26]
     e94: 4d008338     	st1	{ v24.s }[2], [x25]
     e98: 4d00831a     	st1	{ v26.s }[2], [x24]
     e9c: 14000005     	b	0xeb0 <label_98>

0000000000000ea0 <label_97>:
     ea0: bd000134     	str	s20, [x9]
     ea4: bd000356     	str	s22, [x26]
     ea8: bd000338     	str	s24, [x25]
     eac: bd00031a     	str	s26, [x24]

0000000000000eb0 <label_98>:
     eb0: 1400000a     	b	0xed8 <label_100>

0000000000000eb4 <label_99>:
     eb4: 3d800134     	str	q20, [x9]
     eb8: 3d800535     	str	q21, [x9, #0x10]
     ebc: 91008129     	add	x9, x9, #0x20
     ec0: 3d800356     	str	q22, [x26]
     ec4: 3d800757     	str	q23, [x26, #0x10]
     ec8: 3d800338     	str	q24, [x25]
     ecc: 3d800739     	str	q25, [x25, #0x10]
     ed0: 3d80031a     	str	q26, [x24]
     ed4: 3d80071b     	str	q27, [x24, #0x10]

0000000000000ed8 <label_100>:
     ed8: f100216b     	subs	x11, x11, #0x8
     edc: 54ffd8ac     	b.gt	0x9f0 <label_77>
     ee0: 14000339     	b	0x1bc4 <label_152>

0000000000000ee4 <label_101>:
     ee4: f9400c4b     	ldr	x11, [x2, #0x18]
     ee8: f940104a     	ldr	x10, [x2, #0x20]
     eec: f9402049     	ldr	x9, [x2, #0x40]

0000000000000ef0 <label_102>:
     ef0: b40001aa     	cbz	x10, 0xf24 <label_103>
     ef4: 3dc00154     	ldr	q20, [x10]
     ef8: 3dc00555     	ldr	q21, [x10, #0x10]
     efc: 9100814a     	add	x10, x10, #0x20
     f00: 4eb41e96     	mov	v22.16b, v20.16b
     f04: 4eb51eb7     	mov	v23.16b, v21.16b
     f08: 4eb41e98     	mov	v24.16b, v20.16b
     f0c: 4eb51eb9     	mov	v25.16b, v21.16b
     f10: 4eb41e9a     	mov	v26.16b, v20.16b
     f14: 4eb51ebb     	mov	v27.16b, v21.16b
     f18: 4eb41e9c     	mov	v28.16b, v20.16b
     f1c: 4eb51ebd     	mov	v29.16b, v21.16b
     f20: 14000050     	b	0x1060 <label_110>

0000000000000f24 <label_103>:
     f24: 360008a3     	tbz	w3, #0x0, 0x1038 <label_109>
     f28: f9401454     	ldr	x20, [x2, #0x28]
     f2c: f100217f     	cmp	x11, #0x8
     f30: 8b14093a     	add	x26, x9, x20, lsl #2
     f34: 8b140b59     	add	x25, x26, x20, lsl #2
     f38: 8b140b38     	add	x24, x25, x20, lsl #2
     f3c: 8b140b17     	add	x23, x24, x20, lsl #2
     f40: 5400066a     	b.ge	0x100c <label_108>
     f44: 3610038b     	tbz	w11, #0x2, 0xfb4 <label_105>
     f48: 4cdf7934     	ld1	{ v20.4s }, [x9], #16
     f4c: 4cdf7b56     	ld1	{ v22.4s }, [x26], #16
     f50: 4cdf7b38     	ld1	{ v24.4s }, [x25], #16
     f54: 4cdf7b1a     	ld1	{ v26.4s }, [x24], #16
     f58: 4cdf7afc     	ld1	{ v28.4s }, [x23], #16
     f5c: 360801cb     	tbz	w11, #0x1, 0xf94 <label_104>
     f60: fc408535     	ldr	d21, [x9], #0x8
     f64: fc408757     	ldr	d23, [x26], #0x8
     f68: d2800314     	mov	x20, #0x18              // =24
     f6c: fc408739     	ldr	d25, [x25], #0x8
     f70: fc40871b     	ldr	d27, [x24], #0x8
     f74: fc4086fd     	ldr	d29, [x23], #0x8
     f78: 3600046b     	tbz	w11, #0x0, 0x1004 <label_107>
     f7c: 4d408135     	ld1	{ v21.s }[2], [x9]
     f80: 4d408357     	ld1	{ v23.s }[2], [x26]
     f84: 4d408339     	ld1	{ v25.s }[2], [x25]
     f88: 4d40831b     	ld1	{ v27.s }[2], [x24]
     f8c: 4d4082fd     	ld1	{ v29.s }[2], [x23]
     f90: 1400001d     	b	0x1004 <label_107>

0000000000000f94 <label_104>:
     f94: d2800214     	mov	x20, #0x10              // =16
     f98: 3600036b     	tbz	w11, #0x0, 0x1004 <label_107>
     f9c: bd400135     	ldr	s21, [x9]
     fa0: bd400357     	ldr	s23, [x26]
     fa4: bd400339     	ldr	s25, [x25]
     fa8: bd40031b     	ldr	s27, [x24]
     fac: bd4002fd     	ldr	s29, [x23]
     fb0: 14000015     	b	0x1004 <label_107>

0000000000000fb4 <label_105>:
     fb4: 360801cb     	tbz	w11, #0x1, 0xfec <label_106>
     fb8: fc408534     	ldr	d20, [x9], #0x8
     fbc: fc408756     	ldr	d22, [x26], #0x8
     fc0: d2800114     	mov	x20, #0x8               // =8
     fc4: fc408738     	ldr	d24, [x25], #0x8
     fc8: fc40871a     	ldr	d26, [x24], #0x8
     fcc: fc4086fc     	ldr	d28, [x23], #0x8
     fd0: 360001ab     	tbz	w11, #0x0, 0x1004 <label_107>
     fd4: 4d408134     	ld1	{ v20.s }[2], [x9]
     fd8: 4d408356     	ld1	{ v22.s }[2], [x26]
     fdc: 4d408338     	ld1	{ v24.s }[2], [x25]
     fe0: 4d40831a     	ld1	{ v26.s }[2], [x24]
     fe4: 4d4082fc     	ld1	{ v28.s }[2], [x23]
     fe8: 14000007     	b	0x1004 <label_107>

0000000000000fec <label_106>:
     fec: bd400134     	ldr	s20, [x9]
     ff0: bd400356     	ldr	s22, [x26]
     ff4: d2800014     	mov	x20, #0x0               // =0
     ff8: bd400338     	ldr	s24, [x25]
     ffc: bd40031a     	ldr	s26, [x24]
    1000: bd4002fc     	ldr	s28, [x23]

0000000000001004 <label_107>:
    1004: cb140129     	sub	x9, x9, x20
    1008: 14000016     	b	0x1060 <label_110>

000000000000100c <label_108>:
    100c: 3dc00134     	ldr	q20, [x9]
    1010: 3dc00535     	ldr	q21, [x9, #0x10]
    1014: 3dc00356     	ldr	q22, [x26]
    1018: 3dc00757     	ldr	q23, [x26, #0x10]
    101c: 3dc00338     	ldr	q24, [x25]
    1020: 3dc00739     	ldr	q25, [x25, #0x10]
    1024: 3dc0031a     	ldr	q26, [x24]
    1028: 3dc0071b     	ldr	q27, [x24, #0x10]
    102c: 3dc002fc     	ldr	q28, [x23]
    1030: 3dc006fd     	ldr	q29, [x23, #0x10]
    1034: 1400000b     	b	0x1060 <label_110>

0000000000001038 <label_109>:
    1038: 4f00e414     	movi	v20.16b, #0x0
    103c: 4f00e415     	movi	v21.16b, #0x0
    1040: 4f00e416     	movi	v22.16b, #0x0
    1044: 4f00e417     	movi	v23.16b, #0x0
    1048: 4f00e418     	movi	v24.16b, #0x0
    104c: 4f00e419     	movi	v25.16b, #0x0
    1050: 4f00e41a     	movi	v26.16b, #0x0
    1054: 4f00e41b     	movi	v27.16b, #0x0
    1058: 4f00e41c     	movi	v28.16b, #0x0
    105c: 4f00e41d     	movi	v29.16b, #0x0

0000000000001060 <label_110>:
    1060: d280001c     	mov	x28, #0x0               // =0

0000000000001064 <label_111>:
    1064: f9400854     	ldr	x20, [x2, #0x10]
    1068: f9401c55     	ldr	x21, [x2, #0x38]
    106c: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
    1070: 36180203     	tbz	w3, #0x3, 0x10b0 <label_112>
    1074: f87c7814     	ldr	x20, [x0, x28, lsl #3]
    1078: 8b150e94     	add	x20, x20, x21, lsl #3
    107c: f940029a     	ldr	x26, [x20]
    1080: f9400699     	ldr	x25, [x20, #0x8]
    1084: f9400a98     	ldr	x24, [x20, #0x10]
    1088: f9400e97     	ldr	x23, [x20, #0x18]
    108c: f9401296     	ldr	x22, [x20, #0x20]
    1090: b50001bc     	cbnz	x28, 0x10c4 <label_113>
    1094: f9401854     	ldr	x20, [x2, #0x30]
    1098: 8b140b5a     	add	x26, x26, x20, lsl #2
    109c: 8b140b39     	add	x25, x25, x20, lsl #2
    10a0: 8b140b18     	add	x24, x24, x20, lsl #2
    10a4: 8b140af7     	add	x23, x23, x20, lsl #2
    10a8: 8b140ad6     	add	x22, x22, x20, lsl #2
    10ac: 14000006     	b	0x10c4 <label_113>

00000000000010b0 <label_112>:
    10b0: aa0003fa     	mov	x26, x0
    10b4: 8b150b59     	add	x25, x26, x21, lsl #2
    10b8: 8b150b38     	add	x24, x25, x21, lsl #2
    10bc: 8b150b17     	add	x23, x24, x21, lsl #2
    10c0: 8b150af6     	add	x22, x23, x21, lsl #2

00000000000010c4 <label_113>:
    10c4: f100137f     	cmp	x27, #0x4
    10c8: 540010eb     	b.lt	0x12e4 <label_116>
    10cc: 3dc00340     	ldr	q0, [x26]
    10d0: 3dc00321     	ldr	q1, [x25]
    10d4: f100237f     	cmp	x27, #0x8
    10d8: 3dc00302     	ldr	q2, [x24]
    10dc: 3dc002e3     	ldr	q3, [x23]
    10e0: 3dc002c4     	ldr	q4, [x22]
    10e4: 3dc00146     	ldr	q6, [x10]
    10e8: 3dc00547     	ldr	q7, [x10, #0x10]
    10ec: 3dc00948     	ldr	q8, [x10, #0x20]
    10f0: 3dc00d49     	ldr	q9, [x10, #0x30]
    10f4: 3dc0114a     	ldr	q10, [x10, #0x40]
    10f8: 3dc0154b     	ldr	q11, [x10, #0x50]
    10fc: 3dc0194c     	ldr	q12, [x10, #0x60]
    1100: 3dc01d4d     	ldr	q13, [x10, #0x70]
    1104: 5400088b     	b.lt	0x1214 <label_115>

0000000000001108 <label_114>:
    1108: 4f8010d4     	fmla	v20.4s, v6.4s, v0.s[0]
    110c: 4f8110d6     	fmla	v22.4s, v6.4s, v1.s[0]
    1110: d100137b     	sub	x27, x27, #0x4
    1114: 9100435a     	add	x26, x26, #0x10
    1118: 4f8210d8     	fmla	v24.4s, v6.4s, v2.s[0]
    111c: 4f8310da     	fmla	v26.4s, v6.4s, v3.s[0]
    1120: 91004339     	add	x25, x25, #0x10
    1124: 91004318     	add	x24, x24, #0x10
    1128: 4f8410dc     	fmla	v28.4s, v6.4s, v4.s[0]
    112c: 4f8010f5     	fmla	v21.4s, v7.4s, v0.s[0]
    1130: 910042f7     	add	x23, x23, #0x10
    1134: 910042d6     	add	x22, x22, #0x10
    1138: 4f8110f7     	fmla	v23.4s, v7.4s, v1.s[0]
    113c: 4f8210f9     	fmla	v25.4s, v7.4s, v2.s[0]
    1140: f100237f     	cmp	x27, #0x8
    1144: 9102014a     	add	x10, x10, #0x80
    1148: 3dc00146     	ldr	q6, [x10]
    114c: 4f8310fb     	fmla	v27.4s, v7.4s, v3.s[0]
    1150: 4f8410fd     	fmla	v29.4s, v7.4s, v4.s[0]
    1154: 3dc00547     	ldr	q7, [x10, #0x10]
    1158: 4fa01114     	fmla	v20.4s, v8.4s, v0.s[1]
    115c: 4fa11116     	fmla	v22.4s, v8.4s, v1.s[1]
    1160: f9804340     	prfm	pldl1keep, [x26, #0x80]
    1164: f9804320     	prfm	pldl1keep, [x25, #0x80]
    1168: 4fa21118     	fmla	v24.4s, v8.4s, v2.s[1]
    116c: 4fa3111a     	fmla	v26.4s, v8.4s, v3.s[1]
    1170: f9804300     	prfm	pldl1keep, [x24, #0x80]
    1174: f98042e0     	prfm	pldl1keep, [x23, #0x80]
    1178: 4fa4111c     	fmla	v28.4s, v8.4s, v4.s[1]
    117c: 3dc00948     	ldr	q8, [x10, #0x20]
    1180: 4fa01135     	fmla	v21.4s, v9.4s, v0.s[1]
    1184: f98042c0     	prfm	pldl1keep, [x22, #0x80]
    1188: 4fa11137     	fmla	v23.4s, v9.4s, v1.s[1]
    118c: 4fa21139     	fmla	v25.4s, v9.4s, v2.s[1]
    1190: 4fa3113b     	fmla	v27.4s, v9.4s, v3.s[1]
    1194: 4fa4113d     	fmla	v29.4s, v9.4s, v4.s[1]
    1198: 3dc00d49     	ldr	q9, [x10, #0x30]
    119c: 4f801954     	fmla	v20.4s, v10.4s, v0.s[2]
    11a0: 4f811956     	fmla	v22.4s, v10.4s, v1.s[2]
    11a4: 4f821958     	fmla	v24.4s, v10.4s, v2.s[2]
    11a8: 4f83195a     	fmla	v26.4s, v10.4s, v3.s[2]
    11ac: 4f84195c     	fmla	v28.4s, v10.4s, v4.s[2]
    11b0: 3dc0114a     	ldr	q10, [x10, #0x40]
    11b4: 4f801975     	fmla	v21.4s, v11.4s, v0.s[2]
    11b8: 4f811977     	fmla	v23.4s, v11.4s, v1.s[2]
    11bc: 4f821979     	fmla	v25.4s, v11.4s, v2.s[2]
    11c0: 4f83197b     	fmla	v27.4s, v11.4s, v3.s[2]
    11c4: 4f84197d     	fmla	v29.4s, v11.4s, v4.s[2]
    11c8: 3dc0154b     	ldr	q11, [x10, #0x50]
    11cc: 4fa01994     	fmla	v20.4s, v12.4s, v0.s[3]
    11d0: 4fa11996     	fmla	v22.4s, v12.4s, v1.s[3]
    11d4: 4fa21998     	fmla	v24.4s, v12.4s, v2.s[3]
    11d8: 4fa3199a     	fmla	v26.4s, v12.4s, v3.s[3]
    11dc: 4fa4199c     	fmla	v28.4s, v12.4s, v4.s[3]
    11e0: 3dc0194c     	ldr	q12, [x10, #0x60]
    11e4: 4fa019b5     	fmla	v21.4s, v13.4s, v0.s[3]
    11e8: 3dc00340     	ldr	q0, [x26]
    11ec: 4fa119b7     	fmla	v23.4s, v13.4s, v1.s[3]
    11f0: 3dc00321     	ldr	q1, [x25]
    11f4: 4fa219b9     	fmla	v25.4s, v13.4s, v2.s[3]
    11f8: 3dc00302     	ldr	q2, [x24]
    11fc: 4fa319bb     	fmla	v27.4s, v13.4s, v3.s[3]
    1200: 3dc002e3     	ldr	q3, [x23]
    1204: 4fa419bd     	fmla	v29.4s, v13.4s, v4.s[3]
    1208: 3dc002c4     	ldr	q4, [x22]
    120c: 3dc01d4d     	ldr	q13, [x10, #0x70]
    1210: 54fff7ca     	b.ge	0x1108 <label_114>

0000000000001214 <label_115>:
    1214: 4f8010d4     	fmla	v20.4s, v6.4s, v0.s[0]
    1218: 4f8110d6     	fmla	v22.4s, v6.4s, v1.s[0]
    121c: 9100435a     	add	x26, x26, #0x10
    1220: 91004339     	add	x25, x25, #0x10
    1224: 4f8210d8     	fmla	v24.4s, v6.4s, v2.s[0]
    1228: 4f8310da     	fmla	v26.4s, v6.4s, v3.s[0]
    122c: 91004318     	add	x24, x24, #0x10
    1230: 910042f7     	add	x23, x23, #0x10
    1234: 4f8410dc     	fmla	v28.4s, v6.4s, v4.s[0]
    1238: 4f8010f5     	fmla	v21.4s, v7.4s, v0.s[0]
    123c: 910042d6     	add	x22, x22, #0x10
    1240: d100137b     	sub	x27, x27, #0x4
    1244: 4f8110f7     	fmla	v23.4s, v7.4s, v1.s[0]
    1248: 4f8210f9     	fmla	v25.4s, v7.4s, v2.s[0]
    124c: f9804340     	prfm	pldl1keep, [x26, #0x80]
    1250: f9804320     	prfm	pldl1keep, [x25, #0x80]
    1254: 4f8310fb     	fmla	v27.4s, v7.4s, v3.s[0]
    1258: 4f8410fd     	fmla	v29.4s, v7.4s, v4.s[0]
    125c: f9804300     	prfm	pldl1keep, [x24, #0x80]
    1260: f98042e0     	prfm	pldl1keep, [x23, #0x80]
    1264: 4fa01114     	fmla	v20.4s, v8.4s, v0.s[1]
    1268: 4fa11116     	fmla	v22.4s, v8.4s, v1.s[1]
    126c: f98042c0     	prfm	pldl1keep, [x22, #0x80]
    1270: 9102014a     	add	x10, x10, #0x80
    1274: 4fa21118     	fmla	v24.4s, v8.4s, v2.s[1]
    1278: 4fa3111a     	fmla	v26.4s, v8.4s, v3.s[1]
    127c: 4fa4111c     	fmla	v28.4s, v8.4s, v4.s[1]
    1280: 4fa01135     	fmla	v21.4s, v9.4s, v0.s[1]
    1284: 4fa11137     	fmla	v23.4s, v9.4s, v1.s[1]
    1288: 4fa21139     	fmla	v25.4s, v9.4s, v2.s[1]
    128c: 4fa3113b     	fmla	v27.4s, v9.4s, v3.s[1]
    1290: 4fa4113d     	fmla	v29.4s, v9.4s, v4.s[1]
    1294: 4f801954     	fmla	v20.4s, v10.4s, v0.s[2]
    1298: 4f811956     	fmla	v22.4s, v10.4s, v1.s[2]
    129c: 4f821958     	fmla	v24.4s, v10.4s, v2.s[2]
    12a0: 4f83195a     	fmla	v26.4s, v10.4s, v3.s[2]
    12a4: 4f84195c     	fmla	v28.4s, v10.4s, v4.s[2]
    12a8: 4f801975     	fmla	v21.4s, v11.4s, v0.s[2]
    12ac: 4f811977     	fmla	v23.4s, v11.4s, v1.s[2]
    12b0: 4f821979     	fmla	v25.4s, v11.4s, v2.s[2]
    12b4: 4f83197b     	fmla	v27.4s, v11.4s, v3.s[2]
    12b8: 4f84197d     	fmla	v29.4s, v11.4s, v4.s[2]
    12bc: 4fa01994     	fmla	v20.4s, v12.4s, v0.s[3]
    12c0: 4fa11996     	fmla	v22.4s, v12.4s, v1.s[3]
    12c4: 4fa21998     	fmla	v24.4s, v12.4s, v2.s[3]
    12c8: 4fa3199a     	fmla	v26.4s, v12.4s, v3.s[3]
    12cc: 4fa4199c     	fmla	v28.4s, v12.4s, v4.s[3]
    12d0: 4fa019b5     	fmla	v21.4s, v13.4s, v0.s[3]
    12d4: 4fa119b7     	fmla	v23.4s, v13.4s, v1.s[3]
    12d8: 4fa219b9     	fmla	v25.4s, v13.4s, v2.s[3]
    12dc: 4fa319bb     	fmla	v27.4s, v13.4s, v3.s[3]
    12e0: 4fa419bd     	fmla	v29.4s, v13.4s, v4.s[3]

00000000000012e4 <label_116>:
    12e4: b40002bb     	cbz	x27, 0x1338 <label_118>

00000000000012e8 <label_117>:
    12e8: bc404740     	ldr	s0, [x26], #0x4
    12ec: bc404721     	ldr	s1, [x25], #0x4
    12f0: d100077b     	sub	x27, x27, #0x1
    12f4: bc404702     	ldr	s2, [x24], #0x4
    12f8: bc4046e3     	ldr	s3, [x23], #0x4
    12fc: bc4046c4     	ldr	s4, [x22], #0x4
    1300: 3dc0014e     	ldr	q14, [x10]
    1304: 3dc0054f     	ldr	q15, [x10, #0x10]
    1308: 9100814a     	add	x10, x10, #0x20
    130c: 4f8011d4     	fmla	v20.4s, v14.4s, v0.s[0]
    1310: 4f8111d6     	fmla	v22.4s, v14.4s, v1.s[0]
    1314: 4f8211d8     	fmla	v24.4s, v14.4s, v2.s[0]
    1318: 4f8311da     	fmla	v26.4s, v14.4s, v3.s[0]
    131c: 4f8411dc     	fmla	v28.4s, v14.4s, v4.s[0]
    1320: 4f8011f5     	fmla	v21.4s, v15.4s, v0.s[0]
    1324: 4f8111f7     	fmla	v23.4s, v15.4s, v1.s[0]
    1328: 4f8211f9     	fmla	v25.4s, v15.4s, v2.s[0]
    132c: 4f8311fb     	fmla	v27.4s, v15.4s, v3.s[0]
    1330: 4f8411fd     	fmla	v29.4s, v15.4s, v4.s[0]
    1334: b5fffdbb     	cbnz	x27, 0x12e8 <label_117>

0000000000001338 <label_118>:
    1338: b9400854     	ldr	w20, [x2, #0x8]
    133c: 9100079c     	add	x28, x28, #0x1
    1340: eb14039f     	cmp	x28, x20
    1344: 54ffe901     	b.ne	0x1064 <label_111>
    1348: f9401454     	ldr	x20, [x2, #0x28]
    134c: f9800130     	prfm	pstl1keep, [x9]
    1350: 8b14093a     	add	x26, x9, x20, lsl #2
    1354: f9800350     	prfm	pstl1keep, [x26]
    1358: 8b140b59     	add	x25, x26, x20, lsl #2
    135c: f9800330     	prfm	pstl1keep, [x25]
    1360: 8b140b38     	add	x24, x25, x20, lsl #2
    1364: f9800310     	prfm	pstl1keep, [x24]
    1368: 8b140b17     	add	x23, x24, x20, lsl #2
    136c: f98002f0     	prfm	pstl1keep, [x23]
    1370: 36080323     	tbz	w3, #0x1, 0x13d4 <label_119>
    1374: 91000055     	add	x21, x2, #0x0
    1378: 91001054     	add	x20, x2, #0x4
    137c: 4d40cab1     	ld1r	{ v17.4s }, [x21]
    1380: 4d40ca90     	ld1r	{ v16.4s }, [x20]
    1384: 4eb1f694     	fmin	v20.4s, v20.4s, v17.4s
    1388: 4eb1f6b5     	fmin	v21.4s, v21.4s, v17.4s
    138c: 4eb1f6d6     	fmin	v22.4s, v22.4s, v17.4s
    1390: 4eb1f6f7     	fmin	v23.4s, v23.4s, v17.4s
    1394: 4eb1f718     	fmin	v24.4s, v24.4s, v17.4s
    1398: 4eb1f739     	fmin	v25.4s, v25.4s, v17.4s
    139c: 4eb1f75a     	fmin	v26.4s, v26.4s, v17.4s
    13a0: 4eb1f77b     	fmin	v27.4s, v27.4s, v17.4s
    13a4: 4eb1f79c     	fmin	v28.4s, v28.4s, v17.4s
    13a8: 4eb1f7bd     	fmin	v29.4s, v29.4s, v17.4s
    13ac: 4e30f694     	fmax	v20.4s, v20.4s, v16.4s
    13b0: 4e30f6b5     	fmax	v21.4s, v21.4s, v16.4s
    13b4: 4e30f6d6     	fmax	v22.4s, v22.4s, v16.4s
    13b8: 4e30f6f7     	fmax	v23.4s, v23.4s, v16.4s
    13bc: 4e30f718     	fmax	v24.4s, v24.4s, v16.4s
    13c0: 4e30f739     	fmax	v25.4s, v25.4s, v16.4s
    13c4: 4e30f75a     	fmax	v26.4s, v26.4s, v16.4s
    13c8: 4e30f77b     	fmax	v27.4s, v27.4s, v16.4s
    13cc: 4e30f79c     	fmax	v28.4s, v28.4s, v16.4s
    13d0: 4e30f7bd     	fmax	v29.4s, v29.4s, v16.4s

00000000000013d4 <label_119>:
    13d4: f100217f     	cmp	x11, #0x8
    13d8: 540005ca     	b.ge	0x1490 <label_124>
    13dc: 3610034b     	tbz	w11, #0x2, 0x1444 <label_121>
    13e0: 4c9f7934     	st1	{ v20.4s }, [x9], #16
    13e4: 4c9f7b56     	st1	{ v22.4s }, [x26], #16
    13e8: 4c9f7b38     	st1	{ v24.4s }, [x25], #16
    13ec: 4c9f7b1a     	st1	{ v26.4s }, [x24], #16
    13f0: 4c9f7afc     	st1	{ v28.4s }, [x23], #16
    13f4: 360801ab     	tbz	w11, #0x1, 0x1428 <label_120>
    13f8: fc008535     	str	d21, [x9], #0x8
    13fc: fc008757     	str	d23, [x26], #0x8
    1400: fc008739     	str	d25, [x25], #0x8
    1404: fc00871b     	str	d27, [x24], #0x8
    1408: fc0086fd     	str	d29, [x23], #0x8
    140c: 3600040b     	tbz	w11, #0x0, 0x148c <label_123>
    1410: 4d008135     	st1	{ v21.s }[2], [x9]
    1414: 4d008357     	st1	{ v23.s }[2], [x26]
    1418: 4d008339     	st1	{ v25.s }[2], [x25]
    141c: 4d00831b     	st1	{ v27.s }[2], [x24]
    1420: 4d0082fd     	st1	{ v29.s }[2], [x23]
    1424: 1400001a     	b	0x148c <label_123>

0000000000001428 <label_120>:
    1428: 3600032b     	tbz	w11, #0x0, 0x148c <label_123>
    142c: bd000135     	str	s21, [x9]
    1430: bd000357     	str	s23, [x26]
    1434: bd000339     	str	s25, [x25]
    1438: bd00031b     	str	s27, [x24]
    143c: bd0002fd     	str	s29, [x23]
    1440: 14000013     	b	0x148c <label_123>

0000000000001444 <label_121>:
    1444: 360801ab     	tbz	w11, #0x1, 0x1478 <label_122>
    1448: fc008534     	str	d20, [x9], #0x8
    144c: fc008756     	str	d22, [x26], #0x8
    1450: fc008738     	str	d24, [x25], #0x8
    1454: fc00871a     	str	d26, [x24], #0x8
    1458: fc0086fc     	str	d28, [x23], #0x8
    145c: 3600018b     	tbz	w11, #0x0, 0x148c <label_123>
    1460: 4d008134     	st1	{ v20.s }[2], [x9]
    1464: 4d008356     	st1	{ v22.s }[2], [x26]
    1468: 4d008338     	st1	{ v24.s }[2], [x25]
    146c: 4d00831a     	st1	{ v26.s }[2], [x24]
    1470: 4d0082fc     	st1	{ v28.s }[2], [x23]
    1474: 14000006     	b	0x148c <label_123>

0000000000001478 <label_122>:
    1478: bd000134     	str	s20, [x9]
    147c: bd000356     	str	s22, [x26]
    1480: bd000338     	str	s24, [x25]
    1484: bd00031a     	str	s26, [x24]
    1488: bd0002fc     	str	s28, [x23]

000000000000148c <label_123>:
    148c: 1400000c     	b	0x14bc <label_125>

0000000000001490 <label_124>:
    1490: 3d800134     	str	q20, [x9]
    1494: 3d800535     	str	q21, [x9, #0x10]
    1498: 91008129     	add	x9, x9, #0x20
    149c: 3d800356     	str	q22, [x26]
    14a0: 3d800757     	str	q23, [x26, #0x10]
    14a4: 3d800338     	str	q24, [x25]
    14a8: 3d800739     	str	q25, [x25, #0x10]
    14ac: 3d80031a     	str	q26, [x24]
    14b0: 3d80071b     	str	q27, [x24, #0x10]
    14b4: 3d8002fc     	str	q28, [x23]
    14b8: 3d8006fd     	str	q29, [x23, #0x10]

00000000000014bc <label_125>:
    14bc: f100216b     	subs	x11, x11, #0x8
    14c0: 54ffd18c     	b.gt	0xef0 <label_102>
    14c4: 140001c0     	b	0x1bc4 <label_152>

00000000000014c8 <label_126>:
    14c8: f9401455     	ldr	x21, [x2, #0x28]
    14cc: f9402049     	ldr	x9, [x2, #0x40]
    14d0: d2800314     	mov	x20, #0x18              // =24
    14d4: f9400c4b     	ldr	x11, [x2, #0x18]
    14d8: f940104a     	ldr	x10, [x2, #0x20]
    14dc: 9b1426b4     	madd	x20, x21, x20, x9
    14e0: f9002054     	str	x20, [x2, #0x40]

00000000000014e4 <label_127>:
    14e4: b40001ea     	cbz	x10, 0x1520 <label_128>
    14e8: 3dc00154     	ldr	q20, [x10]
    14ec: 3dc00555     	ldr	q21, [x10, #0x10]
    14f0: 9100814a     	add	x10, x10, #0x20
    14f4: 4eb41e96     	mov	v22.16b, v20.16b
    14f8: 4eb51eb7     	mov	v23.16b, v21.16b
    14fc: 4eb41e98     	mov	v24.16b, v20.16b
    1500: 4eb51eb9     	mov	v25.16b, v21.16b
    1504: 4eb41e9a     	mov	v26.16b, v20.16b
    1508: 4eb51ebb     	mov	v27.16b, v21.16b
    150c: 4eb41e9c     	mov	v28.16b, v20.16b
    1510: 4eb51ebd     	mov	v29.16b, v21.16b
    1514: 4eb41e9e     	mov	v30.16b, v20.16b
    1518: 4eb51ebf     	mov	v31.16b, v21.16b
    151c: 1400005c     	b	0x168c <label_135>

0000000000001520 <label_128>:
    1520: 360009e3     	tbz	w3, #0x0, 0x165c <label_134>
    1524: f9401454     	ldr	x20, [x2, #0x28]
    1528: f100217f     	cmp	x11, #0x8
    152c: 8b14093a     	add	x26, x9, x20, lsl #2
    1530: 8b140b59     	add	x25, x26, x20, lsl #2
    1534: 8b140b38     	add	x24, x25, x20, lsl #2
    1538: 8b140b17     	add	x23, x24, x20, lsl #2
    153c: 8b140af6     	add	x22, x23, x20, lsl #2
    1540: 5400074a     	b.ge	0x1628 <label_133>
    1544: 3610040b     	tbz	w11, #0x2, 0x15c4 <label_130>
    1548: 4cdf7934     	ld1	{ v20.4s }, [x9], #16
    154c: 4cdf7b56     	ld1	{ v22.4s }, [x26], #16
    1550: 4cdf7b38     	ld1	{ v24.4s }, [x25], #16
    1554: 4cdf7b1a     	ld1	{ v26.4s }, [x24], #16
    1558: 4cdf7afc     	ld1	{ v28.4s }, [x23], #16
    155c: 4cdf7ade     	ld1	{ v30.4s }, [x22], #16
    1560: 3608020b     	tbz	w11, #0x1, 0x15a0 <label_129>
    1564: fc408535     	ldr	d21, [x9], #0x8
    1568: fc408757     	ldr	d23, [x26], #0x8
    156c: d2800314     	mov	x20, #0x18              // =24
    1570: fc408739     	ldr	d25, [x25], #0x8
    1574: fc40871b     	ldr	d27, [x24], #0x8
    1578: fc4086fd     	ldr	d29, [x23], #0x8
    157c: fc4086df     	ldr	d31, [x22], #0x8
    1580: 3600050b     	tbz	w11, #0x0, 0x1620 <label_132>
    1584: 4d408135     	ld1	{ v21.s }[2], [x9]
    1588: 4d408357     	ld1	{ v23.s }[2], [x26]
    158c: 4d408339     	ld1	{ v25.s }[2], [x25]
    1590: 4d40831b     	ld1	{ v27.s }[2], [x24]
    1594: 4d4082fd     	ld1	{ v29.s }[2], [x23]
    1598: 4d4082df     	ld1	{ v31.s }[2], [x22]
    159c: 14000021     	b	0x1620 <label_132>

00000000000015a0 <label_129>:
    15a0: d2800214     	mov	x20, #0x10              // =16
    15a4: 360003eb     	tbz	w11, #0x0, 0x1620 <label_132>
    15a8: bd400135     	ldr	s21, [x9]
    15ac: bd400357     	ldr	s23, [x26]
    15b0: bd400339     	ldr	s25, [x25]
    15b4: bd40031b     	ldr	s27, [x24]
    15b8: bd4002fd     	ldr	s29, [x23]
    15bc: bd4002df     	ldr	s31, [x22]
    15c0: 14000018     	b	0x1620 <label_132>

00000000000015c4 <label_130>:
    15c4: 3608020b     	tbz	w11, #0x1, 0x1604 <label_131>
    15c8: fc408534     	ldr	d20, [x9], #0x8
    15cc: fc408756     	ldr	d22, [x26], #0x8
    15d0: d2800114     	mov	x20, #0x8               // =8
    15d4: fc408738     	ldr	d24, [x25], #0x8
    15d8: fc40871a     	ldr	d26, [x24], #0x8
    15dc: fc4086fc     	ldr	d28, [x23], #0x8
    15e0: fc4086de     	ldr	d30, [x22], #0x8
    15e4: 360001eb     	tbz	w11, #0x0, 0x1620 <label_132>
    15e8: 4d408134     	ld1	{ v20.s }[2], [x9]
    15ec: 4d408356     	ld1	{ v22.s }[2], [x26]
    15f0: 4d408338     	ld1	{ v24.s }[2], [x25]
    15f4: 4d40831a     	ld1	{ v26.s }[2], [x24]
    15f8: 4d4082fc     	ld1	{ v28.s }[2], [x23]
    15fc: 4d4082de     	ld1	{ v30.s }[2], [x22]
    1600: 14000008     	b	0x1620 <label_132>

0000000000001604 <label_131>:
    1604: bd400134     	ldr	s20, [x9]
    1608: bd400356     	ldr	s22, [x26]
    160c: d2800014     	mov	x20, #0x0               // =0
    1610: bd400338     	ldr	s24, [x25]
    1614: bd40031a     	ldr	s26, [x24]
    1618: bd4002fc     	ldr	s28, [x23]
    161c: bd4002de     	ldr	s30, [x22]

0000000000001620 <label_132>:
    1620: cb140129     	sub	x9, x9, x20
    1624: 1400001a     	b	0x168c <label_135>

0000000000001628 <label_133>:
    1628: 3dc00134     	ldr	q20, [x9]
    162c: 3dc00535     	ldr	q21, [x9, #0x10]
    1630: 3dc00356     	ldr	q22, [x26]
    1634: 3dc00757     	ldr	q23, [x26, #0x10]
    1638: 3dc00338     	ldr	q24, [x25]
    163c: 3dc00739     	ldr	q25, [x25, #0x10]
    1640: 3dc0031a     	ldr	q26, [x24]
    1644: 3dc0071b     	ldr	q27, [x24, #0x10]
    1648: 3dc002fc     	ldr	q28, [x23]
    164c: 3dc006fd     	ldr	q29, [x23, #0x10]
    1650: 3dc002de     	ldr	q30, [x22]
    1654: 3dc006df     	ldr	q31, [x22, #0x10]
    1658: 1400000d     	b	0x168c <label_135>

000000000000165c <label_134>:
    165c: 4f00e414     	movi	v20.16b, #0x0
    1660: 4f00e415     	movi	v21.16b, #0x0
    1664: 4f00e416     	movi	v22.16b, #0x0
    1668: 4f00e417     	movi	v23.16b, #0x0
    166c: 4f00e418     	movi	v24.16b, #0x0
    1670: 4f00e419     	movi	v25.16b, #0x0
    1674: 4f00e41a     	movi	v26.16b, #0x0
    1678: 4f00e41b     	movi	v27.16b, #0x0
    167c: 4f00e41c     	movi	v28.16b, #0x0
    1680: 4f00e41d     	movi	v29.16b, #0x0
    1684: 4f00e41e     	movi	v30.16b, #0x0
    1688: 4f00e41f     	movi	v31.16b, #0x0

000000000000168c <label_135>:
    168c: d280001c     	mov	x28, #0x0               // =0

0000000000001690 <label_136>:
    1690: f9400854     	ldr	x20, [x2, #0x10]
    1694: f9401c55     	ldr	x21, [x2, #0x38]
    1698: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
    169c: 36180243     	tbz	w3, #0x3, 0x16e4 <label_137>
    16a0: f87c7814     	ldr	x20, [x0, x28, lsl #3]
    16a4: 8b150e94     	add	x20, x20, x21, lsl #3
    16a8: f940029a     	ldr	x26, [x20]
    16ac: f9400699     	ldr	x25, [x20, #0x8]
    16b0: f9400a98     	ldr	x24, [x20, #0x10]
    16b4: f9400e97     	ldr	x23, [x20, #0x18]
    16b8: f9401296     	ldr	x22, [x20, #0x20]
    16bc: f9401695     	ldr	x21, [x20, #0x28]
    16c0: b50001fc     	cbnz	x28, 0x16fc <label_138>
    16c4: f9401854     	ldr	x20, [x2, #0x30]
    16c8: 8b140b5a     	add	x26, x26, x20, lsl #2
    16cc: 8b140b39     	add	x25, x25, x20, lsl #2
    16d0: 8b140b18     	add	x24, x24, x20, lsl #2
    16d4: 8b140af7     	add	x23, x23, x20, lsl #2
    16d8: 8b140ad6     	add	x22, x22, x20, lsl #2
    16dc: 8b140ab5     	add	x21, x21, x20, lsl #2
    16e0: 14000007     	b	0x16fc <label_138>

00000000000016e4 <label_137>:
    16e4: aa0003fa     	mov	x26, x0
    16e8: 8b150b59     	add	x25, x26, x21, lsl #2
    16ec: 8b150b38     	add	x24, x25, x21, lsl #2
    16f0: 8b150b17     	add	x23, x24, x21, lsl #2
    16f4: 8b150af6     	add	x22, x23, x21, lsl #2
    16f8: 8b150ad5     	add	x21, x22, x21, lsl #2

00000000000016fc <label_138>:
    16fc: f100137f     	cmp	x27, #0x4
    1700: 540013ab     	b.lt	0x1974 <label_141>
    1704: 3dc00340     	ldr	q0, [x26]
    1708: 3dc00321     	ldr	q1, [x25]
    170c: f100237f     	cmp	x27, #0x8
    1710: 3dc00302     	ldr	q2, [x24]
    1714: 3dc002e3     	ldr	q3, [x23]
    1718: 3dc002c4     	ldr	q4, [x22]
    171c: 3dc002a5     	ldr	q5, [x21]
    1720: 3dc00146     	ldr	q6, [x10]
    1724: 3dc00547     	ldr	q7, [x10, #0x10]
    1728: 3dc00948     	ldr	q8, [x10, #0x20]
    172c: 3dc00d49     	ldr	q9, [x10, #0x30]
    1730: 3dc0114a     	ldr	q10, [x10, #0x40]
    1734: 3dc0154b     	ldr	q11, [x10, #0x50]
    1738: 3dc0194c     	ldr	q12, [x10, #0x60]
    173c: 3dc01d4d     	ldr	q13, [x10, #0x70]
    1740: 540009eb     	b.lt	0x187c <label_140>

0000000000001744 <label_139>:
    1744: 4f8010d4     	fmla	v20.4s, v6.4s, v0.s[0]
    1748: 4f8110d6     	fmla	v22.4s, v6.4s, v1.s[0]
    174c: d100137b     	sub	x27, x27, #0x4
    1750: 9100435a     	add	x26, x26, #0x10
    1754: 4f8210d8     	fmla	v24.4s, v6.4s, v2.s[0]
    1758: 4f8310da     	fmla	v26.4s, v6.4s, v3.s[0]
    175c: 91004339     	add	x25, x25, #0x10
    1760: 91004318     	add	x24, x24, #0x10
    1764: 4f8410dc     	fmla	v28.4s, v6.4s, v4.s[0]
    1768: 4f8510de     	fmla	v30.4s, v6.4s, v5.s[0]
    176c: 910042f7     	add	x23, x23, #0x10
    1770: 910042d6     	add	x22, x22, #0x10
    1774: 4f8010f5     	fmla	v21.4s, v7.4s, v0.s[0]
    1778: 4f8110f7     	fmla	v23.4s, v7.4s, v1.s[0]
    177c: 910042b5     	add	x21, x21, #0x10
    1780: f100237f     	cmp	x27, #0x8
    1784: 4f8210f9     	fmla	v25.4s, v7.4s, v2.s[0]
    1788: 4f8310fb     	fmla	v27.4s, v7.4s, v3.s[0]
    178c: 9102014a     	add	x10, x10, #0x80
    1790: f9804340     	prfm	pldl1keep, [x26, #0x80]
    1794: 3dc00146     	ldr	q6, [x10]
    1798: 4f8410fd     	fmla	v29.4s, v7.4s, v4.s[0]
    179c: 4f8510ff     	fmla	v31.4s, v7.4s, v5.s[0]
    17a0: 3dc00547     	ldr	q7, [x10, #0x10]
    17a4: 4fa01114     	fmla	v20.4s, v8.4s, v0.s[1]
    17a8: 4fa11116     	fmla	v22.4s, v8.4s, v1.s[1]
    17ac: f9804320     	prfm	pldl1keep, [x25, #0x80]
    17b0: f9804300     	prfm	pldl1keep, [x24, #0x80]
    17b4: 4fa21118     	fmla	v24.4s, v8.4s, v2.s[1]
    17b8: 4fa3111a     	fmla	v26.4s, v8.4s, v3.s[1]
    17bc: f98042e0     	prfm	pldl1keep, [x23, #0x80]
    17c0: f98042c0     	prfm	pldl1keep, [x22, #0x80]
    17c4: 4fa4111c     	fmla	v28.4s, v8.4s, v4.s[1]
    17c8: 4fa5111e     	fmla	v30.4s, v8.4s, v5.s[1]
    17cc: 3dc00948     	ldr	q8, [x10, #0x20]
    17d0: f98042a0     	prfm	pldl1keep, [x21, #0x80]
    17d4: 4fa01135     	fmla	v21.4s, v9.4s, v0.s[1]
    17d8: 4fa11137     	fmla	v23.4s, v9.4s, v1.s[1]
    17dc: 4fa21139     	fmla	v25.4s, v9.4s, v2.s[1]
    17e0: 4fa3113b     	fmla	v27.4s, v9.4s, v3.s[1]
    17e4: 4fa4113d     	fmla	v29.4s, v9.4s, v4.s[1]
    17e8: 4fa5113f     	fmla	v31.4s, v9.4s, v5.s[1]
    17ec: 3dc00d49     	ldr	q9, [x10, #0x30]
    17f0: 4f801954     	fmla	v20.4s, v10.4s, v0.s[2]
    17f4: 4f811956     	fmla	v22.4s, v10.4s, v1.s[2]
    17f8: 4f821958     	fmla	v24.4s, v10.4s, v2.s[2]
    17fc: 4f83195a     	fmla	v26.4s, v10.4s, v3.s[2]
    1800: 4f84195c     	fmla	v28.4s, v10.4s, v4.s[2]
    1804: 4f85195e     	fmla	v30.4s, v10.4s, v5.s[2]
    1808: 3dc0114a     	ldr	q10, [x10, #0x40]
    180c: 4f801975     	fmla	v21.4s, v11.4s, v0.s[2]
    1810: 4f811977     	fmla	v23.4s, v11.4s, v1.s[2]
    1814: 4f821979     	fmla	v25.4s, v11.4s, v2.s[2]
    1818: 4f83197b     	fmla	v27.4s, v11.4s, v3.s[2]
    181c: 4f84197d     	fmla	v29.4s, v11.4s, v4.s[2]
    1820: 4f85197f     	fmla	v31.4s, v11.4s, v5.s[2]
    1824: 3dc0154b     	ldr	q11, [x10, #0x50]
    1828: 4fa01994     	fmla	v20.4s, v12.4s, v0.s[3]
    182c: 4fa11996     	fmla	v22.4s, v12.4s, v1.s[3]
    1830: 4fa21998     	fmla	v24.4s, v12.4s, v2.s[3]
    1834: 4fa3199a     	fmla	v26.4s, v12.4s, v3.s[3]
    1838: 4fa4199c     	fmla	v28.4s, v12.4s, v4.s[3]
    183c: 4fa5199e     	fmla	v30.4s, v12.4s, v5.s[3]
    1840: 3dc0194c     	ldr	q12, [x10, #0x60]
    1844: 4fa019b5     	fmla	v21.4s, v13.4s, v0.s[3]
    1848: 3dc00340     	ldr	q0, [x26]
    184c: 4fa119b7     	fmla	v23.4s, v13.4s, v1.s[3]
    1850: 3dc00321     	ldr	q1, [x25]
    1854: 4fa219b9     	fmla	v25.4s, v13.4s, v2.s[3]
    1858: 3dc00302     	ldr	q2, [x24]
    185c: 4fa319bb     	fmla	v27.4s, v13.4s, v3.s[3]
    1860: 3dc002e3     	ldr	q3, [x23]
    1864: 4fa419bd     	fmla	v29.4s, v13.4s, v4.s[3]
    1868: 3dc002c4     	ldr	q4, [x22]
    186c: 4fa519bf     	fmla	v31.4s, v13.4s, v5.s[3]
    1870: 3dc002a5     	ldr	q5, [x21]
    1874: 3dc01d4d     	ldr	q13, [x10, #0x70]
    1878: 54fff66a     	b.ge	0x1744 <label_139>

000000000000187c <label_140>:
    187c: 4f8010d4     	fmla	v20.4s, v6.4s, v0.s[0]
    1880: 4f8110d6     	fmla	v22.4s, v6.4s, v1.s[0]
    1884: 9100435a     	add	x26, x26, #0x10
    1888: 91004339     	add	x25, x25, #0x10
    188c: 4f8210d8     	fmla	v24.4s, v6.4s, v2.s[0]
    1890: 4f8310da     	fmla	v26.4s, v6.4s, v3.s[0]
    1894: 91004318     	add	x24, x24, #0x10
    1898: 910042f7     	add	x23, x23, #0x10
    189c: 4f8410dc     	fmla	v28.4s, v6.4s, v4.s[0]
    18a0: 4f8510de     	fmla	v30.4s, v6.4s, v5.s[0]
    18a4: 910042d6     	add	x22, x22, #0x10
    18a8: 910042b5     	add	x21, x21, #0x10
    18ac: 4f8010f5     	fmla	v21.4s, v7.4s, v0.s[0]
    18b0: 4f8110f7     	fmla	v23.4s, v7.4s, v1.s[0]
    18b4: d100137b     	sub	x27, x27, #0x4
    18b8: f9804340     	prfm	pldl1keep, [x26, #0x80]
    18bc: 4f8210f9     	fmla	v25.4s, v7.4s, v2.s[0]
    18c0: 4f8310fb     	fmla	v27.4s, v7.4s, v3.s[0]
    18c4: f9804320     	prfm	pldl1keep, [x25, #0x80]
    18c8: f9804300     	prfm	pldl1keep, [x24, #0x80]
    18cc: 4f8410fd     	fmla	v29.4s, v7.4s, v4.s[0]
    18d0: 4f8510ff     	fmla	v31.4s, v7.4s, v5.s[0]
    18d4: f98042e0     	prfm	pldl1keep, [x23, #0x80]
    18d8: f98042c0     	prfm	pldl1keep, [x22, #0x80]
    18dc: 4fa01114     	fmla	v20.4s, v8.4s, v0.s[1]
    18e0: 4fa11116     	fmla	v22.4s, v8.4s, v1.s[1]
    18e4: f98042a0     	prfm	pldl1keep, [x21, #0x80]
    18e8: 9102014a     	add	x10, x10, #0x80
    18ec: 4fa21118     	fmla	v24.4s, v8.4s, v2.s[1]
    18f0: 4fa3111a     	fmla	v26.4s, v8.4s, v3.s[1]
    18f4: 4fa4111c     	fmla	v28.4s, v8.4s, v4.s[1]
    18f8: 4fa5111e     	fmla	v30.4s, v8.4s, v5.s[1]
    18fc: 4fa01135     	fmla	v21.4s, v9.4s, v0.s[1]
    1900: 4fa11137     	fmla	v23.4s, v9.4s, v1.s[1]
    1904: 4fa21139     	fmla	v25.4s, v9.4s, v2.s[1]
    1908: 4fa3113b     	fmla	v27.4s, v9.4s, v3.s[1]
    190c: 4fa4113d     	fmla	v29.4s, v9.4s, v4.s[1]
    1910: 4fa5113f     	fmla	v31.4s, v9.4s, v5.s[1]
    1914: 4f801954     	fmla	v20.4s, v10.4s, v0.s[2]
    1918: 4f811956     	fmla	v22.4s, v10.4s, v1.s[2]
    191c: 4f821958     	fmla	v24.4s, v10.4s, v2.s[2]
    1920: 4f83195a     	fmla	v26.4s, v10.4s, v3.s[2]
    1924: 4f84195c     	fmla	v28.4s, v10.4s, v4.s[2]
    1928: 4f85195e     	fmla	v30.4s, v10.4s, v5.s[2]
    192c: 4f801975     	fmla	v21.4s, v11.4s, v0.s[2]
    1930: 4f811977     	fmla	v23.4s, v11.4s, v1.s[2]
    1934: 4f821979     	fmla	v25.4s, v11.4s, v2.s[2]
    1938: 4f83197b     	fmla	v27.4s, v11.4s, v3.s[2]
    193c: 4f84197d     	fmla	v29.4s, v11.4s, v4.s[2]
    1940: 4f85197f     	fmla	v31.4s, v11.4s, v5.s[2]
    1944: 4fa01994     	fmla	v20.4s, v12.4s, v0.s[3]
    1948: 4fa11996     	fmla	v22.4s, v12.4s, v1.s[3]
    194c: 4fa21998     	fmla	v24.4s, v12.4s, v2.s[3]
    1950: 4fa3199a     	fmla	v26.4s, v12.4s, v3.s[3]
    1954: 4fa4199c     	fmla	v28.4s, v12.4s, v4.s[3]
    1958: 4fa5199e     	fmla	v30.4s, v12.4s, v5.s[3]
    195c: 4fa019b5     	fmla	v21.4s, v13.4s, v0.s[3]
    1960: 4fa119b7     	fmla	v23.4s, v13.4s, v1.s[3]
    1964: 4fa219b9     	fmla	v25.4s, v13.4s, v2.s[3]
    1968: 4fa319bb     	fmla	v27.4s, v13.4s, v3.s[3]
    196c: 4fa419bd     	fmla	v29.4s, v13.4s, v4.s[3]
    1970: 4fa519bf     	fmla	v31.4s, v13.4s, v5.s[3]

0000000000001974 <label_141>:
    1974: b400031b     	cbz	x27, 0x19d4 <label_143>

0000000000001978 <label_142>:
    1978: bc404740     	ldr	s0, [x26], #0x4
    197c: bc404721     	ldr	s1, [x25], #0x4
    1980: d100077b     	sub	x27, x27, #0x1
    1984: bc404702     	ldr	s2, [x24], #0x4
    1988: bc4046e3     	ldr	s3, [x23], #0x4
    198c: bc4046c4     	ldr	s4, [x22], #0x4
    1990: bc4046a5     	ldr	s5, [x21], #0x4
    1994: 3dc0014e     	ldr	q14, [x10]
    1998: 3dc0054f     	ldr	q15, [x10, #0x10]
    199c: 9100814a     	add	x10, x10, #0x20
    19a0: 4f8011d4     	fmla	v20.4s, v14.4s, v0.s[0]
    19a4: 4f8111d6     	fmla	v22.4s, v14.4s, v1.s[0]
    19a8: 4f8211d8     	fmla	v24.4s, v14.4s, v2.s[0]
    19ac: 4f8311da     	fmla	v26.4s, v14.4s, v3.s[0]
    19b0: 4f8411dc     	fmla	v28.4s, v14.4s, v4.s[0]
    19b4: 4f8511de     	fmla	v30.4s, v14.4s, v5.s[0]
    19b8: 4f8011f5     	fmla	v21.4s, v15.4s, v0.s[0]
    19bc: 4f8111f7     	fmla	v23.4s, v15.4s, v1.s[0]
    19c0: 4f8211f9     	fmla	v25.4s, v15.4s, v2.s[0]
    19c4: 4f8311fb     	fmla	v27.4s, v15.4s, v3.s[0]
    19c8: 4f8411fd     	fmla	v29.4s, v15.4s, v4.s[0]
    19cc: 4f8511ff     	fmla	v31.4s, v15.4s, v5.s[0]
    19d0: b5fffd5b     	cbnz	x27, 0x1978 <label_142>

00000000000019d4 <label_143>:
    19d4: b9400854     	ldr	w20, [x2, #0x8]
    19d8: 9100079c     	add	x28, x28, #0x1
    19dc: eb14039f     	cmp	x28, x20
    19e0: 54ffe581     	b.ne	0x1690 <label_136>
    19e4: f9401454     	ldr	x20, [x2, #0x28]
    19e8: f9800130     	prfm	pstl1keep, [x9]
    19ec: 8b14093a     	add	x26, x9, x20, lsl #2
    19f0: f9800350     	prfm	pstl1keep, [x26]
    19f4: 8b140b59     	add	x25, x26, x20, lsl #2
    19f8: f9800330     	prfm	pstl1keep, [x25]
    19fc: 8b140b38     	add	x24, x25, x20, lsl #2
    1a00: f9800310     	prfm	pstl1keep, [x24]
    1a04: 8b140b17     	add	x23, x24, x20, lsl #2
    1a08: 8b140af6     	add	x22, x23, x20, lsl #2
    1a0c: f98002f0     	prfm	pstl1keep, [x23]
    1a10: f98002d0     	prfm	pstl1keep, [x22]
    1a14: 360803a3     	tbz	w3, #0x1, 0x1a88 <label_144>
    1a18: 91000055     	add	x21, x2, #0x0
    1a1c: 91001054     	add	x20, x2, #0x4
    1a20: 4d40cab1     	ld1r	{ v17.4s }, [x21]
    1a24: 4d40ca90     	ld1r	{ v16.4s }, [x20]
    1a28: 4eb1f694     	fmin	v20.4s, v20.4s, v17.4s
    1a2c: 4eb1f6b5     	fmin	v21.4s, v21.4s, v17.4s
    1a30: 4eb1f6d6     	fmin	v22.4s, v22.4s, v17.4s
    1a34: 4eb1f6f7     	fmin	v23.4s, v23.4s, v17.4s
    1a38: 4eb1f718     	fmin	v24.4s, v24.4s, v17.4s
    1a3c: 4eb1f739     	fmin	v25.4s, v25.4s, v17.4s
    1a40: 4eb1f75a     	fmin	v26.4s, v26.4s, v17.4s
    1a44: 4eb1f77b     	fmin	v27.4s, v27.4s, v17.4s
    1a48: 4eb1f79c     	fmin	v28.4s, v28.4s, v17.4s
    1a4c: 4eb1f7bd     	fmin	v29.4s, v29.4s, v17.4s
    1a50: 4eb1f7de     	fmin	v30.4s, v30.4s, v17.4s
    1a54: 4eb1f7ff     	fmin	v31.4s, v31.4s, v17.4s
    1a58: 4e30f694     	fmax	v20.4s, v20.4s, v16.4s
    1a5c: 4e30f6b5     	fmax	v21.4s, v21.4s, v16.4s
    1a60: 4e30f6d6     	fmax	v22.4s, v22.4s, v16.4s
    1a64: 4e30f6f7     	fmax	v23.4s, v23.4s, v16.4s
    1a68: 4e30f718     	fmax	v24.4s, v24.4s, v16.4s
    1a6c: 4e30f739     	fmax	v25.4s, v25.4s, v16.4s
    1a70: 4e30f75a     	fmax	v26.4s, v26.4s, v16.4s
    1a74: 4e30f77b     	fmax	v27.4s, v27.4s, v16.4s
    1a78: 4e30f79c     	fmax	v28.4s, v28.4s, v16.4s
    1a7c: 4e30f7bd     	fmax	v29.4s, v29.4s, v16.4s
    1a80: 4e30f7de     	fmax	v30.4s, v30.4s, v16.4s
    1a84: 4e30f7ff     	fmax	v31.4s, v31.4s, v16.4s

0000000000001a88 <label_144>:
    1a88: f100217f     	cmp	x11, #0x8
    1a8c: 540006aa     	b.ge	0x1b60 <label_149>
    1a90: 361003cb     	tbz	w11, #0x2, 0x1b08 <label_146>
    1a94: 4c9f7934     	st1	{ v20.4s }, [x9], #16
    1a98: 4c9f7b56     	st1	{ v22.4s }, [x26], #16
    1a9c: 4c9f7b38     	st1	{ v24.4s }, [x25], #16
    1aa0: 4c9f7b1a     	st1	{ v26.4s }, [x24], #16
    1aa4: 4c9f7afc     	st1	{ v28.4s }, [x23], #16
    1aa8: 4c9f7ade     	st1	{ v30.4s }, [x22], #16
    1aac: 360801eb     	tbz	w11, #0x1, 0x1ae8 <label_145>
    1ab0: fc008535     	str	d21, [x9], #0x8
    1ab4: fc008757     	str	d23, [x26], #0x8
    1ab8: fc008739     	str	d25, [x25], #0x8
    1abc: fc00871b     	str	d27, [x24], #0x8
    1ac0: fc0086fd     	str	d29, [x23], #0x8
    1ac4: fc0086df     	str	d31, [x22], #0x8
    1ac8: 360004ab     	tbz	w11, #0x0, 0x1b5c <label_148>
    1acc: 4d008135     	st1	{ v21.s }[2], [x9]
    1ad0: 4d008357     	st1	{ v23.s }[2], [x26]
    1ad4: 4d008339     	st1	{ v25.s }[2], [x25]
    1ad8: 4d00831b     	st1	{ v27.s }[2], [x24]
    1adc: 4d0082fd     	st1	{ v29.s }[2], [x23]
    1ae0: 4d0082df     	st1	{ v31.s }[2], [x22]
    1ae4: 1400001e     	b	0x1b5c <label_148>

0000000000001ae8 <label_145>:
    1ae8: 360003ab     	tbz	w11, #0x0, 0x1b5c <label_148>
    1aec: bd000135     	str	s21, [x9]
    1af0: bd000357     	str	s23, [x26]
    1af4: bd000339     	str	s25, [x25]
    1af8: bd00031b     	str	s27, [x24]
    1afc: bd0002fd     	str	s29, [x23]
    1b00: bd0002df     	str	s31, [x22]
    1b04: 14000016     	b	0x1b5c <label_148>

0000000000001b08 <label_146>:
    1b08: 360801eb     	tbz	w11, #0x1, 0x1b44 <label_147>
    1b0c: fc008534     	str	d20, [x9], #0x8
    1b10: fc008756     	str	d22, [x26], #0x8
    1b14: fc008738     	str	d24, [x25], #0x8
    1b18: fc00871a     	str	d26, [x24], #0x8
    1b1c: fc0086fc     	str	d28, [x23], #0x8
    1b20: fc0086de     	str	d30, [x22], #0x8
    1b24: 360001cb     	tbz	w11, #0x0, 0x1b5c <label_148>
    1b28: 4d008134     	st1	{ v20.s }[2], [x9]
    1b2c: 4d008356     	st1	{ v22.s }[2], [x26]
    1b30: 4d008338     	st1	{ v24.s }[2], [x25]
    1b34: 4d00831a     	st1	{ v26.s }[2], [x24]
    1b38: 4d0082fc     	st1	{ v28.s }[2], [x23]
    1b3c: 4d0082de     	st1	{ v30.s }[2], [x22]
    1b40: 14000007     	b	0x1b5c <label_148>

0000000000001b44 <label_147>:
    1b44: bd000134     	str	s20, [x9]
    1b48: bd000356     	str	s22, [x26]
    1b4c: bd000338     	str	s24, [x25]
    1b50: bd00031a     	str	s26, [x24]
    1b54: bd0002fc     	str	s28, [x23]
    1b58: bd0002de     	str	s30, [x22]

0000000000001b5c <label_148>:
    1b5c: 1400000e     	b	0x1b94 <label_150>

0000000000001b60 <label_149>:
    1b60: 3d800134     	str	q20, [x9]
    1b64: 3d800535     	str	q21, [x9, #0x10]
    1b68: 91008129     	add	x9, x9, #0x20
    1b6c: 3d800356     	str	q22, [x26]
    1b70: 3d800757     	str	q23, [x26, #0x10]
    1b74: 3d800338     	str	q24, [x25]
    1b78: 3d800739     	str	q25, [x25, #0x10]
    1b7c: 3d80031a     	str	q26, [x24]
    1b80: 3d80071b     	str	q27, [x24, #0x10]
    1b84: 3d8002fc     	str	q28, [x23]
    1b88: 3d8006fd     	str	q29, [x23, #0x10]
    1b8c: 3d8002de     	str	q30, [x22]
    1b90: 3d8006df     	str	q31, [x22, #0x10]

0000000000001b94 <label_150>:
    1b94: f100216b     	subs	x11, x11, #0x8
    1b98: 54ffca6c     	b.gt	0x14e4 <label_127>
    1b9c: f1001821     	subs	x1, x1, #0x6
    1ba0: 54000120     	b.eq	0x1bc4 <label_152>
    1ba4: f9401c55     	ldr	x21, [x2, #0x38]
    1ba8: 36180083     	tbz	w3, #0x3, 0x1bb8 <label_151>
    1bac: 91001ab5     	add	x21, x21, #0x6
    1bb0: f9001c55     	str	x21, [x2, #0x38]
    1bb4: 17fff91c     	b	0x24 <label_1>

0000000000001bb8 <label_151>:
    1bb8: d2800314     	mov	x20, #0x18              // =24
    1bbc: 9b150280     	madd	x0, x20, x21, x0
    1bc0: 17fff919     	b	0x24 <label_1>

0000000000001bc4 <label_152>:
    1bc4: a9415ff6     	ldp	x22, x23, [sp, #0x10]
    1bc8: a94267f8     	ldp	x24, x25, [sp, #0x20]
    1bcc: a9436ffa     	ldp	x26, x27, [sp, #0x30]
    1bd0: f94023fc     	ldr	x28, [sp, #0x40]
    1bd4: 6d44afea     	ldp	d10, d11, [sp, #0x48]
    1bd8: 6d45b7ec     	ldp	d12, d13, [sp, #0x58]
    1bdc: 6d46bfee     	ldp	d14, d15, [sp, #0x68]
    1be0: 6d47a7e8     	ldp	d8, d9, [sp, #0x78]
    1be4: a8c957f4     	ldp	x20, x21, [sp], #0x90
    1be8: d65f03c0     	ret
