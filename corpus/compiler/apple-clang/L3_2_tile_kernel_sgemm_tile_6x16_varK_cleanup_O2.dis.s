
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_6x16_varK_cleanup>:
       0: d10743ff     	sub	sp, sp, #0x1d0
       4: 6d183bef     	stp	d15, d14, [sp, #0x180]
       8: 6d1933ed     	stp	d13, d12, [sp, #0x190]
       c: 6d1a2beb     	stp	d11, d10, [sp, #0x1a0]
      10: 6d1b23e9     	stp	d9, d8, [sp, #0x1b0]
      14: f900e3fd     	str	x29, [sp, #0x1c0]
      18: 7100101f     	cmp	w0, #0x4
      1c: 5400346b     	b.lt	0x6a8 <sgemm_tile_6x16_varK_cleanup+0x6a8>
      20: 2f00e400     	movi	d0, #0000000000000000
      24: 2f00e416     	movi	d22, #0000000000000000
      28: aa1f03e9     	mov	x9, xzr
      2c: 2f00e410     	movi	d16, #0000000000000000
      30: 2f00e407     	movi	d7, #0000000000000000
      34: 2a0003ea     	mov	w10, w0
      38: 2f00e406     	movi	d6, #0000000000000000
      3c: 2f00e411     	movi	d17, #0000000000000000
      40: 121e7008     	and	w8, w0, #0x7ffffffc
      44: 2f00e412     	movi	d18, #0000000000000000
      48: 2f00e413     	movi	d19, #0000000000000000
      4c: 9100302b     	add	x11, x1, #0xc
      50: 2f00e414     	movi	d20, #0000000000000000
      54: 2f00e41e     	movi	d30, #0000000000000000
      58: 9100804c     	add	x12, x2, #0x20
      5c: 2f00e40f     	movi	d15, #0000000000000000
      60: 2f00e408     	movi	d8, #0000000000000000
      64: bd0157e0     	str	s0, [sp, #0x154]
      68: 2f00e409     	movi	d9, #0000000000000000
      6c: 2f00e40a     	movi	d10, #0000000000000000
      70: bd0143e0     	str	s0, [sp, #0x140]
      74: 2f00e40b     	movi	d11, #0000000000000000
      78: 2f00e40c     	movi	d12, #0000000000000000
      7c: bd0147e0     	str	s0, [sp, #0x144]
      80: 2f00e40d     	movi	d13, #0000000000000000
      84: 2f00e40e     	movi	d14, #0000000000000000
      88: bd014be0     	str	s0, [sp, #0x148]
      8c: 2f00e401     	movi	d1, #0000000000000000
      90: 2f00e418     	movi	d24, #0000000000000000
      94: bd014fe0     	str	s0, [sp, #0x14c]
      98: 2f00e415     	movi	d21, #0000000000000000
      9c: 2f00e417     	movi	d23, #0000000000000000
      a0: 2d0b03e0     	stp	s0, s0, [sp, #0x58]
      a4: 2f00e419     	movi	d25, #0000000000000000
      a8: 2f00e41b     	movi	d27, #0000000000000000
      ac: bd0153e0     	str	s0, [sp, #0x150]
      b0: 2f00e41c     	movi	d28, #0000000000000000
      b4: 2f00e41d     	movi	d29, #0000000000000000
      b8: bd015be0     	str	s0, [sp, #0x158]
      bc: 2f00e41a     	movi	d26, #0000000000000000
      c0: 2f00e402     	movi	d2, #0000000000000000
      c4: 2d0c83e0     	stp	s0, s0, [sp, #0x64]
      c8: 2f00e403     	movi	d3, #0000000000000000
      cc: 2f00e404     	movi	d4, #0000000000000000
      d0: 2d0d83e0     	stp	s0, s0, [sp, #0x6c]
      d4: 2f00e405     	movi	d5, #0000000000000000
      d8: 2f00e41f     	movi	d31, #0000000000000000
      dc: 2d0e83e0     	stp	s0, s0, [sp, #0x74]
      e0: 2d0f83e0     	stp	s0, s0, [sp, #0x7c]
      e4: 2d1083e0     	stp	s0, s0, [sp, #0x84]
      e8: 2d1183e0     	stp	s0, s0, [sp, #0x8c]
      ec: 2d1283e0     	stp	s0, s0, [sp, #0x94]
      f0: 2d1383e0     	stp	s0, s0, [sp, #0x9c]
      f4: 2d1483e0     	stp	s0, s0, [sp, #0xa4]
      f8: 2d1583e0     	stp	s0, s0, [sp, #0xac]
      fc: 2d1683e0     	stp	s0, s0, [sp, #0xb4]
     100: 2d1783e0     	stp	s0, s0, [sp, #0xbc]
     104: 2d1883e0     	stp	s0, s0, [sp, #0xc4]
     108: 2d1983e0     	stp	s0, s0, [sp, #0xcc]
     10c: 2d1a83e0     	stp	s0, s0, [sp, #0xd4]
     110: bd00dfe0     	str	s0, [sp, #0xdc]
     114: 2d1d0fe3     	stp	s3, s3, [sp, #0xe8]
     118: bd0127e4     	str	s4, [sp, #0x124]
     11c: bd013fe5     	str	s5, [sp, #0x13c]
     120: bd0137e5     	str	s5, [sp, #0x134]
     124: 2d1c0fe3     	stp	s3, s3, [sp, #0xe0]
     128: bd012fe5     	str	s5, [sp, #0x12c]
     12c: bd013bff     	str	s31, [sp, #0x138]
     130: bd0133ff     	str	s31, [sp, #0x130]
     134: bd0063e3     	str	s3, [sp, #0x60]
     138: bd012bff     	str	s31, [sp, #0x128]
     13c: bd0123ff     	str	s31, [sp, #0x120]
     140: bd011fff     	str	s31, [sp, #0x11c]
     144: bd011bff     	str	s31, [sp, #0x118]
     148: bd0117ff     	str	s31, [sp, #0x114]
     14c: bd0113ff     	str	s31, [sp, #0x110]
     150: bd010fff     	str	s31, [sp, #0x10c]
     154: bd010bff     	str	s31, [sp, #0x108]
     158: bd0107ff     	str	s31, [sp, #0x104]
     15c: 2d1fffff     	stp	s31, s31, [sp, #0xfc]
     160: 2d1effff     	stp	s31, s31, [sp, #0xf4]
     164: bd00f3ff     	str	s31, [sp, #0xf0]
     168: bd0173e2     	str	s2, [sp, #0x170]
     16c: 1e2042ff     	fmov	s31, s23
     170: 1e2040e2     	fmov	s2, s7
     174: bd0163fd     	str	s29, [sp, #0x160]
     178: 1e20401d     	fmov	s29, s0
     17c: 1e204060     	fmov	s0, s3
     180: bd01cbfa     	str	s26, [sp, #0x1c8]
     184: 1e20421a     	fmov	s26, s16
     188: bd415bf7     	ldr	s23, [sp, #0x158]
     18c: bd0177e6     	str	s6, [sp, #0x174]
     190: bd414ff0     	ldr	s16, [sp, #0x14c]
     194: bd414be6     	ldr	s6, [sp, #0x148]
     198: bd017be4     	str	s4, [sp, #0x178]
     19c: bd4157e4     	ldr	s4, [sp, #0x154]
     1a0: bd4143e7     	ldr	s7, [sp, #0x140]
     1a4: bd017fe5     	str	s5, [sp, #0x17c]
     1a8: bd4147e5     	ldr	s5, [sp, #0x144]
     1ac: aa0c03ed     	mov	x13, x12
     1b0: bd015ff5     	str	s21, [sp, #0x15c]
     1b4: bd4153f5     	ldr	s21, [sp, #0x150]
     1b8: aa0b03ee     	mov	x14, x11
     1bc: 5280008f     	mov	w15, #0x4               // =4
     1c0: bd0167fc     	str	s28, [sp, #0x164]
     1c4: bd016bfb     	str	s27, [sp, #0x168]
     1c8: bd016ff9     	str	s25, [sp, #0x16c]
     1cc: 2d083ff1     	stp	s17, s15, [sp, #0x40]
     1d0: 2d7c3dbc     	ldp	s28, s15, [x13, #-0x20]
     1d4: 2d0963e1     	stp	s1, s24, [sp, #0x48]
     1d8: f10005ef     	subs	x15, x15, #0x1
     1dc: bd405be1     	ldr	s1, [sp, #0x58]
     1e0: 2d7ee5d8     	ldp	s24, s25, [x14, #-0xc]
     1e4: 2d074bf3     	stp	s19, s18, [sp, #0x38]
     1e8: bd01cff4     	str	s20, [sp, #0x1cc]
     1ec: 2d7d0dbb     	ldp	s27, s3, [x13, #-0x18]
     1f0: 2d414db2     	ldp	s18, s19, [x13, #0x8]
     1f4: 1f1c1304     	fmadd	s4, s24, s28, s4
     1f8: 1f0f1f07     	fmadd	s7, s24, s15, s7
     1fc: 1f1b1705     	fmadd	s5, s24, s27, s5
     200: 1f031b06     	fmadd	s6, s24, s3, s6
     204: bd0157e4     	str	s4, [sp, #0x154]
     208: bd0147e5     	str	s5, [sp, #0x144]
     20c: 2d7e15a4     	ldp	s4, s5, [x13, #-0x10]
     210: bd0143e7     	str	s7, [sp, #0x140]
     214: bd014be6     	str	s6, [sp, #0x148]
     218: 2d7f1da6     	ldp	s6, s7, [x13, #-0x8]
     21c: 1f050701     	fmadd	s1, s24, s5, s1
     220: 1f044310     	fmadd	s16, s24, s4, s16
     224: 1f065715     	fmadd	s21, s24, s6, s21
     228: bd005be1     	str	s1, [sp, #0x58]
     22c: bd405fe1     	ldr	s1, [sp, #0x5c]
     230: bd014ff0     	str	s16, [sp, #0x14c]
     234: 2d4045b0     	ldp	s16, s17, [x13]
     238: 1f070701     	fmadd	s1, s24, s7, s1
     23c: bd0153f5     	str	s21, [sp, #0x150]
     240: 2d4255b4     	ldp	s20, s21, [x13, #0x10]
     244: 1f105f17     	fmadd	s23, s24, s16, s23
     248: 1f115b16     	fmadd	s22, s24, s17, s22
     24c: bd005fe1     	str	s1, [sp, #0x5c]
     250: bd4067e1     	ldr	s1, [sp, #0x64]
     254: 1f120701     	fmadd	s1, s24, s18, s1
     258: bd015bf7     	str	s23, [sp, #0x158]
     25c: bd0053f6     	str	s22, [sp, #0x50]
     260: 2d435db6     	ldp	s22, s23, [x13, #0x18]
     264: 910101ad     	add	x13, x13, #0x40
     268: bd0067e1     	str	s1, [sp, #0x64]
     26c: bd406be1     	ldr	s1, [sp, #0x68]
     270: 1f130701     	fmadd	s1, s24, s19, s1
     274: bd006be1     	str	s1, [sp, #0x68]
     278: bd406fe1     	ldr	s1, [sp, #0x6c]
     27c: 1f140701     	fmadd	s1, s24, s20, s1
     280: bd006fe1     	str	s1, [sp, #0x6c]
     284: bd4073e1     	ldr	s1, [sp, #0x70]
     288: 1f150701     	fmadd	s1, s24, s21, s1
     28c: bd0073e1     	str	s1, [sp, #0x70]
     290: bd4077e1     	ldr	s1, [sp, #0x74]
     294: 1f160701     	fmadd	s1, s24, s22, s1
     298: bd0077e1     	str	s1, [sp, #0x74]
     29c: bd407be1     	ldr	s1, [sp, #0x78]
     2a0: 1f170701     	fmadd	s1, s24, s23, s1
     2a4: bd007be1     	str	s1, [sp, #0x78]
     2a8: bd407fe1     	ldr	s1, [sp, #0x7c]
     2ac: 1f1c0721     	fmadd	s1, s25, s28, s1
     2b0: bd007fe1     	str	s1, [sp, #0x7c]
     2b4: bd4083e1     	ldr	s1, [sp, #0x80]
     2b8: 1f0f0721     	fmadd	s1, s25, s15, s1
     2bc: bd0083e1     	str	s1, [sp, #0x80]
     2c0: bd4087e1     	ldr	s1, [sp, #0x84]
     2c4: 1f1b0721     	fmadd	s1, s25, s27, s1
     2c8: bd0087e1     	str	s1, [sp, #0x84]
     2cc: bd408be1     	ldr	s1, [sp, #0x88]
     2d0: 1f030721     	fmadd	s1, s25, s3, s1
     2d4: bd008be1     	str	s1, [sp, #0x88]
     2d8: bd408fe1     	ldr	s1, [sp, #0x8c]
     2dc: 1f040721     	fmadd	s1, s25, s4, s1
     2e0: bd008fe1     	str	s1, [sp, #0x8c]
     2e4: bd4093e1     	ldr	s1, [sp, #0x90]
     2e8: 1f050721     	fmadd	s1, s25, s5, s1
     2ec: bd0093e1     	str	s1, [sp, #0x90]
     2f0: bd4097e1     	ldr	s1, [sp, #0x94]
     2f4: 1f060721     	fmadd	s1, s25, s6, s1
     2f8: bd0097e1     	str	s1, [sp, #0x94]
     2fc: bd409be1     	ldr	s1, [sp, #0x98]
     300: 1f070721     	fmadd	s1, s25, s7, s1
     304: bd009be1     	str	s1, [sp, #0x98]
     308: bd409fe1     	ldr	s1, [sp, #0x9c]
     30c: 1f100721     	fmadd	s1, s25, s16, s1
     310: bd009fe1     	str	s1, [sp, #0x9c]
     314: bd40a3e1     	ldr	s1, [sp, #0xa0]
     318: 1f110721     	fmadd	s1, s25, s17, s1
     31c: bd00a3e1     	str	s1, [sp, #0xa0]
     320: bd40a7e1     	ldr	s1, [sp, #0xa4]
     324: 1f120721     	fmadd	s1, s25, s18, s1
     328: bd00a7e1     	str	s1, [sp, #0xa4]
     32c: bd40abe1     	ldr	s1, [sp, #0xa8]
     330: 1f130721     	fmadd	s1, s25, s19, s1
     334: bd00abe1     	str	s1, [sp, #0xa8]
     338: bd40afe1     	ldr	s1, [sp, #0xac]
     33c: 1f140721     	fmadd	s1, s25, s20, s1
     340: bd00afe1     	str	s1, [sp, #0xac]
     344: bd40b3e1     	ldr	s1, [sp, #0xb0]
     348: 1f150721     	fmadd	s1, s25, s21, s1
     34c: bd00b3e1     	str	s1, [sp, #0xb0]
     350: bd40b7e1     	ldr	s1, [sp, #0xb4]
     354: 1f160721     	fmadd	s1, s25, s22, s1
     358: bd00b7e1     	str	s1, [sp, #0xb4]
     35c: bd40bbe1     	ldr	s1, [sp, #0xb8]
     360: 1f170721     	fmadd	s1, s25, s23, s1
     364: 2d7fe5d8     	ldp	s24, s25, [x14, #-0x4]
     368: 1f116b1a     	fmadd	s26, s24, s17, s26
     36c: 1f120b02     	fmadd	s2, s24, s18, s2
     370: bd00bbe1     	str	s1, [sp, #0xb8]
     374: bd40bfe1     	ldr	s1, [sp, #0xbc]
     378: 1f150300     	fmadd	s0, s24, s21, s0
     37c: 1f1c0701     	fmadd	s1, s24, s28, s1
     380: bd00bfe1     	str	s1, [sp, #0xbc]
     384: bd40c3e1     	ldr	s1, [sp, #0xc0]
     388: 1f0f0701     	fmadd	s1, s24, s15, s1
     38c: bd00c3e1     	str	s1, [sp, #0xc0]
     390: bd40c7e1     	ldr	s1, [sp, #0xc4]
     394: 1f1b0701     	fmadd	s1, s24, s27, s1
     398: bd00c7e1     	str	s1, [sp, #0xc4]
     39c: bd40cbe1     	ldr	s1, [sp, #0xc8]
     3a0: 1f030701     	fmadd	s1, s24, s3, s1
     3a4: bd00cbe1     	str	s1, [sp, #0xc8]
     3a8: bd40cfe1     	ldr	s1, [sp, #0xcc]
     3ac: 1f040701     	fmadd	s1, s24, s4, s1
     3b0: bd00cfe1     	str	s1, [sp, #0xcc]
     3b4: bd40d3e1     	ldr	s1, [sp, #0xd0]
     3b8: 1f050701     	fmadd	s1, s24, s5, s1
     3bc: bd00d3e1     	str	s1, [sp, #0xd0]
     3c0: bd40d7e1     	ldr	s1, [sp, #0xd4]
     3c4: 1f060701     	fmadd	s1, s24, s6, s1
     3c8: bd00d7e1     	str	s1, [sp, #0xd4]
     3cc: bd40dbe1     	ldr	s1, [sp, #0xd8]
     3d0: 1f070701     	fmadd	s1, s24, s7, s1
     3d4: bd00dbe1     	str	s1, [sp, #0xd8]
     3d8: bd40dfe1     	ldr	s1, [sp, #0xdc]
     3dc: 1f100701     	fmadd	s1, s24, s16, s1
     3e0: bd00dfe1     	str	s1, [sp, #0xdc]
     3e4: bd4177e1     	ldr	s1, [sp, #0x174]
     3e8: 1f130701     	fmadd	s1, s24, s19, s1
     3ec: bd0177e1     	str	s1, [sp, #0x174]
     3f0: bd40f3e1     	ldr	s1, [sp, #0xf0]
     3f4: 1f140701     	fmadd	s1, s24, s20, s1
     3f8: bd00f3e1     	str	s1, [sp, #0xf0]
     3fc: bd40f7e1     	ldr	s1, [sp, #0xf4]
     400: 1f160701     	fmadd	s1, s24, s22, s1
     404: bd00f7e1     	str	s1, [sp, #0xf4]
     408: bd40fbe1     	ldr	s1, [sp, #0xf8]
     40c: 1f170701     	fmadd	s1, s24, s23, s1
     410: bd00fbe1     	str	s1, [sp, #0xf8]
     414: bd40ffe1     	ldr	s1, [sp, #0xfc]
     418: 1f1c0721     	fmadd	s1, s25, s28, s1
     41c: bd00ffe1     	str	s1, [sp, #0xfc]
     420: bd4103e1     	ldr	s1, [sp, #0x100]
     424: 1f0f0721     	fmadd	s1, s25, s15, s1
     428: bd0103e1     	str	s1, [sp, #0x100]
     42c: bd4107e1     	ldr	s1, [sp, #0x104]
     430: 1f1b0721     	fmadd	s1, s25, s27, s1
     434: bd0107e1     	str	s1, [sp, #0x104]
     438: bd410be1     	ldr	s1, [sp, #0x108]
     43c: 1f030721     	fmadd	s1, s25, s3, s1
     440: bd010be1     	str	s1, [sp, #0x108]
     444: bd410fe1     	ldr	s1, [sp, #0x10c]
     448: 1f040721     	fmadd	s1, s25, s4, s1
     44c: bd010fe1     	str	s1, [sp, #0x10c]
     450: bd4113e1     	ldr	s1, [sp, #0x110]
     454: 1f050721     	fmadd	s1, s25, s5, s1
     458: bd0113e1     	str	s1, [sp, #0x110]
     45c: bd4117e1     	ldr	s1, [sp, #0x114]
     460: 1f060721     	fmadd	s1, s25, s6, s1
     464: bd0117e1     	str	s1, [sp, #0x114]
     468: bd411be1     	ldr	s1, [sp, #0x118]
     46c: 1f070721     	fmadd	s1, s25, s7, s1
     470: bd011be1     	str	s1, [sp, #0x118]
     474: bd411fe1     	ldr	s1, [sp, #0x11c]
     478: 1f100721     	fmadd	s1, s25, s16, s1
     47c: bd011fe1     	str	s1, [sp, #0x11c]
     480: bd4123e1     	ldr	s1, [sp, #0x120]
     484: 1f110721     	fmadd	s1, s25, s17, s1
     488: bd0123e1     	str	s1, [sp, #0x120]
     48c: bd417be1     	ldr	s1, [sp, #0x178]
     490: 1f120721     	fmadd	s1, s25, s18, s1
     494: bd017be1     	str	s1, [sp, #0x178]
     498: bd412be1     	ldr	s1, [sp, #0x128]
     49c: 1f130721     	fmadd	s1, s25, s19, s1
     4a0: bd012be1     	str	s1, [sp, #0x128]
     4a4: bd4063e1     	ldr	s1, [sp, #0x60]
     4a8: 1f140721     	fmadd	s1, s25, s20, s1
     4ac: bd0063e1     	str	s1, [sp, #0x60]
     4b0: bd4133e1     	ldr	s1, [sp, #0x130]
     4b4: 1f150721     	fmadd	s1, s25, s21, s1
     4b8: bd0133e1     	str	s1, [sp, #0x130]
     4bc: bd40e7e1     	ldr	s1, [sp, #0xe4]
     4c0: 1f160721     	fmadd	s1, s25, s22, s1
     4c4: bd00e7e1     	str	s1, [sp, #0xe4]
     4c8: bd413be1     	ldr	s1, [sp, #0x138]
     4cc: 1f170721     	fmadd	s1, s25, s23, s1
     4d0: 2d40e5d8     	ldp	s24, s25, [x14, #0x4]
     4d4: 910061ce     	add	x14, x14, #0x18
     4d8: 1f12771d     	fmadd	s29, s24, s18, s29
     4dc: 1f177f1f     	fmadd	s31, s24, s23, s31
     4e0: bd013be1     	str	s1, [sp, #0x138]
     4e4: bd417fe1     	ldr	s1, [sp, #0x17c]
     4e8: 1f112328     	fmadd	s8, s25, s17, s8
     4ec: 1f033b2e     	fmadd	s14, s25, s3, s14
     4f0: 1f137b3e     	fmadd	s30, s25, s19, s30
     4f4: 1f1c0701     	fmadd	s1, s24, s28, s1
     4f8: 1f04372d     	fmadd	s13, s25, s4, s13
     4fc: bd0057fd     	str	s29, [sp, #0x54]
     500: 1e20405d     	fmov	s29, s2
     504: 1e204002     	fmov	s2, s0
     508: bd4163e0     	ldr	s0, [sp, #0x160]
     50c: 1f05332c     	fmadd	s12, s25, s5, s12
     510: 1f062f2b     	fmadd	s11, s25, s6, s11
     514: 1f072b2a     	fmadd	s10, s25, s7, s10
     518: 1f102729     	fmadd	s9, s25, s16, s9
     51c: bd017fe1     	str	s1, [sp, #0x17c]
     520: bd412fe1     	ldr	s1, [sp, #0x12c]
     524: 1f130300     	fmadd	s0, s24, s19, s0
     528: 1f0f0701     	fmadd	s1, s24, s15, s1
     52c: bd0163e0     	str	s0, [sp, #0x160]
     530: bd4167e0     	ldr	s0, [sp, #0x164]
     534: bd012fe1     	str	s1, [sp, #0x12c]
     538: bd40e3e1     	ldr	s1, [sp, #0xe0]
     53c: 1f140300     	fmadd	s0, s24, s20, s0
     540: 1f1b0701     	fmadd	s1, s24, s27, s1
     544: bd0167e0     	str	s0, [sp, #0x164]
     548: bd416be0     	ldr	s0, [sp, #0x168]
     54c: bd00e3e1     	str	s1, [sp, #0xe0]
     550: bd4137e1     	ldr	s1, [sp, #0x134]
     554: 1f150300     	fmadd	s0, s24, s21, s0
     558: 1f030701     	fmadd	s1, s24, s3, s1
     55c: bd41cfe3     	ldr	s3, [sp, #0x1cc]
     560: bd016be0     	str	s0, [sp, #0x168]
     564: 1e204340     	fmov	s0, s26
     568: 1e2043fa     	fmov	s26, s31
     56c: 1f140f23     	fmadd	s3, s25, s20, s3
     570: bd0137e1     	str	s1, [sp, #0x134]
     574: bd40ebe1     	ldr	s1, [sp, #0xe8]
     578: 1f040701     	fmadd	s1, s24, s4, s1
     57c: bd4157e4     	ldr	s4, [sp, #0x154]
     580: bd01cfe3     	str	s3, [sp, #0x1cc]
     584: bd41cff4     	ldr	s20, [sp, #0x1cc]
     588: bd00ebe1     	str	s1, [sp, #0xe8]
     58c: bd413fe1     	ldr	s1, [sp, #0x13c]
     590: 1f050701     	fmadd	s1, s24, s5, s1
     594: bd4147e5     	ldr	s5, [sp, #0x144]
     598: bd013fe1     	str	s1, [sp, #0x13c]
     59c: bd4127e1     	ldr	s1, [sp, #0x124]
     5a0: 1f060701     	fmadd	s1, s24, s6, s1
     5a4: bd414be6     	ldr	s6, [sp, #0x148]
     5a8: bd0127e1     	str	s1, [sp, #0x124]
     5ac: bd40efe1     	ldr	s1, [sp, #0xec]
     5b0: 1f070701     	fmadd	s1, s24, s7, s1
     5b4: bd4143e7     	ldr	s7, [sp, #0x140]
     5b8: bd00efe1     	str	s1, [sp, #0xec]
     5bc: bd4173e1     	ldr	s1, [sp, #0x170]
     5c0: 1f100701     	fmadd	s1, s24, s16, s1
     5c4: bd414ff0     	ldr	s16, [sp, #0x14c]
     5c8: bd0173e1     	str	s1, [sp, #0x170]
     5cc: bd41cbe1     	ldr	s1, [sp, #0x1c8]
     5d0: 1f110701     	fmadd	s1, s24, s17, s1
     5d4: bd01cbe1     	str	s1, [sp, #0x1c8]
     5d8: bd416fe1     	ldr	s1, [sp, #0x16c]
     5dc: 1f160701     	fmadd	s1, s24, s22, s1
     5e0: bd415ff8     	ldr	s24, [sp, #0x15c]
     5e4: 1f1c6338     	fmadd	s24, s25, s28, s24
     5e8: bd016fe1     	str	s1, [sp, #0x16c]
     5ec: 2d497fe1     	ldp	s1, s31, [sp, #0x48]
     5f0: bd015ff8     	str	s24, [sp, #0x15c]
     5f4: 1f0f7f38     	fmadd	s24, s25, s15, s31
     5f8: 2d483ff1     	ldp	s17, s15, [sp, #0x40]
     5fc: 1e20435f     	fmov	s31, s26
     600: 1e20401a     	fmov	s26, s0
     604: 1e204040     	fmov	s0, s2
     608: 1e2043a2     	fmov	s2, s29
     60c: 1f1b0721     	fmadd	s1, s25, s27, s1
     610: bd4057fd     	ldr	s29, [sp, #0x54]
     614: 1f123f2f     	fmadd	s15, s25, s18, s15
     618: 2d474bf3     	ldp	s19, s18, [sp, #0x38]
     61c: 1f174731     	fmadd	s17, s25, s23, s17
     620: bd415bf7     	ldr	s23, [sp, #0x158]
     624: 1f154f33     	fmadd	s19, s25, s21, s19
     628: 1f164b32     	fmadd	s18, s25, s22, s18
     62c: bd4153f5     	ldr	s21, [sp, #0x150]
     630: bd4053f6     	ldr	s22, [sp, #0x50]
     634: 54ffdcc1     	b.ne	0x1cc <sgemm_tile_6x16_varK_cleanup+0x1cc>
     638: 1e204350     	fmov	s16, s26
     63c: 1e204047     	fmov	s7, s2
     640: bd4177e6     	ldr	s6, [sp, #0x174]
     644: 1e204003     	fmov	s3, s0
     648: 1e2043a0     	fmov	s0, s29
     64c: bd417be4     	ldr	s4, [sp, #0x178]
     650: 1e2043f7     	fmov	s23, s31
     654: bd417fe5     	ldr	s5, [sp, #0x17c]
     658: bd4173e2     	ldr	s2, [sp, #0x170]
     65c: bd41cbfa     	ldr	s26, [sp, #0x1c8]
     660: bd4163fd     	ldr	s29, [sp, #0x160]
     664: bd4167fc     	ldr	s28, [sp, #0x164]
     668: bd416bfb     	ldr	s27, [sp, #0x168]
     66c: bd416ff9     	ldr	s25, [sp, #0x16c]
     670: bd415ff5     	ldr	s21, [sp, #0x15c]
     674: 91001d2d     	add	x13, x9, #0x7
     678: 91001129     	add	x9, x9, #0x4
     67c: 9101816b     	add	x11, x11, #0x60
     680: eb0a01bf     	cmp	x13, x10
     684: 9104018c     	add	x12, x12, #0x100
     688: 54ffd703     	b.lo	0x168 <sgemm_tile_6x16_varK_cleanup+0x168>
     68c: 1e20407b     	fmov	s27, s3
     690: 1e2040dc     	fmov	s28, s6
     694: 1e2040fd     	fmov	s29, s7
     698: 1e2042a7     	fmov	s7, s21
     69c: 1e20421f     	fmov	s31, s16
     6a0: 1e2042c6     	fmov	s6, s22
     6a4: 1400004f     	b	0x7e0 <sgemm_tile_6x16_varK_cleanup+0x7e0>
     6a8: 2f00e400     	movi	d0, #0000000000000000
     6ac: 2f00e41b     	movi	d27, #0000000000000000
     6b0: 2a1f03e8     	mov	w8, wzr
     6b4: 2f00e404     	movi	d4, #0000000000000000
     6b8: 2f00e405     	movi	d5, #0000000000000000
     6bc: 2f00e402     	movi	d2, #0000000000000000
     6c0: 2f00e41a     	movi	d26, #0000000000000000
     6c4: 2f00e419     	movi	d25, #0000000000000000
     6c8: 2f00e417     	movi	d23, #0000000000000000
     6cc: 2f00e407     	movi	d7, #0000000000000000
     6d0: 2f00e418     	movi	d24, #0000000000000000
     6d4: 2f00e401     	movi	d1, #0000000000000000
     6d8: 2d1e03e0     	stp	s0, s0, [sp, #0xf0]
     6dc: 2f00e40e     	movi	d14, #0000000000000000
     6e0: 2f00e40d     	movi	d13, #0000000000000000
     6e4: 2d1f03e0     	stp	s0, s0, [sp, #0xf8]
     6e8: 2f00e40c     	movi	d12, #0000000000000000
     6ec: 2f00e40b     	movi	d11, #0000000000000000
     6f0: bd0103e0     	str	s0, [sp, #0x100]
     6f4: 2f00e40a     	movi	d10, #0000000000000000
     6f8: 2f00e409     	movi	d9, #0000000000000000
     6fc: bd0107e0     	str	s0, [sp, #0x104]
     700: 2f00e408     	movi	d8, #0000000000000000
     704: 2f00e40f     	movi	d15, #0000000000000000
     708: bd010be0     	str	s0, [sp, #0x108]
     70c: 2f00e41e     	movi	d30, #0000000000000000
     710: 2f00e414     	movi	d20, #0000000000000000
     714: bd010fe0     	str	s0, [sp, #0x10c]
     718: 2f00e413     	movi	d19, #0000000000000000
     71c: 2f00e412     	movi	d18, #0000000000000000
     720: bd0113e0     	str	s0, [sp, #0x110]
     724: 2f00e411     	movi	d17, #0000000000000000
     728: 2f00e41c     	movi	d28, #0000000000000000
     72c: bd0117e0     	str	s0, [sp, #0x114]
     730: 2f00e41d     	movi	d29, #0000000000000000
     734: 2f00e41f     	movi	d31, #0000000000000000
     738: bd011be0     	str	s0, [sp, #0x118]
     73c: 2f00e406     	movi	d6, #0000000000000000
     740: bd011fe0     	str	s0, [sp, #0x11c]
     744: bd0123e0     	str	s0, [sp, #0x120]
     748: bd012be0     	str	s0, [sp, #0x128]
     74c: bd0063e0     	str	s0, [sp, #0x60]
     750: bd0133e0     	str	s0, [sp, #0x130]
     754: 2d1c03e0     	stp	s0, s0, [sp, #0xe0]
     758: bd013be0     	str	s0, [sp, #0x138]
     75c: bd012fe0     	str	s0, [sp, #0x12c]
     760: bd0137e0     	str	s0, [sp, #0x134]
     764: 2d1d03e0     	stp	s0, s0, [sp, #0xe8]
     768: bd013fe0     	str	s0, [sp, #0x13c]
     76c: bd0127e0     	str	s0, [sp, #0x124]
     770: bd0057e0     	str	s0, [sp, #0x54]
     774: bd0163e0     	str	s0, [sp, #0x160]
     778: bd0167e0     	str	s0, [sp, #0x164]
     77c: bd016be0     	str	s0, [sp, #0x168]
     780: 2d1b03e0     	stp	s0, s0, [sp, #0xd8]
     784: 2d1a03e0     	stp	s0, s0, [sp, #0xd0]
     788: 2d1903e0     	stp	s0, s0, [sp, #0xc8]
     78c: 2d1803e0     	stp	s0, s0, [sp, #0xc0]
     790: 2d1703e0     	stp	s0, s0, [sp, #0xb8]
     794: 2d1603e0     	stp	s0, s0, [sp, #0xb0]
     798: 2d1503e0     	stp	s0, s0, [sp, #0xa8]
     79c: 2d1403e0     	stp	s0, s0, [sp, #0xa0]
     7a0: 2d1303e0     	stp	s0, s0, [sp, #0x98]
     7a4: 2d1203e0     	stp	s0, s0, [sp, #0x90]
     7a8: 2d1103e0     	stp	s0, s0, [sp, #0x88]
     7ac: 2d1003e0     	stp	s0, s0, [sp, #0x80]
     7b0: 2d0f03e0     	stp	s0, s0, [sp, #0x78]
     7b4: 2d0e03e0     	stp	s0, s0, [sp, #0x70]
     7b8: 2d0d03e0     	stp	s0, s0, [sp, #0x68]
     7bc: bd0067e0     	str	s0, [sp, #0x64]
     7c0: bd015be0     	str	s0, [sp, #0x158]
     7c4: 2d0b03e0     	stp	s0, s0, [sp, #0x58]
     7c8: bd0153e0     	str	s0, [sp, #0x150]
     7cc: bd014fe0     	str	s0, [sp, #0x14c]
     7d0: bd014be0     	str	s0, [sp, #0x148]
     7d4: bd0147e0     	str	s0, [sp, #0x144]
     7d8: bd0143e0     	str	s0, [sp, #0x140]
     7dc: bd0157e0     	str	s0, [sp, #0x154]
     7e0: 6b00011f     	cmp	w8, w0
     7e4: 2d04dffb     	stp	s27, s23, [sp, #0x24]
     7e8: bd01cbfa     	str	s26, [sp, #0x1c8]
     7ec: bd017fe5     	str	s5, [sp, #0x17c]
     7f0: bd017be4     	str	s4, [sp, #0x178]
     7f4: bd0177fc     	str	s28, [sp, #0x174]
     7f8: 2d03f7ff     	stp	s31, s29, [sp, #0x1c]
     7fc: bd0173e2     	str	s2, [sp, #0x170]
     800: bd016ff9     	str	s25, [sp, #0x16c]
     804: 540028ea     	b.ge	0xd20 <sgemm_tile_6x16_varK_cleanup+0xd20>
     808: 52800309     	mov	w9, #0x18               // =24
     80c: bd4157e4     	ldr	s4, [sp, #0x154]
     810: 9ba9050a     	umaddl	x10, w8, w9, x1
     814: 528001e9     	mov	w9, #0xf                // =15
     818: 2a081129     	orr	w9, w9, w8, lsl #4
     81c: 9100314a     	add	x10, x10, #0xc
     820: bd015fe7     	str	s7, [sp, #0x15c]
     824: 51003d2b     	sub	w11, w9, #0xf
     828: 5100392c     	sub	w12, w9, #0xe
     82c: 2d7ec147     	ldp	s7, s16, [x10, #-0xc]
     830: bc6b5845     	ldr	s5, [x2, w11, uxtw #2]
     834: bc6c585f     	ldr	s31, [x2, w12, uxtw #2]
     838: 5100352b     	sub	w11, w9, #0xd
     83c: 5100312c     	sub	w12, w9, #0xc
     840: bc6b585a     	ldr	s26, [x2, w11, uxtw #2]
     844: 51002d2b     	sub	w11, w9, #0xb
     848: bc6c5856     	ldr	s22, [x2, w12, uxtw #2]
     84c: 1f0510e4     	fmadd	s4, s7, s5, s4
     850: bc6b5859     	ldr	s25, [x2, w11, uxtw #2]
     854: 5100292b     	sub	w11, w9, #0xa
     858: 2d066be5     	stp	s5, s26, [sp, #0x30]
     85c: bc6b585d     	ldr	s29, [x2, w11, uxtw #2]
     860: bd405be5     	ldr	s5, [sp, #0x58]
     864: 5100252c     	sub	w12, w9, #0x9
     868: 5100212b     	sub	w11, w9, #0x8
     86c: bd003bff     	str	s31, [sp, #0x38]
     870: 1f1d14e5     	fmadd	s5, s7, s29, s5
     874: bc6c585b     	ldr	s27, [x2, w12, uxtw #2]
     878: bc6b5855     	ldr	s21, [x2, w11, uxtw #2]
     87c: bd0157e4     	str	s4, [sp, #0x154]
     880: bd4143e4     	ldr	s4, [sp, #0x140]
     884: 51001d2b     	sub	w11, w9, #0x7
     888: bc6b5857     	ldr	s23, [x2, w11, uxtw #2]
     88c: 5100152b     	sub	w11, w9, #0x5
     890: bd01cffd     	str	s29, [sp, #0x1cc]
     894: 1f1f10e4     	fmadd	s4, s7, s31, s4
     898: bc6b5842     	ldr	s2, [x2, w11, uxtw #2]
     89c: 5100112b     	sub	w11, w9, #0x4
     8a0: bd005be5     	str	s5, [sp, #0x58]
     8a4: bd4153e5     	ldr	s5, [sp, #0x150]
     8a8: bc6b5843     	ldr	s3, [x2, w11, uxtw #2]
     8ac: 51000d2b     	sub	w11, w9, #0x3
     8b0: 5100192c     	sub	w12, w9, #0x6
     8b4: 1e20437f     	fmov	s31, s27
     8b8: 1f1b14e5     	fmadd	s5, s7, s27, s5
     8bc: bc6b585c     	ldr	s28, [x2, w11, uxtw #2]
     8c0: 5100092b     	sub	w11, w9, #0x2
     8c4: bd0143e4     	str	s4, [sp, #0x140]
     8c8: bd4147e4     	ldr	s4, [sp, #0x144]
     8cc: bc6c5840     	ldr	s0, [x2, w12, uxtw #2]
     8d0: 2d025ffb     	stp	s27, s23, [sp, #0x10]
     8d4: 11000508     	add	w8, w8, #0x1
     8d8: 1f1a10e4     	fmadd	s4, s7, s26, s4
     8dc: bd414ffa     	ldr	s26, [sp, #0x14c]
     8e0: 1f0018e6     	fmadd	s6, s7, s0, s6
     8e4: bd0153e5     	str	s5, [sp, #0x150]
     8e8: bd405fe5     	ldr	s5, [sp, #0x5c]
     8ec: 6b00011f     	cmp	w8, w0
     8f0: 1f1968fa     	fmadd	s26, s7, s25, s26
     8f4: 2d095bf5     	stp	s21, s22, [sp, #0x48]
     8f8: 1f1514e5     	fmadd	s5, s7, s21, s5
     8fc: 1e204395     	fmov	s21, s28
     900: bd001bfc     	str	s28, [sp, #0x18]
     904: bd0147e4     	str	s4, [sp, #0x144]
     908: bd414be4     	ldr	s4, [sp, #0x148]
     90c: bd0053e6     	str	s6, [sp, #0x50]
     910: bc695846     	ldr	s6, [x2, w9, uxtw #2]
     914: bd014ffa     	str	s26, [sp, #0x14c]
     918: bd415bfa     	ldr	s26, [sp, #0x158]
     91c: 1f1610e4     	fmadd	s4, s7, s22, s4
     920: bd005fe5     	str	s5, [sp, #0x5c]
     924: 1f1768fa     	fmadd	s26, s7, s23, s26
     928: bd002ff9     	str	s25, [sp, #0x2c]
     92c: 1e2042f9     	fmov	s25, s23
     930: bd403bf7     	ldr	s23, [sp, #0x38]
     934: 2d078fe2     	stp	s2, s3, [sp, #0x3c]
     938: bd014be4     	str	s4, [sp, #0x148]
     93c: bc6b5844     	ldr	s4, [x2, w11, uxtw #2]
     940: 5100052b     	sub	w11, w9, #0x1
     944: bc6b5856     	ldr	s22, [x2, w11, uxtw #2]
     948: bd000fe0     	str	s0, [sp, #0xc]
     94c: 11004129     	add	w9, w9, #0x10
     950: bd015bfa     	str	s26, [sp, #0x158]
     954: bd4067fa     	ldr	s26, [sp, #0x64]
     958: 1f0268e5     	fmadd	s5, s7, s2, s26
     95c: 2d4d77fa     	ldp	s26, s29, [sp, #0x68]
     960: 1f0368fa     	fmadd	s26, s7, s3, s26
     964: 1f1c74fd     	fmadd	s29, s7, s28, s29
     968: 2d0cebe5     	stp	s5, s26, [sp, #0x64]
     96c: bd4073fa     	ldr	s26, [sp, #0x70]
     970: 1e204085     	fmov	s5, s4
     974: 1f0468fa     	fmadd	s26, s7, s4, s26
     978: 2d4673e4     	ldp	s4, s28, [sp, #0x30]
     97c: bd0047e5     	str	s5, [sp, #0x44]
     980: 2d0debfd     	stp	s29, s26, [sp, #0x6c]
     984: 2d4eeffa     	ldp	s26, s27, [sp, #0x74]
     988: bd402ffd     	ldr	s29, [sp, #0x2c]
     98c: 1f1668fa     	fmadd	s26, s7, s22, s26
     990: 1f066cfb     	fmadd	s27, s7, s6, s27
     994: bd407fe7     	ldr	s7, [sp, #0x7c]
     998: 1f041e07     	fmadd	s7, s16, s4, s7
     99c: 2d0eeffa     	stp	s26, s27, [sp, #0x74]
     9a0: bd404ffa     	ldr	s26, [sp, #0x4c]
     9a4: bd007fe7     	str	s7, [sp, #0x7c]
     9a8: bd4083e7     	ldr	s7, [sp, #0x80]
     9ac: 1f171e07     	fmadd	s7, s16, s23, s7
     9b0: bd0083e7     	str	s7, [sp, #0x80]
     9b4: bd4087e7     	ldr	s7, [sp, #0x84]
     9b8: 1f1c1e07     	fmadd	s7, s16, s28, s7
     9bc: bd0087e7     	str	s7, [sp, #0x84]
     9c0: bd408be7     	ldr	s7, [sp, #0x88]
     9c4: 1f1a1e07     	fmadd	s7, s16, s26, s7
     9c8: bd41cffa     	ldr	s26, [sp, #0x1cc]
     9cc: bd008be7     	str	s7, [sp, #0x88]
     9d0: bd408fe7     	ldr	s7, [sp, #0x8c]
     9d4: 1f1d1e07     	fmadd	s7, s16, s29, s7
     9d8: bd008fe7     	str	s7, [sp, #0x8c]
     9dc: bd4093e7     	ldr	s7, [sp, #0x90]
     9e0: 1f1a1e07     	fmadd	s7, s16, s26, s7
     9e4: bd404bfa     	ldr	s26, [sp, #0x48]
     9e8: bd0093e7     	str	s7, [sp, #0x90]
     9ec: bd4097e7     	ldr	s7, [sp, #0x94]
     9f0: 1f1f1e07     	fmadd	s7, s16, s31, s7
     9f4: bd0097e7     	str	s7, [sp, #0x94]
     9f8: bd409be7     	ldr	s7, [sp, #0x98]
     9fc: 1f1a1e07     	fmadd	s7, s16, s26, s7
     a00: bd009be7     	str	s7, [sp, #0x98]
     a04: bd409fe7     	ldr	s7, [sp, #0x9c]
     a08: 1f191e07     	fmadd	s7, s16, s25, s7
     a0c: bd009fe7     	str	s7, [sp, #0x9c]
     a10: bd40a3e7     	ldr	s7, [sp, #0xa0]
     a14: 1f001e07     	fmadd	s7, s16, s0, s7
     a18: bd00a3e7     	str	s7, [sp, #0xa0]
     a1c: bd40a7e7     	ldr	s7, [sp, #0xa4]
     a20: 1f021e07     	fmadd	s7, s16, s2, s7
     a24: bd00a7e7     	str	s7, [sp, #0xa4]
     a28: bd40abe7     	ldr	s7, [sp, #0xa8]
     a2c: 1f031e02     	fmadd	s2, s16, s3, s7
     a30: bd40afe7     	ldr	s7, [sp, #0xac]
     a34: 1f151e07     	fmadd	s7, s16, s21, s7
     a38: 1e204095     	fmov	s21, s4
     a3c: 2d151fe2     	stp	s2, s7, [sp, #0xa8]
     a40: 2d566be7     	ldp	s7, s26, [sp, #0xb0]
     a44: 1f051e02     	fmadd	s2, s16, s5, s7
     a48: 1f166a1a     	fmadd	s26, s16, s22, s26
     a4c: 2d166be2     	stp	s2, s26, [sp, #0xb0]
     a50: 2d577ffa     	ldp	s26, s31, [sp, #0xb8]
     a54: 1f066a1a     	fmadd	s26, s16, s6, s26
     a58: 2d7fc147     	ldp	s7, s16, [x10, #-0x4]
     a5c: 1f047cff     	fmadd	s31, s7, s4, s31
     a60: 2d177ffa     	stp	s26, s31, [sp, #0xb8]
     a64: bd40c3fa     	ldr	s26, [sp, #0xc0]
     a68: 1f1768e2     	fmadd	s2, s7, s23, s26
     a6c: 2d58effa     	ldp	s26, s27, [sp, #0xc4]
     a70: 1f1c68fa     	fmadd	s26, s7, s28, s26
     a74: 2d186be2     	stp	s2, s26, [sp, #0xc0]
     a78: 2d4967e2     	ldp	s2, s25, [sp, #0x48]
     a7c: bd41cffa     	ldr	s26, [sp, #0x1cc]
     a80: 1f196ce3     	fmadd	s3, s7, s25, s27
     a84: bd40cffb     	ldr	s27, [sp, #0xcc]
     a88: 1f1d6cfb     	fmadd	s27, s7, s29, s27
     a8c: 2d196fe3     	stp	s3, s27, [sp, #0xc8]
     a90: bd40d3fb     	ldr	s27, [sp, #0xd0]
     a94: bd4013e3     	ldr	s3, [sp, #0x10]
     a98: 1f1a6ce4     	fmadd	s4, s7, s26, s27
     a9c: bd40d7fb     	ldr	s27, [sp, #0xd4]
     aa0: 1f036cfb     	fmadd	s27, s7, s3, s27
     aa4: 2d1a6fe4     	stp	s4, s27, [sp, #0xd0]
     aa8: bd40dbfb     	ldr	s27, [sp, #0xd8]
     aac: bd4017e4     	ldr	s4, [sp, #0x14]
     ab0: 1f026cfd     	fmadd	s29, s7, s2, s27
     ab4: bd40dffb     	ldr	s27, [sp, #0xdc]
     ab8: 1f046cfb     	fmadd	s27, s7, s4, s27
     abc: 2d1b6ffd     	stp	s29, s27, [sp, #0xd8]
     ac0: 2d43fffb     	ldp	s27, s31, [sp, #0x1c]
     ac4: bd401bfd     	ldr	s29, [sp, #0x18]
     ac8: 1f006cfb     	fmadd	s27, s7, s0, s27
     acc: bd403fe0     	ldr	s0, [sp, #0x3c]
     ad0: 1f007cff     	fmadd	s31, s7, s0, s31
     ad4: 2d03fffb     	stp	s27, s31, [sp, #0x1c]
     ad8: bd4177ff     	ldr	s31, [sp, #0x174]
     adc: bd4043fb     	ldr	s27, [sp, #0x40]
     ae0: 1f1b7cff     	fmadd	s31, s7, s27, s31
     ae4: bd0177ff     	str	s31, [sp, #0x174]
     ae8: bd40f3ff     	ldr	s31, [sp, #0xf0]
     aec: 1f1d7cfb     	fmadd	s27, s7, s29, s31
     af0: bd4027ff     	ldr	s31, [sp, #0x24]
     af4: 1f057cff     	fmadd	s31, s7, s5, s31
     af8: bd400fe5     	ldr	s5, [sp, #0xc]
     afc: bd0027ff     	str	s31, [sp, #0x24]
     b00: bd40f7ff     	ldr	s31, [sp, #0xf4]
     b04: 1f167cff     	fmadd	s31, s7, s22, s31
     b08: 2d1e7ffb     	stp	s27, s31, [sp, #0xf0]
     b0c: bd40fbff     	ldr	s31, [sp, #0xf8]
     b10: bd402ffb     	ldr	s27, [sp, #0x2c]
     b14: 1f067cff     	fmadd	s31, s7, s6, s31
     b18: bd40ffe7     	ldr	s7, [sp, #0xfc]
     b1c: 1f151e07     	fmadd	s7, s16, s21, s7
     b20: 2d1f1fff     	stp	s31, s7, [sp, #0xf8]
     b24: bd4103e7     	ldr	s7, [sp, #0x100]
     b28: bd40e7ff     	ldr	s31, [sp, #0xe4]
     b2c: 1f171e07     	fmadd	s7, s16, s23, s7
     b30: bd0103e7     	str	s7, [sp, #0x100]
     b34: bd4107e7     	ldr	s7, [sp, #0x104]
     b38: 1f1c1e07     	fmadd	s7, s16, s28, s7
     b3c: bd0107e7     	str	s7, [sp, #0x104]
     b40: bd410be7     	ldr	s7, [sp, #0x108]
     b44: 1f191e07     	fmadd	s7, s16, s25, s7
     b48: bd010be7     	str	s7, [sp, #0x108]
     b4c: bd410fe7     	ldr	s7, [sp, #0x10c]
     b50: 1f1b1e07     	fmadd	s7, s16, s27, s7
     b54: bd010fe7     	str	s7, [sp, #0x10c]
     b58: bd4113e7     	ldr	s7, [sp, #0x110]
     b5c: 1f1a1e07     	fmadd	s7, s16, s26, s7
     b60: bd4043fa     	ldr	s26, [sp, #0x40]
     b64: bd0113e7     	str	s7, [sp, #0x110]
     b68: bd4117e7     	ldr	s7, [sp, #0x114]
     b6c: 1f031e07     	fmadd	s7, s16, s3, s7
     b70: bd0117e7     	str	s7, [sp, #0x114]
     b74: bd411be7     	ldr	s7, [sp, #0x118]
     b78: 1f021e07     	fmadd	s7, s16, s2, s7
     b7c: bd011be7     	str	s7, [sp, #0x118]
     b80: bd411fe7     	ldr	s7, [sp, #0x11c]
     b84: 1f041e07     	fmadd	s7, s16, s4, s7
     b88: bd011fe7     	str	s7, [sp, #0x11c]
     b8c: bd4123e7     	ldr	s7, [sp, #0x120]
     b90: 1f051e07     	fmadd	s7, s16, s5, s7
     b94: bd0123e7     	str	s7, [sp, #0x120]
     b98: bd417be7     	ldr	s7, [sp, #0x178]
     b9c: 1f001e07     	fmadd	s7, s16, s0, s7
     ba0: 1e2043a0     	fmov	s0, s29
     ba4: bd017be7     	str	s7, [sp, #0x178]
     ba8: bd412be7     	ldr	s7, [sp, #0x128]
     bac: 1f1a1e07     	fmadd	s7, s16, s26, s7
     bb0: bd012be7     	str	s7, [sp, #0x128]
     bb4: bd4063e7     	ldr	s7, [sp, #0x60]
     bb8: 1f1d1e07     	fmadd	s7, s16, s29, s7
     bbc: bd4047fd     	ldr	s29, [sp, #0x44]
     bc0: bd0063e7     	str	s7, [sp, #0x60]
     bc4: bd4133e7     	ldr	s7, [sp, #0x130]
     bc8: 1f1d1e07     	fmadd	s7, s16, s29, s7
     bcc: 1f167e1d     	fmadd	s29, s16, s22, s31
     bd0: bd413bff     	ldr	s31, [sp, #0x138]
     bd4: 1f067e1f     	fmadd	s31, s16, s6, s31
     bd8: bd0133e7     	str	s7, [sp, #0x130]
     bdc: 2d40c147     	ldp	s7, s16, [x10, #0x4]
     be0: 9100614a     	add	x10, x10, #0x18
     be4: bd013bff     	str	s31, [sp, #0x138]
     be8: bd417fff     	ldr	s31, [sp, #0x17c]
     bec: 1f042609     	fmadd	s9, s16, s4, s9
     bf0: 1f052208     	fmadd	s8, s16, s5, s8
     bf4: 1f157cff     	fmadd	s31, s7, s21, s31
     bf8: bd41cff5     	ldr	s21, [sp, #0x1cc]
     bfc: 1f005214     	fmadd	s20, s16, s0, s20
     c00: 1f164a12     	fmadd	s18, s16, s22, s18
     c04: 1f064611     	fmadd	s17, s16, s6, s17
     c08: 1f15320c     	fmadd	s12, s16, s21, s12
     c0c: bd017fff     	str	s31, [sp, #0x17c]
     c10: bd412fff     	ldr	s31, [sp, #0x12c]
     c14: 1f177cff     	fmadd	s31, s7, s23, s31
     c18: 1e204077     	fmov	s23, s3
     c1c: bd012fff     	str	s31, [sp, #0x12c]
     c20: bd40e3ff     	ldr	s31, [sp, #0xe0]
     c24: 1f172e0b     	fmadd	s11, s16, s23, s11
     c28: 1f1c7cff     	fmadd	s31, s7, s28, s31
     c2c: 1e20433c     	fmov	s28, s25
     c30: 2d1c77ff     	stp	s31, s29, [sp, #0xe0]
     c34: bd4137ff     	ldr	s31, [sp, #0x134]
     c38: 1f1c3a0e     	fmadd	s14, s16, s28, s14
     c3c: 1f197cff     	fmadd	s31, s7, s25, s31
     c40: 1e204379     	fmov	s25, s27
     c44: bd0137ff     	str	s31, [sp, #0x134]
     c48: bd40ebff     	ldr	s31, [sp, #0xe8]
     c4c: 1f19360d     	fmadd	s13, s16, s25, s13
     c50: 1f1b7cfd     	fmadd	s29, s7, s27, s31
     c54: bd413fff     	ldr	s31, [sp, #0x13c]
     c58: bd4173fb     	ldr	s27, [sp, #0x170]
     c5c: 1f157cff     	fmadd	s31, s7, s21, s31
     c60: 1f046cfb     	fmadd	s27, s7, s4, s27
     c64: bd4157e4     	ldr	s4, [sp, #0x154]
     c68: bd013fff     	str	s31, [sp, #0x13c]
     c6c: bd4127ff     	ldr	s31, [sp, #0x124]
     c70: bd0173fb     	str	s27, [sp, #0x170]
     c74: bd416bfb     	ldr	s27, [sp, #0x168]
     c78: 1f037cff     	fmadd	s31, s7, s3, s31
     c7c: 1e204043     	fmov	s3, s2
     c80: bd0127ff     	str	s31, [sp, #0x124]
     c84: bd40efff     	ldr	s31, [sp, #0xec]
     c88: 1f032a0a     	fmadd	s10, s16, s3, s10
     c8c: 1f027cff     	fmadd	s31, s7, s2, s31
     c90: bd403fe2     	ldr	s2, [sp, #0x3c]
     c94: 1f023e0f     	fmadd	s15, s16, s2, s15
     c98: 2d1d7ffd     	stp	s29, s31, [sp, #0xe8]
     c9c: bd41cbff     	ldr	s31, [sp, #0x1c8]
     ca0: 1e20435d     	fmov	s29, s26
     ca4: 1f057cff     	fmadd	s31, s7, s5, s31
     ca8: 1f1d7a1e     	fmadd	s30, s16, s29, s30
     cac: bd01cbff     	str	s31, [sp, #0x1c8]
     cb0: bd4057ff     	ldr	s31, [sp, #0x54]
     cb4: 1f027cff     	fmadd	s31, s7, s2, s31
     cb8: bd0057ff     	str	s31, [sp, #0x54]
     cbc: bd4163ff     	ldr	s31, [sp, #0x160]
     cc0: 1f1a7cff     	fmadd	s31, s7, s26, s31
     cc4: bd4033fa     	ldr	s26, [sp, #0x30]
     cc8: bd0163ff     	str	s31, [sp, #0x160]
     ccc: bd4167ff     	ldr	s31, [sp, #0x164]
     cd0: 1f007cff     	fmadd	s31, s7, s0, s31
     cd4: bd0167ff     	str	s31, [sp, #0x164]
     cd8: bd4047ff     	ldr	s31, [sp, #0x44]
     cdc: 1f1f6cfb     	fmadd	s27, s7, s31, s27
     ce0: 1f1f4e13     	fmadd	s19, s16, s31, s19
     ce4: bd016bfb     	str	s27, [sp, #0x168]
     ce8: bd416ffb     	ldr	s27, [sp, #0x16c]
     cec: 1f166cfb     	fmadd	s27, s7, s22, s27
     cf0: bd016ffb     	str	s27, [sp, #0x16c]
     cf4: bd402bfb     	ldr	s27, [sp, #0x28]
     cf8: 1f066cfb     	fmadd	s27, s7, s6, s27
     cfc: bd415fe7     	ldr	s7, [sp, #0x15c]
     d00: bd4053e6     	ldr	s6, [sp, #0x50]
     d04: 1f1a1e07     	fmadd	s7, s16, s26, s7
     d08: bd002bfb     	str	s27, [sp, #0x28]
     d0c: 2d46effa     	ldp	s26, s27, [sp, #0x34]
     d10: 1f1b6218     	fmadd	s24, s16, s27, s24
     d14: 1f1a0601     	fmadd	s1, s16, s26, s1
     d18: 54ffd84b     	b.lt	0x820 <sgemm_tile_6x16_varK_cleanup+0x820>
     d1c: 14000002     	b	0xd24 <sgemm_tile_6x16_varK_cleanup+0xd24>
     d20: bd4157e4     	ldr	s4, [sp, #0x154]
     d24: bd4143e0     	ldr	s0, [sp, #0x140]
     d28: bd4147e2     	ldr	s2, [sp, #0x144]
     d2c: bd014c6e     	str	s14, [x3, #0x14c]
     d30: bd01506d     	str	s13, [x3, #0x150]
     d34: f940e3fd     	ldr	x29, [sp, #0x1c0]
     d38: 2d000064     	stp	s4, s0, [x3]
     d3c: bd414be0     	ldr	s0, [sp, #0x148]
     d40: 2d4393e3     	ldp	s3, s4, [sp, #0x1c]
     d44: bd01546c     	str	s12, [x3, #0x154]
     d48: 2d010062     	stp	s2, s0, [x3, #0x8]
     d4c: bd414fe2     	ldr	s2, [sp, #0x14c]
     d50: bd405be0     	ldr	s0, [sp, #0x58]
     d54: bd01586b     	str	s11, [x3, #0x158]
     d58: 6d5933ed     	ldp	d13, d12, [sp, #0x190]
     d5c: 2d020062     	stp	s2, s0, [x3, #0x10]
     d60: bd4153e2     	ldr	s2, [sp, #0x150]
     d64: bd405fe0     	ldr	s0, [sp, #0x5c]
     d68: bd015c6a     	str	s10, [x3, #0x15c]
     d6c: 6d5a2beb     	ldp	d11, d10, [sp, #0x1a0]
     d70: 2d030062     	stp	s2, s0, [x3, #0x18]
     d74: bd415be0     	ldr	s0, [sp, #0x158]
     d78: bd016069     	str	s9, [x3, #0x160]
     d7c: 2d041860     	stp	s0, s6, [x3, #0x20]
     d80: 2d4c83e2     	ldp	s2, s0, [sp, #0x64]
     d84: bd016468     	str	s8, [x3, #0x164]
     d88: 6d5b23e9     	ldp	d9, d8, [sp, #0x1b0]
     d8c: bd01686f     	str	s15, [x3, #0x168]
     d90: 6d583bef     	ldp	d15, d14, [sp, #0x180]
     d94: 2d050062     	stp	s2, s0, [x3, #0x28]
     d98: 2d4d83e2     	ldp	s2, s0, [sp, #0x6c]
     d9c: bd014067     	str	s7, [x3, #0x140]
     da0: bd014478     	str	s24, [x3, #0x144]
     da4: 2d060062     	stp	s2, s0, [x3, #0x30]
     da8: 2d4e83e2     	ldp	s2, s0, [sp, #0x74]
     dac: bd014861     	str	s1, [x3, #0x148]
     db0: bd016c7e     	str	s30, [x3, #0x16c]
     db4: 2d070062     	stp	s2, s0, [x3, #0x38]
     db8: 2d4f83e2     	ldp	s2, s0, [sp, #0x7c]
     dbc: bd017074     	str	s20, [x3, #0x170]
     dc0: bd017473     	str	s19, [x3, #0x174]
     dc4: 2d080062     	stp	s2, s0, [x3, #0x40]
     dc8: 2d5083e2     	ldp	s2, s0, [sp, #0x84]
     dcc: bd017872     	str	s18, [x3, #0x178]
     dd0: bd017c71     	str	s17, [x3, #0x17c]
     dd4: 2d090062     	stp	s2, s0, [x3, #0x48]
     dd8: 2d5183e2     	ldp	s2, s0, [sp, #0x8c]
     ddc: 2d0a0062     	stp	s2, s0, [x3, #0x50]
     de0: 2d5283e2     	ldp	s2, s0, [sp, #0x94]
     de4: 2d0b0062     	stp	s2, s0, [x3, #0x58]
     de8: 2d5383e2     	ldp	s2, s0, [sp, #0x9c]
     dec: 2d0c0062     	stp	s2, s0, [x3, #0x60]
     df0: 2d5483e2     	ldp	s2, s0, [sp, #0xa4]
     df4: 2d0d0062     	stp	s2, s0, [x3, #0x68]
     df8: 2d5583e2     	ldp	s2, s0, [sp, #0xac]
     dfc: 2d0e0062     	stp	s2, s0, [x3, #0x70]
     e00: 2d5683e2     	ldp	s2, s0, [sp, #0xb4]
     e04: 2d0f0062     	stp	s2, s0, [x3, #0x78]
     e08: 2d5783e2     	ldp	s2, s0, [sp, #0xbc]
     e0c: 2d100062     	stp	s2, s0, [x3, #0x80]
     e10: 2d5883e2     	ldp	s2, s0, [sp, #0xc4]
     e14: 2d110062     	stp	s2, s0, [x3, #0x88]
     e18: 2d5983e2     	ldp	s2, s0, [sp, #0xcc]
     e1c: 2d120062     	stp	s2, s0, [x3, #0x90]
     e20: 2d5a83e2     	ldp	s2, s0, [sp, #0xd4]
     e24: 2d130062     	stp	s2, s0, [x3, #0x98]
     e28: bd40dfe2     	ldr	s2, [sp, #0xdc]
     e2c: bd4177e0     	ldr	s0, [sp, #0x174]
     e30: 2d140c62     	stp	s2, s3, [x3, #0xa0]
     e34: bd40f3e2     	ldr	s2, [sp, #0xf0]
     e38: 2d150064     	stp	s4, s0, [x3, #0xa8]
     e3c: bd4027e0     	ldr	s0, [sp, #0x24]
     e40: 2d160062     	stp	s2, s0, [x3, #0xb0]
     e44: 2d5e83e2     	ldp	s2, s0, [sp, #0xf4]
     e48: 2d170062     	stp	s2, s0, [x3, #0xb8]
     e4c: 2d5f83e2     	ldp	s2, s0, [sp, #0xfc]
     e50: 2d180062     	stp	s2, s0, [x3, #0xc0]
     e54: bd4107e2     	ldr	s2, [sp, #0x104]
     e58: bd410be0     	ldr	s0, [sp, #0x108]
     e5c: 2d190062     	stp	s2, s0, [x3, #0xc8]
     e60: bd410fe2     	ldr	s2, [sp, #0x10c]
     e64: bd4113e0     	ldr	s0, [sp, #0x110]
     e68: 2d1a0062     	stp	s2, s0, [x3, #0xd0]
     e6c: bd4117e2     	ldr	s2, [sp, #0x114]
     e70: bd411be0     	ldr	s0, [sp, #0x118]
     e74: 2d1b0062     	stp	s2, s0, [x3, #0xd8]
     e78: bd411fe2     	ldr	s2, [sp, #0x11c]
     e7c: bd4123e0     	ldr	s0, [sp, #0x120]
     e80: 2d1c0062     	stp	s2, s0, [x3, #0xe0]
     e84: bd417be2     	ldr	s2, [sp, #0x178]
     e88: bd412be0     	ldr	s0, [sp, #0x128]
     e8c: 2d1d0062     	stp	s2, s0, [x3, #0xe8]
     e90: bd4063e2     	ldr	s2, [sp, #0x60]
     e94: bd4133e0     	ldr	s0, [sp, #0x130]
     e98: 2d1e0062     	stp	s2, s0, [x3, #0xf0]
     e9c: bd40e7e2     	ldr	s2, [sp, #0xe4]
     ea0: bd413be0     	ldr	s0, [sp, #0x138]
     ea4: 2d1f0062     	stp	s2, s0, [x3, #0xf8]
     ea8: bd417fe0     	ldr	s0, [sp, #0x17c]
     eac: bd010060     	str	s0, [x3, #0x100]
     eb0: bd412fe0     	ldr	s0, [sp, #0x12c]
     eb4: bd010460     	str	s0, [x3, #0x104]
     eb8: bd40e3e0     	ldr	s0, [sp, #0xe0]
     ebc: bd010860     	str	s0, [x3, #0x108]
     ec0: bd4137e0     	ldr	s0, [sp, #0x134]
     ec4: bd010c60     	str	s0, [x3, #0x10c]
     ec8: bd40ebe0     	ldr	s0, [sp, #0xe8]
     ecc: bd011060     	str	s0, [x3, #0x110]
     ed0: bd413fe0     	ldr	s0, [sp, #0x13c]
     ed4: bd011460     	str	s0, [x3, #0x114]
     ed8: bd4127e0     	ldr	s0, [sp, #0x124]
     edc: bd011860     	str	s0, [x3, #0x118]
     ee0: bd40efe0     	ldr	s0, [sp, #0xec]
     ee4: bd011c60     	str	s0, [x3, #0x11c]
     ee8: bd4173e0     	ldr	s0, [sp, #0x170]
     eec: bd012060     	str	s0, [x3, #0x120]
     ef0: bd41cbe0     	ldr	s0, [sp, #0x1c8]
     ef4: bd012460     	str	s0, [x3, #0x124]
     ef8: bd4057e0     	ldr	s0, [sp, #0x54]
     efc: bd012860     	str	s0, [x3, #0x128]
     f00: bd4163e0     	ldr	s0, [sp, #0x160]
     f04: bd012c60     	str	s0, [x3, #0x12c]
     f08: bd4167e0     	ldr	s0, [sp, #0x164]
     f0c: bd013060     	str	s0, [x3, #0x130]
     f10: bd416be0     	ldr	s0, [sp, #0x168]
     f14: bd013460     	str	s0, [x3, #0x134]
     f18: bd416fe0     	ldr	s0, [sp, #0x16c]
     f1c: bd013860     	str	s0, [x3, #0x138]
     f20: bd402be0     	ldr	s0, [sp, #0x28]
     f24: bd013c60     	str	s0, [x3, #0x13c]
     f28: 910743ff     	add	sp, sp, #0x1d0
     f2c: d65f03c0     	ret
