
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_6x16>:
       0: 7100041f     	cmp	w0, #0x1
       4: 540029ab     	b.lt	0x538 <sgemm_full_blocked_6x16+0x538>
       8: 7100043f     	cmp	w1, #0x1
       c: 5400296b     	b.lt	0x538 <sgemm_full_blocked_6x16+0x538>
      10: d10703ff     	sub	sp, sp, #0x1c0
      14: 6d123bef     	stp	d15, d14, [sp, #0x120]
      18: 6d1333ed     	stp	d13, d12, [sp, #0x130]
      1c: 6d142beb     	stp	d11, d10, [sp, #0x140]
      20: 6d1523e9     	stp	d9, d8, [sp, #0x150]
      24: a9167bfd     	stp	x29, x30, [sp, #0x160]
      28: a9176ffc     	stp	x28, x27, [sp, #0x170]
      2c: a91867fa     	stp	x26, x25, [sp, #0x180]
      30: a9195ff8     	stp	x24, x23, [sp, #0x190]
      34: a91a57f6     	stp	x22, x21, [sp, #0x1a0]
      38: a91b4ff4     	stp	x20, x19, [sp, #0x1b0]
      3c: 531f7851     	lsl	w17, w2, #1
      40: 531e7446     	lsl	w6, w2, #2
      44: 93407c2a     	sxtw	x10, w1
      48: 2a0203ef     	mov	w15, w2
      4c: 0b020450     	add	w16, w2, w2, lsl #1
      50: 937f7c2b     	sbfiz	x11, x1, #1, #32
      54: 0b020227     	add	w7, w17, w2
      58: 8b110871     	add	x17, x3, x17, lsl #2
      5c: 937e7c2c     	sbfiz	x12, x1, #2, #32
      60: 0b0200d3     	add	w19, w6, w2
      64: d37ef5ef     	lsl	x15, x15, #2
      68: 531f7a10     	lsl	w16, w16, #1
      6c: f90013f1     	str	x17, [sp, #0x20]
      70: 8b070871     	add	x17, x3, x7, lsl #2
      74: d37ef552     	lsl	x18, x10, #2
      78: 8b130873     	add	x19, x3, x19, lsl #2
      7c: 2a1f03e8     	mov	w8, wzr
      80: 2a1f03e9     	mov	w9, wzr
      84: f9000ff1     	str	x17, [sp, #0x18]
      88: 8b060871     	add	x17, x3, x6, lsl #2
      8c: 8b0a016d     	add	x13, x11, x10
      90: 8b0a018e     	add	x14, x12, x10
      94: d1003d54     	sub	x20, x10, #0xf
      98: 8b0f0075     	add	x21, x3, x15
      9c: 9100f086     	add	x6, x4, #0x3c
      a0: f9000bf1     	str	x17, [sp, #0x10]
      a4: 14000005     	b	0xb8 <sgemm_full_blocked_6x16+0xb8>
      a8: 11001929     	add	w9, w9, #0x6
      ac: 0b100108     	add	w8, w8, w16
      b0: 6b00013f     	cmp	w9, w0
      b4: 540022ca     	b.ge	0x50c <sgemm_full_blocked_6x16+0x50c>
      b8: 4b090011     	sub	w17, w0, w9
      bc: 71001a3f     	cmp	w17, #0x6
      c0: 54ffff4b     	b.lt	0xa8 <sgemm_full_blocked_6x16+0xa8>
      c4: 1b017d24     	mul	w4, w9, w1
      c8: 937e7d11     	sbfiz	x17, x8, #2, #32
      cc: f94013e7     	ldr	x7, [sp, #0x20]
      d0: aa1f03f6     	mov	x22, xzr
      d4: 8b1100f9     	add	x25, x7, x17
      d8: 8b110077     	add	x23, x3, x17
      dc: 8b24c8bb     	add	x27, x5, w4, sxtw #2
      e0: a9411fe4     	ldp	x4, x7, [sp, #0x10]
      e4: 8b1102b8     	add	x24, x21, x17
      e8: 8b1100fa     	add	x26, x7, x17
      ec: 8b11027d     	add	x29, x19, x17
      f0: 8b11009c     	add	x28, x4, x17
      f4: aa0603e4     	mov	x4, x6
      f8: 1400005e     	b	0x270 <sgemm_full_blocked_6x16+0x270>
      fc: 2f00e400     	movi	d0, #0000000000000000
     100: 2f00e403     	movi	d3, #0000000000000000
     104: 6f00e405     	movi	v5.2d, #0000000000000000
     108: 6f00e41d     	movi	v29.2d, #0000000000000000
     10c: 2f00e402     	movi	d2, #0000000000000000
     110: 2f00e401     	movi	d1, #0000000000000000
     114: 2f00e40f     	movi	d15, #0000000000000000
     118: 2f00e40e     	movi	d14, #0000000000000000
     11c: 2f00e40d     	movi	d13, #0000000000000000
     120: 2f00e40a     	movi	d10, #0000000000000000
     124: 2f00e41c     	movi	d28, #0000000000000000
     128: 2f00e41b     	movi	d27, #0000000000000000
     12c: bd010be0     	str	s0, [sp, #0x108]
     130: 2f00e409     	movi	d9, #0000000000000000
     134: 2f00e408     	movi	d8, #0000000000000000
     138: bd0107e0     	str	s0, [sp, #0x104]
     13c: 2f00e413     	movi	d19, #0000000000000000
     140: 2f00e404     	movi	d4, #0000000000000000
     144: bd010fe0     	str	s0, [sp, #0x10c]
     148: 2f00e41e     	movi	d30, #0000000000000000
     14c: 6f00e412     	movi	v18.2d, #0000000000000000
     150: bd0113e0     	str	s0, [sp, #0x110]
     154: 6f00e41f     	movi	v31.2d, #0000000000000000
     158: 6f00e406     	movi	v6.2d, #0000000000000000
     15c: bd0117e0     	str	s0, [sp, #0x114]
     160: 6f00e407     	movi	v7.2d, #0000000000000000
     164: 6f00e410     	movi	v16.2d, #0000000000000000
     168: bd011be0     	str	s0, [sp, #0x118]
     16c: 6f00e411     	movi	v17.2d, #0000000000000000
     170: bd011fe0     	str	s0, [sp, #0x11c]
     174: bd00efe3     	str	s3, [sp, #0xec]
     178: 2d190fe3     	stp	s3, s3, [sp, #0xc8]
     17c: 6f00e403     	movi	v3.2d, #0000000000000000
     180: 3d803fe5     	str	q5, [sp, #0xf0]
     184: 3d8037e5     	str	q5, [sp, #0xd0]
     188: ad0317e5     	stp	q5, q5, [sp, #0x60]
     18c: ad0417e5     	stp	q5, q5, [sp, #0x80]
     190: ad0517e5     	stp	q5, q5, [sp, #0xa0]
     194: 3d8017e5     	str	q5, [sp, #0x50]
     198: 8b160b71     	add	x17, x27, x22, lsl #2
     19c: ad004227     	stp	q7, q16, [x17]
     1a0: bd40cbe7     	ldr	s7, [sp, #0xc8]
     1a4: 8b0a0a3e     	add	x30, x17, x10, lsl #2
     1a8: 3d800a31     	str	q17, [x17, #0x20]
     1ac: 8b0b0a27     	add	x7, x17, x11, lsl #2
     1b0: 2d061e3e     	stp	s30, s7, [x17, #0x30]
     1b4: bd40cfe7     	ldr	s7, [sp, #0xcc]
     1b8: bd003a27     	str	s7, [x17, #0x38]
     1bc: bd40efe7     	ldr	s7, [sp, #0xec]
     1c0: bd003e27     	str	s7, [x17, #0x3c]
     1c4: 3dc017e7     	ldr	q7, [sp, #0x50]
     1c8: 3d800bc6     	str	q6, [x30, #0x20]
     1cc: bd410be6     	ldr	s6, [sp, #0x108]
     1d0: ad0017c7     	stp	q7, q5, [x30]
     1d4: bd4107e5     	ldr	s5, [sp, #0x104]
     1d8: 2d0617c6     	stp	s6, s5, [x30, #0x30]
     1dc: bd410fe6     	ldr	s6, [sp, #0x10c]
     1e0: bd4113e5     	ldr	s5, [sp, #0x110]
     1e4: 2d0717c6     	stp	s6, s5, [x30, #0x38]
     1e8: ad439be5     	ldp	q5, q6, [sp, #0x70]
     1ec: 2d0704e2     	stp	s2, s1, [x7, #0x38]
     1f0: ad450be1     	ldp	q1, q2, [sp, #0xa0]
     1f4: 8b0d0a3e     	add	x30, x17, x13, lsl #2
     1f8: ad0014e6     	stp	q6, q5, [x7]
     1fc: 3dc01be5     	ldr	q5, [sp, #0x60]
     200: bd4117e6     	ldr	s6, [sp, #0x114]
     204: 3d8008e5     	str	q5, [x7, #0x20]
     208: bd411be5     	ldr	s5, [sp, #0x118]
     20c: 2d0614e6     	stp	s6, s5, [x7, #0x30]
     210: 8b0c0a27     	add	x7, x17, x12, lsl #2
     214: 8b0e0a31     	add	x17, x17, x14, lsl #2
     218: ad0007c2     	stp	q2, q1, [x30]
     21c: 3dc027e1     	ldr	q1, [sp, #0x90]
     220: 2d063fc0     	stp	s0, s15, [x30, #0x30]
     224: bd411fe0     	ldr	s0, [sp, #0x11c]
     228: 3d800bc1     	str	q1, [x30, #0x20]
     22c: 3dc03fe1     	ldr	q1, [sp, #0xf0]
     230: 2d0703ce     	stp	s14, s0, [x30, #0x38]
     234: 3dc037e0     	ldr	q0, [sp, #0xd0]
     238: 3d8008ff     	str	q31, [x7, #0x20]
     23c: ad0000e1     	stp	q1, q0, [x7]
     240: 2d0628ed     	stp	s13, s10, [x7, #0x30]
     244: 2d076cfc     	stp	s28, s27, [x7, #0x38]
     248: bd000229     	str	s9, [x17]
     24c: 3c80423d     	stur	q29, [x17, #0x4]
     250: 3c814223     	stur	q3, [x17, #0x14]
     254: 3c824232     	stur	q18, [x17, #0x24]
     258: 2d06ce28     	stp	s8, s19, [x17, #0x34]
     25c: bd003e24     	str	s4, [x17, #0x3c]
     260: 910042d6     	add	x22, x22, #0x10
     264: 91010084     	add	x4, x4, #0x40
     268: eb0a02df     	cmp	x22, x10
     26c: 54fff1ea     	b.ge	0xa8 <sgemm_full_blocked_6x16+0xa8>
     270: eb1402df     	cmp	x22, x20
     274: 54ffff6a     	b.ge	0x260 <sgemm_full_blocked_6x16+0x260>
     278: 7100045f     	cmp	w2, #0x1
     27c: 54fff40b     	b.lt	0xfc <sgemm_full_blocked_6x16+0xfc>
     280: 2f00e403     	movi	d3, #0000000000000000
     284: 6f00e41d     	movi	v29.2d, #0000000000000000
     288: aa1f03f1     	mov	x17, xzr
     28c: 2f00e41e     	movi	d30, #0000000000000000
     290: 2f00e400     	movi	d0, #0000000000000000
     294: aa0403fe     	mov	x30, x4
     298: 2f00e404     	movi	d4, #0000000000000000
     29c: 2f00e413     	movi	d19, #0000000000000000
     2a0: 2f00e408     	movi	d8, #0000000000000000
     2a4: 2f00e409     	movi	d9, #0000000000000000
     2a8: 2f00e41b     	movi	d27, #0000000000000000
     2ac: 2f00e41c     	movi	d28, #0000000000000000
     2b0: bd011be3     	str	s3, [sp, #0x118]
     2b4: 2f00e40a     	movi	d10, #0000000000000000
     2b8: 2f00e40d     	movi	d13, #0000000000000000
     2bc: bd0117e3     	str	s3, [sp, #0x114]
     2c0: 2f00e40e     	movi	d14, #0000000000000000
     2c4: 2f00e40f     	movi	d15, #0000000000000000
     2c8: bd0113e3     	str	s3, [sp, #0x110]
     2cc: 2f00e401     	movi	d1, #0000000000000000
     2d0: 2f00e402     	movi	d2, #0000000000000000
     2d4: bd010fe3     	str	s3, [sp, #0x10c]
     2d8: 6f00e412     	movi	v18.2d, #0000000000000000
     2dc: 6f00e405     	movi	v5.2d, #0000000000000000
     2e0: bd0107e3     	str	s3, [sp, #0x104]
     2e4: 6f00e41f     	movi	v31.2d, #0000000000000000
     2e8: 6f00e406     	movi	v6.2d, #0000000000000000
     2ec: bd010be3     	str	s3, [sp, #0x108]
     2f0: 6f00e403     	movi	v3.2d, #0000000000000000
     2f4: 6f00e407     	movi	v7.2d, #0000000000000000
     2f8: 2d1903e0     	stp	s0, s0, [sp, #0xc8]
     2fc: 6f00e410     	movi	v16.2d, #0000000000000000
     300: 6f00e411     	movi	v17.2d, #0000000000000000
     304: bd00efe0     	str	s0, [sp, #0xec]
     308: bd011fe0     	str	s0, [sp, #0x11c]
     30c: 3d803fe5     	str	q5, [sp, #0xf0]
     310: 3d8037e5     	str	q5, [sp, #0xd0]
     314: ad0317e5     	stp	q5, q5, [sp, #0x60]
     318: ad0417e5     	stp	q5, q5, [sp, #0x80]
     31c: ad0517e5     	stp	q5, q5, [sp, #0xa0]
     320: 3d8017e5     	str	q5, [sp, #0x50]
     324: 2d7f5bd5     	ldp	s21, s22, [x30, #-0x8]
     328: 1e20414c     	fmov	s12, s10
     32c: bd004fe4     	str	s4, [sp, #0x4c]
     330: bc716af8     	ldr	s24, [x23, x17]
     334: 1e20436a     	fmov	s10, s27
     338: bd40cbe4     	ldr	s4, [sp, #0xc8]
     33c: bd4003d7     	ldr	s23, [x30]
     340: 1e20438b     	fmov	s11, s28
     344: bc716b19     	ldr	s25, [x24, x17]
     348: 3cdc43da     	ldur	q26, [x30, #-0x3c]
     34c: bd002ff3     	str	s19, [sp, #0x2c]
     350: 1f151304     	fmadd	s4, s24, s21, s4
     354: 3cde83d3     	ldur	q19, [x30, #-0x18]
     358: 3d800ff2     	str	q18, [sp, #0x30]
     35c: 3cdc83d4     	ldur	q20, [x30, #-0x38]
     360: 4f981347     	fmla	v7.4s, v26.4s, v24.s[0]
     364: 3cdd83d2     	ldur	q18, [x30, #-0x28]
     368: 5fb31b1e     	fmla	s30, s24, v19.s[3]
     36c: 6e12629b     	ext	v27.16b, v20.16b, v18.16b, #0xc
     370: 6e13625c     	ext	v28.16b, v18.16b, v19.16b, #0xc
     374: bd00cbe4     	str	s4, [sp, #0xc8]
     378: bd40cfe4     	ldr	s4, [sp, #0xcc]
     37c: 1f161304     	fmadd	s4, s24, s22, s4
     380: 4f981370     	fmla	v16.4s, v27.4s, v24.s[0]
     384: 4f981391     	fmla	v17.4s, v28.4s, v24.s[0]
     388: 4f991365     	fmla	v5.4s, v27.4s, v25.s[0]
     38c: 4f991386     	fmla	v6.4s, v28.4s, v25.s[0]
     390: bd00cfe4     	str	s4, [sp, #0xcc]
     394: bd40efe4     	ldr	s4, [sp, #0xec]
     398: 1f171304     	fmadd	s4, s24, s23, s4
     39c: bc716b38     	ldr	s24, [x25, x17]
     3a0: 1f160b02     	fmadd	s2, s24, s22, s2
     3a4: 1f170701     	fmadd	s1, s24, s23, s1
     3a8: bd00efe4     	str	s4, [sp, #0xec]
     3ac: 3dc017e4     	ldr	q4, [sp, #0x50]
     3b0: 4f991344     	fmla	v4.4s, v26.4s, v25.s[0]
     3b4: 3d8017e4     	str	q4, [sp, #0x50]
     3b8: bd410be4     	ldr	s4, [sp, #0x108]
     3bc: 5fb31b24     	fmla	s4, s25, v19.s[3]
     3c0: bd010be4     	str	s4, [sp, #0x108]
     3c4: bd4107e4     	ldr	s4, [sp, #0x104]
     3c8: 1f151324     	fmadd	s4, s25, s21, s4
     3cc: bd0107e4     	str	s4, [sp, #0x104]
     3d0: bd410fe4     	ldr	s4, [sp, #0x10c]
     3d4: 1f161324     	fmadd	s4, s25, s22, s4
     3d8: bd010fe4     	str	s4, [sp, #0x10c]
     3dc: bd4113e4     	ldr	s4, [sp, #0x110]
     3e0: 1f171324     	fmadd	s4, s25, s23, s4
     3e4: bc716b59     	ldr	s25, [x26, x17]
     3e8: 5fb31b20     	fmla	s0, s25, v19.s[3]
     3ec: 1f153f2f     	fmadd	s15, s25, s21, s15
     3f0: 1f163b2e     	fmadd	s14, s25, s22, s14
     3f4: bd0113e4     	str	s4, [sp, #0x110]
     3f8: 3dc023e4     	ldr	q4, [sp, #0x80]
     3fc: 4f981344     	fmla	v4.4s, v26.4s, v24.s[0]
     400: 3d8023e4     	str	q4, [sp, #0x80]
     404: 3dc01fe4     	ldr	q4, [sp, #0x70]
     408: 4f981364     	fmla	v4.4s, v27.4s, v24.s[0]
     40c: 3d801fe4     	str	q4, [sp, #0x70]
     410: 3dc01be4     	ldr	q4, [sp, #0x60]
     414: 4f981384     	fmla	v4.4s, v28.4s, v24.s[0]
     418: 3d801be4     	str	q4, [sp, #0x60]
     41c: bd4117e4     	ldr	s4, [sp, #0x114]
     420: 5fb31b04     	fmla	s4, s24, v19.s[3]
     424: bd0117e4     	str	s4, [sp, #0x114]
     428: bd411be4     	ldr	s4, [sp, #0x118]
     42c: 1f151304     	fmadd	s4, s24, s21, s4
     430: bc716b98     	ldr	s24, [x28, x17]
     434: 5fb31b0d     	fmla	s13, s24, v19.s[3]
     438: 4f98139f     	fmla	v31.4s, v28.4s, v24.s[0]
     43c: bd011be4     	str	s4, [sp, #0x118]
     440: 3dc02fe4     	ldr	q4, [sp, #0xb0]
     444: 4f991344     	fmla	v4.4s, v26.4s, v25.s[0]
     448: 3d802fe4     	str	q4, [sp, #0xb0]
     44c: 3dc02be4     	ldr	q4, [sp, #0xa0]
     450: 4f991364     	fmla	v4.4s, v27.4s, v25.s[0]
     454: 3d802be4     	str	q4, [sp, #0xa0]
     458: 3dc027e4     	ldr	q4, [sp, #0x90]
     45c: 4f991384     	fmla	v4.4s, v28.4s, v25.s[0]
     460: 1f162f1c     	fmadd	s28, s24, s22, s11
     464: 3d8027e4     	str	q4, [sp, #0x90]
     468: 4ea31c64     	mov	v4.16b, v3.16b
     46c: 1e204043     	fmov	s3, s2
     470: 1e204022     	fmov	s2, s1
     474: 1e204001     	fmov	s1, s0
     478: 1e2041e0     	fmov	s0, s15
     47c: 1e2041cf     	fmov	s15, s14
     480: bd411fee     	ldr	s14, [sp, #0x11c]
     484: 1f173b2e     	fmadd	s14, s25, s23, s14
     488: bc716bb9     	ldr	s25, [x29, x17]
     48c: 91001231     	add	x17, x17, #0x4
     490: eb1101ff     	cmp	x15, x17
     494: 4f99129d     	fmla	v29.4s, v20.4s, v25.s[0]
     498: 1f152328     	fmadd	s8, s25, s21, s8
     49c: bd011fee     	str	s14, [sp, #0x11c]
     4a0: 1e2041ee     	fmov	s14, s15
     4a4: 1e20400f     	fmov	s15, s0
     4a8: 1e204020     	fmov	s0, s1
     4ac: 1e204041     	fmov	s1, s2
     4b0: 1e204062     	fmov	s2, s3
     4b4: 4ea41c83     	mov	v3.16b, v4.16b
     4b8: 3dc03fe4     	ldr	q4, [sp, #0xf0]
     4bc: 4f981344     	fmla	v4.4s, v26.4s, v24.s[0]
     4c0: bc5c43da     	ldur	s26, [x30, #-0x3c]
     4c4: 8b1203de     	add	x30, x30, x18
     4c8: 4f991243     	fmla	v3.4s, v18.4s, v25.s[0]
     4cc: 3dc00ff2     	ldr	q18, [sp, #0x30]
     4d0: 1f1a2729     	fmadd	s9, s25, s26, s9
     4d4: 4f991272     	fmla	v18.4s, v19.4s, v25.s[0]
     4d8: bd402ff3     	ldr	s19, [sp, #0x2c]
     4dc: 3d803fe4     	str	q4, [sp, #0xf0]
     4e0: 3dc037e4     	ldr	q4, [sp, #0xd0]
     4e4: 1f164f33     	fmadd	s19, s25, s22, s19
     4e8: 4f981364     	fmla	v4.4s, v27.4s, v24.s[0]
     4ec: 1e20415b     	fmov	s27, s10
     4f0: 1f15330a     	fmadd	s10, s24, s21, s12
     4f4: 3d8037e4     	str	q4, [sp, #0xd0]
     4f8: bd404fe4     	ldr	s4, [sp, #0x4c]
     4fc: 1f176f1b     	fmadd	s27, s24, s23, s27
     500: 1f171324     	fmadd	s4, s25, s23, s4
     504: 54fff101     	b.ne	0x324 <sgemm_full_blocked_6x16+0x324>
     508: 17ffff24     	b	0x198 <sgemm_full_blocked_6x16+0x198>
     50c: a95b4ff4     	ldp	x20, x19, [sp, #0x1b0]
     510: a95a57f6     	ldp	x22, x21, [sp, #0x1a0]
     514: a9595ff8     	ldp	x24, x23, [sp, #0x190]
     518: a95867fa     	ldp	x26, x25, [sp, #0x180]
     51c: a9576ffc     	ldp	x28, x27, [sp, #0x170]
     520: a9567bfd     	ldp	x29, x30, [sp, #0x160]
     524: 6d5523e9     	ldp	d9, d8, [sp, #0x150]
     528: 6d542beb     	ldp	d11, d10, [sp, #0x140]
     52c: 6d5333ed     	ldp	d13, d12, [sp, #0x130]
     530: 6d523bef     	ldp	d15, d14, [sp, #0x120]
     534: 910703ff     	add	sp, sp, #0x1c0
     538: d65f03c0     	ret
