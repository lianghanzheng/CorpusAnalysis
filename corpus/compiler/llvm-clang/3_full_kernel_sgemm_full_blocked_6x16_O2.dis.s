
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_6x16>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400152b     	b.lt	0x2a8 <sgemm_full_blocked_6x16+0x2a8>
       8: 6db933ed     	stp	d13, d12, [sp, #-0x70]!
       c: 6d012beb     	stp	d11, d10, [sp, #0x10]
      10: 6d0223e9     	stp	d9, d8, [sp, #0x20]
      14: a90367fa     	stp	x26, x25, [sp, #0x30]
      18: a9045ff8     	stp	x24, x23, [sp, #0x40]
      1c: a90557f6     	stp	x22, x21, [sp, #0x50]
      20: a9064ff4     	stp	x20, x19, [sp, #0x60]
      24: 531f7852     	lsl	w18, w2, #1
      28: 531e7446     	lsl	w6, w2, #2
      2c: 52800311     	mov	w17, #0x18              // =24
      30: 93407c29     	sxtw	x9, w1
      34: 937f7c2a     	sbfiz	x10, x1, #1, #32
      38: 937e7c2b     	sbfiz	x11, x1, #2, #32
      3c: 0b020247     	add	w7, w18, w2
      40: 0b0200d3     	add	w19, w6, w2
      44: d37e7c50     	ubfiz	x16, x2, #2, #32
      48: 9b317c51     	smull	x17, w2, w17
      4c: 2a0003ed     	mov	w13, w0
      50: 8b324872     	add	x18, x3, w18, uxtw #2
      54: 8b334860     	add	x0, x3, w19, uxtw #2
      58: 8b264866     	add	x6, x3, w6, uxtw #2
      5c: 8b274867     	add	x7, x3, w7, uxtw #2
      60: aa1f03e8     	mov	x8, xzr
      64: 8b09014c     	add	x12, x10, x9
      68: 8b09016e     	add	x14, x11, x9
      6c: d10015af     	sub	x15, x13, #0x5
      70: d1003d33     	sub	x19, x9, #0xf
      74: 8b100074     	add	x20, x3, x16
      78: 91008084     	add	x4, x4, #0x20
      7c: 1400000a     	b	0xa4 <sgemm_full_blocked_6x16+0xa4>
      80: 91001908     	add	x8, x8, #0x6
      84: 8b110063     	add	x3, x3, x17
      88: 8b110294     	add	x20, x20, x17
      8c: 8b110252     	add	x18, x18, x17
      90: eb0d011f     	cmp	x8, x13
      94: 8b110000     	add	x0, x0, x17
      98: 8b1100c6     	add	x6, x6, x17
      9c: 8b1100e7     	add	x7, x7, x17
      a0: 54000f62     	b.hs	0x28c <sgemm_full_blocked_6x16+0x28c>
      a4: 7100043f     	cmp	w1, #0x1
      a8: 54fffecb     	b.lt	0x80 <sgemm_full_blocked_6x16+0x80>
      ac: 1b087c36     	mul	w22, w1, w8
      b0: aa1f03f5     	mov	x21, xzr
      b4: aa0403f7     	mov	x23, x4
      b8: 8b3648b6     	add	x22, x5, w22, uxtw #2
      bc: 1400002f     	b	0x178 <sgemm_full_blocked_6x16+0x178>
      c0: 6f00e400     	movi	v0.2d, #0000000000000000
      c4: 6f00e401     	movi	v1.2d, #0000000000000000
      c8: 6f00e402     	movi	v2.2d, #0000000000000000
      cc: 6f00e403     	movi	v3.2d, #0000000000000000
      d0: 6f00e405     	movi	v5.2d, #0000000000000000
      d4: 6f00e407     	movi	v7.2d, #0000000000000000
      d8: 6f00e404     	movi	v4.2d, #0000000000000000
      dc: 6f00e406     	movi	v6.2d, #0000000000000000
      e0: 6f00e411     	movi	v17.2d, #0000000000000000
      e4: 6f00e413     	movi	v19.2d, #0000000000000000
      e8: 6f00e410     	movi	v16.2d, #0000000000000000
      ec: 6f00e412     	movi	v18.2d, #0000000000000000
      f0: 6f00e415     	movi	v21.2d, #0000000000000000
      f4: 6f00e417     	movi	v23.2d, #0000000000000000
      f8: 6f00e414     	movi	v20.2d, #0000000000000000
      fc: 6f00e416     	movi	v22.2d, #0000000000000000
     100: 6f00e419     	movi	v25.2d, #0000000000000000
     104: 6f00e41b     	movi	v27.2d, #0000000000000000
     108: 6f00e418     	movi	v24.2d, #0000000000000000
     10c: 6f00e41a     	movi	v26.2d, #0000000000000000
     110: 6f00e41d     	movi	v29.2d, #0000000000000000
     114: 6f00e41f     	movi	v31.2d, #0000000000000000
     118: 6f00e41c     	movi	v28.2d, #0000000000000000
     11c: 6f00e41e     	movi	v30.2d, #0000000000000000
     120: 8b150ad8     	add	x24, x22, x21, lsl #2
     124: 8b090b19     	add	x25, x24, x9, lsl #2
     128: 8b0a0b1a     	add	x26, x24, x10, lsl #2
     12c: ad007f1d     	stp	q29, q31, [x24]
     130: ad017b1c     	stp	q28, q30, [x24, #0x20]
     134: ad006f39     	stp	q25, q27, [x25]
     138: ad016b38     	stp	q24, q26, [x25, #0x20]
     13c: 8b0c0b19     	add	x25, x24, x12, lsl #2
     140: ad005f55     	stp	q21, q23, [x26]
     144: ad015b54     	stp	q20, q22, [x26, #0x20]
     148: 8b0b0b1a     	add	x26, x24, x11, lsl #2
     14c: 8b0e0b18     	add	x24, x24, x14, lsl #2
     150: ad004f31     	stp	q17, q19, [x25]
     154: ad014b30     	stp	q16, q18, [x25, #0x20]
     158: ad001f45     	stp	q5, q7, [x26]
     15c: ad011b44     	stp	q4, q6, [x26, #0x20]
     160: ad000700     	stp	q0, q1, [x24]
     164: ad010f02     	stp	q2, q3, [x24, #0x20]
     168: 910042b5     	add	x21, x21, #0x10
     16c: 910102f7     	add	x23, x23, #0x40
     170: eb0902bf     	cmp	x21, x9
     174: 54fff86a     	b.ge	0x80 <sgemm_full_blocked_6x16+0x80>
     178: eb0f011f     	cmp	x8, x15
     17c: 54ffff6a     	b.ge	0x168 <sgemm_full_blocked_6x16+0x168>
     180: eb1302bf     	cmp	x21, x19
     184: 54ffff2a     	b.ge	0x168 <sgemm_full_blocked_6x16+0x168>
     188: 7100045f     	cmp	w2, #0x1
     18c: 54fff9ab     	b.lt	0xc0 <sgemm_full_blocked_6x16+0xc0>
     190: 6f00e400     	movi	v0.2d, #0000000000000000
     194: 6f00e401     	movi	v1.2d, #0000000000000000
     198: aa1f03f8     	mov	x24, xzr
     19c: 6f00e402     	movi	v2.2d, #0000000000000000
     1a0: 6f00e403     	movi	v3.2d, #0000000000000000
     1a4: aa1703f9     	mov	x25, x23
     1a8: 6f00e405     	movi	v5.2d, #0000000000000000
     1ac: 6f00e407     	movi	v7.2d, #0000000000000000
     1b0: 6f00e404     	movi	v4.2d, #0000000000000000
     1b4: 6f00e406     	movi	v6.2d, #0000000000000000
     1b8: 6f00e411     	movi	v17.2d, #0000000000000000
     1bc: 6f00e413     	movi	v19.2d, #0000000000000000
     1c0: 6f00e410     	movi	v16.2d, #0000000000000000
     1c4: 6f00e412     	movi	v18.2d, #0000000000000000
     1c8: 6f00e415     	movi	v21.2d, #0000000000000000
     1cc: 6f00e417     	movi	v23.2d, #0000000000000000
     1d0: 6f00e414     	movi	v20.2d, #0000000000000000
     1d4: 6f00e416     	movi	v22.2d, #0000000000000000
     1d8: 6f00e419     	movi	v25.2d, #0000000000000000
     1dc: 6f00e41b     	movi	v27.2d, #0000000000000000
     1e0: 6f00e418     	movi	v24.2d, #0000000000000000
     1e4: 6f00e41a     	movi	v26.2d, #0000000000000000
     1e8: 6f00e41d     	movi	v29.2d, #0000000000000000
     1ec: 6f00e41f     	movi	v31.2d, #0000000000000000
     1f0: 6f00e41c     	movi	v28.2d, #0000000000000000
     1f4: 6f00e41e     	movi	v30.2d, #0000000000000000
     1f8: ad7f2b29     	ldp	q9, q10, [x25, #-0x20]
     1fc: bc786868     	ldr	s8, [x3, x24]
     200: ad40332b     	ldp	q11, q12, [x25]
     204: 8b0b0339     	add	x25, x25, x11
     208: bc786a8d     	ldr	s13, [x20, x24]
     20c: 4f88113d     	fmla	v29.4s, v9.4s, v8.s[0]
     210: 4f88115f     	fmla	v31.4s, v10.4s, v8.s[0]
     214: 4f88117c     	fmla	v28.4s, v11.4s, v8.s[0]
     218: 4f88119e     	fmla	v30.4s, v12.4s, v8.s[0]
     21c: bc786a48     	ldr	s8, [x18, x24]
     220: 4f8d1139     	fmla	v25.4s, v9.4s, v13.s[0]
     224: 4f8d115b     	fmla	v27.4s, v10.4s, v13.s[0]
     228: 4f8d1178     	fmla	v24.4s, v11.4s, v13.s[0]
     22c: 4f8d119a     	fmla	v26.4s, v12.4s, v13.s[0]
     230: bc7868ed     	ldr	s13, [x7, x24]
     234: 4f881135     	fmla	v21.4s, v9.4s, v8.s[0]
     238: 4f881157     	fmla	v23.4s, v10.4s, v8.s[0]
     23c: 4f881174     	fmla	v20.4s, v11.4s, v8.s[0]
     240: 4f881196     	fmla	v22.4s, v12.4s, v8.s[0]
     244: bc7868c8     	ldr	s8, [x6, x24]
     248: 4f8d1131     	fmla	v17.4s, v9.4s, v13.s[0]
     24c: 4f8d1153     	fmla	v19.4s, v10.4s, v13.s[0]
     250: 4f8d1170     	fmla	v16.4s, v11.4s, v13.s[0]
     254: 4f8d1192     	fmla	v18.4s, v12.4s, v13.s[0]
     258: bc78680d     	ldr	s13, [x0, x24]
     25c: 4f881125     	fmla	v5.4s, v9.4s, v8.s[0]
     260: 4f881147     	fmla	v7.4s, v10.4s, v8.s[0]
     264: 91001318     	add	x24, x24, #0x4
     268: 4f881164     	fmla	v4.4s, v11.4s, v8.s[0]
     26c: 4f881186     	fmla	v6.4s, v12.4s, v8.s[0]
     270: eb18021f     	cmp	x16, x24
     274: 4f8d1120     	fmla	v0.4s, v9.4s, v13.s[0]
     278: 4f8d1141     	fmla	v1.4s, v10.4s, v13.s[0]
     27c: 4f8d1162     	fmla	v2.4s, v11.4s, v13.s[0]
     280: 4f8d1183     	fmla	v3.4s, v12.4s, v13.s[0]
     284: 54fffba1     	b.ne	0x1f8 <sgemm_full_blocked_6x16+0x1f8>
     288: 17ffffa6     	b	0x120 <sgemm_full_blocked_6x16+0x120>
     28c: a9464ff4     	ldp	x20, x19, [sp, #0x60]
     290: a94557f6     	ldp	x22, x21, [sp, #0x50]
     294: a9445ff8     	ldp	x24, x23, [sp, #0x40]
     298: a94367fa     	ldp	x26, x25, [sp, #0x30]
     29c: 6d4223e9     	ldp	d9, d8, [sp, #0x20]
     2a0: 6d412beb     	ldp	d11, d10, [sp, #0x10]
     2a4: 6cc733ed     	ldp	d13, d12, [sp], #0x70
     2a8: d65f03c0     	ret
