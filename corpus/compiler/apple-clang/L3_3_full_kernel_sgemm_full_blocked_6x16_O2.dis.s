
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_6x16>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400278b     	b.lt	0x4f4 <sgemm_full_blocked_6x16+0x4f4>
       8: d10643ff     	sub	sp, sp, #0x190
       c: 6d103bef     	stp	d15, d14, [sp, #0x100]
      10: 6d1133ed     	stp	d13, d12, [sp, #0x110]
      14: 6d122beb     	stp	d11, d10, [sp, #0x120]
      18: 6d1323e9     	stp	d9, d8, [sp, #0x130]
      1c: f900a3fd     	str	x29, [sp, #0x140]
      20: a91567fa     	stp	x26, x25, [sp, #0x150]
      24: a9165ff8     	stp	x24, x23, [sp, #0x160]
      28: a91757f6     	stp	x22, x21, [sp, #0x170]
      2c: a9184ff4     	stp	x20, x19, [sp, #0x180]
      30: 531f7852     	lsl	w18, w2, #1
      34: 531e7446     	lsl	w6, w2, #2
      38: 52800311     	mov	w17, #0x18              // =24
      3c: 93407c29     	sxtw	x9, w1
      40: 937f7c2a     	sbfiz	x10, x1, #1, #32
      44: 937e7c2b     	sbfiz	x11, x1, #2, #32
      48: 0b020247     	add	w7, w18, w2
      4c: 0b0200d3     	add	w19, w6, w2
      50: d37e7c50     	ubfiz	x16, x2, #2, #32
      54: 9b317c51     	smull	x17, w2, w17
      58: 2a0003ed     	mov	w13, w0
      5c: 8b324872     	add	x18, x3, w18, uxtw #2
      60: 8b274860     	add	x0, x3, w7, uxtw #2
      64: 8b264866     	add	x6, x3, w6, uxtw #2
      68: 8b334867     	add	x7, x3, w19, uxtw #2
      6c: aa1f03e8     	mov	x8, xzr
      70: 8b09014c     	add	x12, x10, x9
      74: 8b09016e     	add	x14, x11, x9
      78: d10015af     	sub	x15, x13, #0x5
      7c: d1003d33     	sub	x19, x9, #0xf
      80: 8b100074     	add	x20, x3, x16
      84: 9100f084     	add	x4, x4, #0x3c
      88: 1400000a     	b	0xb0 <sgemm_full_blocked_6x16+0xb0>
      8c: 91001908     	add	x8, x8, #0x6
      90: 8b110063     	add	x3, x3, x17
      94: 8b110294     	add	x20, x20, x17
      98: 8b110252     	add	x18, x18, x17
      9c: eb0d011f     	cmp	x8, x13
      a0: 8b110000     	add	x0, x0, x17
      a4: 8b1100c6     	add	x6, x6, x17
      a8: 8b1100e7     	add	x7, x7, x17
      ac: 54002102     	b.hs	0x4cc <sgemm_full_blocked_6x16+0x4cc>
      b0: 7100043f     	cmp	w1, #0x1
      b4: 54fffecb     	b.lt	0x8c <sgemm_full_blocked_6x16+0x8c>
      b8: 1b017d16     	mul	w22, w8, w1
      bc: aa1f03f5     	mov	x21, xzr
      c0: aa0403f7     	mov	x23, x4
      c4: 8b3648b6     	add	x22, x5, w22, uxtw #2
      c8: 1400005a     	b	0x230 <sgemm_full_blocked_6x16+0x230>
      cc: 2f00e400     	movi	d0, #0000000000000000
      d0: 2f00e403     	movi	d3, #0000000000000000
      d4: 6f00e405     	movi	v5.2d, #0000000000000000
      d8: 6f00e41d     	movi	v29.2d, #0000000000000000
      dc: 2f00e402     	movi	d2, #0000000000000000
      e0: 2f00e401     	movi	d1, #0000000000000000
      e4: 2f00e40f     	movi	d15, #0000000000000000
      e8: 2f00e40e     	movi	d14, #0000000000000000
      ec: 2f00e40d     	movi	d13, #0000000000000000
      f0: 2f00e40a     	movi	d10, #0000000000000000
      f4: 2f00e41c     	movi	d28, #0000000000000000
      f8: 2f00e41b     	movi	d27, #0000000000000000
      fc: 2d1d83e0     	stp	s0, s0, [sp, #0xec]
     100: 2f00e409     	movi	d9, #0000000000000000
     104: 2f00e408     	movi	d8, #0000000000000000
     108: 2d1e83e0     	stp	s0, s0, [sp, #0xf4]
     10c: 2f00e413     	movi	d19, #0000000000000000
     110: 2f00e404     	movi	d4, #0000000000000000
     114: bd00ffe0     	str	s0, [sp, #0xfc]
     118: 2f00e41e     	movi	d30, #0000000000000000
     11c: 6f00e412     	movi	v18.2d, #0000000000000000
     120: bd014be0     	str	s0, [sp, #0x148]
     124: 6f00e41f     	movi	v31.2d, #0000000000000000
     128: 6f00e406     	movi	v6.2d, #0000000000000000
     12c: bd014fe0     	str	s0, [sp, #0x14c]
     130: 6f00e407     	movi	v7.2d, #0000000000000000
     134: 6f00e410     	movi	v16.2d, #0000000000000000
     138: bd00cfe3     	str	s3, [sp, #0xcc]
     13c: 6f00e411     	movi	v17.2d, #0000000000000000
     140: 2d150fe3     	stp	s3, s3, [sp, #0xa8]
     144: 6f00e403     	movi	v3.2d, #0000000000000000
     148: 3d8037e5     	str	q5, [sp, #0xd0]
     14c: 3d802fe5     	str	q5, [sp, #0xb0]
     150: ad0217e5     	stp	q5, q5, [sp, #0x40]
     154: ad0317e5     	stp	q5, q5, [sp, #0x60]
     158: ad0417e5     	stp	q5, q5, [sp, #0x80]
     15c: 3d800fe5     	str	q5, [sp, #0x30]
     160: 8b150ad8     	add	x24, x22, x21, lsl #2
     164: ad004307     	stp	q7, q16, [x24]
     168: bd40abe7     	ldr	s7, [sp, #0xa8]
     16c: 8b090b19     	add	x25, x24, x9, lsl #2
     170: 3d800b11     	str	q17, [x24, #0x20]
     174: 8b0a0b1a     	add	x26, x24, x10, lsl #2
     178: 2d061f1e     	stp	s30, s7, [x24, #0x30]
     17c: bd40afe7     	ldr	s7, [sp, #0xac]
     180: bd003b07     	str	s7, [x24, #0x38]
     184: bd40cfe7     	ldr	s7, [sp, #0xcc]
     188: bd003f07     	str	s7, [x24, #0x3c]
     18c: 3dc00fe7     	ldr	q7, [sp, #0x30]
     190: 3d800b26     	str	q6, [x25, #0x20]
     194: ad001727     	stp	q7, q5, [x25]
     198: 2d5d9be5     	ldp	s5, s6, [sp, #0xec]
     19c: 2d061726     	stp	s6, s5, [x25, #0x30]
     1a0: 2d5e97e6     	ldp	s6, s5, [sp, #0xf4]
     1a4: 2d071726     	stp	s6, s5, [x25, #0x38]
     1a8: ad429be5     	ldp	q5, q6, [sp, #0x50]
     1ac: 2d070742     	stp	s2, s1, [x26, #0x38]
     1b0: ad440be1     	ldp	q1, q2, [sp, #0x80]
     1b4: 8b0c0b19     	add	x25, x24, x12, lsl #2
     1b8: ad001746     	stp	q6, q5, [x26]
     1bc: 3dc013e5     	ldr	q5, [sp, #0x40]
     1c0: bd40ffe6     	ldr	s6, [sp, #0xfc]
     1c4: 3d800b45     	str	q5, [x26, #0x20]
     1c8: bd414be5     	ldr	s5, [sp, #0x148]
     1cc: 2d061746     	stp	s6, s5, [x26, #0x30]
     1d0: 8b0b0b1a     	add	x26, x24, x11, lsl #2
     1d4: 8b0e0b18     	add	x24, x24, x14, lsl #2
     1d8: ad000722     	stp	q2, q1, [x25]
     1dc: 3dc01fe1     	ldr	q1, [sp, #0x70]
     1e0: 2d063f20     	stp	s0, s15, [x25, #0x30]
     1e4: bd414fe0     	ldr	s0, [sp, #0x14c]
     1e8: 3d800b21     	str	q1, [x25, #0x20]
     1ec: 3dc037e1     	ldr	q1, [sp, #0xd0]
     1f0: 2d07032e     	stp	s14, s0, [x25, #0x38]
     1f4: 3dc02fe0     	ldr	q0, [sp, #0xb0]
     1f8: 3d800b5f     	str	q31, [x26, #0x20]
     1fc: ad000341     	stp	q1, q0, [x26]
     200: 2d062b4d     	stp	s13, s10, [x26, #0x30]
     204: 2d076f5c     	stp	s28, s27, [x26, #0x38]
     208: bd000309     	str	s9, [x24]
     20c: 3c80431d     	stur	q29, [x24, #0x4]
     210: 3c814303     	stur	q3, [x24, #0x14]
     214: 3c824312     	stur	q18, [x24, #0x24]
     218: 2d06cf08     	stp	s8, s19, [x24, #0x34]
     21c: bd003f04     	str	s4, [x24, #0x3c]
     220: 910042b5     	add	x21, x21, #0x10
     224: 910102f7     	add	x23, x23, #0x40
     228: eb0902bf     	cmp	x21, x9
     22c: 54fff30a     	b.ge	0x8c <sgemm_full_blocked_6x16+0x8c>
     230: eb0f011f     	cmp	x8, x15
     234: 54ffff6a     	b.ge	0x220 <sgemm_full_blocked_6x16+0x220>
     238: eb1302bf     	cmp	x21, x19
     23c: 54ffff2a     	b.ge	0x220 <sgemm_full_blocked_6x16+0x220>
     240: 7100045f     	cmp	w2, #0x1
     244: 54fff44b     	b.lt	0xcc <sgemm_full_blocked_6x16+0xcc>
     248: 2f00e403     	movi	d3, #0000000000000000
     24c: 6f00e41d     	movi	v29.2d, #0000000000000000
     250: aa1f03f8     	mov	x24, xzr
     254: 2f00e41e     	movi	d30, #0000000000000000
     258: 2f00e400     	movi	d0, #0000000000000000
     25c: aa1703f9     	mov	x25, x23
     260: 2f00e404     	movi	d4, #0000000000000000
     264: 2f00e413     	movi	d19, #0000000000000000
     268: 2f00e408     	movi	d8, #0000000000000000
     26c: 2f00e409     	movi	d9, #0000000000000000
     270: 2f00e41b     	movi	d27, #0000000000000000
     274: 2f00e41c     	movi	d28, #0000000000000000
     278: bd014be3     	str	s3, [sp, #0x148]
     27c: 2f00e40a     	movi	d10, #0000000000000000
     280: 2f00e40d     	movi	d13, #0000000000000000
     284: 2d1f0fe3     	stp	s3, s3, [sp, #0xf8]
     288: 2f00e40e     	movi	d14, #0000000000000000
     28c: 2f00e40f     	movi	d15, #0000000000000000
     290: 2d1e0fe3     	stp	s3, s3, [sp, #0xf0]
     294: 2f00e401     	movi	d1, #0000000000000000
     298: 2f00e402     	movi	d2, #0000000000000000
     29c: bd00efe3     	str	s3, [sp, #0xec]
     2a0: 6f00e403     	movi	v3.2d, #0000000000000000
     2a4: 6f00e412     	movi	v18.2d, #0000000000000000
     2a8: 2d1503e0     	stp	s0, s0, [sp, #0xa8]
     2ac: 6f00e405     	movi	v5.2d, #0000000000000000
     2b0: 6f00e41f     	movi	v31.2d, #0000000000000000
     2b4: bd00cfe0     	str	s0, [sp, #0xcc]
     2b8: 6f00e406     	movi	v6.2d, #0000000000000000
     2bc: 6f00e407     	movi	v7.2d, #0000000000000000
     2c0: bd014fe0     	str	s0, [sp, #0x14c]
     2c4: 6f00e410     	movi	v16.2d, #0000000000000000
     2c8: 6f00e411     	movi	v17.2d, #0000000000000000
     2cc: 3d8037e5     	str	q5, [sp, #0xd0]
     2d0: 3d802fe5     	str	q5, [sp, #0xb0]
     2d4: ad0217e5     	stp	q5, q5, [sp, #0x40]
     2d8: ad0317e5     	stp	q5, q5, [sp, #0x60]
     2dc: ad0417e5     	stp	q5, q5, [sp, #0x80]
     2e0: 3d800fe5     	str	q5, [sp, #0x30]
     2e4: 2d7f5b35     	ldp	s21, s22, [x25, #-0x8]
     2e8: 1e20414c     	fmov	s12, s10
     2ec: bd002fe4     	str	s4, [sp, #0x2c]
     2f0: bc786878     	ldr	s24, [x3, x24]
     2f4: 1e20436a     	fmov	s10, s27
     2f8: bd40abe4     	ldr	s4, [sp, #0xa8]
     2fc: bd400337     	ldr	s23, [x25]
     300: 1e20438b     	fmov	s11, s28
     304: bc786a99     	ldr	s25, [x20, x24]
     308: 3cdc433a     	ldur	q26, [x25, #-0x3c]
     30c: bd000ff3     	str	s19, [sp, #0xc]
     310: 1f151304     	fmadd	s4, s24, s21, s4
     314: 3cde8333     	ldur	q19, [x25, #-0x18]
     318: 3d8007f2     	str	q18, [sp, #0x10]
     31c: 3cdc8334     	ldur	q20, [x25, #-0x38]
     320: 4f981347     	fmla	v7.4s, v26.4s, v24.s[0]
     324: 3cdd8332     	ldur	q18, [x25, #-0x28]
     328: 5fb31b1e     	fmla	s30, s24, v19.s[3]
     32c: 6e12629b     	ext	v27.16b, v20.16b, v18.16b, #0xc
     330: 6e13625c     	ext	v28.16b, v18.16b, v19.16b, #0xc
     334: bd00abe4     	str	s4, [sp, #0xa8]
     338: bd40afe4     	ldr	s4, [sp, #0xac]
     33c: 1f161304     	fmadd	s4, s24, s22, s4
     340: 4f981370     	fmla	v16.4s, v27.4s, v24.s[0]
     344: 4f981391     	fmla	v17.4s, v28.4s, v24.s[0]
     348: 4f991365     	fmla	v5.4s, v27.4s, v25.s[0]
     34c: 4f991386     	fmla	v6.4s, v28.4s, v25.s[0]
     350: bd00afe4     	str	s4, [sp, #0xac]
     354: bd40cfe4     	ldr	s4, [sp, #0xcc]
     358: 1f171304     	fmadd	s4, s24, s23, s4
     35c: bc786a58     	ldr	s24, [x18, x24]
     360: 1f160b02     	fmadd	s2, s24, s22, s2
     364: 1f170701     	fmadd	s1, s24, s23, s1
     368: bd00cfe4     	str	s4, [sp, #0xcc]
     36c: 3dc00fe4     	ldr	q4, [sp, #0x30]
     370: 4f991344     	fmla	v4.4s, v26.4s, v25.s[0]
     374: 3d800fe4     	str	q4, [sp, #0x30]
     378: bd40f3e4     	ldr	s4, [sp, #0xf0]
     37c: 5fb31b24     	fmla	s4, s25, v19.s[3]
     380: bd00f3e4     	str	s4, [sp, #0xf0]
     384: bd40efe4     	ldr	s4, [sp, #0xec]
     388: 1f151324     	fmadd	s4, s25, s21, s4
     38c: bd00efe4     	str	s4, [sp, #0xec]
     390: bd40f7e4     	ldr	s4, [sp, #0xf4]
     394: 1f161324     	fmadd	s4, s25, s22, s4
     398: bd00f7e4     	str	s4, [sp, #0xf4]
     39c: bd40fbe4     	ldr	s4, [sp, #0xf8]
     3a0: 1f171324     	fmadd	s4, s25, s23, s4
     3a4: bc786819     	ldr	s25, [x0, x24]
     3a8: 5fb31b20     	fmla	s0, s25, v19.s[3]
     3ac: 1f153f2f     	fmadd	s15, s25, s21, s15
     3b0: 1f163b2e     	fmadd	s14, s25, s22, s14
     3b4: bd00fbe4     	str	s4, [sp, #0xf8]
     3b8: 3dc01be4     	ldr	q4, [sp, #0x60]
     3bc: 4f981344     	fmla	v4.4s, v26.4s, v24.s[0]
     3c0: 3d801be4     	str	q4, [sp, #0x60]
     3c4: 3dc017e4     	ldr	q4, [sp, #0x50]
     3c8: 4f981364     	fmla	v4.4s, v27.4s, v24.s[0]
     3cc: 3d8017e4     	str	q4, [sp, #0x50]
     3d0: 3dc013e4     	ldr	q4, [sp, #0x40]
     3d4: 4f981384     	fmla	v4.4s, v28.4s, v24.s[0]
     3d8: 3d8013e4     	str	q4, [sp, #0x40]
     3dc: bd40ffe4     	ldr	s4, [sp, #0xfc]
     3e0: 5fb31b04     	fmla	s4, s24, v19.s[3]
     3e4: bd00ffe4     	str	s4, [sp, #0xfc]
     3e8: bd414be4     	ldr	s4, [sp, #0x148]
     3ec: 1f151304     	fmadd	s4, s24, s21, s4
     3f0: bc7868d8     	ldr	s24, [x6, x24]
     3f4: 5fb31b0d     	fmla	s13, s24, v19.s[3]
     3f8: 4f98139f     	fmla	v31.4s, v28.4s, v24.s[0]
     3fc: bd014be4     	str	s4, [sp, #0x148]
     400: 3dc027e4     	ldr	q4, [sp, #0x90]
     404: 4f991344     	fmla	v4.4s, v26.4s, v25.s[0]
     408: 3d8027e4     	str	q4, [sp, #0x90]
     40c: 3dc023e4     	ldr	q4, [sp, #0x80]
     410: 4f991364     	fmla	v4.4s, v27.4s, v25.s[0]
     414: 3d8023e4     	str	q4, [sp, #0x80]
     418: 3dc01fe4     	ldr	q4, [sp, #0x70]
     41c: 4f991384     	fmla	v4.4s, v28.4s, v25.s[0]
     420: 1f162f1c     	fmadd	s28, s24, s22, s11
     424: 3d801fe4     	str	q4, [sp, #0x70]
     428: 4ea31c64     	mov	v4.16b, v3.16b
     42c: 1e204043     	fmov	s3, s2
     430: 1e204022     	fmov	s2, s1
     434: 1e204001     	fmov	s1, s0
     438: 1e2041e0     	fmov	s0, s15
     43c: 1e2041cf     	fmov	s15, s14
     440: bd414fee     	ldr	s14, [sp, #0x14c]
     444: 1f173b2e     	fmadd	s14, s25, s23, s14
     448: bc7868f9     	ldr	s25, [x7, x24]
     44c: 91001318     	add	x24, x24, #0x4
     450: eb18021f     	cmp	x16, x24
     454: 4f99129d     	fmla	v29.4s, v20.4s, v25.s[0]
     458: 1f152328     	fmadd	s8, s25, s21, s8
     45c: bd014fee     	str	s14, [sp, #0x14c]
     460: 1e2041ee     	fmov	s14, s15
     464: 1e20400f     	fmov	s15, s0
     468: 1e204020     	fmov	s0, s1
     46c: 1e204041     	fmov	s1, s2
     470: 1e204062     	fmov	s2, s3
     474: 4ea41c83     	mov	v3.16b, v4.16b
     478: 3dc037e4     	ldr	q4, [sp, #0xd0]
     47c: 4f981344     	fmla	v4.4s, v26.4s, v24.s[0]
     480: bc5c433a     	ldur	s26, [x25, #-0x3c]
     484: 8b0b0339     	add	x25, x25, x11
     488: 4f991243     	fmla	v3.4s, v18.4s, v25.s[0]
     48c: 3dc007f2     	ldr	q18, [sp, #0x10]
     490: 1f1a2729     	fmadd	s9, s25, s26, s9
     494: 4f991272     	fmla	v18.4s, v19.4s, v25.s[0]
     498: bd400ff3     	ldr	s19, [sp, #0xc]
     49c: 3d8037e4     	str	q4, [sp, #0xd0]
     4a0: 3dc02fe4     	ldr	q4, [sp, #0xb0]
     4a4: 1f164f33     	fmadd	s19, s25, s22, s19
     4a8: 4f981364     	fmla	v4.4s, v27.4s, v24.s[0]
     4ac: 1e20415b     	fmov	s27, s10
     4b0: 1f15330a     	fmadd	s10, s24, s21, s12
     4b4: 3d802fe4     	str	q4, [sp, #0xb0]
     4b8: bd402fe4     	ldr	s4, [sp, #0x2c]
     4bc: 1f176f1b     	fmadd	s27, s24, s23, s27
     4c0: 1f171324     	fmadd	s4, s25, s23, s4
     4c4: 54fff101     	b.ne	0x2e4 <sgemm_full_blocked_6x16+0x2e4>
     4c8: 17ffff26     	b	0x160 <sgemm_full_blocked_6x16+0x160>
     4cc: a9584ff4     	ldp	x20, x19, [sp, #0x180]
     4d0: f940a3fd     	ldr	x29, [sp, #0x140]
     4d4: a95757f6     	ldp	x22, x21, [sp, #0x170]
     4d8: a9565ff8     	ldp	x24, x23, [sp, #0x160]
     4dc: a95567fa     	ldp	x26, x25, [sp, #0x150]
     4e0: 6d5323e9     	ldp	d9, d8, [sp, #0x130]
     4e4: 6d522beb     	ldp	d11, d10, [sp, #0x120]
     4e8: 6d5133ed     	ldp	d13, d12, [sp, #0x110]
     4ec: 6d503bef     	ldp	d15, d14, [sp, #0x100]
     4f0: 910643ff     	add	sp, sp, #0x190
     4f4: d65f03c0     	ret
