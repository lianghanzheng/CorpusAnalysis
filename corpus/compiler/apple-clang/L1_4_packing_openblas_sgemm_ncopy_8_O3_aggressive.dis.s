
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
      38: 5400236b     	b.lt	0x4a4 <sgemm_ncopy_8+0x4a4>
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
      8c: 540020cd     	b.le	0x4a4 <sgemm_ncopy_8+0x4a4>
      90: f100057f     	cmp	x11, #0x1
      94: 540011eb     	b.lt	0x2d0 <sgemm_ncopy_8+0x2d0>
      98: aa1403f6     	mov	x22, x20
      9c: aa0203f5     	mov	x21, x2
      a0: 8b0802b7     	add	x23, x21, x8
      a4: 2d426ab4     	ldp	s20, s26, [x21, #0x10]
      a8: 2d4002e1     	ldp	s1, s0, [x23]
      ac: 8b0802f8     	add	x24, x23, x8
      b0: 8b080319     	add	x25, x24, x8
      b4: 2d421704     	ldp	s4, s5, [x24, #0x10]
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
      ec: 2d430306     	ldp	s6, s0, [x24, #0x18]
      f0: bd007fe1     	str	s1, [sp, #0x7c]
      f4: 2d400b01     	ldp	s1, s2, [x24]
      f8: bd0073e0     	str	s0, [sp, #0x70]
      fc: 2d410327     	ldp	s7, s0, [x25, #0x8]
     100: bd0027e1     	str	s1, [sp, #0x24]
     104: 2d410f01     	ldp	s1, s3, [x24, #0x8]
     108: bd006be6     	str	s6, [sp, #0x68]
     10c: 2d401b2d     	ldp	s13, s6, [x25]
     110: 2d060be0     	stp	s0, s2, [sp, #0x30]
     114: 2d420322     	ldp	s2, s0, [x25, #0x10]
     118: 8b0802f8     	add	x24, x23, x8
     11c: 2d405710     	ldp	s16, s21, [x24]
     120: 2d0787e2     	stp	s2, s1, [sp, #0x3c]
     124: 2d417f19     	ldp	s25, s31, [x24, #0x8]
     128: 2d090fe0     	stp	s0, s3, [sp, #0x48]
     12c: 2d430321     	ldp	s1, s0, [x25, #0x18]
     130: 8b080319     	add	x25, x24, x8
     134: 2d416336     	ldp	s22, s24, [x25, #0x8]
     138: 2d0a13e1     	stp	s1, s4, [sp, #0x50]
     13c: 2d420ae1     	ldp	s1, s2, [x23, #0x10]
     140: 2d0b97e0     	stp	s0, s5, [sp, #0x5c]
     144: 2d4102ec     	ldp	s12, s0, [x23, #0x8]
     148: 2d422b3d     	ldp	s29, s10, [x25, #0x10]
     14c: 2d031fe1     	stp	s1, s7, [sp, #0x18]
     150: 2d4146a5     	ldp	s5, s17, [x21, #0x8]
     154: 2d019be0     	stp	s0, s6, [sp, #0xc]
     158: 2d4302e1     	ldp	s1, s0, [x23, #0x18]
     15c: 8b080337     	add	x23, x25, x8
     160: 2d404b26     	ldp	s6, s18, [x25]
     164: 2d411ee4     	ldp	s4, s7, [x23, #0x8]
     168: bd0047e0     	str	s0, [sp, #0x44]
     16c: 2d420309     	ldp	s9, s0, [x24, #0x10]
     170: bd003be1     	str	s1, [sp, #0x38]
     174: 2d425ef3     	ldp	s19, s23, [x23, #0x10]
     178: 2d433afc     	ldp	s28, s14, [x23, #0x18]
     17c: 2d00bbe0     	stp	s0, s14, [sp, #0x4]
     180: 2d430301     	ldp	s1, s0, [x24, #0x18]
     184: 2d050be0     	stp	s0, s2, [sp, #0x28]
     188: 2d43032f     	ldp	s15, s0, [x25, #0x18]
     18c: bd0017e1     	str	s1, [sp, #0x14]
     190: 2cc40ea1     	ldp	s1, s3, [x21], #0x20
     194: bd0023e0     	str	s0, [sp, #0x20]
     198: 2d400ae0     	ldp	s0, s2, [x23]
     19c: bd000081     	str	s1, [x4]
     1a0: bd405be1     	ldr	s1, [sp, #0x58]
     1a4: 2d02409b     	stp	s27, s16, [x4, #0x10]
     1a8: bd000481     	str	s1, [x4, #0x4]
     1ac: bd4027e1     	ldr	s1, [sp, #0x24]
     1b0: 2d030086     	stp	s6, s0, [x4, #0x18]
     1b4: bd4067e0     	ldr	s0, [sp, #0x64]
     1b8: 2d013481     	stp	s1, s13, [x4, #0x8]
     1bc: bd4037e1     	ldr	s1, [sp, #0x34]
     1c0: 2d040083     	stp	s3, s0, [x4, #0x20]
     1c4: bd4013e0     	ldr	s0, [sp, #0x10]
     1c8: 2d065488     	stp	s8, s21, [x4, #0x30]
     1cc: 2d050081     	stp	s1, s0, [x4, #0x28]
     1d0: bd406fe0     	ldr	s0, [sp, #0x6c]
     1d4: bd4043e1     	ldr	s1, [sp, #0x40]
     1d8: 2d070892     	stp	s18, s2, [x4, #0x38]
     1dc: 2d080085     	stp	s5, s0, [x4, #0x40]
     1e0: bd401fe0     	ldr	s0, [sp, #0x1c]
     1e4: 2d0a648c     	stp	s12, s25, [x4, #0x50]
     1e8: 2d090081     	stp	s1, s0, [x4, #0x48]
     1ec: bd4077e0     	ldr	s0, [sp, #0x74]
     1f0: bd404fe1     	ldr	s1, [sp, #0x4c]
     1f4: 2d0b1096     	stp	s22, s4, [x4, #0x58]
     1f8: 2d0c0091     	stp	s17, s0, [x4, #0x60]
     1fc: bd4033e0     	ldr	s0, [sp, #0x30]
     200: 2d0f1c98     	stp	s24, s7, [x4, #0x78]
     204: 2d0d0081     	stp	s1, s0, [x4, #0x68]
     208: bd400fe0     	ldr	s0, [sp, #0xc]
     20c: bd4057e1     	ldr	s1, [sp, #0x54]
     210: 2d134c9d     	stp	s29, s19, [x4, #0x98]
     214: 2d0e7c80     	stp	s0, s31, [x4, #0x70]
     218: bd407be0     	ldr	s0, [sp, #0x78]
     21c: 2d175c8a     	stp	s10, s23, [x4, #0xb8]
     220: 2d100094     	stp	s20, s0, [x4, #0x80]
     224: bd403fe0     	ldr	s0, [sp, #0x3c]
     228: 2d1b708f     	stp	s15, s28, [x4, #0xd8]
     22c: 2d110081     	stp	s1, s0, [x4, #0x88]
     230: bd401be0     	ldr	s0, [sp, #0x18]
     234: bd4063e1     	ldr	s1, [sp, #0x60]
     238: 2d122480     	stp	s0, s9, [x4, #0x90]
     23c: bd40cbe0     	ldr	s0, [sp, #0xc8]
     240: 2d14009a     	stp	s26, s0, [x4, #0xa0]
     244: bd404be0     	ldr	s0, [sp, #0x48]
     248: 2d150081     	stp	s1, s0, [x4, #0xa8]
     24c: bd402fe1     	ldr	s1, [sp, #0x2c]
     250: bd4007e0     	ldr	s0, [sp, #0x4]
     254: 2d160081     	stp	s1, s0, [x4, #0xb0]
     258: bd407fe0     	ldr	s0, [sp, #0x7c]
     25c: bd406be1     	ldr	s1, [sp, #0x68]
     260: 2d18009e     	stp	s30, s0, [x4, #0xc0]
     264: bd4053e0     	ldr	s0, [sp, #0x50]
     268: 2d190081     	stp	s1, s0, [x4, #0xc8]
     26c: bd403be1     	ldr	s1, [sp, #0x38]
     270: bd4017e0     	ldr	s0, [sp, #0x14]
     274: 2d1a0081     	stp	s1, s0, [x4, #0xd0]
     278: bd40cfe0     	ldr	s0, [sp, #0xcc]
     27c: bd4073e1     	ldr	s1, [sp, #0x70]
     280: 2d1c008b     	stp	s11, s0, [x4, #0xe0]
     284: bd405fe0     	ldr	s0, [sp, #0x5c]
     288: 2d1d0081     	stp	s1, s0, [x4, #0xe8]
     28c: bd4047e1     	ldr	s1, [sp, #0x44]
     290: bd402be0     	ldr	s0, [sp, #0x28]
     294: 2d1e0081     	stp	s1, s0, [x4, #0xf0]
     298: bd4023e1     	ldr	s1, [sp, #0x20]
     29c: bd400be0     	ldr	s0, [sp, #0x8]
     2a0: 2d1f0081     	stp	s1, s0, [x4, #0xf8]
     2a4: 91040084     	add	x4, x4, #0x100
     2a8: 54ffefc8     	b.hi	0xa0 <sgemm_ncopy_8+0xa0>
     2ac: 8b0802b6     	add	x22, x21, x8
     2b0: 8b0602b7     	add	x23, x21, x6
     2b4: 8b0502b8     	add	x24, x21, x5
     2b8: 8b1202b9     	add	x25, x21, x18
     2bc: 8b1102ba     	add	x26, x21, x17
     2c0: 8b1002bb     	add	x27, x21, x16
     2c4: 8b1302bc     	add	x28, x21, x19
     2c8: b500016c     	cbnz	x12, 0x2f4 <sgemm_ncopy_8+0x2f4>
     2cc: 17ffff6e     	b	0x84 <sgemm_ncopy_8+0x84>
     2d0: 8b080056     	add	x22, x2, x8
     2d4: aa0203f5     	mov	x21, x2
     2d8: 8b0802d7     	add	x23, x22, x8
     2dc: 8b0802f8     	add	x24, x23, x8
     2e0: 8b080319     	add	x25, x24, x8
     2e4: 8b08033a     	add	x26, x25, x8
     2e8: 8b08035b     	add	x27, x26, x8
     2ec: 8b08037c     	add	x28, x27, x8
     2f0: b4ffecac     	cbz	x12, 0x84 <sgemm_ncopy_8+0x84>
     2f4: bd4002a0     	ldr	s0, [x21]
     2f8: bd4002c1     	ldr	s1, [x22]
     2fc: f100059f     	cmp	x12, #0x1
     300: bd4002e2     	ldr	s2, [x23]
     304: bd400303     	ldr	s3, [x24]
     308: bd400324     	ldr	s4, [x25]
     30c: bd400345     	ldr	s5, [x26]
     310: bd400366     	ldr	s6, [x27]
     314: bd400387     	ldr	s7, [x28]
     318: 2d000480     	stp	s0, s1, [x4]
     31c: 2d010c82     	stp	s2, s3, [x4, #0x8]
     320: 2d021484     	stp	s4, s5, [x4, #0x10]
     324: 2d031c86     	stp	s6, s7, [x4, #0x18]
     328: 54ffeac0     	b.eq	0x80 <sgemm_ncopy_8+0x80>
     32c: bd4006a0     	ldr	s0, [x21, #0x4]
     330: bd4006c1     	ldr	s1, [x22, #0x4]
     334: b1000ddf     	cmn	x14, #0x3
     338: bd4006e2     	ldr	s2, [x23, #0x4]
     33c: bd400703     	ldr	s3, [x24, #0x4]
     340: bd400724     	ldr	s4, [x25, #0x4]
     344: bd400745     	ldr	s5, [x26, #0x4]
     348: bd400766     	ldr	s6, [x27, #0x4]
     34c: bd400787     	ldr	s7, [x28, #0x4]
     350: 2d040480     	stp	s0, s1, [x4, #0x20]
     354: 2d050c82     	stp	s2, s3, [x4, #0x28]
     358: 2d061484     	stp	s4, s5, [x4, #0x30]
     35c: 2d071c86     	stp	s6, s7, [x4, #0x38]
     360: 54000228     	b.hi	0x3a4 <sgemm_ncopy_8+0x3a4>
     364: bd400aa0     	ldr	s0, [x21, #0x8]
     368: bd400ac1     	ldr	s1, [x22, #0x8]
     36c: f10009bf     	cmp	x13, #0x2
     370: bd400ae2     	ldr	s2, [x23, #0x8]
     374: bd400b03     	ldr	s3, [x24, #0x8]
     378: bd400b24     	ldr	s4, [x25, #0x8]
     37c: bd400b45     	ldr	s5, [x26, #0x8]
     380: bd400b66     	ldr	s6, [x27, #0x8]
     384: bd400b87     	ldr	s7, [x28, #0x8]
     388: 2d080480     	stp	s0, s1, [x4, #0x40]
     38c: 2d090c82     	stp	s2, s3, [x4, #0x48]
     390: 2d0a1484     	stp	s4, s5, [x4, #0x50]
     394: 2d0b1c86     	stp	s6, s7, [x4, #0x58]
     398: 540000a1     	b.ne	0x3ac <sgemm_ncopy_8+0x3ac>
     39c: 91018084     	add	x4, x4, #0x60
     3a0: 17ffff39     	b	0x84 <sgemm_ncopy_8+0x84>
     3a4: 91010084     	add	x4, x4, #0x40
     3a8: 17ffff37     	b	0x84 <sgemm_ncopy_8+0x84>
     3ac: bd400ea0     	ldr	s0, [x21, #0xc]
     3b0: bd400ec1     	ldr	s1, [x22, #0xc]
     3b4: b1000dff     	cmn	x15, #0x3
     3b8: bd400ee2     	ldr	s2, [x23, #0xc]
     3bc: bd400f03     	ldr	s3, [x24, #0xc]
     3c0: bd400f24     	ldr	s4, [x25, #0xc]
     3c4: bd400f45     	ldr	s5, [x26, #0xc]
     3c8: bd400f66     	ldr	s6, [x27, #0xc]
     3cc: bd400f87     	ldr	s7, [x28, #0xc]
     3d0: 2d0c0480     	stp	s0, s1, [x4, #0x60]
     3d4: 2d0d0c82     	stp	s2, s3, [x4, #0x68]
     3d8: 2d0e1484     	stp	s4, s5, [x4, #0x70]
     3dc: 2d0f1c86     	stp	s6, s7, [x4, #0x78]
     3e0: 54000228     	b.hi	0x424 <sgemm_ncopy_8+0x424>
     3e4: bd4012a0     	ldr	s0, [x21, #0x10]
     3e8: bd4012c1     	ldr	s1, [x22, #0x10]
     3ec: f10011bf     	cmp	x13, #0x4
     3f0: bd4012e2     	ldr	s2, [x23, #0x10]
     3f4: bd401303     	ldr	s3, [x24, #0x10]
     3f8: bd401324     	ldr	s4, [x25, #0x10]
     3fc: bd401345     	ldr	s5, [x26, #0x10]
     400: bd401366     	ldr	s6, [x27, #0x10]
     404: bd401387     	ldr	s7, [x28, #0x10]
     408: 2d100480     	stp	s0, s1, [x4, #0x80]
     40c: 2d110c82     	stp	s2, s3, [x4, #0x88]
     410: 2d121484     	stp	s4, s5, [x4, #0x90]
     414: 2d131c86     	stp	s6, s7, [x4, #0x98]
     418: 540000a1     	b.ne	0x42c <sgemm_ncopy_8+0x42c>
     41c: 91028084     	add	x4, x4, #0xa0
     420: 17ffff19     	b	0x84 <sgemm_ncopy_8+0x84>
     424: 91020084     	add	x4, x4, #0x80
     428: 17ffff17     	b	0x84 <sgemm_ncopy_8+0x84>
     42c: bd4016a0     	ldr	s0, [x21, #0x14]
     430: bd4016c1     	ldr	s1, [x22, #0x14]
     434: b1000cff     	cmn	x7, #0x3
     438: bd4016e2     	ldr	s2, [x23, #0x14]
     43c: bd401703     	ldr	s3, [x24, #0x14]
     440: bd401724     	ldr	s4, [x25, #0x14]
     444: bd401745     	ldr	s5, [x26, #0x14]
     448: bd401766     	ldr	s6, [x27, #0x14]
     44c: bd401787     	ldr	s7, [x28, #0x14]
     450: 2d140480     	stp	s0, s1, [x4, #0xa0]
     454: 2d150c82     	stp	s2, s3, [x4, #0xa8]
     458: 2d161484     	stp	s4, s5, [x4, #0xb0]
     45c: 2d171c86     	stp	s6, s7, [x4, #0xb8]
     460: 540001e8     	b.hi	0x49c <sgemm_ncopy_8+0x49c>
     464: bd401aa0     	ldr	s0, [x21, #0x18]
     468: bd401ac1     	ldr	s1, [x22, #0x18]
     46c: bd401ae2     	ldr	s2, [x23, #0x18]
     470: bd401b03     	ldr	s3, [x24, #0x18]
     474: bd401b24     	ldr	s4, [x25, #0x18]
     478: bd401b45     	ldr	s5, [x26, #0x18]
     47c: bd401b66     	ldr	s6, [x27, #0x18]
     480: bd401b87     	ldr	s7, [x28, #0x18]
     484: 2d180480     	stp	s0, s1, [x4, #0xc0]
     488: 2d190c82     	stp	s2, s3, [x4, #0xc8]
     48c: 2d1a1484     	stp	s4, s5, [x4, #0xd0]
     490: 2d1b1c86     	stp	s6, s7, [x4, #0xd8]
     494: 91038084     	add	x4, x4, #0xe0
     498: 17fffefb     	b	0x84 <sgemm_ncopy_8+0x84>
     49c: 91030084     	add	x4, x4, #0xc0
     4a0: 17fffef9     	b	0x84 <sgemm_ncopy_8+0x84>
     4a4: 37100081     	tbnz	w1, #0x2, 0x4b4 <sgemm_ncopy_8+0x4b4>
     4a8: aa0203e9     	mov	x9, x2
     4ac: 36080761     	tbz	w1, #0x1, 0x598 <sgemm_ncopy_8+0x598>
     4b0: 14000040     	b	0x5b0 <sgemm_ncopy_8+0x5b0>
     4b4: 9342fc0d     	asr	x13, x0, #2
     4b8: 8b08004b     	add	x11, x2, x8
     4bc: 8b031049     	add	x9, x2, x3, lsl #4
     4c0: 8b08016a     	add	x10, x11, x8
     4c4: f10005bf     	cmp	x13, #0x1
     4c8: 8b08014c     	add	x12, x10, x8
     4cc: 540002ab     	b.lt	0x520 <sgemm_ncopy_8+0x520>
     4d0: 910005ad     	add	x13, x13, #0x1
     4d4: 8b08004e     	add	x14, x2, x8
     4d8: d10005ad     	sub	x13, x13, #0x1
     4dc: 9100416b     	add	x11, x11, #0x10
     4e0: 8b0801cf     	add	x15, x14, x8
     4e4: 6d4015c1     	ldp	d1, d5, [x14]
     4e8: 8b0801f0     	add	x16, x15, x8
     4ec: 6d4019e2     	ldp	d2, d6, [x15]
     4f0: 6cc11040     	ldp	d0, d4, [x2], #0x10
     4f4: 6d401e03     	ldp	d3, d7, [x16]
     4f8: 9101008f     	add	x15, x4, #0x40
     4fc: aa0c03ee     	mov	x14, x12
     500: 9100414a     	add	x10, x10, #0x10
     504: f10005bf     	cmp	x13, #0x1
     508: 9100420c     	add	x12, x16, #0x10
     50c: 0c9f0880     	st4	{ v0.2s, v1.2s, v2.2s, v3.2s }, [x4], #32
     510: 0c000884     	st4	{ v4.2s, v5.2s, v6.2s, v7.2s }, [x4]
     514: aa0f03e4     	mov	x4, x15
     518: 54fffde8     	b.hi	0x4d4 <sgemm_ncopy_8+0x4d4>
     51c: 910041cc     	add	x12, x14, #0x10
     520: f240040d     	ands	x13, x0, #0x3
     524: 54000380     	b.eq	0x594 <sgemm_ncopy_8+0x594>
     528: bd400040     	ldr	s0, [x2]
     52c: bd400161     	ldr	s1, [x11]
     530: f10005bf     	cmp	x13, #0x1
     534: bd400142     	ldr	s2, [x10]
     538: bd400183     	ldr	s3, [x12]
     53c: 2d000480     	stp	s0, s1, [x4]
     540: 2d010c82     	stp	s2, s3, [x4, #0x8]
     544: 54000081     	b.ne	0x554 <sgemm_ncopy_8+0x554>
     548: 91004084     	add	x4, x4, #0x10
     54c: 36080261     	tbz	w1, #0x1, 0x598 <sgemm_ncopy_8+0x598>
     550: 14000018     	b	0x5b0 <sgemm_ncopy_8+0x5b0>
     554: bd400440     	ldr	s0, [x2, #0x4]
     558: bd400561     	ldr	s1, [x11, #0x4]
     55c: d1000dad     	sub	x13, x13, #0x3
     560: bd400542     	ldr	s2, [x10, #0x4]
     564: bd400583     	ldr	s3, [x12, #0x4]
     568: b1000dbf     	cmn	x13, #0x3
     56c: 2d020480     	stp	s0, s1, [x4, #0x10]
     570: 2d030c82     	stp	s2, s3, [x4, #0x18]
     574: 540001a8     	b.hi	0x5a8 <sgemm_ncopy_8+0x5a8>
     578: bd400840     	ldr	s0, [x2, #0x8]
     57c: bd400961     	ldr	s1, [x11, #0x8]
     580: bd400942     	ldr	s2, [x10, #0x8]
     584: bd400983     	ldr	s3, [x12, #0x8]
     588: 2d040480     	stp	s0, s1, [x4, #0x20]
     58c: 2d050c82     	stp	s2, s3, [x4, #0x28]
     590: 9100c084     	add	x4, x4, #0x30
     594: 370800e1     	tbnz	w1, #0x1, 0x5b0 <sgemm_ncopy_8+0x5b0>
     598: aa0903ea     	mov	x10, x9
     59c: f100041f     	cmp	x0, #0x1
     5a0: 5400046a     	b.ge	0x62c <sgemm_ncopy_8+0x62c>
     5a4: 14000042     	b	0x6ac <sgemm_ncopy_8+0x6ac>
     5a8: 91008084     	add	x4, x4, #0x20
     5ac: 360fff61     	tbz	w1, #0x1, 0x598 <sgemm_ncopy_8+0x598>
     5b0: 9341fc0e     	asr	x14, x0, #1
     5b4: 8b03092b     	add	x11, x9, x3, lsl #2
     5b8: 8b030d2a     	add	x10, x9, x3, lsl #3
     5bc: f10005df     	cmp	x14, #0x1
     5c0: 540001cb     	b.lt	0x5f8 <sgemm_ncopy_8+0x5f8>
     5c4: f10021df     	cmp	x14, #0x8
     5c8: 540008c2     	b.hs	0x6e0 <sgemm_ncopy_8+0x6e0>
     5cc: aa0403ec     	mov	x12, x4
     5d0: aa0903ed     	mov	x13, x9
     5d4: aa0e03ef     	mov	x15, x14
     5d8: 910005e8     	add	x8, x15, #0x1
     5dc: fc4085a0     	ldr	d0, [x13], #0x8
     5e0: d1000508     	sub	x8, x8, #0x1
     5e4: fc408561     	ldr	d1, [x11], #0x8
     5e8: f100051f     	cmp	x8, #0x1
     5ec: 0c9f8980     	st2	{ v0.2s, v1.2s }, [x12], #16
     5f0: 54ffff68     	b.hi	0x5dc <sgemm_ncopy_8+0x5dc>
     5f4: 14000003     	b	0x600 <sgemm_ncopy_8+0x600>
     5f8: aa0403ec     	mov	x12, x4
     5fc: aa0903ed     	mov	x13, x9
     600: 370000a0     	tbnz	w0, #0x0, 0x614 <sgemm_ncopy_8+0x614>
     604: aa0c03e4     	mov	x4, x12
     608: f100041f     	cmp	x0, #0x1
     60c: 5400010a     	b.ge	0x62c <sgemm_ncopy_8+0x62c>
     610: 14000027     	b	0x6ac <sgemm_ncopy_8+0x6ac>
     614: bd4001a0     	ldr	s0, [x13]
     618: bd400161     	ldr	s1, [x11]
     61c: 91002184     	add	x4, x12, #0x8
     620: 2d000580     	stp	s0, s1, [x12]
     624: f100041f     	cmp	x0, #0x1
     628: 5400042b     	b.lt	0x6ac <sgemm_ncopy_8+0x6ac>
     62c: 36000401     	tbz	w1, #0x0, 0x6ac <sgemm_ncopy_8+0x6ac>
     630: f100201f     	cmp	x0, #0x8
     634: 540002a3     	b.lo	0x688 <sgemm_ncopy_8+0x688>
     638: cb0a0088     	sub	x8, x4, x10
     63c: f100811f     	cmp	x8, #0x20
     640: 54000243     	b.lo	0x688 <sgemm_ncopy_8+0x688>
     644: 927dec0c     	and	x12, x0, #0x7ffffffffffffff8
     648: 9240080b     	and	x11, x0, #0x7
     64c: 9100408d     	add	x13, x4, #0x10
     650: d37ef589     	lsl	x9, x12, #2
     654: aa0c03ee     	mov	x14, x12
     658: 8b090088     	add	x8, x4, x9
     65c: 8b090149     	add	x9, x10, x9
     660: 9100414a     	add	x10, x10, #0x10
     664: ad7f8540     	ldp	q0, q1, [x10, #-0x10]
     668: f10021ce     	subs	x14, x14, #0x8
     66c: 9100814a     	add	x10, x10, #0x20
     670: ad3f85a0     	stp	q0, q1, [x13, #-0x10]
     674: 910081ad     	add	x13, x13, #0x20
     678: 54ffff61     	b.ne	0x664 <sgemm_ncopy_8+0x664>
     67c: eb00019f     	cmp	x12, x0
     680: 540000a1     	b.ne	0x694 <sgemm_ncopy_8+0x694>
     684: 1400000a     	b	0x6ac <sgemm_ncopy_8+0x6ac>
     688: aa0403e8     	mov	x8, x4
     68c: aa0a03e9     	mov	x9, x10
     690: aa0003eb     	mov	x11, x0
     694: 9100056a     	add	x10, x11, #0x1
     698: bc404520     	ldr	s0, [x9], #0x4
     69c: d100054a     	sub	x10, x10, #0x1
     6a0: f100055f     	cmp	x10, #0x1
     6a4: bc004500     	str	s0, [x8], #0x4
     6a8: 54ffff88     	b.hi	0x698 <sgemm_ncopy_8+0x698>
     6ac: a9514ff4     	ldp	x20, x19, [sp, #0x110]
     6b0: 2a1f03e0     	mov	w0, wzr
     6b4: a95057f6     	ldp	x22, x21, [sp, #0x100]
     6b8: f94063fd     	ldr	x29, [sp, #0xc0]
     6bc: a94f5ff8     	ldp	x24, x23, [sp, #0xf0]
     6c0: a94e67fa     	ldp	x26, x25, [sp, #0xe0]
     6c4: a94d6ffc     	ldp	x28, x27, [sp, #0xd0]
     6c8: 6d4b23e9     	ldp	d9, d8, [sp, #0xb0]
     6cc: 6d4a2beb     	ldp	d11, d10, [sp, #0xa0]
     6d0: 6d4933ed     	ldp	d13, d12, [sp, #0x90]
     6d4: 6d483bef     	ldp	d15, d14, [sp, #0x80]
     6d8: 910483ff     	add	sp, sp, #0x120
     6dc: d65f03c0     	ret
     6e0: d37df1cc     	lsl	x12, x14, #3
     6e4: 8b0e108d     	add	x13, x4, x14, lsl #4
     6e8: 8b0c012f     	add	x15, x9, x12
     6ec: 8b03098c     	add	x12, x12, x3, lsl #2
     6f0: eb0f009f     	cmp	x4, x15
     6f4: fa4d3122     	ccmp	x9, x13, #0x2, lo
     6f8: 8b0c012f     	add	x15, x9, x12
     6fc: 1a9f27ec     	cset	w12, lo
     700: eb0d017f     	cmp	x11, x13
     704: fa4f3082     	ccmp	x4, x15, #0x2, lo
     708: 54fff623     	b.lo	0x5cc <sgemm_ncopy_8+0x5cc>
     70c: 3707f60c     	tbnz	w12, #0x0, 0x5cc <sgemm_ncopy_8+0x5cc>
     710: 927dedd0     	and	x16, x14, #0x7ffffffffffffff8
     714: d3410c0f     	ubfx	x15, x0, #1, #3
     718: 91010091     	add	x17, x4, #0x40
     71c: d37df20d     	lsl	x13, x16, #3
     720: 8b10108c     	add	x12, x4, x16, lsl #4
     724: aa1003f2     	mov	x18, x16
     728: 8b0d016b     	add	x11, x11, x13
     72c: 8b0d012d     	add	x13, x9, x13
     730: 8b080122     	add	x2, x9, x8
     734: ad400923     	ldp	q3, q2, [x9]
     738: ad400041     	ldp	q1, q0, [x2]
     73c: f1002252     	subs	x18, x18, #0x8
     740: ad414051     	ldp	q17, q16, [x2, #0x20]
     744: d1010222     	sub	x2, x17, #0x40
     748: 4e801825     	uzp1	v5.4s, v1.4s, v0.4s
     74c: 4e821864     	uzp1	v4.4s, v3.4s, v2.4s
     750: 4e901a33     	uzp1	v19.4s, v17.4s, v16.4s
     754: 4e805827     	uzp2	v7.4s, v1.4s, v0.4s
     758: ad410121     	ldp	q1, q0, [x9, #0x20]
     75c: 4e825866     	uzp2	v6.4s, v3.4s, v2.4s
     760: 91010129     	add	x9, x9, #0x40
     764: 4e801832     	uzp1	v18.4s, v1.4s, v0.4s
     768: 4e905a35     	uzp2	v21.4s, v17.4s, v16.4s
     76c: 4e805834     	uzp2	v20.4s, v1.4s, v0.4s
     770: 4c000844     	st4	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x2]
     774: 4c000a32     	st4	{ v18.4s, v19.4s, v20.4s, v21.4s }, [x17]
     778: 91020231     	add	x17, x17, #0x80
     77c: 54fffda1     	b.ne	0x730 <sgemm_ncopy_8+0x730>
     780: eb1001df     	cmp	x14, x16
     784: 54fff2a1     	b.ne	0x5d8 <sgemm_ncopy_8+0x5d8>
     788: 17ffff9e     	b	0x600 <sgemm_ncopy_8+0x600>
