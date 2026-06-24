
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
     150: bd400060     	ldr	s0, [x3]
     154: ad4113e3     	ldp	q3, q4, [sp, #0x20]
     158: f940dfef     	ldr	x15, [sp, #0x1b8]
     15c: ad421be5     	ldp	q5, q6, [sp, #0x40]
     160: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
     164: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
     168: 4f809063     	fmul	v3.4s, v3.4s, v0.s[0]
     16c: 4f809084     	fmul	v4.4s, v4.4s, v0.s[0]
     170: 4f8090a5     	fmul	v5.4s, v5.4s, v0.s[0]
     174: 4f8090c6     	fmul	v6.4s, v6.4s, v0.s[0]
     178: ad000be1     	stp	q1, q2, [sp]
     17c: ad431fe1     	ldp	q1, q7, [sp, #0x60]
     180: ad0113e3     	stp	q3, q4, [sp, #0x20]
     184: ad4413e2     	ldp	q2, q4, [sp, #0x80]
     188: ad021be5     	stp	q5, q6, [sp, #0x40]
     18c: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
     190: 4f8090e3     	fmul	v3.4s, v7.4s, v0.s[0]
     194: ad4517e7     	ldp	q7, q5, [sp, #0xa0]
     198: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
     19c: 4f809084     	fmul	v4.4s, v4.4s, v0.s[0]
     1a0: 4f8090e6     	fmul	v6.4s, v7.4s, v0.s[0]
     1a4: ad030fe1     	stp	q1, q3, [sp, #0x60]
     1a8: 4f8090a1     	fmul	v1.4s, v5.4s, v0.s[0]
     1ac: ad460fe7     	ldp	q7, q3, [sp, #0xc0]
     1b0: ad0413e2     	stp	q2, q4, [sp, #0x80]
     1b4: 4f8090e5     	fmul	v5.4s, v7.4s, v0.s[0]
     1b8: 4f809062     	fmul	v2.4s, v3.4s, v0.s[0]
     1bc: ad0507e6     	stp	q6, q1, [sp, #0xa0]
     1c0: ad470fe7     	ldp	q7, q3, [sp, #0xe0]
     1c4: 4f8090e4     	fmul	v4.4s, v7.4s, v0.s[0]
     1c8: 4f809061     	fmul	v1.4s, v3.4s, v0.s[0]
     1cc: ad060be5     	stp	q5, q2, [sp, #0xc0]
     1d0: ad480fe7     	ldp	q7, q3, [sp, #0x100]
     1d4: 4f8090e6     	fmul	v6.4s, v7.4s, v0.s[0]
     1d8: 4f809062     	fmul	v2.4s, v3.4s, v0.s[0]
     1dc: ad0707e4     	stp	q4, q1, [sp, #0xe0]
     1e0: ad490fe7     	ldp	q7, q3, [sp, #0x120]
     1e4: 4f8090e5     	fmul	v5.4s, v7.4s, v0.s[0]
     1e8: 4f809061     	fmul	v1.4s, v3.4s, v0.s[0]
     1ec: ad080be6     	stp	q6, q2, [sp, #0x100]
     1f0: ad4a0fe7     	ldp	q7, q3, [sp, #0x140]
     1f4: 4f8090e4     	fmul	v4.4s, v7.4s, v0.s[0]
     1f8: 4f809062     	fmul	v2.4s, v3.4s, v0.s[0]
     1fc: ad0907e5     	stp	q5, q1, [sp, #0x120]
     200: ad4b0fe7     	ldp	q7, q3, [sp, #0x160]
     204: 4f8090e6     	fmul	v6.4s, v7.4s, v0.s[0]
     208: bd4000c7     	ldr	s7, [x6]
     20c: 4f809060     	fmul	v0.4s, v3.4s, v0.s[0]
     210: ad0a0be4     	stp	q4, q2, [sp, #0x140]
     214: 1e2020e8     	fcmp	s7, #0.0
     218: ad0b03e6     	stp	q6, q0, [sp, #0x160]
     21c: 54000741     	b.ne	0x304 <bli_sgemm_8x12_simd_ref+0x304>
     220: f100042b     	subs	x11, x1, #0x1
     224: 5400112b     	b.lt	0x448 <bli_sgemm_8x12_simd_ref+0x448>
     228: d37ef50e     	lsl	x14, x8, #2
     22c: 8b08050d     	add	x13, x8, x8, lsl #1
     230: f1002d7f     	cmp	x11, #0xb
     234: 5280016c     	mov	w12, #0xb               // =11
     238: d37be910     	lsl	x16, x8, #5
     23c: d37df109     	lsl	x9, x8, #3
     240: 8b0801d2     	add	x18, x14, x8
     244: d37ced0a     	lsl	x10, x8, #4
     248: 9a8c3171     	csel	x17, x11, x12, lo
     24c: d37ef5ab     	lsl	x11, x13, #2
     250: d37df1ac     	lsl	x12, x13, #3
     254: d37ef64d     	lsl	x13, x18, #2
     258: d37ef5ef     	lsl	x15, x15, #2
     25c: 910003f2     	mov	x18, sp
     260: cb0e020e     	sub	x14, x16, x14
     264: d1000410     	sub	x16, x0, #0x1
     268: 91000631     	add	x17, x17, #0x1
     26c: 91004252     	add	x18, x18, #0x10
     270: 14000005     	b	0x284 <bli_sgemm_8x12_simd_ref+0x284>
     274: f1000631     	subs	x17, x17, #0x1
     278: 8b0f00e7     	add	x7, x7, x15
     27c: 91008252     	add	x18, x18, #0x20
     280: 54000e40     	b.eq	0x448 <bli_sgemm_8x12_simd_ref+0x448>
     284: f100041f     	cmp	x0, #0x1
     288: 54ffff6b     	b.lt	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     28c: bc5f0240     	ldur	s0, [x18, #-0x10]
     290: bd0000e0     	str	s0, [x7]
     294: b4ffff10     	cbz	x16, 0x274 <bli_sgemm_8x12_simd_ref+0x274>
     298: bc5f4240     	ldur	s0, [x18, #-0xc]
     29c: f100061f     	cmp	x16, #0x1
     2a0: bc2878e0     	str	s0, [x7, x8, lsl #2]
     2a4: 54fffe80     	b.eq	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     2a8: bc5f8240     	ldur	s0, [x18, #-0x8]
     2ac: f1000a1f     	cmp	x16, #0x2
     2b0: bc2968e0     	str	s0, [x7, x9]
     2b4: 54fffe00     	b.eq	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     2b8: bc5fc240     	ldur	s0, [x18, #-0x4]
     2bc: f1000e1f     	cmp	x16, #0x3
     2c0: bc2b68e0     	str	s0, [x7, x11]
     2c4: 54fffd80     	b.eq	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     2c8: bd400240     	ldr	s0, [x18]
     2cc: f100121f     	cmp	x16, #0x4
     2d0: bc2a68e0     	str	s0, [x7, x10]
     2d4: 54fffd00     	b.eq	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     2d8: bd400640     	ldr	s0, [x18, #0x4]
     2dc: f100161f     	cmp	x16, #0x5
     2e0: bc2d68e0     	str	s0, [x7, x13]
     2e4: 54fffc80     	b.eq	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     2e8: bd400a40     	ldr	s0, [x18, #0x8]
     2ec: f1001a1f     	cmp	x16, #0x6
     2f0: bc2c68e0     	str	s0, [x7, x12]
     2f4: 54fffc00     	b.eq	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     2f8: bd400e40     	ldr	s0, [x18, #0xc]
     2fc: bc2e68e0     	str	s0, [x7, x14]
     300: 17ffffdd     	b	0x274 <bli_sgemm_8x12_simd_ref+0x274>
     304: f100042b     	subs	x11, x1, #0x1
     308: 54000a0b     	b.lt	0x448 <bli_sgemm_8x12_simd_ref+0x448>
     30c: d37ef50e     	lsl	x14, x8, #2
     310: 8b08050d     	add	x13, x8, x8, lsl #1
     314: f1002d7f     	cmp	x11, #0xb
     318: 5280016c     	mov	w12, #0xb               // =11
     31c: d37be910     	lsl	x16, x8, #5
     320: d37df109     	lsl	x9, x8, #3
     324: 8b0801d2     	add	x18, x14, x8
     328: d37ced0a     	lsl	x10, x8, #4
     32c: 9a8c3171     	csel	x17, x11, x12, lo
     330: d37ef5ab     	lsl	x11, x13, #2
     334: d37df1ac     	lsl	x12, x13, #3
     338: d37ef64d     	lsl	x13, x18, #2
     33c: d37ef5ef     	lsl	x15, x15, #2
     340: 910003f2     	mov	x18, sp
     344: cb0e020e     	sub	x14, x16, x14
     348: d1000410     	sub	x16, x0, #0x1
     34c: 91000631     	add	x17, x17, #0x1
     350: 91004252     	add	x18, x18, #0x10
     354: 14000005     	b	0x368 <bli_sgemm_8x12_simd_ref+0x368>
     358: f1000631     	subs	x17, x17, #0x1
     35c: 8b0f00e7     	add	x7, x7, x15
     360: 91008252     	add	x18, x18, #0x20
     364: 54000720     	b.eq	0x448 <bli_sgemm_8x12_simd_ref+0x448>
     368: f100041f     	cmp	x0, #0x1
     36c: 54ffff6b     	b.lt	0x358 <bli_sgemm_8x12_simd_ref+0x358>
     370: bd4000e0     	ldr	s0, [x7]
     374: bd4000c1     	ldr	s1, [x6]
     378: bc5f0242     	ldur	s2, [x18, #-0x10]
     37c: 1f010800     	fmadd	s0, s0, s1, s2
     380: bd0000e0     	str	s0, [x7]
     384: b4fffeb0     	cbz	x16, 0x358 <bli_sgemm_8x12_simd_ref+0x358>
     388: bc6878e0     	ldr	s0, [x7, x8, lsl #2]
     38c: bd4000c1     	ldr	s1, [x6]
     390: f100061f     	cmp	x16, #0x1
     394: bc5f4242     	ldur	s2, [x18, #-0xc]
     398: 1f010800     	fmadd	s0, s0, s1, s2
     39c: bc2878e0     	str	s0, [x7, x8, lsl #2]
     3a0: 54fffdc0     	b.eq	0x358 <bli_sgemm_8x12_simd_ref+0x358>
     3a4: bc6968e0     	ldr	s0, [x7, x9]
     3a8: bd4000c1     	ldr	s1, [x6]
     3ac: f1000a1f     	cmp	x16, #0x2
     3b0: bc5f8242     	ldur	s2, [x18, #-0x8]
     3b4: 1f010800     	fmadd	s0, s0, s1, s2
     3b8: bc2968e0     	str	s0, [x7, x9]
     3bc: 54fffce0     	b.eq	0x358 <bli_sgemm_8x12_simd_ref+0x358>
     3c0: bc6b68e0     	ldr	s0, [x7, x11]
     3c4: bd4000c1     	ldr	s1, [x6]
     3c8: f1000e1f     	cmp	x16, #0x3
     3cc: bc5fc242     	ldur	s2, [x18, #-0x4]
     3d0: 1f010800     	fmadd	s0, s0, s1, s2
     3d4: bc2b68e0     	str	s0, [x7, x11]
     3d8: 54fffc00     	b.eq	0x358 <bli_sgemm_8x12_simd_ref+0x358>
     3dc: bc6a68e0     	ldr	s0, [x7, x10]
     3e0: bd4000c1     	ldr	s1, [x6]
     3e4: f100121f     	cmp	x16, #0x4
     3e8: bd400242     	ldr	s2, [x18]
     3ec: 1f010800     	fmadd	s0, s0, s1, s2
     3f0: bc2a68e0     	str	s0, [x7, x10]
     3f4: 54fffb20     	b.eq	0x358 <bli_sgemm_8x12_simd_ref+0x358>
     3f8: bc6d68e0     	ldr	s0, [x7, x13]
     3fc: bd4000c1     	ldr	s1, [x6]
     400: f100161f     	cmp	x16, #0x5
     404: bd400642     	ldr	s2, [x18, #0x4]
     408: 1f010800     	fmadd	s0, s0, s1, s2
     40c: bc2d68e0     	str	s0, [x7, x13]
     410: 54fffa40     	b.eq	0x358 <bli_sgemm_8x12_simd_ref+0x358>
     414: bc6c68e0     	ldr	s0, [x7, x12]
     418: bd4000c1     	ldr	s1, [x6]
     41c: f1001a1f     	cmp	x16, #0x6
     420: bd400a42     	ldr	s2, [x18, #0x8]
     424: 1f010800     	fmadd	s0, s0, s1, s2
     428: bc2c68e0     	str	s0, [x7, x12]
     42c: 54fff960     	b.eq	0x358 <bli_sgemm_8x12_simd_ref+0x358>
     430: bc6e68e0     	ldr	s0, [x7, x14]
     434: bd4000c1     	ldr	s1, [x6]
     438: bd400e42     	ldr	s2, [x18, #0xc]
     43c: 1f010800     	fmadd	s0, s0, s1, s2
     440: bc2e68e0     	str	s0, [x7, x14]
     444: 17ffffc5     	b	0x358 <bli_sgemm_8x12_simd_ref+0x358>
     448: 6d59a3e9     	ldp	d9, d8, [sp, #0x198]
     44c: f940d7fd     	ldr	x29, [sp, #0x1a8]
     450: 6d58abeb     	ldp	d11, d10, [sp, #0x188]
     454: fd40c3ec     	ldr	d12, [sp, #0x180]
     458: 9106c3ff     	add	sp, sp, #0x1b0
     45c: d65f03c0     	ret
