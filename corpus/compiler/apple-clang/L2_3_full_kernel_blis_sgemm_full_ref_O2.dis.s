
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

0000000000000460 <bli_sgemm_full_ref>:
     460: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
     464: a9016ffc     	stp	x28, x27, [sp, #0x10]
     468: a90267fa     	stp	x26, x25, [sp, #0x20]
     46c: a9035ff8     	stp	x24, x23, [sp, #0x30]
     470: a90457f6     	stp	x22, x21, [sp, #0x40]
     474: a9054ff4     	stp	x20, x19, [sp, #0x50]
     478: 910003fd     	mov	x29, sp
     47c: d14017ff     	sub	sp, sp, #0x5, lsl #12   // =0x5000
     480: d10c43ff     	sub	sp, sp, #0x310
     484: d37ef494     	lsl	x20, x4, #2
     488: f100041f     	cmp	x0, #0x1
     48c: f90037e7     	str	x7, [sp, #0x68]
     490: f90047e5     	str	x5, [sp, #0x88]
     494: f9001be3     	str	x3, [sp, #0x30]
     498: bc1f43a0     	stur	s0, [x29, #-0xc]
     49c: 540004ab     	b.lt	0x530 <bli_sgemm_full_ref+0xd0>
     4a0: f9401beb     	ldr	x11, [sp, #0x30]
     4a4: aa1f03e8     	mov	x8, xzr
     4a8: 927dec29     	and	x9, x1, #0x7ffffffffffffff8
     4ac: 9100416a     	add	x10, x11, #0x10
     4b0: 14000006     	b	0x4c8 <bli_sgemm_full_ref+0x68>
     4b4: 91000508     	add	x8, x8, #0x1
     4b8: 8b14014a     	add	x10, x10, x20
     4bc: 8b14016b     	add	x11, x11, x20
     4c0: eb00011f     	cmp	x8, x0
     4c4: 54000360     	b.eq	0x530 <bli_sgemm_full_ref+0xd0>
     4c8: f100043f     	cmp	x1, #0x1
     4cc: 54ffff4b     	b.lt	0x4b4 <bli_sgemm_full_ref+0x54>
     4d0: f100203f     	cmp	x1, #0x8
     4d4: aa0903ec     	mov	x12, x9
     4d8: aa0a03ed     	mov	x13, x10
     4dc: 54000062     	b.hs	0x4e8 <bli_sgemm_full_ref+0x88>
     4e0: aa1f03ed     	mov	x13, xzr
     4e4: 1400000b     	b	0x510 <bli_sgemm_full_ref+0xb0>
     4e8: ad7f89a0     	ldp	q0, q2, [x13, #-0x10]
     4ec: f100218c     	subs	x12, x12, #0x8
     4f0: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     4f4: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     4f8: ad3f89a0     	stp	q0, q2, [x13, #-0x10]
     4fc: 910081ad     	add	x13, x13, #0x20
     500: 54ffff41     	b.ne	0x4e8 <bli_sgemm_full_ref+0x88>
     504: eb01013f     	cmp	x9, x1
     508: aa0903ed     	mov	x13, x9
     50c: 54fffd40     	b.eq	0x4b4 <bli_sgemm_full_ref+0x54>
     510: 8b0d096c     	add	x12, x11, x13, lsl #2
     514: cb0d002d     	sub	x13, x1, x13
     518: bd400180     	ldr	s0, [x12]
     51c: f10005ad     	subs	x13, x13, #0x1
     520: 1e210800     	fmul	s0, s0, s1
     524: bc004580     	str	s0, [x12], #0x4
     528: 54ffff81     	b.ne	0x518 <bli_sgemm_full_ref+0xb8>
     52c: 17ffffe2     	b	0x4b4 <bli_sgemm_full_ref+0x54>
     530: f100045f     	cmp	x2, #0x1
     534: b90183ff     	str	wzr, [sp, #0x180]
     538: 540029ab     	b.lt	0xa6c <bli_sgemm_full_ref+0x60c>
     53c: f94047e9     	ldr	x9, [sp, #0x88]
     540: f94033a8     	ldr	x8, [x29, #0x60]
     544: d37be8cb     	lsl	x11, x6, #5
     548: d37ef40a     	lsl	x10, x0, #2
     54c: a905ffff     	stp	xzr, xzr, [sp, #0x58]
     550: aa1f03ec     	mov	x12, xzr
     554: 91001129     	add	x9, x9, #0x4
     558: f90077eb     	str	x11, [sp, #0xe8]
     55c: d37ef50b     	lsl	x11, x8, #2
     560: f90043e9     	str	x9, [sp, #0x80]
     564: 91400fe9     	add	x9, sp, #0x3, lsl #12   // =0x3000
     568: d376d508     	lsl	x8, x8, #10
     56c: 910c1129     	add	x9, x9, #0x304
     570: f900bfeb     	str	x11, [sp, #0x178]
     574: d37ef4d5     	lsl	x21, x6, #2
     578: 9100812b     	add	x11, x9, #0x20
     57c: a9038be8     	stp	x8, x2, [sp, #0x38]
     580: 8b0a0129     	add	x9, x9, x10
     584: f9006feb     	str	x11, [sp, #0xd8]
     588: 8b0a016b     	add	x11, x11, x10
     58c: 52800113     	mov	w19, #0x8               // =8
     590: f9003feb     	str	x11, [sp, #0x78]
     594: 910613eb     	add	x11, sp, #0x184
     598: 5280200a     	mov	w10, #0x100             // =256
     59c: 91020168     	add	x8, x11, #0x80
     5a0: f9003be9     	str	x9, [sp, #0x70]
     5a4: f9006be8     	str	x8, [sp, #0xd0]
     5a8: f9401be8     	ldr	x8, [sp, #0x30]
     5ac: f9007be0     	str	x0, [sp, #0xf0]
     5b0: 91004108     	add	x8, x8, #0x10
     5b4: f9004be1     	str	x1, [sp, #0x90]
     5b8: f90017e8     	str	x8, [sp, #0x28]
     5bc: d37be888     	lsl	x8, x4, #5
     5c0: f90073e8     	str	x8, [sp, #0xe0]
     5c4: 14000013     	b	0x610 <bli_sgemm_full_ref+0x1b0>
     5c8: a94523ec     	ldp	x12, x8, [sp, #0x50]
     5cc: a9442be2     	ldp	x2, x10, [sp, #0x40]
     5d0: 91000509     	add	x9, x8, #0x1
     5d4: f94043e8     	ldr	x8, [sp, #0x80]
     5d8: 9104014a     	add	x10, x10, #0x100
     5dc: eb02019f     	cmp	x12, x2
     5e0: 9110010b     	add	x11, x8, #0x400
     5e4: f94033e8     	ldr	x8, [sp, #0x60]
     5e8: d1040108     	sub	x8, x8, #0x100
     5ec: a905a3e9     	stp	x9, x8, [sp, #0x58]
     5f0: f94047e8     	ldr	x8, [sp, #0x88]
     5f4: f9401fe9     	ldr	x9, [sp, #0x38]
     5f8: 91100108     	add	x8, x8, #0x400
     5fc: a90823eb     	stp	x11, x8, [sp, #0x80]
     600: f94037e8     	ldr	x8, [sp, #0x68]
     604: 8b090108     	add	x8, x8, x9
     608: f90037e8     	str	x8, [sp, #0x68]
     60c: 5400230a     	b.ge	0xa6c <bli_sgemm_full_ref+0x60c>
     610: eb0a005f     	cmp	x2, x10
     614: 9104018b     	add	x11, x12, #0x100
     618: 9a8ab048     	csel	x8, x2, x10, lt
     61c: eb0b005f     	cmp	x2, x11
     620: a904afea     	stp	x10, x11, [sp, #0x48]
     624: cb0c004a     	sub	x10, x2, x12
     628: 9a8bb049     	csel	x9, x2, x11, lt
     62c: eb02017f     	cmp	x11, x2
     630: 5280200b     	mov	w11, #0x100             // =256
     634: 9a8bc159     	csel	x25, x10, x11, gt
     638: f100043f     	cmp	x1, #0x1
     63c: 54fffc6b     	b.lt	0x5c8 <bli_sgemm_full_ref+0x168>
     640: f9402fea     	ldr	x10, [sp, #0x58]
     644: 92400122     	and	x2, x9, #0x1
     648: a90bffff     	stp	xzr, xzr, [sp, #0xb8]
     64c: aa1f03eb     	mov	x11, xzr
     650: cb0a213b     	sub	x27, x9, x10, lsl #8
     654: f94033ea     	ldr	x10, [sp, #0x60]
     658: 8b0a0112     	add	x18, x8, x10
     65c: 92400108     	and	x8, x8, #0x1
     660: cb020363     	sub	x3, x27, x2
     664: cb080258     	sub	x24, x18, x8
     668: a942a7e8     	ldp	x8, x9, [sp, #0x28]
     66c: f90093f2     	str	x18, [sp, #0x120]
     670: a90f8be3     	stp	x3, x2, [sp, #0xf8]
     674: a90aa7e8     	stp	x8, x9, [sp, #0xa8]
     678: f94037e8     	ldr	x8, [sp, #0x68]
     67c: 52800189     	mov	w9, #0xc                // =12
     680: f90067e8     	str	x8, [sp, #0xc8]
     684: 14000013     	b	0x6d0 <bli_sgemm_full_ref+0x270>
     688: f9405fe8     	ldr	x8, [sp, #0xb8]
     68c: a94927e1     	ldp	x1, x9, [sp, #0x90]
     690: f94053eb     	ldr	x11, [sp, #0xa0]
     694: 9100050a     	add	x10, x8, #0x1
     698: f94067e8     	ldr	x8, [sp, #0xc8]
     69c: 91003129     	add	x9, x9, #0xc
     6a0: eb01017f     	cmp	x11, x1
     6a4: 9100c108     	add	x8, x8, #0x30
     6a8: f90067e8     	str	x8, [sp, #0xc8]
     6ac: f94063e8     	ldr	x8, [sp, #0xc0]
     6b0: d1003108     	sub	x8, x8, #0xc
     6b4: a90ba3ea     	stp	x10, x8, [sp, #0xb8]
     6b8: f94057e8     	ldr	x8, [sp, #0xa8]
     6bc: 9100c10a     	add	x10, x8, #0x30
     6c0: f9405be8     	ldr	x8, [sp, #0xb0]
     6c4: 9100c108     	add	x8, x8, #0x30
     6c8: a90aa3ea     	stp	x10, x8, [sp, #0xa8]
     6cc: 54fff7ea     	b.ge	0x5c8 <bli_sgemm_full_ref+0x168>
     6d0: aa0b03e8     	mov	x8, x11
     6d4: eb09003f     	cmp	x1, x9
     6d8: 9100316b     	add	x11, x11, #0xc
     6dc: a909afe9     	stp	x9, x11, [sp, #0x98]
     6e0: 9a89b029     	csel	x9, x1, x9, lt
     6e4: eb0b003f     	cmp	x1, x11
     6e8: cb080028     	sub	x8, x1, x8
     6ec: 9a8bb02a     	csel	x10, x1, x11, lt
     6f0: eb01017f     	cmp	x11, x1
     6f4: 5280018b     	mov	w11, #0xc               // =12
     6f8: 9a8bc11a     	csel	x26, x8, x11, gt
     6fc: f100041f     	cmp	x0, #0x1
     700: 54fffc4b     	b.lt	0x688 <bli_sgemm_full_ref+0x228>
     704: a94b33e4     	ldp	x4, x12, [sp, #0xb0]
     708: 9280016b     	mov	x11, #-0xc              // =-12
     70c: a94773e6     	ldp	x6, x28, [sp, #0x70]
     710: aa1f03e8     	mov	x8, xzr
     714: f94057e5     	ldr	x5, [sp, #0xa8]
     718: 9b0b2981     	madd	x1, x12, x11, x10
     71c: f94063ea     	ldr	x10, [sp, #0xc0]
     720: d37ef74c     	lsl	x12, x26, #2
     724: 8b0a0129     	add	x9, x9, x10
     728: d37ef52b     	lsl	x11, x9, #2
     72c: f900bbeb     	str	x11, [sp, #0x170]
     730: 5280060b     	mov	w11, #0x30              // =48
     734: f240082a     	ands	x10, x1, #0x7
     738: cb0c016b     	sub	x11, x11, x12
     73c: 9a8a026a     	csel	x10, x19, x10, eq
     740: a9162fec     	stp	x12, x11, [sp, #0x160]
     744: a94833fe     	ldp	x30, x12, [sp, #0x80]
     748: cb0a0027     	sub	x7, x1, x10
     74c: cb0a0137     	sub	x23, x9, x10
     750: a91107e7     	stp	x7, x1, [sp, #0x110]
     754: f90087f7     	str	x23, [sp, #0x108]
     758: 1400000d     	b	0x78c <bli_sgemm_full_ref+0x32c>
     75c: a94e2be8     	ldp	x8, x10, [sp, #0xe0]
     760: d100839c     	sub	x28, x28, #0x20
     764: f9409fec     	ldr	x12, [sp, #0x138]
     768: f94097e9     	ldr	x9, [sp, #0x128]
     76c: d10080c6     	sub	x6, x6, #0x20
     770: 8b0a03de     	add	x30, x30, x10
     774: 8b0a018c     	add	x12, x12, x10
     778: eb00013f     	cmp	x9, x0
     77c: 8b0800a5     	add	x5, x5, x8
     780: 8b080084     	add	x4, x4, x8
     784: aa0903e8     	mov	x8, x9
     788: 54fff80a     	b.ge	0x688 <bli_sgemm_full_ref+0x228>
     78c: 9100210a     	add	x10, x8, #0x8
     790: cb080009     	sub	x9, x0, x8
     794: f9009fec     	str	x12, [sp, #0x138]
     798: eb00015f     	cmp	x10, x0
     79c: f90097ea     	str	x10, [sp, #0x128]
     7a0: 9a93c136     	csel	x22, x9, x19, gt
     7a4: f10006df     	cmp	x22, #0x1
     7a8: 54000fab     	b.lt	0x99c <bli_sgemm_full_ref+0x53c>
     7ac: 91400feb     	add	x11, sp, #0x3, lsl #12  // =0x3000
     7b0: f9406fed     	ldr	x13, [sp, #0xd8]
     7b4: aa1f03ea     	mov	x10, xzr
     7b8: 910c116b     	add	x11, x11, #0x304
     7bc: aa1e03ee     	mov	x14, x30
     7c0: 14000008     	b	0x7e0 <bli_sgemm_full_ref+0x380>
     7c4: 9100054a     	add	x10, x10, #0x1
     7c8: 8b1501ce     	add	x14, x14, x21
     7cc: 910011ad     	add	x13, x13, #0x4
     7d0: eb16015f     	cmp	x10, x22
     7d4: 9100116b     	add	x11, x11, #0x4
     7d8: 8b15018c     	add	x12, x12, x21
     7dc: 54000340     	b.eq	0x844 <bli_sgemm_full_ref+0x3e4>
     7e0: f100073f     	cmp	x25, #0x1
     7e4: 54ffff0b     	b.lt	0x7c4 <bli_sgemm_full_ref+0x364>
     7e8: f1000b7f     	cmp	x27, #0x2
     7ec: aa1803ef     	mov	x15, x24
     7f0: aa0d03f0     	mov	x16, x13
     7f4: aa0e03f1     	mov	x17, x14
     7f8: 54000062     	b.hs	0x804 <bli_sgemm_full_ref+0x3a4>
     7fc: aa1f03f1     	mov	x17, xzr
     800: 14000009     	b	0x824 <bli_sgemm_full_ref+0x3c4>
     804: 2d7f8620     	ldp	s0, s1, [x17, #-0x4]
     808: f10009ef     	subs	x15, x15, #0x2
     80c: 91002231     	add	x17, x17, #0x8
     810: bc1e0200     	stur	s0, [x16, #-0x20]
     814: bc040601     	str	s1, [x16], #0x40
     818: 54ffff61     	b.ne	0x804 <bli_sgemm_full_ref+0x3a4>
     81c: aa0303f1     	mov	x17, x3
     820: b4fffd22     	cbz	x2, 0x7c4 <bli_sgemm_full_ref+0x364>
     824: 8b11156f     	add	x15, x11, x17, lsl #5
     828: 8b110990     	add	x16, x12, x17, lsl #2
     82c: cb110251     	sub	x17, x18, x17
     830: bc404600     	ldr	s0, [x16], #0x4
     834: f1000631     	subs	x17, x17, #0x1
     838: bc0205e0     	str	s0, [x15], #0x20
     83c: 54ffffa1     	b.ne	0x830 <bli_sgemm_full_ref+0x3d0>
     840: 17ffffe1     	b	0x7c4 <bli_sgemm_full_ref+0x364>
     844: f10022df     	cmp	x22, #0x8
     848: aa0603ea     	mov	x10, x6
     84c: aa1c03eb     	mov	x11, x28
     850: 54000b6b     	b.lt	0x9bc <bli_sgemm_full_ref+0x55c>
     854: f9009bfe     	str	x30, [sp, #0x130]
     858: a9141bfc     	stp	x28, x6, [sp, #0x140]
     85c: a91513e5     	stp	x5, x4, [sp, #0x150]
     860: b4000d68     	cbz	x8, 0xa0c <bli_sgemm_full_ref+0x5ac>
     864: 91400fe4     	add	x4, sp, #0x3, lsl #12   // =0x3000
     868: d10033a3     	sub	x3, x29, #0xc
     86c: 910c13e5     	add	x5, sp, #0x304
     870: 910c1084     	add	x4, x4, #0x304
     874: 910603e6     	add	x6, sp, #0x180
     878: 910613e7     	add	x7, sp, #0x184
     87c: 52800113     	mov	w19, #0x8               // =8
     880: aa1603e0     	mov	x0, x22
     884: aa1a03e1     	mov	x1, x26
     888: aa1903e2     	mov	x2, x25
     88c: 52800028     	mov	w8, #0x1                // =1
     890: a9004fe8     	stp	x8, x19, [sp]
     894: 94000000     	bl	0x894 <bli_sgemm_full_ref+0x434>
     898: a94f0fe0     	ldp	x0, x3, [sp, #0xf0]
     89c: f10006df     	cmp	x22, #0x1
     8a0: a951cbe1     	ldp	x1, x18, [sp, #0x118]
     8a4: f9408be7     	ldr	x7, [sp, #0x110]
     8a8: a9505fe2     	ldp	x2, x23, [sp, #0x100]
     8ac: f9409bfe     	ldr	x30, [sp, #0x130]
     8b0: a95513e5     	ldp	x5, x4, [sp, #0x150]
     8b4: a9541bfc     	ldp	x28, x6, [sp, #0x140]
     8b8: 54fff52b     	b.lt	0x75c <bli_sgemm_full_ref+0x2fc>
     8bc: f9406bec     	ldr	x12, [sp, #0xd0]
     8c0: aa1f03e8     	mov	x8, xzr
     8c4: 910613e9     	add	x9, sp, #0x184
     8c8: aa0403ea     	mov	x10, x4
     8cc: aa0503eb     	mov	x11, x5
     8d0: 14000008     	b	0x8f0 <bli_sgemm_full_ref+0x490>
     8d4: 91000508     	add	x8, x8, #0x1
     8d8: 9100118c     	add	x12, x12, #0x4
     8dc: 8b14016b     	add	x11, x11, x20
     8e0: eb16011f     	cmp	x8, x22
     8e4: 91001129     	add	x9, x9, #0x4
     8e8: 8b14014a     	add	x10, x10, x20
     8ec: 54fff38a     	b.ge	0x75c <bli_sgemm_full_ref+0x2fc>
     8f0: f100075f     	cmp	x26, #0x1
     8f4: 54ffff0b     	b.lt	0x8d4 <bli_sgemm_full_ref+0x474>
     8f8: f100243f     	cmp	x1, #0x9
     8fc: aa1703ed     	mov	x13, x23
     900: aa0b03ee     	mov	x14, x11
     904: aa0c03ef     	mov	x15, x12
     908: 54000062     	b.hs	0x914 <bli_sgemm_full_ref+0x4b4>
     90c: aa1f03ed     	mov	x13, xzr
     910: 1400001a     	b	0x978 <bli_sgemm_full_ref+0x518>
     914: 3cde01e0     	ldur	q0, [x15, #-0x20]
     918: 3cdc01e1     	ldur	q1, [x15, #-0x40]
     91c: f10021ad     	subs	x13, x13, #0x8
     920: 3dc019e2     	ldr	q2, [x15, #0x60]
     924: 3dc011e3     	ldr	q3, [x15, #0x40]
     928: 3cda01e4     	ldur	q4, [x15, #-0x60]
     92c: 4e803820     	zip1	v0.4s, v1.4s, v0.4s
     930: 3cd801e5     	ldur	q5, [x15, #-0x80]
     934: 3dc009e6     	ldr	q6, [x15, #0x20]
     938: 4e823862     	zip1	v2.4s, v3.4s, v2.4s
     93c: 3dc001e7     	ldr	q7, [x15]
     940: 910401ef     	add	x15, x15, #0x100
     944: 4e8438a4     	zip1	v4.4s, v5.4s, v4.4s
     948: 6e004020     	ext	v0.16b, v1.16b, v0.16b, #0x8
     94c: 4e8638e1     	zip1	v1.4s, v7.4s, v6.4s
     950: 6e024062     	ext	v2.16b, v3.16b, v2.16b, #0x8
     954: 6e184404     	mov	v4.d[1], v0.d[1]
     958: 6e184441     	mov	v1.d[1], v2.d[1]
     95c: ad7f89c0     	ldp	q0, q2, [x14, #-0x10]
     960: 4e20d480     	fadd	v0.4s, v4.4s, v0.4s
     964: 4e22d421     	fadd	v1.4s, v1.4s, v2.4s
     968: ad3f85c0     	stp	q0, q1, [x14, #-0x10]
     96c: 910081ce     	add	x14, x14, #0x20
     970: 54fffd21     	b.ne	0x914 <bli_sgemm_full_ref+0x4b4>
     974: aa0703ed     	mov	x13, x7
     978: 8b0d152e     	add	x14, x9, x13, lsl #5
     97c: bc4205c0     	ldr	s0, [x14], #0x20
     980: bc6d7941     	ldr	s1, [x10, x13, lsl #2]
     984: 1e212800     	fadd	s0, s0, s1
     988: bc2d7940     	str	s0, [x10, x13, lsl #2]
     98c: 910005ad     	add	x13, x13, #0x1
     990: eb1a01bf     	cmp	x13, x26
     994: 54ffff4b     	b.lt	0x97c <bli_sgemm_full_ref+0x51c>
     998: 17ffffcf     	b	0x8d4 <bli_sgemm_full_ref+0x474>
     99c: aa0603ea     	mov	x10, x6
     9a0: aa1c03eb     	mov	x11, x28
     9a4: 14000006     	b	0x9bc <bli_sgemm_full_ref+0x55c>
     9a8: 91000529     	add	x9, x9, #0x1
     9ac: 9100116b     	add	x11, x11, #0x4
     9b0: 9100114a     	add	x10, x10, #0x4
     9b4: f100213f     	cmp	x9, #0x8
     9b8: 54fff4e0     	b.eq	0x854 <bli_sgemm_full_ref+0x3f4>
     9bc: f100073f     	cmp	x25, #0x1
     9c0: 54ffff4b     	b.lt	0x9a8 <bli_sgemm_full_ref+0x548>
     9c4: f1000b7f     	cmp	x27, #0x2
     9c8: aa1803ec     	mov	x12, x24
     9cc: aa0b03ed     	mov	x13, x11
     9d0: 54000062     	b.hs	0x9dc <bli_sgemm_full_ref+0x57c>
     9d4: aa1f03ed     	mov	x13, xzr
     9d8: 14000007     	b	0x9f4 <bli_sgemm_full_ref+0x594>
     9dc: f100098c     	subs	x12, x12, #0x2
     9e0: b81e01bf     	stur	wzr, [x13, #-0x20]
     9e4: b80405bf     	str	wzr, [x13], #0x40
     9e8: 54ffffa1     	b.ne	0x9dc <bli_sgemm_full_ref+0x57c>
     9ec: aa0303ed     	mov	x13, x3
     9f0: b4fffdc2     	cbz	x2, 0x9a8 <bli_sgemm_full_ref+0x548>
     9f4: 8b0d154c     	add	x12, x10, x13, lsl #5
     9f8: cb0d024d     	sub	x13, x18, x13
     9fc: f10005ad     	subs	x13, x13, #0x1
     a00: b802059f     	str	wzr, [x12], #0x20
     a04: 54ffffc1     	b.ne	0x9fc <bli_sgemm_full_ref+0x59c>
     a08: 17ffffe8     	b	0x9a8 <bli_sgemm_full_ref+0x548>
     a0c: f100073f     	cmp	x25, #0x1
     a10: 54fff2ab     	b.lt	0x864 <bli_sgemm_full_ref+0x404>
     a14: f94093fc     	ldr	x28, [sp, #0x120]
     a18: f94067f7     	ldr	x23, [sp, #0xc8]
     a1c: 910c13f3     	add	x19, sp, #0x304
     a20: 1400000a     	b	0xa48 <bli_sgemm_full_ref+0x5e8>
     a24: a956a3e2     	ldp	x2, x8, [sp, #0x168]
     a28: 2a1f03e1     	mov	w1, wzr
     a2c: 8b080260     	add	x0, x19, x8
     a30: 94000000     	bl	0xa30 <bli_sgemm_full_ref+0x5d0>
     a34: f940bfe8     	ldr	x8, [sp, #0x178]
     a38: f100079c     	subs	x28, x28, #0x1
     a3c: 9100c273     	add	x19, x19, #0x30
     a40: 8b0802f7     	add	x23, x23, x8
     a44: 54fff100     	b.eq	0x864 <bli_sgemm_full_ref+0x404>
     a48: f100075f     	cmp	x26, #0x1
     a4c: 54fffecb     	b.lt	0xa24 <bli_sgemm_full_ref+0x5c4>
     a50: f940b3e2     	ldr	x2, [sp, #0x160]
     a54: aa1303e0     	mov	x0, x19
     a58: aa1703e1     	mov	x1, x23
     a5c: 94000000     	bl	0xa5c <bli_sgemm_full_ref+0x5fc>
     a60: f1002f5f     	cmp	x26, #0xb
     a64: 54fffe0d     	b.le	0xa24 <bli_sgemm_full_ref+0x5c4>
     a68: 17fffff3     	b	0xa34 <bli_sgemm_full_ref+0x5d4>
     a6c: 914017ff     	add	sp, sp, #0x5, lsl #12   // =0x5000
     a70: 910c43ff     	add	sp, sp, #0x310
     a74: a9454ff4     	ldp	x20, x19, [sp, #0x50]
     a78: a94457f6     	ldp	x22, x21, [sp, #0x40]
     a7c: a9435ff8     	ldp	x24, x23, [sp, #0x30]
     a80: a94267fa     	ldp	x26, x25, [sp, #0x20]
     a84: a9416ffc     	ldp	x28, x27, [sp, #0x10]
     a88: a8c67bfd     	ldp	x29, x30, [sp], #0x60
     a8c: d65f03c0     	ret
