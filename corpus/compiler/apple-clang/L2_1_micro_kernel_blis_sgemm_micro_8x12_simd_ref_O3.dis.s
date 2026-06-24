
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <bli_sgemm_8x12_simd_ref>:
       0: d106c3ff     	sub	sp, sp, #0x1b0
       4: fd00c3ec     	str	d12, [sp, #0x180]
       8: 6d18abeb     	stp	d11, d10, [sp, #0x188]
       c: 6d19a3e9     	stp	d9, d8, [sp, #0x198]
      10: f900d7fd     	str	x29, [sp, #0x1a8]
      14: 6f00e400     	movi	v0.2d, #0000000000000000
      18: f940dbe8     	ldr	x8, [sp, #0x1b0]
      1c: f100045f     	cmp	x2, #0x1
      20: ad0003e0     	stp	q0, q0, [sp]
      24: ad0103e0     	stp	q0, q0, [sp, #0x20]
      28: ad0203e0     	stp	q0, q0, [sp, #0x40]
      2c: ad0303e0     	stp	q0, q0, [sp, #0x60]
      30: ad0403e0     	stp	q0, q0, [sp, #0x80]
      34: ad0503e0     	stp	q0, q0, [sp, #0xa0]
      38: ad0603e0     	stp	q0, q0, [sp, #0xc0]
      3c: ad0703e0     	stp	q0, q0, [sp, #0xe0]
      40: ad0803e0     	stp	q0, q0, [sp, #0x100]
      44: ad0903e0     	stp	q0, q0, [sp, #0x120]
      48: ad0a03e0     	stp	q0, q0, [sp, #0x140]
      4c: ad0b03e0     	stp	q0, q0, [sp, #0x160]
      50: 540007eb     	b.lt	0x14c <bli_sgemm_8x12_simd_ref+0x14c>
      54: ad407bff     	ldp	q31, q30, [sp]
      58: 91004089     	add	x9, x4, #0x10
      5c: ad4173fd     	ldp	q29, q28, [sp, #0x20]
      60: ad426bfb     	ldp	q27, q26, [sp, #0x40]
      64: ad4363f9     	ldp	q25, q24, [sp, #0x60]
      68: ad445bf7     	ldp	q23, q22, [sp, #0x80]
      6c: ad4553f5     	ldp	q21, q20, [sp, #0xa0]
      70: ad464bf3     	ldp	q19, q18, [sp, #0xc0]
      74: ad4743f1     	ldp	q17, q16, [sp, #0xe0]
      78: ad481be7     	ldp	q7, q6, [sp, #0x100]
      7c: ad4913e5     	ldp	q5, q4, [sp, #0x120]
      80: ad4a0be3     	ldp	q3, q2, [sp, #0x140]
      84: ad4b03e1     	ldp	q1, q0, [sp, #0x160]
      88: ad7fa129     	ldp	q9, q8, [x9, #-0x10]
      8c: aa0503ea     	mov	x10, x5
      90: 4ddfc94a     	ld1r	{ v10.4s }, [x10], #4
      94: bd40014b     	ldr	s11, [x10]
      98: f1000442     	subs	x2, x2, #0x1
      9c: 91008129     	add	x9, x9, #0x20
      a0: 4f8b113d     	fmla	v29.4s, v9.4s, v11.s[0]
      a4: 4f8b111c     	fmla	v28.4s, v8.4s, v11.s[0]
      a8: 2d412cac     	ldp	s12, s11, [x5, #0x8]
      ac: 4e29cd5f     	fmla	v31.4s, v10.4s, v9.4s
      b0: 4e28cd5e     	fmla	v30.4s, v10.4s, v8.4s
      b4: 4f8b1139     	fmla	v25.4s, v9.4s, v11.s[0]
      b8: 4f8b1118     	fmla	v24.4s, v8.4s, v11.s[0]
      bc: 2d422caa     	ldp	s10, s11, [x5, #0x10]
      c0: 4f8c113b     	fmla	v27.4s, v9.4s, v12.s[0]
      c4: 4f8c111a     	fmla	v26.4s, v8.4s, v12.s[0]
      c8: 4f8a1137     	fmla	v23.4s, v9.4s, v10.s[0]
      cc: 4f8a1116     	fmla	v22.4s, v8.4s, v10.s[0]
      d0: 4f8b1135     	fmla	v21.4s, v9.4s, v11.s[0]
      d4: 4f8b1114     	fmla	v20.4s, v8.4s, v11.s[0]
      d8: 2d432caa     	ldp	s10, s11, [x5, #0x18]
      dc: 4f8a1133     	fmla	v19.4s, v9.4s, v10.s[0]
      e0: 4f8a1112     	fmla	v18.4s, v8.4s, v10.s[0]
      e4: 4f8b1131     	fmla	v17.4s, v9.4s, v11.s[0]
      e8: 4f8b1110     	fmla	v16.4s, v8.4s, v11.s[0]
      ec: 2d442caa     	ldp	s10, s11, [x5, #0x20]
      f0: 4f8a1127     	fmla	v7.4s, v9.4s, v10.s[0]
      f4: 4f8a1106     	fmla	v6.4s, v8.4s, v10.s[0]
      f8: 4f8b1125     	fmla	v5.4s, v9.4s, v11.s[0]
      fc: 4f8b1104     	fmla	v4.4s, v8.4s, v11.s[0]
     100: 2d452caa     	ldp	s10, s11, [x5, #0x28]
     104: 9100c0a5     	add	x5, x5, #0x30
     108: 4f8a1123     	fmla	v3.4s, v9.4s, v10.s[0]
     10c: 4f8a1102     	fmla	v2.4s, v8.4s, v10.s[0]
     110: 4f8b1121     	fmla	v1.4s, v9.4s, v11.s[0]
     114: 4f8b1100     	fmla	v0.4s, v8.4s, v11.s[0]
     118: 54fffb81     	b.ne	0x88 <bli_sgemm_8x12_simd_ref+0x88>
     11c: ad007bff     	stp	q31, q30, [sp]
     120: ad0173fd     	stp	q29, q28, [sp, #0x20]
     124: ad026bfb     	stp	q27, q26, [sp, #0x40]
     128: ad0363f9     	stp	q25, q24, [sp, #0x60]
     12c: ad045bf7     	stp	q23, q22, [sp, #0x80]
     130: ad0553f5     	stp	q21, q20, [sp, #0xa0]
     134: ad064bf3     	stp	q19, q18, [sp, #0xc0]
     138: ad0743f1     	stp	q17, q16, [sp, #0xe0]
     13c: ad081be7     	stp	q7, q6, [sp, #0x100]
     140: ad0913e5     	stp	q5, q4, [sp, #0x120]
     144: ad0a0be3     	stp	q3, q2, [sp, #0x140]
     148: ad0b03e1     	stp	q1, q0, [sp, #0x160]
     14c: ad400be1     	ldp	q1, q2, [sp]
     150: f100003f     	cmp	x1, #0x0
     154: bd400060     	ldr	s0, [x3]
     158: ad4113e3     	ldp	q3, q4, [sp, #0x20]
     15c: ad421be5     	ldp	q5, q6, [sp, #0x40]
     160: fa40c804     	ccmp	x0, #0x0, #0x4, gt
     164: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
     168: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
     16c: 1a9fd7e9     	cset	w9, gt
     170: 4f809063     	fmul	v3.4s, v3.4s, v0.s[0]
     174: 4f809084     	fmul	v4.4s, v4.4s, v0.s[0]
     178: f940dfef     	ldr	x15, [sp, #0x1b8]
     17c: 4f8090a5     	fmul	v5.4s, v5.4s, v0.s[0]
     180: 4f8090c6     	fmul	v6.4s, v6.4s, v0.s[0]
     184: ad000be1     	stp	q1, q2, [sp]
     188: ad431fe1     	ldp	q1, q7, [sp, #0x60]
     18c: ad0113e3     	stp	q3, q4, [sp, #0x20]
     190: ad4413e2     	ldp	q2, q4, [sp, #0x80]
     194: ad021be5     	stp	q5, q6, [sp, #0x40]
     198: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
     19c: 4f8090e3     	fmul	v3.4s, v7.4s, v0.s[0]
     1a0: ad4517e7     	ldp	q7, q5, [sp, #0xa0]
     1a4: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
     1a8: 4f809084     	fmul	v4.4s, v4.4s, v0.s[0]
     1ac: ad030fe1     	stp	q1, q3, [sp, #0x60]
     1b0: 4f8090a1     	fmul	v1.4s, v5.4s, v0.s[0]
     1b4: 4f8090e6     	fmul	v6.4s, v7.4s, v0.s[0]
     1b8: ad4617e3     	ldp	q3, q5, [sp, #0xc0]
     1bc: ad0413e2     	stp	q2, q4, [sp, #0x80]
     1c0: 4f809062     	fmul	v2.4s, v3.4s, v0.s[0]
     1c4: 4f8090a4     	fmul	v4.4s, v5.4s, v0.s[0]
     1c8: ad0507e6     	stp	q6, q1, [sp, #0xa0]
     1cc: ad4717e3     	ldp	q3, q5, [sp, #0xe0]
     1d0: 4f809061     	fmul	v1.4s, v3.4s, v0.s[0]
     1d4: 4f8090a3     	fmul	v3.4s, v5.4s, v0.s[0]
     1d8: ad0613e2     	stp	q2, q4, [sp, #0xc0]
     1dc: ad481be5     	ldp	q5, q6, [sp, #0x100]
     1e0: 4f8090a2     	fmul	v2.4s, v5.4s, v0.s[0]
     1e4: 4f8090c4     	fmul	v4.4s, v6.4s, v0.s[0]
     1e8: ad070fe1     	stp	q1, q3, [sp, #0xe0]
     1ec: ad491be5     	ldp	q5, q6, [sp, #0x120]
     1f0: 4f8090a1     	fmul	v1.4s, v5.4s, v0.s[0]
     1f4: 4f8090c3     	fmul	v3.4s, v6.4s, v0.s[0]
     1f8: ad0813e2     	stp	q2, q4, [sp, #0x100]
     1fc: ad4a1be5     	ldp	q5, q6, [sp, #0x140]
     200: 4f8090a2     	fmul	v2.4s, v5.4s, v0.s[0]
     204: ad4b17e7     	ldp	q7, q5, [sp, #0x160]
     208: 4f8090c4     	fmul	v4.4s, v6.4s, v0.s[0]
     20c: ad090fe1     	stp	q1, q3, [sp, #0x120]
     210: 4f8090e6     	fmul	v6.4s, v7.4s, v0.s[0]
     214: bd4000c7     	ldr	s7, [x6]
     218: 4f8090a0     	fmul	v0.4s, v5.4s, v0.s[0]
     21c: 1e2020e8     	fcmp	s7, #0.0
     220: ad0a13e2     	stp	q2, q4, [sp, #0x140]
     224: ad0b03e6     	stp	q6, q0, [sp, #0x160]
     228: 54000701     	b.ne	0x308 <bli_sgemm_8x12_simd_ref+0x308>
     22c: 340010c9     	cbz	w9, 0x444 <bli_sgemm_8x12_simd_ref+0x444>
     230: d100042b     	sub	x11, x1, #0x1
     234: d37ef50e     	lsl	x14, x8, #2
     238: 5280016c     	mov	w12, #0xb               // =11
     23c: 8b08050d     	add	x13, x8, x8, lsl #1
     240: f1002d7f     	cmp	x11, #0xb
     244: d37be910     	lsl	x16, x8, #5
     248: 9a8c3171     	csel	x17, x11, x12, lo
     24c: 8b0801cc     	add	x12, x14, x8
     250: d37df109     	lsl	x9, x8, #3
     254: d37ced0a     	lsl	x10, x8, #4
     258: d37ef5ab     	lsl	x11, x13, #2
     25c: d37ef58c     	lsl	x12, x12, #2
     260: d37df1ad     	lsl	x13, x13, #3
     264: d37ef5ef     	lsl	x15, x15, #2
     268: 910003f2     	mov	x18, sp
     26c: cb0e020e     	sub	x14, x16, x14
     270: d1000410     	sub	x16, x0, #0x1
     274: 91000631     	add	x17, x17, #0x1
     278: 91004252     	add	x18, x18, #0x10
     27c: 14000005     	b	0x290 <bli_sgemm_8x12_simd_ref+0x290>
     280: f1000631     	subs	x17, x17, #0x1
     284: 8b0f00e7     	add	x7, x7, x15
     288: 91008252     	add	x18, x18, #0x20
     28c: 54000dc0     	b.eq	0x444 <bli_sgemm_8x12_simd_ref+0x444>
     290: bc5f0240     	ldur	s0, [x18, #-0x10]
     294: bd0000e0     	str	s0, [x7]
     298: b4ffff50     	cbz	x16, 0x280 <bli_sgemm_8x12_simd_ref+0x280>
     29c: bc5f4240     	ldur	s0, [x18, #-0xc]
     2a0: f100061f     	cmp	x16, #0x1
     2a4: bc2878e0     	str	s0, [x7, x8, lsl #2]
     2a8: 54fffec0     	b.eq	0x280 <bli_sgemm_8x12_simd_ref+0x280>
     2ac: bc5f8240     	ldur	s0, [x18, #-0x8]
     2b0: f1000a1f     	cmp	x16, #0x2
     2b4: bc2968e0     	str	s0, [x7, x9]
     2b8: 54fffe40     	b.eq	0x280 <bli_sgemm_8x12_simd_ref+0x280>
     2bc: bc5fc240     	ldur	s0, [x18, #-0x4]
     2c0: f1000e1f     	cmp	x16, #0x3
     2c4: bc2b68e0     	str	s0, [x7, x11]
     2c8: 54fffdc0     	b.eq	0x280 <bli_sgemm_8x12_simd_ref+0x280>
     2cc: bd400240     	ldr	s0, [x18]
     2d0: f100121f     	cmp	x16, #0x4
     2d4: bc2a68e0     	str	s0, [x7, x10]
     2d8: 54fffd40     	b.eq	0x280 <bli_sgemm_8x12_simd_ref+0x280>
     2dc: bd400640     	ldr	s0, [x18, #0x4]
     2e0: f100161f     	cmp	x16, #0x5
     2e4: bc2c68e0     	str	s0, [x7, x12]
     2e8: 54fffcc0     	b.eq	0x280 <bli_sgemm_8x12_simd_ref+0x280>
     2ec: bd400a40     	ldr	s0, [x18, #0x8]
     2f0: f1001a1f     	cmp	x16, #0x6
     2f4: bc2d68e0     	str	s0, [x7, x13]
     2f8: 54fffc40     	b.eq	0x280 <bli_sgemm_8x12_simd_ref+0x280>
     2fc: bd400e40     	ldr	s0, [x18, #0xc]
     300: bc2e68e0     	str	s0, [x7, x14]
     304: 17ffffdf     	b	0x280 <bli_sgemm_8x12_simd_ref+0x280>
     308: 340009e9     	cbz	w9, 0x444 <bli_sgemm_8x12_simd_ref+0x444>
     30c: d100042b     	sub	x11, x1, #0x1
     310: d37ef50e     	lsl	x14, x8, #2
     314: 5280016c     	mov	w12, #0xb               // =11
     318: 8b08050d     	add	x13, x8, x8, lsl #1
     31c: f1002d7f     	cmp	x11, #0xb
     320: d37be910     	lsl	x16, x8, #5
     324: 9a8c3171     	csel	x17, x11, x12, lo
     328: 8b0801cc     	add	x12, x14, x8
     32c: d37df109     	lsl	x9, x8, #3
     330: d37ced0a     	lsl	x10, x8, #4
     334: d37ef5ab     	lsl	x11, x13, #2
     338: d37ef58c     	lsl	x12, x12, #2
     33c: d37df1ad     	lsl	x13, x13, #3
     340: d37ef5ef     	lsl	x15, x15, #2
     344: 910003f2     	mov	x18, sp
     348: cb0e020e     	sub	x14, x16, x14
     34c: d1000410     	sub	x16, x0, #0x1
     350: 91000631     	add	x17, x17, #0x1
     354: 91004252     	add	x18, x18, #0x10
     358: 14000005     	b	0x36c <bli_sgemm_8x12_simd_ref+0x36c>
     35c: f1000631     	subs	x17, x17, #0x1
     360: 8b0f00e7     	add	x7, x7, x15
     364: 91008252     	add	x18, x18, #0x20
     368: 540006e0     	b.eq	0x444 <bli_sgemm_8x12_simd_ref+0x444>
     36c: bd4000e0     	ldr	s0, [x7]
     370: bd4000c1     	ldr	s1, [x6]
     374: bc5f0242     	ldur	s2, [x18, #-0x10]
     378: 1f010800     	fmadd	s0, s0, s1, s2
     37c: bd0000e0     	str	s0, [x7]
     380: b4fffef0     	cbz	x16, 0x35c <bli_sgemm_8x12_simd_ref+0x35c>
     384: bc6878e0     	ldr	s0, [x7, x8, lsl #2]
     388: bd4000c1     	ldr	s1, [x6]
     38c: f100061f     	cmp	x16, #0x1
     390: bc5f4242     	ldur	s2, [x18, #-0xc]
     394: 1f010800     	fmadd	s0, s0, s1, s2
     398: bc2878e0     	str	s0, [x7, x8, lsl #2]
     39c: 54fffe00     	b.eq	0x35c <bli_sgemm_8x12_simd_ref+0x35c>
     3a0: bc6968e0     	ldr	s0, [x7, x9]
     3a4: bd4000c1     	ldr	s1, [x6]
     3a8: f1000a1f     	cmp	x16, #0x2
     3ac: bc5f8242     	ldur	s2, [x18, #-0x8]
     3b0: 1f010800     	fmadd	s0, s0, s1, s2
     3b4: bc2968e0     	str	s0, [x7, x9]
     3b8: 54fffd20     	b.eq	0x35c <bli_sgemm_8x12_simd_ref+0x35c>
     3bc: bc6b68e0     	ldr	s0, [x7, x11]
     3c0: bd4000c1     	ldr	s1, [x6]
     3c4: f1000e1f     	cmp	x16, #0x3
     3c8: bc5fc242     	ldur	s2, [x18, #-0x4]
     3cc: 1f010800     	fmadd	s0, s0, s1, s2
     3d0: bc2b68e0     	str	s0, [x7, x11]
     3d4: 54fffc40     	b.eq	0x35c <bli_sgemm_8x12_simd_ref+0x35c>
     3d8: bc6a68e0     	ldr	s0, [x7, x10]
     3dc: bd4000c1     	ldr	s1, [x6]
     3e0: f100121f     	cmp	x16, #0x4
     3e4: bd400242     	ldr	s2, [x18]
     3e8: 1f010800     	fmadd	s0, s0, s1, s2
     3ec: bc2a68e0     	str	s0, [x7, x10]
     3f0: 54fffb60     	b.eq	0x35c <bli_sgemm_8x12_simd_ref+0x35c>
     3f4: bc6c68e0     	ldr	s0, [x7, x12]
     3f8: bd4000c1     	ldr	s1, [x6]
     3fc: f100161f     	cmp	x16, #0x5
     400: bd400642     	ldr	s2, [x18, #0x4]
     404: 1f010800     	fmadd	s0, s0, s1, s2
     408: bc2c68e0     	str	s0, [x7, x12]
     40c: 54fffa80     	b.eq	0x35c <bli_sgemm_8x12_simd_ref+0x35c>
     410: bc6d68e0     	ldr	s0, [x7, x13]
     414: bd4000c1     	ldr	s1, [x6]
     418: f1001a1f     	cmp	x16, #0x6
     41c: bd400a42     	ldr	s2, [x18, #0x8]
     420: 1f010800     	fmadd	s0, s0, s1, s2
     424: bc2d68e0     	str	s0, [x7, x13]
     428: 54fff9a0     	b.eq	0x35c <bli_sgemm_8x12_simd_ref+0x35c>
     42c: bc6e68e0     	ldr	s0, [x7, x14]
     430: bd4000c1     	ldr	s1, [x6]
     434: bd400e42     	ldr	s2, [x18, #0xc]
     438: 1f010800     	fmadd	s0, s0, s1, s2
     43c: bc2e68e0     	str	s0, [x7, x14]
     440: 17ffffc7     	b	0x35c <bli_sgemm_8x12_simd_ref+0x35c>
     444: 6d59a3e9     	ldp	d9, d8, [sp, #0x198]
     448: f940d7fd     	ldr	x29, [sp, #0x1a8]
     44c: 6d58abeb     	ldp	d11, d10, [sp, #0x188]
     450: fd40c3ec     	ldr	d12, [sp, #0x180]
     454: 9106c3ff     	add	sp, sp, #0x1b0
     458: d65f03c0     	ret
