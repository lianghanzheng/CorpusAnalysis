
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_6x16_constK8>:
       0: 6dbc3bef     	stp	d15, d14, [sp, #-0x40]!
       4: 6d0133ed     	stp	d13, d12, [sp, #0x10]
       8: 6d022beb     	stp	d11, d10, [sp, #0x20]
       c: 6d0323e9     	stp	d9, d8, [sp, #0x30]
      10: 6f00e400     	movi	v0.2d, #0000000000000000
      14: 6f00e401     	movi	v1.2d, #0000000000000000
      18: 91003008     	add	x8, x0, #0xc
      1c: 6f00e402     	movi	v2.2d, #0000000000000000
      20: 6f00e403     	movi	v3.2d, #0000000000000000
      24: 91008029     	add	x9, x1, #0x20
      28: 6f00e404     	movi	v4.2d, #0000000000000000
      2c: 6f00e405     	movi	v5.2d, #0000000000000000
      30: 5280010a     	mov	w10, #0x8               // =8
      34: 6f00e406     	movi	v6.2d, #0000000000000000
      38: 6f00e407     	movi	v7.2d, #0000000000000000
      3c: 6f00e410     	movi	v16.2d, #0000000000000000
      40: 6f00e411     	movi	v17.2d, #0000000000000000
      44: 6f00e412     	movi	v18.2d, #0000000000000000
      48: 6f00e413     	movi	v19.2d, #0000000000000000
      4c: 6f00e414     	movi	v20.2d, #0000000000000000
      50: 6f00e415     	movi	v21.2d, #0000000000000000
      54: 6f00e416     	movi	v22.2d, #0000000000000000
      58: 6f00e417     	movi	v23.2d, #0000000000000000
      5c: 6f00e418     	movi	v24.2d, #0000000000000000
      60: 6f00e419     	movi	v25.2d, #0000000000000000
      64: 6f00e41a     	movi	v26.2d, #0000000000000000
      68: 6f00e41b     	movi	v27.2d, #0000000000000000
      6c: 6f00e41c     	movi	v28.2d, #0000000000000000
      70: 6f00e41d     	movi	v29.2d, #0000000000000000
      74: 6f00e41e     	movi	v30.2d, #0000000000000000
      78: 6f00e41f     	movi	v31.2d, #0000000000000000
      7c: aa0803eb     	mov	x11, x8
      80: 2d7ea508     	ldp	s8, s9, [x8, #-0xc]
      84: bc5fc10a     	ldur	s10, [x8, #-0x4]
      88: 4ddfc96b     	ld1r	{ v11.4s }, [x11], #4
      8c: ad7f352c     	ldp	q12, q13, [x9, #-0x20]
      90: f100054a     	subs	x10, x10, #0x1
      94: acc23d2e     	ldp	q14, q15, [x9], #0x40
      98: 4f881180     	fmla	v0.4s, v12.4s, v8.s[0]
      9c: 4f8811a1     	fmla	v1.4s, v13.4s, v8.s[0]
      a0: 4f8811c2     	fmla	v2.4s, v14.4s, v8.s[0]
      a4: 4f8811e3     	fmla	v3.4s, v15.4s, v8.s[0]
      a8: bd400168     	ldr	s8, [x11]
      ac: 4f891184     	fmla	v4.4s, v12.4s, v9.s[0]
      b0: 4f8911a5     	fmla	v5.4s, v13.4s, v9.s[0]
      b4: 4f8911c6     	fmla	v6.4s, v14.4s, v9.s[0]
      b8: 4f8911e7     	fmla	v7.4s, v15.4s, v9.s[0]
      bc: bd400909     	ldr	s9, [x8, #0x8]
      c0: 4f8a1190     	fmla	v16.4s, v12.4s, v10.s[0]
      c4: 4f8a11b1     	fmla	v17.4s, v13.4s, v10.s[0]
      c8: 91006108     	add	x8, x8, #0x18
      cc: 4f8a11d2     	fmla	v18.4s, v14.4s, v10.s[0]
      d0: 4f8a11f3     	fmla	v19.4s, v15.4s, v10.s[0]
      d4: 4e2bcd94     	fmla	v20.4s, v12.4s, v11.4s
      d8: 4e2bcdb5     	fmla	v21.4s, v13.4s, v11.4s
      dc: 4e2bcdd6     	fmla	v22.4s, v14.4s, v11.4s
      e0: 4e2bcdf7     	fmla	v23.4s, v15.4s, v11.4s
      e4: 4f881198     	fmla	v24.4s, v12.4s, v8.s[0]
      e8: 4f8811b9     	fmla	v25.4s, v13.4s, v8.s[0]
      ec: 4f8811da     	fmla	v26.4s, v14.4s, v8.s[0]
      f0: 4f8811fb     	fmla	v27.4s, v15.4s, v8.s[0]
      f4: 4f89119c     	fmla	v28.4s, v12.4s, v9.s[0]
      f8: 4f8911bd     	fmla	v29.4s, v13.4s, v9.s[0]
      fc: 4f8911de     	fmla	v30.4s, v14.4s, v9.s[0]
     100: 4f8911ff     	fmla	v31.4s, v15.4s, v9.s[0]
     104: 54fffbc1     	b.ne	0x7c <sgemm_micro_6x16_constK8+0x7c>
     108: 6d4323e9     	ldp	d9, d8, [sp, #0x30]
     10c: ad000440     	stp	q0, q1, [x2]
     110: 6d422beb     	ldp	d11, d10, [sp, #0x20]
     114: ad010c42     	stp	q2, q3, [x2, #0x20]
     118: ad021444     	stp	q4, q5, [x2, #0x40]
     11c: 6d4133ed     	ldp	d13, d12, [sp, #0x10]
     120: ad031c46     	stp	q6, q7, [x2, #0x60]
     124: ad044450     	stp	q16, q17, [x2, #0x80]
     128: ad054c52     	stp	q18, q19, [x2, #0xa0]
     12c: ad065454     	stp	q20, q21, [x2, #0xc0]
     130: ad075c56     	stp	q22, q23, [x2, #0xe0]
     134: ad086458     	stp	q24, q25, [x2, #0x100]
     138: ad096c5a     	stp	q26, q27, [x2, #0x120]
     13c: ad0a745c     	stp	q28, q29, [x2, #0x140]
     140: ad0b7c5e     	stp	q30, q31, [x2, #0x160]
     144: 6cc43bef     	ldp	d15, d14, [sp], #0x40
     148: d65f03c0     	ret
