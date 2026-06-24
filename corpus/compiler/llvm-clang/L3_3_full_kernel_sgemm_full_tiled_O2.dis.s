
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_tiled>:
       0: d102c3ff     	sub	sp, sp, #0xb0
       4: a9057bfd     	stp	x29, x30, [sp, #0x50]
       8: a9066ffc     	stp	x28, x27, [sp, #0x60]
       c: a90767fa     	stp	x26, x25, [sp, #0x70]
      10: a9085ff8     	stp	x24, x23, [sp, #0x80]
      14: a90957f6     	stp	x22, x21, [sp, #0x90]
      18: a90a4ff4     	stp	x20, x19, [sp, #0xa0]
      1c: 7100041f     	cmp	w0, #0x1
      20: f90003e4     	str	x4, [sp]
      24: f9001fe3     	str	x3, [sp, #0x38]
      28: b90017e0     	str	w0, [sp, #0x14]
      2c: f90027e1     	str	x1, [sp, #0x48]
      30: 5400140b     	b.lt	0x2b0 <sgemm_full_tiled+0x2b0>
      34: 93407c48     	sxtw	x8, w2
      38: d37e7c4b     	ubfiz	x11, x2, #2, #32
      3c: f90023ff     	str	xzr, [sp, #0x40]
      40: a9028be8     	stp	x8, x2, [sp, #0x28]
      44: d3797c48     	ubfiz	x8, x2, #7, #32
      48: f90007e8     	str	x8, [sp, #0x8]
      4c: f94027e8     	ldr	x8, [sp, #0x48]
      50: d37e7d0c     	ubfiz	x12, x8, #2, #32
      54: 2a0803ed     	mov	w13, w8
      58: f9401fe8     	ldr	x8, [sp, #0x38]
      5c: 91004108     	add	x8, x8, #0x10
      60: f9000fe8     	str	x8, [sp, #0x18]
      64: 1400000e     	b	0x9c <sgemm_full_tiled+0x9c>
      68: f94023e9     	ldr	x9, [sp, #0x40]
      6c: b94017e8     	ldr	w8, [sp, #0x14]
      70: 91008129     	add	x9, x9, #0x20
      74: f90023e9     	str	x9, [sp, #0x40]
      78: 6b09011f     	cmp	w8, w9
      7c: f94007e9     	ldr	x9, [sp, #0x8]
      80: f9400fe8     	ldr	x8, [sp, #0x18]
      84: 8b090108     	add	x8, x8, x9
      88: f9000fe8     	str	x8, [sp, #0x18]
      8c: f9401fe8     	ldr	x8, [sp, #0x38]
      90: 8b090108     	add	x8, x8, x9
      94: f9001fe8     	str	x8, [sp, #0x38]
      98: 540010cd     	b.le	0x2b0 <sgemm_full_tiled+0x2b0>
      9c: f94027e8     	ldr	x8, [sp, #0x48]
      a0: 7100051f     	cmp	w8, #0x1
      a4: 54fffe2b     	b.lt	0x68 <sgemm_full_tiled+0x68>
      a8: f94023e8     	ldr	x8, [sp, #0x40]
      ac: b94017e9     	ldr	w9, [sp, #0x14]
      b0: aa1f03e4     	mov	x4, xzr
      b4: 11008108     	add	w8, w8, #0x20
      b8: 6b09011f     	cmp	w8, w9
      bc: 1a89b108     	csel	w8, w8, w9, lt
      c0: 93407d10     	sxtw	x16, w8
      c4: f94003e8     	ldr	x8, [sp]
      c8: aa0803e0     	mov	x0, x8
      cc: 91004108     	add	x8, x8, #0x10
      d0: f90013e8     	str	x8, [sp, #0x20]
      d4: 14000009     	b	0xf8 <sgemm_full_tiled+0xf8>
      d8: f94027e8     	ldr	x8, [sp, #0x48]
      dc: 91008084     	add	x4, x4, #0x20
      e0: 91020000     	add	x0, x0, #0x80
      e4: 6b04011f     	cmp	w8, w4
      e8: f94013e8     	ldr	x8, [sp, #0x20]
      ec: 91020108     	add	x8, x8, #0x80
      f0: f90013e8     	str	x8, [sp, #0x20]
      f4: 54fffbad     	b.le	0x68 <sgemm_full_tiled+0x68>
      f8: 7100045f     	cmp	w2, #0x1
      fc: 54fffeeb     	b.lt	0xd8 <sgemm_full_tiled+0xd8>
     100: f94027e9     	ldr	x9, [sp, #0x48]
     104: 11008088     	add	w8, w4, #0x20
     108: aa1f03e6     	mov	x6, xzr
     10c: aa1f03e7     	mov	x7, xzr
     110: aa1f03f3     	mov	x19, xzr
     114: 52800037     	mov	w23, #0x1               // =1
     118: 6b09011f     	cmp	w8, w9
     11c: 52800418     	mov	w24, #0x20              // =32
     120: 1a89b108     	csel	w8, w8, w9, lt
     124: a941a7e3     	ldp	x3, x9, [sp, #0x18]
     128: 93407d14     	sxtw	x20, w8
     12c: 1400000b     	b	0x158 <sgemm_full_tiled+0x158>
     130: f9401be2     	ldr	x2, [sp, #0x30]
     134: 91008273     	add	x19, x19, #0x20
     138: 910004e7     	add	x7, x7, #0x1
     13c: 91008318     	add	x24, x24, #0x20
     140: 910082f7     	add	x23, x23, #0x20
     144: d10080c6     	sub	x6, x6, #0x20
     148: 6b13005f     	cmp	w2, w19
     14c: 91020129     	add	x9, x9, #0x80
     150: 91020063     	add	x3, x3, #0x80
     154: 54fffc2d     	b.le	0xd8 <sgemm_full_tiled+0xd8>
     158: f94017ef     	ldr	x15, [sp, #0x28]
     15c: 9100826a     	add	x10, x19, #0x20
     160: b240026e     	orr	x14, x19, #0x1
     164: eb0f031f     	cmp	x24, x15
     168: 9a8fb308     	csel	x8, x24, x15, lt
     16c: eb17011f     	cmp	x8, x23
     170: 9a97c108     	csel	x8, x8, x23, gt
     174: eb0f015f     	cmp	x10, x15
     178: 9a8fb14a     	csel	x10, x10, x15, lt
     17c: 8b060111     	add	x17, x8, x6
     180: 92400908     	and	x8, x8, #0x7
     184: eb0e015f     	cmp	x10, x14
     188: 1100826e     	add	w14, w19, #0x20
     18c: cb080221     	sub	x1, x17, x8
     190: 9a93c54a     	csinc	x10, x10, x19, gt
     194: 6b0201df     	cmp	w14, w2
     198: cb07154f     	sub	x15, x10, x7, lsl #5
     19c: 92400959     	and	x25, x10, #0x7
     1a0: f94027ea     	ldr	x10, [sp, #0x48]
     1a4: 1a82b1ce     	csel	w14, w14, w2, lt
     1a8: cb1901e8     	sub	x8, x15, x25
     1ac: f1001dff     	cmp	x15, #0x7
     1b0: 93407ddb     	sxtw	x27, w14
     1b4: 8b08027c     	add	x28, x19, x8
     1b8: a943a3fe     	ldp	x30, x8, [sp, #0x38]
     1bc: 7a418940     	ccmp	w10, #0x1, #0x0, hi
     1c0: aa0303ee     	mov	x14, x3
     1c4: 1a9f17fd     	cset	w29, eq
     1c8: 14000006     	b	0x1e0 <sgemm_full_tiled+0x1e0>
     1cc: 91000508     	add	x8, x8, #0x1
     1d0: 8b0b01ce     	add	x14, x14, x11
     1d4: 8b0b03de     	add	x30, x30, x11
     1d8: eb10011f     	cmp	x8, x16
     1dc: 54fffaaa     	b.ge	0x130 <sgemm_full_tiled+0x130>
     1e0: 9b0d7d0a     	mul	x10, x8, x13
     1e4: aa0003f1     	mov	x17, x0
     1e8: aa0903f2     	mov	x18, x9
     1ec: aa0403ef     	mov	x15, x4
     1f0: 8b0a08aa     	add	x10, x5, x10, lsl #2
     1f4: 14000007     	b	0x210 <sgemm_full_tiled+0x210>
     1f8: bc2f7940     	str	s0, [x10, x15, lsl #2]
     1fc: 910005ef     	add	x15, x15, #0x1
     200: 91001252     	add	x18, x18, #0x4
     204: eb1401ff     	cmp	x15, x20
     208: 91001231     	add	x17, x17, #0x4
     20c: 54fffe0a     	b.ge	0x1cc <sgemm_full_tiled+0x1cc>
     210: bc6f7940     	ldr	s0, [x10, x15, lsl #2]
     214: 340003bd     	cbz	w29, 0x288 <sgemm_full_tiled+0x288>
     218: aa0e03f5     	mov	x21, x14
     21c: aa1203f6     	mov	x22, x18
     220: aa0103fa     	mov	x26, x1
     224: ad7f92c1     	ldp	q1, q4, [x22, #-0x10]
     228: f100235a     	subs	x26, x26, #0x8
     22c: ad7f8ea2     	ldp	q2, q3, [x21, #-0x10]
     230: 910082d6     	add	x22, x22, #0x20
     234: 910082b5     	add	x21, x21, #0x20
     238: 6e21dc41     	fmul	v1.4s, v2.4s, v1.4s
     23c: 5e0c0422     	mov	s2, v1.s[1]
     240: 1e212800     	fadd	s0, s0, s1
     244: 5e140425     	mov	s5, v1.s[2]
     248: 5e1c0421     	mov	s1, v1.s[3]
     24c: 1e222800     	fadd	s0, s0, s2
     250: 6e24dc62     	fmul	v2.4s, v3.4s, v4.4s
     254: 1e252800     	fadd	s0, s0, s5
     258: 5e140443     	mov	s3, v2.s[2]
     25c: 1e212800     	fadd	s0, s0, s1
     260: 5e0c0441     	mov	s1, v2.s[1]
     264: 1e222800     	fadd	s0, s0, s2
     268: 1e212800     	fadd	s0, s0, s1
     26c: 5e1c0441     	mov	s1, v2.s[3]
     270: 1e232800     	fadd	s0, s0, s3
     274: 1e212800     	fadd	s0, s0, s1
     278: 54fffd61     	b.ne	0x224 <sgemm_full_tiled+0x224>
     27c: aa1c03f5     	mov	x21, x28
     280: b5000079     	cbnz	x25, 0x28c <sgemm_full_tiled+0x28c>
     284: 17ffffdd     	b	0x1f8 <sgemm_full_tiled+0x1f8>
     288: aa1303f5     	mov	x21, x19
     28c: 9b154596     	madd	x22, x12, x21, x17
     290: bc757bc1     	ldr	s1, [x30, x21, lsl #2]
     294: bd4002c2     	ldr	s2, [x22]
     298: 910006b5     	add	x21, x21, #0x1
     29c: eb1b02bf     	cmp	x21, x27
     2a0: 8b0c02d6     	add	x22, x22, x12
     2a4: 1f020020     	fmadd	s0, s1, s2, s0
     2a8: 54ffff4b     	b.lt	0x290 <sgemm_full_tiled+0x290>
     2ac: 17ffffd3     	b	0x1f8 <sgemm_full_tiled+0x1f8>
     2b0: a94a4ff4     	ldp	x20, x19, [sp, #0xa0]
     2b4: a94957f6     	ldp	x22, x21, [sp, #0x90]
     2b8: a9485ff8     	ldp	x24, x23, [sp, #0x80]
     2bc: a94767fa     	ldp	x26, x25, [sp, #0x70]
     2c0: a9466ffc     	ldp	x28, x27, [sp, #0x60]
     2c4: a9457bfd     	ldp	x29, x30, [sp, #0x50]
     2c8: 9102c3ff     	add	sp, sp, #0xb0
     2cc: d65f03c0     	ret
