
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive_openblas_fallback>:
       0: f100041f     	cmp	x0, #0x1
       4: 54000f2b     	b.lt	0x1e8 <sgemm_full_naive_openblas_fallback+0x1e8>
       8: f100043f     	cmp	x1, #0x1
       c: 54000eeb     	b.lt	0x1e8 <sgemm_full_naive_openblas_fallback+0x1e8>
      10: f81f0ff3     	str	x19, [sp, #-0x10]!
      14: f9400be8     	ldr	x8, [sp, #0x10]
      18: f100005f     	cmp	x2, #0x0
      1c: 5400090d     	b.le	0x13c <sgemm_full_naive_openblas_fallback+0x13c>
      20: f1001c5f     	cmp	x2, #0x7
      24: d37ef4ca     	lsl	x10, x6, #2
      28: d37ef48b     	lsl	x11, x4, #2
      2c: fa418880     	ccmp	x4, #0x1, #0x0, hi
      30: aa1f03e9     	mov	x9, xzr
      34: 927dec4d     	and	x13, x2, #0x7ffffffffffffff8
      38: 1a9f17ec     	cset	w12, eq
      3c: 9100406e     	add	x14, x3, #0x10
      40: 14000006     	b	0x58 <sgemm_full_naive_openblas_fallback+0x58>
      44: 91000529     	add	x9, x9, #0x1
      48: 910011ce     	add	x14, x14, #0x4
      4c: 91001063     	add	x3, x3, #0x4
      50: eb00013f     	cmp	x9, x0
      54: 54000c80     	b.eq	0x1e4 <sgemm_full_naive_openblas_fallback+0x1e4>
      58: 8b0908f0     	add	x16, x7, x9, lsl #2
      5c: aa1f03ef     	mov	x15, xzr
      60: aa0503f1     	mov	x17, x5
      64: 910040b2     	add	x18, x5, #0x10
      68: 1400000b     	b	0x94 <sgemm_full_naive_openblas_fallback+0x94>
      6c: 9b087de4     	mul	x4, x15, x8
      70: 1e220802     	fmul	s2, s0, s2
      74: 910005ef     	add	x15, x15, #0x1
      78: eb0101ff     	cmp	x15, x1
      7c: 8b0a0252     	add	x18, x18, x10
      80: 8b0a0231     	add	x17, x17, x10
      84: bc647a03     	ldr	s3, [x16, x4, lsl #2]
      88: 1f010862     	fmadd	s2, s3, s1, s2
      8c: bc247a02     	str	s2, [x16, x4, lsl #2]
      90: 54fffda0     	b.eq	0x44 <sgemm_full_naive_openblas_fallback+0x44>
      94: 2f00e402     	movi	d2, #0000000000000000
      98: 340003cc     	cbz	w12, 0x110 <sgemm_full_naive_openblas_fallback+0x110>
      9c: aa0e03e4     	mov	x4, x14
      a0: aa1203e6     	mov	x6, x18
      a4: 927dec53     	and	x19, x2, #0x7ffffffffffffff8
      a8: ad7f98c3     	ldp	q3, q6, [x6, #-0x10]
      ac: f1002273     	subs	x19, x19, #0x8
      b0: ad7f9484     	ldp	q4, q5, [x4, #-0x10]
      b4: 910080c6     	add	x6, x6, #0x20
      b8: 91008084     	add	x4, x4, #0x20
      bc: 6e23dc83     	fmul	v3.4s, v4.4s, v3.4s
      c0: 5e0c0464     	mov	s4, v3.s[1]
      c4: 1e232842     	fadd	s2, s2, s3
      c8: 5e140467     	mov	s7, v3.s[2]
      cc: 5e1c0463     	mov	s3, v3.s[3]
      d0: 1e242842     	fadd	s2, s2, s4
      d4: 6e26dca4     	fmul	v4.4s, v5.4s, v6.4s
      d8: 1e272842     	fadd	s2, s2, s7
      dc: 5e140485     	mov	s5, v4.s[2]
      e0: 1e232842     	fadd	s2, s2, s3
      e4: 5e0c0483     	mov	s3, v4.s[1]
      e8: 1e242842     	fadd	s2, s2, s4
      ec: 1e232842     	fadd	s2, s2, s3
      f0: 5e1c0483     	mov	s3, v4.s[3]
      f4: 1e252842     	fadd	s2, s2, s5
      f8: 1e232842     	fadd	s2, s2, s3
      fc: 54fffd61     	b.ne	0xa8 <sgemm_full_naive_openblas_fallback+0xa8>
     100: eb0d005f     	cmp	x2, x13
     104: 927dec53     	and	x19, x2, #0x7ffffffffffffff8
     108: 54fffb20     	b.eq	0x6c <sgemm_full_naive_openblas_fallback+0x6c>
     10c: 14000002     	b	0x114 <sgemm_full_naive_openblas_fallback+0x114>
     110: aa1f03f3     	mov	x19, xzr
     114: 9b130d64     	madd	x4, x11, x19, x3
     118: 8b130a26     	add	x6, x17, x19, lsl #2
     11c: cb130053     	sub	x19, x2, x19
     120: bd400083     	ldr	s3, [x4]
     124: bc4044c4     	ldr	s4, [x6], #0x4
     128: f1000673     	subs	x19, x19, #0x1
     12c: 8b0b0084     	add	x4, x4, x11
     130: 1f040862     	fmadd	s2, s3, s4, s2
     134: 54ffff61     	b.ne	0x120 <sgemm_full_naive_openblas_fallback+0x120>
     138: 17ffffcd     	b	0x6c <sgemm_full_naive_openblas_fallback+0x6c>
     13c: 2f00e402     	movi	d2, #0000000000000000
     140: f1001c3f     	cmp	x1, #0x7
     144: aa1f03e9     	mov	x9, xzr
     148: fa418900     	ccmp	x8, #0x1, #0x0, hi
     14c: d37ef508     	lsl	x8, x8, #2
     150: 927dec2b     	and	x11, x1, #0x7ffffffffffffff8
     154: 1a9f17ea     	cset	w10, eq
     158: 910040ec     	add	x12, x7, #0x10
     15c: 1e220800     	fmul	s0, s0, s2
     160: 4e040402     	dup	v2.4s, v0.s[0]
     164: 14000006     	b	0x17c <sgemm_full_naive_openblas_fallback+0x17c>
     168: 91000529     	add	x9, x9, #0x1
     16c: 9100118c     	add	x12, x12, #0x4
     170: 910010e7     	add	x7, x7, #0x4
     174: eb00013f     	cmp	x9, x0
     178: 54000360     	b.eq	0x1e4 <sgemm_full_naive_openblas_fallback+0x1e4>
     17c: 3400020a     	cbz	w10, 0x1bc <sgemm_full_naive_openblas_fallback+0x1bc>
     180: aa0c03ed     	mov	x13, x12
     184: 927dec2e     	and	x14, x1, #0x7ffffffffffffff8
     188: ad7f91a3     	ldp	q3, q4, [x13, #-0x10]
     18c: 4ea21c45     	mov	v5.16b, v2.16b
     190: 4ea21c46     	mov	v6.16b, v2.16b
     194: f10021ce     	subs	x14, x14, #0x8
     198: 4f811065     	fmla	v5.4s, v3.4s, v1.s[0]
     19c: 4f811086     	fmla	v6.4s, v4.4s, v1.s[0]
     1a0: ad3f99a5     	stp	q5, q6, [x13, #-0x10]
     1a4: 910081ad     	add	x13, x13, #0x20
     1a8: 54ffff01     	b.ne	0x188 <sgemm_full_naive_openblas_fallback+0x188>
     1ac: eb0b003f     	cmp	x1, x11
     1b0: 927dec2e     	and	x14, x1, #0x7ffffffffffffff8
     1b4: 54fffda0     	b.eq	0x168 <sgemm_full_naive_openblas_fallback+0x168>
     1b8: 14000002     	b	0x1c0 <sgemm_full_naive_openblas_fallback+0x1c0>
     1bc: aa1f03ee     	mov	x14, xzr
     1c0: 9b0e1d0d     	madd	x13, x8, x14, x7
     1c4: cb0e002e     	sub	x14, x1, x14
     1c8: bd4001a3     	ldr	s3, [x13]
     1cc: f10005ce     	subs	x14, x14, #0x1
     1d0: 1f010063     	fmadd	s3, s3, s1, s0
     1d4: bd0001a3     	str	s3, [x13]
     1d8: 8b0801ad     	add	x13, x13, x8
     1dc: 54ffff61     	b.ne	0x1c8 <sgemm_full_naive_openblas_fallback+0x1c8>
     1e0: 17ffffe2     	b	0x168 <sgemm_full_naive_openblas_fallback+0x168>
     1e4: f84107f3     	ldr	x19, [sp], #0x10
     1e8: 2a1f03e0     	mov	w0, wzr
     1ec: d65f03c0     	ret
