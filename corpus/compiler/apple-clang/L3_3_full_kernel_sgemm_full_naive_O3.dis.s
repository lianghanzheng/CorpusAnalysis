
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400182b     	b.lt	0x308 <sgemm_full_naive+0x308>
       8: 7100043f     	cmp	w1, #0x1
       c: 540017eb     	b.lt	0x308 <sgemm_full_naive+0x308>
      10: 7100005f     	cmp	w2, #0x0
      14: 2a0103e9     	mov	w9, w1
      18: 5400080d     	b.le	0x118 <sgemm_full_naive+0x118>
      1c: 71001c5f     	cmp	w2, #0x7
      20: 2a0203ea     	mov	w10, w2
      24: 2a0003e8     	mov	w8, w0
      28: 54000828     	b.hi	0x12c <sgemm_full_naive+0x12c>
      2c: 5280030c     	mov	w12, #0x18              // =24
      30: 5280028d     	mov	w13, #0x14              // =20
      34: 5280018f     	mov	w15, #0xc               // =12
      38: 2f00e400     	movi	d0, #0000000000000000
      3c: 9bac112c     	umaddl	x12, w9, w12, x4
      40: d37ef52e     	lsl	x14, x9, #2
      44: 9bad112d     	umaddl	x13, w9, w13, x4
      48: 8b091090     	add	x16, x4, x9, lsl #4
      4c: aa1f03eb     	mov	x11, xzr
      50: 9baf112f     	umaddl	x15, w9, w15, x4
      54: 8b090c89     	add	x9, x4, x9, lsl #3
      58: 8b0e0091     	add	x17, x4, x14
      5c: 14000005     	b	0x70 <sgemm_full_naive+0x70>
      60: 9100056b     	add	x11, x11, #0x1
      64: 8b0e00a5     	add	x5, x5, x14
      68: eb08017f     	cmp	x11, x8
      6c: 540014e0     	b.eq	0x308 <sgemm_full_naive+0x308>
      70: 9b0a7d72     	mul	x18, x11, x10
      74: aa1f03e0     	mov	x0, xzr
      78: 8b120872     	add	x18, x3, x18, lsl #2
      7c: 14000005     	b	0x90 <sgemm_full_naive+0x90>
      80: bc2068a1     	str	s1, [x5, x0]
      84: 91001000     	add	x0, x0, #0x4
      88: eb0001df     	cmp	x14, x0
      8c: 54fffea0     	b.eq	0x60 <sgemm_full_naive+0x60>
      90: bd400241     	ldr	s1, [x18]
      94: bc606882     	ldr	s2, [x4, x0]
      98: 7100045f     	cmp	w2, #0x1
      9c: 1f020021     	fmadd	s1, s1, s2, s0
      a0: 54ffff00     	b.eq	0x80 <sgemm_full_naive+0x80>
      a4: bd400642     	ldr	s2, [x18, #0x4]
      a8: bc606a23     	ldr	s3, [x17, x0]
      ac: 7100085f     	cmp	w2, #0x2
      b0: 1f030441     	fmadd	s1, s2, s3, s1
      b4: 54fffe60     	b.eq	0x80 <sgemm_full_naive+0x80>
      b8: bd400a42     	ldr	s2, [x18, #0x8]
      bc: bc606923     	ldr	s3, [x9, x0]
      c0: 71000c5f     	cmp	w2, #0x3
      c4: 1f030441     	fmadd	s1, s2, s3, s1
      c8: 54fffdc0     	b.eq	0x80 <sgemm_full_naive+0x80>
      cc: bd400e42     	ldr	s2, [x18, #0xc]
      d0: bc6069e3     	ldr	s3, [x15, x0]
      d4: 7100105f     	cmp	w2, #0x4
      d8: 1f030441     	fmadd	s1, s2, s3, s1
      dc: 54fffd20     	b.eq	0x80 <sgemm_full_naive+0x80>
      e0: bd401242     	ldr	s2, [x18, #0x10]
      e4: bc606a03     	ldr	s3, [x16, x0]
      e8: 7100145f     	cmp	w2, #0x5
      ec: 1f030441     	fmadd	s1, s2, s3, s1
      f0: 54fffc80     	b.eq	0x80 <sgemm_full_naive+0x80>
      f4: bd401642     	ldr	s2, [x18, #0x14]
      f8: bc6069a3     	ldr	s3, [x13, x0]
      fc: 7100185f     	cmp	w2, #0x6
     100: 1f030441     	fmadd	s1, s2, s3, s1
     104: 54fffbe0     	b.eq	0x80 <sgemm_full_naive+0x80>
     108: bd401a42     	ldr	s2, [x18, #0x18]
     10c: bc606983     	ldr	s3, [x12, x0]
     110: 1f030441     	fmadd	s1, s2, s3, s1
     114: 17ffffdb     	b	0x80 <sgemm_full_naive+0x80>
     118: 9ba07d28     	umull	x8, w9, w0
     11c: aa0503e0     	mov	x0, x5
     120: 2a1f03e1     	mov	w1, wzr
     124: d37ef502     	lsl	x2, x8, #2
     128: 14000000     	b	0x128 <sgemm_full_naive+0x128>
     12c: 7100043f     	cmp	w1, #0x1
     130: 54000501     	b.ne	0x1d0 <sgemm_full_naive+0x1d0>
     134: 927d6d4b     	and	x11, x10, #0x7ffffff8
     138: eb0b014c     	subs	x12, x10, x11
     13c: 54000801     	b.ne	0x23c <sgemm_full_naive+0x23c>
     140: d37ef54a     	lsl	x10, x10, #2
     144: 9100408d     	add	x13, x4, #0x10
     148: 9100406e     	add	x14, x3, #0x10
     14c: 9b097d8f     	mul	x15, x12, x9
     150: 2f00e400     	movi	d0, #0000000000000000
     154: aa0e03f0     	mov	x16, x14
     158: aa0d03f1     	mov	x17, x13
     15c: aa0b03f2     	mov	x18, x11
     160: ad7f9221     	ldp	q1, q4, [x17, #-0x10]
     164: f1002252     	subs	x18, x18, #0x8
     168: ad7f8e02     	ldp	q2, q3, [x16, #-0x10]
     16c: 91008231     	add	x17, x17, #0x20
     170: 91008210     	add	x16, x16, #0x20
     174: 6e21dc41     	fmul	v1.4s, v2.4s, v1.4s
     178: 5e0c0422     	mov	s2, v1.s[1]
     17c: 1e212800     	fadd	s0, s0, s1
     180: 5e140425     	mov	s5, v1.s[2]
     184: 5e1c0421     	mov	s1, v1.s[3]
     188: 1e222800     	fadd	s0, s0, s2
     18c: 6e24dc62     	fmul	v2.4s, v3.4s, v4.4s
     190: 1e252800     	fadd	s0, s0, s5
     194: 5e140443     	mov	s3, v2.s[2]
     198: 1e212800     	fadd	s0, s0, s1
     19c: 5e0c0441     	mov	s1, v2.s[1]
     1a0: 1e222800     	fadd	s0, s0, s2
     1a4: 1e212800     	fadd	s0, s0, s1
     1a8: 5e1c0441     	mov	s1, v2.s[3]
     1ac: 1e232800     	fadd	s0, s0, s3
     1b0: 1e212800     	fadd	s0, s0, s1
     1b4: 54fffd61     	b.ne	0x160 <sgemm_full_naive+0x160>
     1b8: 9100058c     	add	x12, x12, #0x1
     1bc: 8b0a01ce     	add	x14, x14, x10
     1c0: bc2f78a0     	str	s0, [x5, x15, lsl #2]
     1c4: eb08019f     	cmp	x12, x8
     1c8: 54fffc21     	b.ne	0x14c <sgemm_full_naive+0x14c>
     1cc: 1400004f     	b	0x308 <sgemm_full_naive+0x308>
     1d0: d37ef54b     	lsl	x11, x10, #2
     1d4: d37ef52c     	lsl	x12, x9, #2
     1d8: aa1f03ed     	mov	x13, xzr
     1dc: 9b097daf     	mul	x15, x13, x9
     1e0: aa1f03ee     	mov	x14, xzr
     1e4: aa0403f0     	mov	x16, x4
     1e8: 8b0f08af     	add	x15, x5, x15, lsl #2
     1ec: 2f00e400     	movi	d0, #0000000000000000
     1f0: aa0a03f1     	mov	x17, x10
     1f4: aa1003f2     	mov	x18, x16
     1f8: aa0303e0     	mov	x0, x3
     1fc: bc404401     	ldr	s1, [x0], #0x4
     200: bd400242     	ldr	s2, [x18]
     204: f1000631     	subs	x17, x17, #0x1
     208: 8b0c0252     	add	x18, x18, x12
     20c: 1f020020     	fmadd	s0, s1, s2, s0
     210: 54ffff61     	b.ne	0x1fc <sgemm_full_naive+0x1fc>
     214: bc2e79e0     	str	s0, [x15, x14, lsl #2]
     218: 910005ce     	add	x14, x14, #0x1
     21c: 91001210     	add	x16, x16, #0x4
     220: eb0901df     	cmp	x14, x9
     224: 54fffe41     	b.ne	0x1ec <sgemm_full_naive+0x1ec>
     228: 910005ad     	add	x13, x13, #0x1
     22c: 8b0b0063     	add	x3, x3, x11
     230: eb0801bf     	cmp	x13, x8
     234: 54fffd41     	b.ne	0x1dc <sgemm_full_naive+0x1dc>
     238: 14000034     	b	0x308 <sgemm_full_naive+0x308>
     23c: d3437950     	ubfx	x16, x10, #3, #28
     240: d37ef54a     	lsl	x10, x10, #2
     244: d37ef52f     	lsl	x15, x9, #2
     248: aa1f03ed     	mov	x13, xzr
     24c: 91004091     	add	x17, x4, #0x10
     250: 91004072     	add	x18, x3, #0x10
     254: 9bb07d2e     	umull	x14, w9, w16
     258: 8b101470     	add	x16, x3, x16, lsl #5
     25c: 8b0e148e     	add	x14, x4, x14, lsl #5
     260: 9b097da0     	mul	x0, x13, x9
     264: 2f00e400     	movi	d0, #0000000000000000
     268: aa1203e1     	mov	x1, x18
     26c: aa1103e2     	mov	x2, x17
     270: aa0b03e3     	mov	x3, x11
     274: ad7f9041     	ldp	q1, q4, [x2, #-0x10]
     278: f1002063     	subs	x3, x3, #0x8
     27c: ad7f8c22     	ldp	q2, q3, [x1, #-0x10]
     280: 91008042     	add	x2, x2, #0x20
     284: 91008021     	add	x1, x1, #0x20
     288: 6e21dc41     	fmul	v1.4s, v2.4s, v1.4s
     28c: 5e0c0422     	mov	s2, v1.s[1]
     290: 1e212800     	fadd	s0, s0, s1
     294: 5e140425     	mov	s5, v1.s[2]
     298: 5e1c0421     	mov	s1, v1.s[3]
     29c: 1e222800     	fadd	s0, s0, s2
     2a0: 6e24dc62     	fmul	v2.4s, v3.4s, v4.4s
     2a4: 1e252800     	fadd	s0, s0, s5
     2a8: 5e140443     	mov	s3, v2.s[2]
     2ac: 1e212800     	fadd	s0, s0, s1
     2b0: 5e0c0441     	mov	s1, v2.s[1]
     2b4: 1e222800     	fadd	s0, s0, s2
     2b8: 1e212800     	fadd	s0, s0, s1
     2bc: 5e1c0441     	mov	s1, v2.s[3]
     2c0: 1e232800     	fadd	s0, s0, s3
     2c4: 1e212800     	fadd	s0, s0, s1
     2c8: 54fffd61     	b.ne	0x274 <sgemm_full_naive+0x274>
     2cc: aa1003e1     	mov	x1, x16
     2d0: aa0e03e2     	mov	x2, x14
     2d4: aa0c03e3     	mov	x3, x12
     2d8: bc404421     	ldr	s1, [x1], #0x4
     2dc: bd400042     	ldr	s2, [x2]
     2e0: f1000463     	subs	x3, x3, #0x1
     2e4: 8b0f0042     	add	x2, x2, x15
     2e8: 1f020020     	fmadd	s0, s1, s2, s0
     2ec: 54ffff61     	b.ne	0x2d8 <sgemm_full_naive+0x2d8>
     2f0: 910005ad     	add	x13, x13, #0x1
     2f4: 8b0a0252     	add	x18, x18, x10
     2f8: 8b0a0210     	add	x16, x16, x10
     2fc: eb0801bf     	cmp	x13, x8
     300: bc2078a0     	str	s0, [x5, x0, lsl #2]
     304: 54fffae1     	b.ne	0x260 <sgemm_full_naive+0x260>
     308: d65f03c0     	ret
