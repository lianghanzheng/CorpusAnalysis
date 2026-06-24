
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
     150: f100303f     	cmp	x1, #0xc
     154: bd400060     	ldr	s0, [x3]
     158: ad4113e3     	ldp	q3, q4, [sp, #0x20]
     15c: ad421be5     	ldp	q5, q6, [sp, #0x40]
     160: 52800189     	mov	w9, #0xc                // =12
     164: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
     168: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
     16c: 9a89b029     	csel	x9, x1, x9, lt
     170: 4f809063     	fmul	v3.4s, v3.4s, v0.s[0]
     174: 4f809084     	fmul	v4.4s, v4.4s, v0.s[0]
     178: f100003f     	cmp	x1, #0x0
     17c: 4f8090a5     	fmul	v5.4s, v5.4s, v0.s[0]
     180: 4f8090c6     	fmul	v6.4s, v6.4s, v0.s[0]
     184: fa40c804     	ccmp	x0, #0x0, #0x4, gt
     188: 1a9fd7ea     	cset	w10, gt
     18c: f940dfef     	ldr	x15, [sp, #0x1b8]
     190: ad000be1     	stp	q1, q2, [sp]
     194: ad431fe1     	ldp	q1, q7, [sp, #0x60]
     198: ad0113e3     	stp	q3, q4, [sp, #0x20]
     19c: ad4413e2     	ldp	q2, q4, [sp, #0x80]
     1a0: ad021be5     	stp	q5, q6, [sp, #0x40]
     1a4: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
     1a8: 4f8090e3     	fmul	v3.4s, v7.4s, v0.s[0]
     1ac: ad4517e7     	ldp	q7, q5, [sp, #0xa0]
     1b0: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
     1b4: 4f809084     	fmul	v4.4s, v4.4s, v0.s[0]
     1b8: 4f8090e6     	fmul	v6.4s, v7.4s, v0.s[0]
     1bc: ad030fe1     	stp	q1, q3, [sp, #0x60]
     1c0: 4f8090a1     	fmul	v1.4s, v5.4s, v0.s[0]
     1c4: ad460fe7     	ldp	q7, q3, [sp, #0xc0]
     1c8: ad0413e2     	stp	q2, q4, [sp, #0x80]
     1cc: 4f8090e5     	fmul	v5.4s, v7.4s, v0.s[0]
     1d0: 4f809062     	fmul	v2.4s, v3.4s, v0.s[0]
     1d4: ad0507e6     	stp	q6, q1, [sp, #0xa0]
     1d8: ad470fe7     	ldp	q7, q3, [sp, #0xe0]
     1dc: 4f8090e4     	fmul	v4.4s, v7.4s, v0.s[0]
     1e0: 4f809061     	fmul	v1.4s, v3.4s, v0.s[0]
     1e4: ad060be5     	stp	q5, q2, [sp, #0xc0]
     1e8: ad481be3     	ldp	q3, q6, [sp, #0x100]
     1ec: bd4000c7     	ldr	s7, [x6]
     1f0: 1e2020e8     	fcmp	s7, #0.0
     1f4: 4f809062     	fmul	v2.4s, v3.4s, v0.s[0]
     1f8: 4f8090c3     	fmul	v3.4s, v6.4s, v0.s[0]
     1fc: ad0707e4     	stp	q4, q1, [sp, #0xe0]
     200: ad4907e5     	ldp	q5, q1, [sp, #0x120]
     204: 4f8090a4     	fmul	v4.4s, v5.4s, v0.s[0]
     208: ad080fe2     	stp	q2, q3, [sp, #0x100]
     20c: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
     210: ad4a0be5     	ldp	q5, q2, [sp, #0x140]
     214: 4f8090a3     	fmul	v3.4s, v5.4s, v0.s[0]
     218: ad4b17e6     	ldp	q6, q5, [sp, #0x160]
     21c: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
     220: ad0907e4     	stp	q4, q1, [sp, #0x120]
     224: 4f8090c6     	fmul	v6.4s, v6.4s, v0.s[0]
     228: 4f8090a0     	fmul	v0.4s, v5.4s, v0.s[0]
     22c: ad0a0be3     	stp	q3, q2, [sp, #0x140]
     230: ad0b03e6     	stp	q6, q0, [sp, #0x160]
     234: 54000661     	b.ne	0x300 <bli_sgemm_8x12_simd_ref+0x300>
     238: 34000f8a     	cbz	w10, 0x428 <bli_sgemm_8x12_simd_ref+0x428>
     23c: d37ef510     	lsl	x16, x8, #2
     240: 8b08050e     	add	x14, x8, x8, lsl #1
     244: d37be911     	lsl	x17, x8, #5
     248: d37df10a     	lsl	x10, x8, #3
     24c: d37ced0b     	lsl	x11, x8, #4
     250: d37ef5ef     	lsl	x15, x15, #2
     254: 8b08020d     	add	x13, x16, x8
     258: d37ef5cc     	lsl	x12, x14, #2
     25c: d37df1ce     	lsl	x14, x14, #3
     260: d37ef5ad     	lsl	x13, x13, #2
     264: 910003f2     	mov	x18, sp
     268: cb100230     	sub	x16, x17, x16
     26c: 91004251     	add	x17, x18, #0x10
     270: 14000005     	b	0x284 <bli_sgemm_8x12_simd_ref+0x284>
     274: f1000529     	subs	x9, x9, #0x1
     278: 8b0f00e7     	add	x7, x7, x15
     27c: 91008231     	add	x17, x17, #0x20
     280: 54000d40     	b.eq	0x428 <bli_sgemm_8x12_simd_ref+0x428>
     284: bc5f0220     	ldur	s0, [x17, #-0x10]
     288: f100041f     	cmp	x0, #0x1
     28c: bd0000e0     	str	s0, [x7]
     290: 54ffff20     	b.eq	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     294: bc5f4220     	ldur	s0, [x17, #-0xc]
     298: f100081f     	cmp	x0, #0x2
     29c: bc2878e0     	str	s0, [x7, x8, lsl #2]
     2a0: 54fffea0     	b.eq	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     2a4: bc5f8220     	ldur	s0, [x17, #-0x8]
     2a8: f1000c1f     	cmp	x0, #0x3
     2ac: bc2a68e0     	str	s0, [x7, x10]
     2b0: 54fffe20     	b.eq	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     2b4: bc5fc220     	ldur	s0, [x17, #-0x4]
     2b8: f100101f     	cmp	x0, #0x4
     2bc: bc2c68e0     	str	s0, [x7, x12]
     2c0: 54fffda0     	b.eq	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     2c4: bd400220     	ldr	s0, [x17]
     2c8: f100141f     	cmp	x0, #0x5
     2cc: bc2b68e0     	str	s0, [x7, x11]
     2d0: 54fffd20     	b.eq	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     2d4: bd400620     	ldr	s0, [x17, #0x4]
     2d8: f100181f     	cmp	x0, #0x6
     2dc: bc2d68e0     	str	s0, [x7, x13]
     2e0: 54fffca0     	b.eq	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     2e4: bd400a20     	ldr	s0, [x17, #0x8]
     2e8: f1001c1f     	cmp	x0, #0x7
     2ec: bc2e68e0     	str	s0, [x7, x14]
     2f0: 54fffc20     	b.eq	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     2f4: bd400e20     	ldr	s0, [x17, #0xc]
     2f8: bc3068e0     	str	s0, [x7, x16]
     2fc: 17ffffde     	b	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     300: 3400094a     	cbz	w10, 0x428 <bli_sgemm_8x12_simd_ref+0x428>
     304: d37ef510     	lsl	x16, x8, #2
     308: 8b08050e     	add	x14, x8, x8, lsl #1
     30c: d37be911     	lsl	x17, x8, #5
     310: d37df10a     	lsl	x10, x8, #3
     314: d37ced0b     	lsl	x11, x8, #4
     318: d37ef5ef     	lsl	x15, x15, #2
     31c: 8b08020d     	add	x13, x16, x8
     320: d37ef5cc     	lsl	x12, x14, #2
     324: d37df1ce     	lsl	x14, x14, #3
     328: d37ef5ad     	lsl	x13, x13, #2
     32c: 910003f2     	mov	x18, sp
     330: cb100230     	sub	x16, x17, x16
     334: 91004251     	add	x17, x18, #0x10
     338: 14000005     	b	0x34c <bli_sgemm_8x12_simd_ref+0x34c>
     33c: f1000529     	subs	x9, x9, #0x1
     340: 91008231     	add	x17, x17, #0x20
     344: 8b0f00e7     	add	x7, x7, x15
     348: 54000700     	b.eq	0x428 <bli_sgemm_8x12_simd_ref+0x428>
     34c: bd4000e0     	ldr	s0, [x7]
     350: bd4000c1     	ldr	s1, [x6]
     354: f100041f     	cmp	x0, #0x1
     358: bc5f0222     	ldur	s2, [x17, #-0x10]
     35c: 1f010800     	fmadd	s0, s0, s1, s2
     360: bd0000e0     	str	s0, [x7]
     364: 54fffec0     	b.eq	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     368: bc6878e0     	ldr	s0, [x7, x8, lsl #2]
     36c: bd4000c1     	ldr	s1, [x6]
     370: f100081f     	cmp	x0, #0x2
     374: bc5f4222     	ldur	s2, [x17, #-0xc]
     378: 1f010800     	fmadd	s0, s0, s1, s2
     37c: bc2878e0     	str	s0, [x7, x8, lsl #2]
     380: 54fffde0     	b.eq	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     384: bc6a68e0     	ldr	s0, [x7, x10]
     388: bd4000c1     	ldr	s1, [x6]
     38c: f1000c1f     	cmp	x0, #0x3
     390: bc5f8222     	ldur	s2, [x17, #-0x8]
     394: 1f010800     	fmadd	s0, s0, s1, s2
     398: bc2a68e0     	str	s0, [x7, x10]
     39c: 54fffd00     	b.eq	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     3a0: bc6c68e0     	ldr	s0, [x7, x12]
     3a4: bd4000c1     	ldr	s1, [x6]
     3a8: f100101f     	cmp	x0, #0x4
     3ac: bc5fc222     	ldur	s2, [x17, #-0x4]
     3b0: 1f010800     	fmadd	s0, s0, s1, s2
     3b4: bc2c68e0     	str	s0, [x7, x12]
     3b8: 54fffc20     	b.eq	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     3bc: bc6b68e0     	ldr	s0, [x7, x11]
     3c0: bd4000c1     	ldr	s1, [x6]
     3c4: f100141f     	cmp	x0, #0x5
     3c8: bd400222     	ldr	s2, [x17]
     3cc: 1f010800     	fmadd	s0, s0, s1, s2
     3d0: bc2b68e0     	str	s0, [x7, x11]
     3d4: 54fffb40     	b.eq	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     3d8: bc6d68e0     	ldr	s0, [x7, x13]
     3dc: bd4000c1     	ldr	s1, [x6]
     3e0: f100181f     	cmp	x0, #0x6
     3e4: bd400622     	ldr	s2, [x17, #0x4]
     3e8: 1f010800     	fmadd	s0, s0, s1, s2
     3ec: bc2d68e0     	str	s0, [x7, x13]
     3f0: 54fffa60     	b.eq	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     3f4: bc6e68e0     	ldr	s0, [x7, x14]
     3f8: bd4000c1     	ldr	s1, [x6]
     3fc: f1001c1f     	cmp	x0, #0x7
     400: bd400a22     	ldr	s2, [x17, #0x8]
     404: 1f010800     	fmadd	s0, s0, s1, s2
     408: bc2e68e0     	str	s0, [x7, x14]
     40c: 54fff980     	b.eq	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     410: bc7068e0     	ldr	s0, [x7, x16]
     414: bd4000c1     	ldr	s1, [x6]
     418: bd400e22     	ldr	s2, [x17, #0xc]
     41c: 1f010800     	fmadd	s0, s0, s1, s2
     420: bc3068e0     	str	s0, [x7, x16]
     424: 17ffffc6     	b	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     428: 6d59a3e9     	ldp	d9, d8, [sp, #0x198]
     42c: f940d7fd     	ldr	x29, [sp, #0x1a8]
     430: 6d58abeb     	ldp	d11, d10, [sp, #0x188]
     434: fd40c3ec     	ldr	d12, [sp, #0x180]
     438: 9106c3ff     	add	sp, sp, #0x1b0
     43c: d65f03c0     	ret
