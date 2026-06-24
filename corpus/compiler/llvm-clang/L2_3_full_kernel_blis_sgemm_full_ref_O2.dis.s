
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

0000000000000448 <bli_sgemm_full_ref>:
     448: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
     44c: a9016ffc     	stp	x28, x27, [sp, #0x10]
     450: a90267fa     	stp	x26, x25, [sp, #0x20]
     454: a9035ff8     	stp	x24, x23, [sp, #0x30]
     458: a90457f6     	stp	x22, x21, [sp, #0x40]
     45c: a9054ff4     	stp	x20, x19, [sp, #0x50]
     460: 910003fd     	mov	x29, sp
     464: d14017ff     	sub	sp, sp, #0x5, lsl #12   // =0x5000
     468: d10bc3ff     	sub	sp, sp, #0x2f0
     46c: d37ef497     	lsl	x23, x4, #2
     470: f100041f     	cmp	x0, #0x1
     474: f9002fe7     	str	x7, [sp, #0x58]
     478: f9003fe5     	str	x5, [sp, #0x78]
     47c: f90013e3     	str	x3, [sp, #0x20]
     480: bc1f43a0     	stur	s0, [x29, #-0xc]
     484: 540004ab     	b.lt	0x518 <bli_sgemm_full_ref+0xd0>
     488: f94013eb     	ldr	x11, [sp, #0x20]
     48c: aa1f03e8     	mov	x8, xzr
     490: 927dec29     	and	x9, x1, #0x7ffffffffffffff8
     494: 9100416a     	add	x10, x11, #0x10
     498: 14000006     	b	0x4b0 <bli_sgemm_full_ref+0x68>
     49c: 91000508     	add	x8, x8, #0x1
     4a0: 8b17014a     	add	x10, x10, x23
     4a4: 8b17016b     	add	x11, x11, x23
     4a8: eb00011f     	cmp	x8, x0
     4ac: 54000360     	b.eq	0x518 <bli_sgemm_full_ref+0xd0>
     4b0: f100043f     	cmp	x1, #0x1
     4b4: 54ffff4b     	b.lt	0x49c <bli_sgemm_full_ref+0x54>
     4b8: f100203f     	cmp	x1, #0x8
     4bc: 54000062     	b.hs	0x4c8 <bli_sgemm_full_ref+0x80>
     4c0: aa1f03ed     	mov	x13, xzr
     4c4: 1400000d     	b	0x4f8 <bli_sgemm_full_ref+0xb0>
     4c8: aa0a03ec     	mov	x12, x10
     4cc: 927dec2d     	and	x13, x1, #0x7ffffffffffffff8
     4d0: ad7f8980     	ldp	q0, q2, [x12, #-0x10]
     4d4: f10021ad     	subs	x13, x13, #0x8
     4d8: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     4dc: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     4e0: ad3f8980     	stp	q0, q2, [x12, #-0x10]
     4e4: 9100818c     	add	x12, x12, #0x20
     4e8: 54ffff41     	b.ne	0x4d0 <bli_sgemm_full_ref+0x88>
     4ec: eb09003f     	cmp	x1, x9
     4f0: 927dec2d     	and	x13, x1, #0x7ffffffffffffff8
     4f4: 54fffd40     	b.eq	0x49c <bli_sgemm_full_ref+0x54>
     4f8: 8b0d096c     	add	x12, x11, x13, lsl #2
     4fc: cb0d002d     	sub	x13, x1, x13
     500: bd400180     	ldr	s0, [x12]
     504: f10005ad     	subs	x13, x13, #0x1
     508: 1e200820     	fmul	s0, s1, s0
     50c: bc004580     	str	s0, [x12], #0x4
     510: 54ffff81     	b.ne	0x500 <bli_sgemm_full_ref+0xb8>
     514: 17ffffe2     	b	0x49c <bli_sgemm_full_ref+0x54>
     518: f100045f     	cmp	x2, #0x1
     51c: b90163ff     	str	wzr, [sp, #0x160]
     520: 5400290b     	b.lt	0xa40 <bli_sgemm_full_ref+0x5f8>
     524: f9403feb     	ldr	x11, [sp, #0x78]
     528: f94033a8     	ldr	x8, [x29, #0x60]
     52c: 91400fe9     	add	x9, sp, #0x3, lsl #12   // =0x3000
     530: 910b9129     	add	x9, x9, #0x2e4
     534: d37ef40a     	lsl	x10, x0, #2
     538: a904ffff     	stp	xzr, xzr, [sp, #0x48]
     53c: 9100116b     	add	x11, x11, #0x4
     540: 9100812d     	add	x13, x9, #0x20
     544: aa1f03ec     	mov	x12, xzr
     548: f9003beb     	str	x11, [sp, #0x70]
     54c: d37ef50b     	lsl	x11, x8, #2
     550: d376d508     	lsl	x8, x8, #10
     554: d37ef4d4     	lsl	x20, x6, #2
     558: 52800113     	mov	w19, #0x8               // =8
     55c: f90043e1     	str	x1, [sp, #0x80]
     560: f900abeb     	str	x11, [sp, #0x150]
     564: d37be8cb     	lsl	x11, x6, #5
     568: a9028be8     	stp	x8, x2, [sp, #0x28]
     56c: 910593e8     	add	x8, sp, #0x164
     570: 91020108     	add	x8, x8, #0x80
     574: a90d83eb     	stp	x11, x0, [sp, #0xd8]
     578: 9100812b     	add	x11, x9, #0x20
     57c: f90063e8     	str	x8, [sp, #0xc0]
     580: d37be888     	lsl	x8, x4, #5
     584: 8b0a0129     	add	x9, x9, x10
     588: f90067eb     	str	x11, [sp, #0xc8]
     58c: 8b0a01ab     	add	x11, x13, x10
     590: 5280200a     	mov	w10, #0x100             // =256
     594: a9062fe9     	stp	x9, x11, [sp, #0x60]
     598: f9006be8     	str	x8, [sp, #0xd0]
     59c: 14000013     	b	0x5e8 <bli_sgemm_full_ref+0x1a0>
     5a0: a94423ec     	ldp	x12, x8, [sp, #0x40]
     5a4: a9432be2     	ldp	x2, x10, [sp, #0x30]
     5a8: 91000509     	add	x9, x8, #0x1
     5ac: f9403be8     	ldr	x8, [sp, #0x70]
     5b0: 9104014a     	add	x10, x10, #0x100
     5b4: eb02019f     	cmp	x12, x2
     5b8: 9110010b     	add	x11, x8, #0x400
     5bc: f9402be8     	ldr	x8, [sp, #0x50]
     5c0: d1040108     	sub	x8, x8, #0x100
     5c4: a904a3e9     	stp	x9, x8, [sp, #0x48]
     5c8: f9403fe8     	ldr	x8, [sp, #0x78]
     5cc: f94017e9     	ldr	x9, [sp, #0x28]
     5d0: 91100108     	add	x8, x8, #0x400
     5d4: a90723eb     	stp	x11, x8, [sp, #0x70]
     5d8: f9402fe8     	ldr	x8, [sp, #0x58]
     5dc: 8b090108     	add	x8, x8, x9
     5e0: f9002fe8     	str	x8, [sp, #0x58]
     5e4: 540022ea     	b.ge	0xa40 <bli_sgemm_full_ref+0x5f8>
     5e8: eb0a005f     	cmp	x2, x10
     5ec: 9104018b     	add	x11, x12, #0x100
     5f0: 9a8ab049     	csel	x9, x2, x10, lt
     5f4: eb0b005f     	cmp	x2, x11
     5f8: a903afea     	stp	x10, x11, [sp, #0x38]
     5fc: cb0c004a     	sub	x10, x2, x12
     600: 9a8bb048     	csel	x8, x2, x11, lt
     604: eb02017f     	cmp	x11, x2
     608: 5280200b     	mov	w11, #0x100             // =256
     60c: 9a8bc159     	csel	x25, x10, x11, gt
     610: f100043f     	cmp	x1, #0x1
     614: 54fffc6b     	b.lt	0x5a0 <bli_sgemm_full_ref+0x158>
     618: f9402bea     	ldr	x10, [sp, #0x50]
     61c: 92400118     	and	x24, x8, #0x1
     620: a90affff     	stp	xzr, xzr, [sp, #0xa8]
     624: aa1f03eb     	mov	x11, xzr
     628: 8b0a0132     	add	x18, x9, x10
     62c: 92400129     	and	x9, x9, #0x1
     630: cb090242     	sub	x2, x18, x9
     634: f94027e9     	ldr	x9, [sp, #0x48]
     638: f90087f2     	str	x18, [sp, #0x108]
     63c: f90077e2     	str	x2, [sp, #0xe8]
     640: cb09211b     	sub	x27, x8, x9, lsl #8
     644: f94013e8     	ldr	x8, [sp, #0x20]
     648: 52800189     	mov	w9, #0xc                // =12
     64c: f90053e8     	str	x8, [sp, #0xa0]
     650: 91004108     	add	x8, x8, #0x10
     654: f9004fe8     	str	x8, [sp, #0x98]
     658: f9402fe8     	ldr	x8, [sp, #0x58]
     65c: f9005fe8     	str	x8, [sp, #0xb8]
     660: 14000013     	b	0x6ac <bli_sgemm_full_ref+0x264>
     664: f94057e8     	ldr	x8, [sp, #0xa8]
     668: a94827e1     	ldp	x1, x9, [sp, #0x80]
     66c: f9404beb     	ldr	x11, [sp, #0x90]
     670: 9100050a     	add	x10, x8, #0x1
     674: f9405fe8     	ldr	x8, [sp, #0xb8]
     678: 91003129     	add	x9, x9, #0xc
     67c: eb01017f     	cmp	x11, x1
     680: 9100c108     	add	x8, x8, #0x30
     684: f9005fe8     	str	x8, [sp, #0xb8]
     688: f9405be8     	ldr	x8, [sp, #0xb0]
     68c: d1003108     	sub	x8, x8, #0xc
     690: a90aa3ea     	stp	x10, x8, [sp, #0xa8]
     694: f9404fe8     	ldr	x8, [sp, #0x98]
     698: 9100c10a     	add	x10, x8, #0x30
     69c: f94053e8     	ldr	x8, [sp, #0xa0]
     6a0: 9100c108     	add	x8, x8, #0x30
     6a4: a909a3ea     	stp	x10, x8, [sp, #0x98]
     6a8: 54fff7ca     	b.ge	0x5a0 <bli_sgemm_full_ref+0x158>
     6ac: aa0b03e8     	mov	x8, x11
     6b0: eb09003f     	cmp	x1, x9
     6b4: 9100316b     	add	x11, x11, #0xc
     6b8: a908afe9     	stp	x9, x11, [sp, #0x88]
     6bc: 9a89b029     	csel	x9, x1, x9, lt
     6c0: eb0b003f     	cmp	x1, x11
     6c4: cb080028     	sub	x8, x1, x8
     6c8: 9a8bb02a     	csel	x10, x1, x11, lt
     6cc: eb01017f     	cmp	x11, x1
     6d0: 5280018b     	mov	w11, #0xc               // =12
     6d4: 9a8bc11a     	csel	x26, x8, x11, gt
     6d8: f100041f     	cmp	x0, #0x1
     6dc: 54fffc4b     	b.lt	0x664 <bli_sgemm_full_ref+0x21c>
     6e0: a94a33e3     	ldp	x3, x12, [sp, #0xa0]
     6e4: 9280016b     	mov	x11, #-0xc              // =-12
     6e8: a94657e5     	ldp	x5, x21, [sp, #0x60]
     6ec: aa1f03e8     	mov	x8, xzr
     6f0: f9404fe4     	ldr	x4, [sp, #0x98]
     6f4: 9b0b2981     	madd	x1, x12, x11, x10
     6f8: f9405bea     	ldr	x10, [sp, #0xb0]
     6fc: a94733f6     	ldp	x22, x12, [sp, #0x70]
     700: 8b0a0129     	add	x9, x9, x10
     704: d37ef74a     	lsl	x10, x26, #2
     708: d37ef52b     	lsl	x11, x9, #2
     70c: f900afea     	str	x10, [sp, #0x158]
     710: f240082a     	ands	x10, x1, #0x7
     714: f900a7eb     	str	x11, [sp, #0x148]
     718: 9a8a026a     	csel	x10, x19, x10, eq
     71c: cb0a0026     	sub	x6, x1, x10
     720: cb0a0127     	sub	x7, x9, x10
     724: a90f87e6     	stp	x6, x1, [sp, #0xf8]
     728: f9007be7     	str	x7, [sp, #0xf0]
     72c: 1400000d     	b	0x760 <bli_sgemm_full_ref+0x318>
     730: a94d2be8     	ldp	x8, x10, [sp, #0xd0]
     734: d10082b5     	sub	x21, x21, #0x20
     738: f94093ec     	ldr	x12, [sp, #0x120]
     73c: f9408be9     	ldr	x9, [sp, #0x110]
     740: d10080a5     	sub	x5, x5, #0x20
     744: 8b0a02d6     	add	x22, x22, x10
     748: 8b0a018c     	add	x12, x12, x10
     74c: eb00013f     	cmp	x9, x0
     750: 8b080084     	add	x4, x4, x8
     754: 8b080063     	add	x3, x3, x8
     758: aa0903e8     	mov	x8, x9
     75c: 54fff84a     	b.ge	0x664 <bli_sgemm_full_ref+0x21c>
     760: 9100210b     	add	x11, x8, #0x8
     764: cb080009     	sub	x9, x0, x8
     768: 9100210a     	add	x10, x8, #0x8
     76c: eb00017f     	cmp	x11, x0
     770: f9008bea     	str	x10, [sp, #0x110]
     774: 9a93c13c     	csel	x28, x9, x19, gt
     778: f90093ec     	str	x12, [sp, #0x120]
     77c: b4000f5c     	cbz	x28, 0x964 <bli_sgemm_full_ref+0x51c>
     780: 91400feb     	add	x11, sp, #0x3, lsl #12  // =0x3000
     784: f94067ed     	ldr	x13, [sp, #0xc8]
     788: aa1f03ea     	mov	x10, xzr
     78c: 910b916b     	add	x11, x11, #0x2e4
     790: aa1603ee     	mov	x14, x22
     794: 14000008     	b	0x7b4 <bli_sgemm_full_ref+0x36c>
     798: 9100054a     	add	x10, x10, #0x1
     79c: 8b1401ce     	add	x14, x14, x20
     7a0: 910011ad     	add	x13, x13, #0x4
     7a4: eb1c015f     	cmp	x10, x28
     7a8: 9100116b     	add	x11, x11, #0x4
     7ac: 8b14018c     	add	x12, x12, x20
     7b0: 54000340     	b.eq	0x818 <bli_sgemm_full_ref+0x3d0>
     7b4: f100073f     	cmp	x25, #0x1
     7b8: 54ffff0b     	b.lt	0x798 <bli_sgemm_full_ref+0x350>
     7bc: f1000b7f     	cmp	x27, #0x2
     7c0: 54000062     	b.hs	0x7cc <bli_sgemm_full_ref+0x384>
     7c4: aa1f03f1     	mov	x17, xzr
     7c8: 1400000c     	b	0x7f8 <bli_sgemm_full_ref+0x3b0>
     7cc: aa0203ef     	mov	x15, x2
     7d0: aa0d03f0     	mov	x16, x13
     7d4: aa0e03f1     	mov	x17, x14
     7d8: 2d7f8620     	ldp	s0, s1, [x17, #-0x4]
     7dc: f10009ef     	subs	x15, x15, #0x2
     7e0: 91002231     	add	x17, x17, #0x8
     7e4: bc1e0200     	stur	s0, [x16, #-0x20]
     7e8: bc040601     	str	s1, [x16], #0x40
     7ec: 54ffff61     	b.ne	0x7d8 <bli_sgemm_full_ref+0x390>
     7f0: cb180371     	sub	x17, x27, x24
     7f4: b4fffd38     	cbz	x24, 0x798 <bli_sgemm_full_ref+0x350>
     7f8: 8b11156f     	add	x15, x11, x17, lsl #5
     7fc: 8b110990     	add	x16, x12, x17, lsl #2
     800: cb110251     	sub	x17, x18, x17
     804: bc404600     	ldr	s0, [x16], #0x4
     808: f1000631     	subs	x17, x17, #0x1
     80c: bc0205e0     	str	s0, [x15], #0x20
     810: 54ffffa1     	b.ne	0x804 <bli_sgemm_full_ref+0x3bc>
     814: 17ffffe1     	b	0x798 <bli_sgemm_full_ref+0x350>
     818: f100239f     	cmp	x28, #0x8
     81c: aa0503ea     	mov	x10, x5
     820: aa1503eb     	mov	x11, x21
     824: 54000b0b     	b.lt	0x984 <bli_sgemm_full_ref+0x53c>
     828: f9008ff6     	str	x22, [sp, #0x118]
     82c: a91297f5     	stp	x21, x5, [sp, #0x128]
     830: a9138fe4     	stp	x4, x3, [sp, #0x138]
     834: b4000d08     	cbz	x8, 0x9d4 <bli_sgemm_full_ref+0x58c>
     838: 91400fe4     	add	x4, sp, #0x3, lsl #12   // =0x3000
     83c: 52800113     	mov	w19, #0x8               // =8
     840: d10033a3     	sub	x3, x29, #0xc
     844: 910b9084     	add	x4, x4, #0x2e4
     848: 910b93e5     	add	x5, sp, #0x2e4
     84c: 910583e6     	add	x6, sp, #0x160
     850: 910593e7     	add	x7, sp, #0x164
     854: aa1c03e0     	mov	x0, x28
     858: aa1a03e1     	mov	x1, x26
     85c: aa1903e2     	mov	x2, x25
     860: 52800028     	mov	w8, #0x1                // =1
     864: a9004fe8     	stp	x8, x19, [sp]
     868: 94000000     	bl	0x868 <bli_sgemm_full_ref+0x420>
     86c: a94e0be0     	ldp	x0, x2, [sp, #0xe0]
     870: f100079f     	cmp	x28, #0x1
     874: a9504be1     	ldp	x1, x18, [sp, #0x100]
     878: f9408ff6     	ldr	x22, [sp, #0x118]
     87c: a9538fe4     	ldp	x4, x3, [sp, #0x138]
     880: a95297f5     	ldp	x21, x5, [sp, #0x128]
     884: a94f1be7     	ldp	x7, x6, [sp, #0xf0]
     888: 54fff54b     	b.lt	0x730 <bli_sgemm_full_ref+0x2e8>
     88c: f94063ec     	ldr	x12, [sp, #0xc0]
     890: aa1f03e8     	mov	x8, xzr
     894: 910593e9     	add	x9, sp, #0x164
     898: aa0303ea     	mov	x10, x3
     89c: aa0403eb     	mov	x11, x4
     8a0: 14000008     	b	0x8c0 <bli_sgemm_full_ref+0x478>
     8a4: 91000508     	add	x8, x8, #0x1
     8a8: 9100118c     	add	x12, x12, #0x4
     8ac: 8b17016b     	add	x11, x11, x23
     8b0: eb1c011f     	cmp	x8, x28
     8b4: 91001129     	add	x9, x9, #0x4
     8b8: 8b17014a     	add	x10, x10, x23
     8bc: 54fff3aa     	b.ge	0x730 <bli_sgemm_full_ref+0x2e8>
     8c0: f100075f     	cmp	x26, #0x1
     8c4: 54ffff0b     	b.lt	0x8a4 <bli_sgemm_full_ref+0x45c>
     8c8: f100243f     	cmp	x1, #0x9
     8cc: aa0b03ed     	mov	x13, x11
     8d0: aa0703ee     	mov	x14, x7
     8d4: aa0c03ef     	mov	x15, x12
     8d8: 54000062     	b.hs	0x8e4 <bli_sgemm_full_ref+0x49c>
     8dc: aa1f03ed     	mov	x13, xzr
     8e0: 14000018     	b	0x940 <bli_sgemm_full_ref+0x4f8>
     8e4: 3cd801e0     	ldur	q0, [x15, #-0x80]
     8e8: 3dc001e1     	ldr	q1, [x15]
     8ec: d10181f0     	sub	x16, x15, #0x60
     8f0: 910081f1     	add	x17, x15, #0x20
     8f4: ad7f8da2     	ldp	q2, q3, [x13, #-0x10]
     8f8: 0d409200     	ld1	{ v0.s }[1], [x16]
     8fc: 0d409221     	ld1	{ v1.s }[1], [x17]
     900: d10101f0     	sub	x16, x15, #0x40
     904: 910101f1     	add	x17, x15, #0x40
     908: f10021ce     	subs	x14, x14, #0x8
     90c: 4d408200     	ld1	{ v0.s }[2], [x16]
     910: 4d408221     	ld1	{ v1.s }[2], [x17]
     914: d10081f0     	sub	x16, x15, #0x20
     918: 910181f1     	add	x17, x15, #0x60
     91c: 910401ef     	add	x15, x15, #0x100
     920: 4d409200     	ld1	{ v0.s }[3], [x16]
     924: 4d409221     	ld1	{ v1.s }[3], [x17]
     928: 4e22d400     	fadd	v0.4s, v0.4s, v2.4s
     92c: 4e23d421     	fadd	v1.4s, v1.4s, v3.4s
     930: ad3f85a0     	stp	q0, q1, [x13, #-0x10]
     934: 910081ad     	add	x13, x13, #0x20
     938: 54fffd61     	b.ne	0x8e4 <bli_sgemm_full_ref+0x49c>
     93c: aa0603ed     	mov	x13, x6
     940: 8b0d152e     	add	x14, x9, x13, lsl #5
     944: bc4205c0     	ldr	s0, [x14], #0x20
     948: bc6d7941     	ldr	s1, [x10, x13, lsl #2]
     94c: 1e212800     	fadd	s0, s0, s1
     950: bc2d7940     	str	s0, [x10, x13, lsl #2]
     954: 910005ad     	add	x13, x13, #0x1
     958: eb1a01bf     	cmp	x13, x26
     95c: 54ffff4b     	b.lt	0x944 <bli_sgemm_full_ref+0x4fc>
     960: 17ffffd1     	b	0x8a4 <bli_sgemm_full_ref+0x45c>
     964: aa0503ea     	mov	x10, x5
     968: aa1503eb     	mov	x11, x21
     96c: 14000006     	b	0x984 <bli_sgemm_full_ref+0x53c>
     970: 91000529     	add	x9, x9, #0x1
     974: 9100116b     	add	x11, x11, #0x4
     978: 9100114a     	add	x10, x10, #0x4
     97c: f100213f     	cmp	x9, #0x8
     980: 54fff540     	b.eq	0x828 <bli_sgemm_full_ref+0x3e0>
     984: f100073f     	cmp	x25, #0x1
     988: 54ffff4b     	b.lt	0x970 <bli_sgemm_full_ref+0x528>
     98c: f1000b7f     	cmp	x27, #0x2
     990: 54000062     	b.hs	0x99c <bli_sgemm_full_ref+0x554>
     994: aa1f03ed     	mov	x13, xzr
     998: 14000009     	b	0x9bc <bli_sgemm_full_ref+0x574>
     99c: aa0203ec     	mov	x12, x2
     9a0: aa0b03ed     	mov	x13, x11
     9a4: f100098c     	subs	x12, x12, #0x2
     9a8: b81e01bf     	stur	wzr, [x13, #-0x20]
     9ac: b80405bf     	str	wzr, [x13], #0x40
     9b0: 54ffffa1     	b.ne	0x9a4 <bli_sgemm_full_ref+0x55c>
     9b4: cb18036d     	sub	x13, x27, x24
     9b8: b4fffdd8     	cbz	x24, 0x970 <bli_sgemm_full_ref+0x528>
     9bc: 8b0d154c     	add	x12, x10, x13, lsl #5
     9c0: cb0d024d     	sub	x13, x18, x13
     9c4: f10005ad     	subs	x13, x13, #0x1
     9c8: b802059f     	str	wzr, [x12], #0x20
     9cc: 54ffffc1     	b.ne	0x9c4 <bli_sgemm_full_ref+0x57c>
     9d0: 17ffffe8     	b	0x970 <bli_sgemm_full_ref+0x528>
     9d4: f100073f     	cmp	x25, #0x1
     9d8: 54fff30b     	b.lt	0x838 <bli_sgemm_full_ref+0x3f0>
     9dc: f94087f5     	ldr	x21, [sp, #0x108]
     9e0: f9405ff3     	ldr	x19, [sp, #0xb8]
     9e4: 910b93f6     	add	x22, sp, #0x2e4
     9e8: 1400000d     	b	0xa1c <bli_sgemm_full_ref+0x5d4>
     9ec: f940a7e8     	ldr	x8, [sp, #0x148]
     9f0: f940afe9     	ldr	x9, [sp, #0x158]
     9f4: 2a1f03e1     	mov	w1, wzr
     9f8: 8b0802c0     	add	x0, x22, x8
     9fc: 52800608     	mov	w8, #0x30               // =48
     a00: cb090102     	sub	x2, x8, x9
     a04: 94000000     	bl	0xa04 <bli_sgemm_full_ref+0x5bc>
     a08: f940abe8     	ldr	x8, [sp, #0x150]
     a0c: f10006b5     	subs	x21, x21, #0x1
     a10: 9100c2d6     	add	x22, x22, #0x30
     a14: 8b080273     	add	x19, x19, x8
     a18: 54fff100     	b.eq	0x838 <bli_sgemm_full_ref+0x3f0>
     a1c: f100075f     	cmp	x26, #0x1
     a20: 54fffe6b     	b.lt	0x9ec <bli_sgemm_full_ref+0x5a4>
     a24: f940afe2     	ldr	x2, [sp, #0x158]
     a28: aa1603e0     	mov	x0, x22
     a2c: aa1303e1     	mov	x1, x19
     a30: 94000000     	bl	0xa30 <bli_sgemm_full_ref+0x5e8>
     a34: f1002f5f     	cmp	x26, #0xb
     a38: 54fffdad     	b.le	0x9ec <bli_sgemm_full_ref+0x5a4>
     a3c: 17fffff3     	b	0xa08 <bli_sgemm_full_ref+0x5c0>
     a40: 914017ff     	add	sp, sp, #0x5, lsl #12   // =0x5000
     a44: 910bc3ff     	add	sp, sp, #0x2f0
     a48: a9454ff4     	ldp	x20, x19, [sp, #0x50]
     a4c: a94457f6     	ldp	x22, x21, [sp, #0x40]
     a50: a9435ff8     	ldp	x24, x23, [sp, #0x30]
     a54: a94267fa     	ldp	x26, x25, [sp, #0x20]
     a58: a9416ffc     	ldp	x28, x27, [sp, #0x10]
     a5c: a8c67bfd     	ldp	x29, x30, [sp], #0x60
     a60: d65f03c0     	ret
