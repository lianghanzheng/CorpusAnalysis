
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_4x4_varK_cleanup>:
       0: 6f00e400     	movi	v0.2d, #0000000000000000
       4: 6f00e401     	movi	v1.2d, #0000000000000000
       8: 7100101f     	cmp	w0, #0x4
       c: 6f00e402     	movi	v2.2d, #0000000000000000
      10: 6f00e403     	movi	v3.2d, #0000000000000000
      14: 540004eb     	b.lt	0xb0 <sgemm_tile_4x4_varK_cleanup+0xb0>
      18: 2a0003e8     	mov	w8, w0
      1c: 91008029     	add	x9, x1, #0x20
      20: 9100804a     	add	x10, x2, #0x20
      24: 5280006b     	mov	w11, #0x3               // =3
      28: 2d7c1524     	ldp	s4, s5, [x9, #-0x20]
      2c: 9100116b     	add	x11, x11, #0x4
      30: ad7f4546     	ldp	q6, q17, [x10, #-0x20]
      34: eb08017f     	cmp	x11, x8
      38: 2d7d4127     	ldp	s7, s16, [x9, #-0x18]
      3c: 4f8410c0     	fmla	v0.4s, v6.4s, v4.s[0]
      40: 4f8510c1     	fmla	v1.4s, v6.4s, v5.s[0]
      44: 4f8710c2     	fmla	v2.4s, v6.4s, v7.s[0]
      48: 4f9010c3     	fmla	v3.4s, v6.4s, v16.s[0]
      4c: 2d7e1524     	ldp	s4, s5, [x9, #-0x10]
      50: 2d7f1d26     	ldp	s6, s7, [x9, #-0x8]
      54: 4f841220     	fmla	v0.4s, v17.4s, v4.s[0]
      58: 4f851221     	fmla	v1.4s, v17.4s, v5.s[0]
      5c: 4f861222     	fmla	v2.4s, v17.4s, v6.s[0]
      60: 4f871223     	fmla	v3.4s, v17.4s, v7.s[0]
      64: 2d401524     	ldp	s4, s5, [x9]
      68: acc24546     	ldp	q6, q17, [x10], #0x40
      6c: 2d414127     	ldp	s7, s16, [x9, #0x8]
      70: 4f8410c0     	fmla	v0.4s, v6.4s, v4.s[0]
      74: 4f8510c1     	fmla	v1.4s, v6.4s, v5.s[0]
      78: 4f8710c2     	fmla	v2.4s, v6.4s, v7.s[0]
      7c: 4f9010c3     	fmla	v3.4s, v6.4s, v16.s[0]
      80: 2d421524     	ldp	s4, s5, [x9, #0x10]
      84: 2d431d26     	ldp	s6, s7, [x9, #0x18]
      88: 91010129     	add	x9, x9, #0x40
      8c: 4f841220     	fmla	v0.4s, v17.4s, v4.s[0]
      90: 4f851221     	fmla	v1.4s, v17.4s, v5.s[0]
      94: 4f861222     	fmla	v2.4s, v17.4s, v6.s[0]
      98: 4f871223     	fmla	v3.4s, v17.4s, v7.s[0]
      9c: 54fffc63     	b.lo	0x28 <sgemm_tile_4x4_varK_cleanup+0x28>
      a0: 121e7008     	and	w8, w0, #0x7ffffffc
      a4: 6b00011f     	cmp	w8, w0
      a8: 540000ab     	b.lt	0xbc <sgemm_tile_4x4_varK_cleanup+0xbc>
      ac: 1400001e     	b	0x124 <sgemm_tile_4x4_varK_cleanup+0x124>
      b0: 2a1f03e8     	mov	w8, wzr
      b4: 6b0003ff     	cmp	wzr, w0
      b8: 5400036a     	b.ge	0x124 <sgemm_tile_4x4_varK_cleanup+0x124>
      bc: 531e7509     	lsl	w9, w8, #2
      c0: 1100052a     	add	w10, w9, #0x1
      c4: bc695844     	ldr	s4, [x2, w9, uxtw #2]
      c8: 1100092b     	add	w11, w9, #0x2
      cc: d37e7d4a     	ubfiz	x10, x10, #2, #32
      d0: d37e7d6b     	ubfiz	x11, x11, #2, #32
      d4: bc695825     	ldr	s5, [x1, w9, uxtw #2]
      d8: 11000508     	add	w8, w8, #0x1
      dc: 8b0a004c     	add	x12, x2, x10
      e0: 8b0b004d     	add	x13, x2, x11
      e4: bc6a6826     	ldr	s6, [x1, x10]
      e8: 0d409184     	ld1	{ v4.s }[1], [x12]
      ec: 11000d2c     	add	w12, w9, #0x3
      f0: bc6b6827     	ldr	s7, [x1, x11]
      f4: d37e7d8c     	ubfiz	x12, x12, #2, #32
      f8: 6b08001f     	cmp	w0, w8
      fc: 11001129     	add	w9, w9, #0x4
     100: 4d4081a4     	ld1	{ v4.s }[2], [x13]
     104: 8b0c004d     	add	x13, x2, x12
     108: bc6c6830     	ldr	s16, [x1, x12]
     10c: 4d4091a4     	ld1	{ v4.s }[3], [x13]
     110: 4f851080     	fmla	v0.4s, v4.4s, v5.s[0]
     114: 4f861081     	fmla	v1.4s, v4.4s, v6.s[0]
     118: 4f871082     	fmla	v2.4s, v4.4s, v7.s[0]
     11c: 4f901083     	fmla	v3.4s, v4.4s, v16.s[0]
     120: 54fffd0c     	b.gt	0xc0 <sgemm_tile_4x4_varK_cleanup+0xc0>
     124: ad000460     	stp	q0, q1, [x3]
     128: ad010c62     	stp	q2, q3, [x3, #0x20]
     12c: d65f03c0     	ret
