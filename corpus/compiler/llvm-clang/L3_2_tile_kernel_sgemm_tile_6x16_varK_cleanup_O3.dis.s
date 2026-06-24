
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_6x16_varK_cleanup>:
       0: 6dbc3bef     	stp	d15, d14, [sp, #-0x40]!
       4: 6d0133ed     	stp	d13, d12, [sp, #0x10]
       8: 6d022beb     	stp	d11, d10, [sp, #0x20]
       c: 6d0323e9     	stp	d9, d8, [sp, #0x30]
      10: 6f00e400     	movi	v0.2d, #0000000000000000
      14: 6f00e401     	movi	v1.2d, #0000000000000000
      18: 7100101f     	cmp	w0, #0x4
      1c: 6f00e402     	movi	v2.2d, #0000000000000000
      20: 6f00e403     	movi	v3.2d, #0000000000000000
      24: 6f00e404     	movi	v4.2d, #0000000000000000
      28: 6f00e405     	movi	v5.2d, #0000000000000000
      2c: 6f00e406     	movi	v6.2d, #0000000000000000
      30: 6f00e407     	movi	v7.2d, #0000000000000000
      34: 6f00e410     	movi	v16.2d, #0000000000000000
      38: 6f00e411     	movi	v17.2d, #0000000000000000
      3c: 6f00e412     	movi	v18.2d, #0000000000000000
      40: 6f00e413     	movi	v19.2d, #0000000000000000
      44: 6f00e414     	movi	v20.2d, #0000000000000000
      48: 6f00e415     	movi	v21.2d, #0000000000000000
      4c: 6f00e416     	movi	v22.2d, #0000000000000000
      50: 6f00e417     	movi	v23.2d, #0000000000000000
      54: 6f00e418     	movi	v24.2d, #0000000000000000
      58: 6f00e419     	movi	v25.2d, #0000000000000000
      5c: 6f00e41a     	movi	v26.2d, #0000000000000000
      60: 6f00e41b     	movi	v27.2d, #0000000000000000
      64: 6f00e41c     	movi	v28.2d, #0000000000000000
      68: 6f00e41d     	movi	v29.2d, #0000000000000000
      6c: 6f00e41e     	movi	v30.2d, #0000000000000000
      70: 6f00e41f     	movi	v31.2d, #0000000000000000
      74: 5400108b     	b.lt	0x284 <sgemm_tile_6x16_varK_cleanup+0x284>
      78: 2a0003e8     	mov	w8, w0
      7c: 9100c029     	add	x9, x1, #0x30
      80: 9102004a     	add	x10, x2, #0x80
      84: 5280006b     	mov	w11, #0x3               // =3
      88: 2d7a3529     	ldp	s9, s13, [x9, #-0x30]
      8c: aa0903ec     	mov	x12, x9
      90: ad7c2d4a     	ldp	q10, q11, [x10, #-0x80]
      94: 9100116b     	add	x11, x11, #0x4
      98: ad7d214c     	ldp	q12, q8, [x10, #-0x60]
      9c: eb08017f     	cmp	x11, x8
      a0: 4f891140     	fmla	v0.4s, v10.4s, v9.s[0]
      a4: 4f891161     	fmla	v1.4s, v11.4s, v9.s[0]
      a8: 4f891182     	fmla	v2.4s, v12.4s, v9.s[0]
      ac: 4f891103     	fmla	v3.4s, v8.4s, v9.s[0]
      b0: 4f8d1144     	fmla	v4.4s, v10.4s, v13.s[0]
      b4: 4f8d1165     	fmla	v5.4s, v11.4s, v13.s[0]
      b8: 4f8d1186     	fmla	v6.4s, v12.4s, v13.s[0]
      bc: 4f8d1107     	fmla	v7.4s, v8.4s, v13.s[0]
      c0: 2d7b3529     	ldp	s9, s13, [x9, #-0x28]
      c4: 4f891150     	fmla	v16.4s, v10.4s, v9.s[0]
      c8: 4f891171     	fmla	v17.4s, v11.4s, v9.s[0]
      cc: 4f891192     	fmla	v18.4s, v12.4s, v9.s[0]
      d0: 4f891113     	fmla	v19.4s, v8.4s, v9.s[0]
      d4: 4f8d1154     	fmla	v20.4s, v10.4s, v13.s[0]
      d8: 4f8d1175     	fmla	v21.4s, v11.4s, v13.s[0]
      dc: 4f8d1196     	fmla	v22.4s, v12.4s, v13.s[0]
      e0: 4f8d1117     	fmla	v23.4s, v8.4s, v13.s[0]
      e4: 2d7c3529     	ldp	s9, s13, [x9, #-0x20]
      e8: 4f891158     	fmla	v24.4s, v10.4s, v9.s[0]
      ec: 4f891179     	fmla	v25.4s, v11.4s, v9.s[0]
      f0: 4f89119a     	fmla	v26.4s, v12.4s, v9.s[0]
      f4: 4f89111b     	fmla	v27.4s, v8.4s, v9.s[0]
      f8: 4f8d115c     	fmla	v28.4s, v10.4s, v13.s[0]
      fc: 4f8d117d     	fmla	v29.4s, v11.4s, v13.s[0]
     100: 4f8d119e     	fmla	v30.4s, v12.4s, v13.s[0]
     104: ad7e254a     	ldp	q10, q9, [x10, #-0x40]
     108: 4f8d111f     	fmla	v31.4s, v8.4s, v13.s[0]
     10c: ad7f214b     	ldp	q11, q8, [x10, #-0x20]
     110: 2d7d352c     	ldp	s12, s13, [x9, #-0x18]
     114: 4f8c1140     	fmla	v0.4s, v10.4s, v12.s[0]
     118: 4f8c1121     	fmla	v1.4s, v9.4s, v12.s[0]
     11c: 4f8c1162     	fmla	v2.4s, v11.4s, v12.s[0]
     120: 4f8c1103     	fmla	v3.4s, v8.4s, v12.s[0]
     124: 4f8d1144     	fmla	v4.4s, v10.4s, v13.s[0]
     128: 4f8d1125     	fmla	v5.4s, v9.4s, v13.s[0]
     12c: 4f8d1166     	fmla	v6.4s, v11.4s, v13.s[0]
     130: 4f8d1107     	fmla	v7.4s, v8.4s, v13.s[0]
     134: 2d7e352c     	ldp	s12, s13, [x9, #-0x10]
     138: 4f8c1150     	fmla	v16.4s, v10.4s, v12.s[0]
     13c: 4f8c1131     	fmla	v17.4s, v9.4s, v12.s[0]
     140: 4f8c1172     	fmla	v18.4s, v11.4s, v12.s[0]
     144: 4f8c1113     	fmla	v19.4s, v8.4s, v12.s[0]
     148: 4f8d1154     	fmla	v20.4s, v10.4s, v13.s[0]
     14c: 4f8d1135     	fmla	v21.4s, v9.4s, v13.s[0]
     150: 4f8d1176     	fmla	v22.4s, v11.4s, v13.s[0]
     154: 4f8d1117     	fmla	v23.4s, v8.4s, v13.s[0]
     158: 2d7f352c     	ldp	s12, s13, [x9, #-0x8]
     15c: 4f8c1158     	fmla	v24.4s, v10.4s, v12.s[0]
     160: 4f8c1139     	fmla	v25.4s, v9.4s, v12.s[0]
     164: 4f8c117a     	fmla	v26.4s, v11.4s, v12.s[0]
     168: 4f8c111b     	fmla	v27.4s, v8.4s, v12.s[0]
     16c: 4f8d115c     	fmla	v28.4s, v10.4s, v13.s[0]
     170: 4ddfc98a     	ld1r	{ v10.4s }, [x12], #4
     174: 4f8d113d     	fmla	v29.4s, v9.4s, v13.s[0]
     178: 4f8d117e     	fmla	v30.4s, v11.4s, v13.s[0]
     17c: ad402d49     	ldp	q9, q11, [x10]
     180: 4f8d111f     	fmla	v31.4s, v8.4s, v13.s[0]
     184: ad41214c     	ldp	q12, q8, [x10, #0x20]
     188: bd40018d     	ldr	s13, [x12]
     18c: 4e2acd20     	fmla	v0.4s, v9.4s, v10.4s
     190: 4e2acd61     	fmla	v1.4s, v11.4s, v10.4s
     194: 4e2acd82     	fmla	v2.4s, v12.4s, v10.4s
     198: 4e2acd03     	fmla	v3.4s, v8.4s, v10.4s
     19c: 4f8d1124     	fmla	v4.4s, v9.4s, v13.s[0]
     1a0: 4f8d1165     	fmla	v5.4s, v11.4s, v13.s[0]
     1a4: 4f8d1186     	fmla	v6.4s, v12.4s, v13.s[0]
     1a8: 4f8d1107     	fmla	v7.4s, v8.4s, v13.s[0]
     1ac: 2d41352a     	ldp	s10, s13, [x9, #0x8]
     1b0: 4f8a1130     	fmla	v16.4s, v9.4s, v10.s[0]
     1b4: 4f8a1171     	fmla	v17.4s, v11.4s, v10.s[0]
     1b8: 4f8a1192     	fmla	v18.4s, v12.4s, v10.s[0]
     1bc: 4f8a1113     	fmla	v19.4s, v8.4s, v10.s[0]
     1c0: 4f8d1134     	fmla	v20.4s, v9.4s, v13.s[0]
     1c4: 4f8d1175     	fmla	v21.4s, v11.4s, v13.s[0]
     1c8: 4f8d1196     	fmla	v22.4s, v12.4s, v13.s[0]
     1cc: 4f8d1117     	fmla	v23.4s, v8.4s, v13.s[0]
     1d0: 2d42352a     	ldp	s10, s13, [x9, #0x10]
     1d4: 4f8a1138     	fmla	v24.4s, v9.4s, v10.s[0]
     1d8: 4f8a1179     	fmla	v25.4s, v11.4s, v10.s[0]
     1dc: 4f8a119a     	fmla	v26.4s, v12.4s, v10.s[0]
     1e0: 4f8a111b     	fmla	v27.4s, v8.4s, v10.s[0]
     1e4: 4f8d113c     	fmla	v28.4s, v9.4s, v13.s[0]
     1e8: 4f8d117d     	fmla	v29.4s, v11.4s, v13.s[0]
     1ec: 4f8d119e     	fmla	v30.4s, v12.4s, v13.s[0]
     1f0: ad422d4a     	ldp	q10, q11, [x10, #0x40]
     1f4: 4f8d111f     	fmla	v31.4s, v8.4s, v13.s[0]
     1f8: ad433148     	ldp	q8, q12, [x10, #0x60]
     1fc: 2d433529     	ldp	s9, s13, [x9, #0x18]
     200: 9104014a     	add	x10, x10, #0x100
     204: 4f891140     	fmla	v0.4s, v10.4s, v9.s[0]
     208: 4f891161     	fmla	v1.4s, v11.4s, v9.s[0]
     20c: 4f891102     	fmla	v2.4s, v8.4s, v9.s[0]
     210: 4f891183     	fmla	v3.4s, v12.4s, v9.s[0]
     214: 4f8d1144     	fmla	v4.4s, v10.4s, v13.s[0]
     218: 4f8d1165     	fmla	v5.4s, v11.4s, v13.s[0]
     21c: 4f8d1106     	fmla	v6.4s, v8.4s, v13.s[0]
     220: 4f8d1187     	fmla	v7.4s, v12.4s, v13.s[0]
     224: 2d443529     	ldp	s9, s13, [x9, #0x20]
     228: 4f891150     	fmla	v16.4s, v10.4s, v9.s[0]
     22c: 4f891171     	fmla	v17.4s, v11.4s, v9.s[0]
     230: 4f891112     	fmla	v18.4s, v8.4s, v9.s[0]
     234: 4f891193     	fmla	v19.4s, v12.4s, v9.s[0]
     238: 4f8d1154     	fmla	v20.4s, v10.4s, v13.s[0]
     23c: 4f8d1175     	fmla	v21.4s, v11.4s, v13.s[0]
     240: 4f8d1116     	fmla	v22.4s, v8.4s, v13.s[0]
     244: 4f8d1197     	fmla	v23.4s, v12.4s, v13.s[0]
     248: 2d453529     	ldp	s9, s13, [x9, #0x28]
     24c: 91018129     	add	x9, x9, #0x60
     250: 4f891158     	fmla	v24.4s, v10.4s, v9.s[0]
     254: 4f891179     	fmla	v25.4s, v11.4s, v9.s[0]
     258: 4f89111a     	fmla	v26.4s, v8.4s, v9.s[0]
     25c: 4f89119b     	fmla	v27.4s, v12.4s, v9.s[0]
     260: 4f8d115c     	fmla	v28.4s, v10.4s, v13.s[0]
     264: 4f8d117d     	fmla	v29.4s, v11.4s, v13.s[0]
     268: 4f8d111e     	fmla	v30.4s, v8.4s, v13.s[0]
     26c: 4f8d119f     	fmla	v31.4s, v12.4s, v13.s[0]
     270: 54fff0c3     	b.lo	0x88 <sgemm_tile_6x16_varK_cleanup+0x88>
     274: 121e7008     	and	w8, w0, #0x7ffffffc
     278: 6b00011f     	cmp	w8, w0
     27c: 540000ab     	b.lt	0x290 <sgemm_tile_6x16_varK_cleanup+0x290>
     280: 1400002f     	b	0x33c <sgemm_tile_6x16_varK_cleanup+0x33c>
     284: 2a1f03e8     	mov	w8, wzr
     288: 6b00011f     	cmp	w8, w0
     28c: 5400058a     	b.ge	0x33c <sgemm_tile_6x16_varK_cleanup+0x33c>
     290: 52800309     	mov	w9, #0x18               // =24
     294: 9ba9050a     	umaddl	x10, w8, w9, x1
     298: d37c7d09     	ubfiz	x9, x8, #4, #32
     29c: 9100314a     	add	x10, x10, #0xc
     2a0: 927c6d2b     	and	x11, x9, #0xfffffff0
     2a4: aa0a03ec     	mov	x12, x10
     2a8: bc5fc14a     	ldur	s10, [x10, #-0x4]
     2ac: 8b0b084b     	add	x11, x2, x11, lsl #2
     2b0: 2d7ea548     	ldp	s8, s9, [x10, #-0xc]
     2b4: 4ddfc98b     	ld1r	{ v11.4s }, [x12], #4
     2b8: 11000508     	add	w8, w8, #0x1
     2bc: ad40356c     	ldp	q12, q13, [x11]
     2c0: 6b08001f     	cmp	w0, w8
     2c4: ad413d6e     	ldp	q14, q15, [x11, #0x20]
     2c8: 91004129     	add	x9, x9, #0x10
     2cc: 4f881180     	fmla	v0.4s, v12.4s, v8.s[0]
     2d0: 4f8811a1     	fmla	v1.4s, v13.4s, v8.s[0]
     2d4: 4f8811c2     	fmla	v2.4s, v14.4s, v8.s[0]
     2d8: 4f8811e3     	fmla	v3.4s, v15.4s, v8.s[0]
     2dc: bd400188     	ldr	s8, [x12]
     2e0: 4f891184     	fmla	v4.4s, v12.4s, v9.s[0]
     2e4: 4f8911a5     	fmla	v5.4s, v13.4s, v9.s[0]
     2e8: 4f8911c6     	fmla	v6.4s, v14.4s, v9.s[0]
     2ec: 4f8911e7     	fmla	v7.4s, v15.4s, v9.s[0]
     2f0: bd400949     	ldr	s9, [x10, #0x8]
     2f4: 4f8a1190     	fmla	v16.4s, v12.4s, v10.s[0]
     2f8: 4f8a11b1     	fmla	v17.4s, v13.4s, v10.s[0]
     2fc: 9100614a     	add	x10, x10, #0x18
     300: 4f8a11d2     	fmla	v18.4s, v14.4s, v10.s[0]
     304: 4f8a11f3     	fmla	v19.4s, v15.4s, v10.s[0]
     308: 4e2bcd94     	fmla	v20.4s, v12.4s, v11.4s
     30c: 4e2bcdb5     	fmla	v21.4s, v13.4s, v11.4s
     310: 4e2bcdd6     	fmla	v22.4s, v14.4s, v11.4s
     314: 4e2bcdf7     	fmla	v23.4s, v15.4s, v11.4s
     318: 4f881198     	fmla	v24.4s, v12.4s, v8.s[0]
     31c: 4f8811b9     	fmla	v25.4s, v13.4s, v8.s[0]
     320: 4f8811da     	fmla	v26.4s, v14.4s, v8.s[0]
     324: 4f8811fb     	fmla	v27.4s, v15.4s, v8.s[0]
     328: 4f89119c     	fmla	v28.4s, v12.4s, v9.s[0]
     32c: 4f8911bd     	fmla	v29.4s, v13.4s, v9.s[0]
     330: 4f8911de     	fmla	v30.4s, v14.4s, v9.s[0]
     334: 4f8911ff     	fmla	v31.4s, v15.4s, v9.s[0]
     338: 54fffb4c     	b.gt	0x2a0 <sgemm_tile_6x16_varK_cleanup+0x2a0>
     33c: 6d4323e9     	ldp	d9, d8, [sp, #0x30]
     340: ad000460     	stp	q0, q1, [x3]
     344: 6d422beb     	ldp	d11, d10, [sp, #0x20]
     348: ad010c62     	stp	q2, q3, [x3, #0x20]
     34c: ad021464     	stp	q4, q5, [x3, #0x40]
     350: 6d4133ed     	ldp	d13, d12, [sp, #0x10]
     354: ad031c66     	stp	q6, q7, [x3, #0x60]
     358: ad044470     	stp	q16, q17, [x3, #0x80]
     35c: ad054c72     	stp	q18, q19, [x3, #0xa0]
     360: ad065474     	stp	q20, q21, [x3, #0xc0]
     364: ad075c76     	stp	q22, q23, [x3, #0xe0]
     368: ad086478     	stp	q24, q25, [x3, #0x100]
     36c: ad096c7a     	stp	q26, q27, [x3, #0x120]
     370: ad0a747c     	stp	q28, q29, [x3, #0x140]
     374: ad0b7c7e     	stp	q30, q31, [x3, #0x160]
     378: 6cc43bef     	ldp	d15, d14, [sp], #0x40
     37c: d65f03c0     	ret
