
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <bli_sgemm_8x12_simd_ref>:
       0: d106c3ff     	sub	sp, sp, #0x1b0
       4: fd00c3ec     	str	d12, [sp, #0x180]
       8: 6d18abeb     	stp	d11, d10, [sp, #0x188]
       c: 6d19a3e9     	stp	d9, d8, [sp, #0x198]
      10: f900d7fd     	str	x29, [sp, #0x1a8]
      14: 6f00e405     	movi	v5.2d, #0000000000000000
      18: f940dbe8     	ldr	x8, [sp, #0x1b0]
      1c: f100045f     	cmp	x2, #0x1
      20: ad0017e5     	stp	q5, q5, [sp]
      24: ad0117e5     	stp	q5, q5, [sp, #0x20]
      28: ad0217e5     	stp	q5, q5, [sp, #0x40]
      2c: ad0317e5     	stp	q5, q5, [sp, #0x60]
      30: ad0417e5     	stp	q5, q5, [sp, #0x80]
      34: ad0517e5     	stp	q5, q5, [sp, #0xa0]
      38: ad0617e5     	stp	q5, q5, [sp, #0xc0]
      3c: ad0717e5     	stp	q5, q5, [sp, #0xe0]
      40: ad0817e5     	stp	q5, q5, [sp, #0x100]
      44: ad0917e5     	stp	q5, q5, [sp, #0x120]
      48: ad0a17e5     	stp	q5, q5, [sp, #0x140]
      4c: ad0b17e5     	stp	q5, q5, [sp, #0x160]
      50: 5400084b     	b.lt	0x158 <bli_sgemm_8x12_simd_ref+0x158>
      54: ad401be5     	ldp	q5, q6, [sp]
      58: ad4143e7     	ldp	q7, q16, [sp, #0x20]
      5c: ad4203f1     	ldp	q17, q0, [sp, #0x40]
      60: ad434ff2     	ldp	q18, q19, [sp, #0x60]
      64: ad4457f4     	ldp	q20, q21, [sp, #0x80]
      68: ad455ff6     	ldp	q22, q23, [sp, #0xa0]
      6c: ad4667f8     	ldp	q24, q25, [sp, #0xc0]
      70: ad476ffa     	ldp	q26, q27, [sp, #0xe0]
      74: ad4877fc     	ldp	q28, q29, [sp, #0x100]
      78: ad497ffe     	ldp	q30, q31, [sp, #0x120]
      7c: ad4a13e3     	ldp	q3, q4, [sp, #0x140]
      80: ad4b0be1     	ldp	q1, q2, [sp, #0x160]
      84: aa0503e9     	mov	x9, x5
      88: f1000442     	subs	x2, x2, #0x1
      8c: acc12488     	ldp	q8, q9, [x4], #0x20
      90: 4ddfc92a     	ld1r	{ v10.4s }, [x9], #4
      94: bd40012b     	ldr	s11, [x9]
      98: 4f8b1107     	fmla	v7.4s, v8.4s, v11.s[0]
      9c: 4f8b1130     	fmla	v16.4s, v9.4s, v11.s[0]
      a0: 2d412cac     	ldp	s12, s11, [x5, #0x8]
      a4: 4e28cd45     	fmla	v5.4s, v10.4s, v8.4s
      a8: 4e29cd46     	fmla	v6.4s, v10.4s, v9.4s
      ac: 4f8b1112     	fmla	v18.4s, v8.4s, v11.s[0]
      b0: 4f8b1133     	fmla	v19.4s, v9.4s, v11.s[0]
      b4: 2d422caa     	ldp	s10, s11, [x5, #0x10]
      b8: 4f8c1111     	fmla	v17.4s, v8.4s, v12.s[0]
      bc: 4f8c1120     	fmla	v0.4s, v9.4s, v12.s[0]
      c0: 4f8a1114     	fmla	v20.4s, v8.4s, v10.s[0]
      c4: 4f8a1135     	fmla	v21.4s, v9.4s, v10.s[0]
      c8: 4f8b1116     	fmla	v22.4s, v8.4s, v11.s[0]
      cc: 4f8b1137     	fmla	v23.4s, v9.4s, v11.s[0]
      d0: 2d432caa     	ldp	s10, s11, [x5, #0x18]
      d4: 4f8a1118     	fmla	v24.4s, v8.4s, v10.s[0]
      d8: 4f8a1139     	fmla	v25.4s, v9.4s, v10.s[0]
      dc: 4f8b111a     	fmla	v26.4s, v8.4s, v11.s[0]
      e0: 4f8b113b     	fmla	v27.4s, v9.4s, v11.s[0]
      e4: 2d442caa     	ldp	s10, s11, [x5, #0x20]
      e8: 4f8a111c     	fmla	v28.4s, v8.4s, v10.s[0]
      ec: 4f8a113d     	fmla	v29.4s, v9.4s, v10.s[0]
      f0: 4f8b111e     	fmla	v30.4s, v8.4s, v11.s[0]
      f4: 4f8b113f     	fmla	v31.4s, v9.4s, v11.s[0]
      f8: 2d452caa     	ldp	s10, s11, [x5, #0x28]
      fc: 9100c0a5     	add	x5, x5, #0x30
     100: 4f8a1103     	fmla	v3.4s, v8.4s, v10.s[0]
     104: 4f8a1124     	fmla	v4.4s, v9.4s, v10.s[0]
     108: 4f8b1101     	fmla	v1.4s, v8.4s, v11.s[0]
     10c: 4f8b1122     	fmla	v2.4s, v9.4s, v11.s[0]
     110: 54fffba1     	b.ne	0x84 <bli_sgemm_8x12_simd_ref+0x84>
     114: ad001be5     	stp	q5, q6, [sp]
     118: ad0143e7     	stp	q7, q16, [sp, #0x20]
     11c: ad401be5     	ldp	q5, q6, [sp]
     120: ad0203f1     	stp	q17, q0, [sp, #0x40]
     124: ad411ff0     	ldp	q16, q7, [sp, #0x20]
     128: ad034ff2     	stp	q18, q19, [sp, #0x60]
     12c: ad0457f4     	stp	q20, q21, [sp, #0x80]
     130: ad055ff6     	stp	q22, q23, [sp, #0xa0]
     134: ad0667f8     	stp	q24, q25, [sp, #0xc0]
     138: ad076ffa     	stp	q26, q27, [sp, #0xe0]
     13c: ad0877fc     	stp	q28, q29, [sp, #0x100]
     140: ad097ffe     	stp	q30, q31, [sp, #0x120]
     144: ad0a13e3     	stp	q3, q4, [sp, #0x140]
     148: 3dc013e4     	ldr	q4, [sp, #0x40]
     14c: bd4063e3     	ldr	s3, [sp, #0x60]
     150: ad0b0be1     	stp	q1, q2, [sp, #0x160]
     154: 14000007     	b	0x170 <bli_sgemm_8x12_simd_ref+0x170>
     158: 2f00e403     	movi	d3, #0000000000000000
     15c: 6f00e406     	movi	v6.2d, #0000000000000000
     160: 6f00e410     	movi	v16.2d, #0000000000000000
     164: 6f00e407     	movi	v7.2d, #0000000000000000
     168: 6f00e404     	movi	v4.2d, #0000000000000000
     16c: 6f00e400     	movi	v0.2d, #0000000000000000
     170: bd400061     	ldr	s1, [x3]
     174: 910003e9     	mov	x9, sp
     178: f100303f     	cmp	x1, #0xc
     17c: 91019129     	add	x9, x9, #0x64
     180: f940dfef     	ldr	x15, [sp, #0x1b8]
     184: 4f8190a2     	fmul	v2.4s, v5.4s, v1.s[0]
     188: 4f8190c5     	fmul	v5.4s, v6.4s, v1.s[0]
     18c: 4f819206     	fmul	v6.4s, v16.4s, v1.s[0]
     190: 0d409123     	ld1	{ v3.s }[1], [x9]
     194: 4f8190e7     	fmul	v7.4s, v7.4s, v1.s[0]
     198: fd4037f0     	ldr	d16, [sp, #0x68]
     19c: 4f819084     	fmul	v4.4s, v4.4s, v1.s[0]
     1a0: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     1a4: 52800189     	mov	w9, #0xc                // =12
     1a8: 9a89b029     	csel	x9, x1, x9, lt
     1ac: f100003f     	cmp	x1, #0x0
     1b0: ad0017e2     	stp	q2, q5, [sp]
     1b4: ad4417e2     	ldp	q2, q5, [sp, #0x80]
     1b8: 6e180603     	mov	v3.d[1], v16.d[0]
     1bc: ad011fe6     	stp	q6, q7, [sp, #0x20]
     1c0: 3dc01fe7     	ldr	q7, [sp, #0x70]
     1c4: ad451bf0     	ldp	q16, q6, [sp, #0xa0]
     1c8: ad0203e4     	stp	q4, q0, [sp, #0x40]
     1cc: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     1d0: 4f8190a5     	fmul	v5.4s, v5.4s, v1.s[0]
     1d4: fa40c804     	ccmp	x0, #0x0, #0x4, gt
     1d8: 1a9fd7ea     	cset	w10, gt
     1dc: 4f819210     	fmul	v16.4s, v16.4s, v1.s[0]
     1e0: 4f8190c4     	fmul	v4.4s, v6.4s, v1.s[0]
     1e4: ad0417e2     	stp	q2, q5, [sp, #0x80]
     1e8: 4f819062     	fmul	v2.4s, v3.4s, v1.s[0]
     1ec: 4f8190e3     	fmul	v3.4s, v7.4s, v1.s[0]
     1f0: ad4617e0     	ldp	q0, q5, [sp, #0xc0]
     1f4: ad471fe6     	ldp	q6, q7, [sp, #0xe0]
     1f8: ad0513f0     	stp	q16, q4, [sp, #0xa0]
     1fc: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     200: 4f8190a5     	fmul	v5.4s, v5.4s, v1.s[0]
     204: ad030fe2     	stp	q2, q3, [sp, #0x60]
     208: 4f8190c4     	fmul	v4.4s, v6.4s, v1.s[0]
     20c: ad481be2     	ldp	q2, q6, [sp, #0x100]
     210: 4f8190e3     	fmul	v3.4s, v7.4s, v1.s[0]
     214: ad0617e0     	stp	q0, q5, [sp, #0xc0]
     218: 4f819040     	fmul	v0.4s, v2.4s, v1.s[0]
     21c: 4f8190c5     	fmul	v5.4s, v6.4s, v1.s[0]
     220: 3dc04be2     	ldr	q2, [sp, #0x120]
     224: ad4a9fe6     	ldp	q6, q7, [sp, #0x150]
     228: ad070fe4     	stp	q4, q3, [sp, #0xe0]
     22c: ad4993e3     	ldp	q3, q4, [sp, #0x130]
     230: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     234: ad0817e0     	stp	q0, q5, [sp, #0x100]
     238: 4f8190e5     	fmul	v5.4s, v7.4s, v1.s[0]
     23c: bd4000c7     	ldr	s7, [x6]
     240: 4f819060     	fmul	v0.4s, v3.4s, v1.s[0]
     244: 4f819083     	fmul	v3.4s, v4.4s, v1.s[0]
     248: 4f8190c4     	fmul	v4.4s, v6.4s, v1.s[0]
     24c: 3dc05fe6     	ldr	q6, [sp, #0x170]
     250: 1e2020e8     	fcmp	s7, #0.0
     254: ad0903e2     	stp	q2, q0, [sp, #0x120]
     258: 4f8190c0     	fmul	v0.4s, v6.4s, v1.s[0]
     25c: ad0a13e3     	stp	q3, q4, [sp, #0x140]
     260: ad0b03e5     	stp	q5, q0, [sp, #0x160]
     264: 54000661     	b.ne	0x330 <bli_sgemm_8x12_simd_ref+0x330>
     268: 34000f8a     	cbz	w10, 0x458 <bli_sgemm_8x12_simd_ref+0x458>
     26c: d37ef510     	lsl	x16, x8, #2
     270: 8b08050e     	add	x14, x8, x8, lsl #1
     274: d37be911     	lsl	x17, x8, #5
     278: d37df10a     	lsl	x10, x8, #3
     27c: d37ced0b     	lsl	x11, x8, #4
     280: d37ef5ef     	lsl	x15, x15, #2
     284: 8b08020d     	add	x13, x16, x8
     288: d37ef5cc     	lsl	x12, x14, #2
     28c: d37df1ce     	lsl	x14, x14, #3
     290: d37ef5ad     	lsl	x13, x13, #2
     294: 910003f2     	mov	x18, sp
     298: cb100230     	sub	x16, x17, x16
     29c: 91004251     	add	x17, x18, #0x10
     2a0: 14000005     	b	0x2b4 <bli_sgemm_8x12_simd_ref+0x2b4>
     2a4: f1000529     	subs	x9, x9, #0x1
     2a8: 8b0f00e7     	add	x7, x7, x15
     2ac: 91008231     	add	x17, x17, #0x20
     2b0: 54000d40     	b.eq	0x458 <bli_sgemm_8x12_simd_ref+0x458>
     2b4: bc5f0220     	ldur	s0, [x17, #-0x10]
     2b8: f100041f     	cmp	x0, #0x1
     2bc: bd0000e0     	str	s0, [x7]
     2c0: 54ffff20     	b.eq	0x2a4 <bli_sgemm_8x12_simd_ref+0x2a4>
     2c4: bc5f4220     	ldur	s0, [x17, #-0xc]
     2c8: f100081f     	cmp	x0, #0x2
     2cc: bc2878e0     	str	s0, [x7, x8, lsl #2]
     2d0: 54fffea0     	b.eq	0x2a4 <bli_sgemm_8x12_simd_ref+0x2a4>
     2d4: bc5f8220     	ldur	s0, [x17, #-0x8]
     2d8: f1000c1f     	cmp	x0, #0x3
     2dc: bc2a68e0     	str	s0, [x7, x10]
     2e0: 54fffe20     	b.eq	0x2a4 <bli_sgemm_8x12_simd_ref+0x2a4>
     2e4: bc5fc220     	ldur	s0, [x17, #-0x4]
     2e8: f100101f     	cmp	x0, #0x4
     2ec: bc2c68e0     	str	s0, [x7, x12]
     2f0: 54fffda0     	b.eq	0x2a4 <bli_sgemm_8x12_simd_ref+0x2a4>
     2f4: bd400220     	ldr	s0, [x17]
     2f8: f100141f     	cmp	x0, #0x5
     2fc: bc2b68e0     	str	s0, [x7, x11]
     300: 54fffd20     	b.eq	0x2a4 <bli_sgemm_8x12_simd_ref+0x2a4>
     304: bd400620     	ldr	s0, [x17, #0x4]
     308: f100181f     	cmp	x0, #0x6
     30c: bc2d68e0     	str	s0, [x7, x13]
     310: 54fffca0     	b.eq	0x2a4 <bli_sgemm_8x12_simd_ref+0x2a4>
     314: bd400a20     	ldr	s0, [x17, #0x8]
     318: f1001c1f     	cmp	x0, #0x7
     31c: bc2e68e0     	str	s0, [x7, x14]
     320: 54fffc20     	b.eq	0x2a4 <bli_sgemm_8x12_simd_ref+0x2a4>
     324: bd400e20     	ldr	s0, [x17, #0xc]
     328: bc3068e0     	str	s0, [x7, x16]
     32c: 17ffffde     	b	0x2a4 <bli_sgemm_8x12_simd_ref+0x2a4>
     330: 3400094a     	cbz	w10, 0x458 <bli_sgemm_8x12_simd_ref+0x458>
     334: d37ef510     	lsl	x16, x8, #2
     338: 8b08050e     	add	x14, x8, x8, lsl #1
     33c: d37be911     	lsl	x17, x8, #5
     340: d37df10a     	lsl	x10, x8, #3
     344: d37ced0b     	lsl	x11, x8, #4
     348: d37ef5ef     	lsl	x15, x15, #2
     34c: 8b08020d     	add	x13, x16, x8
     350: d37ef5cc     	lsl	x12, x14, #2
     354: d37df1ce     	lsl	x14, x14, #3
     358: d37ef5ad     	lsl	x13, x13, #2
     35c: 910003f2     	mov	x18, sp
     360: cb100230     	sub	x16, x17, x16
     364: 91004251     	add	x17, x18, #0x10
     368: 14000005     	b	0x37c <bli_sgemm_8x12_simd_ref+0x37c>
     36c: f1000529     	subs	x9, x9, #0x1
     370: 91008231     	add	x17, x17, #0x20
     374: 8b0f00e7     	add	x7, x7, x15
     378: 54000700     	b.eq	0x458 <bli_sgemm_8x12_simd_ref+0x458>
     37c: bd4000e0     	ldr	s0, [x7]
     380: bd4000c1     	ldr	s1, [x6]
     384: f100041f     	cmp	x0, #0x1
     388: bc5f0222     	ldur	s2, [x17, #-0x10]
     38c: 1f010800     	fmadd	s0, s0, s1, s2
     390: bd0000e0     	str	s0, [x7]
     394: 54fffec0     	b.eq	0x36c <bli_sgemm_8x12_simd_ref+0x36c>
     398: bc6878e0     	ldr	s0, [x7, x8, lsl #2]
     39c: bd4000c1     	ldr	s1, [x6]
     3a0: f100081f     	cmp	x0, #0x2
     3a4: bc5f4222     	ldur	s2, [x17, #-0xc]
     3a8: 1f010800     	fmadd	s0, s0, s1, s2
     3ac: bc2878e0     	str	s0, [x7, x8, lsl #2]
     3b0: 54fffde0     	b.eq	0x36c <bli_sgemm_8x12_simd_ref+0x36c>
     3b4: bc6a68e0     	ldr	s0, [x7, x10]
     3b8: bd4000c1     	ldr	s1, [x6]
     3bc: f1000c1f     	cmp	x0, #0x3
     3c0: bc5f8222     	ldur	s2, [x17, #-0x8]
     3c4: 1f010800     	fmadd	s0, s0, s1, s2
     3c8: bc2a68e0     	str	s0, [x7, x10]
     3cc: 54fffd00     	b.eq	0x36c <bli_sgemm_8x12_simd_ref+0x36c>
     3d0: bc6c68e0     	ldr	s0, [x7, x12]
     3d4: bd4000c1     	ldr	s1, [x6]
     3d8: f100101f     	cmp	x0, #0x4
     3dc: bc5fc222     	ldur	s2, [x17, #-0x4]
     3e0: 1f010800     	fmadd	s0, s0, s1, s2
     3e4: bc2c68e0     	str	s0, [x7, x12]
     3e8: 54fffc20     	b.eq	0x36c <bli_sgemm_8x12_simd_ref+0x36c>
     3ec: bc6b68e0     	ldr	s0, [x7, x11]
     3f0: bd4000c1     	ldr	s1, [x6]
     3f4: f100141f     	cmp	x0, #0x5
     3f8: bd400222     	ldr	s2, [x17]
     3fc: 1f010800     	fmadd	s0, s0, s1, s2
     400: bc2b68e0     	str	s0, [x7, x11]
     404: 54fffb40     	b.eq	0x36c <bli_sgemm_8x12_simd_ref+0x36c>
     408: bc6d68e0     	ldr	s0, [x7, x13]
     40c: bd4000c1     	ldr	s1, [x6]
     410: f100181f     	cmp	x0, #0x6
     414: bd400622     	ldr	s2, [x17, #0x4]
     418: 1f010800     	fmadd	s0, s0, s1, s2
     41c: bc2d68e0     	str	s0, [x7, x13]
     420: 54fffa60     	b.eq	0x36c <bli_sgemm_8x12_simd_ref+0x36c>
     424: bc6e68e0     	ldr	s0, [x7, x14]
     428: bd4000c1     	ldr	s1, [x6]
     42c: f1001c1f     	cmp	x0, #0x7
     430: bd400a22     	ldr	s2, [x17, #0x8]
     434: 1f010800     	fmadd	s0, s0, s1, s2
     438: bc2e68e0     	str	s0, [x7, x14]
     43c: 54fff980     	b.eq	0x36c <bli_sgemm_8x12_simd_ref+0x36c>
     440: bc7068e0     	ldr	s0, [x7, x16]
     444: bd4000c1     	ldr	s1, [x6]
     448: bd400e22     	ldr	s2, [x17, #0xc]
     44c: 1f010800     	fmadd	s0, s0, s1, s2
     450: bc3068e0     	str	s0, [x7, x16]
     454: 17ffffc6     	b	0x36c <bli_sgemm_8x12_simd_ref+0x36c>
     458: 6d59a3e9     	ldp	d9, d8, [sp, #0x198]
     45c: f940d7fd     	ldr	x29, [sp, #0x1a8]
     460: 6d58abeb     	ldp	d11, d10, [sp, #0x188]
     464: fd40c3ec     	ldr	d12, [sp, #0x180]
     468: 9106c3ff     	add	sp, sp, #0x1b0
     46c: d65f03c0     	ret
