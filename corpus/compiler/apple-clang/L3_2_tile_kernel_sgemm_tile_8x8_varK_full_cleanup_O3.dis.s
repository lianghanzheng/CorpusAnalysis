
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_8x8_varK_full_cleanup>:
       0: 6db83bef     	stp	d15, d14, [sp, #-0x80]!
       4: 6d0133ed     	stp	d13, d12, [sp, #0x10]
       8: 6d022beb     	stp	d11, d10, [sp, #0x20]
       c: 6d0323e9     	stp	d9, d8, [sp, #0x30]
      10: a9047bfd     	stp	x29, x30, [sp, #0x40]
      14: a9055ffc     	stp	x28, x23, [sp, #0x50]
      18: a90657f6     	stp	x22, x21, [sp, #0x60]
      1c: a9074ff4     	stp	x20, x19, [sp, #0x70]
      20: 910103fd     	add	x29, sp, #0x40
      24: d10783ff     	sub	sp, sp, #0x1e0
      28: 6f00e400     	movi	v0.2d, #0000000000000000
      2c: aa0503f3     	mov	x19, x5
      30: 7100105f     	cmp	w2, #0x4
      34: ad0703e0     	stp	q0, q0, [sp, #0xe0]
      38: ad0803e0     	stp	q0, q0, [sp, #0x100]
      3c: ad0903e0     	stp	q0, q0, [sp, #0x120]
      40: ad0a03e0     	stp	q0, q0, [sp, #0x140]
      44: ad0b03e0     	stp	q0, q0, [sp, #0x160]
      48: ad0c03e0     	stp	q0, q0, [sp, #0x180]
      4c: ad0d03e0     	stp	q0, q0, [sp, #0x1a0]
      50: ad0e03e0     	stp	q0, q0, [sp, #0x1c0]
      54: 54002c0b     	b.lt	0x5d4 <sgemm_tile_8x8_varK_full_cleanup+0x5d4>
      58: 2f00e406     	movi	d6, #0000000000000000
      5c: 2f00e414     	movi	d20, #0000000000000000
      60: aa1f03e9     	mov	x9, xzr
      64: 2f00e415     	movi	d21, #0000000000000000
      68: 2f00e416     	movi	d22, #0000000000000000
      6c: 2a0203ea     	mov	w10, w2
      70: 2f00e418     	movi	d24, #0000000000000000
      74: 2f00e40d     	movi	d13, #0000000000000000
      78: 121e7048     	and	w8, w2, #0x7ffffffc
      7c: 2f00e401     	movi	d1, #0000000000000000
      80: 2f00e410     	movi	d16, #0000000000000000
      84: 9100406b     	add	x11, x3, #0x10
      88: 2f00e400     	movi	d0, #0000000000000000
      8c: 2f00e419     	movi	d25, #0000000000000000
      90: 9100408c     	add	x12, x4, #0x10
      94: 2f00e41f     	movi	d31, #0000000000000000
      98: 2f00e40a     	movi	d10, #0000000000000000
      9c: 2f00e41c     	movi	d28, #0000000000000000
      a0: 2f00e41d     	movi	d29, #0000000000000000
      a4: 2f00e40e     	movi	d14, #0000000000000000
      a8: 2f00e40b     	movi	d11, #0000000000000000
      ac: 2f00e408     	movi	d8, #0000000000000000
      b0: 2f00e409     	movi	d9, #0000000000000000
      b4: 2f00e412     	movi	d18, #0000000000000000
      b8: 2d0e83e0     	stp	s0, s0, [sp, #0x74]
      bc: 2f00e40f     	movi	d15, #0000000000000000
      c0: 2f00e40c     	movi	d12, #0000000000000000
      c4: 2f00e413     	movi	d19, #0000000000000000
      c8: 2f00e41b     	movi	d27, #0000000000000000
      cc: 2f00e417     	movi	d23, #0000000000000000
      d0: 2f00e41e     	movi	d30, #0000000000000000
      d4: 2f00e41a     	movi	d26, #0000000000000000
      d8: 2f00e402     	movi	d2, #0000000000000000
      dc: 2f00e403     	movi	d3, #0000000000000000
      e0: 2f00e404     	movi	d4, #0000000000000000
      e4: 2f00e405     	movi	d5, #0000000000000000
      e8: 2f00e407     	movi	d7, #0000000000000000
      ec: 2f00e411     	movi	d17, #0000000000000000
      f0: 2d15fbfe     	stp	s30, s30, [sp, #0xac]
      f4: 2d0783fe     	stp	s30, s0, [sp, #0x3c]
      f8: 2d06fbfe     	stp	s30, s30, [sp, #0x34]
      fc: 2d14fbfe     	stp	s30, s30, [sp, #0xa4]
     100: 2d05fbfe     	stp	s30, s30, [sp, #0x2c]
     104: 2d13fbfe     	stp	s30, s30, [sp, #0x9c]
     108: 2d12fbfe     	stp	s30, s30, [sp, #0x94]
     10c: 2d11fbfe     	stp	s30, s30, [sp, #0x8c]
     110: 2d10fbfe     	stp	s30, s30, [sp, #0x84]
     114: 2d0ffbfe     	stp	s30, s30, [sp, #0x7c]
     118: 2d0cfbfe     	stp	s30, s30, [sp, #0x64]
     11c: 2d0bfbfe     	stp	s30, s30, [sp, #0x5c]
     120: 2d0afbfe     	stp	s30, s30, [sp, #0x54]
     124: 2d09fbfe     	stp	s30, s30, [sp, #0x4c]
     128: 2d08fbfe     	stp	s30, s30, [sp, #0x44]
     12c: bd006ff1     	str	s17, [sp, #0x6c]
     130: 2d1b6fff     	stp	s31, s27, [sp, #0xd8]
     134: 1e20415f     	fmov	s31, s10
     138: aa0c03ed     	mov	x13, x12
     13c: 2d194be8     	stp	s8, s18, [sp, #0xc8]
     140: 1e204232     	fmov	s18, s17
     144: aa0b03ee     	mov	x14, x11
     148: 2d1a3bfc     	stp	s28, s14, [sp, #0xd0]
     14c: 1e20400e     	fmov	s14, s0
     150: 1e20407c     	fmov	s28, s3
     154: 2d477bea     	ldp	s10, s30, [sp, #0x38]
     158: 2d1693e5     	stp	s5, s4, [sp, #0xb4]
     15c: 2d466fe8     	ldp	s8, s27, [sp, #0x30]
     160: bd00c7ec     	str	s12, [sp, #0xc4]
     164: bd402fec     	ldr	s12, [sp, #0x2c]
     168: bd406fe4     	ldr	s4, [sp, #0x6c]
     16c: 5280008f     	mov	w15, #0x4               // =4
     170: 2d17ebe2     	stp	s2, s26, [sp, #0xbc]
     174: bd003ff0     	str	s16, [sp, #0x3c]
     178: 2d7e69a0     	ldp	s0, s26, [x13, #-0x10]
     17c: 2d7e45d0     	ldp	s16, s17, [x14, #-0x10]
     180: f10005ef     	subs	x15, x15, #0x1
     184: 2d7f0da2     	ldp	s2, s3, [x13, #-0x8]
     188: 2d0687e6     	stp	s6, s1, [sp, #0x34]
     18c: bd40b7e1     	ldr	s1, [sp, #0xb4]
     190: 1f1a1204     	fmadd	s4, s16, s26, s4
     194: 1f004a12     	fmadd	s18, s16, s0, s18
     198: 1f021e07     	fmadd	s7, s16, s2, s7
     19c: 1f030601     	fmadd	s1, s16, s3, s1
     1a0: 2d0d9fe4     	stp	s4, s7, [sp, #0x6c]
     1a4: 2d4015a4     	ldp	s4, s5, [x13]
     1a8: bd00b7e1     	str	s1, [sp, #0xb4]
     1ac: bd4047e1     	ldr	s1, [sp, #0x44]
     1b0: 2d411da6     	ldp	s6, s7, [x13, #0x8]
     1b4: 910081ad     	add	x13, x13, #0x20
     1b8: 1f040601     	fmadd	s1, s16, s4, s1
     1bc: bd0047e1     	str	s1, [sp, #0x44]
     1c0: bd404be1     	ldr	s1, [sp, #0x48]
     1c4: 1f050601     	fmadd	s1, s16, s5, s1
     1c8: bd004be1     	str	s1, [sp, #0x48]
     1cc: bd404fe1     	ldr	s1, [sp, #0x4c]
     1d0: 1f060601     	fmadd	s1, s16, s6, s1
     1d4: bd004fe1     	str	s1, [sp, #0x4c]
     1d8: bd4053e1     	ldr	s1, [sp, #0x50]
     1dc: 1f070601     	fmadd	s1, s16, s7, s1
     1e0: bd0053e1     	str	s1, [sp, #0x50]
     1e4: bd4057e1     	ldr	s1, [sp, #0x54]
     1e8: 1f000621     	fmadd	s1, s17, s0, s1
     1ec: bd0057e1     	str	s1, [sp, #0x54]
     1f0: bd405be1     	ldr	s1, [sp, #0x58]
     1f4: 1f1a0621     	fmadd	s1, s17, s26, s1
     1f8: bd005be1     	str	s1, [sp, #0x58]
     1fc: bd405fe1     	ldr	s1, [sp, #0x5c]
     200: 1f020621     	fmadd	s1, s17, s2, s1
     204: bd005fe1     	str	s1, [sp, #0x5c]
     208: bd4063e1     	ldr	s1, [sp, #0x60]
     20c: 1f030621     	fmadd	s1, s17, s3, s1
     210: bd0063e1     	str	s1, [sp, #0x60]
     214: bd4067e1     	ldr	s1, [sp, #0x64]
     218: 1f040621     	fmadd	s1, s17, s4, s1
     21c: bd0067e1     	str	s1, [sp, #0x64]
     220: bd406be1     	ldr	s1, [sp, #0x68]
     224: 1f050621     	fmadd	s1, s17, s5, s1
     228: bd006be1     	str	s1, [sp, #0x68]
     22c: bd407fe1     	ldr	s1, [sp, #0x7c]
     230: 1f060621     	fmadd	s1, s17, s6, s1
     234: bd007fe1     	str	s1, [sp, #0x7c]
     238: bd4083e1     	ldr	s1, [sp, #0x80]
     23c: 1f070621     	fmadd	s1, s17, s7, s1
     240: 2d7f45d0     	ldp	s16, s17, [x14, #-0x8]
     244: 1f00322c     	fmadd	s12, s17, s0, s12
     248: 1f022228     	fmadd	s8, s17, s2, s8
     24c: bd0083e1     	str	s1, [sp, #0x80]
     250: bd4087e1     	ldr	s1, [sp, #0x84]
     254: 1f04723c     	fmadd	s28, s17, s4, s28
     258: 1f066e3b     	fmadd	s27, s17, s6, s27
     25c: 1f000601     	fmadd	s1, s16, s0, s1
     260: bd0087e1     	str	s1, [sp, #0x84]
     264: bd408be1     	ldr	s1, [sp, #0x88]
     268: 1f1a0601     	fmadd	s1, s16, s26, s1
     26c: bd008be1     	str	s1, [sp, #0x88]
     270: bd408fe1     	ldr	s1, [sp, #0x8c]
     274: 1f020601     	fmadd	s1, s16, s2, s1
     278: bd008fe1     	str	s1, [sp, #0x8c]
     27c: bd4093e1     	ldr	s1, [sp, #0x90]
     280: 1f030601     	fmadd	s1, s16, s3, s1
     284: bd0093e1     	str	s1, [sp, #0x90]
     288: bd4097e1     	ldr	s1, [sp, #0x94]
     28c: 1f040601     	fmadd	s1, s16, s4, s1
     290: bd0097e1     	str	s1, [sp, #0x94]
     294: bd409be1     	ldr	s1, [sp, #0x98]
     298: 1f050601     	fmadd	s1, s16, s5, s1
     29c: bd009be1     	str	s1, [sp, #0x98]
     2a0: bd409fe1     	ldr	s1, [sp, #0x9c]
     2a4: 1f060601     	fmadd	s1, s16, s6, s1
     2a8: bd009fe1     	str	s1, [sp, #0x9c]
     2ac: bd40a3e1     	ldr	s1, [sp, #0xa0]
     2b0: 1f070601     	fmadd	s1, s16, s7, s1
     2b4: bd00a3e1     	str	s1, [sp, #0xa0]
     2b8: bd40a7e1     	ldr	s1, [sp, #0xa4]
     2bc: 1f1a0621     	fmadd	s1, s17, s26, s1
     2c0: bd00a7e1     	str	s1, [sp, #0xa4]
     2c4: bd40bbe1     	ldr	s1, [sp, #0xb8]
     2c8: 1f030621     	fmadd	s1, s17, s3, s1
     2cc: bd00bbe1     	str	s1, [sp, #0xb8]
     2d0: bd40bfe1     	ldr	s1, [sp, #0xbc]
     2d4: 1f050621     	fmadd	s1, s17, s5, s1
     2d8: bd00bfe1     	str	s1, [sp, #0xbc]
     2dc: bd40c3e1     	ldr	s1, [sp, #0xc0]
     2e0: 1f070621     	fmadd	s1, s17, s7, s1
     2e4: 2d4045d0     	ldp	s16, s17, [x14]
     2e8: 1f003a0e     	fmadd	s14, s16, s0, s14
     2ec: 1f022a0a     	fmadd	s10, s16, s2, s10
     2f0: bd00c3e1     	str	s1, [sp, #0xc0]
     2f4: bd40abe1     	ldr	s1, [sp, #0xa8]
     2f8: 1f047a1e     	fmadd	s30, s16, s4, s30
     2fc: 1f065e17     	fmadd	s23, s16, s6, s23
     300: 1f004e33     	fmadd	s19, s17, s0, s19
     304: 1f1a0601     	fmadd	s1, s16, s26, s1
     308: 1f023e2f     	fmadd	s15, s17, s2, s15
     30c: 1f042629     	fmadd	s9, s17, s4, s9
     310: 1f062e2b     	fmadd	s11, s17, s6, s11
     314: bd00abe1     	str	s1, [sp, #0xa8]
     318: bd40afe1     	ldr	s1, [sp, #0xac]
     31c: 1f030601     	fmadd	s1, s16, s3, s1
     320: bd00afe1     	str	s1, [sp, #0xac]
     324: bd40b3e1     	ldr	s1, [sp, #0xb0]
     328: 1f050601     	fmadd	s1, s16, s5, s1
     32c: bd00b3e1     	str	s1, [sp, #0xb0]
     330: bd40dfe1     	ldr	s1, [sp, #0xdc]
     334: 1f070601     	fmadd	s1, s16, s7, s1
     338: bd00dfe1     	str	s1, [sp, #0xdc]
     33c: bd40c7e1     	ldr	s1, [sp, #0xc4]
     340: 1f1a0621     	fmadd	s1, s17, s26, s1
     344: bd00c7e1     	str	s1, [sp, #0xc4]
     348: bd40cfe1     	ldr	s1, [sp, #0xcc]
     34c: 1f030621     	fmadd	s1, s17, s3, s1
     350: bd00cfe1     	str	s1, [sp, #0xcc]
     354: bd40cbe1     	ldr	s1, [sp, #0xc8]
     358: 1f050621     	fmadd	s1, s17, s5, s1
     35c: bd00cbe1     	str	s1, [sp, #0xc8]
     360: bd40d7e1     	ldr	s1, [sp, #0xd4]
     364: 1f070621     	fmadd	s1, s17, s7, s1
     368: 2d4145d0     	ldp	s16, s17, [x14, #0x8]
     36c: 910081ce     	add	x14, x14, #0x20
     370: 1f00761d     	fmadd	s29, s16, s0, s29
     374: 1f027e1f     	fmadd	s31, s16, s2, s31
     378: bd00d7e1     	str	s1, [sp, #0xd4]
     37c: bd40d3e1     	ldr	s1, [sp, #0xd0]
     380: 1f046619     	fmadd	s25, s16, s4, s25
     384: 1f065234     	fmadd	s20, s17, s6, s20
     388: 1f02362d     	fmadd	s13, s17, s2, s13
     38c: 1f1a0601     	fmadd	s1, s16, s26, s1
     390: 1f036238     	fmadd	s24, s17, s3, s24
     394: 1f045a36     	fmadd	s22, s17, s4, s22
     398: 1f055635     	fmadd	s21, s17, s5, s21
     39c: bd00d3e1     	str	s1, [sp, #0xd0]
     3a0: bd40dbe1     	ldr	s1, [sp, #0xd8]
     3a4: 1f030601     	fmadd	s1, s16, s3, s1
     3a8: bd00dbe1     	str	s1, [sp, #0xd8]
     3ac: bd4077e1     	ldr	s1, [sp, #0x74]
     3b0: 1f050602     	fmadd	s2, s16, s5, s1
     3b4: bd407be1     	ldr	s1, [sp, #0x78]
     3b8: 1f060601     	fmadd	s1, s16, s6, s1
     3bc: bd4037e6     	ldr	s6, [sp, #0x34]
     3c0: 1f071a26     	fmadd	s6, s17, s7, s6
     3c4: 2d0e87e2     	stp	s2, s1, [sp, #0x74]
     3c8: bd4043e1     	ldr	s1, [sp, #0x40]
     3cc: 1f070601     	fmadd	s1, s16, s7, s1
     3d0: 2d4d9fe4     	ldp	s4, s7, [sp, #0x6c]
     3d4: bd0043e1     	str	s1, [sp, #0x40]
     3d8: 2d4743e1     	ldp	s1, s16, [sp, #0x38]
     3dc: 1f004230     	fmadd	s16, s17, s0, s16
     3e0: 1f1a0621     	fmadd	s1, s17, s26, s1
     3e4: 54ffec81     	b.ne	0x174 <sgemm_tile_8x8_varK_full_cleanup+0x174>
     3e8: 1e204251     	fmov	s17, s18
     3ec: 1e204383     	fmov	s3, s28
     3f0: 2d06abfb     	stp	s27, s10, [sp, #0x34]
     3f4: 1e2041c0     	fmov	s0, s14
     3f8: 1e2043ea     	fmov	s10, s31
     3fc: 2d05a3ec     	stp	s12, s8, [sp, #0x2c]
     400: 2d5693e5     	ldp	s5, s4, [sp, #0xb4]
     404: bd40d7ee     	ldr	s14, [sp, #0xd4]
     408: 2d57ebe2     	ldp	s2, s26, [sp, #0xbc]
     40c: 91001d2d     	add	x13, x9, #0x7
     410: 2d58a3ec     	ldp	s12, s8, [sp, #0xc4]
     414: 91001129     	add	x9, x9, #0x4
     418: 2d59f3f2     	ldp	s18, s28, [sp, #0xcc]
     41c: eb0a01bf     	cmp	x13, x10
     420: 2d5b6fff     	ldp	s31, s27, [sp, #0xd8]
     424: 9102016b     	add	x11, x11, #0x80
     428: 9102018c     	add	x12, x12, #0x80
     42c: bd003ffe     	str	s30, [sp, #0x3c]
     430: 54ffe803     	b.lo	0x130 <sgemm_tile_8x8_varK_full_cleanup+0x130>
     434: bd4047fe     	ldr	s30, [sp, #0x44]
     438: 2d1d17e7     	stp	s7, s5, [sp, #0xe8]
     43c: 2d04bff7     	stp	s23, s15, [sp, #0x24]
     440: bd00f3fe     	str	s30, [sp, #0xf0]
     444: bd404bfe     	ldr	s30, [sp, #0x48]
     448: bd017bf7     	str	s23, [sp, #0x178]
     44c: 1e204137     	fmov	s23, s9
     450: 1e2040e9     	fmov	s9, s7
     454: bd00f7fe     	str	s30, [sp, #0xf4]
     458: bd404ffe     	ldr	s30, [sp, #0x4c]
     45c: bd017ffb     	str	s27, [sp, #0x17c]
     460: 2d4eefe7     	ldp	s7, s27, [sp, #0x74]
     464: bd00fbfe     	str	s30, [sp, #0xf8]
     468: bd4053fe     	ldr	s30, [sp, #0x50]
     46c: bd0183f3     	str	s19, [sp, #0x180]
     470: bd00fffe     	str	s30, [sp, #0xfc]
     474: bd4057fe     	ldr	s30, [sp, #0x54]
     478: bd018bef     	str	s15, [sp, #0x188]
     47c: 1e20424f     	fmov	s15, s18
     480: bd0103fe     	str	s30, [sp, #0x100]
     484: bd405bfe     	ldr	s30, [sp, #0x58]
     488: bd01bbfb     	str	s27, [sp, #0x1b8]
     48c: bd0107fe     	str	s30, [sp, #0x104]
     490: bd405ffe     	ldr	s30, [sp, #0x5c]
     494: bd018ff2     	str	s18, [sp, #0x18c]
     498: bd010bfe     	str	s30, [sp, #0x108]
     49c: bd4063fe     	ldr	s30, [sp, #0x60]
     4a0: bd0197e8     	str	s8, [sp, #0x194]
     4a4: bd4043e8     	ldr	s8, [sp, #0x40]
     4a8: bd010ffe     	str	s30, [sp, #0x10c]
     4ac: bd4067fe     	ldr	s30, [sp, #0x64]
     4b0: bd014fe4     	str	s4, [sp, #0x14c]
     4b4: bd0113fe     	str	s30, [sp, #0x110]
     4b8: 2d4d4bfe     	ldp	s30, s18, [sp, #0x68]
     4bc: bd0153e3     	str	s3, [sp, #0x150]
     4c0: bd0117fe     	str	s30, [sp, #0x114]
     4c4: bd407ffe     	ldr	s30, [sp, #0x7c]
     4c8: bd0157e2     	str	s2, [sp, #0x154]
     4cc: bd011bfe     	str	s30, [sp, #0x118]
     4d0: bd4083fe     	ldr	s30, [sp, #0x80]
     4d4: bd015ffa     	str	s26, [sp, #0x15c]
     4d8: bd011ffe     	str	s30, [sp, #0x11c]
     4dc: bd4087fe     	ldr	s30, [sp, #0x84]
     4e0: bd0163e0     	str	s0, [sp, #0x160]
     4e4: bd0123fe     	str	s30, [sp, #0x120]
     4e8: bd408bfe     	ldr	s30, [sp, #0x88]
     4ec: bd0187ec     	str	s12, [sp, #0x184]
     4f0: bd0127fe     	str	s30, [sp, #0x124]
     4f4: bd408ffe     	ldr	s30, [sp, #0x8c]
     4f8: bd0193f7     	str	s23, [sp, #0x190]
     4fc: bd012bfe     	str	s30, [sp, #0x128]
     500: bd4093fe     	ldr	s30, [sp, #0x90]
     504: bd019beb     	str	s11, [sp, #0x198]
     508: bd012ffe     	str	s30, [sp, #0x12c]
     50c: bd4097fe     	ldr	s30, [sp, #0x94]
     510: bd019fee     	str	s14, [sp, #0x19c]
     514: bd0133fe     	str	s30, [sp, #0x130]
     518: bd409bfe     	ldr	s30, [sp, #0x98]
     51c: bd01a3fd     	str	s29, [sp, #0x1a0]
     520: bd0137fe     	str	s30, [sp, #0x134]
     524: bd409ffe     	ldr	s30, [sp, #0x9c]
     528: bd01a7fc     	str	s28, [sp, #0x1a4]
     52c: bd013bfe     	str	s30, [sp, #0x138]
     530: bd40a3fe     	ldr	s30, [sp, #0xa0]
     534: bd01abea     	str	s10, [sp, #0x1a8]
     538: bd013ffe     	str	s30, [sp, #0x13c]
     53c: bd402ffe     	ldr	s30, [sp, #0x2c]
     540: bd01afff     	str	s31, [sp, #0x1ac]
     544: bd0143fe     	str	s30, [sp, #0x140]
     548: bd40a7fe     	ldr	s30, [sp, #0xa4]
     54c: bd01b3f9     	str	s25, [sp, #0x1b0]
     550: bd0147fe     	str	s30, [sp, #0x144]
     554: bd4033fe     	ldr	s30, [sp, #0x30]
     558: bd01b7e7     	str	s7, [sp, #0x1b4]
     55c: bd014bfe     	str	s30, [sp, #0x148]
     560: bd4037fe     	ldr	s30, [sp, #0x34]
     564: bd01bfe8     	str	s8, [sp, #0x1bc]
     568: bd015bfe     	str	s30, [sp, #0x158]
     56c: bd40abfe     	ldr	s30, [sp, #0xa8]
     570: bd01c3f0     	str	s16, [sp, #0x1c0]
     574: bd0167fe     	str	s30, [sp, #0x164]
     578: bd403bfe     	ldr	s30, [sp, #0x38]
     57c: bd01c7e1     	str	s1, [sp, #0x1c4]
     580: bd016bfe     	str	s30, [sp, #0x168]
     584: bd40affe     	ldr	s30, [sp, #0xac]
     588: bd01cbed     	str	s13, [sp, #0x1c8]
     58c: bd016ffe     	str	s30, [sp, #0x16c]
     590: bd403ffe     	ldr	s30, [sp, #0x3c]
     594: bd01cff8     	str	s24, [sp, #0x1cc]
     598: bd0173fe     	str	s30, [sp, #0x170]
     59c: bd40b3fe     	ldr	s30, [sp, #0xb0]
     5a0: bd01d3f6     	str	s22, [sp, #0x1d0]
     5a4: bd0177fe     	str	s30, [sp, #0x174]
     5a8: 1e20427e     	fmov	s30, s19
     5ac: 1e204233     	fmov	s19, s17
     5b0: 1e204371     	fmov	s17, s27
     5b4: 1e20419b     	fmov	s27, s12
     5b8: bd01d7f5     	str	s21, [sp, #0x1d4]
     5bc: bd01dbf4     	str	s20, [sp, #0x1d8]
     5c0: bd01dfe6     	str	s6, [sp, #0x1dc]
     5c4: 2d1c4bf3     	stp	s19, s18, [sp, #0xe0]
     5c8: 6b02011f     	cmp	w8, w2
     5cc: 540006cb     	b.lt	0x6a4 <sgemm_tile_8x8_varK_full_cleanup+0x6a4>
     5d0: 1400014b     	b	0xafc <sgemm_tile_8x8_varK_full_cleanup+0xafc>
     5d4: 2f00e400     	movi	d0, #0000000000000000
     5d8: 2f00e402     	movi	d2, #0000000000000000
     5dc: 2a1f03e8     	mov	w8, wzr
     5e0: 2f00e405     	movi	d5, #0000000000000000
     5e4: 2f00e406     	movi	d6, #0000000000000000
     5e8: 2f00e414     	movi	d20, #0000000000000000
     5ec: 2f00e415     	movi	d21, #0000000000000000
     5f0: 2f00e416     	movi	d22, #0000000000000000
     5f4: 2f00e418     	movi	d24, #0000000000000000
     5f8: 2f00e40d     	movi	d13, #0000000000000000
     5fc: 2f00e401     	movi	d1, #0000000000000000
     600: 2f00e410     	movi	d16, #0000000000000000
     604: bd00cbe0     	str	s0, [sp, #0xc8]
     608: 2f00e408     	movi	d8, #0000000000000000
     60c: 2f00e411     	movi	d17, #0000000000000000
     610: 2d0483e0     	stp	s0, s0, [sp, #0x24]
     614: 2f00e407     	movi	d7, #0000000000000000
     618: 2f00e419     	movi	d25, #0000000000000000
     61c: bd00dfe0     	str	s0, [sp, #0xdc]
     620: 2f00e41f     	movi	d31, #0000000000000000
     624: 2f00e40a     	movi	d10, #0000000000000000
     628: 2d1583e0     	stp	s0, s0, [sp, #0xac]
     62c: 2f00e41c     	movi	d28, #0000000000000000
     630: 2f00e41d     	movi	d29, #0000000000000000
     634: 2d0703e0     	stp	s0, s0, [sp, #0x38]
     638: 2f00e40e     	movi	d14, #0000000000000000
     63c: 2f00e40b     	movi	d11, #0000000000000000
     640: 2d060be5     	stp	s5, s2, [sp, #0x30]
     644: 2f00e417     	movi	d23, #0000000000000000
     648: 2f00e40f     	movi	d15, #0000000000000000
     64c: 2d1483e5     	stp	s5, s0, [sp, #0xa4]
     650: 2f00e41b     	movi	d27, #0000000000000000
     654: 2f00e41e     	movi	d30, #0000000000000000
     658: bd002fe5     	str	s5, [sp, #0x2c]
     65c: 2f00e41a     	movi	d26, #0000000000000000
     660: 2f00e403     	movi	d3, #0000000000000000
     664: 2d1397e5     	stp	s5, s5, [sp, #0x9c]
     668: 2f00e404     	movi	d4, #0000000000000000
     66c: 2f00e409     	movi	d9, #0000000000000000
     670: 2d1297e5     	stp	s5, s5, [sp, #0x94]
     674: 2f00e412     	movi	d18, #0000000000000000
     678: 2f00e413     	movi	d19, #0000000000000000
     67c: 2d1197e5     	stp	s5, s5, [sp, #0x8c]
     680: 2d1097e5     	stp	s5, s5, [sp, #0x84]
     684: 2d0f97e5     	stp	s5, s5, [sp, #0x7c]
     688: 2d0c97e5     	stp	s5, s5, [sp, #0x64]
     68c: 2d0b97e5     	stp	s5, s5, [sp, #0x5c]
     690: 2d0a97e5     	stp	s5, s5, [sp, #0x54]
     694: 2d0997e5     	stp	s5, s5, [sp, #0x4c]
     698: 2d0897e5     	stp	s5, s5, [sp, #0x44]
     69c: 6b0203ff     	cmp	wzr, w2
     6a0: 540022ea     	b.ge	0xafc <sgemm_tile_8x8_varK_full_cleanup+0xafc>
     6a4: bd00bbe4     	str	s4, [sp, #0xb8]
     6a8: 1e20424c     	fmov	s12, s18
     6ac: 1e204104     	fmov	s4, s8
     6b0: 528000e9     	mov	w9, #0x7                // =7
     6b4: 2d17ebe2     	stp	s2, s26, [sp, #0xbc]
     6b8: 2d1affee     	stp	s14, s31, [sp, #0xd4]
     6bc: 2a080d29     	orr	w9, w9, w8, lsl #3
     6c0: 2d03affd     	stp	s29, s11, [sp, #0x1c]
     6c4: 2d4cebeb     	ldp	s11, s26, [sp, #0x64]
     6c8: 2d19f3ef     	stp	s15, s28, [sp, #0xcc]
     6cc: 2d4bbbef     	ldp	s15, s14, [sp, #0x5c]
     6d0: bd00c7fb     	str	s27, [sp, #0xc4]
     6d4: 2d4aeff2     	ldp	s18, s27, [sp, #0x54]
     6d8: bd0043f9     	str	s25, [sp, #0x40]
     6dc: 2d49e7fc     	ldp	s28, s25, [sp, #0x4c]
     6e0: 2d48f7e8     	ldp	s8, s29, [sp, #0x44]
     6e4: 2d0183e3     	stp	s3, s0, [sp, #0xc]
     6e8: 2d0ec7e7     	stp	s7, s17, [sp, #0x74]
     6ec: 2d02dffe     	stp	s30, s23, [sp, #0x14]
     6f0: bd006fea     	str	s10, [sp, #0x6c]
     6f4: 51001d2b     	sub	w11, w9, #0x7
     6f8: 5100152d     	sub	w13, w9, #0x5
     6fc: 5100112e     	sub	w14, w9, #0x4
     700: 1e204091     	fmov	s17, s4
     704: bc6b5864     	ldr	s4, [x3, w11, uxtw #2]
     708: bc6d5882     	ldr	s2, [x4, w13, uxtw #2]
     70c: bc6e5883     	ldr	s3, [x4, w14, uxtw #2]
     710: 5100192c     	sub	w12, w9, #0x6
     714: 5100052a     	sub	w10, w9, #0x1
     718: 1f022489     	fmadd	s9, s4, s2, s9
     71c: bc6a588a     	ldr	s10, [x4, w10, uxtw #2]
     720: 51000d2f     	sub	w15, w9, #0x3
     724: 1f031485     	fmadd	s5, s4, s3, s5
     728: 51000930     	sub	w16, w9, #0x2
     72c: bc6b5887     	ldr	s7, [x4, w11, uxtw #2]
     730: bc6c5897     	ldr	s23, [x4, w12, uxtw #2]
     734: bc6f589e     	ldr	s30, [x4, w15, uxtw #2]
     738: bc70589f     	ldr	s31, [x4, w16, uxtw #2]
     73c: bc695880     	ldr	s0, [x4, w9, uxtw #2]
     740: 1f074c93     	fmadd	s19, s4, s7, s19
     744: 1f0a709c     	fmadd	s28, s4, s10, s28
     748: bd0073e9     	str	s9, [sp, #0x70]
     74c: bd407fe9     	ldr	s9, [sp, #0x7c]
     750: 1f17308c     	fmadd	s12, s4, s23, s12
     754: bd00b7e5     	str	s5, [sp, #0xb4]
     758: bc6c5865     	ldr	s5, [x3, w12, uxtw #2]
     75c: 1f1e2088     	fmadd	s8, s4, s30, s8
     760: 1f1f749d     	fmadd	s29, s4, s31, s29
     764: 1f006499     	fmadd	s25, s4, s0, s25
     768: bc6d5864     	ldr	s4, [x3, w13, uxtw #2]
     76c: 1f0a24a9     	fmadd	s9, s5, s10, s9
     770: 1f0748b2     	fmadd	s18, s5, s7, s18
     774: 11000508     	add	w8, w8, #0x1
     778: 1f176cbb     	fmadd	s27, s5, s23, s27
     77c: 1f023caf     	fmadd	s15, s5, s2, s15
     780: 6b02011f     	cmp	w8, w2
     784: 1f0338ae     	fmadd	s14, s5, s3, s14
     788: 1f1e2cab     	fmadd	s11, s5, s30, s11
     78c: 1f1f68ba     	fmadd	s26, s5, s31, s26
     790: bd007fe9     	str	s9, [sp, #0x7c]
     794: bd4083e9     	ldr	s9, [sp, #0x80]
     798: 1f0024a9     	fmadd	s9, s5, s0, s9
     79c: bd4087e5     	ldr	s5, [sp, #0x84]
     7a0: 1f071485     	fmadd	s5, s4, s7, s5
     7a4: 2d1017e9     	stp	s9, s5, [sp, #0x80]
     7a8: bd408be5     	ldr	s5, [sp, #0x88]
     7ac: 1f171485     	fmadd	s5, s4, s23, s5
     7b0: bd008be5     	str	s5, [sp, #0x88]
     7b4: bd408fe5     	ldr	s5, [sp, #0x8c]
     7b8: 1f021485     	fmadd	s5, s4, s2, s5
     7bc: bd008fe5     	str	s5, [sp, #0x8c]
     7c0: 2d5227e5     	ldp	s5, s9, [sp, #0x90]
     7c4: 1f1e2489     	fmadd	s9, s4, s30, s9
     7c8: 1f031485     	fmadd	s5, s4, s3, s5
     7cc: 2d1227e5     	stp	s5, s9, [sp, #0x90]
     7d0: bd409be9     	ldr	s9, [sp, #0x98]
     7d4: bc6e5865     	ldr	s5, [x3, w14, uxtw #2]
     7d8: 1f1f2489     	fmadd	s9, s4, s31, s9
     7dc: bd009be9     	str	s9, [sp, #0x98]
     7e0: bd409fe9     	ldr	s9, [sp, #0x9c]
     7e4: 1f0a2489     	fmadd	s9, s4, s10, s9
     7e8: bd009fe9     	str	s9, [sp, #0x9c]
     7ec: bd40a3e9     	ldr	s9, [sp, #0xa0]
     7f0: 1f002489     	fmadd	s9, s4, s0, s9
     7f4: bd402fe4     	ldr	s4, [sp, #0x2c]
     7f8: 1f0710a4     	fmadd	s4, s5, s7, s4
     7fc: bd002fe4     	str	s4, [sp, #0x2c]
     800: bd40a7e4     	ldr	s4, [sp, #0xa4]
     804: 1f1710a4     	fmadd	s4, s5, s23, s4
     808: 2d1413e9     	stp	s9, s4, [sp, #0xa0]
     80c: bd400fe9     	ldr	s9, [sp, #0xc]
     810: bd4033e4     	ldr	s4, [sp, #0x30]
     814: 1f1e24a9     	fmadd	s9, s5, s30, s9
     818: 1f0210a4     	fmadd	s4, s5, s2, s4
     81c: bd000fe9     	str	s9, [sp, #0xc]
     820: bd0033e4     	str	s4, [sp, #0x30]
     824: 2d5727e4     	ldp	s4, s9, [sp, #0xb8]
     828: 1f1f24a9     	fmadd	s9, s5, s31, s9
     82c: 1f0310a4     	fmadd	s4, s5, s3, s4
     830: 2d1727e4     	stp	s4, s9, [sp, #0xb8]
     834: bd4037e9     	ldr	s9, [sp, #0x34]
     838: bc6f5864     	ldr	s4, [x3, w15, uxtw #2]
     83c: 1f0a24a9     	fmadd	s9, s5, s10, s9
     840: bd0037e9     	str	s9, [sp, #0x34]
     844: bd40c3e9     	ldr	s9, [sp, #0xc0]
     848: 1f0024a9     	fmadd	s9, s5, s0, s9
     84c: bd4013e5     	ldr	s5, [sp, #0x10]
     850: 1f071485     	fmadd	s5, s4, s7, s5
     854: bd00c3e9     	str	s9, [sp, #0xc0]
     858: bd0013e5     	str	s5, [sp, #0x10]
     85c: bd40abe5     	ldr	s5, [sp, #0xa8]
     860: 1f171485     	fmadd	s5, s4, s23, s5
     864: bd00abe5     	str	s5, [sp, #0xa8]
     868: 2d4727e5     	ldp	s5, s9, [sp, #0x38]
     86c: 1f1e2489     	fmadd	s9, s4, s30, s9
     870: 1f021485     	fmadd	s5, s4, s2, s5
     874: 2d0727e5     	stp	s5, s9, [sp, #0x38]
     878: 2d55a7e5     	ldp	s5, s9, [sp, #0xac]
     87c: 1f1f2489     	fmadd	s9, s4, s31, s9
     880: 1f031485     	fmadd	s5, s4, s3, s5
     884: 2d15a7e5     	stp	s5, s9, [sp, #0xac]
     888: bd4027e9     	ldr	s9, [sp, #0x24]
     88c: bc705865     	ldr	s5, [x3, w16, uxtw #2]
     890: 1f0a2489     	fmadd	s9, s4, s10, s9
     894: bd0027e9     	str	s9, [sp, #0x24]
     898: bd40dfe9     	ldr	s9, [sp, #0xdc]
     89c: 1f002489     	fmadd	s9, s4, s0, s9
     8a0: bd00dfe9     	str	s9, [sp, #0xdc]
     8a4: 2d42a7e4     	ldp	s4, s9, [sp, #0x14]
     8a8: 1f0710a4     	fmadd	s4, s5, s7, s4
     8ac: 1f1e24a9     	fmadd	s9, s5, s30, s9
     8b0: 2d02a7e4     	stp	s4, s9, [sp, #0x14]
     8b4: 2d58a7e4     	ldp	s4, s9, [sp, #0xc4]
     8b8: 1f1710a4     	fmadd	s4, s5, s23, s4
     8bc: 1f1f24a9     	fmadd	s9, s5, s31, s9
     8c0: 2d18a7e4     	stp	s4, s9, [sp, #0xc4]
     8c4: bd402be4     	ldr	s4, [sp, #0x28]
     8c8: bd4023e9     	ldr	s9, [sp, #0x20]
     8cc: 1f0210a4     	fmadd	s4, s5, s2, s4
     8d0: 1f0a24a9     	fmadd	s9, s5, s10, s9
     8d4: bd002be4     	str	s4, [sp, #0x28]
     8d8: bd40cfe4     	ldr	s4, [sp, #0xcc]
     8dc: bd0023e9     	str	s9, [sp, #0x20]
     8e0: bd40d7e9     	ldr	s9, [sp, #0xd4]
     8e4: 1f0310a4     	fmadd	s4, s5, s3, s4
     8e8: 1f0024a9     	fmadd	s9, s5, s0, s9
     8ec: bd401fe5     	ldr	s5, [sp, #0x1c]
     8f0: bd00cfe4     	str	s4, [sp, #0xcc]
     8f4: bc6a5864     	ldr	s4, [x3, w10, uxtw #2]
     8f8: 1f071485     	fmadd	s5, s4, s7, s5
     8fc: bd001fe5     	str	s5, [sp, #0x1c]
     900: bd40d3e5     	ldr	s5, [sp, #0xd0]
     904: 1f171485     	fmadd	s5, s4, s23, s5
     908: 2d1a27e5     	stp	s5, s9, [sp, #0xd0]
     90c: bd4043e9     	ldr	s9, [sp, #0x40]
     910: bd406fe5     	ldr	s5, [sp, #0x6c]
     914: 1f1e2489     	fmadd	s9, s4, s30, s9
     918: 1f021485     	fmadd	s5, s4, s2, s5
     91c: bd0043e9     	str	s9, [sp, #0x40]
     920: bd4077e9     	ldr	s9, [sp, #0x74]
     924: bd006fe5     	str	s5, [sp, #0x6c]
     928: bd40dbe5     	ldr	s5, [sp, #0xd8]
     92c: 1f1f2489     	fmadd	s9, s4, s31, s9
     930: 1f031485     	fmadd	s5, s4, s3, s5
     934: bd0077e9     	str	s9, [sp, #0x74]
     938: bd407be9     	ldr	s9, [sp, #0x78]
     93c: bd00dbe5     	str	s5, [sp, #0xd8]
     940: bc695865     	ldr	s5, [x3, w9, uxtw #2]
     944: 11002129     	add	w9, w9, #0x8
     948: 1f0a2489     	fmadd	s9, s4, s10, s9
     94c: 1f004484     	fmadd	s4, s4, s0, s17
     950: 1f0740b0     	fmadd	s16, s5, s7, s16
     954: 1f1704a1     	fmadd	s1, s5, s23, s1
     958: 1f0234ad     	fmadd	s13, s5, s2, s13
     95c: 1f0360b8     	fmadd	s24, s5, s3, s24
     960: 1f1e58b6     	fmadd	s22, s5, s30, s22
     964: 1f1f54b5     	fmadd	s21, s5, s31, s21
     968: 1f0a50b4     	fmadd	s20, s5, s10, s20
     96c: 1f0018a6     	fmadd	s6, s5, s0, s6
     970: bd007be9     	str	s9, [sp, #0x78]
     974: bd40b7e5     	ldr	s5, [sp, #0xb4]
     978: bd4073e9     	ldr	s9, [sp, #0x70]
     97c: 54ffebcb     	b.lt	0x6f4 <sgemm_tile_8x8_varK_full_cleanup+0x6f4>
     980: 2d4f83e2     	ldp	s2, s0, [sp, #0x7c]
     984: 2d1c33f3     	stp	s19, s12, [sp, #0xe0]
     988: 2d1d17e9     	stp	s9, s5, [sp, #0xe8]
     98c: 2d1e77e8     	stp	s8, s29, [sp, #0xf0]
     990: bd011be2     	str	s2, [sp, #0x118]
     994: bd011fe0     	str	s0, [sp, #0x11c]
     998: 2d5083e2     	ldp	s2, s0, [sp, #0x84]
     99c: 2d1f67fc     	stp	s28, s25, [sp, #0xf8]
     9a0: bd0103f2     	str	s18, [sp, #0x100]
     9a4: bd0123e2     	str	s2, [sp, #0x120]
     9a8: bd0127e0     	str	s0, [sp, #0x124]
     9ac: 2d5183e2     	ldp	s2, s0, [sp, #0x8c]
     9b0: bd0107fb     	str	s27, [sp, #0x104]
     9b4: bd010bef     	str	s15, [sp, #0x108]
     9b8: bd012be2     	str	s2, [sp, #0x128]
     9bc: bd012fe0     	str	s0, [sp, #0x12c]
     9c0: 2d5283e2     	ldp	s2, s0, [sp, #0x94]
     9c4: bd010fee     	str	s14, [sp, #0x10c]
     9c8: bd0113eb     	str	s11, [sp, #0x110]
     9cc: bd0133e2     	str	s2, [sp, #0x130]
     9d0: bd0137e0     	str	s0, [sp, #0x134]
     9d4: 2d5383e2     	ldp	s2, s0, [sp, #0x9c]
     9d8: bd0117fa     	str	s26, [sp, #0x114]
     9dc: bd01bfe4     	str	s4, [sp, #0x1bc]
     9e0: bd013fe0     	str	s0, [sp, #0x13c]
     9e4: bd402fe0     	ldr	s0, [sp, #0x2c]
     9e8: bd013be2     	str	s2, [sp, #0x138]
     9ec: bd0143e0     	str	s0, [sp, #0x140]
     9f0: bd40a7e0     	ldr	s0, [sp, #0xa4]
     9f4: bd01c3f0     	str	s16, [sp, #0x1c0]
     9f8: bd0147e0     	str	s0, [sp, #0x144]
     9fc: bd4033e0     	ldr	s0, [sp, #0x30]
     a00: bd01c7e1     	str	s1, [sp, #0x1c4]
     a04: bd014be0     	str	s0, [sp, #0x148]
     a08: bd40bbe0     	ldr	s0, [sp, #0xb8]
     a0c: bd01cbed     	str	s13, [sp, #0x1c8]
     a10: bd014fe0     	str	s0, [sp, #0x14c]
     a14: bd400fe0     	ldr	s0, [sp, #0xc]
     a18: bd01cff8     	str	s24, [sp, #0x1cc]
     a1c: bd0153e0     	str	s0, [sp, #0x150]
     a20: bd40bfe0     	ldr	s0, [sp, #0xbc]
     a24: bd01d3f6     	str	s22, [sp, #0x1d0]
     a28: bd0157e0     	str	s0, [sp, #0x154]
     a2c: bd4037e0     	ldr	s0, [sp, #0x34]
     a30: bd01d7f5     	str	s21, [sp, #0x1d4]
     a34: bd015be0     	str	s0, [sp, #0x158]
     a38: bd40c3e0     	ldr	s0, [sp, #0xc0]
     a3c: bd01dbf4     	str	s20, [sp, #0x1d8]
     a40: bd015fe0     	str	s0, [sp, #0x15c]
     a44: bd4013e0     	ldr	s0, [sp, #0x10]
     a48: bd01dfe6     	str	s6, [sp, #0x1dc]
     a4c: bd0163e0     	str	s0, [sp, #0x160]
     a50: bd40abe0     	ldr	s0, [sp, #0xa8]
     a54: bd0167e0     	str	s0, [sp, #0x164]
     a58: bd403be0     	ldr	s0, [sp, #0x38]
     a5c: bd016be0     	str	s0, [sp, #0x168]
     a60: bd40afe0     	ldr	s0, [sp, #0xac]
     a64: bd016fe0     	str	s0, [sp, #0x16c]
     a68: bd403fe0     	ldr	s0, [sp, #0x3c]
     a6c: bd0173e0     	str	s0, [sp, #0x170]
     a70: bd40b3e0     	ldr	s0, [sp, #0xb0]
     a74: bd0177e0     	str	s0, [sp, #0x174]
     a78: bd4027e0     	ldr	s0, [sp, #0x24]
     a7c: bd017be0     	str	s0, [sp, #0x178]
     a80: bd40dfe0     	ldr	s0, [sp, #0xdc]
     a84: bd017fe0     	str	s0, [sp, #0x17c]
     a88: bd4017e0     	ldr	s0, [sp, #0x14]
     a8c: bd0183e0     	str	s0, [sp, #0x180]
     a90: bd40c7e0     	ldr	s0, [sp, #0xc4]
     a94: bd0187e0     	str	s0, [sp, #0x184]
     a98: bd402be0     	ldr	s0, [sp, #0x28]
     a9c: bd018be0     	str	s0, [sp, #0x188]
     aa0: bd40cfe0     	ldr	s0, [sp, #0xcc]
     aa4: bd018fe0     	str	s0, [sp, #0x18c]
     aa8: bd401be0     	ldr	s0, [sp, #0x18]
     aac: bd0193e0     	str	s0, [sp, #0x190]
     ab0: bd40cbe0     	ldr	s0, [sp, #0xc8]
     ab4: bd0197e0     	str	s0, [sp, #0x194]
     ab8: bd4023e0     	ldr	s0, [sp, #0x20]
     abc: bd019be0     	str	s0, [sp, #0x198]
     ac0: bd40d7e0     	ldr	s0, [sp, #0xd4]
     ac4: bd019fe0     	str	s0, [sp, #0x19c]
     ac8: bd401fe0     	ldr	s0, [sp, #0x1c]
     acc: bd01a3e0     	str	s0, [sp, #0x1a0]
     ad0: bd40d3e0     	ldr	s0, [sp, #0xd0]
     ad4: bd01a7e0     	str	s0, [sp, #0x1a4]
     ad8: bd406fe0     	ldr	s0, [sp, #0x6c]
     adc: bd01abe0     	str	s0, [sp, #0x1a8]
     ae0: bd40dbe0     	ldr	s0, [sp, #0xd8]
     ae4: bd01afe0     	str	s0, [sp, #0x1ac]
     ae8: bd4043e0     	ldr	s0, [sp, #0x40]
     aec: bd01b3e0     	str	s0, [sp, #0x1b0]
     af0: 2d4e83e2     	ldp	s2, s0, [sp, #0x74]
     af4: bd01b7e2     	str	s2, [sp, #0x1b4]
     af8: bd01bbe0     	str	s0, [sp, #0x1b8]
     afc: 7100041f     	cmp	w0, #0x1
     b00: 540001eb     	b.lt	0xb3c <sgemm_tile_8x8_varK_full_cleanup+0xb3c>
     b04: 7100043f     	cmp	w1, #0x1
     b08: 540001ab     	b.lt	0xb3c <sgemm_tile_8x8_varK_full_cleanup+0xb3c>
     b0c: 937e7cd6     	sbfiz	x22, x6, #2, #32
     b10: d37e7c34     	ubfiz	x20, x1, #2, #32
     b14: 2a0003f7     	mov	w23, w0
     b18: 910383f5     	add	x21, sp, #0xe0
     b1c: aa1303e0     	mov	x0, x19
     b20: aa1503e1     	mov	x1, x21
     b24: aa1403e2     	mov	x2, x20
     b28: 94000000     	bl	0xb28 <sgemm_tile_8x8_varK_full_cleanup+0xb28>
     b2c: f10006f7     	subs	x23, x23, #0x1
     b30: 910082b5     	add	x21, x21, #0x20
     b34: 8b160273     	add	x19, x19, x22
     b38: 54ffff21     	b.ne	0xb1c <sgemm_tile_8x8_varK_full_cleanup+0xb1c>
     b3c: 910783ff     	add	sp, sp, #0x1e0
     b40: a9474ff4     	ldp	x20, x19, [sp, #0x70]
     b44: a94657f6     	ldp	x22, x21, [sp, #0x60]
     b48: a9455ffc     	ldp	x28, x23, [sp, #0x50]
     b4c: a9447bfd     	ldp	x29, x30, [sp, #0x40]
     b50: 6d4323e9     	ldp	d9, d8, [sp, #0x30]
     b54: 6d422beb     	ldp	d11, d10, [sp, #0x20]
     b58: 6d4133ed     	ldp	d13, d12, [sp, #0x10]
     b5c: 6cc83bef     	ldp	d15, d14, [sp], #0x80
     b60: d65f03c0     	ret
