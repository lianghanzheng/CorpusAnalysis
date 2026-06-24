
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
     1ac: 4f8090e6     	fmul	v6.4s, v7.4s, v0.s[0]
     1b0: ad030fe1     	stp	q1, q3, [sp, #0x60]
     1b4: 4f8090a1     	fmul	v1.4s, v5.4s, v0.s[0]
     1b8: ad460fe7     	ldp	q7, q3, [sp, #0xc0]
     1bc: ad0413e2     	stp	q2, q4, [sp, #0x80]
     1c0: 4f8090e5     	fmul	v5.4s, v7.4s, v0.s[0]
     1c4: 4f809062     	fmul	v2.4s, v3.4s, v0.s[0]
     1c8: ad0507e6     	stp	q6, q1, [sp, #0xa0]
     1cc: ad470fe7     	ldp	q7, q3, [sp, #0xe0]
     1d0: 4f8090e4     	fmul	v4.4s, v7.4s, v0.s[0]
     1d4: 4f809061     	fmul	v1.4s, v3.4s, v0.s[0]
     1d8: ad060be5     	stp	q5, q2, [sp, #0xc0]
     1dc: ad480fe7     	ldp	q7, q3, [sp, #0x100]
     1e0: 4f8090e6     	fmul	v6.4s, v7.4s, v0.s[0]
     1e4: 4f809062     	fmul	v2.4s, v3.4s, v0.s[0]
     1e8: ad0707e4     	stp	q4, q1, [sp, #0xe0]
     1ec: ad490fe7     	ldp	q7, q3, [sp, #0x120]
     1f0: 4f809061     	fmul	v1.4s, v3.4s, v0.s[0]
     1f4: ad4a13e3     	ldp	q3, q4, [sp, #0x140]
     1f8: 4f8090e5     	fmul	v5.4s, v7.4s, v0.s[0]
     1fc: ad080be6     	stp	q6, q2, [sp, #0x100]
     200: 4f809062     	fmul	v2.4s, v3.4s, v0.s[0]
     204: ad4b1be3     	ldp	q3, q6, [sp, #0x160]
     208: 4f809084     	fmul	v4.4s, v4.4s, v0.s[0]
     20c: ad0907e5     	stp	q5, q1, [sp, #0x120]
     210: 4f809061     	fmul	v1.4s, v3.4s, v0.s[0]
     214: bd4000c3     	ldr	s3, [x6]
     218: 4f8090c0     	fmul	v0.4s, v6.4s, v0.s[0]
     21c: 1e202068     	fcmp	s3, #0.0
     220: ad0a13e2     	stp	q2, q4, [sp, #0x140]
     224: ad0b03e1     	stp	q1, q0, [sp, #0x160]
     228: 540006a1     	b.ne	0x2fc <bli_sgemm_8x12_simd_ref+0x2fc>
     22c: f100043f     	cmp	x1, #0x1
     230: 5400100b     	b.lt	0x430 <bli_sgemm_8x12_simd_ref+0x430>
     234: d37ef510     	lsl	x16, x8, #2
     238: 8b08050e     	add	x14, x8, x8, lsl #1
     23c: d37be911     	lsl	x17, x8, #5
     240: d37df10a     	lsl	x10, x8, #3
     244: d37ced0b     	lsl	x11, x8, #4
     248: d37ef5ef     	lsl	x15, x15, #2
     24c: 8b08020d     	add	x13, x16, x8
     250: d37ef5cc     	lsl	x12, x14, #2
     254: d37df1ce     	lsl	x14, x14, #3
     258: d37ef5ad     	lsl	x13, x13, #2
     25c: 910003f2     	mov	x18, sp
     260: cb100230     	sub	x16, x17, x16
     264: 91004251     	add	x17, x18, #0x10
     268: 14000005     	b	0x27c <bli_sgemm_8x12_simd_ref+0x27c>
     26c: f1000529     	subs	x9, x9, #0x1
     270: 8b0f00e7     	add	x7, x7, x15
     274: 91008231     	add	x17, x17, #0x20
     278: 54000dc0     	b.eq	0x430 <bli_sgemm_8x12_simd_ref+0x430>
     27c: f100041f     	cmp	x0, #0x1
     280: 54ffff6b     	b.lt	0x26c <bli_sgemm_8x12_simd_ref+0x26c>
     284: bc5f0220     	ldur	s0, [x17, #-0x10]
     288: bd0000e0     	str	s0, [x7]
     28c: 54ffff00     	b.eq	0x26c <bli_sgemm_8x12_simd_ref+0x26c>
     290: bc5f4220     	ldur	s0, [x17, #-0xc]
     294: f100081f     	cmp	x0, #0x2
     298: bc2878e0     	str	s0, [x7, x8, lsl #2]
     29c: 54fffe80     	b.eq	0x26c <bli_sgemm_8x12_simd_ref+0x26c>
     2a0: bc5f8220     	ldur	s0, [x17, #-0x8]
     2a4: f1000c1f     	cmp	x0, #0x3
     2a8: bc2a68e0     	str	s0, [x7, x10]
     2ac: 54fffe00     	b.eq	0x26c <bli_sgemm_8x12_simd_ref+0x26c>
     2b0: bc5fc220     	ldur	s0, [x17, #-0x4]
     2b4: f100101f     	cmp	x0, #0x4
     2b8: bc2c68e0     	str	s0, [x7, x12]
     2bc: 54fffd80     	b.eq	0x26c <bli_sgemm_8x12_simd_ref+0x26c>
     2c0: bd400220     	ldr	s0, [x17]
     2c4: f100141f     	cmp	x0, #0x5
     2c8: bc2b68e0     	str	s0, [x7, x11]
     2cc: 54fffd00     	b.eq	0x26c <bli_sgemm_8x12_simd_ref+0x26c>
     2d0: bd400620     	ldr	s0, [x17, #0x4]
     2d4: f100181f     	cmp	x0, #0x6
     2d8: bc2d68e0     	str	s0, [x7, x13]
     2dc: 54fffc80     	b.eq	0x26c <bli_sgemm_8x12_simd_ref+0x26c>
     2e0: bd400a20     	ldr	s0, [x17, #0x8]
     2e4: f1001c1f     	cmp	x0, #0x7
     2e8: bc2e68e0     	str	s0, [x7, x14]
     2ec: 54fffc00     	b.eq	0x26c <bli_sgemm_8x12_simd_ref+0x26c>
     2f0: bd400e20     	ldr	s0, [x17, #0xc]
     2f4: bc3068e0     	str	s0, [x7, x16]
     2f8: 17ffffdd     	b	0x26c <bli_sgemm_8x12_simd_ref+0x26c>
     2fc: f100043f     	cmp	x1, #0x1
     300: 5400098b     	b.lt	0x430 <bli_sgemm_8x12_simd_ref+0x430>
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
     340: 8b0f00e7     	add	x7, x7, x15
     344: 91008231     	add	x17, x17, #0x20
     348: 54000740     	b.eq	0x430 <bli_sgemm_8x12_simd_ref+0x430>
     34c: f100041f     	cmp	x0, #0x1
     350: 54ffff6b     	b.lt	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     354: bd4000e0     	ldr	s0, [x7]
     358: bd4000c1     	ldr	s1, [x6]
     35c: f100041f     	cmp	x0, #0x1
     360: bc5f0222     	ldur	s2, [x17, #-0x10]
     364: 1f010800     	fmadd	s0, s0, s1, s2
     368: bd0000e0     	str	s0, [x7]
     36c: 54fffe80     	b.eq	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     370: bc6878e0     	ldr	s0, [x7, x8, lsl #2]
     374: bd4000c1     	ldr	s1, [x6]
     378: f100081f     	cmp	x0, #0x2
     37c: bc5f4222     	ldur	s2, [x17, #-0xc]
     380: 1f010800     	fmadd	s0, s0, s1, s2
     384: bc2878e0     	str	s0, [x7, x8, lsl #2]
     388: 54fffda0     	b.eq	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     38c: bc6a68e0     	ldr	s0, [x7, x10]
     390: bd4000c1     	ldr	s1, [x6]
     394: f1000c1f     	cmp	x0, #0x3
     398: bc5f8222     	ldur	s2, [x17, #-0x8]
     39c: 1f010800     	fmadd	s0, s0, s1, s2
     3a0: bc2a68e0     	str	s0, [x7, x10]
     3a4: 54fffcc0     	b.eq	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     3a8: bc6c68e0     	ldr	s0, [x7, x12]
     3ac: bd4000c1     	ldr	s1, [x6]
     3b0: f100101f     	cmp	x0, #0x4
     3b4: bc5fc222     	ldur	s2, [x17, #-0x4]
     3b8: 1f010800     	fmadd	s0, s0, s1, s2
     3bc: bc2c68e0     	str	s0, [x7, x12]
     3c0: 54fffbe0     	b.eq	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     3c4: bc6b68e0     	ldr	s0, [x7, x11]
     3c8: bd4000c1     	ldr	s1, [x6]
     3cc: f100141f     	cmp	x0, #0x5
     3d0: bd400222     	ldr	s2, [x17]
     3d4: 1f010800     	fmadd	s0, s0, s1, s2
     3d8: bc2b68e0     	str	s0, [x7, x11]
     3dc: 54fffb00     	b.eq	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     3e0: bc6d68e0     	ldr	s0, [x7, x13]
     3e4: bd4000c1     	ldr	s1, [x6]
     3e8: f100181f     	cmp	x0, #0x6
     3ec: bd400622     	ldr	s2, [x17, #0x4]
     3f0: 1f010800     	fmadd	s0, s0, s1, s2
     3f4: bc2d68e0     	str	s0, [x7, x13]
     3f8: 54fffa20     	b.eq	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     3fc: bc6e68e0     	ldr	s0, [x7, x14]
     400: bd4000c1     	ldr	s1, [x6]
     404: f1001c1f     	cmp	x0, #0x7
     408: bd400a22     	ldr	s2, [x17, #0x8]
     40c: 1f010800     	fmadd	s0, s0, s1, s2
     410: bc2e68e0     	str	s0, [x7, x14]
     414: 54fff940     	b.eq	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     418: bc7068e0     	ldr	s0, [x7, x16]
     41c: bd4000c1     	ldr	s1, [x6]
     420: bd400e22     	ldr	s2, [x17, #0xc]
     424: 1f010800     	fmadd	s0, s0, s1, s2
     428: bc3068e0     	str	s0, [x7, x16]
     42c: 17ffffc4     	b	0x33c <bli_sgemm_8x12_simd_ref+0x33c>
     430: 6d59a3e9     	ldp	d9, d8, [sp, #0x198]
     434: f940d7fd     	ldr	x29, [sp, #0x1a8]
     438: 6d58abeb     	ldp	d11, d10, [sp, #0x188]
     43c: fd40c3ec     	ldr	d12, [sp, #0x180]
     440: 9106c3ff     	add	sp, sp, #0x1b0
     444: d65f03c0     	ret
