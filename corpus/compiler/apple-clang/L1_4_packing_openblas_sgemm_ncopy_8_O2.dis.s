
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_ncopy_8>:
       0: d10483ff     	sub	sp, sp, #0x120
       4: 6d083bef     	stp	d15, d14, [sp, #0x80]
       8: 6d0933ed     	stp	d13, d12, [sp, #0x90]
       c: 6d0a2beb     	stp	d11, d10, [sp, #0xa0]
      10: 6d0b23e9     	stp	d9, d8, [sp, #0xb0]
      14: f90063fd     	str	x29, [sp, #0xc0]
      18: a90d6ffc     	stp	x28, x27, [sp, #0xd0]
      1c: a90e67fa     	stp	x26, x25, [sp, #0xe0]
      20: a90f5ff8     	stp	x24, x23, [sp, #0xf0]
      24: a91057f6     	stp	x22, x21, [sp, #0x100]
      28: a9114ff4     	stp	x20, x19, [sp, #0x110]
      2c: 9343fc29     	asr	x9, x1, #3
      30: d37ef468     	lsl	x8, x3, #2
      34: f100053f     	cmp	x9, #0x1
      38: 5400238b     	b.lt	0x4a8 <sgemm_ncopy_8+0x4a8>
      3c: 8b030465     	add	x5, x3, x3, lsl #1
      40: d37be86a     	lsl	x10, x3, #5
      44: 9343fc0b     	asr	x11, x0, #3
      48: 8b030111     	add	x17, x8, x3
      4c: 9240080c     	and	x12, x0, #0x7
      50: d37cec72     	lsl	x18, x3, #4
      54: d37df0b0     	lsl	x16, x5, #3
      58: d37ef631     	lsl	x17, x17, #2
      5c: d37ef4a5     	lsl	x5, x5, #2
      60: d37df066     	lsl	x6, x3, #3
      64: 927f040d     	and	x13, x0, #0x6
      68: d1000d8e     	sub	x14, x12, #0x3
      6c: d100158f     	sub	x15, x12, #0x5
      70: d1001d87     	sub	x7, x12, #0x7
      74: cb080153     	sub	x19, x10, x8
      78: 91000574     	add	x20, x11, #0x1
      7c: 14000005     	b	0x90 <sgemm_ncopy_8+0x90>
      80: 91008084     	add	x4, x4, #0x20
      84: f1000529     	subs	x9, x9, #0x1
      88: 8b0a0042     	add	x2, x2, x10
      8c: 540020ed     	b.le	0x4a8 <sgemm_ncopy_8+0x4a8>
      90: f100057f     	cmp	x11, #0x1
      94: 5400120b     	b.lt	0x2d4 <sgemm_ncopy_8+0x2d4>
      98: aa1403f6     	mov	x22, x20
      9c: aa0203f5     	mov	x21, x2
      a0: 8b0802b7     	add	x23, x21, x8
      a4: 2d426ab4     	ldp	s20, s26, [x21, #0x10]
      a8: 2d4002e1     	ldp	s1, s0, [x23]
      ac: 8b0802f8     	add	x24, x23, x8
      b0: 8b080319     	add	x25, x24, x8
      b4: 2d421b05     	ldp	s5, s6, [x24, #0x10]
      b8: 2d432ebe     	ldp	s30, s11, [x21, #0x18]
      bc: d10006d6     	sub	x22, x22, #0x1
      c0: bd005be1     	str	s1, [sp, #0x58]
      c4: 2d410ae1     	ldp	s1, s2, [x23, #0x8]
      c8: bd0067e0     	str	s0, [sp, #0x64]
      cc: f10006df     	cmp	x22, #0x1
      d0: bd006fe1     	str	s1, [sp, #0x6c]
      d4: 2d420ee1     	ldp	s1, s3, [x23, #0x10]
      d8: 2d0e87e2     	stp	s2, s1, [sp, #0x74]
      dc: 2d4302e1     	ldp	s1, s0, [x23, #0x18]
      e0: 8b080337     	add	x23, x25, x8
      e4: 2d4022fb     	ldp	s27, s8, [x23]
      e8: 2d1903e3     	stp	s3, s0, [sp, #0xc8]
      ec: 2d430307     	ldp	s7, s0, [x24, #0x18]
      f0: bd007fe1     	str	s1, [sp, #0x7c]
      f4: 2d400b01     	ldp	s1, s2, [x24]
      f8: 2d411303     	ldp	s3, s4, [x24, #0x8]
      fc: 8b0802f8     	add	x24, x23, x8
     100: bd0073e0     	str	s0, [sp, #0x70]
     104: bd400b20     	ldr	s0, [x25, #0x8]
     108: bd006be7     	str	s7, [sp, #0x68]
     10c: 2d401f2d     	ldp	s13, s7, [x25]
     110: 2d0387e0     	stp	s0, s1, [sp, #0x1c]
     114: 2d418321     	ldp	s1, s0, [x25, #0xc]
     118: 2d405710     	ldp	s16, s21, [x24]
     11c: 2d417f19     	ldp	s25, s31, [x24, #0x8]
     120: 2d060be1     	stp	s1, s2, [sp, #0x30]
     124: 2d078fe0     	stp	s0, s3, [sp, #0x3c]
     128: 2d428321     	ldp	s1, s0, [x25, #0x14]
     12c: 2d0a17e0     	stp	s0, s5, [sp, #0x50]
     130: bd401f20     	ldr	s0, [x25, #0x1c]
     134: 8b080319     	add	x25, x24, x8
     138: 2d0913e1     	stp	s1, s4, [sp, #0x48]
     13c: 2d420ae1     	ldp	s1, s2, [x23, #0x10]
     140: 2d0b9be0     	stp	s0, s6, [sp, #0x5c]
     144: 2d4102ec     	ldp	s12, s0, [x23, #0x8]
     148: 2d404b26     	ldp	s6, s18, [x25]
     14c: 2d416336     	ldp	s22, s24, [x25, #0x8]
     150: 2d019fe0     	stp	s0, s7, [sp, #0xc]
     154: 2d4302e3     	ldp	s3, s0, [x23, #0x18]
     158: 8b080337     	add	x23, x25, x8
     15c: 2d422b3d     	ldp	s29, s10, [x25, #0x10]
     160: 2d4146a5     	ldp	s5, s17, [x21, #0x8]
     164: bd0047e0     	str	s0, [sp, #0x44]
     168: 2d420309     	ldp	s9, s0, [x24, #0x10]
     16c: bd003be3     	str	s3, [sp, #0x38]
     170: 2d411ee4     	ldp	s4, s7, [x23, #0x8]
     174: 2d425ef3     	ldp	s19, s23, [x23, #0x10]
     178: bd0007e0     	str	s0, [sp, #0x4]
     17c: 2d430303     	ldp	s3, s0, [x24, #0x18]
     180: 2d433afc     	ldp	s28, s14, [x23, #0x18]
     184: 2d050be0     	stp	s0, s2, [sp, #0x28]
     188: 2d43032f     	ldp	s15, s0, [x25, #0x18]
     18c: 2d0287e3     	stp	s3, s1, [sp, #0x14]
     190: 2d400ea1     	ldp	s1, s3, [x21]
     194: bd000bee     	str	s14, [sp, #0x8]
     198: 910082b5     	add	x21, x21, #0x20
     19c: bd0027e0     	str	s0, [sp, #0x24]
     1a0: 2d400ae0     	ldp	s0, s2, [x23]
     1a4: bd000081     	str	s1, [x4]
     1a8: bd405be1     	ldr	s1, [sp, #0x58]
     1ac: 2d02409b     	stp	s27, s16, [x4, #0x10]
     1b0: bd000481     	str	s1, [x4, #0x4]
     1b4: bd4023e1     	ldr	s1, [sp, #0x20]
     1b8: 2d030086     	stp	s6, s0, [x4, #0x18]
     1bc: bd4067e0     	ldr	s0, [sp, #0x64]
     1c0: 2d013481     	stp	s1, s13, [x4, #0x8]
     1c4: bd4037e1     	ldr	s1, [sp, #0x34]
     1c8: 2d040083     	stp	s3, s0, [x4, #0x20]
     1cc: bd4013e0     	ldr	s0, [sp, #0x10]
     1d0: 2d070892     	stp	s18, s2, [x4, #0x38]
     1d4: 2d448be3     	ldp	s3, s2, [sp, #0x24]
     1d8: 2d050081     	stp	s1, s0, [x4, #0x28]
     1dc: bd406fe0     	ldr	s0, [sp, #0x6c]
     1e0: bd4043e1     	ldr	s1, [sp, #0x40]
     1e4: 2d065488     	stp	s8, s21, [x4, #0x30]
     1e8: 2d080085     	stp	s5, s0, [x4, #0x40]
     1ec: bd401fe0     	ldr	s0, [sp, #0x1c]
     1f0: 2d0a648c     	stp	s12, s25, [x4, #0x50]
     1f4: 2d090081     	stp	s1, s0, [x4, #0x48]
     1f8: bd4077e0     	ldr	s0, [sp, #0x74]
     1fc: bd404fe1     	ldr	s1, [sp, #0x4c]
     200: 2d0b1096     	stp	s22, s4, [x4, #0x58]
     204: 2d0c0091     	stp	s17, s0, [x4, #0x60]
     208: bd4033e0     	ldr	s0, [sp, #0x30]
     20c: 2d0f1c98     	stp	s24, s7, [x4, #0x78]
     210: 2d0d0081     	stp	s1, s0, [x4, #0x68]
     214: bd400fe0     	ldr	s0, [sp, #0xc]
     218: bd4057e1     	ldr	s1, [sp, #0x54]
     21c: 2d134c9d     	stp	s29, s19, [x4, #0x98]
     220: 2d0e7c80     	stp	s0, s31, [x4, #0x70]
     224: bd407be0     	ldr	s0, [sp, #0x78]
     228: 2d175c8a     	stp	s10, s23, [x4, #0xb8]
     22c: 2d100094     	stp	s20, s0, [x4, #0x80]
     230: bd403fe0     	ldr	s0, [sp, #0x3c]
     234: 2d1b708f     	stp	s15, s28, [x4, #0xd8]
     238: 2d110081     	stp	s1, s0, [x4, #0x88]
     23c: bd401be0     	ldr	s0, [sp, #0x18]
     240: bd4063e1     	ldr	s1, [sp, #0x60]
     244: 2d122480     	stp	s0, s9, [x4, #0x90]
     248: bd40cbe0     	ldr	s0, [sp, #0xc8]
     24c: 2d14009a     	stp	s26, s0, [x4, #0xa0]
     250: bd404be0     	ldr	s0, [sp, #0x48]
     254: 2d150081     	stp	s1, s0, [x4, #0xa8]
     258: bd402fe1     	ldr	s1, [sp, #0x2c]
     25c: bd4007e0     	ldr	s0, [sp, #0x4]
     260: 2d160081     	stp	s1, s0, [x4, #0xb0]
     264: bd407fe0     	ldr	s0, [sp, #0x7c]
     268: bd406be1     	ldr	s1, [sp, #0x68]
     26c: 2d18009e     	stp	s30, s0, [x4, #0xc0]
     270: bd4053e0     	ldr	s0, [sp, #0x50]
     274: 2d190081     	stp	s1, s0, [x4, #0xc8]
     278: bd403be1     	ldr	s1, [sp, #0x38]
     27c: bd4017e0     	ldr	s0, [sp, #0x14]
     280: 2d1a0081     	stp	s1, s0, [x4, #0xd0]
     284: bd40cfe0     	ldr	s0, [sp, #0xcc]
     288: bd4073e1     	ldr	s1, [sp, #0x70]
     28c: 2d1c008b     	stp	s11, s0, [x4, #0xe0]
     290: bd405fe0     	ldr	s0, [sp, #0x5c]
     294: 2d1d0081     	stp	s1, s0, [x4, #0xe8]
     298: bd4047e1     	ldr	s1, [sp, #0x44]
     29c: bd400be0     	ldr	s0, [sp, #0x8]
     2a0: 2d1e0881     	stp	s1, s2, [x4, #0xf0]
     2a4: 2d1f0083     	stp	s3, s0, [x4, #0xf8]
     2a8: 91040084     	add	x4, x4, #0x100
     2ac: 54ffefa8     	b.hi	0xa0 <sgemm_ncopy_8+0xa0>
     2b0: 8b1302b6     	add	x22, x21, x19
     2b4: 8b1002b7     	add	x23, x21, x16
     2b8: 8b1102b8     	add	x24, x21, x17
     2bc: 8b1202b9     	add	x25, x21, x18
     2c0: 8b0502ba     	add	x26, x21, x5
     2c4: 8b0602bb     	add	x27, x21, x6
     2c8: 8b0802bc     	add	x28, x21, x8
     2cc: b500016c     	cbnz	x12, 0x2f8 <sgemm_ncopy_8+0x2f8>
     2d0: 17ffff6d     	b	0x84 <sgemm_ncopy_8+0x84>
     2d4: 8b08005c     	add	x28, x2, x8
     2d8: aa0203f5     	mov	x21, x2
     2dc: 8b08039b     	add	x27, x28, x8
     2e0: 8b08037a     	add	x26, x27, x8
     2e4: 8b080359     	add	x25, x26, x8
     2e8: 8b080338     	add	x24, x25, x8
     2ec: 8b080317     	add	x23, x24, x8
     2f0: 8b0802f6     	add	x22, x23, x8
     2f4: b4ffec8c     	cbz	x12, 0x84 <sgemm_ncopy_8+0x84>
     2f8: bd4002a0     	ldr	s0, [x21]
     2fc: bd400381     	ldr	s1, [x28]
     300: f100059f     	cmp	x12, #0x1
     304: bd400362     	ldr	s2, [x27]
     308: bd400343     	ldr	s3, [x26]
     30c: bd400324     	ldr	s4, [x25]
     310: bd400305     	ldr	s5, [x24]
     314: bd4002e6     	ldr	s6, [x23]
     318: bd4002c7     	ldr	s7, [x22]
     31c: 2d000480     	stp	s0, s1, [x4]
     320: 2d010c82     	stp	s2, s3, [x4, #0x8]
     324: 2d021484     	stp	s4, s5, [x4, #0x10]
     328: 2d031c86     	stp	s6, s7, [x4, #0x18]
     32c: 54ffeaa0     	b.eq	0x80 <sgemm_ncopy_8+0x80>
     330: bd4006a0     	ldr	s0, [x21, #0x4]
     334: bd400781     	ldr	s1, [x28, #0x4]
     338: b1000ddf     	cmn	x14, #0x3
     33c: bd400762     	ldr	s2, [x27, #0x4]
     340: bd400743     	ldr	s3, [x26, #0x4]
     344: bd400724     	ldr	s4, [x25, #0x4]
     348: bd400705     	ldr	s5, [x24, #0x4]
     34c: bd4006e6     	ldr	s6, [x23, #0x4]
     350: bd4006c7     	ldr	s7, [x22, #0x4]
     354: 2d040480     	stp	s0, s1, [x4, #0x20]
     358: 2d050c82     	stp	s2, s3, [x4, #0x28]
     35c: 2d061484     	stp	s4, s5, [x4, #0x30]
     360: 2d071c86     	stp	s6, s7, [x4, #0x38]
     364: 54000228     	b.hi	0x3a8 <sgemm_ncopy_8+0x3a8>
     368: bd400aa0     	ldr	s0, [x21, #0x8]
     36c: bd400b81     	ldr	s1, [x28, #0x8]
     370: f10009bf     	cmp	x13, #0x2
     374: bd400b62     	ldr	s2, [x27, #0x8]
     378: bd400b43     	ldr	s3, [x26, #0x8]
     37c: bd400b24     	ldr	s4, [x25, #0x8]
     380: bd400b05     	ldr	s5, [x24, #0x8]
     384: bd400ae6     	ldr	s6, [x23, #0x8]
     388: bd400ac7     	ldr	s7, [x22, #0x8]
     38c: 2d080480     	stp	s0, s1, [x4, #0x40]
     390: 2d090c82     	stp	s2, s3, [x4, #0x48]
     394: 2d0a1484     	stp	s4, s5, [x4, #0x50]
     398: 2d0b1c86     	stp	s6, s7, [x4, #0x58]
     39c: 540000a1     	b.ne	0x3b0 <sgemm_ncopy_8+0x3b0>
     3a0: 91018084     	add	x4, x4, #0x60
     3a4: 17ffff38     	b	0x84 <sgemm_ncopy_8+0x84>
     3a8: 91010084     	add	x4, x4, #0x40
     3ac: 17ffff36     	b	0x84 <sgemm_ncopy_8+0x84>
     3b0: bd400ea0     	ldr	s0, [x21, #0xc]
     3b4: bd400f81     	ldr	s1, [x28, #0xc]
     3b8: b1000dff     	cmn	x15, #0x3
     3bc: bd400f62     	ldr	s2, [x27, #0xc]
     3c0: bd400f43     	ldr	s3, [x26, #0xc]
     3c4: bd400f24     	ldr	s4, [x25, #0xc]
     3c8: bd400f05     	ldr	s5, [x24, #0xc]
     3cc: bd400ee6     	ldr	s6, [x23, #0xc]
     3d0: bd400ec7     	ldr	s7, [x22, #0xc]
     3d4: 2d0c0480     	stp	s0, s1, [x4, #0x60]
     3d8: 2d0d0c82     	stp	s2, s3, [x4, #0x68]
     3dc: 2d0e1484     	stp	s4, s5, [x4, #0x70]
     3e0: 2d0f1c86     	stp	s6, s7, [x4, #0x78]
     3e4: 54000228     	b.hi	0x428 <sgemm_ncopy_8+0x428>
     3e8: bd4012a0     	ldr	s0, [x21, #0x10]
     3ec: bd401381     	ldr	s1, [x28, #0x10]
     3f0: f10011bf     	cmp	x13, #0x4
     3f4: bd401362     	ldr	s2, [x27, #0x10]
     3f8: bd401343     	ldr	s3, [x26, #0x10]
     3fc: bd401324     	ldr	s4, [x25, #0x10]
     400: bd401305     	ldr	s5, [x24, #0x10]
     404: bd4012e6     	ldr	s6, [x23, #0x10]
     408: bd4012c7     	ldr	s7, [x22, #0x10]
     40c: 2d100480     	stp	s0, s1, [x4, #0x80]
     410: 2d110c82     	stp	s2, s3, [x4, #0x88]
     414: 2d121484     	stp	s4, s5, [x4, #0x90]
     418: 2d131c86     	stp	s6, s7, [x4, #0x98]
     41c: 540000a1     	b.ne	0x430 <sgemm_ncopy_8+0x430>
     420: 91028084     	add	x4, x4, #0xa0
     424: 17ffff18     	b	0x84 <sgemm_ncopy_8+0x84>
     428: 91020084     	add	x4, x4, #0x80
     42c: 17ffff16     	b	0x84 <sgemm_ncopy_8+0x84>
     430: bd4016a0     	ldr	s0, [x21, #0x14]
     434: bd401781     	ldr	s1, [x28, #0x14]
     438: b1000cff     	cmn	x7, #0x3
     43c: bd401762     	ldr	s2, [x27, #0x14]
     440: bd401743     	ldr	s3, [x26, #0x14]
     444: bd401724     	ldr	s4, [x25, #0x14]
     448: bd401705     	ldr	s5, [x24, #0x14]
     44c: bd4016e6     	ldr	s6, [x23, #0x14]
     450: bd4016c7     	ldr	s7, [x22, #0x14]
     454: 2d140480     	stp	s0, s1, [x4, #0xa0]
     458: 2d150c82     	stp	s2, s3, [x4, #0xa8]
     45c: 2d161484     	stp	s4, s5, [x4, #0xb0]
     460: 2d171c86     	stp	s6, s7, [x4, #0xb8]
     464: 540001e8     	b.hi	0x4a0 <sgemm_ncopy_8+0x4a0>
     468: bd401aa0     	ldr	s0, [x21, #0x18]
     46c: bd401b81     	ldr	s1, [x28, #0x18]
     470: bd401b62     	ldr	s2, [x27, #0x18]
     474: bd401b43     	ldr	s3, [x26, #0x18]
     478: bd401b24     	ldr	s4, [x25, #0x18]
     47c: bd401b05     	ldr	s5, [x24, #0x18]
     480: bd401ae6     	ldr	s6, [x23, #0x18]
     484: bd401ac7     	ldr	s7, [x22, #0x18]
     488: 2d180480     	stp	s0, s1, [x4, #0xc0]
     48c: 2d190c82     	stp	s2, s3, [x4, #0xc8]
     490: 2d1a1484     	stp	s4, s5, [x4, #0xd0]
     494: 2d1b1c86     	stp	s6, s7, [x4, #0xd8]
     498: 91038084     	add	x4, x4, #0xe0
     49c: 17fffefa     	b	0x84 <sgemm_ncopy_8+0x84>
     4a0: 91030084     	add	x4, x4, #0xc0
     4a4: 17fffef8     	b	0x84 <sgemm_ncopy_8+0x84>
     4a8: 37100081     	tbnz	w1, #0x2, 0x4b8 <sgemm_ncopy_8+0x4b8>
     4ac: aa0203e9     	mov	x9, x2
     4b0: 36080761     	tbz	w1, #0x1, 0x59c <sgemm_ncopy_8+0x59c>
     4b4: 14000040     	b	0x5b4 <sgemm_ncopy_8+0x5b4>
     4b8: 9342fc0d     	asr	x13, x0, #2
     4bc: 8b08004b     	add	x11, x2, x8
     4c0: 8b031049     	add	x9, x2, x3, lsl #4
     4c4: 8b08016a     	add	x10, x11, x8
     4c8: f10005bf     	cmp	x13, #0x1
     4cc: 8b08014c     	add	x12, x10, x8
     4d0: 540002ab     	b.lt	0x524 <sgemm_ncopy_8+0x524>
     4d4: 910005ad     	add	x13, x13, #0x1
     4d8: 8b08004e     	add	x14, x2, x8
     4dc: d10005ad     	sub	x13, x13, #0x1
     4e0: 9100416b     	add	x11, x11, #0x10
     4e4: 8b0801cf     	add	x15, x14, x8
     4e8: 6d4015c1     	ldp	d1, d5, [x14]
     4ec: 8b0801f0     	add	x16, x15, x8
     4f0: 6d4019e2     	ldp	d2, d6, [x15]
     4f4: 6cc11040     	ldp	d0, d4, [x2], #0x10
     4f8: 6d401e03     	ldp	d3, d7, [x16]
     4fc: 9101008f     	add	x15, x4, #0x40
     500: aa0c03ee     	mov	x14, x12
     504: 9100414a     	add	x10, x10, #0x10
     508: f10005bf     	cmp	x13, #0x1
     50c: 9100420c     	add	x12, x16, #0x10
     510: 0c9f0880     	st4	{ v0.2s, v1.2s, v2.2s, v3.2s }, [x4], #32
     514: 0c000884     	st4	{ v4.2s, v5.2s, v6.2s, v7.2s }, [x4]
     518: aa0f03e4     	mov	x4, x15
     51c: 54fffde8     	b.hi	0x4d8 <sgemm_ncopy_8+0x4d8>
     520: 910041cc     	add	x12, x14, #0x10
     524: f240040d     	ands	x13, x0, #0x3
     528: 54000380     	b.eq	0x598 <sgemm_ncopy_8+0x598>
     52c: bd400040     	ldr	s0, [x2]
     530: bd400161     	ldr	s1, [x11]
     534: f10005bf     	cmp	x13, #0x1
     538: bd400142     	ldr	s2, [x10]
     53c: bd400183     	ldr	s3, [x12]
     540: 2d000480     	stp	s0, s1, [x4]
     544: 2d010c82     	stp	s2, s3, [x4, #0x8]
     548: 54000081     	b.ne	0x558 <sgemm_ncopy_8+0x558>
     54c: 91004084     	add	x4, x4, #0x10
     550: 36080261     	tbz	w1, #0x1, 0x59c <sgemm_ncopy_8+0x59c>
     554: 14000018     	b	0x5b4 <sgemm_ncopy_8+0x5b4>
     558: bd400440     	ldr	s0, [x2, #0x4]
     55c: bd400561     	ldr	s1, [x11, #0x4]
     560: d1000dad     	sub	x13, x13, #0x3
     564: bd400542     	ldr	s2, [x10, #0x4]
     568: bd400583     	ldr	s3, [x12, #0x4]
     56c: b1000dbf     	cmn	x13, #0x3
     570: 2d020480     	stp	s0, s1, [x4, #0x10]
     574: 2d030c82     	stp	s2, s3, [x4, #0x18]
     578: 540001a8     	b.hi	0x5ac <sgemm_ncopy_8+0x5ac>
     57c: bd400840     	ldr	s0, [x2, #0x8]
     580: bd400961     	ldr	s1, [x11, #0x8]
     584: bd400942     	ldr	s2, [x10, #0x8]
     588: bd400983     	ldr	s3, [x12, #0x8]
     58c: 2d040480     	stp	s0, s1, [x4, #0x20]
     590: 2d050c82     	stp	s2, s3, [x4, #0x28]
     594: 9100c084     	add	x4, x4, #0x30
     598: 370800e1     	tbnz	w1, #0x1, 0x5b4 <sgemm_ncopy_8+0x5b4>
     59c: aa0903ea     	mov	x10, x9
     5a0: f100041f     	cmp	x0, #0x1
     5a4: 5400046a     	b.ge	0x630 <sgemm_ncopy_8+0x630>
     5a8: 14000042     	b	0x6b0 <sgemm_ncopy_8+0x6b0>
     5ac: 91008084     	add	x4, x4, #0x20
     5b0: 360fff61     	tbz	w1, #0x1, 0x59c <sgemm_ncopy_8+0x59c>
     5b4: 9341fc0e     	asr	x14, x0, #1
     5b8: 8b03092b     	add	x11, x9, x3, lsl #2
     5bc: 8b030d2a     	add	x10, x9, x3, lsl #3
     5c0: f10005df     	cmp	x14, #0x1
     5c4: 540001cb     	b.lt	0x5fc <sgemm_ncopy_8+0x5fc>
     5c8: f10021df     	cmp	x14, #0x8
     5cc: 540008c2     	b.hs	0x6e4 <sgemm_ncopy_8+0x6e4>
     5d0: aa0403ec     	mov	x12, x4
     5d4: aa0903ed     	mov	x13, x9
     5d8: aa0e03ef     	mov	x15, x14
     5dc: 910005e8     	add	x8, x15, #0x1
     5e0: fc4085a0     	ldr	d0, [x13], #0x8
     5e4: d1000508     	sub	x8, x8, #0x1
     5e8: fc408561     	ldr	d1, [x11], #0x8
     5ec: f100051f     	cmp	x8, #0x1
     5f0: 0c9f8980     	st2	{ v0.2s, v1.2s }, [x12], #16
     5f4: 54ffff68     	b.hi	0x5e0 <sgemm_ncopy_8+0x5e0>
     5f8: 14000003     	b	0x604 <sgemm_ncopy_8+0x604>
     5fc: aa0403ec     	mov	x12, x4
     600: aa0903ed     	mov	x13, x9
     604: 370000a0     	tbnz	w0, #0x0, 0x618 <sgemm_ncopy_8+0x618>
     608: aa0c03e4     	mov	x4, x12
     60c: f100041f     	cmp	x0, #0x1
     610: 5400010a     	b.ge	0x630 <sgemm_ncopy_8+0x630>
     614: 14000027     	b	0x6b0 <sgemm_ncopy_8+0x6b0>
     618: bd4001a0     	ldr	s0, [x13]
     61c: bd400161     	ldr	s1, [x11]
     620: 91002184     	add	x4, x12, #0x8
     624: 2d000580     	stp	s0, s1, [x12]
     628: f100041f     	cmp	x0, #0x1
     62c: 5400042b     	b.lt	0x6b0 <sgemm_ncopy_8+0x6b0>
     630: 36000401     	tbz	w1, #0x0, 0x6b0 <sgemm_ncopy_8+0x6b0>
     634: f100201f     	cmp	x0, #0x8
     638: 540002a3     	b.lo	0x68c <sgemm_ncopy_8+0x68c>
     63c: cb0a0088     	sub	x8, x4, x10
     640: f100811f     	cmp	x8, #0x20
     644: 54000243     	b.lo	0x68c <sgemm_ncopy_8+0x68c>
     648: 927dec0c     	and	x12, x0, #0x7ffffffffffffff8
     64c: 9240080b     	and	x11, x0, #0x7
     650: 9100408d     	add	x13, x4, #0x10
     654: d37ef589     	lsl	x9, x12, #2
     658: aa0c03ee     	mov	x14, x12
     65c: 8b090088     	add	x8, x4, x9
     660: 8b090149     	add	x9, x10, x9
     664: 9100414a     	add	x10, x10, #0x10
     668: ad7f8540     	ldp	q0, q1, [x10, #-0x10]
     66c: f10021ce     	subs	x14, x14, #0x8
     670: 9100814a     	add	x10, x10, #0x20
     674: ad3f85a0     	stp	q0, q1, [x13, #-0x10]
     678: 910081ad     	add	x13, x13, #0x20
     67c: 54ffff61     	b.ne	0x668 <sgemm_ncopy_8+0x668>
     680: eb00019f     	cmp	x12, x0
     684: 540000a1     	b.ne	0x698 <sgemm_ncopy_8+0x698>
     688: 1400000a     	b	0x6b0 <sgemm_ncopy_8+0x6b0>
     68c: aa0403e8     	mov	x8, x4
     690: aa0a03e9     	mov	x9, x10
     694: aa0003eb     	mov	x11, x0
     698: 9100056a     	add	x10, x11, #0x1
     69c: bc404520     	ldr	s0, [x9], #0x4
     6a0: d100054a     	sub	x10, x10, #0x1
     6a4: f100055f     	cmp	x10, #0x1
     6a8: bc004500     	str	s0, [x8], #0x4
     6ac: 54ffff88     	b.hi	0x69c <sgemm_ncopy_8+0x69c>
     6b0: a9514ff4     	ldp	x20, x19, [sp, #0x110]
     6b4: 2a1f03e0     	mov	w0, wzr
     6b8: a95057f6     	ldp	x22, x21, [sp, #0x100]
     6bc: f94063fd     	ldr	x29, [sp, #0xc0]
     6c0: a94f5ff8     	ldp	x24, x23, [sp, #0xf0]
     6c4: a94e67fa     	ldp	x26, x25, [sp, #0xe0]
     6c8: a94d6ffc     	ldp	x28, x27, [sp, #0xd0]
     6cc: 6d4b23e9     	ldp	d9, d8, [sp, #0xb0]
     6d0: 6d4a2beb     	ldp	d11, d10, [sp, #0xa0]
     6d4: 6d4933ed     	ldp	d13, d12, [sp, #0x90]
     6d8: 6d483bef     	ldp	d15, d14, [sp, #0x80]
     6dc: 910483ff     	add	sp, sp, #0x120
     6e0: d65f03c0     	ret
     6e4: d37df1cc     	lsl	x12, x14, #3
     6e8: 8b0e108d     	add	x13, x4, x14, lsl #4
     6ec: 8b0c012f     	add	x15, x9, x12
     6f0: 8b03098c     	add	x12, x12, x3, lsl #2
     6f4: eb0f009f     	cmp	x4, x15
     6f8: fa4d3122     	ccmp	x9, x13, #0x2, lo
     6fc: 8b0c012f     	add	x15, x9, x12
     700: 1a9f27ec     	cset	w12, lo
     704: eb0d017f     	cmp	x11, x13
     708: fa4f3082     	ccmp	x4, x15, #0x2, lo
     70c: 54fff623     	b.lo	0x5d0 <sgemm_ncopy_8+0x5d0>
     710: 3707f60c     	tbnz	w12, #0x0, 0x5d0 <sgemm_ncopy_8+0x5d0>
     714: 927dedd0     	and	x16, x14, #0x7ffffffffffffff8
     718: d3410c0f     	ubfx	x15, x0, #1, #3
     71c: 91010091     	add	x17, x4, #0x40
     720: d37df20d     	lsl	x13, x16, #3
     724: 8b10108c     	add	x12, x4, x16, lsl #4
     728: aa1003f2     	mov	x18, x16
     72c: 8b0d016b     	add	x11, x11, x13
     730: 8b0d012d     	add	x13, x9, x13
     734: 8b080122     	add	x2, x9, x8
     738: ad400923     	ldp	q3, q2, [x9]
     73c: ad400041     	ldp	q1, q0, [x2]
     740: f1002252     	subs	x18, x18, #0x8
     744: ad414051     	ldp	q17, q16, [x2, #0x20]
     748: d1010222     	sub	x2, x17, #0x40
     74c: 4e801825     	uzp1	v5.4s, v1.4s, v0.4s
     750: 4e821864     	uzp1	v4.4s, v3.4s, v2.4s
     754: 4e901a33     	uzp1	v19.4s, v17.4s, v16.4s
     758: 4e805827     	uzp2	v7.4s, v1.4s, v0.4s
     75c: ad410121     	ldp	q1, q0, [x9, #0x20]
     760: 4e825866     	uzp2	v6.4s, v3.4s, v2.4s
     764: 91010129     	add	x9, x9, #0x40
     768: 4e801832     	uzp1	v18.4s, v1.4s, v0.4s
     76c: 4e905a35     	uzp2	v21.4s, v17.4s, v16.4s
     770: 4e805834     	uzp2	v20.4s, v1.4s, v0.4s
     774: 4c000844     	st4	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x2]
     778: 4c000a32     	st4	{ v18.4s, v19.4s, v20.4s, v21.4s }, [x17]
     77c: 91020231     	add	x17, x17, #0x80
     780: 54fffda1     	b.ne	0x734 <sgemm_ncopy_8+0x734>
     784: eb1001df     	cmp	x14, x16
     788: 54fff2a1     	b.ne	0x5dc <sgemm_ncopy_8+0x5dc>
     78c: 17ffff9e     	b	0x604 <sgemm_ncopy_8+0x604>
