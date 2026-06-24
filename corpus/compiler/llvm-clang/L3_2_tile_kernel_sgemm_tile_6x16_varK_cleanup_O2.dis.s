
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_6x16_varK_cleanup>:
       0: 6dbc3bef     	stp	d15, d14, [sp, #-0x40]!
       4: 6d0133ed     	stp	d13, d12, [sp, #0x10]
       8: 6d022beb     	stp	d11, d10, [sp, #0x20]
       c: 6d0323e9     	stp	d9, d8, [sp, #0x30]
      10: 7100101f     	cmp	w0, #0x4
      14: 540009ab     	b.lt	0x148 <sgemm_tile_6x16_varK_cleanup+0x148>
      18: 6f00e400     	movi	v0.2d, #0000000000000000
      1c: 6f00e401     	movi	v1.2d, #0000000000000000
      20: aa1f03e8     	mov	x8, xzr
      24: 6f00e402     	movi	v2.2d, #0000000000000000
      28: 6f00e403     	movi	v3.2d, #0000000000000000
      2c: 2a0003e9     	mov	w9, w0
      30: 6f00e404     	movi	v4.2d, #0000000000000000
      34: 6f00e405     	movi	v5.2d, #0000000000000000
      38: 9100302a     	add	x10, x1, #0xc
      3c: 6f00e406     	movi	v6.2d, #0000000000000000
      40: 6f00e407     	movi	v7.2d, #0000000000000000
      44: 9100804b     	add	x11, x2, #0x20
      48: 6f00e410     	movi	v16.2d, #0000000000000000
      4c: 6f00e411     	movi	v17.2d, #0000000000000000
      50: 6f00e412     	movi	v18.2d, #0000000000000000
      54: 6f00e413     	movi	v19.2d, #0000000000000000
      58: 6f00e414     	movi	v20.2d, #0000000000000000
      5c: 6f00e415     	movi	v21.2d, #0000000000000000
      60: 6f00e416     	movi	v22.2d, #0000000000000000
      64: 6f00e417     	movi	v23.2d, #0000000000000000
      68: 6f00e418     	movi	v24.2d, #0000000000000000
      6c: 6f00e419     	movi	v25.2d, #0000000000000000
      70: 6f00e41a     	movi	v26.2d, #0000000000000000
      74: 6f00e41b     	movi	v27.2d, #0000000000000000
      78: 6f00e41c     	movi	v28.2d, #0000000000000000
      7c: 6f00e41d     	movi	v29.2d, #0000000000000000
      80: 6f00e41e     	movi	v30.2d, #0000000000000000
      84: 6f00e41f     	movi	v31.2d, #0000000000000000
      88: aa0b03ec     	mov	x12, x11
      8c: aa0a03ed     	mov	x13, x10
      90: 5280008e     	mov	w14, #0x4               // =4
      94: aa0d03ef     	mov	x15, x13
      98: 2d7ea5a8     	ldp	s8, s9, [x13, #-0xc]
      9c: bc5fc1aa     	ldur	s10, [x13, #-0x4]
      a0: 4ddfc9eb     	ld1r	{ v11.4s }, [x15], #4
      a4: ad7f358c     	ldp	q12, q13, [x12, #-0x20]
      a8: f10005ce     	subs	x14, x14, #0x1
      ac: acc23d8e     	ldp	q14, q15, [x12], #0x40
      b0: 4f881180     	fmla	v0.4s, v12.4s, v8.s[0]
      b4: 4f8811a1     	fmla	v1.4s, v13.4s, v8.s[0]
      b8: 4f8811c2     	fmla	v2.4s, v14.4s, v8.s[0]
      bc: 4f8811e3     	fmla	v3.4s, v15.4s, v8.s[0]
      c0: bd4001e8     	ldr	s8, [x15]
      c4: 4f891184     	fmla	v4.4s, v12.4s, v9.s[0]
      c8: 4f8911a5     	fmla	v5.4s, v13.4s, v9.s[0]
      cc: 4f8911c6     	fmla	v6.4s, v14.4s, v9.s[0]
      d0: 4f8911e7     	fmla	v7.4s, v15.4s, v9.s[0]
      d4: bd4009a9     	ldr	s9, [x13, #0x8]
      d8: 4f8a1190     	fmla	v16.4s, v12.4s, v10.s[0]
      dc: 4f8a11b1     	fmla	v17.4s, v13.4s, v10.s[0]
      e0: 910061ad     	add	x13, x13, #0x18
      e4: 4f8a11d2     	fmla	v18.4s, v14.4s, v10.s[0]
      e8: 4f8a11f3     	fmla	v19.4s, v15.4s, v10.s[0]
      ec: 4e2bcd94     	fmla	v20.4s, v12.4s, v11.4s
      f0: 4e2bcdb5     	fmla	v21.4s, v13.4s, v11.4s
      f4: 4e2bcdd6     	fmla	v22.4s, v14.4s, v11.4s
      f8: 4e2bcdf7     	fmla	v23.4s, v15.4s, v11.4s
      fc: 4f881198     	fmla	v24.4s, v12.4s, v8.s[0]
     100: 4f8811b9     	fmla	v25.4s, v13.4s, v8.s[0]
     104: 4f8811da     	fmla	v26.4s, v14.4s, v8.s[0]
     108: 4f8811fb     	fmla	v27.4s, v15.4s, v8.s[0]
     10c: 4f89119c     	fmla	v28.4s, v12.4s, v9.s[0]
     110: 4f8911bd     	fmla	v29.4s, v13.4s, v9.s[0]
     114: 4f8911de     	fmla	v30.4s, v14.4s, v9.s[0]
     118: 4f8911ff     	fmla	v31.4s, v15.4s, v9.s[0]
     11c: 54fffbc1     	b.ne	0x94 <sgemm_tile_6x16_varK_cleanup+0x94>
     120: 91001d0c     	add	x12, x8, #0x7
     124: 91001108     	add	x8, x8, #0x4
     128: 9101814a     	add	x10, x10, #0x60
     12c: eb09019f     	cmp	x12, x9
     130: 9104016b     	add	x11, x11, #0x100
     134: 54fffaa3     	b.lo	0x88 <sgemm_tile_6x16_varK_cleanup+0x88>
     138: 121e7008     	and	w8, w0, #0x7ffffffc
     13c: 6b00011f     	cmp	w8, w0
     140: 540003ab     	b.lt	0x1b4 <sgemm_tile_6x16_varK_cleanup+0x1b4>
     144: 14000047     	b	0x260 <sgemm_tile_6x16_varK_cleanup+0x260>
     148: 6f00e400     	movi	v0.2d, #0000000000000000
     14c: 6f00e401     	movi	v1.2d, #0000000000000000
     150: 2a1f03e8     	mov	w8, wzr
     154: 6f00e402     	movi	v2.2d, #0000000000000000
     158: 6f00e403     	movi	v3.2d, #0000000000000000
     15c: 6f00e404     	movi	v4.2d, #0000000000000000
     160: 6f00e405     	movi	v5.2d, #0000000000000000
     164: 6f00e406     	movi	v6.2d, #0000000000000000
     168: 6f00e407     	movi	v7.2d, #0000000000000000
     16c: 6f00e410     	movi	v16.2d, #0000000000000000
     170: 6f00e411     	movi	v17.2d, #0000000000000000
     174: 6f00e412     	movi	v18.2d, #0000000000000000
     178: 6f00e413     	movi	v19.2d, #0000000000000000
     17c: 6f00e414     	movi	v20.2d, #0000000000000000
     180: 6f00e415     	movi	v21.2d, #0000000000000000
     184: 6f00e416     	movi	v22.2d, #0000000000000000
     188: 6f00e417     	movi	v23.2d, #0000000000000000
     18c: 6f00e418     	movi	v24.2d, #0000000000000000
     190: 6f00e419     	movi	v25.2d, #0000000000000000
     194: 6f00e41a     	movi	v26.2d, #0000000000000000
     198: 6f00e41b     	movi	v27.2d, #0000000000000000
     19c: 6f00e41c     	movi	v28.2d, #0000000000000000
     1a0: 6f00e41d     	movi	v29.2d, #0000000000000000
     1a4: 6f00e41e     	movi	v30.2d, #0000000000000000
     1a8: 6f00e41f     	movi	v31.2d, #0000000000000000
     1ac: 6b00011f     	cmp	w8, w0
     1b0: 5400058a     	b.ge	0x260 <sgemm_tile_6x16_varK_cleanup+0x260>
     1b4: 52800309     	mov	w9, #0x18               // =24
     1b8: 9ba9050a     	umaddl	x10, w8, w9, x1
     1bc: d37c7d09     	ubfiz	x9, x8, #4, #32
     1c0: 9100314a     	add	x10, x10, #0xc
     1c4: 927c6d2b     	and	x11, x9, #0xfffffff0
     1c8: aa0a03ec     	mov	x12, x10
     1cc: bc5fc14a     	ldur	s10, [x10, #-0x4]
     1d0: 8b0b084b     	add	x11, x2, x11, lsl #2
     1d4: 2d7ea548     	ldp	s8, s9, [x10, #-0xc]
     1d8: 4ddfc98b     	ld1r	{ v11.4s }, [x12], #4
     1dc: 11000508     	add	w8, w8, #0x1
     1e0: ad40356c     	ldp	q12, q13, [x11]
     1e4: 6b08001f     	cmp	w0, w8
     1e8: ad413d6e     	ldp	q14, q15, [x11, #0x20]
     1ec: 91004129     	add	x9, x9, #0x10
     1f0: 4f881180     	fmla	v0.4s, v12.4s, v8.s[0]
     1f4: 4f8811a1     	fmla	v1.4s, v13.4s, v8.s[0]
     1f8: 4f8811c2     	fmla	v2.4s, v14.4s, v8.s[0]
     1fc: 4f8811e3     	fmla	v3.4s, v15.4s, v8.s[0]
     200: bd400188     	ldr	s8, [x12]
     204: 4f891184     	fmla	v4.4s, v12.4s, v9.s[0]
     208: 4f8911a5     	fmla	v5.4s, v13.4s, v9.s[0]
     20c: 4f8911c6     	fmla	v6.4s, v14.4s, v9.s[0]
     210: 4f8911e7     	fmla	v7.4s, v15.4s, v9.s[0]
     214: bd400949     	ldr	s9, [x10, #0x8]
     218: 4f8a1190     	fmla	v16.4s, v12.4s, v10.s[0]
     21c: 4f8a11b1     	fmla	v17.4s, v13.4s, v10.s[0]
     220: 9100614a     	add	x10, x10, #0x18
     224: 4f8a11d2     	fmla	v18.4s, v14.4s, v10.s[0]
     228: 4f8a11f3     	fmla	v19.4s, v15.4s, v10.s[0]
     22c: 4e2bcd94     	fmla	v20.4s, v12.4s, v11.4s
     230: 4e2bcdb5     	fmla	v21.4s, v13.4s, v11.4s
     234: 4e2bcdd6     	fmla	v22.4s, v14.4s, v11.4s
     238: 4e2bcdf7     	fmla	v23.4s, v15.4s, v11.4s
     23c: 4f881198     	fmla	v24.4s, v12.4s, v8.s[0]
     240: 4f8811b9     	fmla	v25.4s, v13.4s, v8.s[0]
     244: 4f8811da     	fmla	v26.4s, v14.4s, v8.s[0]
     248: 4f8811fb     	fmla	v27.4s, v15.4s, v8.s[0]
     24c: 4f89119c     	fmla	v28.4s, v12.4s, v9.s[0]
     250: 4f8911bd     	fmla	v29.4s, v13.4s, v9.s[0]
     254: 4f8911de     	fmla	v30.4s, v14.4s, v9.s[0]
     258: 4f8911ff     	fmla	v31.4s, v15.4s, v9.s[0]
     25c: 54fffb4c     	b.gt	0x1c4 <sgemm_tile_6x16_varK_cleanup+0x1c4>
     260: 6d4323e9     	ldp	d9, d8, [sp, #0x30]
     264: ad000460     	stp	q0, q1, [x3]
     268: 6d422beb     	ldp	d11, d10, [sp, #0x20]
     26c: ad010c62     	stp	q2, q3, [x3, #0x20]
     270: ad021464     	stp	q4, q5, [x3, #0x40]
     274: 6d4133ed     	ldp	d13, d12, [sp, #0x10]
     278: ad031c66     	stp	q6, q7, [x3, #0x60]
     27c: ad044470     	stp	q16, q17, [x3, #0x80]
     280: ad054c72     	stp	q18, q19, [x3, #0xa0]
     284: ad065474     	stp	q20, q21, [x3, #0xc0]
     288: ad075c76     	stp	q22, q23, [x3, #0xe0]
     28c: ad086478     	stp	q24, q25, [x3, #0x100]
     290: ad096c7a     	stp	q26, q27, [x3, #0x120]
     294: ad0a747c     	stp	q28, q29, [x3, #0x140]
     298: ad0b7c7e     	stp	q30, q31, [x3, #0x160]
     29c: 6cc43bef     	ldp	d15, d14, [sp], #0x40
     2a0: d65f03c0     	ret
