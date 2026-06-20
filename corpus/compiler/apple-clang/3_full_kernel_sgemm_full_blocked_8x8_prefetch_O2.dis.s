
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_8x8_prefetch>:
       0: d104c3ff     	sub	sp, sp, #0x130
       4: 6d093bef     	stp	d15, d14, [sp, #0x90]
       8: 6d0a33ed     	stp	d13, d12, [sp, #0xa0]
       c: 6d0b2beb     	stp	d11, d10, [sp, #0xb0]
      10: 6d0c23e9     	stp	d9, d8, [sp, #0xc0]
      14: a90d7bfd     	stp	x29, x30, [sp, #0xd0]
      18: a90e6ffc     	stp	x28, x27, [sp, #0xe0]
      1c: a90f67fa     	stp	x26, x25, [sp, #0xf0]
      20: a9105ff8     	stp	x24, x23, [sp, #0x100]
      24: a91157f6     	stp	x22, x21, [sp, #0x110]
      28: a9124ff4     	stp	x20, x19, [sp, #0x120]
      2c: 7100041f     	cmp	w0, #0x1
      30: a90113e5     	stp	x5, x4, [sp, #0x10]
      34: f9001be1     	str	x1, [sp, #0x30]
      38: 5400282b     	b.lt	0x53c <sgemm_full_blocked_8x8_prefetch+0x53c>
      3c: 531f7851     	lsl	w17, w2, #1
      40: f9401be1     	ldr	x1, [sp, #0x30]
      44: 531e7444     	lsl	w4, w2, #2
      48: 531d704c     	lsl	w12, w2, #3
      4c: d37e7c53     	ubfiz	x19, x2, #2, #32
      50: 2a0003f2     	mov	w18, w0
      54: 93407c29     	sxtw	x9, w1
      58: 937f7c2a     	sbfiz	x10, x1, #1, #32
      5c: 0b020225     	add	w5, w17, w2
      60: 937e7c2b     	sbfiz	x11, x1, #2, #32
      64: 937d7c30     	sbfiz	x16, x1, #3, #32
      68: 531f78b7     	lsl	w23, w5, #1
      6c: d37e7c26     	ubfiz	x6, x1, #2, #32
      70: d37b7c41     	ubfiz	x1, x2, #5, #32
      74: 0b020087     	add	w7, w4, w2
      78: 4b020194     	sub	w20, w12, w2
      7c: 8b09014d     	add	x13, x10, x9
      80: 8b314875     	add	x21, x3, w17, uxtw #2
      84: f9400ff1     	ldr	x17, [sp, #0x18]
      88: d37ff9af     	lsl	x15, x13, #1
      8c: f90013e1     	str	x1, [sp, #0x20]
      90: 937b7c41     	sbfiz	x1, x2, #5, #32
      94: 8b344876     	add	x22, x3, w20, uxtw #2
      98: 8b374877     	add	x23, x3, w23, uxtw #2
      9c: 8b274878     	add	x24, x3, w7, uxtw #2
      a0: 8b244879     	add	x25, x3, w4, uxtw #2
      a4: 8b25487a     	add	x26, x3, w5, uxtw #2
      a8: aa1f03e8     	mov	x8, xzr
      ac: 2a0203ec     	mov	w12, w2
      b0: 8b09016e     	add	x14, x11, x9
      b4: cb090210     	sub	x16, x16, x9
      b8: f90017f2     	str	x18, [sp, #0x28]
      bc: d1001e52     	sub	x18, x18, #0x7
      c0: d1001d20     	sub	x0, x9, #0x7
      c4: 8b13007b     	add	x27, x3, x19
      c8: 91007231     	add	x17, x17, #0x1c
      cc: aa0303fd     	mov	x29, x3
      d0: f90007f1     	str	x17, [sp, #0x8]
      d4: 1400000f     	b	0x110 <sgemm_full_blocked_8x8_prefetch+0x110>
      d8: f94013f1     	ldr	x17, [sp, #0x20]
      dc: 91002108     	add	x8, x8, #0x8
      e0: 8b010063     	add	x3, x3, x1
      e4: 8b01037b     	add	x27, x27, x1
      e8: 8b0102b5     	add	x21, x21, x1
      ec: 8b0102d6     	add	x22, x22, x1
      f0: 8b1103bd     	add	x29, x29, x17
      f4: f94017f1     	ldr	x17, [sp, #0x28]
      f8: 8b0102f7     	add	x23, x23, x1
      fc: 8b010318     	add	x24, x24, x1
     100: 8b010339     	add	x25, x25, x1
     104: 8b01035a     	add	x26, x26, x1
     108: eb11011f     	cmp	x8, x17
     10c: 54002182     	b.hs	0x53c <sgemm_full_blocked_8x8_prefetch+0x53c>
     110: f9401bf1     	ldr	x17, [sp, #0x30]
     114: 7100063f     	cmp	w17, #0x1
     118: 54fffe0b     	b.lt	0xd8 <sgemm_full_blocked_8x8_prefetch+0xd8>
     11c: f9401bf1     	ldr	x17, [sp, #0x30]
     120: a94153e4     	ldp	x4, x20, [sp, #0x10]
     124: aa1f03fe     	mov	x30, xzr
     128: 1b117d11     	mul	w17, w8, w17
     12c: 8b31489c     	add	x28, x4, w17, uxtw #2
     130: f94007f1     	ldr	x17, [sp, #0x8]
     134: 14000052     	b	0x27c <sgemm_full_blocked_8x8_prefetch+0x27c>
     138: 2f00e400     	movi	d0, #0000000000000000
     13c: 2f00e413     	movi	d19, #0000000000000000
     140: 6f00e410     	movi	v16.2d, #0000000000000000
     144: 2f00e404     	movi	d4, #0000000000000000
     148: 2f00e405     	movi	d5, #0000000000000000
     14c: 2f00e403     	movi	d3, #0000000000000000
     150: 2f00e402     	movi	d2, #0000000000000000
     154: 2f00e401     	movi	d1, #0000000000000000
     158: 2f00e40f     	movi	d15, #0000000000000000
     15c: 2f00e40e     	movi	d14, #0000000000000000
     160: 2f00e40d     	movi	d13, #0000000000000000
     164: 2f00e40c     	movi	d12, #0000000000000000
     168: 2d0a03e0     	stp	s0, s0, [sp, #0x50]
     16c: 2f00e41a     	movi	d26, #0000000000000000
     170: 2f00e414     	movi	d20, #0000000000000000
     174: 2d0b03e0     	stp	s0, s0, [sp, #0x58]
     178: 2f00e419     	movi	d25, #0000000000000000
     17c: 2f00e411     	movi	d17, #0000000000000000
     180: 2d0c03e0     	stp	s0, s0, [sp, #0x60]
     184: 2f00e406     	movi	d6, #0000000000000000
     188: 2f00e407     	movi	d7, #0000000000000000
     18c: 2d0d03e0     	stp	s0, s0, [sp, #0x68]
     190: 2f00e418     	movi	d24, #0000000000000000
     194: 2f00e41b     	movi	d27, #0000000000000000
     198: bd007fe0     	str	s0, [sp, #0x7c]
     19c: 2f00e41c     	movi	d28, #0000000000000000
     1a0: 6f00e417     	movi	v23.2d, #0000000000000000
     1a4: 2d0ecfe0     	stp	s0, s19, [sp, #0x74]
     1a8: 6f00e41d     	movi	v29.2d, #0000000000000000
     1ac: 6f00e41e     	movi	v30.2d, #0000000000000000
     1b0: bd0073f3     	str	s19, [sp, #0x70]
     1b4: 6f00e41f     	movi	v31.2d, #0000000000000000
     1b8: 6f00e408     	movi	v8.2d, #0000000000000000
     1bc: 6f00e409     	movi	v9.2d, #0000000000000000
     1c0: 6f00e40b     	movi	v11.2d, #0000000000000000
     1c4: 8b1e0b84     	add	x4, x28, x30, lsl #2
     1c8: 2d027093     	stp	s19, s28, [x4, #0x10]
     1cc: bd4073f3     	ldr	s19, [sp, #0x70]
     1d0: 8b090885     	add	x5, x4, x9, lsl #2
     1d4: 3d80008b     	str	q11, [x4]
     1d8: 8b0a0887     	add	x7, x4, x10, lsl #2
     1dc: 2d036c93     	stp	s19, s27, [x4, #0x18]
     1e0: bd407bf3     	ldr	s19, [sp, #0x78]
     1e4: 3d8000a9     	str	q9, [x5]
     1e8: 2d0260b3     	stp	s19, s24, [x5, #0x10]
     1ec: 2d0318a7     	stp	s7, s6, [x5, #0x18]
     1f0: 8b0d0885     	add	x5, x4, x13, lsl #2
     1f4: 3d8000e8     	str	q8, [x7]
     1f8: 2d0214e4     	stp	s4, s5, [x7, #0x10]
     1fc: 2d0308e3     	stp	s3, s2, [x7, #0x18]
     200: 8b0b0887     	add	x7, x4, x11, lsl #2
     204: 2d0200a1     	stp	s1, s0, [x5, #0x10]
     208: 2d4a03e1     	ldp	s1, s0, [sp, #0x50]
     20c: 3d8000bf     	str	q31, [x5]
     210: 2d0338af     	stp	s15, s14, [x5, #0x18]
     214: 8b0e0885     	add	x5, x4, x14, lsl #2
     218: 2d0300e1     	stp	s1, s0, [x7, #0x18]
     21c: 2d4b03e1     	ldp	s1, s0, [sp, #0x58]
     220: 3d8000fe     	str	q30, [x7]
     224: 2d0230ed     	stp	s13, s12, [x7, #0x10]
     228: 8b0f0887     	add	x7, x4, x15, lsl #2
     22c: 8b100884     	add	x4, x4, x16, lsl #2
     230: 2d0200a1     	stp	s1, s0, [x5, #0x10]
     234: 2d4c03e1     	ldp	s1, s0, [sp, #0x60]
     238: 3d8000bd     	str	q29, [x5]
     23c: 2d0300a1     	stp	s1, s0, [x5, #0x18]
     240: 2d4d03e1     	ldp	s1, s0, [sp, #0x68]
     244: 3d8000f7     	str	q23, [x7]
     248: 2d0200e1     	stp	s1, s0, [x7, #0x10]
     24c: bd4077e1     	ldr	s1, [sp, #0x74]
     250: bd407fe0     	ldr	s0, [sp, #0x7c]
     254: 2d0300e1     	stp	s1, s0, [x7, #0x18]
     258: bd00009a     	str	s26, [x4]
     25c: 3c804090     	stur	q16, [x4, #0x4]
     260: 2d02e494     	stp	s20, s25, [x4, #0x14]
     264: bd001c91     	str	s17, [x4, #0x1c]
     268: 910023de     	add	x30, x30, #0x8
     26c: 91008294     	add	x20, x20, #0x20
     270: 91008231     	add	x17, x17, #0x20
     274: eb0903df     	cmp	x30, x9
     278: 54fff30a     	b.ge	0xd8 <sgemm_full_blocked_8x8_prefetch+0xd8>
     27c: eb12011f     	cmp	x8, x18
     280: 54ffff4a     	b.ge	0x268 <sgemm_full_blocked_8x8_prefetch+0x268>
     284: eb0003df     	cmp	x30, x0
     288: 54ffff0a     	b.ge	0x268 <sgemm_full_blocked_8x8_prefetch+0x268>
     28c: 7100045f     	cmp	w2, #0x1
     290: aa0c03e5     	mov	x5, x12
     294: aa1d03e7     	mov	x7, x29
     298: aa1403e4     	mov	x4, x20
     29c: 54fff4eb     	b.lt	0x138 <sgemm_full_blocked_8x8_prefetch+0x138>
     2a0: f98000e0     	prfm	pldl1keep, [x7]
     2a4: f10004a5     	subs	x5, x5, #0x1
     2a8: f9800080     	prfm	pldl1keep, [x4]
     2ac: 8b060084     	add	x4, x4, x6
     2b0: 8b1300e7     	add	x7, x7, x19
     2b4: 54ffff61     	b.ne	0x2a0 <sgemm_full_blocked_8x8_prefetch+0x2a0>
     2b8: 2f00e400     	movi	d0, #0000000000000000
     2bc: 2f00e402     	movi	d2, #0000000000000000
     2c0: aa1f03e7     	mov	x7, xzr
     2c4: 6f00e410     	movi	v16.2d, #0000000000000000
     2c8: 2f00e413     	movi	d19, #0000000000000000
     2cc: aa1103e5     	mov	x5, x17
     2d0: 2f00e41c     	movi	d28, #0000000000000000
     2d4: 2f00e41b     	movi	d27, #0000000000000000
     2d8: 2f00e418     	movi	d24, #0000000000000000
     2dc: 2f00e407     	movi	d7, #0000000000000000
     2e0: 2f00e406     	movi	d6, #0000000000000000
     2e4: 2f00e411     	movi	d17, #0000000000000000
     2e8: 2d0e03e0     	stp	s0, s0, [sp, #0x70]
     2ec: 2f00e419     	movi	d25, #0000000000000000
     2f0: 2f00e414     	movi	d20, #0000000000000000
     2f4: 2d0f0be0     	stp	s0, s2, [sp, #0x78]
     2f8: 2f00e41a     	movi	d26, #0000000000000000
     2fc: 2f00e40c     	movi	d12, #0000000000000000
     300: 2d0d03e0     	stp	s0, s0, [sp, #0x68]
     304: 2f00e40d     	movi	d13, #0000000000000000
     308: 2f00e40e     	movi	d14, #0000000000000000
     30c: 2d0c03e0     	stp	s0, s0, [sp, #0x60]
     310: 2f00e40f     	movi	d15, #0000000000000000
     314: 2f00e401     	movi	d1, #0000000000000000
     318: 2d0b03e0     	stp	s0, s0, [sp, #0x58]
     31c: 2f00e403     	movi	d3, #0000000000000000
     320: 2f00e405     	movi	d5, #0000000000000000
     324: 2d0a03e0     	stp	s0, s0, [sp, #0x50]
     328: 2f00e404     	movi	d4, #0000000000000000
     32c: 6f00e417     	movi	v23.2d, #0000000000000000
     330: 6f00e41d     	movi	v29.2d, #0000000000000000
     334: 6f00e41e     	movi	v30.2d, #0000000000000000
     338: 6f00e41f     	movi	v31.2d, #0000000000000000
     33c: 6f00e408     	movi	v8.2d, #0000000000000000
     340: 6f00e409     	movi	v9.2d, #0000000000000000
     344: 6f00e40b     	movi	v11.2d, #0000000000000000
     348: 3d8023f0     	str	q16, [sp, #0x80]
     34c: 3cde80b0     	ldur	q16, [x5, #-0x18]
     350: 4ea91d2a     	mov	v10.16b, v9.16b
     354: 2d0953f1     	stp	s17, s20, [sp, #0x48]
     358: bc676874     	ldr	s20, [x3, x7]
     35c: 4ea81d09     	mov	v9.16b, v8.16b
     360: 2d7f48b1     	ldp	s17, s18, [x5, #-0x8]
     364: 4ebf1fe8     	mov	v8.16b, v31.16b
     368: 5fb01a93     	fmla	s19, s20, v16.s[3]
     36c: 4ebe1fdf     	mov	v31.16b, v30.16b
     370: 4ebd1fbe     	mov	v30.16b, v29.16b
     374: bc676b76     	ldr	s22, [x27, x7]
     378: 3cde40b5     	ldur	q21, [x5, #-0x1c]
     37c: 1f11729c     	fmadd	s28, s20, s17, s28
     380: 1f1162d8     	fmadd	s24, s22, s17, s24
     384: 4f9412ab     	fmla	v11.4s, v21.4s, v20.s[0]
     388: bd0043f3     	str	s19, [sp, #0x40]
     38c: bd4000b3     	ldr	s19, [x5]
     390: 1f121ec7     	fmadd	s7, s22, s18, s7
     394: 1e20439d     	fmov	s29, s28
     398: bd4073fc     	ldr	s28, [sp, #0x70]
     39c: 1f136e9b     	fmadd	s27, s20, s19, s27
     3a0: bd0047f8     	str	s24, [sp, #0x44]
     3a4: bd4053f8     	ldr	s24, [sp, #0x50]
     3a8: 1f131ac6     	fmadd	s6, s22, s19, s6
     3ac: 1f12729c     	fmadd	s28, s20, s18, s28
     3b0: bc676ab4     	ldr	s20, [x21, x7]
     3b4: bd003ffb     	str	s27, [sp, #0x3c]
     3b8: bd407bfb     	ldr	s27, [sp, #0x78]
     3bc: 5fb01a84     	fmla	s4, s20, v16.s[3]
     3c0: 1f111685     	fmadd	s5, s20, s17, s5
     3c4: 1f120e83     	fmadd	s3, s20, s18, s3
     3c8: bd0073fc     	str	s28, [sp, #0x70]
     3cc: 1e2043bc     	fmov	s28, s29
     3d0: 4ebe1fdd     	mov	v29.16b, v30.16b
     3d4: 4ebf1ffe     	mov	v30.16b, v31.16b
     3d8: 4ea81d1f     	mov	v31.16b, v8.16b
     3dc: 4ea91d28     	mov	v8.16b, v9.16b
     3e0: 5fb01adb     	fmla	s27, s22, v16.s[3]
     3e4: 1f130a82     	fmadd	s2, s20, s19, s2
     3e8: 4eaa1d49     	mov	v9.16b, v10.16b
     3ec: 4f9412a8     	fmla	v8.4s, v21.4s, v20.s[0]
     3f0: bc676b34     	ldr	s20, [x25, x7]
     3f4: 4f9612a9     	fmla	v9.4s, v21.4s, v22.s[0]
     3f8: bc676b56     	ldr	s22, [x26, x7]
     3fc: bd007bfb     	str	s27, [sp, #0x78]
     400: 1f12629b     	fmadd	s27, s20, s18, s24
     404: bd4057f8     	ldr	s24, [sp, #0x54]
     408: 4f9612bf     	fmla	v31.4s, v21.4s, v22.s[0]
     40c: 5fb01ac1     	fmla	s1, s22, v16.s[3]
     410: 1f136298     	fmadd	s24, s20, s19, s24
     414: 1f1102c0     	fmadd	s0, s22, s17, s0
     418: 1f123ecf     	fmadd	s15, s22, s18, s15
     41c: 1f133ace     	fmadd	s14, s22, s19, s14
     420: bc676b16     	ldr	s22, [x24, x7]
     424: 4f9412be     	fmla	v30.4s, v21.4s, v20.s[0]
     428: 5fb01a8d     	fmla	s13, s20, v16.s[3]
     42c: 1f11328c     	fmadd	s12, s20, s17, s12
     430: bc676af4     	ldr	s20, [x23, x7]
     434: 4f9612bd     	fmla	v29.4s, v21.4s, v22.s[0]
     438: 2d0a63fb     	stp	s27, s24, [sp, #0x50]
     43c: bd405bf8     	ldr	s24, [sp, #0x58]
     440: 4f9412b7     	fmla	v23.4s, v21.4s, v20.s[0]
     444: bc5e40b5     	ldur	s21, [x5, #-0x1c]
     448: 8b0b00a5     	add	x5, x5, x11
     44c: 5fb01ad8     	fmla	s24, s22, v16.s[3]
     450: bd005bf8     	str	s24, [sp, #0x58]
     454: bd405ff8     	ldr	s24, [sp, #0x5c]
     458: 1f1162db     	fmadd	s27, s22, s17, s24
     45c: bd4063f8     	ldr	s24, [sp, #0x60]
     460: 1f1262d8     	fmadd	s24, s22, s18, s24
     464: 2d0be3fb     	stp	s27, s24, [sp, #0x5c]
     468: bd4067f8     	ldr	s24, [sp, #0x64]
     46c: 1f1362db     	fmadd	s27, s22, s19, s24
     470: bd406bf8     	ldr	s24, [sp, #0x68]
     474: bc676ad6     	ldr	s22, [x22, x7]
     478: 910010e7     	add	x7, x7, #0x4
     47c: 5fb01a98     	fmla	s24, s20, v16.s[3]
     480: 1f156ada     	fmadd	s26, s22, s21, s26
     484: eb07027f     	cmp	x19, x7
     488: 1f1266d9     	fmadd	s25, s22, s18, s25
     48c: 2d0ce3fb     	stp	s27, s24, [sp, #0x64]
     490: bd406ff8     	ldr	s24, [sp, #0x6c]
     494: bd407ffb     	ldr	s27, [sp, #0x7c]
     498: 1f116298     	fmadd	s24, s20, s17, s24
     49c: 1f136e9b     	fmadd	s27, s20, s19, s27
     4a0: bd006ff8     	str	s24, [sp, #0x6c]
     4a4: bd4077f8     	ldr	s24, [sp, #0x74]
     4a8: bd007ffb     	str	s27, [sp, #0x7c]
     4ac: bd403ffb     	ldr	s27, [sp, #0x3c]
     4b0: 1f126298     	fmadd	s24, s20, s18, s24
     4b4: bd404ff4     	ldr	s20, [sp, #0x4c]
     4b8: 1f1152d4     	fmadd	s20, s22, s17, s20
     4bc: bd0077f8     	str	s24, [sp, #0x74]
     4c0: 4eb71ef8     	mov	v24.16b, v23.16b
     4c4: 1e2040f7     	fmov	s23, s7
     4c8: 1e2040c7     	fmov	s7, s6
     4cc: 1e2040a6     	fmov	s6, s5
     4d0: 1e204085     	fmov	s5, s4
     4d4: 1e204064     	fmov	s4, s3
     4d8: 1e204043     	fmov	s3, s2
     4dc: 1e204022     	fmov	s2, s1
     4e0: 1e204001     	fmov	s1, s0
     4e4: 1e2041e0     	fmov	s0, s15
     4e8: 1e2041cf     	fmov	s15, s14
     4ec: 1e2041ee     	fmov	s14, s15
     4f0: 1e20400f     	fmov	s15, s0
     4f4: 1e204020     	fmov	s0, s1
     4f8: 1e204041     	fmov	s1, s2
     4fc: 1e204062     	fmov	s2, s3
     500: 1e204083     	fmov	s3, s4
     504: 1e2040a4     	fmov	s4, s5
     508: 1e2040c5     	fmov	s5, s6
     50c: 1e2040e6     	fmov	s6, s7
     510: 1e2042e7     	fmov	s7, s23
     514: 4eb81f17     	mov	v23.16b, v24.16b
     518: 3dc023f8     	ldr	q24, [sp, #0x80]
     51c: 4f961218     	fmla	v24.4s, v16.4s, v22.s[0]
     520: 3d8023f8     	str	q24, [sp, #0x80]
     524: 2d48c7f8     	ldp	s24, s17, [sp, #0x44]
     528: 3dc023f0     	ldr	q16, [sp, #0x80]
     52c: 1f1346d1     	fmadd	s17, s22, s19, s17
     530: bd4043f3     	ldr	s19, [sp, #0x40]
     534: 54fff0a1     	b.ne	0x348 <sgemm_full_blocked_8x8_prefetch+0x348>
     538: 17ffff23     	b	0x1c4 <sgemm_full_blocked_8x8_prefetch+0x1c4>
     53c: a9524ff4     	ldp	x20, x19, [sp, #0x120]
     540: a95157f6     	ldp	x22, x21, [sp, #0x110]
     544: a9505ff8     	ldp	x24, x23, [sp, #0x100]
     548: a94f67fa     	ldp	x26, x25, [sp, #0xf0]
     54c: a94e6ffc     	ldp	x28, x27, [sp, #0xe0]
     550: a94d7bfd     	ldp	x29, x30, [sp, #0xd0]
     554: 6d4c23e9     	ldp	d9, d8, [sp, #0xc0]
     558: 6d4b2beb     	ldp	d11, d10, [sp, #0xb0]
     55c: 6d4a33ed     	ldp	d13, d12, [sp, #0xa0]
     560: 6d493bef     	ldp	d15, d14, [sp, #0x90]
     564: 9104c3ff     	add	sp, sp, #0x130
     568: d65f03c0     	ret
