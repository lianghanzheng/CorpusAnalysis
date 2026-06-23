
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400158b     	b.lt	0x2b4 <sgemm_full_naive+0x2b4>
       8: 7100043f     	cmp	w1, #0x1
       c: 5400154b     	b.lt	0x2b4 <sgemm_full_naive+0x2b4>
      10: 7100005f     	cmp	w2, #0x0
      14: 2a0103e9     	mov	w9, w1
      18: 540007ed     	b.le	0x114 <sgemm_full_naive+0x114>
      1c: 71001c5f     	cmp	w2, #0x7
      20: 2a0203ea     	mov	w10, w2
      24: 2a0003e8     	mov	w8, w0
      28: 54000808     	b.hi	0x128 <sgemm_full_naive+0x128>
      2c: 5280030c     	mov	w12, #0x18              // =24
      30: 5280028d     	mov	w13, #0x14              // =20
      34: 5280018f     	mov	w15, #0xc               // =12
      38: 9bac112c     	umaddl	x12, w9, w12, x4
      3c: d37ef52e     	lsl	x14, x9, #2
      40: 8b091090     	add	x16, x4, x9, lsl #4
      44: 9bad112d     	umaddl	x13, w9, w13, x4
      48: aa1f03eb     	mov	x11, xzr
      4c: 9baf112f     	umaddl	x15, w9, w15, x4
      50: 8b090c89     	add	x9, x4, x9, lsl #3
      54: 8b0e0091     	add	x17, x4, x14
      58: 14000005     	b	0x6c <sgemm_full_naive+0x6c>
      5c: 9100056b     	add	x11, x11, #0x1
      60: 8b0e00a5     	add	x5, x5, x14
      64: eb08017f     	cmp	x11, x8
      68: 54001260     	b.eq	0x2b4 <sgemm_full_naive+0x2b4>
      6c: 9b0a7d72     	mul	x18, x11, x10
      70: aa1f03e0     	mov	x0, xzr
      74: 8b120872     	add	x18, x3, x18, lsl #2
      78: 14000005     	b	0x8c <sgemm_full_naive+0x8c>
      7c: bc2068a0     	str	s0, [x5, x0]
      80: 91001000     	add	x0, x0, #0x4
      84: eb0001df     	cmp	x14, x0
      88: 54fffea0     	b.eq	0x5c <sgemm_full_naive+0x5c>
      8c: bd400240     	ldr	s0, [x18]
      90: bc606881     	ldr	s1, [x4, x0]
      94: 7100045f     	cmp	w2, #0x1
      98: 1e200820     	fmul	s0, s1, s0
      9c: 54ffff00     	b.eq	0x7c <sgemm_full_naive+0x7c>
      a0: bd400641     	ldr	s1, [x18, #0x4]
      a4: bc606a22     	ldr	s2, [x17, x0]
      a8: 7100085f     	cmp	w2, #0x2
      ac: 1f010040     	fmadd	s0, s2, s1, s0
      b0: 54fffe60     	b.eq	0x7c <sgemm_full_naive+0x7c>
      b4: bd400a41     	ldr	s1, [x18, #0x8]
      b8: bc606922     	ldr	s2, [x9, x0]
      bc: 71000c5f     	cmp	w2, #0x3
      c0: 1f010040     	fmadd	s0, s2, s1, s0
      c4: 54fffdc0     	b.eq	0x7c <sgemm_full_naive+0x7c>
      c8: bd400e41     	ldr	s1, [x18, #0xc]
      cc: bc6069e2     	ldr	s2, [x15, x0]
      d0: 7100105f     	cmp	w2, #0x4
      d4: 1f010040     	fmadd	s0, s2, s1, s0
      d8: 54fffd20     	b.eq	0x7c <sgemm_full_naive+0x7c>
      dc: bd401241     	ldr	s1, [x18, #0x10]
      e0: bc606a02     	ldr	s2, [x16, x0]
      e4: 7100145f     	cmp	w2, #0x5
      e8: 1f010040     	fmadd	s0, s2, s1, s0
      ec: 54fffc80     	b.eq	0x7c <sgemm_full_naive+0x7c>
      f0: bd401641     	ldr	s1, [x18, #0x14]
      f4: bc6069a2     	ldr	s2, [x13, x0]
      f8: 7100185f     	cmp	w2, #0x6
      fc: 1f010040     	fmadd	s0, s2, s1, s0
     100: 54fffbe0     	b.eq	0x7c <sgemm_full_naive+0x7c>
     104: bd401a41     	ldr	s1, [x18, #0x18]
     108: bc606982     	ldr	s2, [x12, x0]
     10c: 1f010040     	fmadd	s0, s2, s1, s0
     110: 17ffffdb     	b	0x7c <sgemm_full_naive+0x7c>
     114: 9ba07d28     	umull	x8, w9, w0
     118: aa0503e0     	mov	x0, x5
     11c: 2a1f03e1     	mov	w1, wzr
     120: d37ef502     	lsl	x2, x8, #2
     124: 14000000     	b	0x124 <sgemm_full_naive+0x124>
     128: 7100043f     	cmp	w1, #0x1
     12c: 540003c1     	b.ne	0x1a4 <sgemm_full_naive+0x1a4>
     130: 927d6d4b     	and	x11, x10, #0x7ffffff8
     134: eb0b014c     	subs	x12, x10, x11
     138: 540006c1     	b.ne	0x210 <sgemm_full_naive+0x210>
     13c: d37ef54a     	lsl	x10, x10, #2
     140: 9100408d     	add	x13, x4, #0x10
     144: 9100406e     	add	x14, x3, #0x10
     148: 9b097d8f     	mul	x15, x12, x9
     14c: 6f00e400     	movi	v0.2d, #0000000000000000
     150: 6f00e401     	movi	v1.2d, #0000000000000000
     154: aa0e03f0     	mov	x16, x14
     158: aa0d03f1     	mov	x17, x13
     15c: aa0b03f2     	mov	x18, x11
     160: ad7f8e02     	ldp	q2, q3, [x16, #-0x10]
     164: f1002252     	subs	x18, x18, #0x8
     168: ad7f9624     	ldp	q4, q5, [x17, #-0x10]
     16c: 91008231     	add	x17, x17, #0x20
     170: 91008210     	add	x16, x16, #0x20
     174: 4e22cc80     	fmla	v0.4s, v4.4s, v2.4s
     178: 4e23cca1     	fmla	v1.4s, v5.4s, v3.4s
     17c: 54ffff21     	b.ne	0x160 <sgemm_full_naive+0x160>
     180: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
     184: 9100058c     	add	x12, x12, #0x1
     188: 8b0a01ce     	add	x14, x14, x10
     18c: eb08019f     	cmp	x12, x8
     190: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     194: 7e30d800     	faddp	s0, v0.2s
     198: bc2f78a0     	str	s0, [x5, x15, lsl #2]
     19c: 54fffd61     	b.ne	0x148 <sgemm_full_naive+0x148>
     1a0: 14000045     	b	0x2b4 <sgemm_full_naive+0x2b4>
     1a4: d37ef54b     	lsl	x11, x10, #2
     1a8: d37ef52c     	lsl	x12, x9, #2
     1ac: aa1f03ed     	mov	x13, xzr
     1b0: 9b097daf     	mul	x15, x13, x9
     1b4: aa1f03ee     	mov	x14, xzr
     1b8: aa0403f0     	mov	x16, x4
     1bc: 8b0f08af     	add	x15, x5, x15, lsl #2
     1c0: 2f00e400     	movi	d0, #0000000000000000
     1c4: aa0a03f1     	mov	x17, x10
     1c8: aa1003f2     	mov	x18, x16
     1cc: aa0303e0     	mov	x0, x3
     1d0: bc404401     	ldr	s1, [x0], #0x4
     1d4: bd400242     	ldr	s2, [x18]
     1d8: f1000631     	subs	x17, x17, #0x1
     1dc: 8b0c0252     	add	x18, x18, x12
     1e0: 1f010040     	fmadd	s0, s2, s1, s0
     1e4: 54ffff61     	b.ne	0x1d0 <sgemm_full_naive+0x1d0>
     1e8: bc2e79e0     	str	s0, [x15, x14, lsl #2]
     1ec: 910005ce     	add	x14, x14, #0x1
     1f0: 91001210     	add	x16, x16, #0x4
     1f4: eb0901df     	cmp	x14, x9
     1f8: 54fffe41     	b.ne	0x1c0 <sgemm_full_naive+0x1c0>
     1fc: 910005ad     	add	x13, x13, #0x1
     200: 8b0b0063     	add	x3, x3, x11
     204: eb0801bf     	cmp	x13, x8
     208: 54fffd41     	b.ne	0x1b0 <sgemm_full_naive+0x1b0>
     20c: 1400002a     	b	0x2b4 <sgemm_full_naive+0x2b4>
     210: d3437950     	ubfx	x16, x10, #3, #28
     214: d37ef54a     	lsl	x10, x10, #2
     218: d37ef52f     	lsl	x15, x9, #2
     21c: aa1f03ed     	mov	x13, xzr
     220: 91004091     	add	x17, x4, #0x10
     224: 91004072     	add	x18, x3, #0x10
     228: 9bb07d2e     	umull	x14, w9, w16
     22c: 8b101470     	add	x16, x3, x16, lsl #5
     230: 8b0e148e     	add	x14, x4, x14, lsl #5
     234: 9b097da0     	mul	x0, x13, x9
     238: 6f00e400     	movi	v0.2d, #0000000000000000
     23c: 6f00e401     	movi	v1.2d, #0000000000000000
     240: aa1203e1     	mov	x1, x18
     244: aa1103e2     	mov	x2, x17
     248: aa0b03e3     	mov	x3, x11
     24c: ad7f8c22     	ldp	q2, q3, [x1, #-0x10]
     250: f1002063     	subs	x3, x3, #0x8
     254: ad7f9444     	ldp	q4, q5, [x2, #-0x10]
     258: 91008042     	add	x2, x2, #0x20
     25c: 91008021     	add	x1, x1, #0x20
     260: 4e22cc80     	fmla	v0.4s, v4.4s, v2.4s
     264: 4e23cca1     	fmla	v1.4s, v5.4s, v3.4s
     268: 54ffff21     	b.ne	0x24c <sgemm_full_naive+0x24c>
     26c: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
     270: aa1003e1     	mov	x1, x16
     274: aa0e03e2     	mov	x2, x14
     278: aa0c03e3     	mov	x3, x12
     27c: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     280: 7e30d800     	faddp	s0, v0.2s
     284: bc404421     	ldr	s1, [x1], #0x4
     288: bd400042     	ldr	s2, [x2]
     28c: f1000463     	subs	x3, x3, #0x1
     290: 8b0f0042     	add	x2, x2, x15
     294: 1f010040     	fmadd	s0, s2, s1, s0
     298: 54ffff61     	b.ne	0x284 <sgemm_full_naive+0x284>
     29c: 910005ad     	add	x13, x13, #0x1
     2a0: 8b0a0252     	add	x18, x18, x10
     2a4: 8b0a0210     	add	x16, x16, x10
     2a8: eb0801bf     	cmp	x13, x8
     2ac: bc2078a0     	str	s0, [x5, x0, lsl #2]
     2b0: 54fffc21     	b.ne	0x234 <sgemm_full_naive+0x234>
     2b4: d65f03c0     	ret
