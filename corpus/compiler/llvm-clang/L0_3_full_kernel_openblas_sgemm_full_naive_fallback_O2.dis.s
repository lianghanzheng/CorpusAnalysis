
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive_openblas_fallback>:
       0: f100041f     	cmp	x0, #0x1
       4: 540009eb     	b.lt	0x140 <sgemm_full_naive_openblas_fallback+0x140>
       8: f81f0ff3     	str	x19, [sp, #-0x10]!
       c: f1001c5f     	cmp	x2, #0x7
      10: f9400be9     	ldr	x9, [sp, #0x10]
      14: d37ef4ca     	lsl	x10, x6, #2
      18: fa418880     	ccmp	x4, #0x1, #0x0, hi
      1c: d37ef48b     	lsl	x11, x4, #2
      20: aa1f03e8     	mov	x8, xzr
      24: 1a9f17ec     	cset	w12, eq
      28: 927dec4d     	and	x13, x2, #0x7ffffffffffffff8
      2c: 9100406e     	add	x14, x3, #0x10
      30: 14000006     	b	0x48 <sgemm_full_naive_openblas_fallback+0x48>
      34: 91000508     	add	x8, x8, #0x1
      38: 910011ce     	add	x14, x14, #0x4
      3c: 91001063     	add	x3, x3, #0x4
      40: eb00011f     	cmp	x8, x0
      44: 540007c0     	b.eq	0x13c <sgemm_full_naive_openblas_fallback+0x13c>
      48: f100043f     	cmp	x1, #0x1
      4c: 54ffff4b     	b.lt	0x34 <sgemm_full_naive_openblas_fallback+0x34>
      50: 8b0808f0     	add	x16, x7, x8, lsl #2
      54: aa1f03ef     	mov	x15, xzr
      58: aa0503f1     	mov	x17, x5
      5c: 910040b2     	add	x18, x5, #0x10
      60: 1400000b     	b	0x8c <sgemm_full_naive_openblas_fallback+0x8c>
      64: 9b097de4     	mul	x4, x15, x9
      68: 1e220802     	fmul	s2, s0, s2
      6c: 910005ef     	add	x15, x15, #0x1
      70: eb0101ff     	cmp	x15, x1
      74: 8b0a0252     	add	x18, x18, x10
      78: 8b0a0231     	add	x17, x17, x10
      7c: bc647a03     	ldr	s3, [x16, x4, lsl #2]
      80: 1f010862     	fmadd	s2, s3, s1, s2
      84: bc247a02     	str	s2, [x16, x4, lsl #2]
      88: 54fffd60     	b.eq	0x34 <sgemm_full_naive_openblas_fallback+0x34>
      8c: 2f00e402     	movi	d2, #0000000000000000
      90: f100045f     	cmp	x2, #0x1
      94: 54fffe8b     	b.lt	0x64 <sgemm_full_naive_openblas_fallback+0x64>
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
     108: 54fffae0     	b.eq	0x64 <sgemm_full_naive_openblas_fallback+0x64>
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
     138: 17ffffcb     	b	0x64 <sgemm_full_naive_openblas_fallback+0x64>
     13c: f84107f3     	ldr	x19, [sp], #0x10
     140: 2a1f03e0     	mov	w0, wzr
     144: d65f03c0     	ret
