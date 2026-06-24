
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

0000000000000440 <bli_sgemm_full_ref>:
     440: fc170fec     	str	d12, [sp, #-0x90]!
     444: 6d012beb     	stp	d11, d10, [sp, #0x10]
     448: 6d0223e9     	stp	d9, d8, [sp, #0x20]
     44c: a9037bfd     	stp	x29, x30, [sp, #0x30]
     450: a9046ffc     	stp	x28, x27, [sp, #0x40]
     454: a90567fa     	stp	x26, x25, [sp, #0x50]
     458: a9065ff8     	stp	x24, x23, [sp, #0x60]
     45c: a90757f6     	stp	x22, x21, [sp, #0x70]
     460: a9084ff4     	stp	x20, x19, [sp, #0x80]
     464: 9100c3fd     	add	x29, sp, #0x30
     468: d14017ff     	sub	sp, sp, #0x5, lsl #12   // =0x5000
     46c: d11243ff     	sub	sp, sp, #0x490
     470: f100041f     	cmp	x0, #0x1
     474: f90037e5     	str	x5, [sp, #0x68]
     478: f9000fe3     	str	x3, [sp, #0x18]
     47c: 3d804be0     	str	q0, [sp, #0x120]
     480: f9009be0     	str	x0, [sp, #0x130]
     484: 540004eb     	b.lt	0x520 <bli_sgemm_full_ref+0xe0>
     488: f100043f     	cmp	x1, #0x1
     48c: 540004ab     	b.lt	0x520 <bli_sgemm_full_ref+0xe0>
     490: f9400fec     	ldr	x12, [sp, #0x18]
     494: d37ef489     	lsl	x9, x4, #2
     498: aa1f03e8     	mov	x8, xzr
     49c: 927dec2a     	and	x10, x1, #0x7ffffffffffffff8
     4a0: 9100418b     	add	x11, x12, #0x10
     4a4: 14000007     	b	0x4c0 <bli_sgemm_full_ref+0x80>
     4a8: f9409bed     	ldr	x13, [sp, #0x130]
     4ac: 91000508     	add	x8, x8, #0x1
     4b0: 8b09016b     	add	x11, x11, x9
     4b4: 8b09018c     	add	x12, x12, x9
     4b8: eb0d011f     	cmp	x8, x13
     4bc: 54000320     	b.eq	0x520 <bli_sgemm_full_ref+0xe0>
     4c0: f100203f     	cmp	x1, #0x8
     4c4: 54000062     	b.hs	0x4d0 <bli_sgemm_full_ref+0x90>
     4c8: aa1f03ee     	mov	x14, xzr
     4cc: 1400000d     	b	0x500 <bli_sgemm_full_ref+0xc0>
     4d0: aa0b03ed     	mov	x13, x11
     4d4: 927dec2e     	and	x14, x1, #0x7ffffffffffffff8
     4d8: ad7f89a0     	ldp	q0, q2, [x13, #-0x10]
     4dc: f10021ce     	subs	x14, x14, #0x8
     4e0: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     4e4: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     4e8: ad3f89a0     	stp	q0, q2, [x13, #-0x10]
     4ec: 910081ad     	add	x13, x13, #0x20
     4f0: 54ffff41     	b.ne	0x4d8 <bli_sgemm_full_ref+0x98>
     4f4: eb0a003f     	cmp	x1, x10
     4f8: 927dec2e     	and	x14, x1, #0x7ffffffffffffff8
     4fc: 54fffd60     	b.eq	0x4a8 <bli_sgemm_full_ref+0x68>
     500: 8b0e098d     	add	x13, x12, x14, lsl #2
     504: cb0e002e     	sub	x14, x1, x14
     508: bd4001a0     	ldr	s0, [x13]
     50c: f10005ce     	subs	x14, x14, #0x1
     510: 1e200820     	fmul	s0, s1, s0
     514: bc0045a0     	str	s0, [x13], #0x4
     518: 54ffff81     	b.ne	0x508 <bli_sgemm_full_ref+0xc8>
     51c: 17ffffe3     	b	0x4a8 <bli_sgemm_full_ref+0x68>
     520: f100045f     	cmp	x2, #0x1
     524: 54004ceb     	b.lt	0xec0 <bli_sgemm_full_ref+0xa80>
     528: f100043f     	cmp	x1, #0x1
     52c: 54004cab     	b.lt	0xec0 <bli_sgemm_full_ref+0xa80>
     530: f9409be8     	ldr	x8, [sp, #0x130]
     534: f1000508     	subs	x8, x8, #0x1
     538: 54004c4b     	b.lt	0xec0 <bli_sgemm_full_ref+0xa80>
     53c: f94037eb     	ldr	x11, [sp, #0x68]
     540: f94033a9     	ldr	x9, [x29, #0x60]
     544: d343fd08     	lsr	x8, x8, #3
     548: f9409bea     	ldr	x10, [sp, #0x130]
     54c: d37ef4d8     	lsl	x24, x6, #2
     550: aa1f03ec     	mov	x12, xzr
     554: 9100116b     	add	x11, x11, #0x4
     558: f9008fe8     	str	x8, [sp, #0x118]
     55c: 91400fe8     	add	x8, sp, #0x3, lsl #12   // =0x3000
     560: f90033eb     	str	x11, [sp, #0x60]
     564: d37ef52b     	lsl	x11, x9, #2
     568: 910c0108     	add	x8, x8, #0x300
     56c: d37ef54a     	lsl	x10, x10, #2
     570: d376d529     	lsl	x9, x9, #10
     574: 9100810f     	add	x15, x8, #0x20
     578: f81d83ab     	stur	x11, [x29, #-0x28]
     57c: d37be8cb     	lsl	x11, x6, #5
     580: aa1f03ed     	mov	x13, xzr
     584: a9008be9     	stp	x9, x2, [sp, #0x8]
     588: 910603e9     	add	x9, sp, #0x180
     58c: aa1f03ee     	mov	x14, xzr
     590: f9008beb     	str	x11, [sp, #0x110]
     594: 9100810b     	add	x11, x8, #0x20
     598: f9005beb     	str	x11, [sp, #0xb0]
     59c: 8b0a01eb     	add	x11, x15, x10
     5a0: 8b0a010a     	add	x10, x8, x10
     5a4: 91004108     	add	x8, x8, #0x10
     5a8: a904afea     	stp	x10, x11, [sp, #0x48]
     5ac: f90077e8     	str	x8, [sp, #0xe8]
     5b0: 91020128     	add	x8, x9, #0x80
     5b4: 52802009     	mov	w9, #0x100              // =256
     5b8: f90057e8     	str	x8, [sp, #0xa8]
     5bc: d37be888     	lsl	x8, x4, #5
     5c0: f9002fe1     	str	x1, [sp, #0x58]
     5c4: f90087e8     	str	x8, [sp, #0x108]
     5c8: d37ef488     	lsl	x8, x4, #2
     5cc: f90063e8     	str	x8, [sp, #0xc0]
     5d0: 14000010     	b	0x610 <bli_sgemm_full_ref+0x1d0>
     5d4: a94623eb     	ldp	x11, x8, [sp, #0x60]
     5d8: a942b7ee     	ldp	x14, x13, [sp, #0x28]
     5dc: a9439fec     	ldp	x12, x7, [sp, #0x38]
     5e0: f94013e9     	ldr	x9, [sp, #0x20]
     5e4: 9110016a     	add	x10, x11, #0x400
     5e8: f9400be2     	ldr	x2, [sp, #0x10]
     5ec: 910005ad     	add	x13, x13, #0x1
     5f0: 91040129     	add	x9, x9, #0x100
     5f4: 91100108     	add	x8, x8, #0x400
     5f8: eb0201df     	cmp	x14, x2
     5fc: d104018c     	sub	x12, x12, #0x100
     600: a90623ea     	stp	x10, x8, [sp, #0x60]
     604: f94007e8     	ldr	x8, [sp, #0x8]
     608: 8b0800e7     	add	x7, x7, x8
     60c: 540045aa     	b.ge	0xec0 <bli_sgemm_full_ref+0xa80>
     610: eb09005f     	cmp	x2, x9
     614: 910401cb     	add	x11, x14, #0x100
     618: cb0e0048     	sub	x8, x2, x14
     61c: a9022fe9     	stp	x9, x11, [sp, #0x20]
     620: 9a89b049     	csel	x9, x2, x9, lt
     624: eb0b005f     	cmp	x2, x11
     628: 8b0c0137     	add	x23, x9, x12
     62c: 92400129     	and	x9, x9, #0x1
     630: 9a8bb04a     	csel	x10, x2, x11, lt
     634: cb0902e0     	sub	x0, x23, x9
     638: eb02017f     	cmp	x11, x2
     63c: 52802009     	mov	w9, #0x100              // =256
     640: 9a89c102     	csel	x2, x8, x9, gt
     644: f9400fe8     	ldr	x8, [sp, #0x18]
     648: cb0d2155     	sub	x21, x10, x13, lsl #8
     64c: aa1f03ef     	mov	x15, xzr
     650: aa1f03f0     	mov	x16, xzr
     654: aa1f03f1     	mov	x17, xzr
     658: 92400153     	and	x19, x10, #0x1
     65c: aa0803f2     	mov	x18, x8
     660: 91004103     	add	x3, x8, #0x10
     664: 52800189     	mov	w9, #0xc                // =12
     668: a90333ed     	stp	x13, x12, [sp, #0x30]
     66c: f90023e7     	str	x7, [sp, #0x40]
     670: f90053e7     	str	x7, [sp, #0xa0]
     674: a90f83e2     	stp	x2, x0, [sp, #0xf8]
     678: 1400000f     	b	0x6b4 <bli_sgemm_full_ref+0x274>
     67c: a948c3f1     	ldp	x17, x16, [sp, #0x88]
     680: f9402fe1     	ldr	x1, [sp, #0x58]
     684: a949a3ef     	ldp	x15, x8, [sp, #0x98]
     688: f94043f2     	ldr	x18, [sp, #0x80]
     68c: a9470fe9     	ldp	x9, x3, [sp, #0x70]
     690: 91000610     	add	x16, x16, #0x1
     694: eb01023f     	cmp	x17, x1
     698: 9100c252     	add	x18, x18, #0x30
     69c: 9100c108     	add	x8, x8, #0x30
     6a0: d10031ef     	sub	x15, x15, #0xc
     6a4: 91003129     	add	x9, x9, #0xc
     6a8: 9100c063     	add	x3, x3, #0x30
     6ac: f90053e8     	str	x8, [sp, #0xa0]
     6b0: 54fff92a     	b.ge	0x5d4 <bli_sgemm_full_ref+0x194>
     6b4: eb09003f     	cmp	x1, x9
     6b8: a9070fe9     	stp	x9, x3, [sp, #0x70]
     6bc: 9100322e     	add	x14, x17, #0xc
     6c0: 9a89b029     	csel	x9, x1, x9, lt
     6c4: 5280018c     	mov	w12, #0xc               // =12
     6c8: 9280016d     	mov	x13, #-0xc              // =-12
     6cc: 8b0f0129     	add	x9, x9, x15
     6d0: a944ebe6     	ldp	x6, x26, [sp, #0x48]
     6d4: f100313f     	cmp	x9, #0xc
     6d8: a9466ffe     	ldp	x30, x27, [sp, #0x60]
     6dc: 9a8cb12a     	csel	x10, x9, x12, lt
     6e0: eb0e003f     	cmp	x1, x14
     6e4: aa1f03e4     	mov	x4, xzr
     6e8: 9a8eb02b     	csel	x11, x1, x14, lt
     6ec: 9b0d2e0d     	madd	x13, x16, x13, x11
     6f0: eb0101df     	cmp	x14, x1
     6f4: d37ef52b     	lsl	x11, x9, #2
     6f8: aa1f03e8     	mov	x8, xzr
     6fc: aa1203e5     	mov	x5, x18
     700: a9093ff0     	stp	x16, x15, [sp, #0x90]
     704: f900bfeb     	str	x11, [sp, #0x178]
     708: 5280010b     	mov	w11, #0x8               // =8
     70c: a9083bf2     	stp	x18, x14, [sp, #0x80]
     710: a90dabed     	stp	x13, x10, [sp, #0xd8]
     714: cb11002a     	sub	x10, x1, x17
     718: 9a8cc159     	csel	x25, x10, x12, gt
     71c: f24009aa     	ands	x10, x13, #0x7
     720: 9a8a016a     	csel	x10, x11, x10, eq
     724: d37ef73c     	lsl	x28, x25, #2
     728: cb0a01ab     	sub	x11, x13, x10
     72c: cb0a0129     	sub	x9, x9, x10
     730: a90cafe9     	stp	x9, x11, [sp, #0xc8]
     734: f9007bfc     	str	x28, [sp, #0xf0]
     738: 1400000d     	b	0x76c <bli_sgemm_full_ref+0x32c>
     73c: a95123e9     	ldp	x9, x8, [sp, #0x110]
     740: d100835a     	sub	x26, x26, #0x20
     744: d10080c6     	sub	x6, x6, #0x20
     748: 8b0903de     	add	x30, x30, x9
     74c: 8b09037b     	add	x27, x27, x9
     750: f94087e9     	ldr	x9, [sp, #0x108]
     754: eb08009f     	cmp	x4, x8
     758: f940bbe8     	ldr	x8, [sp, #0x170]
     75c: 91000484     	add	x4, x4, #0x1
     760: 8b090063     	add	x3, x3, x9
     764: 8b0900a5     	add	x5, x5, x9
     768: 54fff8a0     	b.eq	0x67c <bli_sgemm_full_ref+0x23c>
     76c: f9409bea     	ldr	x10, [sp, #0x130]
     770: 91002112     	add	x18, x8, #0x8
     774: 5280010b     	mov	w11, #0x8               // =8
     778: eb12015f     	cmp	x10, x18
     77c: 9a92b149     	csel	x9, x10, x18, lt
     780: cb040d29     	sub	x9, x9, x4, lsl #3
     784: f100213f     	cmp	x9, #0x8
     788: 9a8bb121     	csel	x1, x9, x11, lt
     78c: cb080149     	sub	x9, x10, x8
     790: eb0a025f     	cmp	x18, x10
     794: 9a8bc136     	csel	x22, x9, x11, gt
     798: b4000576     	cbz	x22, 0x844 <bli_sgemm_full_ref+0x404>
     79c: f100045f     	cmp	x2, #0x1
     7a0: 540008ab     	b.lt	0x8b4 <bli_sgemm_full_ref+0x474>
     7a4: 91400feb     	add	x11, sp, #0x3, lsl #12  // =0x3000
     7a8: f9405bed     	ldr	x13, [sp, #0xb0]
     7ac: aa1f03ea     	mov	x10, xzr
     7b0: 910c016b     	add	x11, x11, #0x300
     7b4: aa1b03ec     	mov	x12, x27
     7b8: aa1e03ee     	mov	x14, x30
     7bc: 14000008     	b	0x7dc <bli_sgemm_full_ref+0x39c>
     7c0: 9100054a     	add	x10, x10, #0x1
     7c4: 8b1801ce     	add	x14, x14, x24
     7c8: 910011ad     	add	x13, x13, #0x4
     7cc: eb16015f     	cmp	x10, x22
     7d0: 9100116b     	add	x11, x11, #0x4
     7d4: 8b18018c     	add	x12, x12, x24
     7d8: 54000300     	b.eq	0x838 <bli_sgemm_full_ref+0x3f8>
     7dc: f1000abf     	cmp	x21, #0x2
     7e0: 54000062     	b.hs	0x7ec <bli_sgemm_full_ref+0x3ac>
     7e4: aa1f03f1     	mov	x17, xzr
     7e8: 1400000c     	b	0x818 <bli_sgemm_full_ref+0x3d8>
     7ec: aa0003ef     	mov	x15, x0
     7f0: aa0d03f0     	mov	x16, x13
     7f4: aa0e03f1     	mov	x17, x14
     7f8: 2d7f8620     	ldp	s0, s1, [x17, #-0x4]
     7fc: f10009ef     	subs	x15, x15, #0x2
     800: 91002231     	add	x17, x17, #0x8
     804: bc1e0200     	stur	s0, [x16, #-0x20]
     808: bc040601     	str	s1, [x16], #0x40
     80c: 54ffff61     	b.ne	0x7f8 <bli_sgemm_full_ref+0x3b8>
     810: cb1302b1     	sub	x17, x21, x19
     814: b4fffd73     	cbz	x19, 0x7c0 <bli_sgemm_full_ref+0x380>
     818: 8b11156f     	add	x15, x11, x17, lsl #5
     81c: 8b110990     	add	x16, x12, x17, lsl #2
     820: cb1102f1     	sub	x17, x23, x17
     824: bc404600     	ldr	s0, [x16], #0x4
     828: f1000631     	subs	x17, x17, #0x1
     82c: bc0205e0     	str	s0, [x15], #0x20
     830: 54ffffa1     	b.ne	0x824 <bli_sgemm_full_ref+0x3e4>
     834: 17ffffe3     	b	0x7c0 <bli_sgemm_full_ref+0x380>
     838: f10022df     	cmp	x22, #0x8
     83c: 5400008b     	b.lt	0x84c <bli_sgemm_full_ref+0x40c>
     840: 1400001d     	b	0x8b4 <bli_sgemm_full_ref+0x474>
     844: f100045f     	cmp	x2, #0x1
     848: 5400036b     	b.lt	0x8b4 <bli_sgemm_full_ref+0x474>
     84c: aa0603ea     	mov	x10, x6
     850: aa1a03eb     	mov	x11, x26
     854: 14000006     	b	0x86c <bli_sgemm_full_ref+0x42c>
     858: 91000529     	add	x9, x9, #0x1
     85c: 9100116b     	add	x11, x11, #0x4
     860: 9100114a     	add	x10, x10, #0x4
     864: f100213f     	cmp	x9, #0x8
     868: 54000260     	b.eq	0x8b4 <bli_sgemm_full_ref+0x474>
     86c: f1000abf     	cmp	x21, #0x2
     870: 54000062     	b.hs	0x87c <bli_sgemm_full_ref+0x43c>
     874: aa1f03ed     	mov	x13, xzr
     878: 14000009     	b	0x89c <bli_sgemm_full_ref+0x45c>
     87c: aa0003ec     	mov	x12, x0
     880: aa0b03ed     	mov	x13, x11
     884: f100098c     	subs	x12, x12, #0x2
     888: b81e01bf     	stur	wzr, [x13, #-0x20]
     88c: b80405bf     	str	wzr, [x13], #0x40
     890: 54ffffa1     	b.ne	0x884 <bli_sgemm_full_ref+0x444>
     894: cb1302ad     	sub	x13, x21, x19
     898: b4fffe13     	cbz	x19, 0x858 <bli_sgemm_full_ref+0x418>
     89c: 8b0d154c     	add	x12, x10, x13, lsl #5
     8a0: cb0d02ed     	sub	x13, x23, x13
     8a4: f10005ad     	subs	x13, x13, #0x1
     8a8: b802059f     	str	wzr, [x12], #0x20
     8ac: 54ffffc1     	b.ne	0x8a4 <bli_sgemm_full_ref+0x464>
     8b0: 17ffffea     	b	0x858 <bli_sgemm_full_ref+0x418>
     8b4: f900bbf2     	str	x18, [sp, #0x170]
     8b8: b40003a8     	cbz	x8, 0x92c <bli_sgemm_full_ref+0x4ec>
     8bc: 6f00e400     	movi	v0.2d, #0000000000000000
     8c0: f100045f     	cmp	x2, #0x1
     8c4: 3d951fe0     	str	q0, [sp, #0x5470]
     8c8: 3d951be0     	str	q0, [sp, #0x5460]
     8cc: 3d9517e0     	str	q0, [sp, #0x5450]
     8d0: 3d9513e0     	str	q0, [sp, #0x5440]
     8d4: 3d950fe0     	str	q0, [sp, #0x5430]
     8d8: 3d950be0     	str	q0, [sp, #0x5420]
     8dc: 3d9507e0     	str	q0, [sp, #0x5410]
     8e0: 3d9503e0     	str	q0, [sp, #0x5400]
     8e4: 3d94ffe0     	str	q0, [sp, #0x53f0]
     8e8: 3d94fbe0     	str	q0, [sp, #0x53e0]
     8ec: 3d94f7e0     	str	q0, [sp, #0x53d0]
     8f0: 3d94f3e0     	str	q0, [sp, #0x53c0]
     8f4: 3d94efe0     	str	q0, [sp, #0x53b0]
     8f8: 3d94ebe0     	str	q0, [sp, #0x53a0]
     8fc: 3d94e7e0     	str	q0, [sp, #0x5390]
     900: 3d94e3e0     	str	q0, [sp, #0x5380]
     904: 3d94dfe0     	str	q0, [sp, #0x5370]
     908: 3d94dbe0     	str	q0, [sp, #0x5360]
     90c: 3d94d7e0     	str	q0, [sp, #0x5350]
     910: 3d94d3e0     	str	q0, [sp, #0x5340]
     914: 3d94cfe0     	str	q0, [sp, #0x5330]
     918: 3d94cbe0     	str	q0, [sp, #0x5320]
     91c: 3d94c7e0     	str	q0, [sp, #0x5310]
     920: 3d94c3e0     	str	q0, [sp, #0x5300]
     924: 54000e6a     	b.ge	0xaf0 <bli_sgemm_full_ref+0x6b0>
     928: 140000ca     	b	0xc50 <bli_sgemm_full_ref+0x810>
     92c: f100005f     	cmp	x2, #0x0
     930: 540003cd     	b.le	0x9a8 <bli_sgemm_full_ref+0x568>
     934: f100033f     	cmp	x25, #0x0
     938: a91613e5     	stp	x5, x4, [sp, #0x160]
     93c: a9150fe6     	stp	x6, x3, [sp, #0x150]
     940: a9146bfb     	stp	x27, x26, [sp, #0x140]
     944: f9009ffe     	str	x30, [sp, #0x138]
     948: f9005fe1     	str	x1, [sp, #0xb8]
     94c: 5400062d     	b.le	0xa10 <bli_sgemm_full_ref+0x5d0>
     950: 910c03fa     	add	x26, sp, #0x300
     954: f100333f     	cmp	x25, #0xc
     958: 54000762     	b.hs	0xa44 <bli_sgemm_full_ref+0x604>
     95c: f94053fb     	ldr	x27, [sp, #0xa0]
     960: f9407bfc     	ldr	x28, [sp, #0xf0]
     964: aa1703f4     	mov	x20, x23
     968: aa1a03e0     	mov	x0, x26
     96c: aa1b03e1     	mov	x1, x27
     970: aa1c03e2     	mov	x2, x28
     974: 94000000     	bl	0x974 <bli_sgemm_full_ref+0x534>
     978: f940bfe8     	ldr	x8, [sp, #0x178]
     97c: 2a1f03e1     	mov	w1, wzr
     980: 8b080340     	add	x0, x26, x8
     984: 52800608     	mov	w8, #0x30               // =48
     988: cb1c0102     	sub	x2, x8, x28
     98c: 94000000     	bl	0x98c <bli_sgemm_full_ref+0x54c>
     990: f85d83a8     	ldur	x8, [x29, #-0x28]
     994: f1000694     	subs	x20, x20, #0x1
     998: 9100c35a     	add	x26, x26, #0x30
     99c: 8b08037b     	add	x27, x27, x8
     9a0: 54fffe41     	b.ne	0x968 <bli_sgemm_full_ref+0x528>
     9a4: 14000034     	b	0xa74 <bli_sgemm_full_ref+0x634>
     9a8: 6f00e400     	movi	v0.2d, #0000000000000000
     9ac: 3d951fe0     	str	q0, [sp, #0x5470]
     9b0: 3d951be0     	str	q0, [sp, #0x5460]
     9b4: 3d9517e0     	str	q0, [sp, #0x5450]
     9b8: 3d9513e0     	str	q0, [sp, #0x5440]
     9bc: 3d950fe0     	str	q0, [sp, #0x5430]
     9c0: 3d950be0     	str	q0, [sp, #0x5420]
     9c4: 3d9507e0     	str	q0, [sp, #0x5410]
     9c8: 3d9503e0     	str	q0, [sp, #0x5400]
     9cc: 3d94ffe0     	str	q0, [sp, #0x53f0]
     9d0: 3d94fbe0     	str	q0, [sp, #0x53e0]
     9d4: 3d94f7e0     	str	q0, [sp, #0x53d0]
     9d8: 3d94f3e0     	str	q0, [sp, #0x53c0]
     9dc: 3d94efe0     	str	q0, [sp, #0x53b0]
     9e0: 3d94ebe0     	str	q0, [sp, #0x53a0]
     9e4: 3d94e7e0     	str	q0, [sp, #0x5390]
     9e8: 3d94e3e0     	str	q0, [sp, #0x5380]
     9ec: 3d94dfe0     	str	q0, [sp, #0x5370]
     9f0: 3d94dbe0     	str	q0, [sp, #0x5360]
     9f4: 3d94d7e0     	str	q0, [sp, #0x5350]
     9f8: 3d94d3e0     	str	q0, [sp, #0x5340]
     9fc: 3d94cfe0     	str	q0, [sp, #0x5330]
     a00: 3d94cbe0     	str	q0, [sp, #0x5320]
     a04: 3d94c7e0     	str	q0, [sp, #0x5310]
     a08: 3d94c3e0     	str	q0, [sp, #0x5300]
     a0c: 14000091     	b	0xc50 <bli_sgemm_full_ref+0x810>
     a10: f940bfe9     	ldr	x9, [sp, #0x178]
     a14: 910c03e8     	add	x8, sp, #0x300
     a18: aa1703f4     	mov	x20, x23
     a1c: 8b09011a     	add	x26, x8, x9
     a20: 52800608     	mov	w8, #0x30               // =48
     a24: aa1a03e0     	mov	x0, x26
     a28: 2a1f03e1     	mov	w1, wzr
     a2c: cb1c0102     	sub	x2, x8, x28
     a30: 94000000     	bl	0xa30 <bli_sgemm_full_ref+0x5f0>
     a34: f1000694     	subs	x20, x20, #0x1
     a38: 9100c35a     	add	x26, x26, #0x30
     a3c: 54ffff21     	b.ne	0xa20 <bli_sgemm_full_ref+0x5e0>
     a40: 1400000d     	b	0xa74 <bli_sgemm_full_ref+0x634>
     a44: f94053fb     	ldr	x27, [sp, #0xa0]
     a48: f9407bfc     	ldr	x28, [sp, #0xf0]
     a4c: aa1703f4     	mov	x20, x23
     a50: aa1a03e0     	mov	x0, x26
     a54: aa1b03e1     	mov	x1, x27
     a58: aa1c03e2     	mov	x2, x28
     a5c: 94000000     	bl	0xa5c <bli_sgemm_full_ref+0x61c>
     a60: f85d83a8     	ldur	x8, [x29, #-0x28]
     a64: f1000694     	subs	x20, x20, #0x1
     a68: 9100c35a     	add	x26, x26, #0x30
     a6c: 8b08037b     	add	x27, x27, x8
     a70: 54ffff01     	b.ne	0xa50 <bli_sgemm_full_ref+0x610>
     a74: 6f00e400     	movi	v0.2d, #0000000000000000
     a78: a94f83e2     	ldp	x2, x0, [sp, #0xf8]
     a7c: a95613e5     	ldp	x5, x4, [sp, #0x160]
     a80: f9409ffe     	ldr	x30, [sp, #0x138]
     a84: a9550fe6     	ldp	x6, x3, [sp, #0x150]
     a88: f9405fe1     	ldr	x1, [sp, #0xb8]
     a8c: a9546bfb     	ldp	x27, x26, [sp, #0x140]
     a90: 3d951fe0     	str	q0, [sp, #0x5470]
     a94: 3d951be0     	str	q0, [sp, #0x5460]
     a98: 3d9517e0     	str	q0, [sp, #0x5450]
     a9c: 3d9513e0     	str	q0, [sp, #0x5440]
     aa0: 3d950fe0     	str	q0, [sp, #0x5430]
     aa4: 3d950be0     	str	q0, [sp, #0x5420]
     aa8: 3d9507e0     	str	q0, [sp, #0x5410]
     aac: 3d9503e0     	str	q0, [sp, #0x5400]
     ab0: 3d94ffe0     	str	q0, [sp, #0x53f0]
     ab4: 3d94fbe0     	str	q0, [sp, #0x53e0]
     ab8: 3d94f7e0     	str	q0, [sp, #0x53d0]
     abc: 3d94f3e0     	str	q0, [sp, #0x53c0]
     ac0: 3d94efe0     	str	q0, [sp, #0x53b0]
     ac4: 3d94ebe0     	str	q0, [sp, #0x53a0]
     ac8: 3d94e7e0     	str	q0, [sp, #0x5390]
     acc: 3d94e3e0     	str	q0, [sp, #0x5380]
     ad0: 3d94dfe0     	str	q0, [sp, #0x5370]
     ad4: 3d94dbe0     	str	q0, [sp, #0x5360]
     ad8: 3d94d7e0     	str	q0, [sp, #0x5350]
     adc: 3d94d3e0     	str	q0, [sp, #0x5340]
     ae0: 3d94cfe0     	str	q0, [sp, #0x5330]
     ae4: 3d94cbe0     	str	q0, [sp, #0x5320]
     ae8: 3d94c7e0     	str	q0, [sp, #0x5310]
     aec: 3d94c3e0     	str	q0, [sp, #0x5300]
     af0: 3dd4c3fe     	ldr	q30, [sp, #0x5300]
     af4: 3dd4c7fd     	ldr	q29, [sp, #0x5310]
     af8: 910c03e8     	add	x8, sp, #0x300
     afc: 3dd4cbfc     	ldr	q28, [sp, #0x5320]
     b00: 3dd4cffb     	ldr	q27, [sp, #0x5330]
     b04: aa1703e9     	mov	x9, x23
     b08: 3dd4d3fa     	ldr	q26, [sp, #0x5340]
     b0c: 3dd4d7f9     	ldr	q25, [sp, #0x5350]
     b10: 3dd4dbf8     	ldr	q24, [sp, #0x5360]
     b14: 3dd4dff7     	ldr	q23, [sp, #0x5370]
     b18: 3dd4e3f6     	ldr	q22, [sp, #0x5380]
     b1c: 3dd4e7f5     	ldr	q21, [sp, #0x5390]
     b20: 3dd4ebf4     	ldr	q20, [sp, #0x53a0]
     b24: 3dd4eff3     	ldr	q19, [sp, #0x53b0]
     b28: 3dd4f3f2     	ldr	q18, [sp, #0x53c0]
     b2c: 3dd4f7f1     	ldr	q17, [sp, #0x53d0]
     b30: 3dd4fbf0     	ldr	q16, [sp, #0x53e0]
     b34: 3dd4ffe7     	ldr	q7, [sp, #0x53f0]
     b38: 3dd503e6     	ldr	q6, [sp, #0x5400]
     b3c: 3dd507e5     	ldr	q5, [sp, #0x5410]
     b40: 3dd50be4     	ldr	q4, [sp, #0x5420]
     b44: 3dd50fe3     	ldr	q3, [sp, #0x5430]
     b48: 3dd513e2     	ldr	q2, [sp, #0x5440]
     b4c: 3dd517e1     	ldr	q1, [sp, #0x5450]
     b50: 3dd51be0     	ldr	q0, [sp, #0x5460]
     b54: 3dd51fff     	ldr	q31, [sp, #0x5470]
     b58: f94077ea     	ldr	x10, [sp, #0xe8]
     b5c: ad7fa149     	ldp	q9, q8, [x10, #-0x10]
     b60: aa0803eb     	mov	x11, x8
     b64: 4ddfc96a     	ld1r	{ v10.4s }, [x11], #4
     b68: bd40016b     	ldr	s11, [x11]
     b6c: f1000529     	subs	x9, x9, #0x1
     b70: 9100814a     	add	x10, x10, #0x20
     b74: 4f8b113c     	fmla	v28.4s, v9.4s, v11.s[0]
     b78: 4f8b111b     	fmla	v27.4s, v8.4s, v11.s[0]
     b7c: 2d412d0c     	ldp	s12, s11, [x8, #0x8]
     b80: 4e29cd5e     	fmla	v30.4s, v10.4s, v9.4s
     b84: 4e28cd5d     	fmla	v29.4s, v10.4s, v8.4s
     b88: 4f8b1138     	fmla	v24.4s, v9.4s, v11.s[0]
     b8c: 4f8b1117     	fmla	v23.4s, v8.4s, v11.s[0]
     b90: 2d422d0a     	ldp	s10, s11, [x8, #0x10]
     b94: 4f8c113a     	fmla	v26.4s, v9.4s, v12.s[0]
     b98: 4f8c1119     	fmla	v25.4s, v8.4s, v12.s[0]
     b9c: 4f8a1136     	fmla	v22.4s, v9.4s, v10.s[0]
     ba0: 4f8a1115     	fmla	v21.4s, v8.4s, v10.s[0]
     ba4: 4f8b1134     	fmla	v20.4s, v9.4s, v11.s[0]
     ba8: 4f8b1113     	fmla	v19.4s, v8.4s, v11.s[0]
     bac: 2d432d0a     	ldp	s10, s11, [x8, #0x18]
     bb0: 4f8a1132     	fmla	v18.4s, v9.4s, v10.s[0]
     bb4: 4f8a1111     	fmla	v17.4s, v8.4s, v10.s[0]
     bb8: 4f8b1130     	fmla	v16.4s, v9.4s, v11.s[0]
     bbc: 4f8b1107     	fmla	v7.4s, v8.4s, v11.s[0]
     bc0: 2d442d0a     	ldp	s10, s11, [x8, #0x20]
     bc4: 4f8a1126     	fmla	v6.4s, v9.4s, v10.s[0]
     bc8: 4f8a1105     	fmla	v5.4s, v8.4s, v10.s[0]
     bcc: 4f8b1124     	fmla	v4.4s, v9.4s, v11.s[0]
     bd0: 4f8b1103     	fmla	v3.4s, v8.4s, v11.s[0]
     bd4: 2d452d0a     	ldp	s10, s11, [x8, #0x28]
     bd8: 9100c108     	add	x8, x8, #0x30
     bdc: 4f8a1122     	fmla	v2.4s, v9.4s, v10.s[0]
     be0: 4f8a1101     	fmla	v1.4s, v8.4s, v10.s[0]
     be4: 4f8b1120     	fmla	v0.4s, v9.4s, v11.s[0]
     be8: 4f8b111f     	fmla	v31.4s, v8.4s, v11.s[0]
     bec: 54fffb81     	b.ne	0xb5c <bli_sgemm_full_ref+0x71c>
     bf0: 3d94c3fe     	str	q30, [sp, #0x5300]
     bf4: 3d94c7fd     	str	q29, [sp, #0x5310]
     bf8: 3d94cbfc     	str	q28, [sp, #0x5320]
     bfc: 3d94cffb     	str	q27, [sp, #0x5330]
     c00: 3d94d3fa     	str	q26, [sp, #0x5340]
     c04: 3d94d7f9     	str	q25, [sp, #0x5350]
     c08: 3d94dbf8     	str	q24, [sp, #0x5360]
     c0c: 3d94dff7     	str	q23, [sp, #0x5370]
     c10: 3d94e3f6     	str	q22, [sp, #0x5380]
     c14: 3d94e7f5     	str	q21, [sp, #0x5390]
     c18: 3d94ebf4     	str	q20, [sp, #0x53a0]
     c1c: 3d94eff3     	str	q19, [sp, #0x53b0]
     c20: 3d94f3f2     	str	q18, [sp, #0x53c0]
     c24: 3d94f7f1     	str	q17, [sp, #0x53d0]
     c28: 3d94fbf0     	str	q16, [sp, #0x53e0]
     c2c: 3d94ffe7     	str	q7, [sp, #0x53f0]
     c30: 3d9503e6     	str	q6, [sp, #0x5400]
     c34: 3d9507e5     	str	q5, [sp, #0x5410]
     c38: 3d950be4     	str	q4, [sp, #0x5420]
     c3c: 3d950fe3     	str	q3, [sp, #0x5430]
     c40: 3d9513e2     	str	q2, [sp, #0x5440]
     c44: 3d9517e1     	str	q1, [sp, #0x5450]
     c48: 3d951be0     	str	q0, [sp, #0x5460]
     c4c: 3d951fff     	str	q31, [sp, #0x5470]
     c50: 3dd4c3e0     	ldr	q0, [sp, #0x5300]
     c54: 3dc04be7     	ldr	q7, [sp, #0x120]
     c58: f100073f     	cmp	x25, #0x1
     c5c: 3dd4c7e1     	ldr	q1, [sp, #0x5310]
     c60: 3dd4cbe2     	ldr	q2, [sp, #0x5320]
     c64: 3dd4cfe3     	ldr	q3, [sp, #0x5330]
     c68: 4f879000     	fmul	v0.4s, v0.4s, v7.s[0]
     c6c: 3dd4d3e4     	ldr	q4, [sp, #0x5340]
     c70: 3dd4d7e5     	ldr	q5, [sp, #0x5350]
     c74: 4f879021     	fmul	v1.4s, v1.4s, v7.s[0]
     c78: 4f879042     	fmul	v2.4s, v2.4s, v7.s[0]
     c7c: 4f879063     	fmul	v3.4s, v3.4s, v7.s[0]
     c80: 4f879084     	fmul	v4.4s, v4.4s, v7.s[0]
     c84: 3dd4dfe6     	ldr	q6, [sp, #0x5370]
     c88: 4f8790a5     	fmul	v5.4s, v5.4s, v7.s[0]
     c8c: 3d94c3e0     	str	q0, [sp, #0x5300]
     c90: 3dd4dbe0     	ldr	q0, [sp, #0x5360]
     c94: 3d94c7e1     	str	q1, [sp, #0x5310]
     c98: 3dd4e3e1     	ldr	q1, [sp, #0x5380]
     c9c: 4f879000     	fmul	v0.4s, v0.4s, v7.s[0]
     ca0: 3d94cbe2     	str	q2, [sp, #0x5320]
     ca4: 4f8790c2     	fmul	v2.4s, v6.4s, v7.s[0]
     ca8: 3d94cfe3     	str	q3, [sp, #0x5330]
     cac: 3dd4e7e3     	ldr	q3, [sp, #0x5390]
     cb0: 4f879021     	fmul	v1.4s, v1.4s, v7.s[0]
     cb4: 3dd4ebe6     	ldr	q6, [sp, #0x53a0]
     cb8: 3d94d3e4     	str	q4, [sp, #0x5340]
     cbc: 3dd4efe4     	ldr	q4, [sp, #0x53b0]
     cc0: 3d94d7e5     	str	q5, [sp, #0x5350]
     cc4: 4f879063     	fmul	v3.4s, v3.4s, v7.s[0]
     cc8: 4f8790c5     	fmul	v5.4s, v6.4s, v7.s[0]
     ccc: 3dd4f3e6     	ldr	q6, [sp, #0x53c0]
     cd0: 3d94dbe0     	str	q0, [sp, #0x5360]
     cd4: 3d94dfe2     	str	q2, [sp, #0x5370]
     cd8: 4f879080     	fmul	v0.4s, v4.4s, v7.s[0]
     cdc: 3dd4f7e2     	ldr	q2, [sp, #0x53d0]
     ce0: 4f8790c4     	fmul	v4.4s, v6.4s, v7.s[0]
     ce4: 3dd4fbe6     	ldr	q6, [sp, #0x53e0]
     ce8: 3d94e3e1     	str	q1, [sp, #0x5380]
     cec: 4f879041     	fmul	v1.4s, v2.4s, v7.s[0]
     cf0: 3dd4ffe2     	ldr	q2, [sp, #0x53f0]
     cf4: 3d94e7e3     	str	q3, [sp, #0x5390]
     cf8: 4f8790c3     	fmul	v3.4s, v6.4s, v7.s[0]
     cfc: 3dd503e6     	ldr	q6, [sp, #0x5400]
     d00: 3d94ebe5     	str	q5, [sp, #0x53a0]
     d04: 3d94efe0     	str	q0, [sp, #0x53b0]
     d08: 4f879040     	fmul	v0.4s, v2.4s, v7.s[0]
     d0c: 3dd507e2     	ldr	q2, [sp, #0x5410]
     d10: 4f8790c5     	fmul	v5.4s, v6.4s, v7.s[0]
     d14: 3dd50be6     	ldr	q6, [sp, #0x5420]
     d18: 3d94f3e4     	str	q4, [sp, #0x53c0]
     d1c: 3d94f7e1     	str	q1, [sp, #0x53d0]
     d20: 4f879041     	fmul	v1.4s, v2.4s, v7.s[0]
     d24: 3dd50fe2     	ldr	q2, [sp, #0x5430]
     d28: 4f8790c4     	fmul	v4.4s, v6.4s, v7.s[0]
     d2c: 3dd513e6     	ldr	q6, [sp, #0x5440]
     d30: 3d94fbe3     	str	q3, [sp, #0x53e0]
     d34: 3d94ffe0     	str	q0, [sp, #0x53f0]
     d38: 4f879040     	fmul	v0.4s, v2.4s, v7.s[0]
     d3c: 3dd517e2     	ldr	q2, [sp, #0x5450]
     d40: 4f8790c3     	fmul	v3.4s, v6.4s, v7.s[0]
     d44: 3dd51be6     	ldr	q6, [sp, #0x5460]
     d48: 3d9503e5     	str	q5, [sp, #0x5400]
     d4c: 3d9507e1     	str	q1, [sp, #0x5410]
     d50: 4f879041     	fmul	v1.4s, v2.4s, v7.s[0]
     d54: 3dd51fe2     	ldr	q2, [sp, #0x5470]
     d58: 4f8790c5     	fmul	v5.4s, v6.4s, v7.s[0]
     d5c: 3d950be4     	str	q4, [sp, #0x5420]
     d60: 3d950fe0     	str	q0, [sp, #0x5430]
     d64: 4f879040     	fmul	v0.4s, v2.4s, v7.s[0]
     d68: 3d9513e3     	str	q3, [sp, #0x5440]
     d6c: 3d9517e1     	str	q1, [sp, #0x5450]
     d70: 3d951be5     	str	q5, [sp, #0x5460]
     d74: 3d951fe0     	str	q0, [sp, #0x5470]
     d78: 54ffce2b     	b.lt	0x73c <bli_sgemm_full_ref+0x2fc>
     d7c: b4ffce16     	cbz	x22, 0x73c <bli_sgemm_full_ref+0x2fc>
     d80: a913effe     	stp	x30, x27, [sp, #0x138]
     d84: 914017fb     	add	x27, sp, #0x5, lsl #12  // =0x5000
     d88: f94073f4     	ldr	x20, [sp, #0xe0]
     d8c: a9149bfa     	stp	x26, x6, [sp, #0x148]
     d90: d37ef43a     	lsl	x26, x1, #2
     d94: 910c037b     	add	x27, x27, #0x300
     d98: 910603fc     	add	x28, sp, #0x180
     d9c: a91597e3     	stp	x3, x5, [sp, #0x158]
     da0: f900b7e4     	str	x4, [sp, #0x168]
     da4: aa1c03e0     	mov	x0, x28
     da8: aa1b03e1     	mov	x1, x27
     dac: aa1a03e2     	mov	x2, x26
     db0: 94000000     	bl	0xdb0 <bli_sgemm_full_ref+0x970>
     db4: f1000694     	subs	x20, x20, #0x1
     db8: 9100837b     	add	x27, x27, #0x20
     dbc: 9100839c     	add	x28, x28, #0x20
     dc0: 54ffff21     	b.ne	0xda4 <bli_sgemm_full_ref+0x964>
     dc4: a94c53f2     	ldp	x18, x20, [sp, #0xc0]
     dc8: f10006df     	cmp	x22, #0x1
     dcc: a94f83e2     	ldp	x2, x0, [sp, #0xf8]
     dd0: f9407bfc     	ldr	x28, [sp, #0xf0]
     dd4: a95613e5     	ldp	x5, x4, [sp, #0x160]
     dd8: f9409ffe     	ldr	x30, [sp, #0x138]
     ddc: a94d07e7     	ldp	x7, x1, [sp, #0xd0]
     de0: a9550fe6     	ldp	x6, x3, [sp, #0x150]
     de4: a9546bfb     	ldp	x27, x26, [sp, #0x140]
     de8: 54ffcaab     	b.lt	0x73c <bli_sgemm_full_ref+0x2fc>
     dec: f100073f     	cmp	x25, #0x1
     df0: 54ffca6b     	b.lt	0x73c <bli_sgemm_full_ref+0x2fc>
     df4: f94057ec     	ldr	x12, [sp, #0xa8]
     df8: aa1f03e8     	mov	x8, xzr
     dfc: 910603e9     	add	x9, sp, #0x180
     e00: aa0503ea     	mov	x10, x5
     e04: aa0303eb     	mov	x11, x3
     e08: f100243f     	cmp	x1, #0x9
     e0c: 54000062     	b.hs	0xe18 <bli_sgemm_full_ref+0x9d8>
     e10: aa1f03ed     	mov	x13, xzr
     e14: 1400001b     	b	0xe80 <bli_sgemm_full_ref+0xa40>
     e18: aa0b03ed     	mov	x13, x11
     e1c: aa1403ee     	mov	x14, x20
     e20: aa0c03ef     	mov	x15, x12
     e24: 3cd801e0     	ldur	q0, [x15, #-0x80]
     e28: 3dc001e1     	ldr	q1, [x15]
     e2c: d10181f0     	sub	x16, x15, #0x60
     e30: 910081f1     	add	x17, x15, #0x20
     e34: ad7f8da2     	ldp	q2, q3, [x13, #-0x10]
     e38: 0d409200     	ld1	{ v0.s }[1], [x16]
     e3c: 0d409221     	ld1	{ v1.s }[1], [x17]
     e40: d10101f0     	sub	x16, x15, #0x40
     e44: 910101f1     	add	x17, x15, #0x40
     e48: f10021ce     	subs	x14, x14, #0x8
     e4c: 4d408200     	ld1	{ v0.s }[2], [x16]
     e50: 4d408221     	ld1	{ v1.s }[2], [x17]
     e54: d10081f0     	sub	x16, x15, #0x20
     e58: 910181f1     	add	x17, x15, #0x60
     e5c: 910401ef     	add	x15, x15, #0x100
     e60: 4d409200     	ld1	{ v0.s }[3], [x16]
     e64: 4d409221     	ld1	{ v1.s }[3], [x17]
     e68: 4e22d400     	fadd	v0.4s, v0.4s, v2.4s
     e6c: 4e23d421     	fadd	v1.4s, v1.4s, v3.4s
     e70: ad3f85a0     	stp	q0, q1, [x13, #-0x10]
     e74: 910081ad     	add	x13, x13, #0x20
     e78: 54fffd61     	b.ne	0xe24 <bli_sgemm_full_ref+0x9e4>
     e7c: aa0703ed     	mov	x13, x7
     e80: 8b0d152e     	add	x14, x9, x13, lsl #5
     e84: bc4205c0     	ldr	s0, [x14], #0x20
     e88: bc6d7941     	ldr	s1, [x10, x13, lsl #2]
     e8c: 1e212800     	fadd	s0, s0, s1
     e90: bc2d7940     	str	s0, [x10, x13, lsl #2]
     e94: 910005ad     	add	x13, x13, #0x1
     e98: eb1901bf     	cmp	x13, x25
     e9c: 54ffff4b     	b.lt	0xe84 <bli_sgemm_full_ref+0xa44>
     ea0: 91000508     	add	x8, x8, #0x1
     ea4: 9100118c     	add	x12, x12, #0x4
     ea8: 8b12016b     	add	x11, x11, x18
     eac: eb16011f     	cmp	x8, x22
     eb0: 8b12014a     	add	x10, x10, x18
     eb4: 91001129     	add	x9, x9, #0x4
     eb8: 54fffa8b     	b.lt	0xe08 <bli_sgemm_full_ref+0x9c8>
     ebc: 17fffe20     	b	0x73c <bli_sgemm_full_ref+0x2fc>
     ec0: 914017ff     	add	sp, sp, #0x5, lsl #12   // =0x5000
     ec4: 911243ff     	add	sp, sp, #0x490
     ec8: a9484ff4     	ldp	x20, x19, [sp, #0x80]
     ecc: a94757f6     	ldp	x22, x21, [sp, #0x70]
     ed0: a9465ff8     	ldp	x24, x23, [sp, #0x60]
     ed4: a94567fa     	ldp	x26, x25, [sp, #0x50]
     ed8: a9446ffc     	ldp	x28, x27, [sp, #0x40]
     edc: a9437bfd     	ldp	x29, x30, [sp, #0x30]
     ee0: 6d4223e9     	ldp	d9, d8, [sp, #0x20]
     ee4: 6d412beb     	ldp	d11, d10, [sp, #0x10]
     ee8: fc4907ec     	ldr	d12, [sp], #0x90
     eec: d65f03c0     	ret
