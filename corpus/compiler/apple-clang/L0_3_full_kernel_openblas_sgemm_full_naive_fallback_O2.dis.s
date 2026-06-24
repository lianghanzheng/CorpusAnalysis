
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive_openblas_fallback>:
       0: f100041f     	cmp	x0, #0x1
       4: 54000a0b     	b.lt	0x144 <sgemm_full_naive_openblas_fallback+0x144>
       8: a9bf4ff4     	stp	x20, x19, [sp, #-0x10]!
       c: f1001c5f     	cmp	x2, #0x7
      10: f9400be9     	ldr	x9, [sp, #0x10]
      14: d37ef4ca     	lsl	x10, x6, #2
      18: fa418880     	ccmp	x4, #0x1, #0x0, hi
      1c: d37ef48b     	lsl	x11, x4, #2
      20: aa1f03e8     	mov	x8, xzr
      24: 1a9f17ec     	cset	w12, eq
      28: 927dec4d     	and	x13, x2, #0x7ffffffffffffff8
      2c: 9100406e     	add	x14, x3, #0x10
      30: 910040af     	add	x15, x5, #0x10
      34: 14000006     	b	0x4c <sgemm_full_naive_openblas_fallback+0x4c>
      38: 91000508     	add	x8, x8, #0x1
      3c: 910011ce     	add	x14, x14, #0x4
      40: 91001063     	add	x3, x3, #0x4
      44: eb00011f     	cmp	x8, x0
      48: 540007c0     	b.eq	0x140 <sgemm_full_naive_openblas_fallback+0x140>
      4c: f100043f     	cmp	x1, #0x1
      50: 54ffff4b     	b.lt	0x38 <sgemm_full_naive_openblas_fallback+0x38>
      54: 8b0808f1     	add	x17, x7, x8, lsl #2
      58: aa1f03f0     	mov	x16, xzr
      5c: aa0503f2     	mov	x18, x5
      60: aa0f03e4     	mov	x4, x15
      64: 1400000b     	b	0x90 <sgemm_full_naive_openblas_fallback+0x90>
      68: 9b097e06     	mul	x6, x16, x9
      6c: 1e200842     	fmul	s2, s2, s0
      70: 91000610     	add	x16, x16, #0x1
      74: eb01021f     	cmp	x16, x1
      78: 8b0a0084     	add	x4, x4, x10
      7c: 8b0a0252     	add	x18, x18, x10
      80: bc667a23     	ldr	s3, [x17, x6, lsl #2]
      84: 1f010862     	fmadd	s2, s3, s1, s2
      88: bc267a22     	str	s2, [x17, x6, lsl #2]
      8c: 54fffd60     	b.eq	0x38 <sgemm_full_naive_openblas_fallback+0x38>
      90: 2f00e402     	movi	d2, #0000000000000000
      94: f100045f     	cmp	x2, #0x1
      98: 54fffe8b     	b.lt	0x68 <sgemm_full_naive_openblas_fallback+0x68>
      9c: 340003cc     	cbz	w12, 0x114 <sgemm_full_naive_openblas_fallback+0x114>
      a0: aa0d03e6     	mov	x6, x13
      a4: aa0403f3     	mov	x19, x4
      a8: aa0e03f4     	mov	x20, x14
      ac: ad7f9a63     	ldp	q3, q6, [x19, #-0x10]
      b0: f10020c6     	subs	x6, x6, #0x8
      b4: ad7f9684     	ldp	q4, q5, [x20, #-0x10]
      b8: 91008294     	add	x20, x20, #0x20
      bc: 91008273     	add	x19, x19, #0x20
      c0: 6e23dc83     	fmul	v3.4s, v4.4s, v3.4s
      c4: 5e0c0464     	mov	s4, v3.s[1]
      c8: 1e232842     	fadd	s2, s2, s3
      cc: 5e140467     	mov	s7, v3.s[2]
      d0: 5e1c0463     	mov	s3, v3.s[3]
      d4: 1e242842     	fadd	s2, s2, s4
      d8: 6e26dca4     	fmul	v4.4s, v5.4s, v6.4s
      dc: 1e272842     	fadd	s2, s2, s7
      e0: 5e140485     	mov	s5, v4.s[2]
      e4: 1e232842     	fadd	s2, s2, s3
      e8: 5e0c0483     	mov	s3, v4.s[1]
      ec: 1e242842     	fadd	s2, s2, s4
      f0: 1e232842     	fadd	s2, s2, s3
      f4: 5e1c0483     	mov	s3, v4.s[3]
      f8: 1e252842     	fadd	s2, s2, s5
      fc: 1e232842     	fadd	s2, s2, s3
     100: 54fffd61     	b.ne	0xac <sgemm_full_naive_openblas_fallback+0xac>
     104: eb0201bf     	cmp	x13, x2
     108: aa0d03f4     	mov	x20, x13
     10c: 54fffae0     	b.eq	0x68 <sgemm_full_naive_openblas_fallback+0x68>
     110: 14000002     	b	0x118 <sgemm_full_naive_openblas_fallback+0x118>
     114: aa1f03f4     	mov	x20, xzr
     118: 9b140d66     	madd	x6, x11, x20, x3
     11c: 8b140a53     	add	x19, x18, x20, lsl #2
     120: cb140054     	sub	x20, x2, x20
     124: bd4000c3     	ldr	s3, [x6]
     128: bc404664     	ldr	s4, [x19], #0x4
     12c: f1000694     	subs	x20, x20, #0x1
     130: 8b0b00c6     	add	x6, x6, x11
     134: 1f040862     	fmadd	s2, s3, s4, s2
     138: 54ffff61     	b.ne	0x124 <sgemm_full_naive_openblas_fallback+0x124>
     13c: 17ffffcb     	b	0x68 <sgemm_full_naive_openblas_fallback+0x68>
     140: a8c14ff4     	ldp	x20, x19, [sp], #0x10
     144: 2a1f03e0     	mov	w0, wzr
     148: d65f03c0     	ret
