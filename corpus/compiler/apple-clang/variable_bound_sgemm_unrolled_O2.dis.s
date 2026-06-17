
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_unrolled>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400104b     	b.lt	0x20c <sgemm_unrolled+0x20c>
       8: f81a0ffd     	str	x29, [sp, #-0x60]!
       c: a9016ffc     	stp	x28, x27, [sp, #0x10]
      10: a90267fa     	stp	x26, x25, [sp, #0x20]
      14: a9035ff8     	stp	x24, x23, [sp, #0x30]
      18: a90457f6     	stp	x22, x21, [sp, #0x40]
      1c: a9054ff4     	stp	x20, x19, [sp, #0x50]
      20: 2a0103ea     	mov	w10, w1
      24: 93407c4b     	sxtw	x11, w2
      28: 93407c2d     	sxtw	x13, w1
      2c: 8b21454f     	add	x15, x10, w1, uxtw #1
      30: d37c7c2e     	ubfiz	x14, x1, #4, #32
      34: d37d7c30     	ubfiz	x16, x1, #3, #32
      38: 937e7c51     	sbfiz	x17, x2, #2, #32
      3c: 937e7c32     	sbfiz	x18, x1, #2, #32
      40: 2a1f03e8     	mov	w8, wzr
      44: d37ef5ef     	lsl	x15, x15, #2
      48: aa1f03e9     	mov	x9, xzr
      4c: 121e744c     	and	w12, w2, #0xfffffffc
      50: 2a0003e0     	mov	w0, w0
      54: 91002066     	add	x6, x3, #0x8
      58: 91004087     	add	x7, x4, #0x10
      5c: 14000006     	b	0x74 <sgemm_unrolled+0x74>
      60: 91000529     	add	x9, x9, #0x1
      64: 0b020108     	add	w8, w8, w2
      68: 8b110063     	add	x3, x3, x17
      6c: eb00013f     	cmp	x9, x0
      70: 54000c20     	b.eq	0x1f4 <sgemm_unrolled+0x1f4>
      74: 7100043f     	cmp	w1, #0x1
      78: 54ffff4b     	b.lt	0x60 <sgemm_unrolled+0x60>
      7c: 9b0d7d35     	mul	x21, x9, x13
      80: 8b2848d4     	add	x20, x6, w8, uxtw #2
      84: aa1f03f3     	mov	x19, xzr
      88: aa0703f6     	mov	x22, x7
      8c: aa0403f7     	mov	x23, x4
      90: 8b1508b5     	add	x21, x5, x21, lsl #2
      94: 1400000a     	b	0xbc <sgemm_unrolled+0xbc>
      98: 1e232842     	fadd	s2, s2, s3
      9c: 910012f7     	add	x23, x23, #0x4
      a0: 910012d6     	add	x22, x22, #0x4
      a4: 1e222821     	fadd	s1, s1, s2
      a8: 1e212800     	fadd	s0, s0, s1
      ac: bc337aa0     	str	s0, [x21, x19, lsl #2]
      b0: 91000673     	add	x19, x19, #0x1
      b4: eb0a027f     	cmp	x19, x10
      b8: 54fffd40     	b.eq	0x60 <sgemm_unrolled+0x60>
      bc: 7100105f     	cmp	w2, #0x4
      c0: 5400034b     	b.lt	0x128 <sgemm_unrolled+0x128>
      c4: 2f00e400     	movi	d0, #0000000000000000
      c8: 2f00e401     	movi	d1, #0000000000000000
      cc: aa1403f8     	mov	x24, x20
      d0: 2f00e402     	movi	d2, #0000000000000000
      d4: 2f00e403     	movi	d3, #0000000000000000
      d8: aa1703f9     	mov	x25, x23
      dc: 5280007a     	mov	w26, #0x3               // =3
      e0: 2d7f1b05     	ldp	s5, s6, [x24, #-0x8]
      e4: 9100135a     	add	x26, x26, #0x4
      e8: 2cc24b11     	ldp	s17, s18, [x24], #0x10
      ec: bd400324     	ldr	s4, [x25]
      f0: bc6a7b27     	ldr	s7, [x25, x10, lsl #2]
      f4: eb0b035f     	cmp	x26, x11
      f8: bc706b30     	ldr	s16, [x25, x16]
      fc: bc6f6b33     	ldr	s19, [x25, x15]
     100: 8b0e0339     	add	x25, x25, x14
     104: 1f040ca3     	fmadd	s3, s5, s4, s3
     108: 1f0708c2     	fmadd	s2, s6, s7, s2
     10c: 1f100621     	fmadd	s1, s17, s16, s1
     110: 1f130240     	fmadd	s0, s18, s19, s0
     114: 54fffe6b     	b.lt	0xe0 <sgemm_unrolled+0xe0>
     118: 2a0c03f8     	mov	w24, w12
     11c: 6b02031f     	cmp	w24, w2
     120: 54fffbca     	b.ge	0x98 <sgemm_unrolled+0x98>
     124: 14000008     	b	0x144 <sgemm_unrolled+0x144>
     128: 2f00e403     	movi	d3, #0000000000000000
     12c: 2f00e402     	movi	d2, #0000000000000000
     130: 2a1f03f8     	mov	w24, wzr
     134: 2f00e401     	movi	d1, #0000000000000000
     138: 2f00e400     	movi	d0, #0000000000000000
     13c: 6b02031f     	cmp	w24, w2
     140: 54fffaca     	b.ge	0x98 <sgemm_unrolled+0x98>
     144: 93407f18     	sxtw	x24, w24
     148: cb180179     	sub	x25, x11, x24
     14c: f100233f     	cmp	x25, #0x8
     150: 54000403     	b.lo	0x1d0 <sgemm_unrolled+0x1d0>
     154: 7100043f     	cmp	w1, #0x1
     158: 540003c1     	b.ne	0x1d0 <sgemm_unrolled+0x1d0>
     15c: d37ef71c     	lsl	x28, x24, #2
     160: 927df33a     	and	x26, x25, #0xfffffffffffffff8
     164: 8b180358     	add	x24, x26, x24
     168: aa1a03fd     	mov	x29, x26
     16c: 8b1c02db     	add	x27, x22, x28
     170: 8b1c007c     	add	x28, x3, x28
     174: ad7f9f64     	ldp	q4, q7, [x27, #-0x10]
     178: f10023bd     	subs	x29, x29, #0x8
     17c: acc11b85     	ldp	q5, q6, [x28], #0x20
     180: 9100837b     	add	x27, x27, #0x20
     184: 6e24dca4     	fmul	v4.4s, v5.4s, v4.4s
     188: 5e0c0485     	mov	s5, v4.s[1]
     18c: 1e242863     	fadd	s3, s3, s4
     190: 5e140490     	mov	s16, v4.s[2]
     194: 5e1c0484     	mov	s4, v4.s[3]
     198: 1e252863     	fadd	s3, s3, s5
     19c: 6e27dcc5     	fmul	v5.4s, v6.4s, v7.4s
     1a0: 1e302863     	fadd	s3, s3, s16
     1a4: 5e1404a6     	mov	s6, v5.s[2]
     1a8: 1e242863     	fadd	s3, s3, s4
     1ac: 5e0c04a4     	mov	s4, v5.s[1]
     1b0: 1e252863     	fadd	s3, s3, s5
     1b4: 1e242863     	fadd	s3, s3, s4
     1b8: 5e1c04a4     	mov	s4, v5.s[3]
     1bc: 1e262863     	fadd	s3, s3, s6
     1c0: 1e242863     	fadd	s3, s3, s4
     1c4: 54fffd81     	b.ne	0x174 <sgemm_unrolled+0x174>
     1c8: eb1a033f     	cmp	x25, x26
     1cc: 54fff660     	b.eq	0x98 <sgemm_unrolled+0x98>
     1d0: 9b187e59     	mul	x25, x18, x24
     1d4: bc787864     	ldr	s4, [x3, x24, lsl #2]
     1d8: bc796ae5     	ldr	s5, [x23, x25]
     1dc: 91000718     	add	x24, x24, #0x1
     1e0: eb18017f     	cmp	x11, x24
     1e4: 8b120339     	add	x25, x25, x18
     1e8: 1f050c83     	fmadd	s3, s4, s5, s3
     1ec: 54ffff41     	b.ne	0x1d4 <sgemm_unrolled+0x1d4>
     1f0: 17ffffaa     	b	0x98 <sgemm_unrolled+0x98>
     1f4: a9454ff4     	ldp	x20, x19, [sp, #0x50]
     1f8: a94457f6     	ldp	x22, x21, [sp, #0x40]
     1fc: a9435ff8     	ldp	x24, x23, [sp, #0x30]
     200: a94267fa     	ldp	x26, x25, [sp, #0x20]
     204: a9416ffc     	ldp	x28, x27, [sp, #0x10]
     208: f84607fd     	ldr	x29, [sp], #0x60
     20c: d65f03c0     	ret
