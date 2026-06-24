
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

000000000000045c <bli_sgemm_full_ref>:
     45c: fc170fec     	str	d12, [sp, #-0x90]!
     460: 6d012beb     	stp	d11, d10, [sp, #0x10]
     464: 6d0223e9     	stp	d9, d8, [sp, #0x20]
     468: a9037bfd     	stp	x29, x30, [sp, #0x30]
     46c: a9046ffc     	stp	x28, x27, [sp, #0x40]
     470: a90567fa     	stp	x26, x25, [sp, #0x50]
     474: a9065ff8     	stp	x24, x23, [sp, #0x60]
     478: a90757f6     	stp	x22, x21, [sp, #0x70]
     47c: a9084ff4     	stp	x20, x19, [sp, #0x80]
     480: 9100c3fd     	add	x29, sp, #0x30
     484: d14017ff     	sub	sp, sp, #0x5, lsl #12   // =0x5000
     488: d11303ff     	sub	sp, sp, #0x4c0
     48c: f100001f     	cmp	x0, #0x0
     490: f9003be5     	str	x5, [sp, #0x70]
     494: fa40c824     	ccmp	x1, #0x0, #0x4, gt
     498: f90013e3     	str	x3, [sp, #0x20]
     49c: 1a9fd7e8     	cset	w8, gt
     4a0: 3d8043e0     	str	q0, [sp, #0x100]
     4a4: 7100051f     	cmp	w8, #0x1
     4a8: f9008fe0     	str	x0, [sp, #0x118]
     4ac: 54000bc1     	b.ne	0x624 <bli_sgemm_full_ref+0x1c8>
     4b0: f1001c3f     	cmp	x1, #0x7
     4b4: 54000568     	b.hi	0x560 <bli_sgemm_full_ref+0x104>
     4b8: f94013ea     	ldr	x10, [sp, #0x20]
     4bc: d37ef489     	lsl	x9, x4, #2
     4c0: f9408feb     	ldr	x11, [sp, #0x118]
     4c4: 9100314a     	add	x10, x10, #0xc
     4c8: 14000004     	b	0x4d8 <bli_sgemm_full_ref+0x7c>
     4cc: f100056b     	subs	x11, x11, #0x1
     4d0: 8b09014a     	add	x10, x10, x9
     4d4: 54000a80     	b.eq	0x624 <bli_sgemm_full_ref+0x1c8>
     4d8: bc5f4140     	ldur	s0, [x10, #-0xc]
     4dc: f100043f     	cmp	x1, #0x1
     4e0: 1e210800     	fmul	s0, s0, s1
     4e4: bc1f4140     	stur	s0, [x10, #-0xc]
     4e8: 54ffff20     	b.eq	0x4cc <bli_sgemm_full_ref+0x70>
     4ec: bc5f8140     	ldur	s0, [x10, #-0x8]
     4f0: f100083f     	cmp	x1, #0x2
     4f4: 1e210800     	fmul	s0, s0, s1
     4f8: bc1f8140     	stur	s0, [x10, #-0x8]
     4fc: 54fffe80     	b.eq	0x4cc <bli_sgemm_full_ref+0x70>
     500: bc5fc140     	ldur	s0, [x10, #-0x4]
     504: f1000c3f     	cmp	x1, #0x3
     508: 1e210800     	fmul	s0, s0, s1
     50c: bc1fc140     	stur	s0, [x10, #-0x4]
     510: 54fffde0     	b.eq	0x4cc <bli_sgemm_full_ref+0x70>
     514: bd400140     	ldr	s0, [x10]
     518: f100103f     	cmp	x1, #0x4
     51c: 1e210800     	fmul	s0, s0, s1
     520: bd000140     	str	s0, [x10]
     524: 54fffd40     	b.eq	0x4cc <bli_sgemm_full_ref+0x70>
     528: bd400540     	ldr	s0, [x10, #0x4]
     52c: f100143f     	cmp	x1, #0x5
     530: 1e210800     	fmul	s0, s0, s1
     534: bd000540     	str	s0, [x10, #0x4]
     538: 54fffca0     	b.eq	0x4cc <bli_sgemm_full_ref+0x70>
     53c: bd400940     	ldr	s0, [x10, #0x8]
     540: f100183f     	cmp	x1, #0x6
     544: 1e210800     	fmul	s0, s0, s1
     548: bd000940     	str	s0, [x10, #0x8]
     54c: 54fffc00     	b.eq	0x4cc <bli_sgemm_full_ref+0x70>
     550: bd400d40     	ldr	s0, [x10, #0xc]
     554: 1e210800     	fmul	s0, s0, s1
     558: bd000d40     	str	s0, [x10, #0xc]
     55c: 17ffffdc     	b	0x4cc <bli_sgemm_full_ref+0x70>
     560: 927dec29     	and	x9, x1, #0x7ffffffffffffff8
     564: eb09002a     	subs	x10, x1, x9
     568: 54000261     	b.ne	0x5b4 <bli_sgemm_full_ref+0x158>
     56c: f94013ec     	ldr	x12, [sp, #0x20]
     570: d37ef48b     	lsl	x11, x4, #2
     574: 9100418c     	add	x12, x12, #0x10
     578: aa0c03ed     	mov	x13, x12
     57c: aa0903ee     	mov	x14, x9
     580: ad7f89a0     	ldp	q0, q2, [x13, #-0x10]
     584: f10021ce     	subs	x14, x14, #0x8
     588: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     58c: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     590: ad3f89a0     	stp	q0, q2, [x13, #-0x10]
     594: 910081ad     	add	x13, x13, #0x20
     598: 54ffff41     	b.ne	0x580 <bli_sgemm_full_ref+0x124>
     59c: f9408fed     	ldr	x13, [sp, #0x118]
     5a0: 9100054a     	add	x10, x10, #0x1
     5a4: 8b0b018c     	add	x12, x12, x11
     5a8: eb0d015f     	cmp	x10, x13
     5ac: 54fffe61     	b.ne	0x578 <bli_sgemm_full_ref+0x11c>
     5b0: 1400001d     	b	0x624 <bli_sgemm_full_ref+0x1c8>
     5b4: d343fc2d     	lsr	x13, x1, #3
     5b8: f94013ee     	ldr	x14, [sp, #0x20]
     5bc: d37ef48c     	lsl	x12, x4, #2
     5c0: aa1f03eb     	mov	x11, xzr
     5c4: 8b0d15cd     	add	x13, x14, x13, lsl #5
     5c8: 910041ce     	add	x14, x14, #0x10
     5cc: aa0903ef     	mov	x15, x9
     5d0: aa0e03f0     	mov	x16, x14
     5d4: ad7f8a00     	ldp	q0, q2, [x16, #-0x10]
     5d8: f10021ef     	subs	x15, x15, #0x8
     5dc: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     5e0: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     5e4: ad3f8a00     	stp	q0, q2, [x16, #-0x10]
     5e8: 91008210     	add	x16, x16, #0x20
     5ec: 54ffff41     	b.ne	0x5d4 <bli_sgemm_full_ref+0x178>
     5f0: aa0d03ef     	mov	x15, x13
     5f4: aa0a03f0     	mov	x16, x10
     5f8: bd4001e0     	ldr	s0, [x15]
     5fc: f1000610     	subs	x16, x16, #0x1
     600: 1e210800     	fmul	s0, s0, s1
     604: bc0045e0     	str	s0, [x15], #0x4
     608: 54ffff81     	b.ne	0x5f8 <bli_sgemm_full_ref+0x19c>
     60c: f9408fef     	ldr	x15, [sp, #0x118]
     610: 9100056b     	add	x11, x11, #0x1
     614: 8b0c01ce     	add	x14, x14, x12
     618: 8b0c01ad     	add	x13, x13, x12
     61c: eb0f017f     	cmp	x11, x15
     620: 54fffd61     	b.ne	0x5cc <bli_sgemm_full_ref+0x170>
     624: f100045f     	cmp	x2, #0x1
     628: 54004a2b     	b.lt	0xf6c <bli_sgemm_full_ref+0xb10>
     62c: 34004a08     	cbz	w8, 0xf6c <bli_sgemm_full_ref+0xb10>
     630: f9408feb     	ldr	x11, [sp, #0x118]
     634: 91400fea     	add	x10, sp, #0x3, lsl #12  // =0x3000
     638: f94033a8     	ldr	x8, [x29, #0x60]
     63c: 910cc14a     	add	x10, x10, #0x330
     640: d37ef4d6     	lsl	x22, x6, #2
     644: d37ef498     	lsl	x24, x4, #2
     648: d1000569     	sub	x9, x11, #0x1
     64c: d37ef56b     	lsl	x11, x11, #2
     650: d37ef51a     	lsl	x26, x8, #2
     654: d343fd29     	lsr	x9, x9, #3
     658: aa1f03ec     	mov	x12, xzr
     65c: aa1f03ed     	mov	x13, xzr
     660: aa1f03ee     	mov	x14, xzr
     664: f9000fe2     	str	x2, [sp, #0x18]
     668: a90f27fa     	stp	x26, x9, [sp, #0xf0]
     66c: f9403be9     	ldr	x9, [sp, #0x70]
     670: 91001129     	add	x9, x9, #0x4
     674: f90037e9     	str	x9, [sp, #0x68]
     678: d37be8c9     	lsl	x9, x6, #5
     67c: f90077e9     	str	x9, [sp, #0xe8]
     680: 91008149     	add	x9, x10, #0x20
     684: f90063e9     	str	x9, [sp, #0xc0]
     688: 8b0b0129     	add	x9, x9, x11
     68c: a90587e9     	stp	x9, x1, [sp, #0x58]
     690: 8b0b0149     	add	x9, x10, x11
     694: 9100414b     	add	x11, x10, #0x10
     698: f9002be9     	str	x9, [sp, #0x50]
     69c: d376d509     	lsl	x9, x8, #10
     6a0: 9106c3e8     	add	x8, sp, #0x1b0
     6a4: 91020108     	add	x8, x8, #0x80
     6a8: f90067e8     	str	x8, [sp, #0xc8]
     6ac: f94013e8     	ldr	x8, [sp, #0x20]
     6b0: 91004108     	add	x8, x8, #0x10
     6b4: a900a7e8     	stp	x8, x9, [sp, #0x8]
     6b8: d37be888     	lsl	x8, x4, #5
     6bc: 52802009     	mov	w9, #0x100              // =256
     6c0: a90da3eb     	stp	x11, x8, [sp, #0xd8]
     6c4: 14000010     	b	0x704 <bli_sgemm_full_ref+0x2a8>
     6c8: a946a3eb     	ldp	x11, x8, [sp, #0x68]
     6cc: a94337ee     	ldp	x14, x13, [sp, #0x30]
     6d0: a9441fec     	ldp	x12, x7, [sp, #0x40]
     6d4: f94017e9     	ldr	x9, [sp, #0x28]
     6d8: 9110016a     	add	x10, x11, #0x400
     6dc: f9400fe2     	ldr	x2, [sp, #0x18]
     6e0: 910005ad     	add	x13, x13, #0x1
     6e4: 91040129     	add	x9, x9, #0x100
     6e8: 91100108     	add	x8, x8, #0x400
     6ec: eb0201df     	cmp	x14, x2
     6f0: d104018c     	sub	x12, x12, #0x100
     6f4: a906a3ea     	stp	x10, x8, [sp, #0x68]
     6f8: f9400be8     	ldr	x8, [sp, #0x10]
     6fc: 8b0800e7     	add	x7, x7, x8
     700: 5400436a     	b.ge	0xf6c <bli_sgemm_full_ref+0xb10>
     704: eb09005f     	cmp	x2, x9
     708: 910401cb     	add	x11, x14, #0x100
     70c: cb0e0048     	sub	x8, x2, x14
     710: a902afe9     	stp	x9, x11, [sp, #0x28]
     714: 9a89b049     	csel	x9, x2, x9, lt
     718: eb0b005f     	cmp	x2, x11
     71c: 9a8bb04a     	csel	x10, x2, x11, lt
     720: 8b0c0134     	add	x20, x9, x12
     724: 92400129     	and	x9, x9, #0x1
     728: cb0d2153     	sub	x19, x10, x13, lsl #8
     72c: f94013f2     	ldr	x18, [sp, #0x20]
     730: eb02017f     	cmp	x11, x2
     734: 92400140     	and	x0, x10, #0x1
     738: cb090282     	sub	x2, x20, x9
     73c: 52802009     	mov	w9, #0x100              // =256
     740: f94007e4     	ldr	x4, [sp, #0x8]
     744: aa1f03ef     	mov	x15, xzr
     748: aa1f03f0     	mov	x16, xzr
     74c: aa1f03f1     	mov	x17, xzr
     750: 9280000e     	mov	x14, #-0x1              // =-1
     754: 9a89c108     	csel	x8, x8, x9, gt
     758: cb000263     	sub	x3, x19, x0
     75c: 52800189     	mov	w9, #0xc                // =12
     760: a903b3ed     	stp	x13, x12, [sp, #0x38]
     764: f900cfe8     	str	x8, [sp, #0x198]
     768: f90027e7     	str	x7, [sp, #0x48]
     76c: f9005fe7     	str	x7, [sp, #0xb8]
     770: a91283e2     	stp	x2, x0, [sp, #0x128]
     774: f90093e3     	str	x3, [sp, #0x120]
     778: 14000011     	b	0x7bc <bli_sgemm_full_ref+0x360>
     77c: a94a3ff0     	ldp	x16, x15, [sp, #0xa0]
     780: f9405fe8     	ldr	x8, [sp, #0xb8]
     784: a94793e9     	ldp	x9, x4, [sp, #0x78]
     788: f94033e1     	ldr	x1, [sp, #0x60]
     78c: 9100c108     	add	x8, x8, #0x30
     790: f94047f2     	ldr	x18, [sp, #0x88]
     794: a94947ee     	ldp	x14, x17, [sp, #0x90]
     798: 91000610     	add	x16, x16, #0x1
     79c: 91003129     	add	x9, x9, #0xc
     7a0: d10031ef     	sub	x15, x15, #0xc
     7a4: 9100c084     	add	x4, x4, #0x30
     7a8: 9100c252     	add	x18, x18, #0x30
     7ac: f9005fe8     	str	x8, [sp, #0xb8]
     7b0: eb01023f     	cmp	x17, x1
     7b4: d10031ce     	sub	x14, x14, #0xc
     7b8: 54fff88a     	b.ge	0x6c8 <bli_sgemm_full_ref+0x26c>
     7bc: eb09003f     	cmp	x1, x9
     7c0: a90793e9     	stp	x9, x4, [sp, #0x78]
     7c4: 5280016c     	mov	w12, #0xb               // =11
     7c8: 9a89b029     	csel	x9, x1, x9, lt
     7cc: a908bbf2     	stp	x18, x14, [sp, #0x88]
     7d0: 9280016d     	mov	x13, #-0xc              // =-12
     7d4: 8b0e012b     	add	x11, x9, x14
     7d8: 9100322e     	add	x14, x17, #0xc
     7dc: 8b0f0129     	add	x9, x9, x15
     7e0: f1002d7f     	cmp	x11, #0xb
     7e4: cb11002a     	sub	x10, x1, x17
     7e8: 9a8c316b     	csel	x11, x11, x12, lo
     7ec: eb0e003f     	cmp	x1, x14
     7f0: aa1f03e5     	mov	x5, xzr
     7f4: 9a8eb02c     	csel	x12, x1, x14, lt
     7f8: 9b0d3206     	madd	x6, x16, x13, x12
     7fc: d37ef52d     	lsl	x13, x9, #2
     800: 9100056b     	add	x11, x11, #0x1
     804: eb0101df     	cmp	x14, x1
     808: 5280018c     	mov	w12, #0xc               // =12
     80c: f9006beb     	str	x11, [sp, #0xd0]
     810: 910cc3eb     	add	x11, sp, #0x330
     814: 9a8cc155     	csel	x21, x10, x12, gt
     818: 8b0d016b     	add	x11, x11, x13
     81c: d37ef6ac     	lsl	x12, x21, #2
     820: a9456fe1     	ldp	x1, x27, [sp, #0x50]
     824: f9005beb     	str	x11, [sp, #0xb0]
     828: 5280010b     	mov	w11, #0x8               // =8
     82c: aa1f03e8     	mov	x8, xzr
     830: f24008ca     	ands	x10, x6, #0x7
     834: a946f3fe     	ldp	x30, x28, [sp, #0x68]
     838: 9a8a016a     	csel	x10, x11, x10, eq
     83c: 5280060b     	mov	w11, #0x30              // =48
     840: a90a3ff0     	stp	x16, x15, [sp, #0xa0]
     844: cb0c016b     	sub	x11, x11, x12
     848: cb0a00c7     	sub	x7, x6, x10
     84c: cb0a0139     	sub	x25, x9, x10
     850: f9004fee     	str	x14, [sp, #0x98]
     854: a91a33ed     	stp	x13, x12, [sp, #0x1a0]
     858: f81d83ab     	stur	x11, [x29, #-0x28]
     85c: a9141be7     	stp	x7, x6, [sp, #0x140]
     860: f9009ff9     	str	x25, [sp, #0x138]
     864: 1400000d     	b	0x898 <bli_sgemm_full_ref+0x43c>
     868: a94f23fa     	ldp	x26, x8, [sp, #0xf0]
     86c: 91000605     	add	x5, x16, #0x1
     870: d100837b     	sub	x27, x27, #0x20
     874: d1008021     	sub	x1, x1, #0x20
     878: eb08021f     	cmp	x16, x8
     87c: a94e23e9     	ldp	x9, x8, [sp, #0xe0]
     880: 8b0803de     	add	x30, x30, x8
     884: 8b08039c     	add	x28, x28, x8
     888: f940afe8     	ldr	x8, [sp, #0x158]
     88c: 8b090084     	add	x4, x4, x9
     890: 8b090252     	add	x18, x18, x9
     894: 54fff740     	b.eq	0x77c <bli_sgemm_full_ref+0x320>
     898: f9408feb     	ldr	x11, [sp, #0x118]
     89c: 9100210c     	add	x12, x8, #0x8
     8a0: 92800009     	mov	x9, #-0x1               // =-1
     8a4: ca050d29     	eor	x9, x9, x5, lsl #3
     8a8: eb0c017f     	cmp	x11, x12
     8ac: 9a8cb16a     	csel	x10, x11, x12, lt
     8b0: 8b090149     	add	x9, x10, x9
     8b4: 528000ea     	mov	w10, #0x7               // =7
     8b8: f1001d3f     	cmp	x9, #0x7
     8bc: 9a8a3129     	csel	x9, x9, x10, lo
     8c0: eb0b019f     	cmp	x12, x11
     8c4: 5280010a     	mov	w10, #0x8               // =8
     8c8: a91533e9     	stp	x9, x12, [sp, #0x150]
     8cc: cb080169     	sub	x9, x11, x8
     8d0: 9a8ac137     	csel	x23, x9, x10, gt
     8d4: f10002ff     	cmp	x23, #0x0
     8d8: 5400058d     	b.le	0x988 <bli_sgemm_full_ref+0x52c>
     8dc: f940cfea     	ldr	x10, [sp, #0x198]
     8e0: f100055f     	cmp	x10, #0x1
     8e4: 540008cb     	b.lt	0x9fc <bli_sgemm_full_ref+0x5a0>
     8e8: 91400feb     	add	x11, sp, #0x3, lsl #12  // =0x3000
     8ec: f94063ed     	ldr	x13, [sp, #0xc0]
     8f0: aa1f03ea     	mov	x10, xzr
     8f4: 910cc16b     	add	x11, x11, #0x330
     8f8: aa1c03ec     	mov	x12, x28
     8fc: aa1e03ee     	mov	x14, x30
     900: 14000008     	b	0x920 <bli_sgemm_full_ref+0x4c4>
     904: 9100054a     	add	x10, x10, #0x1
     908: 8b1601ce     	add	x14, x14, x22
     90c: 910011ad     	add	x13, x13, #0x4
     910: eb17015f     	cmp	x10, x23
     914: 9100116b     	add	x11, x11, #0x4
     918: 8b16018c     	add	x12, x12, x22
     91c: 54000300     	b.eq	0x97c <bli_sgemm_full_ref+0x520>
     920: f1000a7f     	cmp	x19, #0x2
     924: 54000062     	b.hs	0x930 <bli_sgemm_full_ref+0x4d4>
     928: aa1f03f1     	mov	x17, xzr
     92c: 1400000c     	b	0x95c <bli_sgemm_full_ref+0x500>
     930: aa0203ef     	mov	x15, x2
     934: aa0d03f0     	mov	x16, x13
     938: aa0e03f1     	mov	x17, x14
     93c: 2d7f8620     	ldp	s0, s1, [x17, #-0x4]
     940: f10009ef     	subs	x15, x15, #0x2
     944: 91002231     	add	x17, x17, #0x8
     948: bc1e0200     	stur	s0, [x16, #-0x20]
     94c: bc040601     	str	s1, [x16], #0x40
     950: 54ffff61     	b.ne	0x93c <bli_sgemm_full_ref+0x4e0>
     954: aa0303f1     	mov	x17, x3
     958: b4fffd60     	cbz	x0, 0x904 <bli_sgemm_full_ref+0x4a8>
     95c: 8b11156f     	add	x15, x11, x17, lsl #5
     960: 8b110990     	add	x16, x12, x17, lsl #2
     964: cb110291     	sub	x17, x20, x17
     968: bc404600     	ldr	s0, [x16], #0x4
     96c: f1000631     	subs	x17, x17, #0x1
     970: bc0205e0     	str	s0, [x15], #0x20
     974: 54ffffa1     	b.ne	0x968 <bli_sgemm_full_ref+0x50c>
     978: 17ffffe3     	b	0x904 <bli_sgemm_full_ref+0x4a8>
     97c: f1001eff     	cmp	x23, #0x7
     980: 540000ad     	b.le	0x994 <bli_sgemm_full_ref+0x538>
     984: 1400001e     	b	0x9fc <bli_sgemm_full_ref+0x5a0>
     988: f940cfea     	ldr	x10, [sp, #0x198]
     98c: f100015f     	cmp	x10, #0x0
     990: 5400036d     	b.le	0x9fc <bli_sgemm_full_ref+0x5a0>
     994: aa0103ea     	mov	x10, x1
     998: aa1b03eb     	mov	x11, x27
     99c: 14000006     	b	0x9b4 <bli_sgemm_full_ref+0x558>
     9a0: 91000529     	add	x9, x9, #0x1
     9a4: 9100116b     	add	x11, x11, #0x4
     9a8: 9100114a     	add	x10, x10, #0x4
     9ac: f100213f     	cmp	x9, #0x8
     9b0: 54000260     	b.eq	0x9fc <bli_sgemm_full_ref+0x5a0>
     9b4: f1000a7f     	cmp	x19, #0x2
     9b8: 54000062     	b.hs	0x9c4 <bli_sgemm_full_ref+0x568>
     9bc: aa1f03ed     	mov	x13, xzr
     9c0: 14000009     	b	0x9e4 <bli_sgemm_full_ref+0x588>
     9c4: aa0203ec     	mov	x12, x2
     9c8: aa0b03ed     	mov	x13, x11
     9cc: f100098c     	subs	x12, x12, #0x2
     9d0: b81e01bf     	stur	wzr, [x13, #-0x20]
     9d4: b80405bf     	str	wzr, [x13], #0x40
     9d8: 54ffffa1     	b.ne	0x9cc <bli_sgemm_full_ref+0x570>
     9dc: aa0303ed     	mov	x13, x3
     9e0: b4fffe00     	cbz	x0, 0x9a0 <bli_sgemm_full_ref+0x544>
     9e4: 8b0d154c     	add	x12, x10, x13, lsl #5
     9e8: cb0d028d     	sub	x13, x20, x13
     9ec: f10005ad     	subs	x13, x13, #0x1
     9f0: b802059f     	str	wzr, [x12], #0x20
     9f4: 54ffffc1     	b.ne	0x9ec <bli_sgemm_full_ref+0x590>
     9f8: 17ffffea     	b	0x9a0 <bli_sgemm_full_ref+0x544>
     9fc: a91673fe     	stp	x30, x28, [sp, #0x160]
     a00: a91707fb     	stp	x27, x1, [sp, #0x170]
     a04: a9184be4     	stp	x4, x18, [sp, #0x180]
     a08: f900cbe5     	str	x5, [sp, #0x190]
     a0c: b4000ec8     	cbz	x8, 0xbe4 <bli_sgemm_full_ref+0x788>
     a10: 6f00e400     	movi	v0.2d, #0000000000000000
     a14: f940cfe8     	ldr	x8, [sp, #0x198]
     a18: f100051f     	cmp	x8, #0x1
     a1c: 3d952be0     	str	q0, [sp, #0x54a0]
     a20: 3d9527e0     	str	q0, [sp, #0x5490]
     a24: 3d9523e0     	str	q0, [sp, #0x5480]
     a28: 3d951fe0     	str	q0, [sp, #0x5470]
     a2c: 3d951be0     	str	q0, [sp, #0x5460]
     a30: 3d9517e0     	str	q0, [sp, #0x5450]
     a34: 3d9513e0     	str	q0, [sp, #0x5440]
     a38: 3d950fe0     	str	q0, [sp, #0x5430]
     a3c: 3d950be0     	str	q0, [sp, #0x5420]
     a40: 3d9507e0     	str	q0, [sp, #0x5410]
     a44: 3d9503e0     	str	q0, [sp, #0x5400]
     a48: 3d94ffe0     	str	q0, [sp, #0x53f0]
     a4c: 3d94fbe0     	str	q0, [sp, #0x53e0]
     a50: 3d94f7e0     	str	q0, [sp, #0x53d0]
     a54: 3d94f3e0     	str	q0, [sp, #0x53c0]
     a58: 3d94efe0     	str	q0, [sp, #0x53b0]
     a5c: 3d94ebe0     	str	q0, [sp, #0x53a0]
     a60: 3d94e7e0     	str	q0, [sp, #0x5390]
     a64: 3d94e3e0     	str	q0, [sp, #0x5380]
     a68: 3d94dfe0     	str	q0, [sp, #0x5370]
     a6c: 3d94dbe0     	str	q0, [sp, #0x5360]
     a70: 3d94d7e0     	str	q0, [sp, #0x5350]
     a74: 3d94d3e0     	str	q0, [sp, #0x5340]
     a78: 3d94cfe0     	str	q0, [sp, #0x5330]
     a7c: 5400116b     	b.lt	0xca8 <bli_sgemm_full_ref+0x84c>
     a80: 3dd4cffe     	ldr	q30, [sp, #0x5330]
     a84: 3dd4d3fd     	ldr	q29, [sp, #0x5340]
     a88: 910cc3e8     	add	x8, sp, #0x330
     a8c: 3dd4d7fc     	ldr	q28, [sp, #0x5350]
     a90: 3dd4dbfb     	ldr	q27, [sp, #0x5360]
     a94: aa1403e9     	mov	x9, x20
     a98: 3dd4dffa     	ldr	q26, [sp, #0x5370]
     a9c: 3dd4e3f9     	ldr	q25, [sp, #0x5380]
     aa0: 3dd4e7f8     	ldr	q24, [sp, #0x5390]
     aa4: 3dd4ebf7     	ldr	q23, [sp, #0x53a0]
     aa8: 3dd4eff6     	ldr	q22, [sp, #0x53b0]
     aac: 3dd4f3f5     	ldr	q21, [sp, #0x53c0]
     ab0: 3dd4f7f4     	ldr	q20, [sp, #0x53d0]
     ab4: 3dd4fbf3     	ldr	q19, [sp, #0x53e0]
     ab8: 3dd4fff2     	ldr	q18, [sp, #0x53f0]
     abc: 3dd503f1     	ldr	q17, [sp, #0x5400]
     ac0: 3dd507f0     	ldr	q16, [sp, #0x5410]
     ac4: 3dd50be7     	ldr	q7, [sp, #0x5420]
     ac8: 3dd50fe6     	ldr	q6, [sp, #0x5430]
     acc: 3dd513e5     	ldr	q5, [sp, #0x5440]
     ad0: 3dd517e4     	ldr	q4, [sp, #0x5450]
     ad4: 3dd51be3     	ldr	q3, [sp, #0x5460]
     ad8: 3dd51fe2     	ldr	q2, [sp, #0x5470]
     adc: 3dd523e1     	ldr	q1, [sp, #0x5480]
     ae0: 3dd527e0     	ldr	q0, [sp, #0x5490]
     ae4: 3dd52bff     	ldr	q31, [sp, #0x54a0]
     ae8: f9406fea     	ldr	x10, [sp, #0xd8]
     aec: ad7fa149     	ldp	q9, q8, [x10, #-0x10]
     af0: aa0803eb     	mov	x11, x8
     af4: 4ddfc96a     	ld1r	{ v10.4s }, [x11], #4
     af8: bd40016b     	ldr	s11, [x11]
     afc: f1000529     	subs	x9, x9, #0x1
     b00: 9100814a     	add	x10, x10, #0x20
     b04: 4f8b113c     	fmla	v28.4s, v9.4s, v11.s[0]
     b08: 4f8b111b     	fmla	v27.4s, v8.4s, v11.s[0]
     b0c: 2d412d0c     	ldp	s12, s11, [x8, #0x8]
     b10: 4e29cd5e     	fmla	v30.4s, v10.4s, v9.4s
     b14: 4e28cd5d     	fmla	v29.4s, v10.4s, v8.4s
     b18: 4f8b1138     	fmla	v24.4s, v9.4s, v11.s[0]
     b1c: 4f8b1117     	fmla	v23.4s, v8.4s, v11.s[0]
     b20: 2d422d0a     	ldp	s10, s11, [x8, #0x10]
     b24: 4f8c113a     	fmla	v26.4s, v9.4s, v12.s[0]
     b28: 4f8c1119     	fmla	v25.4s, v8.4s, v12.s[0]
     b2c: 4f8a1136     	fmla	v22.4s, v9.4s, v10.s[0]
     b30: 4f8a1115     	fmla	v21.4s, v8.4s, v10.s[0]
     b34: 4f8b1134     	fmla	v20.4s, v9.4s, v11.s[0]
     b38: 4f8b1113     	fmla	v19.4s, v8.4s, v11.s[0]
     b3c: 2d432d0a     	ldp	s10, s11, [x8, #0x18]
     b40: 4f8a1132     	fmla	v18.4s, v9.4s, v10.s[0]
     b44: 4f8a1111     	fmla	v17.4s, v8.4s, v10.s[0]
     b48: 4f8b1130     	fmla	v16.4s, v9.4s, v11.s[0]
     b4c: 4f8b1107     	fmla	v7.4s, v8.4s, v11.s[0]
     b50: 2d442d0a     	ldp	s10, s11, [x8, #0x20]
     b54: 4f8a1126     	fmla	v6.4s, v9.4s, v10.s[0]
     b58: 4f8a1105     	fmla	v5.4s, v8.4s, v10.s[0]
     b5c: 4f8b1124     	fmla	v4.4s, v9.4s, v11.s[0]
     b60: 4f8b1103     	fmla	v3.4s, v8.4s, v11.s[0]
     b64: 2d452d0a     	ldp	s10, s11, [x8, #0x28]
     b68: 9100c108     	add	x8, x8, #0x30
     b6c: 4f8a1122     	fmla	v2.4s, v9.4s, v10.s[0]
     b70: 4f8a1101     	fmla	v1.4s, v8.4s, v10.s[0]
     b74: 4f8b1120     	fmla	v0.4s, v9.4s, v11.s[0]
     b78: 4f8b111f     	fmla	v31.4s, v8.4s, v11.s[0]
     b7c: 54fffb81     	b.ne	0xaec <bli_sgemm_full_ref+0x690>
     b80: 3d94cffe     	str	q30, [sp, #0x5330]
     b84: 3d94d3fd     	str	q29, [sp, #0x5340]
     b88: 3d94d7fc     	str	q28, [sp, #0x5350]
     b8c: 3d94dbfb     	str	q27, [sp, #0x5360]
     b90: 3d94dffa     	str	q26, [sp, #0x5370]
     b94: 3d94e3f9     	str	q25, [sp, #0x5380]
     b98: 3d94e7f8     	str	q24, [sp, #0x5390]
     b9c: 3d94ebf7     	str	q23, [sp, #0x53a0]
     ba0: 3d94eff6     	str	q22, [sp, #0x53b0]
     ba4: 3d94f3f5     	str	q21, [sp, #0x53c0]
     ba8: 3d94f7f4     	str	q20, [sp, #0x53d0]
     bac: 3d94fbf3     	str	q19, [sp, #0x53e0]
     bb0: 3d94fff2     	str	q18, [sp, #0x53f0]
     bb4: 3d9503f1     	str	q17, [sp, #0x5400]
     bb8: 3d9507f0     	str	q16, [sp, #0x5410]
     bbc: 3d950be7     	str	q7, [sp, #0x5420]
     bc0: 3d950fe6     	str	q6, [sp, #0x5430]
     bc4: 3d9513e5     	str	q5, [sp, #0x5440]
     bc8: 3d9517e4     	str	q4, [sp, #0x5450]
     bcc: 3d951be3     	str	q3, [sp, #0x5460]
     bd0: 3d951fe2     	str	q2, [sp, #0x5470]
     bd4: 3d9523e1     	str	q1, [sp, #0x5480]
     bd8: 3d9527e0     	str	q0, [sp, #0x5490]
     bdc: 3d952bff     	str	q31, [sp, #0x54a0]
     be0: 14000032     	b	0xca8 <bli_sgemm_full_ref+0x84c>
     be4: f940cfe8     	ldr	x8, [sp, #0x198]
     be8: f100011f     	cmp	x8, #0x0
     bec: 540002cd     	b.le	0xc44 <bli_sgemm_full_ref+0x7e8>
     bf0: f10002bf     	cmp	x21, #0x0
     bf4: 5400192d     	b.le	0xf18 <bli_sgemm_full_ref+0xabc>
     bf8: 910cc3fb     	add	x27, sp, #0x330
     bfc: f10032bf     	cmp	x21, #0xc
     c00: 54001a02     	b.hs	0xf40 <bli_sgemm_full_ref+0xae4>
     c04: f9405ffc     	ldr	x28, [sp, #0xb8]
     c08: aa1403f9     	mov	x25, x20
     c0c: f940d7e2     	ldr	x2, [sp, #0x1a8]
     c10: aa1b03e0     	mov	x0, x27
     c14: aa1c03e1     	mov	x1, x28
     c18: 94000000     	bl	0xc18 <bli_sgemm_full_ref+0x7bc>
     c1c: f940d3e8     	ldr	x8, [sp, #0x1a0]
     c20: f85d83a2     	ldur	x2, [x29, #-0x28]
     c24: 2a1f03e1     	mov	w1, wzr
     c28: 8b080360     	add	x0, x27, x8
     c2c: 94000000     	bl	0xc2c <bli_sgemm_full_ref+0x7d0>
     c30: f1000739     	subs	x25, x25, #0x1
     c34: 8b1a039c     	add	x28, x28, x26
     c38: 9100c37b     	add	x27, x27, #0x30
     c3c: 54fffe81     	b.ne	0xc0c <bli_sgemm_full_ref+0x7b0>
     c40: 17ffff74     	b	0xa10 <bli_sgemm_full_ref+0x5b4>
     c44: 6f00e400     	movi	v0.2d, #0000000000000000
     c48: 3d952be0     	str	q0, [sp, #0x54a0]
     c4c: 3d9527e0     	str	q0, [sp, #0x5490]
     c50: 3d9523e0     	str	q0, [sp, #0x5480]
     c54: 3d951fe0     	str	q0, [sp, #0x5470]
     c58: 3d951be0     	str	q0, [sp, #0x5460]
     c5c: 3d9517e0     	str	q0, [sp, #0x5450]
     c60: 3d9513e0     	str	q0, [sp, #0x5440]
     c64: 3d950fe0     	str	q0, [sp, #0x5430]
     c68: 3d950be0     	str	q0, [sp, #0x5420]
     c6c: 3d9507e0     	str	q0, [sp, #0x5410]
     c70: 3d9503e0     	str	q0, [sp, #0x5400]
     c74: 3d94ffe0     	str	q0, [sp, #0x53f0]
     c78: 3d94fbe0     	str	q0, [sp, #0x53e0]
     c7c: 3d94f7e0     	str	q0, [sp, #0x53d0]
     c80: 3d94f3e0     	str	q0, [sp, #0x53c0]
     c84: 3d94efe0     	str	q0, [sp, #0x53b0]
     c88: 3d94ebe0     	str	q0, [sp, #0x53a0]
     c8c: 3d94e7e0     	str	q0, [sp, #0x5390]
     c90: 3d94e3e0     	str	q0, [sp, #0x5380]
     c94: 3d94dfe0     	str	q0, [sp, #0x5370]
     c98: 3d94dbe0     	str	q0, [sp, #0x5360]
     c9c: 3d94d7e0     	str	q0, [sp, #0x5350]
     ca0: 3d94d3e0     	str	q0, [sp, #0x5340]
     ca4: 3d94cfe0     	str	q0, [sp, #0x5330]
     ca8: 3dd4cfe0     	ldr	q0, [sp, #0x5330]
     cac: 3dc043e7     	ldr	q7, [sp, #0x100]
     cb0: f10006bf     	cmp	x21, #0x1
     cb4: 3dd4d3e1     	ldr	q1, [sp, #0x5340]
     cb8: 3dd4d7e2     	ldr	q2, [sp, #0x5350]
     cbc: 3dd4dbe3     	ldr	q3, [sp, #0x5360]
     cc0: 4f879000     	fmul	v0.4s, v0.4s, v7.s[0]
     cc4: 3dd4dfe4     	ldr	q4, [sp, #0x5370]
     cc8: 3dd4e3e5     	ldr	q5, [sp, #0x5380]
     ccc: 4f879021     	fmul	v1.4s, v1.4s, v7.s[0]
     cd0: 4f879042     	fmul	v2.4s, v2.4s, v7.s[0]
     cd4: 4f879063     	fmul	v3.4s, v3.4s, v7.s[0]
     cd8: 4f879084     	fmul	v4.4s, v4.4s, v7.s[0]
     cdc: 3dd4ebe6     	ldr	q6, [sp, #0x53a0]
     ce0: 4f8790a5     	fmul	v5.4s, v5.4s, v7.s[0]
     ce4: 3d94cfe0     	str	q0, [sp, #0x5330]
     ce8: 3dd4e7e0     	ldr	q0, [sp, #0x5390]
     cec: 3d94d3e1     	str	q1, [sp, #0x5340]
     cf0: 3dd4efe1     	ldr	q1, [sp, #0x53b0]
     cf4: 4f879000     	fmul	v0.4s, v0.4s, v7.s[0]
     cf8: 3d94d7e2     	str	q2, [sp, #0x5350]
     cfc: 4f8790c2     	fmul	v2.4s, v6.4s, v7.s[0]
     d00: 3d94dbe3     	str	q3, [sp, #0x5360]
     d04: 3dd4f3e3     	ldr	q3, [sp, #0x53c0]
     d08: 4f879021     	fmul	v1.4s, v1.4s, v7.s[0]
     d0c: 3dd4f7e6     	ldr	q6, [sp, #0x53d0]
     d10: 3d94dfe4     	str	q4, [sp, #0x5370]
     d14: 3dd4fbe4     	ldr	q4, [sp, #0x53e0]
     d18: 3d94e3e5     	str	q5, [sp, #0x5380]
     d1c: 4f879063     	fmul	v3.4s, v3.4s, v7.s[0]
     d20: 4f8790c5     	fmul	v5.4s, v6.4s, v7.s[0]
     d24: 3dd4ffe6     	ldr	q6, [sp, #0x53f0]
     d28: 3d94e7e0     	str	q0, [sp, #0x5390]
     d2c: 3d94ebe2     	str	q2, [sp, #0x53a0]
     d30: 4f879080     	fmul	v0.4s, v4.4s, v7.s[0]
     d34: 3dd503e2     	ldr	q2, [sp, #0x5400]
     d38: 4f8790c4     	fmul	v4.4s, v6.4s, v7.s[0]
     d3c: 3dd507e6     	ldr	q6, [sp, #0x5410]
     d40: 3d94efe1     	str	q1, [sp, #0x53b0]
     d44: 4f879041     	fmul	v1.4s, v2.4s, v7.s[0]
     d48: 3dd50be2     	ldr	q2, [sp, #0x5420]
     d4c: 3d94f3e3     	str	q3, [sp, #0x53c0]
     d50: 4f8790c3     	fmul	v3.4s, v6.4s, v7.s[0]
     d54: 3dd50fe6     	ldr	q6, [sp, #0x5430]
     d58: 3d94f7e5     	str	q5, [sp, #0x53d0]
     d5c: 3d94fbe0     	str	q0, [sp, #0x53e0]
     d60: 4f879040     	fmul	v0.4s, v2.4s, v7.s[0]
     d64: 3dd513e2     	ldr	q2, [sp, #0x5440]
     d68: 4f8790c5     	fmul	v5.4s, v6.4s, v7.s[0]
     d6c: 3dd517e6     	ldr	q6, [sp, #0x5450]
     d70: 3d94ffe4     	str	q4, [sp, #0x53f0]
     d74: 3d9503e1     	str	q1, [sp, #0x5400]
     d78: 4f879041     	fmul	v1.4s, v2.4s, v7.s[0]
     d7c: 3dd51be2     	ldr	q2, [sp, #0x5460]
     d80: 4f8790c4     	fmul	v4.4s, v6.4s, v7.s[0]
     d84: 3dd51fe6     	ldr	q6, [sp, #0x5470]
     d88: 3d9507e3     	str	q3, [sp, #0x5410]
     d8c: 3d950be0     	str	q0, [sp, #0x5420]
     d90: 4f879040     	fmul	v0.4s, v2.4s, v7.s[0]
     d94: 3dd523e2     	ldr	q2, [sp, #0x5480]
     d98: 4f8790c3     	fmul	v3.4s, v6.4s, v7.s[0]
     d9c: 3dd527e6     	ldr	q6, [sp, #0x5490]
     da0: 3d950fe5     	str	q5, [sp, #0x5430]
     da4: 3d9513e1     	str	q1, [sp, #0x5440]
     da8: 4f879041     	fmul	v1.4s, v2.4s, v7.s[0]
     dac: 3dd52be2     	ldr	q2, [sp, #0x54a0]
     db0: 4f8790c5     	fmul	v5.4s, v6.4s, v7.s[0]
     db4: 3d9517e4     	str	q4, [sp, #0x5450]
     db8: 3d951be0     	str	q0, [sp, #0x5460]
     dbc: 4f879040     	fmul	v0.4s, v2.4s, v7.s[0]
     dc0: 3d951fe3     	str	q3, [sp, #0x5470]
     dc4: 3d9523e1     	str	q1, [sp, #0x5480]
     dc8: 3d9527e5     	str	q5, [sp, #0x5490]
     dcc: 3d952be0     	str	q0, [sp, #0x54a0]
     dd0: 5400022b     	b.lt	0xe14 <bli_sgemm_full_ref+0x9b8>
     dd4: f10006ff     	cmp	x23, #0x1
     dd8: 540001eb     	b.lt	0xe14 <bli_sgemm_full_ref+0x9b8>
     ddc: f940abe8     	ldr	x8, [sp, #0x150]
     de0: 914017fb     	add	x27, sp, #0x5, lsl #12  // =0x5000
     de4: f9406bfa     	ldr	x26, [sp, #0xd0]
     de8: 910cc37b     	add	x27, x27, #0x330
     dec: 9106c3fc     	add	x28, sp, #0x1b0
     df0: d37ef519     	lsl	x25, x8, #2
     df4: 91001322     	add	x2, x25, #0x4
     df8: aa1c03e0     	mov	x0, x28
     dfc: aa1b03e1     	mov	x1, x27
     e00: 94000000     	bl	0xe00 <bli_sgemm_full_ref+0x9a4>
     e04: f100075a     	subs	x26, x26, #0x1
     e08: 9100837b     	add	x27, x27, #0x20
     e0c: 9100839c     	add	x28, x28, #0x20
     e10: 54ffff21     	b.ne	0xdf4 <bli_sgemm_full_ref+0x998>
     e14: a95283e2     	ldp	x2, x0, [sp, #0x128]
     e18: f10006ff     	cmp	x23, #0x1
     e1c: a958c3f2     	ldp	x18, x16, [sp, #0x188]
     e20: f94093e3     	ldr	x3, [sp, #0x120]
     e24: a9541be7     	ldp	x7, x6, [sp, #0x140]
     e28: f9409ff9     	ldr	x25, [sp, #0x138]
     e2c: f940b3fe     	ldr	x30, [sp, #0x160]
     e30: a95793e1     	ldp	x1, x4, [sp, #0x178]
     e34: a956effc     	ldp	x28, x27, [sp, #0x168]
     e38: 54ffd18b     	b.lt	0x868 <bli_sgemm_full_ref+0x40c>
     e3c: f10006bf     	cmp	x21, #0x1
     e40: 54ffd14b     	b.lt	0x868 <bli_sgemm_full_ref+0x40c>
     e44: f94067ec     	ldr	x12, [sp, #0xc8]
     e48: aa1f03e8     	mov	x8, xzr
     e4c: 9106c3e9     	add	x9, sp, #0x1b0
     e50: aa1203ea     	mov	x10, x18
     e54: aa0403eb     	mov	x11, x4
     e58: f10024df     	cmp	x6, #0x9
     e5c: 54000062     	b.hs	0xe68 <bli_sgemm_full_ref+0xa0c>
     e60: aa1f03ed     	mov	x13, xzr
     e64: 1400001d     	b	0xed8 <bli_sgemm_full_ref+0xa7c>
     e68: aa1903ed     	mov	x13, x25
     e6c: aa0b03ee     	mov	x14, x11
     e70: aa0c03ef     	mov	x15, x12
     e74: 3cde01e0     	ldur	q0, [x15, #-0x20]
     e78: 3cdc01e1     	ldur	q1, [x15, #-0x40]
     e7c: f10021ad     	subs	x13, x13, #0x8
     e80: 3dc019e2     	ldr	q2, [x15, #0x60]
     e84: 3dc011e3     	ldr	q3, [x15, #0x40]
     e88: 3cda01e4     	ldur	q4, [x15, #-0x60]
     e8c: 4e803820     	zip1	v0.4s, v1.4s, v0.4s
     e90: 3cd801e5     	ldur	q5, [x15, #-0x80]
     e94: 3dc009e6     	ldr	q6, [x15, #0x20]
     e98: 4e823862     	zip1	v2.4s, v3.4s, v2.4s
     e9c: 3dc001e7     	ldr	q7, [x15]
     ea0: 910401ef     	add	x15, x15, #0x100
     ea4: 4e8438a4     	zip1	v4.4s, v5.4s, v4.4s
     ea8: 6e004020     	ext	v0.16b, v1.16b, v0.16b, #0x8
     eac: 4e8638e1     	zip1	v1.4s, v7.4s, v6.4s
     eb0: 6e024062     	ext	v2.16b, v3.16b, v2.16b, #0x8
     eb4: 6e184404     	mov	v4.d[1], v0.d[1]
     eb8: 6e184441     	mov	v1.d[1], v2.d[1]
     ebc: ad7f89c0     	ldp	q0, q2, [x14, #-0x10]
     ec0: 4e20d480     	fadd	v0.4s, v4.4s, v0.4s
     ec4: 4e22d421     	fadd	v1.4s, v1.4s, v2.4s
     ec8: ad3f85c0     	stp	q0, q1, [x14, #-0x10]
     ecc: 910081ce     	add	x14, x14, #0x20
     ed0: 54fffd21     	b.ne	0xe74 <bli_sgemm_full_ref+0xa18>
     ed4: aa0703ed     	mov	x13, x7
     ed8: 8b0d152e     	add	x14, x9, x13, lsl #5
     edc: bc4205c0     	ldr	s0, [x14], #0x20
     ee0: bc6d7941     	ldr	s1, [x10, x13, lsl #2]
     ee4: 1e212800     	fadd	s0, s0, s1
     ee8: bc2d7940     	str	s0, [x10, x13, lsl #2]
     eec: 910005ad     	add	x13, x13, #0x1
     ef0: eb1501bf     	cmp	x13, x21
     ef4: 54ffff4b     	b.lt	0xedc <bli_sgemm_full_ref+0xa80>
     ef8: 91000508     	add	x8, x8, #0x1
     efc: 9100118c     	add	x12, x12, #0x4
     f00: 8b18016b     	add	x11, x11, x24
     f04: eb17011f     	cmp	x8, x23
     f08: 91001129     	add	x9, x9, #0x4
     f0c: 8b18014a     	add	x10, x10, x24
     f10: 54fffa4b     	b.lt	0xe58 <bli_sgemm_full_ref+0x9fc>
     f14: 17fffe55     	b	0x868 <bli_sgemm_full_ref+0x40c>
     f18: f9405bfb     	ldr	x27, [sp, #0xb0]
     f1c: aa1403f9     	mov	x25, x20
     f20: f85d83a2     	ldur	x2, [x29, #-0x28]
     f24: aa1b03e0     	mov	x0, x27
     f28: 2a1f03e1     	mov	w1, wzr
     f2c: 94000000     	bl	0xf2c <bli_sgemm_full_ref+0xad0>
     f30: f1000739     	subs	x25, x25, #0x1
     f34: 9100c37b     	add	x27, x27, #0x30
     f38: 54ffff41     	b.ne	0xf20 <bli_sgemm_full_ref+0xac4>
     f3c: 17fffeb5     	b	0xa10 <bli_sgemm_full_ref+0x5b4>
     f40: f9405ffc     	ldr	x28, [sp, #0xb8]
     f44: aa1403f9     	mov	x25, x20
     f48: f940d7e2     	ldr	x2, [sp, #0x1a8]
     f4c: aa1b03e0     	mov	x0, x27
     f50: aa1c03e1     	mov	x1, x28
     f54: 94000000     	bl	0xf54 <bli_sgemm_full_ref+0xaf8>
     f58: f1000739     	subs	x25, x25, #0x1
     f5c: 8b1a039c     	add	x28, x28, x26
     f60: 9100c37b     	add	x27, x27, #0x30
     f64: 54ffff21     	b.ne	0xf48 <bli_sgemm_full_ref+0xaec>
     f68: 17fffeaa     	b	0xa10 <bli_sgemm_full_ref+0x5b4>
     f6c: 914017ff     	add	sp, sp, #0x5, lsl #12   // =0x5000
     f70: 911303ff     	add	sp, sp, #0x4c0
     f74: a9484ff4     	ldp	x20, x19, [sp, #0x80]
     f78: a94757f6     	ldp	x22, x21, [sp, #0x70]
     f7c: a9465ff8     	ldp	x24, x23, [sp, #0x60]
     f80: a94567fa     	ldp	x26, x25, [sp, #0x50]
     f84: a9446ffc     	ldp	x28, x27, [sp, #0x40]
     f88: a9437bfd     	ldp	x29, x30, [sp, #0x30]
     f8c: 6d4223e9     	ldp	d9, d8, [sp, #0x20]
     f90: 6d412beb     	ldp	d11, d10, [sp, #0x10]
     f94: fc4907ec     	ldr	d12, [sp], #0x90
     f98: d65f03c0     	ret
