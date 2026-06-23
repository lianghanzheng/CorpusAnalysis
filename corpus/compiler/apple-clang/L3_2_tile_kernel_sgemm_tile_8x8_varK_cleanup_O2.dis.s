
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_8x8_varK_cleanup>:
       0: d104c3ff     	sub	sp, sp, #0x130
       4: 6d0e3bef     	stp	d15, d14, [sp, #0xe0]
       8: 6d0f33ed     	stp	d13, d12, [sp, #0xf0]
       c: 6d102beb     	stp	d11, d10, [sp, #0x100]
      10: 6d1123e9     	stp	d9, d8, [sp, #0x110]
      14: f90093fd     	str	x29, [sp, #0x120]
      18: 7100101f     	cmp	w0, #0x4
      1c: 5400228b     	b.lt	0x46c <sgemm_tile_8x8_varK_cleanup+0x46c>
      20: 2f00e400     	movi	d0, #0000000000000000
      24: 2f00e406     	movi	d6, #0000000000000000
      28: aa1f03e9     	mov	x9, xzr
      2c: 2f00e414     	movi	d20, #0000000000000000
      30: 2f00e415     	movi	d21, #0000000000000000
      34: 2a0003ea     	mov	w10, w0
      38: 2f00e416     	movi	d22, #0000000000000000
      3c: 2f00e418     	movi	d24, #0000000000000000
      40: 121e7008     	and	w8, w0, #0x7ffffffc
      44: 2f00e40d     	movi	d13, #0000000000000000
      48: 2f00e401     	movi	d1, #0000000000000000
      4c: 9100402b     	add	x11, x1, #0x10
      50: 2f00e410     	movi	d16, #0000000000000000
      54: 2f00e407     	movi	d7, #0000000000000000
      58: 9100404c     	add	x12, x2, #0x10
      5c: 2f00e411     	movi	d17, #0000000000000000
      60: 2f00e412     	movi	d18, #0000000000000000
      64: 2d0403e0     	stp	s0, s0, [sp, #0x20]
      68: 2f00e419     	movi	d25, #0000000000000000
      6c: 2f00e41e     	movi	d30, #0000000000000000
      70: 2d0503e0     	stp	s0, s0, [sp, #0x28]
      74: 2f00e41c     	movi	d28, #0000000000000000
      78: 2f00e41d     	movi	d29, #0000000000000000
      7c: 2d0303e0     	stp	s0, s0, [sp, #0x18]
      80: 2f00e402     	movi	d2, #0000000000000000
      84: 2f00e403     	movi	d3, #0000000000000000
      88: 2d0603e0     	stp	s0, s0, [sp, #0x30]
      8c: 2f00e408     	movi	d8, #0000000000000000
      90: 2f00e41f     	movi	d31, #0000000000000000
      94: 2d0703e0     	stp	s0, s0, [sp, #0x38]
      98: 2f00e404     	movi	d4, #0000000000000000
      9c: 2f00e405     	movi	d5, #0000000000000000
      a0: 2d0803e0     	stp	s0, s0, [sp, #0x40]
      a4: 2f00e409     	movi	d9, #0000000000000000
      a8: 2f00e413     	movi	d19, #0000000000000000
      ac: 2d0103e0     	stp	s0, s0, [sp, #0x8]
      b0: 2f00e417     	movi	d23, #0000000000000000
      b4: 2f00e41a     	movi	d26, #0000000000000000
      b8: 2d0203e0     	stp	s0, s0, [sp, #0x10]
      bc: 2f00e41b     	movi	d27, #0000000000000000
      c0: 2d0f03e0     	stp	s0, s0, [sp, #0x78]
      c4: bd005fe0     	str	s0, [sp, #0x5c]
      c8: 2d0903e0     	stp	s0, s0, [sp, #0x48]
      cc: 2d0a03e0     	stp	s0, s0, [sp, #0x50]
      d0: 2d1003e0     	stp	s0, s0, [sp, #0x80]
      d4: 2d1103e0     	stp	s0, s0, [sp, #0x88]
      d8: 2d1203e0     	stp	s0, s0, [sp, #0x90]
      dc: 2d1303e0     	stp	s0, s0, [sp, #0x98]
      e0: bd00a3e0     	str	s0, [sp, #0xa0]
      e4: 2d0e6ffb     	stp	s27, s27, [sp, #0x70]
      e8: 2d0d6ffb     	stp	s27, s27, [sp, #0x68]
      ec: 2d0c6ffb     	stp	s27, s27, [sp, #0x60]
      f0: 2d1813e9     	stp	s9, s4, [sp, #0xc0]
      f4: 2d41bbe9     	ldp	s9, s14, [sp, #0xc]
      f8: 2d1517f3     	stp	s19, s5, [sp, #0xa8]
      fc: aa0c03ed     	mov	x13, x12
     100: aa0b03ee     	mov	x14, x11
     104: bd012bf7     	str	s23, [sp, #0x128]
     108: 2d43cffb     	ldp	s27, s19, [sp, #0x1c]
     10c: bd012fe8     	str	s8, [sp, #0x12c]
     110: 5280008f     	mov	w15, #0x4               // =4
     114: bd400bef     	ldr	s15, [sp, #0x8]
     118: 2d160fff     	stp	s31, s3, [sp, #0xb0]
     11c: bd4027ea     	ldr	s10, [sp, #0x24]
     120: 2d1973e2     	stp	s2, s28, [sp, #0xc8]
     124: 2d42afe8     	ldp	s8, s11, [sp, #0x14]
     128: 2d177bfd     	stp	s29, s30, [sp, #0xb8]
     12c: 2d477bff     	ldp	s31, s30, [sp, #0x38]
     130: 2d1b67f1     	stp	s17, s25, [sp, #0xd8]
     134: 2d4877f9     	ldp	s25, s29, [sp, #0x40]
     138: 2d1a4be0     	stp	s0, s18, [sp, #0xd0]
     13c: 2d464bec     	ldp	s12, s18, [sp, #0x30]
     140: bd00a7fa     	str	s26, [sp, #0xa4]
     144: 2d455ffc     	ldp	s28, s23, [sp, #0x28]
     148: bd005be7     	str	s7, [sp, #0x58]
     14c: 2d0787e6     	stp	s6, s1, [sp, #0x3c]
     150: 2d7e69a0     	ldp	s0, s26, [x13, #-0x10]
     154: bd0047f0     	str	s16, [sp, #0x44]
     158: f10005ef     	subs	x15, x15, #0x1
     15c: bd407be1     	ldr	s1, [sp, #0x78]
     160: 2d7e45d0     	ldp	s16, s17, [x14, #-0x10]
     164: 2d7f0da2     	ldp	s2, s3, [x13, #-0x8]
     168: 2d4015a4     	ldp	s4, s5, [x13]
     16c: 2d411da6     	ldp	s6, s7, [x13, #0x8]
     170: 1f004e13     	fmadd	s19, s16, s0, s19
     174: 1f1a2a0a     	fmadd	s10, s16, s26, s10
     178: 1f02721c     	fmadd	s28, s16, s2, s28
     17c: 910081ad     	add	x13, x13, #0x20
     180: 1f036e1b     	fmadd	s27, s16, s3, s27
     184: 1f045e17     	fmadd	s23, s16, s4, s23
     188: 1f05320c     	fmadd	s12, s16, s5, s12
     18c: 1f064a12     	fmadd	s18, s16, s6, s18
     190: 1f077e1f     	fmadd	s31, s16, s7, s31
     194: 1f007a3e     	fmadd	s30, s17, s0, s30
     198: 1f1a6639     	fmadd	s25, s17, s26, s25
     19c: 1f023e2f     	fmadd	s15, s17, s2, s15
     1a0: 1f032629     	fmadd	s9, s17, s3, s9
     1a4: 1f043a2e     	fmadd	s14, s17, s4, s14
     1a8: 1f052228     	fmadd	s8, s17, s5, s8
     1ac: 1f062e2b     	fmadd	s11, s17, s6, s11
     1b0: 1f07763d     	fmadd	s29, s17, s7, s29
     1b4: 2d7f45d0     	ldp	s16, s17, [x14, #-0x8]
     1b8: 1f000601     	fmadd	s1, s16, s0, s1
     1bc: bd007be1     	str	s1, [sp, #0x78]
     1c0: bd405fe1     	ldr	s1, [sp, #0x5c]
     1c4: 1f1a0601     	fmadd	s1, s16, s26, s1
     1c8: bd005fe1     	str	s1, [sp, #0x5c]
     1cc: bd404be1     	ldr	s1, [sp, #0x48]
     1d0: 1f020601     	fmadd	s1, s16, s2, s1
     1d4: bd004be1     	str	s1, [sp, #0x48]
     1d8: bd404fe1     	ldr	s1, [sp, #0x4c]
     1dc: 1f030601     	fmadd	s1, s16, s3, s1
     1e0: bd004fe1     	str	s1, [sp, #0x4c]
     1e4: bd4053e1     	ldr	s1, [sp, #0x50]
     1e8: 1f040601     	fmadd	s1, s16, s4, s1
     1ec: bd0053e1     	str	s1, [sp, #0x50]
     1f0: bd4057e1     	ldr	s1, [sp, #0x54]
     1f4: 1f050601     	fmadd	s1, s16, s5, s1
     1f8: bd0057e1     	str	s1, [sp, #0x54]
     1fc: bd407fe1     	ldr	s1, [sp, #0x7c]
     200: 1f060601     	fmadd	s1, s16, s6, s1
     204: bd007fe1     	str	s1, [sp, #0x7c]
     208: bd4083e1     	ldr	s1, [sp, #0x80]
     20c: 1f070601     	fmadd	s1, s16, s7, s1
     210: bd0083e1     	str	s1, [sp, #0x80]
     214: bd4087e1     	ldr	s1, [sp, #0x84]
     218: 1f000621     	fmadd	s1, s17, s0, s1
     21c: bd0087e1     	str	s1, [sp, #0x84]
     220: bd408be1     	ldr	s1, [sp, #0x88]
     224: 1f1a0621     	fmadd	s1, s17, s26, s1
     228: bd008be1     	str	s1, [sp, #0x88]
     22c: bd408fe1     	ldr	s1, [sp, #0x8c]
     230: 1f020621     	fmadd	s1, s17, s2, s1
     234: bd008fe1     	str	s1, [sp, #0x8c]
     238: bd4093e1     	ldr	s1, [sp, #0x90]
     23c: 1f030621     	fmadd	s1, s17, s3, s1
     240: bd0093e1     	str	s1, [sp, #0x90]
     244: bd4097e1     	ldr	s1, [sp, #0x94]
     248: 1f040621     	fmadd	s1, s17, s4, s1
     24c: bd0097e1     	str	s1, [sp, #0x94]
     250: bd409be1     	ldr	s1, [sp, #0x98]
     254: 1f050621     	fmadd	s1, s17, s5, s1
     258: bd009be1     	str	s1, [sp, #0x98]
     25c: bd409fe1     	ldr	s1, [sp, #0x9c]
     260: 1f060621     	fmadd	s1, s17, s6, s1
     264: bd009fe1     	str	s1, [sp, #0x9c]
     268: bd40a3e1     	ldr	s1, [sp, #0xa0]
     26c: 1f070621     	fmadd	s1, s17, s7, s1
     270: 2d4045d0     	ldp	s16, s17, [x14]
     274: bd00a3e1     	str	s1, [sp, #0xa0]
     278: bd4067e1     	ldr	s1, [sp, #0x64]
     27c: 1f000601     	fmadd	s1, s16, s0, s1
     280: bd0067e1     	str	s1, [sp, #0x64]
     284: bd4063e1     	ldr	s1, [sp, #0x60]
     288: 1f1a0601     	fmadd	s1, s16, s26, s1
     28c: bd0063e1     	str	s1, [sp, #0x60]
     290: bd406be1     	ldr	s1, [sp, #0x68]
     294: 1f020601     	fmadd	s1, s16, s2, s1
     298: bd006be1     	str	s1, [sp, #0x68]
     29c: bd406fe1     	ldr	s1, [sp, #0x6c]
     2a0: 1f030601     	fmadd	s1, s16, s3, s1
     2a4: bd006fe1     	str	s1, [sp, #0x6c]
     2a8: bd4073e1     	ldr	s1, [sp, #0x70]
     2ac: 1f040601     	fmadd	s1, s16, s4, s1
     2b0: bd0073e1     	str	s1, [sp, #0x70]
     2b4: bd4077e1     	ldr	s1, [sp, #0x74]
     2b8: 1f050601     	fmadd	s1, s16, s5, s1
     2bc: bd0077e1     	str	s1, [sp, #0x74]
     2c0: bd40a7e1     	ldr	s1, [sp, #0xa4]
     2c4: 1f060601     	fmadd	s1, s16, s6, s1
     2c8: bd00a7e1     	str	s1, [sp, #0xa4]
     2cc: bd412be1     	ldr	s1, [sp, #0x128]
     2d0: 1f070601     	fmadd	s1, s16, s7, s1
     2d4: bd012be1     	str	s1, [sp, #0x128]
     2d8: bd40abe1     	ldr	s1, [sp, #0xa8]
     2dc: 1f000621     	fmadd	s1, s17, s0, s1
     2e0: bd00abe1     	str	s1, [sp, #0xa8]
     2e4: bd40c3e1     	ldr	s1, [sp, #0xc0]
     2e8: 1f1a0621     	fmadd	s1, s17, s26, s1
     2ec: bd00c3e1     	str	s1, [sp, #0xc0]
     2f0: bd40afe1     	ldr	s1, [sp, #0xac]
     2f4: 1f020621     	fmadd	s1, s17, s2, s1
     2f8: bd00afe1     	str	s1, [sp, #0xac]
     2fc: bd40c7e1     	ldr	s1, [sp, #0xc4]
     300: 1f030621     	fmadd	s1, s17, s3, s1
     304: bd00c7e1     	str	s1, [sp, #0xc4]
     308: bd40b3e1     	ldr	s1, [sp, #0xb0]
     30c: 1f040621     	fmadd	s1, s17, s4, s1
     310: bd00b3e1     	str	s1, [sp, #0xb0]
     314: bd412fe1     	ldr	s1, [sp, #0x12c]
     318: 1f050621     	fmadd	s1, s17, s5, s1
     31c: bd012fe1     	str	s1, [sp, #0x12c]
     320: bd40b7e1     	ldr	s1, [sp, #0xb4]
     324: 1f060621     	fmadd	s1, s17, s6, s1
     328: bd00b7e1     	str	s1, [sp, #0xb4]
     32c: bd40cbe1     	ldr	s1, [sp, #0xc8]
     330: 1f070621     	fmadd	s1, s17, s7, s1
     334: 2d4145d0     	ldp	s16, s17, [x14, #0x8]
     338: 910081ce     	add	x14, x14, #0x20
     33c: 1f065234     	fmadd	s20, s17, s6, s20
     340: 1f02362d     	fmadd	s13, s17, s2, s13
     344: bd00cbe1     	str	s1, [sp, #0xc8]
     348: bd40bbe1     	ldr	s1, [sp, #0xb8]
     34c: 1f036238     	fmadd	s24, s17, s3, s24
     350: 1f045a36     	fmadd	s22, s17, s4, s22
     354: 1f055635     	fmadd	s21, s17, s5, s21
     358: 1f000601     	fmadd	s1, s16, s0, s1
     35c: bd00bbe1     	str	s1, [sp, #0xb8]
     360: bd40cfe1     	ldr	s1, [sp, #0xcc]
     364: 1f1a0601     	fmadd	s1, s16, s26, s1
     368: bd00cfe1     	str	s1, [sp, #0xcc]
     36c: bd40bfe1     	ldr	s1, [sp, #0xbc]
     370: 1f020601     	fmadd	s1, s16, s2, s1
     374: bd00bfe1     	str	s1, [sp, #0xbc]
     378: bd40d3e1     	ldr	s1, [sp, #0xd0]
     37c: 1f030601     	fmadd	s1, s16, s3, s1
     380: bd00d3e1     	str	s1, [sp, #0xd0]
     384: bd40dfe1     	ldr	s1, [sp, #0xdc]
     388: 1f040601     	fmadd	s1, s16, s4, s1
     38c: bd00dfe1     	str	s1, [sp, #0xdc]
     390: bd40d7e1     	ldr	s1, [sp, #0xd4]
     394: 1f050601     	fmadd	s1, s16, s5, s1
     398: bd00d7e1     	str	s1, [sp, #0xd4]
     39c: bd40dbe1     	ldr	s1, [sp, #0xd8]
     3a0: 1f060601     	fmadd	s1, s16, s6, s1
     3a4: bd403fe6     	ldr	s6, [sp, #0x3c]
     3a8: 1f071a26     	fmadd	s6, s17, s7, s6
     3ac: bd00dbe1     	str	s1, [sp, #0xd8]
     3b0: bd405be1     	ldr	s1, [sp, #0x58]
     3b4: 1f070601     	fmadd	s1, s16, s7, s1
     3b8: bd005be1     	str	s1, [sp, #0x58]
     3bc: 2d4843e1     	ldp	s1, s16, [sp, #0x40]
     3c0: 1f004230     	fmadd	s16, s17, s0, s16
     3c4: 1f1a0621     	fmadd	s1, s17, s26, s1
     3c8: 54ffec21     	b.ne	0x14c <sgemm_tile_8x8_varK_cleanup+0x14c>
     3cc: 2d04f3ea     	stp	s10, s28, [sp, #0x24]
     3d0: 2d5973e2     	ldp	s2, s28, [sp, #0xc8]
     3d4: 2d03cffb     	stp	s27, s19, [sp, #0x1c]
     3d8: 91001d2d     	add	x13, x9, #0x7
     3dc: 91001129     	add	x9, x9, #0x4
     3e0: 2d06fff2     	stp	s18, s31, [sp, #0x34]
     3e4: 2d54cffa     	ldp	s26, s19, [sp, #0xa4]
     3e8: 2d07e7fe     	stp	s30, s25, [sp, #0x3c]
     3ec: eb0a01bf     	cmp	x13, x10
     3f0: 9102016b     	add	x11, x11, #0x80
     3f4: 2d0127ef     	stp	s15, s9, [sp, #0x8]
     3f8: 2d5813e9     	ldp	s9, s4, [sp, #0xc0]
     3fc: bd0047fd     	str	s29, [sp, #0x44]
     400: 9102018c     	add	x12, x12, #0x80
     404: bd40bffe     	ldr	s30, [sp, #0xbc]
     408: 2d55ffe5     	ldp	s5, s31, [sp, #0xac]
     40c: 2d05b3f7     	stp	s23, s12, [sp, #0x2c]
     410: 2d0223ee     	stp	s14, s8, [sp, #0x10]
     414: bd412bf7     	ldr	s23, [sp, #0x128]
     418: bd412fe8     	ldr	s8, [sp, #0x12c]
     41c: bd405be7     	ldr	s7, [sp, #0x58]
     420: bd001beb     	str	s11, [sp, #0x18]
     424: 2d56f7e3     	ldp	s3, s29, [sp, #0xb4]
     428: 2d5a4be0     	ldp	s0, s18, [sp, #0xd0]
     42c: 2d5b67f1     	ldp	s17, s25, [sp, #0xd8]
     430: 54ffe603     	b.lo	0xf0 <sgemm_tile_8x8_varK_cleanup+0xf0>
     434: 1e204103     	fmov	s3, s8
     438: 1e2040e4     	fmov	s4, s7
     43c: bd405ff1     	ldr	s17, [sp, #0x5c]
     440: 2d53fbfc     	ldp	s28, s30, [sp, #0x9c]
     444: bd407bf2     	ldr	s18, [sp, #0x78]
     448: 2d52f7ff     	ldp	s31, s29, [sp, #0x94]
     44c: bd4047fb     	ldr	s27, [sp, #0x44]
     450: 2d51abe8     	ldp	s8, s10, [sp, #0x8c]
     454: 2d50a7eb     	ldp	s11, s9, [sp, #0x84]
     458: 2d4fbbec     	ldp	s12, s14, [sp, #0x7c]
     45c: 2d4a4fef     	ldp	s15, s19, [sp, #0x50]
     460: 2d496be7     	ldp	s7, s26, [sp, #0x48]
     464: 2d4383e5     	ldp	s5, s0, [sp, #0x1c]
     468: 14000033     	b	0x534 <sgemm_tile_8x8_varK_cleanup+0x534>
     46c: 2f00e400     	movi	d0, #0000000000000000
     470: 2f00e417     	movi	d23, #0000000000000000
     474: 2a1f03e8     	mov	w8, wzr
     478: 2f00e403     	movi	d3, #0000000000000000
     47c: 2f00e419     	movi	d25, #0000000000000000
     480: 2f00e404     	movi	d4, #0000000000000000
     484: 2f00e410     	movi	d16, #0000000000000000
     488: 2f00e401     	movi	d1, #0000000000000000
     48c: 2f00e40d     	movi	d13, #0000000000000000
     490: 2f00e418     	movi	d24, #0000000000000000
     494: 2f00e416     	movi	d22, #0000000000000000
     498: 2f00e415     	movi	d21, #0000000000000000
     49c: 2d0c03e0     	stp	s0, s0, [sp, #0x60]
     4a0: 2f00e414     	movi	d20, #0000000000000000
     4a4: 2f00e406     	movi	d6, #0000000000000000
     4a8: 2d0d03e0     	stp	s0, s0, [sp, #0x68]
     4ac: 2f00e41e     	movi	d30, #0000000000000000
     4b0: 2f00e41c     	movi	d28, #0000000000000000
     4b4: 2d0e03e0     	stp	s0, s0, [sp, #0x70]
     4b8: 2f00e41d     	movi	d29, #0000000000000000
     4bc: 2f00e41f     	movi	d31, #0000000000000000
     4c0: 2d1483e0     	stp	s0, s0, [sp, #0xa4]
     4c4: 2f00e40a     	movi	d10, #0000000000000000
     4c8: 2f00e408     	movi	d8, #0000000000000000
     4cc: 2d1803e0     	stp	s0, s0, [sp, #0xc0]
     4d0: 2f00e409     	movi	d9, #0000000000000000
     4d4: 2f00e40b     	movi	d11, #0000000000000000
     4d8: 2d1583e0     	stp	s0, s0, [sp, #0xac]
     4dc: 2f00e40e     	movi	d14, #0000000000000000
     4e0: 2f00e40c     	movi	d12, #0000000000000000
     4e4: 2d1683e0     	stp	s0, s0, [sp, #0xb4]
     4e8: 2f00e413     	movi	d19, #0000000000000000
     4ec: 2f00e40f     	movi	d15, #0000000000000000
     4f0: 2d1903e0     	stp	s0, s0, [sp, #0xc8]
     4f4: 2f00e41a     	movi	d26, #0000000000000000
     4f8: 2f00e407     	movi	d7, #0000000000000000
     4fc: bd00bfe0     	str	s0, [sp, #0xbc]
     500: 2f00e411     	movi	d17, #0000000000000000
     504: 2f00e412     	movi	d18, #0000000000000000
     508: 2d1a03e0     	stp	s0, s0, [sp, #0xd0]
     50c: 2f00e41b     	movi	d27, #0000000000000000
     510: 2f00e405     	movi	d5, #0000000000000000
     514: bd00dbe0     	str	s0, [sp, #0xd8]
     518: 2d0283e0     	stp	s0, s0, [sp, #0x14]
     51c: 2d0183e0     	stp	s0, s0, [sp, #0xc]
     520: bd000be0     	str	s0, [sp, #0x8]
     524: 2d0783e0     	stp	s0, s0, [sp, #0x3c]
     528: 2d0683e0     	stp	s0, s0, [sp, #0x34]
     52c: 2d0583e0     	stp	s0, s0, [sp, #0x2c]
     530: 2d0483e0     	stp	s0, s0, [sp, #0x24]
     534: 6b00011f     	cmp	w8, w0
     538: bd012fe3     	str	s3, [sp, #0x12c]
     53c: 2d13fbfc     	stp	s28, s30, [sp, #0x9c]
     540: 2d12f7ff     	stp	s31, s29, [sp, #0x94]
     544: 2d11abe8     	stp	s8, s10, [sp, #0x8c]
     548: 2d0f33f2     	stp	s18, s12, [sp, #0x78]
     54c: bd012bf7     	str	s23, [sp, #0x128]
     550: bd00dff9     	str	s25, [sp, #0xdc]
     554: 2d10a7eb     	stp	s11, s9, [sp, #0x84]
     558: bd0083ee     	str	s14, [sp, #0x80]
     55c: bd0047fb     	str	s27, [sp, #0x44]
     560: 540018aa     	b.ge	0x874 <sgemm_tile_8x8_varK_cleanup+0x874>
     564: 1e204269     	fmov	s9, s19
     568: 1e2041ee     	fmov	s14, s15
     56c: 528000e9     	mov	w9, #0x7                // =7
     570: 1e20434c     	fmov	s12, s26
     574: 1e2040fa     	fmov	s26, s7
     578: 2a080d29     	orr	w9, w9, w8, lsl #3
     57c: 1e204228     	fmov	s8, s17
     580: 2d42efea     	ldp	s10, s27, [sp, #0x14]
     584: 2d41afef     	ldp	s15, s11, [sp, #0xc]
     588: bd400bf3     	ldr	s19, [sp, #0x8]
     58c: bd4037f1     	ldr	s17, [sp, #0x34]
     590: bd402bf9     	ldr	s25, [sp, #0x28]
     594: 51001d2a     	sub	w10, w9, #0x7
     598: 5100152c     	sub	w12, w9, #0x5
     59c: 51000d2e     	sub	w14, w9, #0x3
     5a0: 1e204087     	fmov	s7, s4
     5a4: bc6a5824     	ldr	s4, [x1, w10, uxtw #2]
     5a8: bc6a585e     	ldr	s30, [x2, w10, uxtw #2]
     5ac: bc6c5842     	ldr	s2, [x2, w12, uxtw #2]
     5b0: bc6e585d     	ldr	s29, [x2, w14, uxtw #2]
     5b4: bd402ff2     	ldr	s18, [sp, #0x2c]
     5b8: 1f1e0080     	fmadd	s0, s4, s30, s0
     5bc: 5100192b     	sub	w11, w9, #0x6
     5c0: 5100092f     	sub	w15, w9, #0x2
     5c4: 1f026499     	fmadd	s25, s4, s2, s25
     5c8: 1f1d4892     	fmadd	s18, s4, s29, s18
     5cc: 51000530     	sub	w16, w9, #0x1
     5d0: bc6b5857     	ldr	s23, [x2, w11, uxtw #2]
     5d4: bc6f585f     	ldr	s31, [x2, w15, uxtw #2]
     5d8: bc70585c     	ldr	s28, [x2, w16, uxtw #2]
     5dc: 5100112d     	sub	w13, w9, #0x4
     5e0: 11000508     	add	w8, w8, #0x1
     5e4: bd0023e0     	str	s0, [sp, #0x20]
     5e8: bd4027e0     	ldr	s0, [sp, #0x24]
     5ec: bc6d5843     	ldr	s3, [x2, w13, uxtw #2]
     5f0: 2d054bf9     	stp	s25, s18, [sp, #0x28]
     5f4: bd4033f2     	ldr	s18, [sp, #0x30]
     5f8: 1f1c4491     	fmadd	s17, s4, s28, s17
     5fc: 1f170080     	fmadd	s0, s4, s23, s0
     600: 1f031485     	fmadd	s5, s4, s3, s5
     604: 6b00011f     	cmp	w8, w0
     608: 1f1f4892     	fmadd	s18, s4, s31, s18
     60c: bd0027e0     	str	s0, [sp, #0x24]
     610: bc695840     	ldr	s0, [x2, w9, uxtw #2]
     614: 2d0647f2     	stp	s18, s17, [sp, #0x30]
     618: bd403bf1     	ldr	s17, [sp, #0x38]
     61c: 1e2043b2     	fmov	s18, s29
     620: bd001fe5     	str	s5, [sp, #0x1c]
     624: bc6b5825     	ldr	s5, [x1, w11, uxtw #2]
     628: 1f004491     	fmadd	s17, s4, s0, s17
     62c: bd403fe4     	ldr	s4, [sp, #0x3c]
     630: 1f024cb3     	fmadd	s19, s5, s2, s19
     634: 1f033caf     	fmadd	s15, s5, s3, s15
     638: 1f1e10a4     	fmadd	s4, s5, s30, s4
     63c: 1f1d2cab     	fmadd	s11, s5, s29, s11
     640: 1f1f28aa     	fmadd	s10, s5, s31, s10
     644: 1f1c6cbb     	fmadd	s27, s5, s28, s27
     648: 2d0713f1     	stp	s17, s4, [sp, #0x38]
     64c: 2d4847e4     	ldp	s4, s17, [sp, #0x40]
     650: 1f0044b1     	fmadd	s17, s5, s0, s17
     654: 1f1710a4     	fmadd	s4, s5, s23, s4
     658: bd0047f1     	str	s17, [sp, #0x44]
     65c: 2d4f47e5     	ldp	s5, s17, [sp, #0x78]
     660: bd0043e4     	str	s4, [sp, #0x40]
     664: bc6c5824     	ldr	s4, [x1, w12, uxtw #2]
     668: 1f1e1485     	fmadd	s5, s4, s30, s5
     66c: 1f1c4499     	fmadd	s25, s4, s28, s17
     670: bd4083f1     	ldr	s17, [sp, #0x80]
     674: 1f172088     	fmadd	s8, s4, s23, s8
     678: 1f02689a     	fmadd	s26, s4, s2, s26
     67c: 1f03308c     	fmadd	s12, s4, s3, s12
     680: 1f1d388e     	fmadd	s14, s4, s29, s14
     684: 1e20437d     	fmov	s29, s27
     688: 1f1f2489     	fmadd	s9, s4, s31, s9
     68c: 1f004491     	fmadd	s17, s4, s0, s17
     690: bd4087e4     	ldr	s4, [sp, #0x84]
     694: bd007be5     	str	s5, [sp, #0x78]
     698: bc6d5825     	ldr	s5, [x1, w13, uxtw #2]
     69c: bd4097fb     	ldr	s27, [sp, #0x94]
     6a0: bd005fe8     	str	s8, [sp, #0x5c]
     6a4: 1e204268     	fmov	s8, s19
     6a8: 1e204353     	fmov	s19, s26
     6ac: 1f1e10a4     	fmadd	s4, s5, s30, s4
     6b0: 1e2041fa     	fmov	s26, s15
     6b4: 1e20418f     	fmov	s15, s12
     6b8: 2d0fc7f9     	stp	s25, s17, [sp, #0x7c]
     6bc: 1f126cb1     	fmadd	s17, s5, s18, s27
     6c0: bd409bfb     	ldr	s27, [sp, #0x98]
     6c4: 1e2041cc     	fmov	s12, s14
     6c8: 1e20416e     	fmov	s14, s11
     6cc: 1f1f6cbb     	fmadd	s27, s5, s31, s27
     6d0: bd0087e4     	str	s4, [sp, #0x84]
     6d4: bd408be4     	ldr	s4, [sp, #0x88]
     6d8: 1f1710a4     	fmadd	s4, s5, s23, s4
     6dc: 1e2041cb     	fmov	s11, s14
     6e0: 1e20418e     	fmov	s14, s12
     6e4: 2d12eff1     	stp	s17, s27, [sp, #0x94]
     6e8: bd409ffb     	ldr	s27, [sp, #0x9c]
     6ec: 1e2041ec     	fmov	s12, s15
     6f0: 1e20434f     	fmov	s15, s26
     6f4: 1e20427a     	fmov	s26, s19
     6f8: 1e204113     	fmov	s19, s8
     6fc: 1f1c6cb1     	fmadd	s17, s5, s28, s27
     700: bd40a3fb     	ldr	s27, [sp, #0xa0]
     704: bd405fe8     	ldr	s8, [sp, #0x5c]
     708: bd008be4     	str	s4, [sp, #0x88]
     70c: bd408fe4     	ldr	s4, [sp, #0x8c]
     710: 1f006cbb     	fmadd	s27, s5, s0, s27
     714: 1f0210a4     	fmadd	s4, s5, s2, s4
     718: 2d13eff1     	stp	s17, s27, [sp, #0x9c]
     71c: bd008fe4     	str	s4, [sp, #0x8c]
     720: bd4093e4     	ldr	s4, [sp, #0x90]
     724: 1f0310a4     	fmadd	s4, s5, s3, s4
     728: bd4067e5     	ldr	s5, [sp, #0x64]
     72c: bd0093e4     	str	s4, [sp, #0x90]
     730: bc6e5824     	ldr	s4, [x1, w14, uxtw #2]
     734: 1f1e1485     	fmadd	s5, s4, s30, s5
     738: bd0067e5     	str	s5, [sp, #0x64]
     73c: bd4063e5     	ldr	s5, [sp, #0x60]
     740: 1f171485     	fmadd	s5, s4, s23, s5
     744: bd0063e5     	str	s5, [sp, #0x60]
     748: bd406be5     	ldr	s5, [sp, #0x68]
     74c: 1f021485     	fmadd	s5, s4, s2, s5
     750: bd006be5     	str	s5, [sp, #0x68]
     754: 2d4defe5     	ldp	s5, s27, [sp, #0x6c]
     758: 1f126c91     	fmadd	s17, s4, s18, s27
     75c: bd4077fb     	ldr	s27, [sp, #0x74]
     760: 1f031485     	fmadd	s5, s4, s3, s5
     764: 1f1f6c9b     	fmadd	s27, s4, s31, s27
     768: bd006fe5     	str	s5, [sp, #0x6c]
     76c: bc6f5825     	ldr	s5, [x1, w15, uxtw #2]
     770: 2d0e6ff1     	stp	s17, s27, [sp, #0x70]
     774: bd40a7fb     	ldr	s27, [sp, #0xa4]
     778: 1f1c6c91     	fmadd	s17, s4, s28, s27
     77c: bd412bfb     	ldr	s27, [sp, #0x128]
     780: 1f006c9b     	fmadd	s27, s4, s0, s27
     784: bd40abe4     	ldr	s4, [sp, #0xa8]
     788: 1f1e10a4     	fmadd	s4, s5, s30, s4
     78c: bd012bfb     	str	s27, [sp, #0x128]
     790: 2d1493f1     	stp	s17, s4, [sp, #0xa4]
     794: bd40c3e4     	ldr	s4, [sp, #0xc0]
     798: 1f1710a4     	fmadd	s4, s5, s23, s4
     79c: bd00c3e4     	str	s4, [sp, #0xc0]
     7a0: 2d55efe4     	ldp	s4, s27, [sp, #0xac]
     7a4: 1f126cb1     	fmadd	s17, s5, s18, s27
     7a8: bd412ffb     	ldr	s27, [sp, #0x12c]
     7ac: 1f0210a4     	fmadd	s4, s5, s2, s4
     7b0: 1f1f6cbb     	fmadd	s27, s5, s31, s27
     7b4: bd00afe4     	str	s4, [sp, #0xac]
     7b8: bd40c7e4     	ldr	s4, [sp, #0xc4]
     7bc: bd012ffb     	str	s27, [sp, #0x12c]
     7c0: bd40b7fb     	ldr	s27, [sp, #0xb4]
     7c4: 1f0310a4     	fmadd	s4, s5, s3, s4
     7c8: 1f1c6cbb     	fmadd	s27, s5, s28, s27
     7cc: bd00c7e4     	str	s4, [sp, #0xc4]
     7d0: bc705824     	ldr	s4, [x1, w16, uxtw #2]
     7d4: 2d166ff1     	stp	s17, s27, [sp, #0xb0]
     7d8: bd40cbfb     	ldr	s27, [sp, #0xc8]
     7dc: bd40dff1     	ldr	s17, [sp, #0xdc]
     7e0: 1f006cbb     	fmadd	s27, s5, s0, s27
     7e4: bd40bbe5     	ldr	s5, [sp, #0xb8]
     7e8: 1f124499     	fmadd	s25, s4, s18, s17
     7ec: bd40d7f1     	ldr	s17, [sp, #0xd4]
     7f0: 1f1e1485     	fmadd	s5, s4, s30, s5
     7f4: 1f1f4491     	fmadd	s17, s4, s31, s17
     7f8: bd00bbe5     	str	s5, [sp, #0xb8]
     7fc: bd40cfe5     	ldr	s5, [sp, #0xcc]
     800: bd00d7f1     	str	s17, [sp, #0xd4]
     804: bd40dbf1     	ldr	s17, [sp, #0xd8]
     808: 1f171485     	fmadd	s5, s4, s23, s5
     80c: 1f1c4491     	fmadd	s17, s4, s28, s17
     810: 2d1917fb     	stp	s27, s5, [sp, #0xc8]
     814: bd40bfe5     	ldr	s5, [sp, #0xbc]
     818: 1e2043bb     	fmov	s27, s29
     81c: 2d1b67f1     	stp	s17, s25, [sp, #0xd8]
     820: bd4037f1     	ldr	s17, [sp, #0x34]
     824: bd402bf9     	ldr	s25, [sp, #0x28]
     828: 1f021485     	fmadd	s5, s4, s2, s5
     82c: bd00bfe5     	str	s5, [sp, #0xbc]
     830: bd40d3e5     	ldr	s5, [sp, #0xd0]
     834: 1f031485     	fmadd	s5, s4, s3, s5
     838: 1f001c84     	fmadd	s4, s4, s0, s7
     83c: bd00d3e5     	str	s5, [sp, #0xd0]
     840: bc695825     	ldr	s5, [x1, w9, uxtw #2]
     844: 11002129     	add	w9, w9, #0x8
     848: 1f1e40b0     	fmadd	s16, s5, s30, s16
     84c: 1f1704a1     	fmadd	s1, s5, s23, s1
     850: 1f0234ad     	fmadd	s13, s5, s2, s13
     854: 1f0360b8     	fmadd	s24, s5, s3, s24
     858: 1f1258b6     	fmadd	s22, s5, s18, s22
     85c: 1f1f54b5     	fmadd	s21, s5, s31, s21
     860: 1f1c50b4     	fmadd	s20, s5, s28, s20
     864: 1f0018a6     	fmadd	s6, s5, s0, s6
     868: 2d4383e5     	ldp	s5, s0, [sp, #0x1c]
     86c: 54ffe94b     	b.lt	0x594 <sgemm_tile_8x8_varK_cleanup+0x594>
     870: 1400000b     	b	0x89c <sgemm_tile_8x8_varK_cleanup+0x89c>
     874: 1e2041ee     	fmov	s14, s15
     878: 2d42efea     	ldp	s10, s27, [sp, #0x14]
     87c: 2d41afef     	ldp	s15, s11, [sp, #0xc]
     880: 1e204269     	fmov	s9, s19
     884: 1e204228     	fmov	s8, s17
     888: bd400bf3     	ldr	s19, [sp, #0x8]
     88c: bd4037f1     	ldr	s17, [sp, #0x34]
     890: bd402bf9     	ldr	s25, [sp, #0x28]
     894: 1e20434c     	fmov	s12, s26
     898: 1e2040fa     	fmov	s26, s7
     89c: bd000060     	str	s0, [x3]
     8a0: bd4027e0     	ldr	s0, [sp, #0x24]
     8a4: f94093fd     	ldr	x29, [sp, #0x120]
     8a8: 2d05ac6f     	stp	s15, s11, [x3, #0x2c]
     8ac: 2d00e460     	stp	s0, s25, [x3, #0x4]
     8b0: 2d4583e2     	ldp	s2, s0, [sp, #0x2c]
     8b4: 2d06ec6a     	stp	s10, s27, [x3, #0x34]
     8b8: 6d502beb     	ldp	d11, d10, [sp, #0x100]
     8bc: 2d08e868     	stp	s8, s26, [x3, #0x44]
     8c0: 2d018865     	stp	s5, s2, [x3, #0xc]
     8c4: 2d02c460     	stp	s0, s17, [x3, #0x14]
     8c8: 2d4703e2     	ldp	s2, s0, [sp, #0x38]
     8cc: 2d09b86c     	stp	s12, s14, [x3, #0x4c]
     8d0: 6d4e3bef     	ldp	d15, d14, [sp, #0xe0]
     8d4: 2d1cb461     	stp	s1, s13, [x3, #0xe4]
     8d8: 6d4f33ed     	ldp	d13, d12, [sp, #0xf0]
     8dc: 2d038062     	stp	s2, s0, [x3, #0x1c]
     8e0: 2d480fe2     	ldp	s2, s3, [sp, #0x40]
     8e4: 2d1bc064     	stp	s4, s16, [x3, #0xdc]
     8e8: 2d1dd878     	stp	s24, s22, [x3, #0xec]
     8ec: 2d04cc62     	stp	s2, s19, [x3, #0x24]
     8f0: 2d4f03e2     	ldp	s2, s0, [sp, #0x78]
     8f4: 2d1ed075     	stp	s21, s20, [x3, #0xf4]
     8f8: bd00fc66     	str	s6, [x3, #0xfc]
     8fc: 2d078863     	stp	s3, s2, [x3, #0x3c]
     900: 2d4c0fe5     	ldp	s5, s3, [sp, #0x60]
     904: 2d0a8069     	stp	s9, s0, [x3, #0x54]
     908: 2d5003e2     	ldp	s2, s0, [sp, #0x80]
     90c: 6d5123e9     	ldp	d9, d8, [sp, #0x110]
     910: 2d0b8062     	stp	s2, s0, [x3, #0x5c]
     914: 2d5103e2     	ldp	s2, s0, [sp, #0x88]
     918: 2d0c8062     	stp	s2, s0, [x3, #0x64]
     91c: 2d5203e2     	ldp	s2, s0, [sp, #0x90]
     920: 2d0d8062     	stp	s2, s0, [x3, #0x6c]
     924: 2d5303e2     	ldp	s2, s0, [sp, #0x98]
     928: 2d0e8062     	stp	s2, s0, [x3, #0x74]
     92c: bd40a3e2     	ldr	s2, [sp, #0xa0]
     930: bd40a7e0     	ldr	s0, [sp, #0xa4]
     934: 2d0f8c62     	stp	s2, s3, [x3, #0x7c]
     938: 2d4d0fe2     	ldp	s2, s3, [sp, #0x68]
     93c: 2d108865     	stp	s5, s2, [x3, #0x84]
     940: 2d4e17e2     	ldp	s2, s5, [sp, #0x70]
     944: 2d118863     	stp	s3, s2, [x3, #0x8c]
     948: bd412be2     	ldr	s2, [sp, #0x128]
     94c: 2d128065     	stp	s5, s0, [x3, #0x94]
     950: bd40abe0     	ldr	s0, [sp, #0xa8]
     954: 2d138062     	stp	s2, s0, [x3, #0x9c]
     958: bd40c3e2     	ldr	s2, [sp, #0xc0]
     95c: bd40afe0     	ldr	s0, [sp, #0xac]
     960: 2d148062     	stp	s2, s0, [x3, #0xa4]
     964: bd40c7e2     	ldr	s2, [sp, #0xc4]
     968: bd40b3e0     	ldr	s0, [sp, #0xb0]
     96c: 2d158062     	stp	s2, s0, [x3, #0xac]
     970: bd412fe2     	ldr	s2, [sp, #0x12c]
     974: bd40b7e0     	ldr	s0, [sp, #0xb4]
     978: 2d168062     	stp	s2, s0, [x3, #0xb4]
     97c: bd40cbe2     	ldr	s2, [sp, #0xc8]
     980: bd40bbe0     	ldr	s0, [sp, #0xb8]
     984: 2d178062     	stp	s2, s0, [x3, #0xbc]
     988: bd40cfe2     	ldr	s2, [sp, #0xcc]
     98c: bd40bfe0     	ldr	s0, [sp, #0xbc]
     990: 2d188062     	stp	s2, s0, [x3, #0xc4]
     994: bd40d3e2     	ldr	s2, [sp, #0xd0]
     998: bd40dfe0     	ldr	s0, [sp, #0xdc]
     99c: 2d198062     	stp	s2, s0, [x3, #0xcc]
     9a0: 2d5a83e2     	ldp	s2, s0, [sp, #0xd4]
     9a4: 2d1a8062     	stp	s2, s0, [x3, #0xd4]
     9a8: 9104c3ff     	add	sp, sp, #0x130
     9ac: d65f03c0     	ret
