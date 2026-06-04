
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_unrolled>:
       0: a9bc67fa     	stp	x26, x25, [sp, #-0x40]!
       4: a9015ff8     	stp	x24, x23, [sp, #0x10]
       8: a90257f6     	stp	x22, x21, [sp, #0x20]
       c: a9034ff4     	stp	x20, x19, [sp, #0x30]
      10: 7100041f     	cmp	w0, #0x1
      14: 5400130b     	b.lt	0x274 <sgemm_unrolled+0x274>
      18: 7100043f     	cmp	w1, #0x1
      1c: 540012cb     	b.lt	0x274 <sgemm_unrolled+0x274>
      20: 7100104a     	subs	w10, w2, #0x4
      24: 2a0103e8     	mov	w8, w1
      28: 54000dcb     	b.lt	0x1e0 <sgemm_unrolled+0x1e0>
      2c: 121e754e     	and	w14, w10, #0xfffffffc
      30: 8b080512     	add	x18, x8, x8, lsl #1
      34: d37ced0c     	lsl	x12, x8, #4
      38: 4b0e004f     	sub	w15, w2, w14
      3c: 110011ce     	add	w14, w14, #0x4
      40: d37e7c4d     	ubfiz	x13, x2, #2, #32
      44: 510015ef     	sub	w15, w15, #0x5
      48: d37e7dc6     	ubfiz	x6, x14, #2, #32
      4c: d37df111     	lsl	x17, x8, #3
      50: 710019ff     	cmp	w15, #0x6
      54: 910005ef     	add	x15, x15, #0x1
      58: d37ef652     	lsl	x18, x18, #2
      5c: 7a418820     	ccmp	w1, #0x1, #0x0, hi
      60: 910040d3     	add	x19, x6, #0x10
      64: d37ef501     	lsl	x1, x8, #2
      68: aa1f03e9     	mov	x9, xzr
      6c: 2a0203ea     	mov	w10, w2
      70: 2a0003eb     	mov	w11, w0
      74: 927d75f0     	and	x16, x15, #0x1fffffff8
      78: 1a9f17e0     	cset	w0, eq
      7c: 91002066     	add	x6, x3, #0x8
      80: 8b130067     	add	x7, x3, x19
      84: 8b130093     	add	x19, x4, x19
      88: 14000007     	b	0xa4 <sgemm_unrolled+0xa4>
      8c: 91000529     	add	x9, x9, #0x1
      90: 8b0d00c6     	add	x6, x6, x13
      94: 8b0d00e7     	add	x7, x7, x13
      98: eb0b013f     	cmp	x9, x11
      9c: 8b0d0063     	add	x3, x3, x13
      a0: 54000ea0     	b.eq	0x274 <sgemm_unrolled+0x274>
      a4: 9b087d35     	mul	x21, x9, x8
      a8: aa1f03f4     	mov	x20, xzr
      ac: aa1303f6     	mov	x22, x19
      b0: aa0403f7     	mov	x23, x4
      b4: 8b1508b5     	add	x21, x5, x21, lsl #2
      b8: 1400000a     	b	0xe0 <sgemm_unrolled+0xe0>
      bc: 1e232842     	fadd	s2, s2, s3
      c0: 910012f7     	add	x23, x23, #0x4
      c4: 910012d6     	add	x22, x22, #0x4
      c8: 1e222821     	fadd	s1, s1, s2
      cc: 1e212800     	fadd	s0, s0, s1
      d0: bc347aa0     	str	s0, [x21, x20, lsl #2]
      d4: 91000694     	add	x20, x20, #0x1
      d8: eb08029f     	cmp	x20, x8
      dc: 54fffd80     	b.eq	0x8c <sgemm_unrolled+0x8c>
      e0: 2f00e403     	movi	d3, #0000000000000000
      e4: 2f00e400     	movi	d0, #0000000000000000
      e8: aa0603f8     	mov	x24, x6
      ec: 2f00e401     	movi	d1, #0000000000000000
      f0: 2f00e402     	movi	d2, #0000000000000000
      f4: aa1703f9     	mov	x25, x23
      f8: 5280007a     	mov	w26, #0x3               // =3
      fc: 2d7f1b05     	ldp	s5, s6, [x24, #-0x8]
     100: 9100135a     	add	x26, x26, #0x4
     104: 2cc24b11     	ldp	s17, s18, [x24], #0x10
     108: bd400324     	ldr	s4, [x25]
     10c: bc687b27     	ldr	s7, [x25, x8, lsl #2]
     110: eb0a035f     	cmp	x26, x10
     114: bc716b30     	ldr	s16, [x25, x17]
     118: bc726b33     	ldr	s19, [x25, x18]
     11c: 8b0c0339     	add	x25, x25, x12
     120: 1f040ca3     	fmadd	s3, s5, s4, s3
     124: 1f0708c2     	fmadd	s2, s6, s7, s2
     128: 1f100621     	fmadd	s1, s17, s16, s1
     12c: 1f130240     	fmadd	s0, s18, s19, s0
     130: 54fffe63     	b.lo	0xfc <sgemm_unrolled+0xfc>
     134: 6b0201df     	cmp	w14, w2
     138: 54fffc2a     	b.ge	0xbc <sgemm_unrolled+0xbc>
     13c: 340003c0     	cbz	w0, 0x1b4 <sgemm_unrolled+0x1b4>
     140: aa1603f8     	mov	x24, x22
     144: aa0703f9     	mov	x25, x7
     148: 927d75fa     	and	x26, x15, #0x1fffffff8
     14c: ad7f9f04     	ldp	q4, q7, [x24, #-0x10]
     150: f100235a     	subs	x26, x26, #0x8
     154: ad7f9b25     	ldp	q5, q6, [x25, #-0x10]
     158: 91008339     	add	x25, x25, #0x20
     15c: 91008318     	add	x24, x24, #0x20
     160: 6e24dca4     	fmul	v4.4s, v5.4s, v4.4s
     164: 5e0c0485     	mov	s5, v4.s[1]
     168: 1e242863     	fadd	s3, s3, s4
     16c: 5e140490     	mov	s16, v4.s[2]
     170: 5e1c0484     	mov	s4, v4.s[3]
     174: 1e252863     	fadd	s3, s3, s5
     178: 6e27dcc5     	fmul	v5.4s, v6.4s, v7.4s
     17c: 1e302863     	fadd	s3, s3, s16
     180: 5e1404a6     	mov	s6, v5.s[2]
     184: 1e242863     	fadd	s3, s3, s4
     188: 5e0c04a4     	mov	s4, v5.s[1]
     18c: 1e252863     	fadd	s3, s3, s5
     190: 1e242863     	fadd	s3, s3, s4
     194: 5e1c04a4     	mov	s4, v5.s[3]
     198: 1e262863     	fadd	s3, s3, s6
     19c: 1e242863     	fadd	s3, s3, s4
     1a0: 54fffd61     	b.ne	0x14c <sgemm_unrolled+0x14c>
     1a4: eb1001ff     	cmp	x15, x16
     1a8: 8b0e0218     	add	x24, x16, x14
     1ac: 54fff880     	b.eq	0xbc <sgemm_unrolled+0xbc>
     1b0: 14000002     	b	0x1b8 <sgemm_unrolled+0x1b8>
     1b4: aa0e03f8     	mov	x24, x14
     1b8: 9b187c39     	mul	x25, x1, x24
     1bc: 8b18087a     	add	x26, x3, x24, lsl #2
     1c0: bc404744     	ldr	s4, [x26], #0x4
     1c4: bc796ae5     	ldr	s5, [x23, x25]
     1c8: 11000718     	add	w24, w24, #0x1
     1cc: 8b010339     	add	x25, x25, x1
     1d0: 1f050c83     	fmadd	s3, s4, s5, s3
     1d4: 6b18005f     	cmp	w2, w24
     1d8: 54ffff4c     	b.gt	0x1c0 <sgemm_unrolled+0x1c0>
     1dc: 17ffffb8     	b	0xbc <sgemm_unrolled+0xbc>
     1e0: 7100005f     	cmp	w2, #0x0
     1e4: 5400052d     	b.le	0x288 <sgemm_unrolled+0x288>
     1e8: 2f00e400     	movi	d0, #0000000000000000
     1ec: d37ef50a     	lsl	x10, x8, #2
     1f0: 8b080c88     	add	x8, x4, x8, lsl #3
     1f4: aa1f03e9     	mov	x9, xzr
     1f8: 2a0203eb     	mov	w11, w2
     1fc: 2a0003ec     	mov	w12, w0
     200: 8b0a008d     	add	x13, x4, x10
     204: 14000005     	b	0x218 <sgemm_unrolled+0x218>
     208: 91000529     	add	x9, x9, #0x1
     20c: 8b0a00a5     	add	x5, x5, x10
     210: eb0c013f     	cmp	x9, x12
     214: 54000300     	b.eq	0x274 <sgemm_unrolled+0x274>
     218: 9b0b7d2e     	mul	x14, x9, x11
     21c: aa1f03ef     	mov	x15, xzr
     220: 8b0e086e     	add	x14, x3, x14, lsl #2
     224: 14000006     	b	0x23c <sgemm_unrolled+0x23c>
     228: 1e202821     	fadd	s1, s1, s0
     22c: bc2f68a1     	str	s1, [x5, x15]
     230: 910011ef     	add	x15, x15, #0x4
     234: eb0f015f     	cmp	x10, x15
     238: 54fffe80     	b.eq	0x208 <sgemm_unrolled+0x208>
     23c: bd4001c1     	ldr	s1, [x14]
     240: bc6f6882     	ldr	s2, [x4, x15]
     244: 7100045f     	cmp	w2, #0x1
     248: 1f020021     	fmadd	s1, s1, s2, s0
     24c: 54fffee0     	b.eq	0x228 <sgemm_unrolled+0x228>
     250: bd4005c2     	ldr	s2, [x14, #0x4]
     254: bc6f69a3     	ldr	s3, [x13, x15]
     258: 7100085f     	cmp	w2, #0x2
     25c: 1f030441     	fmadd	s1, s2, s3, s1
     260: 54fffe40     	b.eq	0x228 <sgemm_unrolled+0x228>
     264: bd4009c2     	ldr	s2, [x14, #0x8]
     268: bc6f6903     	ldr	s3, [x8, x15]
     26c: 1f030441     	fmadd	s1, s2, s3, s1
     270: 17ffffee     	b	0x228 <sgemm_unrolled+0x228>
     274: a9434ff4     	ldp	x20, x19, [sp, #0x30]
     278: a94257f6     	ldp	x22, x21, [sp, #0x20]
     27c: a9415ff8     	ldp	x24, x23, [sp, #0x10]
     280: a8c467fa     	ldp	x26, x25, [sp], #0x40
     284: d65f03c0     	ret
     288: 9ba07d08     	umull	x8, w8, w0
     28c: a9434ff4     	ldp	x20, x19, [sp, #0x30]
     290: a94257f6     	ldp	x22, x21, [sp, #0x20]
     294: aa0503e0     	mov	x0, x5
     298: a9415ff8     	ldp	x24, x23, [sp, #0x10]
     29c: 2a1f03e1     	mov	w1, wzr
     2a0: d37ef502     	lsl	x2, x8, #2
     2a4: a8c467fa     	ldp	x26, x25, [sp], #0x40
     2a8: 14000000     	b	0x2a8 <sgemm_unrolled+0x2a8>
