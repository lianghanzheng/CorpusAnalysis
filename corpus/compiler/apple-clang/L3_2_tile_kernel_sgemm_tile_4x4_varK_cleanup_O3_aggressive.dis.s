
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_4x4_varK_cleanup>:
       0: 6dbe2beb     	stp	d11, d10, [sp, #-0x20]!
       4: 6d0123e9     	stp	d9, d8, [sp, #0x10]
       8: 6f00e400     	movi	v0.2d, #0000000000000000
       c: 6f00e401     	movi	v1.2d, #0000000000000000
      10: 7100101f     	cmp	w0, #0x4
      14: 6f00e402     	movi	v2.2d, #0000000000000000
      18: 6f00e403     	movi	v3.2d, #0000000000000000
      1c: 540004eb     	b.lt	0xb8 <sgemm_tile_4x4_varK_cleanup+0xb8>
      20: 2a0003e8     	mov	w8, w0
      24: 121e7009     	and	w9, w0, #0x7ffffffc
      28: 9100804a     	add	x10, x2, #0x20
      2c: 9100802b     	add	x11, x1, #0x20
      30: 5280006c     	mov	w12, #0x3               // =3
      34: 2d7c1564     	ldp	s4, s5, [x11, #-0x20]
      38: 9100118c     	add	x12, x12, #0x4
      3c: ad7f4546     	ldp	q6, q17, [x10, #-0x20]
      40: eb08019f     	cmp	x12, x8
      44: 2d7d4167     	ldp	s7, s16, [x11, #-0x18]
      48: 4f8410c0     	fmla	v0.4s, v6.4s, v4.s[0]
      4c: 4f8510c1     	fmla	v1.4s, v6.4s, v5.s[0]
      50: 4f8710c2     	fmla	v2.4s, v6.4s, v7.s[0]
      54: 4f9010c3     	fmla	v3.4s, v6.4s, v16.s[0]
      58: 2d7e1564     	ldp	s4, s5, [x11, #-0x10]
      5c: 2d7f1d66     	ldp	s6, s7, [x11, #-0x8]
      60: 4f841220     	fmla	v0.4s, v17.4s, v4.s[0]
      64: 4f851221     	fmla	v1.4s, v17.4s, v5.s[0]
      68: 4f861222     	fmla	v2.4s, v17.4s, v6.s[0]
      6c: 4f871223     	fmla	v3.4s, v17.4s, v7.s[0]
      70: 2d401564     	ldp	s4, s5, [x11]
      74: acc24546     	ldp	q6, q17, [x10], #0x40
      78: 2d414167     	ldp	s7, s16, [x11, #0x8]
      7c: 4f8410c0     	fmla	v0.4s, v6.4s, v4.s[0]
      80: 4f8510c1     	fmla	v1.4s, v6.4s, v5.s[0]
      84: 4f8710c2     	fmla	v2.4s, v6.4s, v7.s[0]
      88: 4f9010c3     	fmla	v3.4s, v6.4s, v16.s[0]
      8c: 2d421564     	ldp	s4, s5, [x11, #0x10]
      90: 2d431d66     	ldp	s6, s7, [x11, #0x18]
      94: 9101016b     	add	x11, x11, #0x40
      98: 4f841220     	fmla	v0.4s, v17.4s, v4.s[0]
      9c: 4f851221     	fmla	v1.4s, v17.4s, v5.s[0]
      a0: 4f861222     	fmla	v2.4s, v17.4s, v6.s[0]
      a4: 4f871223     	fmla	v3.4s, v17.4s, v7.s[0]
      a8: 54fffc63     	b.lo	0x34 <sgemm_tile_4x4_varK_cleanup+0x34>
      ac: 6b00013f     	cmp	w9, w0
      b0: 540000ab     	b.lt	0xc4 <sgemm_tile_4x4_varK_cleanup+0xc4>
      b4: 14000092     	b	0x2fc <sgemm_tile_4x4_varK_cleanup+0x2fc>
      b8: 2a1f03e9     	mov	w9, wzr
      bc: 6b0003ff     	cmp	wzr, w0
      c0: 540011ea     	b.ge	0x2fc <sgemm_tile_4x4_varK_cleanup+0x2fc>
      c4: 2a2903e8     	mvn	w8, w9
      c8: 0b00010a     	add	w10, w8, w0
      cc: 2a0903e8     	mov	w8, w9
      d0: 71001d5f     	cmp	w10, #0x7
      d4: 54000f83     	b.lo	0x2c4 <sgemm_tile_4x4_varK_cleanup+0x2c4>
      d8: 531e752b     	lsl	w11, w9, #2
      dc: 531e7549     	lsl	w9, w10, #2
      e0: 521e756c     	eor	w12, w11, #0xfffffffc
      e4: 6b09019f     	cmp	w12, w9
      e8: 54000ee3     	b.lo	0x2c4 <sgemm_tile_4x4_varK_cleanup+0x2c4>
      ec: 521e796c     	eor	w12, w11, #0xfffffffd
      f0: 6b09019f     	cmp	w12, w9
      f4: 54000e83     	b.lo	0x2c4 <sgemm_tile_4x4_varK_cleanup+0x2c4>
      f8: 531e740c     	lsl	w12, w0, #2
      fc: 5100118c     	sub	w12, w12, #0x4
     100: 6b0b019f     	cmp	w12, w11
     104: 54000e03     	b.lo	0x2c4 <sgemm_tile_4x4_varK_cleanup+0x2c4>
     108: 521f796c     	eor	w12, w11, #0xfffffffe
     10c: 6b09019f     	cmp	w12, w9
     110: 54000da3     	b.lo	0x2c4 <sgemm_tile_4x4_varK_cleanup+0x2c4>
     114: 531e7d49     	lsr	w9, w10, #30
     118: 35000d69     	cbnz	w9, 0x2c4 <sgemm_tile_4x4_varK_cleanup+0x2c4>
     11c: 6f00e41a     	movi	v26.2d, #0000000000000000
     120: 6f00e419     	movi	v25.2d, #0000000000000000
     124: 91000549     	add	x9, x10, #0x1
     128: 6f00e407     	movi	v7.2d, #0000000000000000
     12c: 6f00e405     	movi	v5.2d, #0000000000000000
     130: 927e792a     	and	x10, x9, #0x1fffffffc
     134: 6f00e404     	movi	v4.2d, #0000000000000000
     138: 6f00e418     	movi	v24.2d, #0000000000000000
     13c: 8b080148     	add	x8, x10, x8
     140: 6f00e416     	movi	v22.2d, #0000000000000000
     144: 6f00e411     	movi	v17.2d, #0000000000000000
     148: aa0a03ec     	mov	x12, x10
     14c: 6e04041a     	mov	v26.s[0], v0.s[0]
     150: 6e042419     	mov	v25.s[0], v0.s[1]
     154: 6f00e406     	movi	v6.2d, #0000000000000000
     158: 6e044407     	mov	v7.s[0], v0.s[2]
     15c: 6f00e417     	movi	v23.2d, #0000000000000000
     160: 6f00e415     	movi	v21.2d, #0000000000000000
     164: 6f00e412     	movi	v18.2d, #0000000000000000
     168: 6f00e410     	movi	v16.2d, #0000000000000000
     16c: 6f00e414     	movi	v20.2d, #0000000000000000
     170: 6e046405     	mov	v5.s[0], v0.s[3]
     174: 6f00e400     	movi	v0.2d, #0000000000000000
     178: 6f00e413     	movi	v19.2d, #0000000000000000
     17c: 6e040438     	mov	v24.s[0], v1.s[0]
     180: 6e042436     	mov	v22.s[0], v1.s[1]
     184: 6e044431     	mov	v17.s[0], v1.s[2]
     188: 6e046426     	mov	v6.s[0], v1.s[3]
     18c: 6e040457     	mov	v23.s[0], v2.s[0]
     190: 6e042455     	mov	v21.s[0], v2.s[1]
     194: 6e044452     	mov	v18.s[0], v2.s[2]
     198: 6e046450     	mov	v16.s[0], v2.s[3]
     19c: 6e040474     	mov	v20.s[0], v3.s[0]
     1a0: 6e042460     	mov	v0.s[0], v3.s[1]
     1a4: 6e044473     	mov	v19.s[0], v3.s[2]
     1a8: 6e046464     	mov	v4.s[0], v3.s[3]
     1ac: d37e7d6d     	ubfiz	x13, x11, #2, #32
     1b0: f100118c     	subs	x12, x12, #0x4
     1b4: 1100416b     	add	w11, w11, #0x10
     1b8: 8b0d002e     	add	x14, x1, x13
     1bc: 8b0d004d     	add	x13, x2, x13
     1c0: 4c4009db     	ld4	{ v27.4s, v28.4s, v29.4s, v30.4s }, [x14]
     1c4: 4c4009a8     	ld4	{ v8.4s, v9.4s, v10.4s, v11.4s }, [x13]
     1c8: 4e3bcd1a     	fmla	v26.4s, v8.4s, v27.4s
     1cc: 4e3bcd39     	fmla	v25.4s, v9.4s, v27.4s
     1d0: 4e3bcd47     	fmla	v7.4s, v10.4s, v27.4s
     1d4: 4e3bcd65     	fmla	v5.4s, v11.4s, v27.4s
     1d8: 4e3ccd18     	fmla	v24.4s, v8.4s, v28.4s
     1dc: 4e3ccd36     	fmla	v22.4s, v9.4s, v28.4s
     1e0: 4e3ccd51     	fmla	v17.4s, v10.4s, v28.4s
     1e4: 4e3ccd66     	fmla	v6.4s, v11.4s, v28.4s
     1e8: 4e3dcd17     	fmla	v23.4s, v8.4s, v29.4s
     1ec: 4e3dcd35     	fmla	v21.4s, v9.4s, v29.4s
     1f0: 4e3dcd52     	fmla	v18.4s, v10.4s, v29.4s
     1f4: 4e3dcd70     	fmla	v16.4s, v11.4s, v29.4s
     1f8: 4e3ecd14     	fmla	v20.4s, v8.4s, v30.4s
     1fc: 4e3ecd20     	fmla	v0.4s, v9.4s, v30.4s
     200: 4e3ecd53     	fmla	v19.4s, v10.4s, v30.4s
     204: 4e3ecd64     	fmla	v4.4s, v11.4s, v30.4s
     208: 54fffd21     	b.ne	0x1ac <sgemm_tile_4x4_varK_cleanup+0x1ac>
     20c: 6e3ad741     	faddp	v1.4s, v26.4s, v26.4s
     210: 6e39d722     	faddp	v2.4s, v25.4s, v25.4s
     214: eb0a013f     	cmp	x9, x10
     218: 6e38d703     	faddp	v3.4s, v24.4s, v24.4s
     21c: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
     220: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
     224: 6e35d6b5     	faddp	v21.4s, v21.4s, v21.4s
     228: 6e34d694     	faddp	v20.4s, v20.4s, v20.4s
     22c: 6e20d418     	faddp	v24.4s, v0.4s, v0.4s
     230: 6e27d4e7     	faddp	v7.4s, v7.4s, v7.4s
     234: 6e31d631     	faddp	v17.4s, v17.4s, v17.4s
     238: 6e32d652     	faddp	v18.4s, v18.4s, v18.4s
     23c: 7e30d820     	faddp	s0, v1.2s
     240: 7e30d859     	faddp	s25, v2.2s
     244: 6e33d673     	faddp	v19.4s, v19.4s, v19.4s
     248: 7e30d861     	faddp	s1, v3.2s
     24c: 7e30dad6     	faddp	s22, v22.2s
     250: 7e30dae2     	faddp	s2, v23.2s
     254: 7e30dab5     	faddp	s21, v21.2s
     258: 7e30da83     	faddp	s3, v20.2s
     25c: 7e30db14     	faddp	s20, v24.2s
     260: 7e30d8e7     	faddp	s7, v7.2s
     264: 6e25d4a5     	faddp	v5.4s, v5.4s, v5.4s
     268: 7e30da31     	faddp	s17, v17.2s
     26c: 6e26d4c6     	faddp	v6.4s, v6.4s, v6.4s
     270: 7e30da52     	faddp	s18, v18.2s
     274: 6e30d610     	faddp	v16.4s, v16.4s, v16.4s
     278: 7e30da73     	faddp	s19, v19.2s
     27c: 6e24d484     	faddp	v4.4s, v4.4s, v4.4s
     280: 6e0c0720     	mov	v0.s[1], v25.s[0]
     284: 6e0c06c1     	mov	v1.s[1], v22.s[0]
     288: 6e0c06a2     	mov	v2.s[1], v21.s[0]
     28c: 6e0c0683     	mov	v3.s[1], v20.s[0]
     290: 7e30d8a5     	faddp	s5, v5.2s
     294: 7e30d8c6     	faddp	s6, v6.2s
     298: 7e30da10     	faddp	s16, v16.2s
     29c: 7e30d884     	faddp	s4, v4.2s
     2a0: 6e1404e0     	mov	v0.s[2], v7.s[0]
     2a4: 6e140621     	mov	v1.s[2], v17.s[0]
     2a8: 6e140642     	mov	v2.s[2], v18.s[0]
     2ac: 6e140663     	mov	v3.s[2], v19.s[0]
     2b0: 6e1c04a0     	mov	v0.s[3], v5.s[0]
     2b4: 6e1c04c1     	mov	v1.s[3], v6.s[0]
     2b8: 6e1c0602     	mov	v2.s[3], v16.s[0]
     2bc: 6e1c0483     	mov	v3.s[3], v4.s[0]
     2c0: 540001e0     	b.eq	0x2fc <sgemm_tile_4x4_varK_cleanup+0x2fc>
     2c4: 531e7509     	lsl	w9, w8, #2
     2c8: d37e7d2a     	ubfiz	x10, x9, #2, #32
     2cc: 11000508     	add	w8, w8, #0x1
     2d0: 11001129     	add	w9, w9, #0x4
     2d4: 6b00011f     	cmp	w8, w0
     2d8: 8b0a002b     	add	x11, x1, x10
     2dc: 3cea6844     	ldr	q4, [x2, x10]
     2e0: 2d401965     	ldp	s5, s6, [x11]
     2e4: 2d414167     	ldp	s7, s16, [x11, #0x8]
     2e8: 4f851080     	fmla	v0.4s, v4.4s, v5.s[0]
     2ec: 4f861081     	fmla	v1.4s, v4.4s, v6.s[0]
     2f0: 4f871082     	fmla	v2.4s, v4.4s, v7.s[0]
     2f4: 4f901083     	fmla	v3.4s, v4.4s, v16.s[0]
     2f8: 54fffe8b     	b.lt	0x2c8 <sgemm_tile_4x4_varK_cleanup+0x2c8>
     2fc: 6d4123e9     	ldp	d9, d8, [sp, #0x10]
     300: ad000460     	stp	q0, q1, [x3]
     304: ad010c62     	stp	q2, q3, [x3, #0x20]
     308: 6cc22beb     	ldp	d11, d10, [sp], #0x20
     30c: d65f03c0     	ret
