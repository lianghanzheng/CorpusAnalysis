
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_4x4_varK>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400014b     	b.lt	0x2c <sgemm_micro_4x4_varK+0x2c>
       8: 71000c1f     	cmp	w0, #0x3
       c: 2a0003e8     	mov	w8, w0
      10: 540001c8     	b.hi	0x48 <sgemm_micro_4x4_varK+0x48>
      14: 6f00e400     	movi	v0.2d, #0000000000000000
      18: 6f00e405     	movi	v5.2d, #0000000000000000
      1c: aa1f03e9     	mov	x9, xzr
      20: 6f00e407     	movi	v7.2d, #0000000000000000
      24: 6f00e406     	movi	v6.2d, #0000000000000000
      28: 1400005e     	b	0x1a0 <sgemm_micro_4x4_varK+0x1a0>
      2c: 6f00e400     	movi	v0.2d, #0000000000000000
      30: 6f00e405     	movi	v5.2d, #0000000000000000
      34: 6f00e407     	movi	v7.2d, #0000000000000000
      38: 6f00e406     	movi	v6.2d, #0000000000000000
      3c: ad001460     	stp	q0, q5, [x3]
      40: ad011867     	stp	q7, q6, [x3, #0x20]
      44: d65f03c0     	ret
      48: 6f00e416     	movi	v22.2d, #0000000000000000
      4c: 6f00e417     	movi	v23.2d, #0000000000000000
      50: 927e7109     	and	x9, x8, #0x7ffffffc
      54: 6f00e400     	movi	v0.2d, #0000000000000000
      58: 6f00e401     	movi	v1.2d, #0000000000000000
      5c: aa0903ea     	mov	x10, x9
      60: 6f00e415     	movi	v21.2d, #0000000000000000
      64: 6f00e414     	movi	v20.2d, #0000000000000000
      68: aa0103eb     	mov	x11, x1
      6c: 6f00e405     	movi	v5.2d, #0000000000000000
      70: 6f00e402     	movi	v2.2d, #0000000000000000
      74: aa0203ec     	mov	x12, x2
      78: 6f00e403     	movi	v3.2d, #0000000000000000
      7c: 6f00e406     	movi	v6.2d, #0000000000000000
      80: 6f00e413     	movi	v19.2d, #0000000000000000
      84: 6f00e412     	movi	v18.2d, #0000000000000000
      88: 6f00e404     	movi	v4.2d, #0000000000000000
      8c: 6f00e407     	movi	v7.2d, #0000000000000000
      90: 6f00e411     	movi	v17.2d, #0000000000000000
      94: 6f00e410     	movi	v16.2d, #0000000000000000
      98: 4cdf0978     	ld4	{ v24.4s, v25.4s, v26.4s, v27.4s }, [x11], #64
      9c: f100114a     	subs	x10, x10, #0x4
      a0: 4cdf099c     	ld4	{ v28.4s, v29.4s, v30.4s, v31.4s }, [x12], #64
      a4: 4e38cf96     	fmla	v22.4s, v28.4s, v24.4s
      a8: 4e38cfb7     	fmla	v23.4s, v29.4s, v24.4s
      ac: 4e38cfc0     	fmla	v0.4s, v30.4s, v24.4s
      b0: 4e38cfe1     	fmla	v1.4s, v31.4s, v24.4s
      b4: 4e39cf95     	fmla	v21.4s, v28.4s, v25.4s
      b8: 4e39cfb4     	fmla	v20.4s, v29.4s, v25.4s
      bc: 4e39cfc5     	fmla	v5.4s, v30.4s, v25.4s
      c0: 4e39cfe2     	fmla	v2.4s, v31.4s, v25.4s
      c4: 4e3acf90     	fmla	v16.4s, v28.4s, v26.4s
      c8: 4e3acfb1     	fmla	v17.4s, v29.4s, v26.4s
      cc: 4e3acfc7     	fmla	v7.4s, v30.4s, v26.4s
      d0: 4e3acfe4     	fmla	v4.4s, v31.4s, v26.4s
      d4: 4e3bcf92     	fmla	v18.4s, v28.4s, v27.4s
      d8: 4e3bcfb3     	fmla	v19.4s, v29.4s, v27.4s
      dc: 4e3bcfc6     	fmla	v6.4s, v30.4s, v27.4s
      e0: 4e3bcfe3     	fmla	v3.4s, v31.4s, v27.4s
      e4: 54fffda1     	b.ne	0x98 <sgemm_micro_4x4_varK+0x98>
      e8: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
      ec: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
      f0: eb08013f     	cmp	x9, x8
      f4: 6e35d6b5     	faddp	v21.4s, v21.4s, v21.4s
      f8: 6e34d694     	faddp	v20.4s, v20.4s, v20.4s
      fc: 6e33d673     	faddp	v19.4s, v19.4s, v19.4s
     100: 6e32d652     	faddp	v18.4s, v18.4s, v18.4s
     104: 6e31d631     	faddp	v17.4s, v17.4s, v17.4s
     108: 6e30d610     	faddp	v16.4s, v16.4s, v16.4s
     10c: 6e20d418     	faddp	v24.4s, v0.4s, v0.4s
     110: 6e27d4f9     	faddp	v25.4s, v7.4s, v7.4s
     114: 6e21d421     	faddp	v1.4s, v1.4s, v1.4s
     118: 7e30dac0     	faddp	s0, v22.2s
     11c: 6e25d4b6     	faddp	v22.4s, v5.4s, v5.4s
     120: 7e30daf7     	faddp	s23, v23.2s
     124: 7e30daa5     	faddp	s5, v21.2s
     128: 6e26d4d5     	faddp	v21.4s, v6.4s, v6.4s
     12c: 7e30da94     	faddp	s20, v20.2s
     130: 7e30da73     	faddp	s19, v19.2s
     134: 7e30da46     	faddp	s6, v18.2s
     138: 7e30da31     	faddp	s17, v17.2s
     13c: 7e30da07     	faddp	s7, v16.2s
     140: 7e30db10     	faddp	s16, v24.2s
     144: 6e22d442     	faddp	v2.4s, v2.4s, v2.4s
     148: 7e30dad2     	faddp	s18, v22.2s
     14c: 6e23d463     	faddp	v3.4s, v3.4s, v3.4s
     150: 6e24d484     	faddp	v4.4s, v4.4s, v4.4s
     154: 7e30dab5     	faddp	s21, v21.2s
     158: 7e30db36     	faddp	s22, v25.2s
     15c: 6e0c06e0     	mov	v0.s[1], v23.s[0]
     160: 6e0c0685     	mov	v5.s[1], v20.s[0]
     164: 6e0c0666     	mov	v6.s[1], v19.s[0]
     168: 7e30d821     	faddp	s1, v1.2s
     16c: 6e0c0627     	mov	v7.s[1], v17.s[0]
     170: 7e30d842     	faddp	s2, v2.2s
     174: 7e30d863     	faddp	s3, v3.2s
     178: 7e30d884     	faddp	s4, v4.2s
     17c: 6e140600     	mov	v0.s[2], v16.s[0]
     180: 6e140645     	mov	v5.s[2], v18.s[0]
     184: 6e1406a6     	mov	v6.s[2], v21.s[0]
     188: 6e1406c7     	mov	v7.s[2], v22.s[0]
     18c: 6e1c0420     	mov	v0.s[3], v1.s[0]
     190: 6e1c0445     	mov	v5.s[3], v2.s[0]
     194: 6e1c0466     	mov	v6.s[3], v3.s[0]
     198: 6e1c0487     	mov	v7.s[3], v4.s[0]
     19c: 540001e0     	b.eq	0x1d8 <sgemm_micro_4x4_varK+0x1d8>
     1a0: d37ced2a     	lsl	x10, x9, #4
     1a4: cb090108     	sub	x8, x8, x9
     1a8: 8b01014b     	add	x11, x10, x1
     1ac: 8b0a004a     	add	x10, x2, x10
     1b0: 91002169     	add	x9, x11, #0x8
     1b4: 2d7f0921     	ldp	s1, s2, [x9, #-0x8]
     1b8: f1000508     	subs	x8, x8, #0x1
     1bc: 2cc24124     	ldp	s4, s16, [x9], #0x10
     1c0: 3cc10543     	ldr	q3, [x10], #0x10
     1c4: 4f811060     	fmla	v0.4s, v3.4s, v1.s[0]
     1c8: 4f821065     	fmla	v5.4s, v3.4s, v2.s[0]
     1cc: 4f841067     	fmla	v7.4s, v3.4s, v4.s[0]
     1d0: 4f901066     	fmla	v6.4s, v3.4s, v16.s[0]
     1d4: 54ffff01     	b.ne	0x1b4 <sgemm_micro_4x4_varK+0x1b4>
     1d8: ad001460     	stp	q0, q5, [x3]
     1dc: ad011867     	stp	q7, q6, [x3, #0x20]
     1e0: d65f03c0     	ret
