
/tmp/acl.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <kai_kernel_matmul_clamp_f32_f32_f32p4vlx1b_6x4vl_sve_mla>:
       0: a9b757f4     	stp	x20, x21, [sp, #-0x90]!
       4: a9015ff6     	stp	x22, x23, [sp, #0x10]
       8: a90267f8     	stp	x24, x25, [sp, #0x20]
       c: a9036ffa     	stp	x26, x27, [sp, #0x30]
      10: f90023fc     	str	x28, [sp, #0x40]
      14: 6d04a7e8     	stp	d8, d9, [sp, #0x48]
      18: 6d05afea     	stp	d10, d11, [sp, #0x58]
      1c: 6d06b7ec     	stp	d12, d13, [sp, #0x68]
      20: 6d07bfee     	stp	d14, d15, [sp, #0x78]
      24: 2518e3e5     	ptrue	p5.b

0000000000000028 <label_1>:
      28: f100183f     	cmp	x1, #0x6
      2c: 5400b0ea     	b.ge	0x1648 <label_66>
      30: f100103f     	cmp	x1, #0x4
      34: 54007d6c     	b.gt	0xfe0 <label_53>
      38: 54005200     	b.eq	0xa78 <label_40>
      3c: f100083f     	cmp	x1, #0x2
      40: 54002e8c     	b.gt	0x610 <label_27>
      44: 54001320     	b.eq	0x2a8 <label_14>
      48: f9400c4b     	ldr	x11, [x2, #0x18]
      4c: f940104a     	ldr	x10, [x2, #0x20]
      50: f9402049     	ldr	x9, [x2, #0x40]

0000000000000054 <label_2>:
      54: d2800014     	mov	x20, #0x0               // =0
      58: 25ab1684     	whilelt	p4.s, x20, x11
      5c: 04b0e3f4     	incw	x20
      60: 25ab1683     	whilelt	p3.s, x20, x11
      64: 04b0e3f4     	incw	x20
      68: 25ab1682     	whilelt	p2.s, x20, x11
      6c: 04b0e3f4     	incw	x20
      70: 25ab1681     	whilelt	p1.s, x20, x11
      74: b40000ea     	cbz	x10, 0x90 <label_3>
      78: a540b548     	ld1w	{ z8.s }, p5/z, [x10]
      7c: a541b549     	ld1w	{ z9.s }, p5/z, [x10, #0x1, mul vl]
      80: a542b54a     	ld1w	{ z10.s }, p5/z, [x10, #0x2, mul vl]
      84: a543b54b     	ld1w	{ z11.s }, p5/z, [x10, #0x3, mul vl]
      88: 042a508a     	addvl	x10, x10, #0x4
      8c: 1400000b     	b	0xb8 <label_5>

0000000000000090 <label_3>:
      90: 360000c3     	tbz	w3, #0x0, 0xa8 <label_4>
      94: a540b128     	ld1w	{ z8.s }, p4/z, [x9]
      98: a541ad29     	ld1w	{ z9.s }, p3/z, [x9, #0x1, mul vl]
      9c: a542a92a     	ld1w	{ z10.s }, p2/z, [x9, #0x2, mul vl]
      a0: a543a52b     	ld1w	{ z11.s }, p1/z, [x9, #0x3, mul vl]
      a4: 14000005     	b	0xb8 <label_5>

00000000000000a8 <label_4>:
      a8: 2538c008     	mov	z8.b, #0x0              // =0
      ac: 2538c009     	mov	z9.b, #0x0              // =0
      b0: 2538c00a     	mov	z10.b, #0x0             // =0
      b4: 2538c00b     	mov	z11.b, #0x0             // =0

00000000000000b8 <label_5>:
      b8: d280001c     	mov	x28, #0x0               // =0

00000000000000bc <label_6>:
      bc: f9400854     	ldr	x20, [x2, #0x10]
      c0: f9401c55     	ldr	x21, [x2, #0x38]
      c4: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
      c8: 36180103     	tbz	w3, #0x3, 0xe8 <label_7>
      cc: f87c7814     	ldr	x20, [x0, x28, lsl #3]
      d0: 8b150e94     	add	x20, x20, x21, lsl #3
      d4: f940029a     	ldr	x26, [x20]
      d8: b50000bc     	cbnz	x28, 0xec <label_8>
      dc: f9401854     	ldr	x20, [x2, #0x30]
      e0: 8b140b5a     	add	x26, x26, x20, lsl #2
      e4: 14000002     	b	0xec <label_8>

00000000000000e8 <label_7>:
      e8: aa0003fa     	mov	x26, x0

00000000000000ec <label_8>:
      ec: f100137f     	cmp	x27, #0x4
      f0: 5400050d     	b.le	0x190 <label_10>

00000000000000f4 <label_9>:
      f4: 25bb17e0     	whilelt	p0.s, xzr, x27
      f8: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
      fc: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     100: d100137b     	sub	x27, x27, #0x4
     104: f100137f     	cmp	x27, #0x4
     108: a5002340     	ld1rqw	{ z0.s }, p0/z, [x26]
     10c: 9100435a     	add	x26, x26, #0x10
     110: 64a000c8     	fmla	z8.s, z6.s, z0.s[0]
     114: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     118: 64a000e9     	fmla	z9.s, z7.s, z0.s[0]
     11c: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     120: 64a000ca     	fmla	z10.s, z6.s, z0.s[0]
     124: a544b546     	ld1w	{ z6.s }, p5/z, [x10, #0x4, mul vl]
     128: 64a000eb     	fmla	z11.s, z7.s, z0.s[0]
     12c: a545b547     	ld1w	{ z7.s }, p5/z, [x10, #0x5, mul vl]
     130: 64a800c8     	fmla	z8.s, z6.s, z0.s[1]
     134: a546b546     	ld1w	{ z6.s }, p5/z, [x10, #0x6, mul vl]
     138: 64a800e9     	fmla	z9.s, z7.s, z0.s[1]
     13c: a547b547     	ld1w	{ z7.s }, p5/z, [x10, #0x7, mul vl]
     140: 042a520a     	addvl	x10, x10, #0x10
     144: 64a800ca     	fmla	z10.s, z6.s, z0.s[1]
     148: 64a800eb     	fmla	z11.s, z7.s, z0.s[1]
     14c: a548b546     	ld1w	{ z6.s }, p5/z, [x10, #-0x8, mul vl]
     150: a549b547     	ld1w	{ z7.s }, p5/z, [x10, #-0x7, mul vl]
     154: 64b000c8     	fmla	z8.s, z6.s, z0.s[2]
     158: a54ab546     	ld1w	{ z6.s }, p5/z, [x10, #-0x6, mul vl]
     15c: 64b000e9     	fmla	z9.s, z7.s, z0.s[2]
     160: a54bb547     	ld1w	{ z7.s }, p5/z, [x10, #-0x5, mul vl]
     164: 64b000ca     	fmla	z10.s, z6.s, z0.s[2]
     168: a54cb546     	ld1w	{ z6.s }, p5/z, [x10, #-0x4, mul vl]
     16c: 64b000eb     	fmla	z11.s, z7.s, z0.s[2]
     170: a54db547     	ld1w	{ z7.s }, p5/z, [x10, #-0x3, mul vl]
     174: 64b800c8     	fmla	z8.s, z6.s, z0.s[3]
     178: a54eb546     	ld1w	{ z6.s }, p5/z, [x10, #-0x2, mul vl]
     17c: 64b800e9     	fmla	z9.s, z7.s, z0.s[3]
     180: a54fb547     	ld1w	{ z7.s }, p5/z, [x10, #-0x1, mul vl]
     184: 64b800ca     	fmla	z10.s, z6.s, z0.s[3]
     188: 64b800eb     	fmla	z11.s, z7.s, z0.s[3]
     18c: 54fffb4c     	b.gt	0xf4 <label_9>

0000000000000190 <label_10>:
     190: 25bb17e0     	whilelt	p0.s, xzr, x27
     194: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     198: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     19c: f100077b     	subs	x27, x27, #0x1
     1a0: a5002340     	ld1rqw	{ z0.s }, p0/z, [x26]
     1a4: 64a000c8     	fmla	z8.s, z6.s, z0.s[0]
     1a8: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     1ac: 64a000e9     	fmla	z9.s, z7.s, z0.s[0]
     1b0: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     1b4: 042a508a     	addvl	x10, x10, #0x4
     1b8: 64a000ca     	fmla	z10.s, z6.s, z0.s[0]
     1bc: 64a000eb     	fmla	z11.s, z7.s, z0.s[0]
     1c0: 5400040d     	b.le	0x240 <label_11>
     1c4: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     1c8: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     1cc: f100077b     	subs	x27, x27, #0x1
     1d0: 64a800c8     	fmla	z8.s, z6.s, z0.s[1]
     1d4: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     1d8: 64a800e9     	fmla	z9.s, z7.s, z0.s[1]
     1dc: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     1e0: 042a508a     	addvl	x10, x10, #0x4
     1e4: 64a800ca     	fmla	z10.s, z6.s, z0.s[1]
     1e8: 64a800eb     	fmla	z11.s, z7.s, z0.s[1]
     1ec: 540002ad     	b.le	0x240 <label_11>
     1f0: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     1f4: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     1f8: f100077b     	subs	x27, x27, #0x1
     1fc: 64b000c8     	fmla	z8.s, z6.s, z0.s[2]
     200: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     204: 64b000e9     	fmla	z9.s, z7.s, z0.s[2]
     208: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     20c: 042a508a     	addvl	x10, x10, #0x4
     210: 64b000ca     	fmla	z10.s, z6.s, z0.s[2]
     214: 64b000eb     	fmla	z11.s, z7.s, z0.s[2]
     218: 5400014d     	b.le	0x240 <label_11>
     21c: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     220: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     224: 64b800c8     	fmla	z8.s, z6.s, z0.s[3]
     228: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     22c: 64b800e9     	fmla	z9.s, z7.s, z0.s[3]
     230: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     234: 042a508a     	addvl	x10, x10, #0x4
     238: 64b800ca     	fmla	z10.s, z6.s, z0.s[3]
     23c: 64b800eb     	fmla	z11.s, z7.s, z0.s[3]

0000000000000240 <label_11>:
     240: b9400854     	ldr	w20, [x2, #0x8]
     244: 9100079c     	add	x28, x28, #0x1
     248: eb14039f     	cmp	x28, x20
     24c: 54fff381     	b.ne	0xbc <label_6>
     250: 360801a3     	tbz	w3, #0x1, 0x284 <label_12>
     254: 91000055     	add	x21, x2, #0x0
     258: 91001054     	add	x20, x2, #0x4
     25c: 8540d6b1     	ld1rw	{ z17.s }, p5/z, [x21]
     260: 8540d690     	ld1rw	{ z16.s }, p5/z, [x20]
     264: 65879628     	fmin	z8.s, p5/m, z8.s, z17.s
     268: 65879629     	fmin	z9.s, p5/m, z9.s, z17.s
     26c: 6587962a     	fmin	z10.s, p5/m, z10.s, z17.s
     270: 6587962b     	fmin	z11.s, p5/m, z11.s, z17.s
     274: 65869608     	fmax	z8.s, p5/m, z8.s, z16.s
     278: 65869609     	fmax	z9.s, p5/m, z9.s, z16.s
     27c: 6586960a     	fmax	z10.s, p5/m, z10.s, z16.s
     280: 6586960b     	fmax	z11.s, p5/m, z11.s, z16.s

0000000000000284 <label_12>:
     284: e540f128     	st1w	{ z8.s }, p4, [x9]
     288: e541ed29     	st1w	{ z9.s }, p3, [x9, #0x1, mul vl]
     28c: e542e92a     	st1w	{ z10.s }, p2, [x9, #0x2, mul vl]
     290: e543e52b     	st1w	{ z11.s }, p1, [x9, #0x3, mul vl]
     294: 04295089     	addvl	x9, x9, #0x4
     298: 04b3e7eb     	decw	x11, all, mul #0x4
     29c: eb1f017f     	cmp	x11, xzr
     2a0: 54ffedac     	b.gt	0x54 <label_2>
     2a4: 140006d0     	b	0x1de4 <label_80>

00000000000002a8 <label_14>:
     2a8: f9400c4b     	ldr	x11, [x2, #0x18]
     2ac: f940104a     	ldr	x10, [x2, #0x20]
     2b0: f9402049     	ldr	x9, [x2, #0x40]

00000000000002b4 <label_15>:
     2b4: d2800014     	mov	x20, #0x0               // =0
     2b8: 25ab1684     	whilelt	p4.s, x20, x11
     2bc: 04b0e3f4     	incw	x20
     2c0: 25ab1683     	whilelt	p3.s, x20, x11
     2c4: 04b0e3f4     	incw	x20
     2c8: 25ab1682     	whilelt	p2.s, x20, x11
     2cc: 04b0e3f4     	incw	x20
     2d0: 25ab1681     	whilelt	p1.s, x20, x11
     2d4: b400016a     	cbz	x10, 0x300 <label_16>
     2d8: a540b548     	ld1w	{ z8.s }, p5/z, [x10]
     2dc: a541b549     	ld1w	{ z9.s }, p5/z, [x10, #0x1, mul vl]
     2e0: a542b54a     	ld1w	{ z10.s }, p5/z, [x10, #0x2, mul vl]
     2e4: a543b54b     	ld1w	{ z11.s }, p5/z, [x10, #0x3, mul vl]
     2e8: 042a508a     	addvl	x10, x10, #0x4
     2ec: 0468310c     	mov	z12.d, z8.d
     2f0: 0469312d     	mov	z13.d, z9.d
     2f4: 046a314e     	mov	z14.d, z10.d
     2f8: 046b316f     	mov	z15.d, z11.d
     2fc: 14000015     	b	0x350 <label_18>

0000000000000300 <label_16>:
     300: 36000183     	tbz	w3, #0x0, 0x330 <label_17>
     304: f9401454     	ldr	x20, [x2, #0x28]
     308: a540b128     	ld1w	{ z8.s }, p4/z, [x9]
     30c: a541ad29     	ld1w	{ z9.s }, p3/z, [x9, #0x1, mul vl]
     310: a542a92a     	ld1w	{ z10.s }, p2/z, [x9, #0x2, mul vl]
     314: a543a52b     	ld1w	{ z11.s }, p1/z, [x9, #0x3, mul vl]
     318: 8b140934     	add	x20, x9, x20, lsl #2
     31c: a540b28c     	ld1w	{ z12.s }, p4/z, [x20]
     320: a541ae8d     	ld1w	{ z13.s }, p3/z, [x20, #0x1, mul vl]
     324: a542aa8e     	ld1w	{ z14.s }, p2/z, [x20, #0x2, mul vl]
     328: a543a68f     	ld1w	{ z15.s }, p1/z, [x20, #0x3, mul vl]
     32c: 14000009     	b	0x350 <label_18>

0000000000000330 <label_17>:
     330: 2538c008     	mov	z8.b, #0x0              // =0
     334: 2538c009     	mov	z9.b, #0x0              // =0
     338: 2538c00a     	mov	z10.b, #0x0             // =0
     33c: 2538c00b     	mov	z11.b, #0x0             // =0
     340: 2538c00c     	mov	z12.b, #0x0             // =0
     344: 2538c00d     	mov	z13.b, #0x0             // =0
     348: 2538c00e     	mov	z14.b, #0x0             // =0
     34c: 2538c00f     	mov	z15.b, #0x0             // =0

0000000000000350 <label_18>:
     350: d280001c     	mov	x28, #0x0               // =0

0000000000000354 <label_19>:
     354: f9400854     	ldr	x20, [x2, #0x10]
     358: f9401c55     	ldr	x21, [x2, #0x38]
     35c: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
     360: 36180143     	tbz	w3, #0x3, 0x388 <label_20>
     364: f87c7814     	ldr	x20, [x0, x28, lsl #3]
     368: 8b150e94     	add	x20, x20, x21, lsl #3
     36c: f940029a     	ldr	x26, [x20]
     370: f9400699     	ldr	x25, [x20, #0x8]
     374: b50000fc     	cbnz	x28, 0x390 <label_21>
     378: f9401854     	ldr	x20, [x2, #0x30]
     37c: 8b140b5a     	add	x26, x26, x20, lsl #2
     380: 8b140b39     	add	x25, x25, x20, lsl #2
     384: 14000003     	b	0x390 <label_21>

0000000000000388 <label_20>:
     388: aa0003fa     	mov	x26, x0
     38c: 8b150b59     	add	x25, x26, x21, lsl #2

0000000000000390 <label_21>:
     390: f100137f     	cmp	x27, #0x4
     394: 5400074d     	b.le	0x47c <label_23>

0000000000000398 <label_22>:
     398: 25bb17e0     	whilelt	p0.s, xzr, x27
     39c: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     3a0: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     3a4: d100137b     	sub	x27, x27, #0x4
     3a8: f100137f     	cmp	x27, #0x4
     3ac: a5002340     	ld1rqw	{ z0.s }, p0/z, [x26]
     3b0: 9100435a     	add	x26, x26, #0x10
     3b4: a5002321     	ld1rqw	{ z1.s }, p0/z, [x25]
     3b8: 91004339     	add	x25, x25, #0x10
     3bc: 64a000c8     	fmla	z8.s, z6.s, z0.s[0]
     3c0: 64a100cc     	fmla	z12.s, z6.s, z1.s[0]
     3c4: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     3c8: 64a000e9     	fmla	z9.s, z7.s, z0.s[0]
     3cc: 64a100ed     	fmla	z13.s, z7.s, z1.s[0]
     3d0: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     3d4: 64a000ca     	fmla	z10.s, z6.s, z0.s[0]
     3d8: 64a100ce     	fmla	z14.s, z6.s, z1.s[0]
     3dc: a544b546     	ld1w	{ z6.s }, p5/z, [x10, #0x4, mul vl]
     3e0: 64a000eb     	fmla	z11.s, z7.s, z0.s[0]
     3e4: 64a100ef     	fmla	z15.s, z7.s, z1.s[0]
     3e8: a545b547     	ld1w	{ z7.s }, p5/z, [x10, #0x5, mul vl]
     3ec: 64a800c8     	fmla	z8.s, z6.s, z0.s[1]
     3f0: 64a900cc     	fmla	z12.s, z6.s, z1.s[1]
     3f4: a546b546     	ld1w	{ z6.s }, p5/z, [x10, #0x6, mul vl]
     3f8: 64a800e9     	fmla	z9.s, z7.s, z0.s[1]
     3fc: 64a900ed     	fmla	z13.s, z7.s, z1.s[1]
     400: a547b547     	ld1w	{ z7.s }, p5/z, [x10, #0x7, mul vl]
     404: 042a520a     	addvl	x10, x10, #0x10
     408: 64a800ca     	fmla	z10.s, z6.s, z0.s[1]
     40c: 64a900ce     	fmla	z14.s, z6.s, z1.s[1]
     410: 64a800eb     	fmla	z11.s, z7.s, z0.s[1]
     414: 64a900ef     	fmla	z15.s, z7.s, z1.s[1]
     418: a548b546     	ld1w	{ z6.s }, p5/z, [x10, #-0x8, mul vl]
     41c: a549b547     	ld1w	{ z7.s }, p5/z, [x10, #-0x7, mul vl]
     420: 64b000c8     	fmla	z8.s, z6.s, z0.s[2]
     424: 64b100cc     	fmla	z12.s, z6.s, z1.s[2]
     428: a54ab546     	ld1w	{ z6.s }, p5/z, [x10, #-0x6, mul vl]
     42c: 64b000e9     	fmla	z9.s, z7.s, z0.s[2]
     430: 64b100ed     	fmla	z13.s, z7.s, z1.s[2]
     434: a54bb547     	ld1w	{ z7.s }, p5/z, [x10, #-0x5, mul vl]
     438: 64b000ca     	fmla	z10.s, z6.s, z0.s[2]
     43c: 64b100ce     	fmla	z14.s, z6.s, z1.s[2]
     440: a54cb546     	ld1w	{ z6.s }, p5/z, [x10, #-0x4, mul vl]
     444: 64b000eb     	fmla	z11.s, z7.s, z0.s[2]
     448: 64b100ef     	fmla	z15.s, z7.s, z1.s[2]
     44c: a54db547     	ld1w	{ z7.s }, p5/z, [x10, #-0x3, mul vl]
     450: 64b800c8     	fmla	z8.s, z6.s, z0.s[3]
     454: 64b900cc     	fmla	z12.s, z6.s, z1.s[3]
     458: a54eb546     	ld1w	{ z6.s }, p5/z, [x10, #-0x2, mul vl]
     45c: 64b800e9     	fmla	z9.s, z7.s, z0.s[3]
     460: 64b900ed     	fmla	z13.s, z7.s, z1.s[3]
     464: a54fb547     	ld1w	{ z7.s }, p5/z, [x10, #-0x1, mul vl]
     468: 64b800ca     	fmla	z10.s, z6.s, z0.s[3]
     46c: 64b900ce     	fmla	z14.s, z6.s, z1.s[3]
     470: 64b800eb     	fmla	z11.s, z7.s, z0.s[3]
     474: 64b900ef     	fmla	z15.s, z7.s, z1.s[3]
     478: 54fff90c     	b.gt	0x398 <label_22>

000000000000047c <label_23>:
     47c: 25bb17e0     	whilelt	p0.s, xzr, x27
     480: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     484: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     488: f100077b     	subs	x27, x27, #0x1
     48c: a5002340     	ld1rqw	{ z0.s }, p0/z, [x26]
     490: a5002321     	ld1rqw	{ z1.s }, p0/z, [x25]
     494: 64a000c8     	fmla	z8.s, z6.s, z0.s[0]
     498: 64a100cc     	fmla	z12.s, z6.s, z1.s[0]
     49c: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     4a0: 64a000e9     	fmla	z9.s, z7.s, z0.s[0]
     4a4: 64a100ed     	fmla	z13.s, z7.s, z1.s[0]
     4a8: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     4ac: 042a508a     	addvl	x10, x10, #0x4
     4b0: 64a000ca     	fmla	z10.s, z6.s, z0.s[0]
     4b4: 64a100ce     	fmla	z14.s, z6.s, z1.s[0]
     4b8: 64a000eb     	fmla	z11.s, z7.s, z0.s[0]
     4bc: 64a100ef     	fmla	z15.s, z7.s, z1.s[0]
     4c0: 5400058d     	b.le	0x570 <label_24>
     4c4: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     4c8: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     4cc: f100077b     	subs	x27, x27, #0x1
     4d0: 64a800c8     	fmla	z8.s, z6.s, z0.s[1]
     4d4: 64a900cc     	fmla	z12.s, z6.s, z1.s[1]
     4d8: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     4dc: 64a800e9     	fmla	z9.s, z7.s, z0.s[1]
     4e0: 64a900ed     	fmla	z13.s, z7.s, z1.s[1]
     4e4: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     4e8: 042a508a     	addvl	x10, x10, #0x4
     4ec: 64a800ca     	fmla	z10.s, z6.s, z0.s[1]
     4f0: 64a900ce     	fmla	z14.s, z6.s, z1.s[1]
     4f4: 64a800eb     	fmla	z11.s, z7.s, z0.s[1]
     4f8: 64a900ef     	fmla	z15.s, z7.s, z1.s[1]
     4fc: 540003ad     	b.le	0x570 <label_24>
     500: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     504: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     508: f100077b     	subs	x27, x27, #0x1
     50c: 64b000c8     	fmla	z8.s, z6.s, z0.s[2]
     510: 64b100cc     	fmla	z12.s, z6.s, z1.s[2]
     514: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     518: 64b000e9     	fmla	z9.s, z7.s, z0.s[2]
     51c: 64b100ed     	fmla	z13.s, z7.s, z1.s[2]
     520: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     524: 042a508a     	addvl	x10, x10, #0x4
     528: 64b000ca     	fmla	z10.s, z6.s, z0.s[2]
     52c: 64b100ce     	fmla	z14.s, z6.s, z1.s[2]
     530: 64b000eb     	fmla	z11.s, z7.s, z0.s[2]
     534: 64b100ef     	fmla	z15.s, z7.s, z1.s[2]
     538: 540001cd     	b.le	0x570 <label_24>
     53c: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     540: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     544: 64b800c8     	fmla	z8.s, z6.s, z0.s[3]
     548: 64b900cc     	fmla	z12.s, z6.s, z1.s[3]
     54c: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     550: 64b800e9     	fmla	z9.s, z7.s, z0.s[3]
     554: 64b900ed     	fmla	z13.s, z7.s, z1.s[3]
     558: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     55c: 042a508a     	addvl	x10, x10, #0x4
     560: 64b800ca     	fmla	z10.s, z6.s, z0.s[3]
     564: 64b900ce     	fmla	z14.s, z6.s, z1.s[3]
     568: 64b800eb     	fmla	z11.s, z7.s, z0.s[3]
     56c: 64b900ef     	fmla	z15.s, z7.s, z1.s[3]

0000000000000570 <label_24>:
     570: b9400854     	ldr	w20, [x2, #0x8]
     574: 9100079c     	add	x28, x28, #0x1
     578: eb14039f     	cmp	x28, x20
     57c: 54ffeec1     	b.ne	0x354 <label_19>
     580: f9401454     	ldr	x20, [x2, #0x28]
     584: 8b14093a     	add	x26, x9, x20, lsl #2
     588: 360802a3     	tbz	w3, #0x1, 0x5dc <label_25>
     58c: 91000055     	add	x21, x2, #0x0
     590: 91001054     	add	x20, x2, #0x4
     594: 8540d6b1     	ld1rw	{ z17.s }, p5/z, [x21]
     598: 8540d690     	ld1rw	{ z16.s }, p5/z, [x20]
     59c: 65879628     	fmin	z8.s, p5/m, z8.s, z17.s
     5a0: 65879629     	fmin	z9.s, p5/m, z9.s, z17.s
     5a4: 6587962a     	fmin	z10.s, p5/m, z10.s, z17.s
     5a8: 6587962b     	fmin	z11.s, p5/m, z11.s, z17.s
     5ac: 6587962c     	fmin	z12.s, p5/m, z12.s, z17.s
     5b0: 6587962d     	fmin	z13.s, p5/m, z13.s, z17.s
     5b4: 6587962e     	fmin	z14.s, p5/m, z14.s, z17.s
     5b8: 6587962f     	fmin	z15.s, p5/m, z15.s, z17.s
     5bc: 65869608     	fmax	z8.s, p5/m, z8.s, z16.s
     5c0: 65869609     	fmax	z9.s, p5/m, z9.s, z16.s
     5c4: 6586960a     	fmax	z10.s, p5/m, z10.s, z16.s
     5c8: 6586960b     	fmax	z11.s, p5/m, z11.s, z16.s
     5cc: 6586960c     	fmax	z12.s, p5/m, z12.s, z16.s
     5d0: 6586960d     	fmax	z13.s, p5/m, z13.s, z16.s
     5d4: 6586960e     	fmax	z14.s, p5/m, z14.s, z16.s
     5d8: 6586960f     	fmax	z15.s, p5/m, z15.s, z16.s

00000000000005dc <label_25>:
     5dc: e540f128     	st1w	{ z8.s }, p4, [x9]
     5e0: e541ed29     	st1w	{ z9.s }, p3, [x9, #0x1, mul vl]
     5e4: e542e92a     	st1w	{ z10.s }, p2, [x9, #0x2, mul vl]
     5e8: e543e52b     	st1w	{ z11.s }, p1, [x9, #0x3, mul vl]
     5ec: 04295089     	addvl	x9, x9, #0x4
     5f0: e540f34c     	st1w	{ z12.s }, p4, [x26]
     5f4: e541ef4d     	st1w	{ z13.s }, p3, [x26, #0x1, mul vl]
     5f8: e542eb4e     	st1w	{ z14.s }, p2, [x26, #0x2, mul vl]
     5fc: e543e74f     	st1w	{ z15.s }, p1, [x26, #0x3, mul vl]
     600: 04b3e7eb     	decw	x11, all, mul #0x4
     604: eb1f017f     	cmp	x11, xzr
     608: 54ffe56c     	b.gt	0x2b4 <label_15>
     60c: 140005f6     	b	0x1de4 <label_80>

0000000000000610 <label_27>:
     610: f9400c4b     	ldr	x11, [x2, #0x18]
     614: f940104a     	ldr	x10, [x2, #0x20]
     618: f9402049     	ldr	x9, [x2, #0x40]

000000000000061c <label_28>:
     61c: d2800014     	mov	x20, #0x0               // =0
     620: 25ab1684     	whilelt	p4.s, x20, x11
     624: 04b0e3f4     	incw	x20
     628: 25ab1683     	whilelt	p3.s, x20, x11
     62c: 04b0e3f4     	incw	x20
     630: 25ab1682     	whilelt	p2.s, x20, x11
     634: 04b0e3f4     	incw	x20
     638: 25ab1681     	whilelt	p1.s, x20, x11
     63c: b40001ea     	cbz	x10, 0x678 <label_29>
     640: a540b548     	ld1w	{ z8.s }, p5/z, [x10]
     644: a541b549     	ld1w	{ z9.s }, p5/z, [x10, #0x1, mul vl]
     648: a542b54a     	ld1w	{ z10.s }, p5/z, [x10, #0x2, mul vl]
     64c: a543b54b     	ld1w	{ z11.s }, p5/z, [x10, #0x3, mul vl]
     650: 042a508a     	addvl	x10, x10, #0x4
     654: 0468310c     	mov	z12.d, z8.d
     658: 0469312d     	mov	z13.d, z9.d
     65c: 04683110     	mov	z16.d, z8.d
     660: 04693131     	mov	z17.d, z9.d
     664: 046a314e     	mov	z14.d, z10.d
     668: 046b316f     	mov	z15.d, z11.d
     66c: 046a3152     	mov	z18.d, z10.d
     670: 046b3173     	mov	z19.d, z11.d
     674: 1400001e     	b	0x6ec <label_31>

0000000000000678 <label_29>:
     678: 36000223     	tbz	w3, #0x0, 0x6bc <label_30>
     67c: f9401454     	ldr	x20, [x2, #0x28]
     680: a540b128     	ld1w	{ z8.s }, p4/z, [x9]
     684: a541ad29     	ld1w	{ z9.s }, p3/z, [x9, #0x1, mul vl]
     688: a542a92a     	ld1w	{ z10.s }, p2/z, [x9, #0x2, mul vl]
     68c: a543a52b     	ld1w	{ z11.s }, p1/z, [x9, #0x3, mul vl]
     690: 8b140935     	add	x21, x9, x20, lsl #2
     694: 8b140ab4     	add	x20, x21, x20, lsl #2
     698: a540b2ac     	ld1w	{ z12.s }, p4/z, [x21]
     69c: a541aead     	ld1w	{ z13.s }, p3/z, [x21, #0x1, mul vl]
     6a0: a542aaae     	ld1w	{ z14.s }, p2/z, [x21, #0x2, mul vl]
     6a4: a543a6af     	ld1w	{ z15.s }, p1/z, [x21, #0x3, mul vl]
     6a8: a540b290     	ld1w	{ z16.s }, p4/z, [x20]
     6ac: a541ae91     	ld1w	{ z17.s }, p3/z, [x20, #0x1, mul vl]
     6b0: a542aa92     	ld1w	{ z18.s }, p2/z, [x20, #0x2, mul vl]
     6b4: a543a693     	ld1w	{ z19.s }, p1/z, [x20, #0x3, mul vl]
     6b8: 1400000d     	b	0x6ec <label_31>

00000000000006bc <label_30>:
     6bc: 2538c008     	mov	z8.b, #0x0              // =0
     6c0: 2538c009     	mov	z9.b, #0x0              // =0
     6c4: 2538c00a     	mov	z10.b, #0x0             // =0
     6c8: 2538c00b     	mov	z11.b, #0x0             // =0
     6cc: 2538c00c     	mov	z12.b, #0x0             // =0
     6d0: 2538c00d     	mov	z13.b, #0x0             // =0
     6d4: 2538c00e     	mov	z14.b, #0x0             // =0
     6d8: 2538c00f     	mov	z15.b, #0x0             // =0
     6dc: 2538c010     	mov	z16.b, #0x0             // =0
     6e0: 2538c011     	mov	z17.b, #0x0             // =0
     6e4: 2538c012     	mov	z18.b, #0x0             // =0
     6e8: 2538c013     	mov	z19.b, #0x0             // =0

00000000000006ec <label_31>:
     6ec: d280001c     	mov	x28, #0x0               // =0

00000000000006f0 <label_32>:
     6f0: f9400854     	ldr	x20, [x2, #0x10]
     6f4: f9401c55     	ldr	x21, [x2, #0x38]
     6f8: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
     6fc: 36180183     	tbz	w3, #0x3, 0x72c <label_33>
     700: f87c7814     	ldr	x20, [x0, x28, lsl #3]
     704: 8b150e94     	add	x20, x20, x21, lsl #3
     708: f940029a     	ldr	x26, [x20]
     70c: f9400699     	ldr	x25, [x20, #0x8]
     710: f9400a98     	ldr	x24, [x20, #0x10]
     714: b500013c     	cbnz	x28, 0x738 <label_34>
     718: f9401854     	ldr	x20, [x2, #0x30]
     71c: 8b140b5a     	add	x26, x26, x20, lsl #2
     720: 8b140b39     	add	x25, x25, x20, lsl #2
     724: 8b140b18     	add	x24, x24, x20, lsl #2
     728: 14000004     	b	0x738 <label_34>

000000000000072c <label_33>:
     72c: aa0003fa     	mov	x26, x0
     730: 8b150b59     	add	x25, x26, x21, lsl #2
     734: 8b150b38     	add	x24, x25, x21, lsl #2

0000000000000738 <label_34>:
     738: f100137f     	cmp	x27, #0x4
     73c: 5400098d     	b.le	0x86c <label_36>

0000000000000740 <label_35>:
     740: 25bb17e0     	whilelt	p0.s, xzr, x27
     744: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     748: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     74c: d100137b     	sub	x27, x27, #0x4
     750: f100137f     	cmp	x27, #0x4
     754: a5002340     	ld1rqw	{ z0.s }, p0/z, [x26]
     758: 9100435a     	add	x26, x26, #0x10
     75c: a5002321     	ld1rqw	{ z1.s }, p0/z, [x25]
     760: 91004339     	add	x25, x25, #0x10
     764: a5002302     	ld1rqw	{ z2.s }, p0/z, [x24]
     768: 91004318     	add	x24, x24, #0x10
     76c: 64a000c8     	fmla	z8.s, z6.s, z0.s[0]
     770: 64a100cc     	fmla	z12.s, z6.s, z1.s[0]
     774: 64a000e9     	fmla	z9.s, z7.s, z0.s[0]
     778: 64a100ed     	fmla	z13.s, z7.s, z1.s[0]
     77c: 64a200d0     	fmla	z16.s, z6.s, z2.s[0]
     780: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     784: 64a200f1     	fmla	z17.s, z7.s, z2.s[0]
     788: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     78c: 64a000ca     	fmla	z10.s, z6.s, z0.s[0]
     790: 64a100ce     	fmla	z14.s, z6.s, z1.s[0]
     794: 64a200d2     	fmla	z18.s, z6.s, z2.s[0]
     798: a544b546     	ld1w	{ z6.s }, p5/z, [x10, #0x4, mul vl]
     79c: 64a000eb     	fmla	z11.s, z7.s, z0.s[0]
     7a0: 64a100ef     	fmla	z15.s, z7.s, z1.s[0]
     7a4: 64a200f3     	fmla	z19.s, z7.s, z2.s[0]
     7a8: a545b547     	ld1w	{ z7.s }, p5/z, [x10, #0x5, mul vl]
     7ac: 64a800c8     	fmla	z8.s, z6.s, z0.s[1]
     7b0: 64a900cc     	fmla	z12.s, z6.s, z1.s[1]
     7b4: 64aa00d0     	fmla	z16.s, z6.s, z2.s[1]
     7b8: a546b546     	ld1w	{ z6.s }, p5/z, [x10, #0x6, mul vl]
     7bc: 64a800e9     	fmla	z9.s, z7.s, z0.s[1]
     7c0: 64a900ed     	fmla	z13.s, z7.s, z1.s[1]
     7c4: 64aa00f1     	fmla	z17.s, z7.s, z2.s[1]
     7c8: a547b547     	ld1w	{ z7.s }, p5/z, [x10, #0x7, mul vl]
     7cc: 042a520a     	addvl	x10, x10, #0x10
     7d0: 64a800ca     	fmla	z10.s, z6.s, z0.s[1]
     7d4: 64a900ce     	fmla	z14.s, z6.s, z1.s[1]
     7d8: 64aa00d2     	fmla	z18.s, z6.s, z2.s[1]
     7dc: 64a800eb     	fmla	z11.s, z7.s, z0.s[1]
     7e0: 64a900ef     	fmla	z15.s, z7.s, z1.s[1]
     7e4: 64aa00f3     	fmla	z19.s, z7.s, z2.s[1]
     7e8: a548b546     	ld1w	{ z6.s }, p5/z, [x10, #-0x8, mul vl]
     7ec: a549b547     	ld1w	{ z7.s }, p5/z, [x10, #-0x7, mul vl]
     7f0: 64b000c8     	fmla	z8.s, z6.s, z0.s[2]
     7f4: 64b100cc     	fmla	z12.s, z6.s, z1.s[2]
     7f8: 64b200d0     	fmla	z16.s, z6.s, z2.s[2]
     7fc: a54ab546     	ld1w	{ z6.s }, p5/z, [x10, #-0x6, mul vl]
     800: 64b000e9     	fmla	z9.s, z7.s, z0.s[2]
     804: 64b100ed     	fmla	z13.s, z7.s, z1.s[2]
     808: 64b200f1     	fmla	z17.s, z7.s, z2.s[2]
     80c: a54bb547     	ld1w	{ z7.s }, p5/z, [x10, #-0x5, mul vl]
     810: 64b000ca     	fmla	z10.s, z6.s, z0.s[2]
     814: 64b100ce     	fmla	z14.s, z6.s, z1.s[2]
     818: 64b200d2     	fmla	z18.s, z6.s, z2.s[2]
     81c: a54cb546     	ld1w	{ z6.s }, p5/z, [x10, #-0x4, mul vl]
     820: 64b000eb     	fmla	z11.s, z7.s, z0.s[2]
     824: 64b100ef     	fmla	z15.s, z7.s, z1.s[2]
     828: 64b200f3     	fmla	z19.s, z7.s, z2.s[2]
     82c: a54db547     	ld1w	{ z7.s }, p5/z, [x10, #-0x3, mul vl]
     830: 64b800c8     	fmla	z8.s, z6.s, z0.s[3]
     834: 64b900cc     	fmla	z12.s, z6.s, z1.s[3]
     838: 64ba00d0     	fmla	z16.s, z6.s, z2.s[3]
     83c: a54eb546     	ld1w	{ z6.s }, p5/z, [x10, #-0x2, mul vl]
     840: 64b800e9     	fmla	z9.s, z7.s, z0.s[3]
     844: 64b900ed     	fmla	z13.s, z7.s, z1.s[3]
     848: 64ba00f1     	fmla	z17.s, z7.s, z2.s[3]
     84c: a54fb547     	ld1w	{ z7.s }, p5/z, [x10, #-0x1, mul vl]
     850: 64b800ca     	fmla	z10.s, z6.s, z0.s[3]
     854: 64b900ce     	fmla	z14.s, z6.s, z1.s[3]
     858: 64ba00d2     	fmla	z18.s, z6.s, z2.s[3]
     85c: 64b800eb     	fmla	z11.s, z7.s, z0.s[3]
     860: 64b900ef     	fmla	z15.s, z7.s, z1.s[3]
     864: 64ba00f3     	fmla	z19.s, z7.s, z2.s[3]
     868: 54fff6cc     	b.gt	0x740 <label_35>

000000000000086c <label_36>:
     86c: 25bb17e0     	whilelt	p0.s, xzr, x27
     870: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     874: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     878: f100077b     	subs	x27, x27, #0x1
     87c: a5002340     	ld1rqw	{ z0.s }, p0/z, [x26]
     880: a5002321     	ld1rqw	{ z1.s }, p0/z, [x25]
     884: a5002302     	ld1rqw	{ z2.s }, p0/z, [x24]
     888: 64a000c8     	fmla	z8.s, z6.s, z0.s[0]
     88c: 64a100cc     	fmla	z12.s, z6.s, z1.s[0]
     890: 64a000e9     	fmla	z9.s, z7.s, z0.s[0]
     894: 64a100ed     	fmla	z13.s, z7.s, z1.s[0]
     898: 64a200d0     	fmla	z16.s, z6.s, z2.s[0]
     89c: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     8a0: 64a200f1     	fmla	z17.s, z7.s, z2.s[0]
     8a4: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     8a8: 042a508a     	addvl	x10, x10, #0x4
     8ac: 64a000ca     	fmla	z10.s, z6.s, z0.s[0]
     8b0: 64a100ce     	fmla	z14.s, z6.s, z1.s[0]
     8b4: 64a200d2     	fmla	z18.s, z6.s, z2.s[0]
     8b8: 64a000eb     	fmla	z11.s, z7.s, z0.s[0]
     8bc: 64a100ef     	fmla	z15.s, z7.s, z1.s[0]
     8c0: 64a200f3     	fmla	z19.s, z7.s, z2.s[0]
     8c4: 5400070d     	b.le	0x9a4 <label_37>
     8c8: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     8cc: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     8d0: f100077b     	subs	x27, x27, #0x1
     8d4: 64a800c8     	fmla	z8.s, z6.s, z0.s[1]
     8d8: 64a900cc     	fmla	z12.s, z6.s, z1.s[1]
     8dc: 64aa00d0     	fmla	z16.s, z6.s, z2.s[1]
     8e0: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     8e4: 64a800e9     	fmla	z9.s, z7.s, z0.s[1]
     8e8: 64a900ed     	fmla	z13.s, z7.s, z1.s[1]
     8ec: 64aa00f1     	fmla	z17.s, z7.s, z2.s[1]
     8f0: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     8f4: 042a508a     	addvl	x10, x10, #0x4
     8f8: 64a800ca     	fmla	z10.s, z6.s, z0.s[1]
     8fc: 64a900ce     	fmla	z14.s, z6.s, z1.s[1]
     900: 64aa00d2     	fmla	z18.s, z6.s, z2.s[1]
     904: 64a800eb     	fmla	z11.s, z7.s, z0.s[1]
     908: 64a900ef     	fmla	z15.s, z7.s, z1.s[1]
     90c: 64aa00f3     	fmla	z19.s, z7.s, z2.s[1]
     910: 540004ad     	b.le	0x9a4 <label_37>
     914: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     918: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     91c: f100077b     	subs	x27, x27, #0x1
     920: 64b000c8     	fmla	z8.s, z6.s, z0.s[2]
     924: 64b100cc     	fmla	z12.s, z6.s, z1.s[2]
     928: 64b200d0     	fmla	z16.s, z6.s, z2.s[2]
     92c: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     930: 64b000e9     	fmla	z9.s, z7.s, z0.s[2]
     934: 64b100ed     	fmla	z13.s, z7.s, z1.s[2]
     938: 64b200f1     	fmla	z17.s, z7.s, z2.s[2]
     93c: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     940: 042a508a     	addvl	x10, x10, #0x4
     944: 64b000ca     	fmla	z10.s, z6.s, z0.s[2]
     948: 64b100ce     	fmla	z14.s, z6.s, z1.s[2]
     94c: 64b200d2     	fmla	z18.s, z6.s, z2.s[2]
     950: 64b000eb     	fmla	z11.s, z7.s, z0.s[2]
     954: 64b100ef     	fmla	z15.s, z7.s, z1.s[2]
     958: 64b200f3     	fmla	z19.s, z7.s, z2.s[2]
     95c: 5400024d     	b.le	0x9a4 <label_37>
     960: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     964: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     968: 64b800c8     	fmla	z8.s, z6.s, z0.s[3]
     96c: 64b900cc     	fmla	z12.s, z6.s, z1.s[3]
     970: 64ba00d0     	fmla	z16.s, z6.s, z2.s[3]
     974: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     978: 64b800e9     	fmla	z9.s, z7.s, z0.s[3]
     97c: 64b900ed     	fmla	z13.s, z7.s, z1.s[3]
     980: 64ba00f1     	fmla	z17.s, z7.s, z2.s[3]
     984: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     988: 042a508a     	addvl	x10, x10, #0x4
     98c: 64b800ca     	fmla	z10.s, z6.s, z0.s[3]
     990: 64b900ce     	fmla	z14.s, z6.s, z1.s[3]
     994: 64ba00d2     	fmla	z18.s, z6.s, z2.s[3]
     998: 64b800eb     	fmla	z11.s, z7.s, z0.s[3]
     99c: 64b900ef     	fmla	z15.s, z7.s, z1.s[3]
     9a0: 64ba00f3     	fmla	z19.s, z7.s, z2.s[3]

00000000000009a4 <label_37>:
     9a4: b9400854     	ldr	w20, [x2, #0x8]
     9a8: 9100079c     	add	x28, x28, #0x1
     9ac: eb14039f     	cmp	x28, x20
     9b0: 54ffea01     	b.ne	0x6f0 <label_32>
     9b4: f9401454     	ldr	x20, [x2, #0x28]
     9b8: 8b14093a     	add	x26, x9, x20, lsl #2
     9bc: 8b140b59     	add	x25, x26, x20, lsl #2
     9c0: 360803a3     	tbz	w3, #0x1, 0xa34 <label_38>
     9c4: 91000055     	add	x21, x2, #0x0
     9c8: 91001054     	add	x20, x2, #0x4
     9cc: 8540d6b5     	ld1rw	{ z21.s }, p5/z, [x21]
     9d0: 8540d694     	ld1rw	{ z20.s }, p5/z, [x20]
     9d4: 658796a8     	fmin	z8.s, p5/m, z8.s, z21.s
     9d8: 658796a9     	fmin	z9.s, p5/m, z9.s, z21.s
     9dc: 658796aa     	fmin	z10.s, p5/m, z10.s, z21.s
     9e0: 658796ab     	fmin	z11.s, p5/m, z11.s, z21.s
     9e4: 658796ac     	fmin	z12.s, p5/m, z12.s, z21.s
     9e8: 658796ad     	fmin	z13.s, p5/m, z13.s, z21.s
     9ec: 658796ae     	fmin	z14.s, p5/m, z14.s, z21.s
     9f0: 658796af     	fmin	z15.s, p5/m, z15.s, z21.s
     9f4: 658796b0     	fmin	z16.s, p5/m, z16.s, z21.s
     9f8: 658796b1     	fmin	z17.s, p5/m, z17.s, z21.s
     9fc: 658796b2     	fmin	z18.s, p5/m, z18.s, z21.s
     a00: 658796b3     	fmin	z19.s, p5/m, z19.s, z21.s
     a04: 65869688     	fmax	z8.s, p5/m, z8.s, z20.s
     a08: 65869689     	fmax	z9.s, p5/m, z9.s, z20.s
     a0c: 6586968a     	fmax	z10.s, p5/m, z10.s, z20.s
     a10: 6586968b     	fmax	z11.s, p5/m, z11.s, z20.s
     a14: 6586968c     	fmax	z12.s, p5/m, z12.s, z20.s
     a18: 6586968d     	fmax	z13.s, p5/m, z13.s, z20.s
     a1c: 6586968e     	fmax	z14.s, p5/m, z14.s, z20.s
     a20: 6586968f     	fmax	z15.s, p5/m, z15.s, z20.s
     a24: 65869690     	fmax	z16.s, p5/m, z16.s, z20.s
     a28: 65869691     	fmax	z17.s, p5/m, z17.s, z20.s
     a2c: 65869692     	fmax	z18.s, p5/m, z18.s, z20.s
     a30: 65869693     	fmax	z19.s, p5/m, z19.s, z20.s

0000000000000a34 <label_38>:
     a34: e540f128     	st1w	{ z8.s }, p4, [x9]
     a38: e541ed29     	st1w	{ z9.s }, p3, [x9, #0x1, mul vl]
     a3c: e542e92a     	st1w	{ z10.s }, p2, [x9, #0x2, mul vl]
     a40: e543e52b     	st1w	{ z11.s }, p1, [x9, #0x3, mul vl]
     a44: 04295089     	addvl	x9, x9, #0x4
     a48: e540f34c     	st1w	{ z12.s }, p4, [x26]
     a4c: e541ef4d     	st1w	{ z13.s }, p3, [x26, #0x1, mul vl]
     a50: e542eb4e     	st1w	{ z14.s }, p2, [x26, #0x2, mul vl]
     a54: e543e74f     	st1w	{ z15.s }, p1, [x26, #0x3, mul vl]
     a58: e540f330     	st1w	{ z16.s }, p4, [x25]
     a5c: e541ef31     	st1w	{ z17.s }, p3, [x25, #0x1, mul vl]
     a60: e542eb32     	st1w	{ z18.s }, p2, [x25, #0x2, mul vl]
     a64: e543e733     	st1w	{ z19.s }, p1, [x25, #0x3, mul vl]
     a68: 04b3e7eb     	decw	x11, all, mul #0x4
     a6c: eb1f017f     	cmp	x11, xzr
     a70: 54ffdd6c     	b.gt	0x61c <label_28>
     a74: 140004dc     	b	0x1de4 <label_80>

0000000000000a78 <label_40>:
     a78: f9400c4b     	ldr	x11, [x2, #0x18]
     a7c: f940104a     	ldr	x10, [x2, #0x20]
     a80: f9402049     	ldr	x9, [x2, #0x40]

0000000000000a84 <label_41>:
     a84: d2800014     	mov	x20, #0x0               // =0
     a88: 25ab1684     	whilelt	p4.s, x20, x11
     a8c: 04b0e3f4     	incw	x20
     a90: 25ab1683     	whilelt	p3.s, x20, x11
     a94: 04b0e3f4     	incw	x20
     a98: 25ab1682     	whilelt	p2.s, x20, x11
     a9c: 04b0e3f4     	incw	x20
     aa0: 25ab1681     	whilelt	p1.s, x20, x11
     aa4: b400026a     	cbz	x10, 0xaf0 <label_42>
     aa8: a540b548     	ld1w	{ z8.s }, p5/z, [x10]
     aac: a541b549     	ld1w	{ z9.s }, p5/z, [x10, #0x1, mul vl]
     ab0: a542b54a     	ld1w	{ z10.s }, p5/z, [x10, #0x2, mul vl]
     ab4: a543b54b     	ld1w	{ z11.s }, p5/z, [x10, #0x3, mul vl]
     ab8: 042a508a     	addvl	x10, x10, #0x4
     abc: 0468310c     	mov	z12.d, z8.d
     ac0: 0469312d     	mov	z13.d, z9.d
     ac4: 04683110     	mov	z16.d, z8.d
     ac8: 04693131     	mov	z17.d, z9.d
     acc: 04683114     	mov	z20.d, z8.d
     ad0: 046a314e     	mov	z14.d, z10.d
     ad4: 046b316f     	mov	z15.d, z11.d
     ad8: 046a3152     	mov	z18.d, z10.d
     adc: 046b3173     	mov	z19.d, z11.d
     ae0: 04693135     	mov	z21.d, z9.d
     ae4: 046a3156     	mov	z22.d, z10.d
     ae8: 046b3177     	mov	z23.d, z11.d
     aec: 14000027     	b	0xb88 <label_44>

0000000000000af0 <label_42>:
     af0: 360002c3     	tbz	w3, #0x0, 0xb48 <label_43>
     af4: f9401454     	ldr	x20, [x2, #0x28]
     af8: a540b128     	ld1w	{ z8.s }, p4/z, [x9]
     afc: a541ad29     	ld1w	{ z9.s }, p3/z, [x9, #0x1, mul vl]
     b00: a542a92a     	ld1w	{ z10.s }, p2/z, [x9, #0x2, mul vl]
     b04: a543a52b     	ld1w	{ z11.s }, p1/z, [x9, #0x3, mul vl]
     b08: 8b140936     	add	x22, x9, x20, lsl #2
     b0c: 8b140ad5     	add	x21, x22, x20, lsl #2
     b10: 8b140ab4     	add	x20, x21, x20, lsl #2
     b14: a540b2cc     	ld1w	{ z12.s }, p4/z, [x22]
     b18: a541aecd     	ld1w	{ z13.s }, p3/z, [x22, #0x1, mul vl]
     b1c: a542aace     	ld1w	{ z14.s }, p2/z, [x22, #0x2, mul vl]
     b20: a543a6cf     	ld1w	{ z15.s }, p1/z, [x22, #0x3, mul vl]
     b24: a540b2b0     	ld1w	{ z16.s }, p4/z, [x21]
     b28: a541aeb1     	ld1w	{ z17.s }, p3/z, [x21, #0x1, mul vl]
     b2c: a542aab2     	ld1w	{ z18.s }, p2/z, [x21, #0x2, mul vl]
     b30: a543a6b3     	ld1w	{ z19.s }, p1/z, [x21, #0x3, mul vl]
     b34: a540b294     	ld1w	{ z20.s }, p4/z, [x20]
     b38: a541ae95     	ld1w	{ z21.s }, p3/z, [x20, #0x1, mul vl]
     b3c: a542aa96     	ld1w	{ z22.s }, p2/z, [x20, #0x2, mul vl]
     b40: a543a697     	ld1w	{ z23.s }, p1/z, [x20, #0x3, mul vl]
     b44: 14000011     	b	0xb88 <label_44>

0000000000000b48 <label_43>:
     b48: 2538c008     	mov	z8.b, #0x0              // =0
     b4c: 2538c009     	mov	z9.b, #0x0              // =0
     b50: 2538c00a     	mov	z10.b, #0x0             // =0
     b54: 2538c00b     	mov	z11.b, #0x0             // =0
     b58: 2538c00c     	mov	z12.b, #0x0             // =0
     b5c: 2538c00d     	mov	z13.b, #0x0             // =0
     b60: 2538c00e     	mov	z14.b, #0x0             // =0
     b64: 2538c00f     	mov	z15.b, #0x0             // =0
     b68: 2538c010     	mov	z16.b, #0x0             // =0
     b6c: 2538c011     	mov	z17.b, #0x0             // =0
     b70: 2538c012     	mov	z18.b, #0x0             // =0
     b74: 2538c013     	mov	z19.b, #0x0             // =0
     b78: 2538c014     	mov	z20.b, #0x0             // =0
     b7c: 2538c015     	mov	z21.b, #0x0             // =0
     b80: 2538c016     	mov	z22.b, #0x0             // =0
     b84: 2538c017     	mov	z23.b, #0x0             // =0

0000000000000b88 <label_44>:
     b88: d280001c     	mov	x28, #0x0               // =0

0000000000000b8c <label_45>:
     b8c: f9400854     	ldr	x20, [x2, #0x10]
     b90: f9401c55     	ldr	x21, [x2, #0x38]
     b94: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
     b98: 361801c3     	tbz	w3, #0x3, 0xbd0 <label_46>
     b9c: f87c7814     	ldr	x20, [x0, x28, lsl #3]
     ba0: 8b150e94     	add	x20, x20, x21, lsl #3
     ba4: f940029a     	ldr	x26, [x20]
     ba8: f9400699     	ldr	x25, [x20, #0x8]
     bac: f9400a98     	ldr	x24, [x20, #0x10]
     bb0: f9400e97     	ldr	x23, [x20, #0x18]
     bb4: b500017c     	cbnz	x28, 0xbe0 <label_47>
     bb8: f9401854     	ldr	x20, [x2, #0x30]
     bbc: 8b140b5a     	add	x26, x26, x20, lsl #2
     bc0: 8b140b39     	add	x25, x25, x20, lsl #2
     bc4: 8b140b18     	add	x24, x24, x20, lsl #2
     bc8: 8b140af7     	add	x23, x23, x20, lsl #2
     bcc: 14000005     	b	0xbe0 <label_47>

0000000000000bd0 <label_46>:
     bd0: aa0003fa     	mov	x26, x0
     bd4: 8b150b59     	add	x25, x26, x21, lsl #2
     bd8: 8b150b38     	add	x24, x25, x21, lsl #2
     bdc: 8b150b17     	add	x23, x24, x21, lsl #2

0000000000000be0 <label_47>:
     be0: f100137f     	cmp	x27, #0x4
     be4: 54000bcd     	b.le	0xd5c <label_49>

0000000000000be8 <label_48>:
     be8: 25bb17e0     	whilelt	p0.s, xzr, x27
     bec: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     bf0: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     bf4: d100137b     	sub	x27, x27, #0x4
     bf8: f100137f     	cmp	x27, #0x4
     bfc: a5002340     	ld1rqw	{ z0.s }, p0/z, [x26]
     c00: 9100435a     	add	x26, x26, #0x10
     c04: a5002321     	ld1rqw	{ z1.s }, p0/z, [x25]
     c08: 91004339     	add	x25, x25, #0x10
     c0c: a5002302     	ld1rqw	{ z2.s }, p0/z, [x24]
     c10: 91004318     	add	x24, x24, #0x10
     c14: a50022e3     	ld1rqw	{ z3.s }, p0/z, [x23]
     c18: 910042f7     	add	x23, x23, #0x10
     c1c: 64a000c8     	fmla	z8.s, z6.s, z0.s[0]
     c20: 64a100cc     	fmla	z12.s, z6.s, z1.s[0]
     c24: 64a000e9     	fmla	z9.s, z7.s, z0.s[0]
     c28: 64a100ed     	fmla	z13.s, z7.s, z1.s[0]
     c2c: 64a200d0     	fmla	z16.s, z6.s, z2.s[0]
     c30: 64a300d4     	fmla	z20.s, z6.s, z3.s[0]
     c34: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     c38: 64a200f1     	fmla	z17.s, z7.s, z2.s[0]
     c3c: 64a300f5     	fmla	z21.s, z7.s, z3.s[0]
     c40: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     c44: 64a000ca     	fmla	z10.s, z6.s, z0.s[0]
     c48: 64a100ce     	fmla	z14.s, z6.s, z1.s[0]
     c4c: 64a200d2     	fmla	z18.s, z6.s, z2.s[0]
     c50: 64a300d6     	fmla	z22.s, z6.s, z3.s[0]
     c54: a544b546     	ld1w	{ z6.s }, p5/z, [x10, #0x4, mul vl]
     c58: 64a000eb     	fmla	z11.s, z7.s, z0.s[0]
     c5c: 64a100ef     	fmla	z15.s, z7.s, z1.s[0]
     c60: 64a200f3     	fmla	z19.s, z7.s, z2.s[0]
     c64: 64a300f7     	fmla	z23.s, z7.s, z3.s[0]
     c68: a545b547     	ld1w	{ z7.s }, p5/z, [x10, #0x5, mul vl]
     c6c: 64a800c8     	fmla	z8.s, z6.s, z0.s[1]
     c70: 64a900cc     	fmla	z12.s, z6.s, z1.s[1]
     c74: 64aa00d0     	fmla	z16.s, z6.s, z2.s[1]
     c78: 64ab00d4     	fmla	z20.s, z6.s, z3.s[1]
     c7c: a546b546     	ld1w	{ z6.s }, p5/z, [x10, #0x6, mul vl]
     c80: 64a800e9     	fmla	z9.s, z7.s, z0.s[1]
     c84: 64a900ed     	fmla	z13.s, z7.s, z1.s[1]
     c88: 64aa00f1     	fmla	z17.s, z7.s, z2.s[1]
     c8c: 64ab00f5     	fmla	z21.s, z7.s, z3.s[1]
     c90: a547b547     	ld1w	{ z7.s }, p5/z, [x10, #0x7, mul vl]
     c94: 042a520a     	addvl	x10, x10, #0x10
     c98: 64a800ca     	fmla	z10.s, z6.s, z0.s[1]
     c9c: 64a900ce     	fmla	z14.s, z6.s, z1.s[1]
     ca0: 64aa00d2     	fmla	z18.s, z6.s, z2.s[1]
     ca4: 64ab00d6     	fmla	z22.s, z6.s, z3.s[1]
     ca8: 64a800eb     	fmla	z11.s, z7.s, z0.s[1]
     cac: 64a900ef     	fmla	z15.s, z7.s, z1.s[1]
     cb0: a548b546     	ld1w	{ z6.s }, p5/z, [x10, #-0x8, mul vl]
     cb4: 64aa00f3     	fmla	z19.s, z7.s, z2.s[1]
     cb8: 64ab00f7     	fmla	z23.s, z7.s, z3.s[1]
     cbc: a549b547     	ld1w	{ z7.s }, p5/z, [x10, #-0x7, mul vl]
     cc0: 64b000c8     	fmla	z8.s, z6.s, z0.s[2]
     cc4: 64b100cc     	fmla	z12.s, z6.s, z1.s[2]
     cc8: 64b200d0     	fmla	z16.s, z6.s, z2.s[2]
     ccc: 64b300d4     	fmla	z20.s, z6.s, z3.s[2]
     cd0: a54ab546     	ld1w	{ z6.s }, p5/z, [x10, #-0x6, mul vl]
     cd4: 64b000e9     	fmla	z9.s, z7.s, z0.s[2]
     cd8: 64b100ed     	fmla	z13.s, z7.s, z1.s[2]
     cdc: 64b200f1     	fmla	z17.s, z7.s, z2.s[2]
     ce0: 64b300f5     	fmla	z21.s, z7.s, z3.s[2]
     ce4: a54bb547     	ld1w	{ z7.s }, p5/z, [x10, #-0x5, mul vl]
     ce8: 64b000ca     	fmla	z10.s, z6.s, z0.s[2]
     cec: 64b100ce     	fmla	z14.s, z6.s, z1.s[2]
     cf0: 64b200d2     	fmla	z18.s, z6.s, z2.s[2]
     cf4: 64b300d6     	fmla	z22.s, z6.s, z3.s[2]
     cf8: a54cb546     	ld1w	{ z6.s }, p5/z, [x10, #-0x4, mul vl]
     cfc: 64b000eb     	fmla	z11.s, z7.s, z0.s[2]
     d00: 64b100ef     	fmla	z15.s, z7.s, z1.s[2]
     d04: 64b200f3     	fmla	z19.s, z7.s, z2.s[2]
     d08: 64b300f7     	fmla	z23.s, z7.s, z3.s[2]
     d0c: a54db547     	ld1w	{ z7.s }, p5/z, [x10, #-0x3, mul vl]
     d10: 64b800c8     	fmla	z8.s, z6.s, z0.s[3]
     d14: 64b900cc     	fmla	z12.s, z6.s, z1.s[3]
     d18: 64ba00d0     	fmla	z16.s, z6.s, z2.s[3]
     d1c: 64bb00d4     	fmla	z20.s, z6.s, z3.s[3]
     d20: a54eb546     	ld1w	{ z6.s }, p5/z, [x10, #-0x2, mul vl]
     d24: 64b800e9     	fmla	z9.s, z7.s, z0.s[3]
     d28: 64b900ed     	fmla	z13.s, z7.s, z1.s[3]
     d2c: 64ba00f1     	fmla	z17.s, z7.s, z2.s[3]
     d30: 64bb00f5     	fmla	z21.s, z7.s, z3.s[3]
     d34: a54fb547     	ld1w	{ z7.s }, p5/z, [x10, #-0x1, mul vl]
     d38: 64b800ca     	fmla	z10.s, z6.s, z0.s[3]
     d3c: 64b900ce     	fmla	z14.s, z6.s, z1.s[3]
     d40: 64ba00d2     	fmla	z18.s, z6.s, z2.s[3]
     d44: 64bb00d6     	fmla	z22.s, z6.s, z3.s[3]
     d48: 64b800eb     	fmla	z11.s, z7.s, z0.s[3]
     d4c: 64b900ef     	fmla	z15.s, z7.s, z1.s[3]
     d50: 64ba00f3     	fmla	z19.s, z7.s, z2.s[3]
     d54: 64bb00f7     	fmla	z23.s, z7.s, z3.s[3]
     d58: 54fff48c     	b.gt	0xbe8 <label_48>

0000000000000d5c <label_49>:
     d5c: 25bb17e0     	whilelt	p0.s, xzr, x27
     d60: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     d64: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     d68: f100077b     	subs	x27, x27, #0x1
     d6c: a5002340     	ld1rqw	{ z0.s }, p0/z, [x26]
     d70: a5002321     	ld1rqw	{ z1.s }, p0/z, [x25]
     d74: a5002302     	ld1rqw	{ z2.s }, p0/z, [x24]
     d78: a50022e3     	ld1rqw	{ z3.s }, p0/z, [x23]
     d7c: 64a000c8     	fmla	z8.s, z6.s, z0.s[0]
     d80: 64a100cc     	fmla	z12.s, z6.s, z1.s[0]
     d84: 64a000e9     	fmla	z9.s, z7.s, z0.s[0]
     d88: 64a100ed     	fmla	z13.s, z7.s, z1.s[0]
     d8c: 64a200d0     	fmla	z16.s, z6.s, z2.s[0]
     d90: 64a300d4     	fmla	z20.s, z6.s, z3.s[0]
     d94: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     d98: 64a200f1     	fmla	z17.s, z7.s, z2.s[0]
     d9c: 64a300f5     	fmla	z21.s, z7.s, z3.s[0]
     da0: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     da4: 042a508a     	addvl	x10, x10, #0x4
     da8: 64a000ca     	fmla	z10.s, z6.s, z0.s[0]
     dac: 64a100ce     	fmla	z14.s, z6.s, z1.s[0]
     db0: 64a200d2     	fmla	z18.s, z6.s, z2.s[0]
     db4: 64a300d6     	fmla	z22.s, z6.s, z3.s[0]
     db8: 64a000eb     	fmla	z11.s, z7.s, z0.s[0]
     dbc: 64a100ef     	fmla	z15.s, z7.s, z1.s[0]
     dc0: 64a200f3     	fmla	z19.s, z7.s, z2.s[0]
     dc4: 64a300f7     	fmla	z23.s, z7.s, z3.s[0]
     dc8: 5400088d     	b.le	0xed8 <label_50>
     dcc: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     dd0: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     dd4: f100077b     	subs	x27, x27, #0x1
     dd8: 64a800c8     	fmla	z8.s, z6.s, z0.s[1]
     ddc: 64a900cc     	fmla	z12.s, z6.s, z1.s[1]
     de0: 64aa00d0     	fmla	z16.s, z6.s, z2.s[1]
     de4: 64ab00d4     	fmla	z20.s, z6.s, z3.s[1]
     de8: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     dec: 64a800e9     	fmla	z9.s, z7.s, z0.s[1]
     df0: 64a900ed     	fmla	z13.s, z7.s, z1.s[1]
     df4: 64aa00f1     	fmla	z17.s, z7.s, z2.s[1]
     df8: 64ab00f5     	fmla	z21.s, z7.s, z3.s[1]
     dfc: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     e00: 042a508a     	addvl	x10, x10, #0x4
     e04: 64a800ca     	fmla	z10.s, z6.s, z0.s[1]
     e08: 64a900ce     	fmla	z14.s, z6.s, z1.s[1]
     e0c: 64aa00d2     	fmla	z18.s, z6.s, z2.s[1]
     e10: 64ab00d6     	fmla	z22.s, z6.s, z3.s[1]
     e14: 64a800eb     	fmla	z11.s, z7.s, z0.s[1]
     e18: 64a900ef     	fmla	z15.s, z7.s, z1.s[1]
     e1c: 64aa00f3     	fmla	z19.s, z7.s, z2.s[1]
     e20: 64ab00f7     	fmla	z23.s, z7.s, z3.s[1]
     e24: 540005ad     	b.le	0xed8 <label_50>
     e28: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     e2c: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     e30: f100077b     	subs	x27, x27, #0x1
     e34: 64b000c8     	fmla	z8.s, z6.s, z0.s[2]
     e38: 64b100cc     	fmla	z12.s, z6.s, z1.s[2]
     e3c: 64b200d0     	fmla	z16.s, z6.s, z2.s[2]
     e40: 64b300d4     	fmla	z20.s, z6.s, z3.s[2]
     e44: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     e48: 64b000e9     	fmla	z9.s, z7.s, z0.s[2]
     e4c: 64b100ed     	fmla	z13.s, z7.s, z1.s[2]
     e50: 64b200f1     	fmla	z17.s, z7.s, z2.s[2]
     e54: 64b300f5     	fmla	z21.s, z7.s, z3.s[2]
     e58: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     e5c: 042a508a     	addvl	x10, x10, #0x4
     e60: 64b000ca     	fmla	z10.s, z6.s, z0.s[2]
     e64: 64b100ce     	fmla	z14.s, z6.s, z1.s[2]
     e68: 64b200d2     	fmla	z18.s, z6.s, z2.s[2]
     e6c: 64b300d6     	fmla	z22.s, z6.s, z3.s[2]
     e70: 64b000eb     	fmla	z11.s, z7.s, z0.s[2]
     e74: 64b100ef     	fmla	z15.s, z7.s, z1.s[2]
     e78: 64b200f3     	fmla	z19.s, z7.s, z2.s[2]
     e7c: 64b300f7     	fmla	z23.s, z7.s, z3.s[2]
     e80: 540002cd     	b.le	0xed8 <label_50>
     e84: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
     e88: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
     e8c: 64b800c8     	fmla	z8.s, z6.s, z0.s[3]
     e90: 64b900cc     	fmla	z12.s, z6.s, z1.s[3]
     e94: 64ba00d0     	fmla	z16.s, z6.s, z2.s[3]
     e98: 64bb00d4     	fmla	z20.s, z6.s, z3.s[3]
     e9c: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
     ea0: 64b800e9     	fmla	z9.s, z7.s, z0.s[3]
     ea4: 64b900ed     	fmla	z13.s, z7.s, z1.s[3]
     ea8: 64ba00f1     	fmla	z17.s, z7.s, z2.s[3]
     eac: 64bb00f5     	fmla	z21.s, z7.s, z3.s[3]
     eb0: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
     eb4: 042a508a     	addvl	x10, x10, #0x4
     eb8: 64b800ca     	fmla	z10.s, z6.s, z0.s[3]
     ebc: 64b900ce     	fmla	z14.s, z6.s, z1.s[3]
     ec0: 64ba00d2     	fmla	z18.s, z6.s, z2.s[3]
     ec4: 64bb00d6     	fmla	z22.s, z6.s, z3.s[3]
     ec8: 64b800eb     	fmla	z11.s, z7.s, z0.s[3]
     ecc: 64b900ef     	fmla	z15.s, z7.s, z1.s[3]
     ed0: 64ba00f3     	fmla	z19.s, z7.s, z2.s[3]
     ed4: 64bb00f7     	fmla	z23.s, z7.s, z3.s[3]

0000000000000ed8 <label_50>:
     ed8: b9400854     	ldr	w20, [x2, #0x8]
     edc: 9100079c     	add	x28, x28, #0x1
     ee0: eb14039f     	cmp	x28, x20
     ee4: 54ffe541     	b.ne	0xb8c <label_45>
     ee8: f9401454     	ldr	x20, [x2, #0x28]
     eec: 8b14093a     	add	x26, x9, x20, lsl #2
     ef0: 8b140b59     	add	x25, x26, x20, lsl #2
     ef4: 8b140b38     	add	x24, x25, x20, lsl #2
     ef8: 360804a3     	tbz	w3, #0x1, 0xf8c <label_51>
     efc: 91000055     	add	x21, x2, #0x0
     f00: 91001054     	add	x20, x2, #0x4
     f04: 8540d6b9     	ld1rw	{ z25.s }, p5/z, [x21]
     f08: 8540d698     	ld1rw	{ z24.s }, p5/z, [x20]
     f0c: 65879728     	fmin	z8.s, p5/m, z8.s, z25.s
     f10: 65879729     	fmin	z9.s, p5/m, z9.s, z25.s
     f14: 6587972a     	fmin	z10.s, p5/m, z10.s, z25.s
     f18: 6587972b     	fmin	z11.s, p5/m, z11.s, z25.s
     f1c: 6587972c     	fmin	z12.s, p5/m, z12.s, z25.s
     f20: 6587972d     	fmin	z13.s, p5/m, z13.s, z25.s
     f24: 6587972e     	fmin	z14.s, p5/m, z14.s, z25.s
     f28: 6587972f     	fmin	z15.s, p5/m, z15.s, z25.s
     f2c: 65879730     	fmin	z16.s, p5/m, z16.s, z25.s
     f30: 65879731     	fmin	z17.s, p5/m, z17.s, z25.s
     f34: 65879732     	fmin	z18.s, p5/m, z18.s, z25.s
     f38: 65879733     	fmin	z19.s, p5/m, z19.s, z25.s
     f3c: 65879734     	fmin	z20.s, p5/m, z20.s, z25.s
     f40: 65879735     	fmin	z21.s, p5/m, z21.s, z25.s
     f44: 65879736     	fmin	z22.s, p5/m, z22.s, z25.s
     f48: 65879737     	fmin	z23.s, p5/m, z23.s, z25.s
     f4c: 65869708     	fmax	z8.s, p5/m, z8.s, z24.s
     f50: 65869709     	fmax	z9.s, p5/m, z9.s, z24.s
     f54: 6586970a     	fmax	z10.s, p5/m, z10.s, z24.s
     f58: 6586970b     	fmax	z11.s, p5/m, z11.s, z24.s
     f5c: 6586970c     	fmax	z12.s, p5/m, z12.s, z24.s
     f60: 6586970d     	fmax	z13.s, p5/m, z13.s, z24.s
     f64: 6586970e     	fmax	z14.s, p5/m, z14.s, z24.s
     f68: 6586970f     	fmax	z15.s, p5/m, z15.s, z24.s
     f6c: 65869710     	fmax	z16.s, p5/m, z16.s, z24.s
     f70: 65869711     	fmax	z17.s, p5/m, z17.s, z24.s
     f74: 65869712     	fmax	z18.s, p5/m, z18.s, z24.s
     f78: 65869713     	fmax	z19.s, p5/m, z19.s, z24.s
     f7c: 65869714     	fmax	z20.s, p5/m, z20.s, z24.s
     f80: 65869715     	fmax	z21.s, p5/m, z21.s, z24.s
     f84: 65869716     	fmax	z22.s, p5/m, z22.s, z24.s
     f88: 65869717     	fmax	z23.s, p5/m, z23.s, z24.s

0000000000000f8c <label_51>:
     f8c: e540f128     	st1w	{ z8.s }, p4, [x9]
     f90: e541ed29     	st1w	{ z9.s }, p3, [x9, #0x1, mul vl]
     f94: e542e92a     	st1w	{ z10.s }, p2, [x9, #0x2, mul vl]
     f98: e543e52b     	st1w	{ z11.s }, p1, [x9, #0x3, mul vl]
     f9c: 04295089     	addvl	x9, x9, #0x4
     fa0: e540f34c     	st1w	{ z12.s }, p4, [x26]
     fa4: e541ef4d     	st1w	{ z13.s }, p3, [x26, #0x1, mul vl]
     fa8: e542eb4e     	st1w	{ z14.s }, p2, [x26, #0x2, mul vl]
     fac: e543e74f     	st1w	{ z15.s }, p1, [x26, #0x3, mul vl]
     fb0: e540f330     	st1w	{ z16.s }, p4, [x25]
     fb4: e541ef31     	st1w	{ z17.s }, p3, [x25, #0x1, mul vl]
     fb8: e542eb32     	st1w	{ z18.s }, p2, [x25, #0x2, mul vl]
     fbc: e543e733     	st1w	{ z19.s }, p1, [x25, #0x3, mul vl]
     fc0: e540f314     	st1w	{ z20.s }, p4, [x24]
     fc4: e541ef15     	st1w	{ z21.s }, p3, [x24, #0x1, mul vl]
     fc8: e542eb16     	st1w	{ z22.s }, p2, [x24, #0x2, mul vl]
     fcc: e543e717     	st1w	{ z23.s }, p1, [x24, #0x3, mul vl]
     fd0: 04b3e7eb     	decw	x11, all, mul #0x4
     fd4: eb1f017f     	cmp	x11, xzr
     fd8: 54ffd56c     	b.gt	0xa84 <label_41>
     fdc: 14000382     	b	0x1de4 <label_80>

0000000000000fe0 <label_53>:
     fe0: f9400c4b     	ldr	x11, [x2, #0x18]
     fe4: f940104a     	ldr	x10, [x2, #0x20]
     fe8: f9402049     	ldr	x9, [x2, #0x40]

0000000000000fec <label_54>:
     fec: d2800014     	mov	x20, #0x0               // =0
     ff0: 25ab1684     	whilelt	p4.s, x20, x11
     ff4: 04b0e3f4     	incw	x20
     ff8: 25ab1683     	whilelt	p3.s, x20, x11
     ffc: 04b0e3f4     	incw	x20
    1000: 25ab1682     	whilelt	p2.s, x20, x11
    1004: 04b0e3f4     	incw	x20
    1008: 25ab1681     	whilelt	p1.s, x20, x11
    100c: b40002ea     	cbz	x10, 0x1068 <label_55>
    1010: a540b548     	ld1w	{ z8.s }, p5/z, [x10]
    1014: a541b549     	ld1w	{ z9.s }, p5/z, [x10, #0x1, mul vl]
    1018: a542b54a     	ld1w	{ z10.s }, p5/z, [x10, #0x2, mul vl]
    101c: a543b54b     	ld1w	{ z11.s }, p5/z, [x10, #0x3, mul vl]
    1020: 042a508a     	addvl	x10, x10, #0x4
    1024: 0468310c     	mov	z12.d, z8.d
    1028: 0469312d     	mov	z13.d, z9.d
    102c: 04683110     	mov	z16.d, z8.d
    1030: 04693131     	mov	z17.d, z9.d
    1034: 04683114     	mov	z20.d, z8.d
    1038: 046a314e     	mov	z14.d, z10.d
    103c: 046b316f     	mov	z15.d, z11.d
    1040: 046a3152     	mov	z18.d, z10.d
    1044: 046b3173     	mov	z19.d, z11.d
    1048: 04693135     	mov	z21.d, z9.d
    104c: 046a3156     	mov	z22.d, z10.d
    1050: 046b3177     	mov	z23.d, z11.d
    1054: 04683118     	mov	z24.d, z8.d
    1058: 04693139     	mov	z25.d, z9.d
    105c: 046a315a     	mov	z26.d, z10.d
    1060: 046b317b     	mov	z27.d, z11.d
    1064: 14000030     	b	0x1124 <label_57>

0000000000001068 <label_55>:
    1068: 36000363     	tbz	w3, #0x0, 0x10d4 <label_56>
    106c: f9401454     	ldr	x20, [x2, #0x28]
    1070: a540b128     	ld1w	{ z8.s }, p4/z, [x9]
    1074: a541ad29     	ld1w	{ z9.s }, p3/z, [x9, #0x1, mul vl]
    1078: a542a92a     	ld1w	{ z10.s }, p2/z, [x9, #0x2, mul vl]
    107c: a543a52b     	ld1w	{ z11.s }, p1/z, [x9, #0x3, mul vl]
    1080: 8b140937     	add	x23, x9, x20, lsl #2
    1084: 8b140af6     	add	x22, x23, x20, lsl #2
    1088: 8b140ad5     	add	x21, x22, x20, lsl #2
    108c: a540b2ec     	ld1w	{ z12.s }, p4/z, [x23]
    1090: a541aeed     	ld1w	{ z13.s }, p3/z, [x23, #0x1, mul vl]
    1094: 8b140ab4     	add	x20, x21, x20, lsl #2
    1098: a542aaee     	ld1w	{ z14.s }, p2/z, [x23, #0x2, mul vl]
    109c: a543a6ef     	ld1w	{ z15.s }, p1/z, [x23, #0x3, mul vl]
    10a0: a540b2d0     	ld1w	{ z16.s }, p4/z, [x22]
    10a4: a541aed1     	ld1w	{ z17.s }, p3/z, [x22, #0x1, mul vl]
    10a8: a542aad2     	ld1w	{ z18.s }, p2/z, [x22, #0x2, mul vl]
    10ac: a543a6d3     	ld1w	{ z19.s }, p1/z, [x22, #0x3, mul vl]
    10b0: a540b2b4     	ld1w	{ z20.s }, p4/z, [x21]
    10b4: a541aeb5     	ld1w	{ z21.s }, p3/z, [x21, #0x1, mul vl]
    10b8: a542aab6     	ld1w	{ z22.s }, p2/z, [x21, #0x2, mul vl]
    10bc: a543a6b7     	ld1w	{ z23.s }, p1/z, [x21, #0x3, mul vl]
    10c0: a540b298     	ld1w	{ z24.s }, p4/z, [x20]
    10c4: a541ae99     	ld1w	{ z25.s }, p3/z, [x20, #0x1, mul vl]
    10c8: a542aa9a     	ld1w	{ z26.s }, p2/z, [x20, #0x2, mul vl]
    10cc: a543a69b     	ld1w	{ z27.s }, p1/z, [x20, #0x3, mul vl]
    10d0: 14000015     	b	0x1124 <label_57>

00000000000010d4 <label_56>:
    10d4: 2538c008     	mov	z8.b, #0x0              // =0
    10d8: 2538c009     	mov	z9.b, #0x0              // =0
    10dc: 2538c00a     	mov	z10.b, #0x0             // =0
    10e0: 2538c00b     	mov	z11.b, #0x0             // =0
    10e4: 2538c00c     	mov	z12.b, #0x0             // =0
    10e8: 2538c00d     	mov	z13.b, #0x0             // =0
    10ec: 2538c00e     	mov	z14.b, #0x0             // =0
    10f0: 2538c00f     	mov	z15.b, #0x0             // =0
    10f4: 2538c010     	mov	z16.b, #0x0             // =0
    10f8: 2538c011     	mov	z17.b, #0x0             // =0
    10fc: 2538c012     	mov	z18.b, #0x0             // =0
    1100: 2538c013     	mov	z19.b, #0x0             // =0
    1104: 2538c014     	mov	z20.b, #0x0             // =0
    1108: 2538c015     	mov	z21.b, #0x0             // =0
    110c: 2538c016     	mov	z22.b, #0x0             // =0
    1110: 2538c017     	mov	z23.b, #0x0             // =0
    1114: 2538c018     	mov	z24.b, #0x0             // =0
    1118: 2538c019     	mov	z25.b, #0x0             // =0
    111c: 2538c01a     	mov	z26.b, #0x0             // =0
    1120: 2538c01b     	mov	z27.b, #0x0             // =0

0000000000001124 <label_57>:
    1124: d280001c     	mov	x28, #0x0               // =0

0000000000001128 <label_58>:
    1128: f9400854     	ldr	x20, [x2, #0x10]
    112c: f9401c55     	ldr	x21, [x2, #0x38]
    1130: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
    1134: 36180203     	tbz	w3, #0x3, 0x1174 <label_59>
    1138: f87c7814     	ldr	x20, [x0, x28, lsl #3]
    113c: 8b150e94     	add	x20, x20, x21, lsl #3
    1140: f940029a     	ldr	x26, [x20]
    1144: f9400699     	ldr	x25, [x20, #0x8]
    1148: f9400a98     	ldr	x24, [x20, #0x10]
    114c: f9400e97     	ldr	x23, [x20, #0x18]
    1150: f9401296     	ldr	x22, [x20, #0x20]
    1154: b50001bc     	cbnz	x28, 0x1188 <label_60>
    1158: f9401854     	ldr	x20, [x2, #0x30]
    115c: 8b140b5a     	add	x26, x26, x20, lsl #2
    1160: 8b140b39     	add	x25, x25, x20, lsl #2
    1164: 8b140b18     	add	x24, x24, x20, lsl #2
    1168: 8b140af7     	add	x23, x23, x20, lsl #2
    116c: 8b140ad6     	add	x22, x22, x20, lsl #2
    1170: 14000006     	b	0x1188 <label_60>

0000000000001174 <label_59>:
    1174: aa0003fa     	mov	x26, x0
    1178: 8b150b59     	add	x25, x26, x21, lsl #2
    117c: 8b150b38     	add	x24, x25, x21, lsl #2
    1180: 8b150b17     	add	x23, x24, x21, lsl #2
    1184: 8b150af6     	add	x22, x23, x21, lsl #2

0000000000001188 <label_60>:
    1188: f100137f     	cmp	x27, #0x4
    118c: 54000e0d     	b.le	0x134c <label_62>

0000000000001190 <label_61>:
    1190: 25bb17e0     	whilelt	p0.s, xzr, x27
    1194: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
    1198: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
    119c: d100137b     	sub	x27, x27, #0x4
    11a0: f100137f     	cmp	x27, #0x4
    11a4: a5002340     	ld1rqw	{ z0.s }, p0/z, [x26]
    11a8: 9100435a     	add	x26, x26, #0x10
    11ac: a5002321     	ld1rqw	{ z1.s }, p0/z, [x25]
    11b0: 91004339     	add	x25, x25, #0x10
    11b4: a5002302     	ld1rqw	{ z2.s }, p0/z, [x24]
    11b8: 91004318     	add	x24, x24, #0x10
    11bc: a50022e3     	ld1rqw	{ z3.s }, p0/z, [x23]
    11c0: a50022c4     	ld1rqw	{ z4.s }, p0/z, [x22]
    11c4: 910042f7     	add	x23, x23, #0x10
    11c8: 910042d6     	add	x22, x22, #0x10
    11cc: 64a000c8     	fmla	z8.s, z6.s, z0.s[0]
    11d0: 64a100cc     	fmla	z12.s, z6.s, z1.s[0]
    11d4: 64a000e9     	fmla	z9.s, z7.s, z0.s[0]
    11d8: 64a200d0     	fmla	z16.s, z6.s, z2.s[0]
    11dc: 64a300d4     	fmla	z20.s, z6.s, z3.s[0]
    11e0: 64a400d8     	fmla	z24.s, z6.s, z4.s[0]
    11e4: 64a100ed     	fmla	z13.s, z7.s, z1.s[0]
    11e8: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
    11ec: 64a200f1     	fmla	z17.s, z7.s, z2.s[0]
    11f0: 64a300f5     	fmla	z21.s, z7.s, z3.s[0]
    11f4: 64a400f9     	fmla	z25.s, z7.s, z4.s[0]
    11f8: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
    11fc: 64a000ca     	fmla	z10.s, z6.s, z0.s[0]
    1200: 64a100ce     	fmla	z14.s, z6.s, z1.s[0]
    1204: 64a200d2     	fmla	z18.s, z6.s, z2.s[0]
    1208: 64a300d6     	fmla	z22.s, z6.s, z3.s[0]
    120c: 64a400da     	fmla	z26.s, z6.s, z4.s[0]
    1210: a544b546     	ld1w	{ z6.s }, p5/z, [x10, #0x4, mul vl]
    1214: 64a000eb     	fmla	z11.s, z7.s, z0.s[0]
    1218: 64a100ef     	fmla	z15.s, z7.s, z1.s[0]
    121c: 64a200f3     	fmla	z19.s, z7.s, z2.s[0]
    1220: 64a300f7     	fmla	z23.s, z7.s, z3.s[0]
    1224: 64a400fb     	fmla	z27.s, z7.s, z4.s[0]
    1228: a545b547     	ld1w	{ z7.s }, p5/z, [x10, #0x5, mul vl]
    122c: 64a800c8     	fmla	z8.s, z6.s, z0.s[1]
    1230: 64a900cc     	fmla	z12.s, z6.s, z1.s[1]
    1234: 64aa00d0     	fmla	z16.s, z6.s, z2.s[1]
    1238: 64ab00d4     	fmla	z20.s, z6.s, z3.s[1]
    123c: 64ac00d8     	fmla	z24.s, z6.s, z4.s[1]
    1240: a546b546     	ld1w	{ z6.s }, p5/z, [x10, #0x6, mul vl]
    1244: 64a800e9     	fmla	z9.s, z7.s, z0.s[1]
    1248: 64a900ed     	fmla	z13.s, z7.s, z1.s[1]
    124c: 64aa00f1     	fmla	z17.s, z7.s, z2.s[1]
    1250: 64ab00f5     	fmla	z21.s, z7.s, z3.s[1]
    1254: 64ac00f9     	fmla	z25.s, z7.s, z4.s[1]
    1258: a547b547     	ld1w	{ z7.s }, p5/z, [x10, #0x7, mul vl]
    125c: 042a520a     	addvl	x10, x10, #0x10
    1260: 64a800ca     	fmla	z10.s, z6.s, z0.s[1]
    1264: 64a900ce     	fmla	z14.s, z6.s, z1.s[1]
    1268: 64aa00d2     	fmla	z18.s, z6.s, z2.s[1]
    126c: 64ab00d6     	fmla	z22.s, z6.s, z3.s[1]
    1270: 64ac00da     	fmla	z26.s, z6.s, z4.s[1]
    1274: 64a800eb     	fmla	z11.s, z7.s, z0.s[1]
    1278: 64a900ef     	fmla	z15.s, z7.s, z1.s[1]
    127c: a548b546     	ld1w	{ z6.s }, p5/z, [x10, #-0x8, mul vl]
    1280: 64aa00f3     	fmla	z19.s, z7.s, z2.s[1]
    1284: 64ab00f7     	fmla	z23.s, z7.s, z3.s[1]
    1288: 64ac00fb     	fmla	z27.s, z7.s, z4.s[1]
    128c: a549b547     	ld1w	{ z7.s }, p5/z, [x10, #-0x7, mul vl]
    1290: 64b000c8     	fmla	z8.s, z6.s, z0.s[2]
    1294: 64b100cc     	fmla	z12.s, z6.s, z1.s[2]
    1298: 64b200d0     	fmla	z16.s, z6.s, z2.s[2]
    129c: 64b300d4     	fmla	z20.s, z6.s, z3.s[2]
    12a0: 64b400d8     	fmla	z24.s, z6.s, z4.s[2]
    12a4: a54ab546     	ld1w	{ z6.s }, p5/z, [x10, #-0x6, mul vl]
    12a8: 64b000e9     	fmla	z9.s, z7.s, z0.s[2]
    12ac: 64b100ed     	fmla	z13.s, z7.s, z1.s[2]
    12b0: 64b200f1     	fmla	z17.s, z7.s, z2.s[2]
    12b4: 64b300f5     	fmla	z21.s, z7.s, z3.s[2]
    12b8: 64b400f9     	fmla	z25.s, z7.s, z4.s[2]
    12bc: a54bb547     	ld1w	{ z7.s }, p5/z, [x10, #-0x5, mul vl]
    12c0: 64b000ca     	fmla	z10.s, z6.s, z0.s[2]
    12c4: 64b100ce     	fmla	z14.s, z6.s, z1.s[2]
    12c8: 64b200d2     	fmla	z18.s, z6.s, z2.s[2]
    12cc: 64b300d6     	fmla	z22.s, z6.s, z3.s[2]
    12d0: 64b400da     	fmla	z26.s, z6.s, z4.s[2]
    12d4: a54cb546     	ld1w	{ z6.s }, p5/z, [x10, #-0x4, mul vl]
    12d8: 64b000eb     	fmla	z11.s, z7.s, z0.s[2]
    12dc: 64b100ef     	fmla	z15.s, z7.s, z1.s[2]
    12e0: 64b200f3     	fmla	z19.s, z7.s, z2.s[2]
    12e4: 64b300f7     	fmla	z23.s, z7.s, z3.s[2]
    12e8: 64b400fb     	fmla	z27.s, z7.s, z4.s[2]
    12ec: a54db547     	ld1w	{ z7.s }, p5/z, [x10, #-0x3, mul vl]
    12f0: 64b800c8     	fmla	z8.s, z6.s, z0.s[3]
    12f4: 64b900cc     	fmla	z12.s, z6.s, z1.s[3]
    12f8: 64ba00d0     	fmla	z16.s, z6.s, z2.s[3]
    12fc: 64bb00d4     	fmla	z20.s, z6.s, z3.s[3]
    1300: 64bc00d8     	fmla	z24.s, z6.s, z4.s[3]
    1304: a54eb546     	ld1w	{ z6.s }, p5/z, [x10, #-0x2, mul vl]
    1308: 64b800e9     	fmla	z9.s, z7.s, z0.s[3]
    130c: 64b900ed     	fmla	z13.s, z7.s, z1.s[3]
    1310: 64ba00f1     	fmla	z17.s, z7.s, z2.s[3]
    1314: 64bb00f5     	fmla	z21.s, z7.s, z3.s[3]
    1318: 64bc00f9     	fmla	z25.s, z7.s, z4.s[3]
    131c: a54fb547     	ld1w	{ z7.s }, p5/z, [x10, #-0x1, mul vl]
    1320: 64b800ca     	fmla	z10.s, z6.s, z0.s[3]
    1324: 64b900ce     	fmla	z14.s, z6.s, z1.s[3]
    1328: 64ba00d2     	fmla	z18.s, z6.s, z2.s[3]
    132c: 64bb00d6     	fmla	z22.s, z6.s, z3.s[3]
    1330: 64bc00da     	fmla	z26.s, z6.s, z4.s[3]
    1334: 64b800eb     	fmla	z11.s, z7.s, z0.s[3]
    1338: 64b900ef     	fmla	z15.s, z7.s, z1.s[3]
    133c: 64ba00f3     	fmla	z19.s, z7.s, z2.s[3]
    1340: 64bb00f7     	fmla	z23.s, z7.s, z3.s[3]
    1344: 64bc00fb     	fmla	z27.s, z7.s, z4.s[3]
    1348: 54fff24c     	b.gt	0x1190 <label_61>

000000000000134c <label_62>:
    134c: 25bb17e0     	whilelt	p0.s, xzr, x27
    1350: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
    1354: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
    1358: f100077b     	subs	x27, x27, #0x1
    135c: a5002340     	ld1rqw	{ z0.s }, p0/z, [x26]
    1360: a5002321     	ld1rqw	{ z1.s }, p0/z, [x25]
    1364: a5002302     	ld1rqw	{ z2.s }, p0/z, [x24]
    1368: a50022e3     	ld1rqw	{ z3.s }, p0/z, [x23]
    136c: a50022c4     	ld1rqw	{ z4.s }, p0/z, [x22]
    1370: 64a000c8     	fmla	z8.s, z6.s, z0.s[0]
    1374: 64a100cc     	fmla	z12.s, z6.s, z1.s[0]
    1378: 64a000e9     	fmla	z9.s, z7.s, z0.s[0]
    137c: 64a100ed     	fmla	z13.s, z7.s, z1.s[0]
    1380: 64a200d0     	fmla	z16.s, z6.s, z2.s[0]
    1384: 64a300d4     	fmla	z20.s, z6.s, z3.s[0]
    1388: 64a400d8     	fmla	z24.s, z6.s, z4.s[0]
    138c: 64a200f1     	fmla	z17.s, z7.s, z2.s[0]
    1390: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
    1394: 64a300f5     	fmla	z21.s, z7.s, z3.s[0]
    1398: 64a400f9     	fmla	z25.s, z7.s, z4.s[0]
    139c: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
    13a0: 042a508a     	addvl	x10, x10, #0x4
    13a4: 64a000ca     	fmla	z10.s, z6.s, z0.s[0]
    13a8: 64a100ce     	fmla	z14.s, z6.s, z1.s[0]
    13ac: 64a200d2     	fmla	z18.s, z6.s, z2.s[0]
    13b0: 64a300d6     	fmla	z22.s, z6.s, z3.s[0]
    13b4: 64a400da     	fmla	z26.s, z6.s, z4.s[0]
    13b8: 64a000eb     	fmla	z11.s, z7.s, z0.s[0]
    13bc: 64a100ef     	fmla	z15.s, z7.s, z1.s[0]
    13c0: 64a200f3     	fmla	z19.s, z7.s, z2.s[0]
    13c4: 64a300f7     	fmla	z23.s, z7.s, z3.s[0]
    13c8: 64a400fb     	fmla	z27.s, z7.s, z4.s[0]
    13cc: 54000a0d     	b.le	0x150c <label_63>
    13d0: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
    13d4: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
    13d8: f100077b     	subs	x27, x27, #0x1
    13dc: 64a800c8     	fmla	z8.s, z6.s, z0.s[1]
    13e0: 64a900cc     	fmla	z12.s, z6.s, z1.s[1]
    13e4: 64aa00d0     	fmla	z16.s, z6.s, z2.s[1]
    13e8: 64ab00d4     	fmla	z20.s, z6.s, z3.s[1]
    13ec: 64ac00d8     	fmla	z24.s, z6.s, z4.s[1]
    13f0: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
    13f4: 64a800e9     	fmla	z9.s, z7.s, z0.s[1]
    13f8: 64a900ed     	fmla	z13.s, z7.s, z1.s[1]
    13fc: 64aa00f1     	fmla	z17.s, z7.s, z2.s[1]
    1400: 64ab00f5     	fmla	z21.s, z7.s, z3.s[1]
    1404: 64ac00f9     	fmla	z25.s, z7.s, z4.s[1]
    1408: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
    140c: 64a800ca     	fmla	z10.s, z6.s, z0.s[1]
    1410: 042a508a     	addvl	x10, x10, #0x4
    1414: 64a900ce     	fmla	z14.s, z6.s, z1.s[1]
    1418: 64aa00d2     	fmla	z18.s, z6.s, z2.s[1]
    141c: 64ab00d6     	fmla	z22.s, z6.s, z3.s[1]
    1420: 64ac00da     	fmla	z26.s, z6.s, z4.s[1]
    1424: 64a800eb     	fmla	z11.s, z7.s, z0.s[1]
    1428: 64a900ef     	fmla	z15.s, z7.s, z1.s[1]
    142c: 64aa00f3     	fmla	z19.s, z7.s, z2.s[1]
    1430: 64ab00f7     	fmla	z23.s, z7.s, z3.s[1]
    1434: 64ac00fb     	fmla	z27.s, z7.s, z4.s[1]
    1438: 540006ad     	b.le	0x150c <label_63>
    143c: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
    1440: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
    1444: f100077b     	subs	x27, x27, #0x1
    1448: 64b000c8     	fmla	z8.s, z6.s, z0.s[2]
    144c: 64b100cc     	fmla	z12.s, z6.s, z1.s[2]
    1450: 64b200d0     	fmla	z16.s, z6.s, z2.s[2]
    1454: 64b300d4     	fmla	z20.s, z6.s, z3.s[2]
    1458: 64b400d8     	fmla	z24.s, z6.s, z4.s[2]
    145c: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
    1460: 64b000e9     	fmla	z9.s, z7.s, z0.s[2]
    1464: 64b100ed     	fmla	z13.s, z7.s, z1.s[2]
    1468: 64b200f1     	fmla	z17.s, z7.s, z2.s[2]
    146c: 64b300f5     	fmla	z21.s, z7.s, z3.s[2]
    1470: 64b400f9     	fmla	z25.s, z7.s, z4.s[2]
    1474: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
    1478: 64b000ca     	fmla	z10.s, z6.s, z0.s[2]
    147c: 042a508a     	addvl	x10, x10, #0x4
    1480: 64b100ce     	fmla	z14.s, z6.s, z1.s[2]
    1484: 64b200d2     	fmla	z18.s, z6.s, z2.s[2]
    1488: 64b300d6     	fmla	z22.s, z6.s, z3.s[2]
    148c: 64b400da     	fmla	z26.s, z6.s, z4.s[2]
    1490: 64b000eb     	fmla	z11.s, z7.s, z0.s[2]
    1494: 64b100ef     	fmla	z15.s, z7.s, z1.s[2]
    1498: 64b200f3     	fmla	z19.s, z7.s, z2.s[2]
    149c: 64b300f7     	fmla	z23.s, z7.s, z3.s[2]
    14a0: 64b400fb     	fmla	z27.s, z7.s, z4.s[2]
    14a4: 5400034d     	b.le	0x150c <label_63>
    14a8: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
    14ac: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
    14b0: 64b800c8     	fmla	z8.s, z6.s, z0.s[3]
    14b4: 64b900cc     	fmla	z12.s, z6.s, z1.s[3]
    14b8: 64ba00d0     	fmla	z16.s, z6.s, z2.s[3]
    14bc: 64bb00d4     	fmla	z20.s, z6.s, z3.s[3]
    14c0: 64bc00d8     	fmla	z24.s, z6.s, z4.s[3]
    14c4: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
    14c8: 64b800e9     	fmla	z9.s, z7.s, z0.s[3]
    14cc: 64b900ed     	fmla	z13.s, z7.s, z1.s[3]
    14d0: 64ba00f1     	fmla	z17.s, z7.s, z2.s[3]
    14d4: 64bb00f5     	fmla	z21.s, z7.s, z3.s[3]
    14d8: 64bc00f9     	fmla	z25.s, z7.s, z4.s[3]
    14dc: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
    14e0: 042a508a     	addvl	x10, x10, #0x4
    14e4: 64b800ca     	fmla	z10.s, z6.s, z0.s[3]
    14e8: 64b900ce     	fmla	z14.s, z6.s, z1.s[3]
    14ec: 64ba00d2     	fmla	z18.s, z6.s, z2.s[3]
    14f0: 64bb00d6     	fmla	z22.s, z6.s, z3.s[3]
    14f4: 64bc00da     	fmla	z26.s, z6.s, z4.s[3]
    14f8: 64b800eb     	fmla	z11.s, z7.s, z0.s[3]
    14fc: 64b900ef     	fmla	z15.s, z7.s, z1.s[3]
    1500: 64ba00f3     	fmla	z19.s, z7.s, z2.s[3]
    1504: 64bb00f7     	fmla	z23.s, z7.s, z3.s[3]
    1508: 64bc00fb     	fmla	z27.s, z7.s, z4.s[3]

000000000000150c <label_63>:
    150c: b9400854     	ldr	w20, [x2, #0x8]
    1510: 9100079c     	add	x28, x28, #0x1
    1514: eb14039f     	cmp	x28, x20
    1518: 54ffe081     	b.ne	0x1128 <label_58>
    151c: f9401454     	ldr	x20, [x2, #0x28]
    1520: 8b14093a     	add	x26, x9, x20, lsl #2
    1524: 8b140b59     	add	x25, x26, x20, lsl #2
    1528: 8b140b38     	add	x24, x25, x20, lsl #2
    152c: 8b140b17     	add	x23, x24, x20, lsl #2
    1530: 360805a3     	tbz	w3, #0x1, 0x15e4 <label_64>
    1534: 91000055     	add	x21, x2, #0x0
    1538: 91001054     	add	x20, x2, #0x4
    153c: 8540d6bd     	ld1rw	{ z29.s }, p5/z, [x21]
    1540: 8540d69c     	ld1rw	{ z28.s }, p5/z, [x20]
    1544: 658797a8     	fmin	z8.s, p5/m, z8.s, z29.s
    1548: 658797a9     	fmin	z9.s, p5/m, z9.s, z29.s
    154c: 658797aa     	fmin	z10.s, p5/m, z10.s, z29.s
    1550: 658797ab     	fmin	z11.s, p5/m, z11.s, z29.s
    1554: 658797ac     	fmin	z12.s, p5/m, z12.s, z29.s
    1558: 658797ad     	fmin	z13.s, p5/m, z13.s, z29.s
    155c: 658797ae     	fmin	z14.s, p5/m, z14.s, z29.s
    1560: 658797af     	fmin	z15.s, p5/m, z15.s, z29.s
    1564: 658797b0     	fmin	z16.s, p5/m, z16.s, z29.s
    1568: 658797b1     	fmin	z17.s, p5/m, z17.s, z29.s
    156c: 658797b2     	fmin	z18.s, p5/m, z18.s, z29.s
    1570: 658797b3     	fmin	z19.s, p5/m, z19.s, z29.s
    1574: 658797b4     	fmin	z20.s, p5/m, z20.s, z29.s
    1578: 658797b5     	fmin	z21.s, p5/m, z21.s, z29.s
    157c: 658797b6     	fmin	z22.s, p5/m, z22.s, z29.s
    1580: 658797b7     	fmin	z23.s, p5/m, z23.s, z29.s
    1584: 658797b8     	fmin	z24.s, p5/m, z24.s, z29.s
    1588: 658797b9     	fmin	z25.s, p5/m, z25.s, z29.s
    158c: 658797ba     	fmin	z26.s, p5/m, z26.s, z29.s
    1590: 658797bb     	fmin	z27.s, p5/m, z27.s, z29.s
    1594: 65869788     	fmax	z8.s, p5/m, z8.s, z28.s
    1598: 65869789     	fmax	z9.s, p5/m, z9.s, z28.s
    159c: 6586978a     	fmax	z10.s, p5/m, z10.s, z28.s
    15a0: 6586978b     	fmax	z11.s, p5/m, z11.s, z28.s
    15a4: 6586978c     	fmax	z12.s, p5/m, z12.s, z28.s
    15a8: 6586978d     	fmax	z13.s, p5/m, z13.s, z28.s
    15ac: 6586978e     	fmax	z14.s, p5/m, z14.s, z28.s
    15b0: 6586978f     	fmax	z15.s, p5/m, z15.s, z28.s
    15b4: 65869790     	fmax	z16.s, p5/m, z16.s, z28.s
    15b8: 65869791     	fmax	z17.s, p5/m, z17.s, z28.s
    15bc: 65869792     	fmax	z18.s, p5/m, z18.s, z28.s
    15c0: 65869793     	fmax	z19.s, p5/m, z19.s, z28.s
    15c4: 65869794     	fmax	z20.s, p5/m, z20.s, z28.s
    15c8: 65869795     	fmax	z21.s, p5/m, z21.s, z28.s
    15cc: 65869796     	fmax	z22.s, p5/m, z22.s, z28.s
    15d0: 65869797     	fmax	z23.s, p5/m, z23.s, z28.s
    15d4: 65869798     	fmax	z24.s, p5/m, z24.s, z28.s
    15d8: 65869799     	fmax	z25.s, p5/m, z25.s, z28.s
    15dc: 6586979a     	fmax	z26.s, p5/m, z26.s, z28.s
    15e0: 6586979b     	fmax	z27.s, p5/m, z27.s, z28.s

00000000000015e4 <label_64>:
    15e4: e540f128     	st1w	{ z8.s }, p4, [x9]
    15e8: e541ed29     	st1w	{ z9.s }, p3, [x9, #0x1, mul vl]
    15ec: e542e92a     	st1w	{ z10.s }, p2, [x9, #0x2, mul vl]
    15f0: e543e52b     	st1w	{ z11.s }, p1, [x9, #0x3, mul vl]
    15f4: 04295089     	addvl	x9, x9, #0x4
    15f8: e540f34c     	st1w	{ z12.s }, p4, [x26]
    15fc: e541ef4d     	st1w	{ z13.s }, p3, [x26, #0x1, mul vl]
    1600: e542eb4e     	st1w	{ z14.s }, p2, [x26, #0x2, mul vl]
    1604: e543e74f     	st1w	{ z15.s }, p1, [x26, #0x3, mul vl]
    1608: e540f330     	st1w	{ z16.s }, p4, [x25]
    160c: e541ef31     	st1w	{ z17.s }, p3, [x25, #0x1, mul vl]
    1610: e542eb32     	st1w	{ z18.s }, p2, [x25, #0x2, mul vl]
    1614: e543e733     	st1w	{ z19.s }, p1, [x25, #0x3, mul vl]
    1618: e540f314     	st1w	{ z20.s }, p4, [x24]
    161c: e541ef15     	st1w	{ z21.s }, p3, [x24, #0x1, mul vl]
    1620: e542eb16     	st1w	{ z22.s }, p2, [x24, #0x2, mul vl]
    1624: e543e717     	st1w	{ z23.s }, p1, [x24, #0x3, mul vl]
    1628: e540f2f8     	st1w	{ z24.s }, p4, [x23]
    162c: e541eef9     	st1w	{ z25.s }, p3, [x23, #0x1, mul vl]
    1630: e542eafa     	st1w	{ z26.s }, p2, [x23, #0x2, mul vl]
    1634: e543e6fb     	st1w	{ z27.s }, p1, [x23, #0x3, mul vl]
    1638: 04b3e7eb     	decw	x11, all, mul #0x4
    163c: eb1f017f     	cmp	x11, xzr
    1640: 54ffcd6c     	b.gt	0xfec <label_54>
    1644: 140001e8     	b	0x1de4 <label_80>

0000000000001648 <label_66>:
    1648: f9401455     	ldr	x21, [x2, #0x28]
    164c: f9402049     	ldr	x9, [x2, #0x40]
    1650: d2800314     	mov	x20, #0x18              // =24
    1654: f9400c4b     	ldr	x11, [x2, #0x18]
    1658: f940104a     	ldr	x10, [x2, #0x20]
    165c: 9b1426b4     	madd	x20, x21, x20, x9
    1660: f9002054     	str	x20, [x2, #0x40]

0000000000001664 <label_67>:
    1664: d2800014     	mov	x20, #0x0               // =0
    1668: 25ab1684     	whilelt	p4.s, x20, x11
    166c: 04b0e3f4     	incw	x20
    1670: 25ab1683     	whilelt	p3.s, x20, x11
    1674: 04b0e3f4     	incw	x20
    1678: 25ab1682     	whilelt	p2.s, x20, x11
    167c: 04b0e3f4     	incw	x20
    1680: 25ab1681     	whilelt	p1.s, x20, x11
    1684: b400036a     	cbz	x10, 0x16f0 <label_68>
    1688: a540b548     	ld1w	{ z8.s }, p5/z, [x10]
    168c: a541b549     	ld1w	{ z9.s }, p5/z, [x10, #0x1, mul vl]
    1690: a542b54a     	ld1w	{ z10.s }, p5/z, [x10, #0x2, mul vl]
    1694: a543b54b     	ld1w	{ z11.s }, p5/z, [x10, #0x3, mul vl]
    1698: 042a508a     	addvl	x10, x10, #0x4
    169c: 0468310c     	mov	z12.d, z8.d
    16a0: 0469312d     	mov	z13.d, z9.d
    16a4: 04683110     	mov	z16.d, z8.d
    16a8: 04693131     	mov	z17.d, z9.d
    16ac: 04683114     	mov	z20.d, z8.d
    16b0: 046a314e     	mov	z14.d, z10.d
    16b4: 046b316f     	mov	z15.d, z11.d
    16b8: 046a3152     	mov	z18.d, z10.d
    16bc: 046b3173     	mov	z19.d, z11.d
    16c0: 04693135     	mov	z21.d, z9.d
    16c4: 046a3156     	mov	z22.d, z10.d
    16c8: 046b3177     	mov	z23.d, z11.d
    16cc: 04683118     	mov	z24.d, z8.d
    16d0: 04693139     	mov	z25.d, z9.d
    16d4: 046a315a     	mov	z26.d, z10.d
    16d8: 046b317b     	mov	z27.d, z11.d
    16dc: 0468311c     	mov	z28.d, z8.d
    16e0: 0469313d     	mov	z29.d, z9.d
    16e4: 046a315e     	mov	z30.d, z10.d
    16e8: 046b317f     	mov	z31.d, z11.d
    16ec: 14000039     	b	0x17d0 <label_70>

00000000000016f0 <label_68>:
    16f0: 36000403     	tbz	w3, #0x0, 0x1770 <label_69>
    16f4: f9401454     	ldr	x20, [x2, #0x28]
    16f8: a540b128     	ld1w	{ z8.s }, p4/z, [x9]
    16fc: a541ad29     	ld1w	{ z9.s }, p3/z, [x9, #0x1, mul vl]
    1700: a542a92a     	ld1w	{ z10.s }, p2/z, [x9, #0x2, mul vl]
    1704: a543a52b     	ld1w	{ z11.s }, p1/z, [x9, #0x3, mul vl]
    1708: 8b140938     	add	x24, x9, x20, lsl #2
    170c: 8b140b17     	add	x23, x24, x20, lsl #2
    1710: 8b140af6     	add	x22, x23, x20, lsl #2
    1714: a540b30c     	ld1w	{ z12.s }, p4/z, [x24]
    1718: a541af0d     	ld1w	{ z13.s }, p3/z, [x24, #0x1, mul vl]
    171c: 8b140ad5     	add	x21, x22, x20, lsl #2
    1720: 8b140ab4     	add	x20, x21, x20, lsl #2
    1724: a542ab0e     	ld1w	{ z14.s }, p2/z, [x24, #0x2, mul vl]
    1728: a543a70f     	ld1w	{ z15.s }, p1/z, [x24, #0x3, mul vl]
    172c: a540b2f0     	ld1w	{ z16.s }, p4/z, [x23]
    1730: a541aef1     	ld1w	{ z17.s }, p3/z, [x23, #0x1, mul vl]
    1734: a542aaf2     	ld1w	{ z18.s }, p2/z, [x23, #0x2, mul vl]
    1738: a543a6f3     	ld1w	{ z19.s }, p1/z, [x23, #0x3, mul vl]
    173c: a540b2d4     	ld1w	{ z20.s }, p4/z, [x22]
    1740: a541aed5     	ld1w	{ z21.s }, p3/z, [x22, #0x1, mul vl]
    1744: a542aad6     	ld1w	{ z22.s }, p2/z, [x22, #0x2, mul vl]
    1748: a543a6d7     	ld1w	{ z23.s }, p1/z, [x22, #0x3, mul vl]
    174c: a540b2b8     	ld1w	{ z24.s }, p4/z, [x21]
    1750: a541aeb9     	ld1w	{ z25.s }, p3/z, [x21, #0x1, mul vl]
    1754: a542aaba     	ld1w	{ z26.s }, p2/z, [x21, #0x2, mul vl]
    1758: a543a6bb     	ld1w	{ z27.s }, p1/z, [x21, #0x3, mul vl]
    175c: a540b29c     	ld1w	{ z28.s }, p4/z, [x20]
    1760: a541ae9d     	ld1w	{ z29.s }, p3/z, [x20, #0x1, mul vl]
    1764: a542aa9e     	ld1w	{ z30.s }, p2/z, [x20, #0x2, mul vl]
    1768: a543a69f     	ld1w	{ z31.s }, p1/z, [x20, #0x3, mul vl]
    176c: 14000019     	b	0x17d0 <label_70>

0000000000001770 <label_69>:
    1770: 2538c008     	mov	z8.b, #0x0              // =0
    1774: 2538c009     	mov	z9.b, #0x0              // =0
    1778: 2538c00a     	mov	z10.b, #0x0             // =0
    177c: 2538c00b     	mov	z11.b, #0x0             // =0
    1780: 2538c00c     	mov	z12.b, #0x0             // =0
    1784: 2538c00d     	mov	z13.b, #0x0             // =0
    1788: 2538c00e     	mov	z14.b, #0x0             // =0
    178c: 2538c00f     	mov	z15.b, #0x0             // =0
    1790: 2538c010     	mov	z16.b, #0x0             // =0
    1794: 2538c011     	mov	z17.b, #0x0             // =0
    1798: 2538c012     	mov	z18.b, #0x0             // =0
    179c: 2538c013     	mov	z19.b, #0x0             // =0
    17a0: 2538c014     	mov	z20.b, #0x0             // =0
    17a4: 2538c015     	mov	z21.b, #0x0             // =0
    17a8: 2538c016     	mov	z22.b, #0x0             // =0
    17ac: 2538c017     	mov	z23.b, #0x0             // =0
    17b0: 2538c018     	mov	z24.b, #0x0             // =0
    17b4: 2538c019     	mov	z25.b, #0x0             // =0
    17b8: 2538c01a     	mov	z26.b, #0x0             // =0
    17bc: 2538c01b     	mov	z27.b, #0x0             // =0
    17c0: 2538c01c     	mov	z28.b, #0x0             // =0
    17c4: 2538c01d     	mov	z29.b, #0x0             // =0
    17c8: 2538c01e     	mov	z30.b, #0x0             // =0
    17cc: 2538c01f     	mov	z31.b, #0x0             // =0

00000000000017d0 <label_70>:
    17d0: d280001c     	mov	x28, #0x0               // =0

00000000000017d4 <label_71>:
    17d4: f9400854     	ldr	x20, [x2, #0x10]
    17d8: f9401c55     	ldr	x21, [x2, #0x38]
    17dc: b87c7a9b     	ldr	w27, [x20, x28, lsl #2]
    17e0: 36180243     	tbz	w3, #0x3, 0x1828 <label_72>
    17e4: f87c7814     	ldr	x20, [x0, x28, lsl #3]
    17e8: 8b150e94     	add	x20, x20, x21, lsl #3
    17ec: f940029a     	ldr	x26, [x20]
    17f0: f9400699     	ldr	x25, [x20, #0x8]
    17f4: f9400a98     	ldr	x24, [x20, #0x10]
    17f8: f9400e97     	ldr	x23, [x20, #0x18]
    17fc: f9401296     	ldr	x22, [x20, #0x20]
    1800: f9401695     	ldr	x21, [x20, #0x28]
    1804: b50001fc     	cbnz	x28, 0x1840 <label_73>
    1808: f9401854     	ldr	x20, [x2, #0x30]
    180c: 8b140b5a     	add	x26, x26, x20, lsl #2
    1810: 8b140b39     	add	x25, x25, x20, lsl #2
    1814: 8b140b18     	add	x24, x24, x20, lsl #2
    1818: 8b140af7     	add	x23, x23, x20, lsl #2
    181c: 8b140ad6     	add	x22, x22, x20, lsl #2
    1820: 8b140ab5     	add	x21, x21, x20, lsl #2
    1824: 14000007     	b	0x1840 <label_73>

0000000000001828 <label_72>:
    1828: aa0003fa     	mov	x26, x0
    182c: 8b150b59     	add	x25, x26, x21, lsl #2
    1830: 8b150b38     	add	x24, x25, x21, lsl #2
    1834: 8b150b17     	add	x23, x24, x21, lsl #2
    1838: 8b150af6     	add	x22, x23, x21, lsl #2
    183c: 8b150ad5     	add	x21, x22, x21, lsl #2

0000000000001840 <label_73>:
    1840: f100137f     	cmp	x27, #0x4
    1844: 5400104d     	b.le	0x1a4c <label_75>

0000000000001848 <label_74>:
    1848: 25bb17e0     	whilelt	p0.s, xzr, x27
    184c: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
    1850: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
    1854: d100137b     	sub	x27, x27, #0x4
    1858: f100137f     	cmp	x27, #0x4
    185c: a5002340     	ld1rqw	{ z0.s }, p0/z, [x26]
    1860: 9100435a     	add	x26, x26, #0x10
    1864: a5002321     	ld1rqw	{ z1.s }, p0/z, [x25]
    1868: 91004339     	add	x25, x25, #0x10
    186c: a5002302     	ld1rqw	{ z2.s }, p0/z, [x24]
    1870: 91004318     	add	x24, x24, #0x10
    1874: a50022e3     	ld1rqw	{ z3.s }, p0/z, [x23]
    1878: a50022c4     	ld1rqw	{ z4.s }, p0/z, [x22]
    187c: a50022a5     	ld1rqw	{ z5.s }, p0/z, [x21]
    1880: 910042f7     	add	x23, x23, #0x10
    1884: 910042d6     	add	x22, x22, #0x10
    1888: 64a000c8     	fmla	z8.s, z6.s, z0.s[0]
    188c: 64a100cc     	fmla	z12.s, z6.s, z1.s[0]
    1890: 910042b5     	add	x21, x21, #0x10
    1894: 64a200d0     	fmla	z16.s, z6.s, z2.s[0]
    1898: 64a300d4     	fmla	z20.s, z6.s, z3.s[0]
    189c: 64a400d8     	fmla	z24.s, z6.s, z4.s[0]
    18a0: 64a500dc     	fmla	z28.s, z6.s, z5.s[0]
    18a4: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
    18a8: 64a000e9     	fmla	z9.s, z7.s, z0.s[0]
    18ac: 64a100ed     	fmla	z13.s, z7.s, z1.s[0]
    18b0: 64a200f1     	fmla	z17.s, z7.s, z2.s[0]
    18b4: 64a300f5     	fmla	z21.s, z7.s, z3.s[0]
    18b8: 64a400f9     	fmla	z25.s, z7.s, z4.s[0]
    18bc: 64a500fd     	fmla	z29.s, z7.s, z5.s[0]
    18c0: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
    18c4: 64a000ca     	fmla	z10.s, z6.s, z0.s[0]
    18c8: 64a100ce     	fmla	z14.s, z6.s, z1.s[0]
    18cc: 64a200d2     	fmla	z18.s, z6.s, z2.s[0]
    18d0: 64a300d6     	fmla	z22.s, z6.s, z3.s[0]
    18d4: 64a400da     	fmla	z26.s, z6.s, z4.s[0]
    18d8: 64a500de     	fmla	z30.s, z6.s, z5.s[0]
    18dc: a544b546     	ld1w	{ z6.s }, p5/z, [x10, #0x4, mul vl]
    18e0: 64a000eb     	fmla	z11.s, z7.s, z0.s[0]
    18e4: 64a100ef     	fmla	z15.s, z7.s, z1.s[0]
    18e8: 64a200f3     	fmla	z19.s, z7.s, z2.s[0]
    18ec: 64a300f7     	fmla	z23.s, z7.s, z3.s[0]
    18f0: 64a400fb     	fmla	z27.s, z7.s, z4.s[0]
    18f4: 64a500ff     	fmla	z31.s, z7.s, z5.s[0]
    18f8: a545b547     	ld1w	{ z7.s }, p5/z, [x10, #0x5, mul vl]
    18fc: 64a800c8     	fmla	z8.s, z6.s, z0.s[1]
    1900: 64a900cc     	fmla	z12.s, z6.s, z1.s[1]
    1904: 64aa00d0     	fmla	z16.s, z6.s, z2.s[1]
    1908: 64ab00d4     	fmla	z20.s, z6.s, z3.s[1]
    190c: 64ac00d8     	fmla	z24.s, z6.s, z4.s[1]
    1910: 64ad00dc     	fmla	z28.s, z6.s, z5.s[1]
    1914: a546b546     	ld1w	{ z6.s }, p5/z, [x10, #0x6, mul vl]
    1918: 64a800e9     	fmla	z9.s, z7.s, z0.s[1]
    191c: 64a900ed     	fmla	z13.s, z7.s, z1.s[1]
    1920: 64aa00f1     	fmla	z17.s, z7.s, z2.s[1]
    1924: 64ab00f5     	fmla	z21.s, z7.s, z3.s[1]
    1928: 64ac00f9     	fmla	z25.s, z7.s, z4.s[1]
    192c: 64ad00fd     	fmla	z29.s, z7.s, z5.s[1]
    1930: a547b547     	ld1w	{ z7.s }, p5/z, [x10, #0x7, mul vl]
    1934: 042a520a     	addvl	x10, x10, #0x10
    1938: 64a800ca     	fmla	z10.s, z6.s, z0.s[1]
    193c: 64a900ce     	fmla	z14.s, z6.s, z1.s[1]
    1940: 64aa00d2     	fmla	z18.s, z6.s, z2.s[1]
    1944: 64ab00d6     	fmla	z22.s, z6.s, z3.s[1]
    1948: 64ac00da     	fmla	z26.s, z6.s, z4.s[1]
    194c: 64ad00de     	fmla	z30.s, z6.s, z5.s[1]
    1950: a548b546     	ld1w	{ z6.s }, p5/z, [x10, #-0x8, mul vl]
    1954: 64a800eb     	fmla	z11.s, z7.s, z0.s[1]
    1958: 64a900ef     	fmla	z15.s, z7.s, z1.s[1]
    195c: 64aa00f3     	fmla	z19.s, z7.s, z2.s[1]
    1960: 64ab00f7     	fmla	z23.s, z7.s, z3.s[1]
    1964: 64ac00fb     	fmla	z27.s, z7.s, z4.s[1]
    1968: 64ad00ff     	fmla	z31.s, z7.s, z5.s[1]
    196c: a549b547     	ld1w	{ z7.s }, p5/z, [x10, #-0x7, mul vl]
    1970: 64b000c8     	fmla	z8.s, z6.s, z0.s[2]
    1974: 64b100cc     	fmla	z12.s, z6.s, z1.s[2]
    1978: 64b200d0     	fmla	z16.s, z6.s, z2.s[2]
    197c: 64b300d4     	fmla	z20.s, z6.s, z3.s[2]
    1980: 64b400d8     	fmla	z24.s, z6.s, z4.s[2]
    1984: 64b500dc     	fmla	z28.s, z6.s, z5.s[2]
    1988: a54ab546     	ld1w	{ z6.s }, p5/z, [x10, #-0x6, mul vl]
    198c: 64b000e9     	fmla	z9.s, z7.s, z0.s[2]
    1990: 64b100ed     	fmla	z13.s, z7.s, z1.s[2]
    1994: 64b200f1     	fmla	z17.s, z7.s, z2.s[2]
    1998: 64b300f5     	fmla	z21.s, z7.s, z3.s[2]
    199c: 64b400f9     	fmla	z25.s, z7.s, z4.s[2]
    19a0: 64b500fd     	fmla	z29.s, z7.s, z5.s[2]
    19a4: a54bb547     	ld1w	{ z7.s }, p5/z, [x10, #-0x5, mul vl]
    19a8: 64b000ca     	fmla	z10.s, z6.s, z0.s[2]
    19ac: 64b100ce     	fmla	z14.s, z6.s, z1.s[2]
    19b0: 64b200d2     	fmla	z18.s, z6.s, z2.s[2]
    19b4: 64b300d6     	fmla	z22.s, z6.s, z3.s[2]
    19b8: 64b400da     	fmla	z26.s, z6.s, z4.s[2]
    19bc: 64b500de     	fmla	z30.s, z6.s, z5.s[2]
    19c0: a54cb546     	ld1w	{ z6.s }, p5/z, [x10, #-0x4, mul vl]
    19c4: 64b000eb     	fmla	z11.s, z7.s, z0.s[2]
    19c8: 64b100ef     	fmla	z15.s, z7.s, z1.s[2]
    19cc: 64b200f3     	fmla	z19.s, z7.s, z2.s[2]
    19d0: 64b300f7     	fmla	z23.s, z7.s, z3.s[2]
    19d4: 64b400fb     	fmla	z27.s, z7.s, z4.s[2]
    19d8: 64b500ff     	fmla	z31.s, z7.s, z5.s[2]
    19dc: a54db547     	ld1w	{ z7.s }, p5/z, [x10, #-0x3, mul vl]
    19e0: 64b800c8     	fmla	z8.s, z6.s, z0.s[3]
    19e4: 64b900cc     	fmla	z12.s, z6.s, z1.s[3]
    19e8: 64ba00d0     	fmla	z16.s, z6.s, z2.s[3]
    19ec: 64bb00d4     	fmla	z20.s, z6.s, z3.s[3]
    19f0: 64bc00d8     	fmla	z24.s, z6.s, z4.s[3]
    19f4: 64bd00dc     	fmla	z28.s, z6.s, z5.s[3]
    19f8: a54eb546     	ld1w	{ z6.s }, p5/z, [x10, #-0x2, mul vl]
    19fc: 64b800e9     	fmla	z9.s, z7.s, z0.s[3]
    1a00: 64b900ed     	fmla	z13.s, z7.s, z1.s[3]
    1a04: 64ba00f1     	fmla	z17.s, z7.s, z2.s[3]
    1a08: 64bb00f5     	fmla	z21.s, z7.s, z3.s[3]
    1a0c: 64bc00f9     	fmla	z25.s, z7.s, z4.s[3]
    1a10: 64bd00fd     	fmla	z29.s, z7.s, z5.s[3]
    1a14: a54fb547     	ld1w	{ z7.s }, p5/z, [x10, #-0x1, mul vl]
    1a18: 64b800ca     	fmla	z10.s, z6.s, z0.s[3]
    1a1c: 64b900ce     	fmla	z14.s, z6.s, z1.s[3]
    1a20: 64ba00d2     	fmla	z18.s, z6.s, z2.s[3]
    1a24: 64bb00d6     	fmla	z22.s, z6.s, z3.s[3]
    1a28: 64bc00da     	fmla	z26.s, z6.s, z4.s[3]
    1a2c: 64bd00de     	fmla	z30.s, z6.s, z5.s[3]
    1a30: 64b800eb     	fmla	z11.s, z7.s, z0.s[3]
    1a34: 64b900ef     	fmla	z15.s, z7.s, z1.s[3]
    1a38: 64ba00f3     	fmla	z19.s, z7.s, z2.s[3]
    1a3c: 64bb00f7     	fmla	z23.s, z7.s, z3.s[3]
    1a40: 64bc00fb     	fmla	z27.s, z7.s, z4.s[3]
    1a44: 64bd00ff     	fmla	z31.s, z7.s, z5.s[3]
    1a48: 54fff00c     	b.gt	0x1848 <label_74>

0000000000001a4c <label_75>:
    1a4c: 25bb17e0     	whilelt	p0.s, xzr, x27
    1a50: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
    1a54: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
    1a58: f100077b     	subs	x27, x27, #0x1
    1a5c: a5002340     	ld1rqw	{ z0.s }, p0/z, [x26]
    1a60: a5002321     	ld1rqw	{ z1.s }, p0/z, [x25]
    1a64: a5002302     	ld1rqw	{ z2.s }, p0/z, [x24]
    1a68: a50022e3     	ld1rqw	{ z3.s }, p0/z, [x23]
    1a6c: a50022c4     	ld1rqw	{ z4.s }, p0/z, [x22]
    1a70: a50022a5     	ld1rqw	{ z5.s }, p0/z, [x21]
    1a74: 64a000c8     	fmla	z8.s, z6.s, z0.s[0]
    1a78: 64a100cc     	fmla	z12.s, z6.s, z1.s[0]
    1a7c: 64a000e9     	fmla	z9.s, z7.s, z0.s[0]
    1a80: 64a100ed     	fmla	z13.s, z7.s, z1.s[0]
    1a84: 64a200d0     	fmla	z16.s, z6.s, z2.s[0]
    1a88: 64a300d4     	fmla	z20.s, z6.s, z3.s[0]
    1a8c: 64a400d8     	fmla	z24.s, z6.s, z4.s[0]
    1a90: 64a500dc     	fmla	z28.s, z6.s, z5.s[0]
    1a94: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
    1a98: 64a200f1     	fmla	z17.s, z7.s, z2.s[0]
    1a9c: 64a300f5     	fmla	z21.s, z7.s, z3.s[0]
    1aa0: 64a400f9     	fmla	z25.s, z7.s, z4.s[0]
    1aa4: 64a500fd     	fmla	z29.s, z7.s, z5.s[0]
    1aa8: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
    1aac: 042a508a     	addvl	x10, x10, #0x4
    1ab0: 64a000ca     	fmla	z10.s, z6.s, z0.s[0]
    1ab4: 64a100ce     	fmla	z14.s, z6.s, z1.s[0]
    1ab8: 64a200d2     	fmla	z18.s, z6.s, z2.s[0]
    1abc: 64a300d6     	fmla	z22.s, z6.s, z3.s[0]
    1ac0: 64a400da     	fmla	z26.s, z6.s, z4.s[0]
    1ac4: 64a500de     	fmla	z30.s, z6.s, z5.s[0]
    1ac8: 64a000eb     	fmla	z11.s, z7.s, z0.s[0]
    1acc: 64a100ef     	fmla	z15.s, z7.s, z1.s[0]
    1ad0: 64a200f3     	fmla	z19.s, z7.s, z2.s[0]
    1ad4: 64a300f7     	fmla	z23.s, z7.s, z3.s[0]
    1ad8: 64a400fb     	fmla	z27.s, z7.s, z4.s[0]
    1adc: 64a500ff     	fmla	z31.s, z7.s, z5.s[0]
    1ae0: 54000b8d     	b.le	0x1c50 <label_76>
    1ae4: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
    1ae8: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
    1aec: f100077b     	subs	x27, x27, #0x1
    1af0: 64a800c8     	fmla	z8.s, z6.s, z0.s[1]
    1af4: 64a900cc     	fmla	z12.s, z6.s, z1.s[1]
    1af8: 64aa00d0     	fmla	z16.s, z6.s, z2.s[1]
    1afc: 64ab00d4     	fmla	z20.s, z6.s, z3.s[1]
    1b00: 64ac00d8     	fmla	z24.s, z6.s, z4.s[1]
    1b04: 64ad00dc     	fmla	z28.s, z6.s, z5.s[1]
    1b08: 64a800e9     	fmla	z9.s, z7.s, z0.s[1]
    1b0c: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
    1b10: 64a900ed     	fmla	z13.s, z7.s, z1.s[1]
    1b14: 64aa00f1     	fmla	z17.s, z7.s, z2.s[1]
    1b18: 64ab00f5     	fmla	z21.s, z7.s, z3.s[1]
    1b1c: 64ac00f9     	fmla	z25.s, z7.s, z4.s[1]
    1b20: 64ad00fd     	fmla	z29.s, z7.s, z5.s[1]
    1b24: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
    1b28: 64a800ca     	fmla	z10.s, z6.s, z0.s[1]
    1b2c: 042a508a     	addvl	x10, x10, #0x4
    1b30: 64a900ce     	fmla	z14.s, z6.s, z1.s[1]
    1b34: 64aa00d2     	fmla	z18.s, z6.s, z2.s[1]
    1b38: 64ab00d6     	fmla	z22.s, z6.s, z3.s[1]
    1b3c: 64ac00da     	fmla	z26.s, z6.s, z4.s[1]
    1b40: 64ad00de     	fmla	z30.s, z6.s, z5.s[1]
    1b44: 64a800eb     	fmla	z11.s, z7.s, z0.s[1]
    1b48: 64a900ef     	fmla	z15.s, z7.s, z1.s[1]
    1b4c: 64aa00f3     	fmla	z19.s, z7.s, z2.s[1]
    1b50: 64ab00f7     	fmla	z23.s, z7.s, z3.s[1]
    1b54: 64ac00fb     	fmla	z27.s, z7.s, z4.s[1]
    1b58: 64ad00ff     	fmla	z31.s, z7.s, z5.s[1]
    1b5c: 540007ad     	b.le	0x1c50 <label_76>
    1b60: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
    1b64: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
    1b68: f100077b     	subs	x27, x27, #0x1
    1b6c: 64b000c8     	fmla	z8.s, z6.s, z0.s[2]
    1b70: 64b100cc     	fmla	z12.s, z6.s, z1.s[2]
    1b74: 64b200d0     	fmla	z16.s, z6.s, z2.s[2]
    1b78: 64b300d4     	fmla	z20.s, z6.s, z3.s[2]
    1b7c: 64b400d8     	fmla	z24.s, z6.s, z4.s[2]
    1b80: 64b500dc     	fmla	z28.s, z6.s, z5.s[2]
    1b84: 64b000e9     	fmla	z9.s, z7.s, z0.s[2]
    1b88: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
    1b8c: 64b100ed     	fmla	z13.s, z7.s, z1.s[2]
    1b90: 64b200f1     	fmla	z17.s, z7.s, z2.s[2]
    1b94: 64b300f5     	fmla	z21.s, z7.s, z3.s[2]
    1b98: 64b400f9     	fmla	z25.s, z7.s, z4.s[2]
    1b9c: 64b500fd     	fmla	z29.s, z7.s, z5.s[2]
    1ba0: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
    1ba4: 64b000ca     	fmla	z10.s, z6.s, z0.s[2]
    1ba8: 042a508a     	addvl	x10, x10, #0x4
    1bac: 64b100ce     	fmla	z14.s, z6.s, z1.s[2]
    1bb0: 64b200d2     	fmla	z18.s, z6.s, z2.s[2]
    1bb4: 64b300d6     	fmla	z22.s, z6.s, z3.s[2]
    1bb8: 64b400da     	fmla	z26.s, z6.s, z4.s[2]
    1bbc: 64b500de     	fmla	z30.s, z6.s, z5.s[2]
    1bc0: 64b000eb     	fmla	z11.s, z7.s, z0.s[2]
    1bc4: 64b100ef     	fmla	z15.s, z7.s, z1.s[2]
    1bc8: 64b200f3     	fmla	z19.s, z7.s, z2.s[2]
    1bcc: 64b300f7     	fmla	z23.s, z7.s, z3.s[2]
    1bd0: 64b400fb     	fmla	z27.s, z7.s, z4.s[2]
    1bd4: 64b500ff     	fmla	z31.s, z7.s, z5.s[2]
    1bd8: 540003cd     	b.le	0x1c50 <label_76>
    1bdc: a540b546     	ld1w	{ z6.s }, p5/z, [x10]
    1be0: a541b547     	ld1w	{ z7.s }, p5/z, [x10, #0x1, mul vl]
    1be4: 64b800c8     	fmla	z8.s, z6.s, z0.s[3]
    1be8: 64b900cc     	fmla	z12.s, z6.s, z1.s[3]
    1bec: 64ba00d0     	fmla	z16.s, z6.s, z2.s[3]
    1bf0: 64bb00d4     	fmla	z20.s, z6.s, z3.s[3]
    1bf4: 64bc00d8     	fmla	z24.s, z6.s, z4.s[3]
    1bf8: 64bd00dc     	fmla	z28.s, z6.s, z5.s[3]
    1bfc: a542b546     	ld1w	{ z6.s }, p5/z, [x10, #0x2, mul vl]
    1c00: 64b800e9     	fmla	z9.s, z7.s, z0.s[3]
    1c04: 64b900ed     	fmla	z13.s, z7.s, z1.s[3]
    1c08: 64ba00f1     	fmla	z17.s, z7.s, z2.s[3]
    1c0c: 64bb00f5     	fmla	z21.s, z7.s, z3.s[3]
    1c10: 64bc00f9     	fmla	z25.s, z7.s, z4.s[3]
    1c14: 64bd00fd     	fmla	z29.s, z7.s, z5.s[3]
    1c18: a543b547     	ld1w	{ z7.s }, p5/z, [x10, #0x3, mul vl]
    1c1c: 042a508a     	addvl	x10, x10, #0x4
    1c20: 64b800ca     	fmla	z10.s, z6.s, z0.s[3]
    1c24: 64b900ce     	fmla	z14.s, z6.s, z1.s[3]
    1c28: 64ba00d2     	fmla	z18.s, z6.s, z2.s[3]
    1c2c: 64bb00d6     	fmla	z22.s, z6.s, z3.s[3]
    1c30: 64bc00da     	fmla	z26.s, z6.s, z4.s[3]
    1c34: 64bd00de     	fmla	z30.s, z6.s, z5.s[3]
    1c38: 64b800eb     	fmla	z11.s, z7.s, z0.s[3]
    1c3c: 64b900ef     	fmla	z15.s, z7.s, z1.s[3]
    1c40: 64ba00f3     	fmla	z19.s, z7.s, z2.s[3]
    1c44: 64bb00f7     	fmla	z23.s, z7.s, z3.s[3]
    1c48: 64bc00fb     	fmla	z27.s, z7.s, z4.s[3]
    1c4c: 64bd00ff     	fmla	z31.s, z7.s, z5.s[3]

0000000000001c50 <label_76>:
    1c50: b9400854     	ldr	w20, [x2, #0x8]
    1c54: 9100079c     	add	x28, x28, #0x1
    1c58: eb14039f     	cmp	x28, x20
    1c5c: 54ffdbc1     	b.ne	0x17d4 <label_71>
    1c60: f9401454     	ldr	x20, [x2, #0x28]
    1c64: 8b14093a     	add	x26, x9, x20, lsl #2
    1c68: 8b140b59     	add	x25, x26, x20, lsl #2
    1c6c: 8b140b38     	add	x24, x25, x20, lsl #2
    1c70: 8b140b17     	add	x23, x24, x20, lsl #2
    1c74: 8b140af6     	add	x22, x23, x20, lsl #2
    1c78: 360806a3     	tbz	w3, #0x1, 0x1d4c <label_77>
    1c7c: 91000055     	add	x21, x2, #0x0
    1c80: 91001054     	add	x20, x2, #0x4
    1c84: 8540d6a1     	ld1rw	{ z1.s }, p5/z, [x21]
    1c88: 8540d680     	ld1rw	{ z0.s }, p5/z, [x20]
    1c8c: 65879428     	fmin	z8.s, p5/m, z8.s, z1.s
    1c90: 65879429     	fmin	z9.s, p5/m, z9.s, z1.s
    1c94: 6587942a     	fmin	z10.s, p5/m, z10.s, z1.s
    1c98: 6587942b     	fmin	z11.s, p5/m, z11.s, z1.s
    1c9c: 6587942c     	fmin	z12.s, p5/m, z12.s, z1.s
    1ca0: 6587942d     	fmin	z13.s, p5/m, z13.s, z1.s
    1ca4: 6587942e     	fmin	z14.s, p5/m, z14.s, z1.s
    1ca8: 6587942f     	fmin	z15.s, p5/m, z15.s, z1.s
    1cac: 65879430     	fmin	z16.s, p5/m, z16.s, z1.s
    1cb0: 65879431     	fmin	z17.s, p5/m, z17.s, z1.s
    1cb4: 65879432     	fmin	z18.s, p5/m, z18.s, z1.s
    1cb8: 65879433     	fmin	z19.s, p5/m, z19.s, z1.s
    1cbc: 65879434     	fmin	z20.s, p5/m, z20.s, z1.s
    1cc0: 65879435     	fmin	z21.s, p5/m, z21.s, z1.s
    1cc4: 65879436     	fmin	z22.s, p5/m, z22.s, z1.s
    1cc8: 65879437     	fmin	z23.s, p5/m, z23.s, z1.s
    1ccc: 65879438     	fmin	z24.s, p5/m, z24.s, z1.s
    1cd0: 65879439     	fmin	z25.s, p5/m, z25.s, z1.s
    1cd4: 6587943a     	fmin	z26.s, p5/m, z26.s, z1.s
    1cd8: 6587943b     	fmin	z27.s, p5/m, z27.s, z1.s
    1cdc: 6587943c     	fmin	z28.s, p5/m, z28.s, z1.s
    1ce0: 6587943d     	fmin	z29.s, p5/m, z29.s, z1.s
    1ce4: 6587943e     	fmin	z30.s, p5/m, z30.s, z1.s
    1ce8: 6587943f     	fmin	z31.s, p5/m, z31.s, z1.s
    1cec: 65869408     	fmax	z8.s, p5/m, z8.s, z0.s
    1cf0: 65869409     	fmax	z9.s, p5/m, z9.s, z0.s
    1cf4: 6586940a     	fmax	z10.s, p5/m, z10.s, z0.s
    1cf8: 6586940b     	fmax	z11.s, p5/m, z11.s, z0.s
    1cfc: 6586940c     	fmax	z12.s, p5/m, z12.s, z0.s
    1d00: 6586940d     	fmax	z13.s, p5/m, z13.s, z0.s
    1d04: 6586940e     	fmax	z14.s, p5/m, z14.s, z0.s
    1d08: 6586940f     	fmax	z15.s, p5/m, z15.s, z0.s
    1d0c: 65869410     	fmax	z16.s, p5/m, z16.s, z0.s
    1d10: 65869411     	fmax	z17.s, p5/m, z17.s, z0.s
    1d14: 65869412     	fmax	z18.s, p5/m, z18.s, z0.s
    1d18: 65869413     	fmax	z19.s, p5/m, z19.s, z0.s
    1d1c: 65869414     	fmax	z20.s, p5/m, z20.s, z0.s
    1d20: 65869415     	fmax	z21.s, p5/m, z21.s, z0.s
    1d24: 65869416     	fmax	z22.s, p5/m, z22.s, z0.s
    1d28: 65869417     	fmax	z23.s, p5/m, z23.s, z0.s
    1d2c: 65869418     	fmax	z24.s, p5/m, z24.s, z0.s
    1d30: 65869419     	fmax	z25.s, p5/m, z25.s, z0.s
    1d34: 6586941a     	fmax	z26.s, p5/m, z26.s, z0.s
    1d38: 6586941b     	fmax	z27.s, p5/m, z27.s, z0.s
    1d3c: 6586941c     	fmax	z28.s, p5/m, z28.s, z0.s
    1d40: 6586941d     	fmax	z29.s, p5/m, z29.s, z0.s
    1d44: 6586941e     	fmax	z30.s, p5/m, z30.s, z0.s
    1d48: 6586941f     	fmax	z31.s, p5/m, z31.s, z0.s

0000000000001d4c <label_77>:
    1d4c: e540f128     	st1w	{ z8.s }, p4, [x9]
    1d50: e541ed29     	st1w	{ z9.s }, p3, [x9, #0x1, mul vl]
    1d54: e542e92a     	st1w	{ z10.s }, p2, [x9, #0x2, mul vl]
    1d58: e543e52b     	st1w	{ z11.s }, p1, [x9, #0x3, mul vl]
    1d5c: 04295089     	addvl	x9, x9, #0x4
    1d60: e540f34c     	st1w	{ z12.s }, p4, [x26]
    1d64: e541ef4d     	st1w	{ z13.s }, p3, [x26, #0x1, mul vl]
    1d68: e542eb4e     	st1w	{ z14.s }, p2, [x26, #0x2, mul vl]
    1d6c: e543e74f     	st1w	{ z15.s }, p1, [x26, #0x3, mul vl]
    1d70: e540f330     	st1w	{ z16.s }, p4, [x25]
    1d74: e541ef31     	st1w	{ z17.s }, p3, [x25, #0x1, mul vl]
    1d78: e542eb32     	st1w	{ z18.s }, p2, [x25, #0x2, mul vl]
    1d7c: e543e733     	st1w	{ z19.s }, p1, [x25, #0x3, mul vl]
    1d80: e540f314     	st1w	{ z20.s }, p4, [x24]
    1d84: e541ef15     	st1w	{ z21.s }, p3, [x24, #0x1, mul vl]
    1d88: e542eb16     	st1w	{ z22.s }, p2, [x24, #0x2, mul vl]
    1d8c: e543e717     	st1w	{ z23.s }, p1, [x24, #0x3, mul vl]
    1d90: e540f2f8     	st1w	{ z24.s }, p4, [x23]
    1d94: e541eef9     	st1w	{ z25.s }, p3, [x23, #0x1, mul vl]
    1d98: e542eafa     	st1w	{ z26.s }, p2, [x23, #0x2, mul vl]
    1d9c: e543e6fb     	st1w	{ z27.s }, p1, [x23, #0x3, mul vl]
    1da0: e540f2dc     	st1w	{ z28.s }, p4, [x22]
    1da4: e541eedd     	st1w	{ z29.s }, p3, [x22, #0x1, mul vl]
    1da8: e542eade     	st1w	{ z30.s }, p2, [x22, #0x2, mul vl]
    1dac: e543e6df     	st1w	{ z31.s }, p1, [x22, #0x3, mul vl]
    1db0: 04b3e7eb     	decw	x11, all, mul #0x4
    1db4: eb1f017f     	cmp	x11, xzr
    1db8: 54ffc56c     	b.gt	0x1664 <label_67>
    1dbc: f1001821     	subs	x1, x1, #0x6
    1dc0: 54000120     	b.eq	0x1de4 <label_80>
    1dc4: f9401c55     	ldr	x21, [x2, #0x38]
    1dc8: 36180083     	tbz	w3, #0x3, 0x1dd8 <label_79>
    1dcc: 91001ab5     	add	x21, x21, #0x6
    1dd0: f9001c55     	str	x21, [x2, #0x38]
    1dd4: 17fff895     	b	0x28 <label_1>

0000000000001dd8 <label_79>:
    1dd8: d2800314     	mov	x20, #0x18              // =24
    1ddc: 9b150280     	madd	x0, x20, x21, x0
    1de0: 17fff892     	b	0x28 <label_1>

0000000000001de4 <label_80>:
    1de4: a9415ff6     	ldp	x22, x23, [sp, #0x10]
    1de8: a94267f8     	ldp	x24, x25, [sp, #0x20]
    1dec: a9436ffa     	ldp	x26, x27, [sp, #0x30]
    1df0: f94023fc     	ldr	x28, [sp, #0x40]
    1df4: 6d44a7e8     	ldp	d8, d9, [sp, #0x48]
    1df8: 6d45afea     	ldp	d10, d11, [sp, #0x58]
    1dfc: 6d46b7ec     	ldp	d12, d13, [sp, #0x68]
    1e00: 6d47bfee     	ldp	d14, d15, [sp, #0x78]
    1e04: a8c957f4     	ldp	x20, x21, [sp], #0x90
    1e08: d65f03c0     	ret
