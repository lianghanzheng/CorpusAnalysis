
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

0000000000000470 <bli_sgemm_full_ref>:
     470: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
     474: a9016ffc     	stp	x28, x27, [sp, #0x10]
     478: a90267fa     	stp	x26, x25, [sp, #0x20]
     47c: a9035ff8     	stp	x24, x23, [sp, #0x30]
     480: a90457f6     	stp	x22, x21, [sp, #0x40]
     484: a9054ff4     	stp	x20, x19, [sp, #0x50]
     488: 910003fd     	mov	x29, sp
     48c: d14017ff     	sub	sp, sp, #0x5, lsl #12   // =0x5000
     490: d10bc3ff     	sub	sp, sp, #0x2f0
     494: f100041f     	cmp	x0, #0x1
     498: f90043e5     	str	x5, [sp, #0x80]
     49c: f9001be3     	str	x3, [sp, #0x30]
     4a0: bc1f43a0     	stur	s0, [x29, #-0xc]
     4a4: 540004cb     	b.lt	0x53c <bli_sgemm_full_ref+0xcc>
     4a8: f100043f     	cmp	x1, #0x1
     4ac: 5400048b     	b.lt	0x53c <bli_sgemm_full_ref+0xcc>
     4b0: f9401bec     	ldr	x12, [sp, #0x30]
     4b4: d37ef489     	lsl	x9, x4, #2
     4b8: aa1f03e8     	mov	x8, xzr
     4bc: 927dec2a     	and	x10, x1, #0x7ffffffffffffff8
     4c0: 9100418b     	add	x11, x12, #0x10
     4c4: 14000006     	b	0x4dc <bli_sgemm_full_ref+0x6c>
     4c8: 91000508     	add	x8, x8, #0x1
     4cc: 8b09016b     	add	x11, x11, x9
     4d0: 8b09018c     	add	x12, x12, x9
     4d4: eb00011f     	cmp	x8, x0
     4d8: 54000320     	b.eq	0x53c <bli_sgemm_full_ref+0xcc>
     4dc: f100203f     	cmp	x1, #0x8
     4e0: 54000062     	b.hs	0x4ec <bli_sgemm_full_ref+0x7c>
     4e4: aa1f03ee     	mov	x14, xzr
     4e8: 1400000d     	b	0x51c <bli_sgemm_full_ref+0xac>
     4ec: aa0b03ed     	mov	x13, x11
     4f0: 927dec2e     	and	x14, x1, #0x7ffffffffffffff8
     4f4: ad7f89a0     	ldp	q0, q2, [x13, #-0x10]
     4f8: f10021ce     	subs	x14, x14, #0x8
     4fc: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     500: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     504: ad3f89a0     	stp	q0, q2, [x13, #-0x10]
     508: 910081ad     	add	x13, x13, #0x20
     50c: 54ffff41     	b.ne	0x4f4 <bli_sgemm_full_ref+0x84>
     510: eb0a003f     	cmp	x1, x10
     514: 927dec2e     	and	x14, x1, #0x7ffffffffffffff8
     518: 54fffd80     	b.eq	0x4c8 <bli_sgemm_full_ref+0x58>
     51c: 8b0e098d     	add	x13, x12, x14, lsl #2
     520: cb0e002e     	sub	x14, x1, x14
     524: bd4001a0     	ldr	s0, [x13]
     528: f10005ce     	subs	x14, x14, #0x1
     52c: 1e200820     	fmul	s0, s1, s0
     530: bc0045a0     	str	s0, [x13], #0x4
     534: 54ffff81     	b.ne	0x524 <bli_sgemm_full_ref+0xb4>
     538: 17ffffe4     	b	0x4c8 <bli_sgemm_full_ref+0x58>
     53c: f100045f     	cmp	x2, #0x1
     540: b90163ff     	str	wzr, [sp, #0x160]
     544: 54002d8b     	b.lt	0xaf4 <bli_sgemm_full_ref+0x684>
     548: f100043f     	cmp	x1, #0x1
     54c: 54002d4b     	b.lt	0xaf4 <bli_sgemm_full_ref+0x684>
     550: f100041f     	cmp	x0, #0x1
     554: 54002d0b     	b.lt	0xaf4 <bli_sgemm_full_ref+0x684>
     558: f94043e9     	ldr	x9, [sp, #0x80]
     55c: f94033a8     	ldr	x8, [x29, #0x60]
     560: d37ef40a     	lsl	x10, x0, #2
     564: d37ef4d8     	lsl	x24, x6, #2
     568: d37ef494     	lsl	x20, x4, #2
     56c: aa1f03eb     	mov	x11, xzr
     570: 91001129     	add	x9, x9, #0x4
     574: d37ef50d     	lsl	x13, x8, #2
     578: d376d508     	lsl	x8, x8, #10
     57c: f9003fe9     	str	x9, [sp, #0x78]
     580: d37be8c9     	lsl	x9, x6, #5
     584: aa1f03ec     	mov	x12, xzr
     588: f900afed     	str	x13, [sp, #0x158]
     58c: aa1f03ef     	mov	x15, xzr
     590: 52800113     	mov	w19, #0x8               // =8
     594: a90f03e9     	stp	x9, x0, [sp, #0xf0]
     598: 91400fe9     	add	x9, sp, #0x3, lsl #12   // =0x3000
     59c: 910b9129     	add	x9, x9, #0x2e4
     5a0: a9020be8     	stp	x8, x2, [sp, #0x20]
     5a4: 9100812e     	add	x14, x9, #0x20
     5a8: 9100812d     	add	x13, x9, #0x20
     5ac: 8b0a0129     	add	x9, x9, x10
     5b0: f90063ed     	str	x13, [sp, #0xc0]
     5b4: 8b0a01cd     	add	x13, x14, x10
     5b8: a90637e9     	stp	x9, x13, [sp, #0x60]
     5bc: 910593e9     	add	x9, sp, #0x164
     5c0: 91020128     	add	x8, x9, #0x80
     5c4: 52802009     	mov	w9, #0x100              // =256
     5c8: f90067e8     	str	x8, [sp, #0xc8]
     5cc: d37be888     	lsl	x8, x4, #5
     5d0: f9003be1     	str	x1, [sp, #0x70]
     5d4: f90077e8     	str	x8, [sp, #0xe8]
     5d8: 14000011     	b	0x61c <bli_sgemm_full_ref+0x1ac>
     5dc: f9403fe8     	ldr	x8, [sp, #0x78]
     5e0: a94433ef     	ldp	x15, x12, [sp, #0x40]
     5e4: a9451feb     	ldp	x11, x7, [sp, #0x50]
     5e8: f9401fe9     	ldr	x9, [sp, #0x38]
     5ec: 9110010a     	add	x10, x8, #0x400
     5f0: f94043e8     	ldr	x8, [sp, #0x80]
     5f4: f94017e2     	ldr	x2, [sp, #0x28]
     5f8: 9100058c     	add	x12, x12, #0x1
     5fc: 91040129     	add	x9, x9, #0x100
     600: 91100108     	add	x8, x8, #0x400
     604: eb0201ff     	cmp	x15, x2
     608: d104016b     	sub	x11, x11, #0x100
     60c: a907a3ea     	stp	x10, x8, [sp, #0x78]
     610: f94013e8     	ldr	x8, [sp, #0x20]
     614: 8b0800e7     	add	x7, x7, x8
     618: 540026ea     	b.ge	0xaf4 <bli_sgemm_full_ref+0x684>
     61c: eb09005f     	cmp	x2, x9
     620: 910401ed     	add	x13, x15, #0x100
     624: cb0f0048     	sub	x8, x2, x15
     628: a903b7e9     	stp	x9, x13, [sp, #0x38]
     62c: 9a89b049     	csel	x9, x2, x9, lt
     630: eb0d005f     	cmp	x2, x13
     634: 8b0b0132     	add	x18, x9, x11
     638: 92400129     	and	x9, x9, #0x1
     63c: 9a8db04a     	csel	x10, x2, x13, lt
     640: cb090243     	sub	x3, x18, x9
     644: eb0201bf     	cmp	x13, x2
     648: 52802009     	mov	w9, #0x100              // =256
     64c: 9a89c108     	csel	x8, x8, x9, gt
     650: cb0c2157     	sub	x23, x10, x12, lsl #8
     654: aa1f03ee     	mov	x14, xzr
     658: f900a7e8     	str	x8, [sp, #0x148]
     65c: f9401be8     	ldr	x8, [sp, #0x30]
     660: aa1f03f0     	mov	x16, xzr
     664: aa1f03f1     	mov	x17, xzr
     668: 9240015b     	and	x27, x10, #0x1
     66c: 5280018a     	mov	w10, #0xc               // =12
     670: aa0803ef     	mov	x15, x8
     674: 91004102     	add	x2, x8, #0x10
     678: a904afec     	stp	x12, x11, [sp, #0x48]
     67c: f9002fe7     	str	x7, [sp, #0x58]
     680: f9005fe7     	str	x7, [sp, #0xb8]
     684: a9104be3     	stp	x3, x18, [sp, #0x100]
     688: 1400000f     	b	0x6c4 <bli_sgemm_full_ref+0x254>
     68c: a94a43f1     	ldp	x17, x16, [sp, #0xa0]
     690: f9403be1     	ldr	x1, [sp, #0x70]
     694: a94b23ee     	ldp	x14, x8, [sp, #0xb0]
     698: f9404fef     	ldr	x15, [sp, #0x98]
     69c: a9488bea     	ldp	x10, x2, [sp, #0x88]
     6a0: 91000610     	add	x16, x16, #0x1
     6a4: eb01023f     	cmp	x17, x1
     6a8: 9100c1ef     	add	x15, x15, #0x30
     6ac: 9100c108     	add	x8, x8, #0x30
     6b0: d10031ce     	sub	x14, x14, #0xc
     6b4: 9100314a     	add	x10, x10, #0xc
     6b8: 9100c042     	add	x2, x2, #0x30
     6bc: f9005fe8     	str	x8, [sp, #0xb8]
     6c0: 54fff8ea     	b.ge	0x5dc <bli_sgemm_full_ref+0x16c>
     6c4: eb0a003f     	cmp	x1, x10
     6c8: 9100322d     	add	x13, x17, #0xc
     6cc: a9088bea     	stp	x10, x2, [sp, #0x88]
     6d0: 9a8ab02a     	csel	x10, x1, x10, lt
     6d4: eb0d003f     	cmp	x1, x13
     6d8: 9280016c     	mov	x12, #-0xc              // =-12
     6dc: 9a8db02b     	csel	x11, x1, x13, lt
     6e0: 9b0c2e0c     	madd	x12, x16, x12, x11
     6e4: cb110029     	sub	x9, x1, x17
     6e8: eb0101bf     	cmp	x13, x1
     6ec: 5280018b     	mov	w11, #0xc               // =12
     6f0: 8b0e014a     	add	x10, x10, x14
     6f4: 9a8bc13a     	csel	x26, x9, x11, gt
     6f8: a9461fe1     	ldp	x1, x7, [sp, #0x60]
     6fc: a947d7f6     	ldp	x22, x21, [sp, #0x78]
     700: d37ef54b     	lsl	x11, x10, #2
     704: d37ef759     	lsl	x25, x26, #2
     708: aa1f03e8     	mov	x8, xzr
     70c: aa0f03e4     	mov	x4, x15
     710: f2400989     	ands	x9, x12, #0x7
     714: a90a43ed     	stp	x13, x16, [sp, #0xa0]
     718: 9a890269     	csel	x9, x19, x9, eq
     71c: f9004fef     	str	x15, [sp, #0x98]
     720: cb090185     	sub	x5, x12, x9
     724: cb090146     	sub	x6, x10, x9
     728: f9005bee     	str	x14, [sp, #0xb0]
     72c: f900abeb     	str	x11, [sp, #0x150]
     730: a90db3e5     	stp	x5, x12, [sp, #0xd8]
     734: f9006be6     	str	x6, [sp, #0xd0]
     738: 1400000d     	b	0x76c <bli_sgemm_full_ref+0x2fc>
     73c: a94eabe8     	ldp	x8, x10, [sp, #0xe8]
     740: d10080e7     	sub	x7, x7, #0x20
     744: f9409be1     	ldr	x1, [sp, #0x130]
     748: f9408be9     	ldr	x9, [sp, #0x110]
     74c: 8b0a02d6     	add	x22, x22, x10
     750: 8b0a02b5     	add	x21, x21, x10
     754: d1008021     	sub	x1, x1, #0x20
     758: eb00013f     	cmp	x9, x0
     75c: 8b080042     	add	x2, x2, x8
     760: 8b080084     	add	x4, x4, x8
     764: aa0903e8     	mov	x8, x9
     768: 54fff92a     	b.ge	0x68c <bli_sgemm_full_ref+0x21c>
     76c: 9100210b     	add	x11, x8, #0x8
     770: cb080009     	sub	x9, x0, x8
     774: 9100210a     	add	x10, x8, #0x8
     778: eb00017f     	cmp	x11, x0
     77c: f9008bea     	str	x10, [sp, #0x110]
     780: 9a93c13c     	csel	x28, x9, x19, gt
     784: a91393e2     	stp	x2, x4, [sp, #0x138]
     788: b400059c     	cbz	x28, 0x838 <bli_sgemm_full_ref+0x3c8>
     78c: f940a7ea     	ldr	x10, [sp, #0x148]
     790: f100055f     	cmp	x10, #0x1
     794: 540008cb     	b.lt	0x8ac <bli_sgemm_full_ref+0x43c>
     798: 91400feb     	add	x11, sp, #0x3, lsl #12  // =0x3000
     79c: f94063ed     	ldr	x13, [sp, #0xc0]
     7a0: aa1f03ea     	mov	x10, xzr
     7a4: 910b916b     	add	x11, x11, #0x2e4
     7a8: aa1503ec     	mov	x12, x21
     7ac: aa1603ee     	mov	x14, x22
     7b0: 14000008     	b	0x7d0 <bli_sgemm_full_ref+0x360>
     7b4: 9100054a     	add	x10, x10, #0x1
     7b8: 8b1801ce     	add	x14, x14, x24
     7bc: 910011ad     	add	x13, x13, #0x4
     7c0: eb1c015f     	cmp	x10, x28
     7c4: 9100116b     	add	x11, x11, #0x4
     7c8: 8b18018c     	add	x12, x12, x24
     7cc: 54000300     	b.eq	0x82c <bli_sgemm_full_ref+0x3bc>
     7d0: f1000aff     	cmp	x23, #0x2
     7d4: 54000062     	b.hs	0x7e0 <bli_sgemm_full_ref+0x370>
     7d8: aa1f03f1     	mov	x17, xzr
     7dc: 1400000c     	b	0x80c <bli_sgemm_full_ref+0x39c>
     7e0: aa0303ef     	mov	x15, x3
     7e4: aa0d03f0     	mov	x16, x13
     7e8: aa0e03f1     	mov	x17, x14
     7ec: 2d7f8620     	ldp	s0, s1, [x17, #-0x4]
     7f0: f10009ef     	subs	x15, x15, #0x2
     7f4: 91002231     	add	x17, x17, #0x8
     7f8: bc1e0200     	stur	s0, [x16, #-0x20]
     7fc: bc040601     	str	s1, [x16], #0x40
     800: 54ffff61     	b.ne	0x7ec <bli_sgemm_full_ref+0x37c>
     804: cb1b02f1     	sub	x17, x23, x27
     808: b4fffd7b     	cbz	x27, 0x7b4 <bli_sgemm_full_ref+0x344>
     80c: 8b11156f     	add	x15, x11, x17, lsl #5
     810: 8b110990     	add	x16, x12, x17, lsl #2
     814: cb110251     	sub	x17, x18, x17
     818: bc404600     	ldr	s0, [x16], #0x4
     81c: f1000631     	subs	x17, x17, #0x1
     820: bc0205e0     	str	s0, [x15], #0x20
     824: 54ffffa1     	b.ne	0x818 <bli_sgemm_full_ref+0x3a8>
     828: 17ffffe3     	b	0x7b4 <bli_sgemm_full_ref+0x344>
     82c: f100239f     	cmp	x28, #0x8
     830: 540000ab     	b.lt	0x844 <bli_sgemm_full_ref+0x3d4>
     834: 1400001e     	b	0x8ac <bli_sgemm_full_ref+0x43c>
     838: f940a7ea     	ldr	x10, [sp, #0x148]
     83c: f100055f     	cmp	x10, #0x1
     840: 5400036b     	b.lt	0x8ac <bli_sgemm_full_ref+0x43c>
     844: aa0103ea     	mov	x10, x1
     848: aa0703eb     	mov	x11, x7
     84c: 14000006     	b	0x864 <bli_sgemm_full_ref+0x3f4>
     850: 91000529     	add	x9, x9, #0x1
     854: 9100116b     	add	x11, x11, #0x4
     858: 9100114a     	add	x10, x10, #0x4
     85c: f100213f     	cmp	x9, #0x8
     860: 54000260     	b.eq	0x8ac <bli_sgemm_full_ref+0x43c>
     864: f1000aff     	cmp	x23, #0x2
     868: 54000062     	b.hs	0x874 <bli_sgemm_full_ref+0x404>
     86c: aa1f03ed     	mov	x13, xzr
     870: 14000009     	b	0x894 <bli_sgemm_full_ref+0x424>
     874: aa0303ec     	mov	x12, x3
     878: aa0b03ed     	mov	x13, x11
     87c: f100098c     	subs	x12, x12, #0x2
     880: b81e01bf     	stur	wzr, [x13, #-0x20]
     884: b80405bf     	str	wzr, [x13], #0x40
     888: 54ffffa1     	b.ne	0x87c <bli_sgemm_full_ref+0x40c>
     88c: cb1b02ed     	sub	x13, x23, x27
     890: b4fffe1b     	cbz	x27, 0x850 <bli_sgemm_full_ref+0x3e0>
     894: 8b0d154c     	add	x12, x10, x13, lsl #5
     898: cb0d024d     	sub	x13, x18, x13
     89c: f10005ad     	subs	x13, x13, #0x1
     8a0: b802059f     	str	wzr, [x12], #0x20
     8a4: 54ffffc1     	b.ne	0x89c <bli_sgemm_full_ref+0x42c>
     8a8: 17ffffea     	b	0x850 <bli_sgemm_full_ref+0x3e0>
     8ac: a911d7f6     	stp	x22, x21, [sp, #0x118]
     8b0: a91287e7     	stp	x7, x1, [sp, #0x128]
     8b4: b4000988     	cbz	x8, 0x9e4 <bli_sgemm_full_ref+0x574>
     8b8: 91400fe4     	add	x4, sp, #0x3, lsl #12   // =0x3000
     8bc: f940a7e2     	ldr	x2, [sp, #0x148]
     8c0: 52800113     	mov	w19, #0x8               // =8
     8c4: d10033a3     	sub	x3, x29, #0xc
     8c8: 910b9084     	add	x4, x4, #0x2e4
     8cc: 910b93e5     	add	x5, sp, #0x2e4
     8d0: 910583e6     	add	x6, sp, #0x160
     8d4: 910593e7     	add	x7, sp, #0x164
     8d8: aa1c03e0     	mov	x0, x28
     8dc: aa1a03e1     	mov	x1, x26
     8e0: 52800028     	mov	w8, #0x1                // =1
     8e4: a9004fe8     	stp	x8, x19, [sp]
     8e8: 94000000     	bl	0x8e8 <bli_sgemm_full_ref+0x478>
     8ec: a94f8fe0     	ldp	x0, x3, [sp, #0xf8]
     8f0: f100079f     	cmp	x28, #0x1
     8f4: a94d87e5     	ldp	x5, x1, [sp, #0xd8]
     8f8: f94087f2     	ldr	x18, [sp, #0x108]
     8fc: a95393e2     	ldp	x2, x4, [sp, #0x138]
     900: f9406be6     	ldr	x6, [sp, #0xd0]
     904: f9408ff6     	ldr	x22, [sp, #0x118]
     908: a9521ff5     	ldp	x21, x7, [sp, #0x120]
     90c: 54fff18b     	b.lt	0x73c <bli_sgemm_full_ref+0x2cc>
     910: f100075f     	cmp	x26, #0x1
     914: 54fff14b     	b.lt	0x73c <bli_sgemm_full_ref+0x2cc>
     918: f94067ec     	ldr	x12, [sp, #0xc8]
     91c: aa1f03e8     	mov	x8, xzr
     920: 910593e9     	add	x9, sp, #0x164
     924: aa0403ea     	mov	x10, x4
     928: aa0203eb     	mov	x11, x2
     92c: f100243f     	cmp	x1, #0x9
     930: 54000062     	b.hs	0x93c <bli_sgemm_full_ref+0x4cc>
     934: aa1f03ed     	mov	x13, xzr
     938: 1400001b     	b	0x9a4 <bli_sgemm_full_ref+0x534>
     93c: aa0b03ed     	mov	x13, x11
     940: aa0603ee     	mov	x14, x6
     944: aa0c03ef     	mov	x15, x12
     948: 3cd801e0     	ldur	q0, [x15, #-0x80]
     94c: 3dc001e1     	ldr	q1, [x15]
     950: d10181f0     	sub	x16, x15, #0x60
     954: 910081f1     	add	x17, x15, #0x20
     958: ad7f8da2     	ldp	q2, q3, [x13, #-0x10]
     95c: 0d409200     	ld1	{ v0.s }[1], [x16]
     960: 0d409221     	ld1	{ v1.s }[1], [x17]
     964: d10101f0     	sub	x16, x15, #0x40
     968: 910101f1     	add	x17, x15, #0x40
     96c: f10021ce     	subs	x14, x14, #0x8
     970: 4d408200     	ld1	{ v0.s }[2], [x16]
     974: 4d408221     	ld1	{ v1.s }[2], [x17]
     978: d10081f0     	sub	x16, x15, #0x20
     97c: 910181f1     	add	x17, x15, #0x60
     980: 910401ef     	add	x15, x15, #0x100
     984: 4d409200     	ld1	{ v0.s }[3], [x16]
     988: 4d409221     	ld1	{ v1.s }[3], [x17]
     98c: 4e22d400     	fadd	v0.4s, v0.4s, v2.4s
     990: 4e23d421     	fadd	v1.4s, v1.4s, v3.4s
     994: ad3f85a0     	stp	q0, q1, [x13, #-0x10]
     998: 910081ad     	add	x13, x13, #0x20
     99c: 54fffd61     	b.ne	0x948 <bli_sgemm_full_ref+0x4d8>
     9a0: aa0503ed     	mov	x13, x5
     9a4: 8b0d152e     	add	x14, x9, x13, lsl #5
     9a8: bc4205c0     	ldr	s0, [x14], #0x20
     9ac: bc6d7941     	ldr	s1, [x10, x13, lsl #2]
     9b0: 1e212800     	fadd	s0, s0, s1
     9b4: bc2d7940     	str	s0, [x10, x13, lsl #2]
     9b8: 910005ad     	add	x13, x13, #0x1
     9bc: eb1a01bf     	cmp	x13, x26
     9c0: 54ffff4b     	b.lt	0x9a8 <bli_sgemm_full_ref+0x538>
     9c4: 91000508     	add	x8, x8, #0x1
     9c8: 9100118c     	add	x12, x12, #0x4
     9cc: 8b14016b     	add	x11, x11, x20
     9d0: eb1c011f     	cmp	x8, x28
     9d4: 8b14014a     	add	x10, x10, x20
     9d8: 91001129     	add	x9, x9, #0x4
     9dc: 54fffa8b     	b.lt	0x92c <bli_sgemm_full_ref+0x4bc>
     9e0: 17ffff57     	b	0x73c <bli_sgemm_full_ref+0x2cc>
     9e4: f940a7e8     	ldr	x8, [sp, #0x148]
     9e8: f100051f     	cmp	x8, #0x1
     9ec: 54fff66b     	b.lt	0x8b8 <bli_sgemm_full_ref+0x448>
     9f0: f100035f     	cmp	x26, #0x0
     9f4: 540002cd     	b.le	0xa4c <bli_sgemm_full_ref+0x5dc>
     9f8: f94087f5     	ldr	x21, [sp, #0x108]
     9fc: f100335f     	cmp	x26, #0xc
     a00: 54000622     	b.hs	0xac4 <bli_sgemm_full_ref+0x654>
     a04: f9405ff3     	ldr	x19, [sp, #0xb8]
     a08: 910b93f6     	add	x22, sp, #0x2e4
     a0c: aa1603e0     	mov	x0, x22
     a10: aa1303e1     	mov	x1, x19
     a14: aa1903e2     	mov	x2, x25
     a18: 94000000     	bl	0xa18 <bli_sgemm_full_ref+0x5a8>
     a1c: f940abe8     	ldr	x8, [sp, #0x150]
     a20: 2a1f03e1     	mov	w1, wzr
     a24: 8b0802c0     	add	x0, x22, x8
     a28: 52800608     	mov	w8, #0x30               // =48
     a2c: cb190102     	sub	x2, x8, x25
     a30: 94000000     	bl	0xa30 <bli_sgemm_full_ref+0x5c0>
     a34: f940afe8     	ldr	x8, [sp, #0x158]
     a38: f10006b5     	subs	x21, x21, #0x1
     a3c: 9100c2d6     	add	x22, x22, #0x30
     a40: 8b080273     	add	x19, x19, x8
     a44: 54fffe41     	b.ne	0xa0c <bli_sgemm_full_ref+0x59c>
     a48: 17ffff9c     	b	0x8b8 <bli_sgemm_full_ref+0x448>
     a4c: f940abf3     	ldr	x19, [sp, #0x150]
     a50: f94087f5     	ldr	x21, [sp, #0x108]
     a54: 910b93f6     	add	x22, sp, #0x2e4
     a58: 52800608     	mov	w8, #0x30               // =48
     a5c: 8b1302c0     	add	x0, x22, x19
     a60: 2a1f03e1     	mov	w1, wzr
     a64: cb190102     	sub	x2, x8, x25
     a68: 94000000     	bl	0xa68 <bli_sgemm_full_ref+0x5f8>
     a6c: f10006b5     	subs	x21, x21, #0x1
     a70: 9100c273     	add	x19, x19, #0x30
     a74: 54ffff21     	b.ne	0xa58 <bli_sgemm_full_ref+0x5e8>
     a78: 91400fe4     	add	x4, sp, #0x3, lsl #12   // =0x3000
     a7c: f940a7e2     	ldr	x2, [sp, #0x148]
     a80: 52800113     	mov	w19, #0x8               // =8
     a84: d10033a3     	sub	x3, x29, #0xc
     a88: 910b9084     	add	x4, x4, #0x2e4
     a8c: 910b93e5     	add	x5, sp, #0x2e4
     a90: 910583e6     	add	x6, sp, #0x160
     a94: 910593e7     	add	x7, sp, #0x164
     a98: aa1c03e0     	mov	x0, x28
     a9c: aa1a03e1     	mov	x1, x26
     aa0: 52800028     	mov	w8, #0x1                // =1
     aa4: a9004fe8     	stp	x8, x19, [sp]
     aa8: 94000000     	bl	0xaa8 <bli_sgemm_full_ref+0x638>
     aac: a94f8fe0     	ldp	x0, x3, [sp, #0xf8]
     ab0: f94087f2     	ldr	x18, [sp, #0x108]
     ab4: a95393e2     	ldp	x2, x4, [sp, #0x138]
     ab8: f9408ff6     	ldr	x22, [sp, #0x118]
     abc: a9521ff5     	ldp	x21, x7, [sp, #0x120]
     ac0: 17ffff1f     	b	0x73c <bli_sgemm_full_ref+0x2cc>
     ac4: f9405ff6     	ldr	x22, [sp, #0xb8]
     ac8: 910b93f3     	add	x19, sp, #0x2e4
     acc: aa1303e0     	mov	x0, x19
     ad0: aa1603e1     	mov	x1, x22
     ad4: aa1903e2     	mov	x2, x25
     ad8: 94000000     	bl	0xad8 <bli_sgemm_full_ref+0x668>
     adc: f940afe8     	ldr	x8, [sp, #0x158]
     ae0: f10006b5     	subs	x21, x21, #0x1
     ae4: 9100c273     	add	x19, x19, #0x30
     ae8: 8b0802d6     	add	x22, x22, x8
     aec: 54ffff01     	b.ne	0xacc <bli_sgemm_full_ref+0x65c>
     af0: 17ffff72     	b	0x8b8 <bli_sgemm_full_ref+0x448>
     af4: 914017ff     	add	sp, sp, #0x5, lsl #12   // =0x5000
     af8: 910bc3ff     	add	sp, sp, #0x2f0
     afc: a9454ff4     	ldp	x20, x19, [sp, #0x50]
     b00: a94457f6     	ldp	x22, x21, [sp, #0x40]
     b04: a9435ff8     	ldp	x24, x23, [sp, #0x30]
     b08: a94267fa     	ldp	x26, x25, [sp, #0x20]
     b0c: a9416ffc     	ldp	x28, x27, [sp, #0x10]
     b10: a8c67bfd     	ldp	x29, x30, [sp], #0x60
     b14: d65f03c0     	ret
