
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_6x16_varK>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400090b     	b.lt	0x124 <sgemm_micro_6x16_varK+0x124>
       8: 6dbc3bef     	stp	d15, d14, [sp, #-0x40]!
       c: 6d0133ed     	stp	d13, d12, [sp, #0x10]
      10: 6d022beb     	stp	d11, d10, [sp, #0x20]
      14: 6d0323e9     	stp	d9, d8, [sp, #0x30]
      18: 6f00e400     	movi	v0.2d, #0000000000000000
      1c: 6f00e401     	movi	v1.2d, #0000000000000000
      20: 2a0003e8     	mov	w8, w0
      24: 6f00e402     	movi	v2.2d, #0000000000000000
      28: 6f00e403     	movi	v3.2d, #0000000000000000
      2c: 91008049     	add	x9, x2, #0x20
      30: 6f00e404     	movi	v4.2d, #0000000000000000
      34: 6f00e405     	movi	v5.2d, #0000000000000000
      38: 9100302a     	add	x10, x1, #0xc
      3c: 6f00e406     	movi	v6.2d, #0000000000000000
      40: 6f00e407     	movi	v7.2d, #0000000000000000
      44: 6f00e410     	movi	v16.2d, #0000000000000000
      48: 6f00e411     	movi	v17.2d, #0000000000000000
      4c: 6f00e412     	movi	v18.2d, #0000000000000000
      50: 6f00e413     	movi	v19.2d, #0000000000000000
      54: 6f00e414     	movi	v20.2d, #0000000000000000
      58: 6f00e415     	movi	v21.2d, #0000000000000000
      5c: 6f00e416     	movi	v22.2d, #0000000000000000
      60: 6f00e417     	movi	v23.2d, #0000000000000000
      64: 6f00e418     	movi	v24.2d, #0000000000000000
      68: 6f00e419     	movi	v25.2d, #0000000000000000
      6c: 6f00e41a     	movi	v26.2d, #0000000000000000
      70: 6f00e41b     	movi	v27.2d, #0000000000000000
      74: 6f00e41c     	movi	v28.2d, #0000000000000000
      78: 6f00e41d     	movi	v29.2d, #0000000000000000
      7c: 6f00e41e     	movi	v30.2d, #0000000000000000
      80: 6f00e41f     	movi	v31.2d, #0000000000000000
      84: aa0a03eb     	mov	x11, x10
      88: 2d7ea548     	ldp	s8, s9, [x10, #-0xc]
      8c: bc5fc14a     	ldur	s10, [x10, #-0x4]
      90: 4ddfc96b     	ld1r	{ v11.4s }, [x11], #4
      94: ad7f352c     	ldp	q12, q13, [x9, #-0x20]
      98: f1000508     	subs	x8, x8, #0x1
      9c: acc23d2e     	ldp	q14, q15, [x9], #0x40
      a0: 4f881180     	fmla	v0.4s, v12.4s, v8.s[0]
      a4: 4f8811a1     	fmla	v1.4s, v13.4s, v8.s[0]
      a8: 4f8811c2     	fmla	v2.4s, v14.4s, v8.s[0]
      ac: 4f8811e3     	fmla	v3.4s, v15.4s, v8.s[0]
      b0: bd400168     	ldr	s8, [x11]
      b4: 4f891184     	fmla	v4.4s, v12.4s, v9.s[0]
      b8: 4f8911a5     	fmla	v5.4s, v13.4s, v9.s[0]
      bc: 4f8911c6     	fmla	v6.4s, v14.4s, v9.s[0]
      c0: 4f8911e7     	fmla	v7.4s, v15.4s, v9.s[0]
      c4: bd400949     	ldr	s9, [x10, #0x8]
      c8: 4f8a1190     	fmla	v16.4s, v12.4s, v10.s[0]
      cc: 4f8a11b1     	fmla	v17.4s, v13.4s, v10.s[0]
      d0: 9100614a     	add	x10, x10, #0x18
      d4: 4f8a11d2     	fmla	v18.4s, v14.4s, v10.s[0]
      d8: 4f8a11f3     	fmla	v19.4s, v15.4s, v10.s[0]
      dc: 4e2bcd94     	fmla	v20.4s, v12.4s, v11.4s
      e0: 4e2bcdb5     	fmla	v21.4s, v13.4s, v11.4s
      e4: 4e2bcdd6     	fmla	v22.4s, v14.4s, v11.4s
      e8: 4e2bcdf7     	fmla	v23.4s, v15.4s, v11.4s
      ec: 4f881198     	fmla	v24.4s, v12.4s, v8.s[0]
      f0: 4f8811b9     	fmla	v25.4s, v13.4s, v8.s[0]
      f4: 4f8811da     	fmla	v26.4s, v14.4s, v8.s[0]
      f8: 4f8811fb     	fmla	v27.4s, v15.4s, v8.s[0]
      fc: 4f89119c     	fmla	v28.4s, v12.4s, v9.s[0]
     100: 4f8911bd     	fmla	v29.4s, v13.4s, v9.s[0]
     104: 4f8911de     	fmla	v30.4s, v14.4s, v9.s[0]
     108: 4f8911ff     	fmla	v31.4s, v15.4s, v9.s[0]
     10c: 54fffbc1     	b.ne	0x84 <sgemm_micro_6x16_varK+0x84>
     110: 6d4323e9     	ldp	d9, d8, [sp, #0x30]
     114: 6d422beb     	ldp	d11, d10, [sp, #0x20]
     118: 6d4133ed     	ldp	d13, d12, [sp, #0x10]
     11c: 6cc43bef     	ldp	d15, d14, [sp], #0x40
     120: 14000019     	b	0x184 <sgemm_micro_6x16_varK+0x184>
     124: 6f00e400     	movi	v0.2d, #0000000000000000
     128: 6f00e401     	movi	v1.2d, #0000000000000000
     12c: 6f00e402     	movi	v2.2d, #0000000000000000
     130: 6f00e403     	movi	v3.2d, #0000000000000000
     134: 6f00e404     	movi	v4.2d, #0000000000000000
     138: 6f00e405     	movi	v5.2d, #0000000000000000
     13c: 6f00e406     	movi	v6.2d, #0000000000000000
     140: 6f00e407     	movi	v7.2d, #0000000000000000
     144: 6f00e410     	movi	v16.2d, #0000000000000000
     148: 6f00e411     	movi	v17.2d, #0000000000000000
     14c: 6f00e412     	movi	v18.2d, #0000000000000000
     150: 6f00e413     	movi	v19.2d, #0000000000000000
     154: 6f00e414     	movi	v20.2d, #0000000000000000
     158: 6f00e415     	movi	v21.2d, #0000000000000000
     15c: 6f00e416     	movi	v22.2d, #0000000000000000
     160: 6f00e417     	movi	v23.2d, #0000000000000000
     164: 6f00e418     	movi	v24.2d, #0000000000000000
     168: 6f00e419     	movi	v25.2d, #0000000000000000
     16c: 6f00e41a     	movi	v26.2d, #0000000000000000
     170: 6f00e41b     	movi	v27.2d, #0000000000000000
     174: 6f00e41c     	movi	v28.2d, #0000000000000000
     178: 6f00e41d     	movi	v29.2d, #0000000000000000
     17c: 6f00e41e     	movi	v30.2d, #0000000000000000
     180: 6f00e41f     	movi	v31.2d, #0000000000000000
     184: ad000460     	stp	q0, q1, [x3]
     188: ad010c62     	stp	q2, q3, [x3, #0x20]
     18c: ad021464     	stp	q4, q5, [x3, #0x40]
     190: ad031c66     	stp	q6, q7, [x3, #0x60]
     194: ad044470     	stp	q16, q17, [x3, #0x80]
     198: ad054c72     	stp	q18, q19, [x3, #0xa0]
     19c: ad065474     	stp	q20, q21, [x3, #0xc0]
     1a0: ad075c76     	stp	q22, q23, [x3, #0xe0]
     1a4: ad086478     	stp	q24, q25, [x3, #0x100]
     1a8: ad096c7a     	stp	q26, q27, [x3, #0x120]
     1ac: ad0a747c     	stp	q28, q29, [x3, #0x140]
     1b0: ad0b7c7e     	stp	q30, q31, [x3, #0x160]
     1b4: d65f03c0     	ret
