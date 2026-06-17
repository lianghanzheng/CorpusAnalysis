
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_unrolled>:
       0: f81b0ffb     	str	x27, [sp, #-0x50]!
       4: a90167fa     	stp	x26, x25, [sp, #0x10]
       8: a9025ff8     	stp	x24, x23, [sp, #0x20]
       c: a90357f6     	stp	x22, x21, [sp, #0x30]
      10: a9044ff4     	stp	x20, x19, [sp, #0x40]
      14: 7100041f     	cmp	w0, #0x1
      18: 540006eb     	b.lt	0xf4 <sgemm_unrolled+0xf4>
      1c: 7100043f     	cmp	w1, #0x1
      20: 540006ab     	b.lt	0xf4 <sgemm_unrolled+0xf4>
      24: 7100105f     	cmp	w2, #0x4
      28: 2a0103e8     	mov	w8, w1
      2c: 5400070b     	b.lt	0x10c <sgemm_unrolled+0x10c>
      30: 121e704b     	and	w11, w2, #0x7ffffffc
      34: 2a0203e9     	mov	w9, w2
      38: 2a0003ea     	mov	w10, w0
      3c: 6b02017f     	cmp	w11, w2
      40: 54000ac1     	b.ne	0x198 <sgemm_unrolled+0x198>
      44: 8b08050e     	add	x14, x8, x8, lsl #1
      48: d37df10c     	lsl	x12, x8, #3
      4c: d37ced0d     	lsl	x13, x8, #4
      50: d37ef52f     	lsl	x15, x9, #2
      54: aa1f03eb     	mov	x11, xzr
      58: 91002070     	add	x16, x3, #0x8
      5c: d37ef5ce     	lsl	x14, x14, #2
      60: 9b087d72     	mul	x18, x11, x8
      64: aa1f03f1     	mov	x17, xzr
      68: aa0403e0     	mov	x0, x4
      6c: 8b1208b2     	add	x18, x5, x18, lsl #2
      70: 2f00e400     	movi	d0, #0000000000000000
      74: 2f00e401     	movi	d1, #0000000000000000
      78: aa1003e1     	mov	x1, x16
      7c: 2f00e402     	movi	d2, #0000000000000000
      80: 2f00e403     	movi	d3, #0000000000000000
      84: aa0003e2     	mov	x2, x0
      88: 52800063     	mov	w3, #0x3                // =3
      8c: 2d7f1825     	ldp	s5, s6, [x1, #-0x8]
      90: 91001063     	add	x3, x3, #0x4
      94: 2cc24831     	ldp	s17, s18, [x1], #0x10
      98: bd400044     	ldr	s4, [x2]
      9c: bc687847     	ldr	s7, [x2, x8, lsl #2]
      a0: eb09007f     	cmp	x3, x9
      a4: bc6c6850     	ldr	s16, [x2, x12]
      a8: bc6e6853     	ldr	s19, [x2, x14]
      ac: 8b0d0042     	add	x2, x2, x13
      b0: 1f050c83     	fmadd	s3, s4, s5, s3
      b4: 1f0608e2     	fmadd	s2, s7, s6, s2
      b8: 1f110601     	fmadd	s1, s16, s17, s1
      bc: 1f120260     	fmadd	s0, s19, s18, s0
      c0: 54fffe63     	b.lo	0x8c <sgemm_unrolled+0x8c>
      c4: 1e222821     	fadd	s1, s1, s2
      c8: 1e232800     	fadd	s0, s0, s3
      cc: 91001000     	add	x0, x0, #0x4
      d0: 1e202820     	fadd	s0, s1, s0
      d4: bc317a40     	str	s0, [x18, x17, lsl #2]
      d8: 91000631     	add	x17, x17, #0x1
      dc: eb08023f     	cmp	x17, x8
      e0: 54fffc81     	b.ne	0x70 <sgemm_unrolled+0x70>
      e4: 9100056b     	add	x11, x11, #0x1
      e8: 8b0f0210     	add	x16, x16, x15
      ec: eb0a017f     	cmp	x11, x10
      f0: 54fffb81     	b.ne	0x60 <sgemm_unrolled+0x60>
      f4: a9444ff4     	ldp	x20, x19, [sp, #0x40]
      f8: a94357f6     	ldp	x22, x21, [sp, #0x30]
      fc: a9425ff8     	ldp	x24, x23, [sp, #0x20]
     100: a94167fa     	ldp	x26, x25, [sp, #0x10]
     104: f84507fb     	ldr	x27, [sp], #0x50
     108: d65f03c0     	ret
     10c: 7100005f     	cmp	w2, #0x0
     110: 5400106d     	b.le	0x31c <sgemm_unrolled+0x31c>
     114: d37ef50a     	lsl	x10, x8, #2
     118: 8b080c88     	add	x8, x4, x8, lsl #3
     11c: aa1f03e9     	mov	x9, xzr
     120: 2a0203eb     	mov	w11, w2
     124: 2a0003ec     	mov	w12, w0
     128: 8b0a008d     	add	x13, x4, x10
     12c: 14000005     	b	0x140 <sgemm_unrolled+0x140>
     130: 91000529     	add	x9, x9, #0x1
     134: 8b0a00a5     	add	x5, x5, x10
     138: eb0c013f     	cmp	x9, x12
     13c: 54fffdc0     	b.eq	0xf4 <sgemm_unrolled+0xf4>
     140: 9b0b7d2e     	mul	x14, x9, x11
     144: aa1f03ef     	mov	x15, xzr
     148: 8b0e086e     	add	x14, x3, x14, lsl #2
     14c: 14000005     	b	0x160 <sgemm_unrolled+0x160>
     150: bc2f68a0     	str	s0, [x5, x15]
     154: 910011ef     	add	x15, x15, #0x4
     158: eb0f015f     	cmp	x10, x15
     15c: 54fffea0     	b.eq	0x130 <sgemm_unrolled+0x130>
     160: bd4001c0     	ldr	s0, [x14]
     164: bc6f6881     	ldr	s1, [x4, x15]
     168: 7100045f     	cmp	w2, #0x1
     16c: 1e200820     	fmul	s0, s1, s0
     170: 54ffff00     	b.eq	0x150 <sgemm_unrolled+0x150>
     174: bd4005c1     	ldr	s1, [x14, #0x4]
     178: bc6f69a2     	ldr	s2, [x13, x15]
     17c: 7100085f     	cmp	w2, #0x2
     180: 1f010040     	fmadd	s0, s2, s1, s0
     184: 54fffe60     	b.eq	0x150 <sgemm_unrolled+0x150>
     188: bd4009c1     	ldr	s1, [x14, #0x8]
     18c: bc6f6902     	ldr	s2, [x8, x15]
     190: 1f010040     	fmadd	s0, s2, s1, s0
     194: 17ffffef     	b	0x150 <sgemm_unrolled+0x150>
     198: d3427850     	ubfx	x16, x2, #2, #29
     19c: 1200044f     	and	w15, w2, #0x3
     1a0: 8b080506     	add	x6, x8, x8, lsl #1
     1a4: 510005f1     	sub	w17, w15, #0x1
     1a8: d37ced0d     	lsl	x13, x8, #4
     1ac: d37ef52e     	lsl	x14, x9, #2
     1b0: d37cee07     	lsl	x7, x16, #4
     1b4: 9100062f     	add	x15, x17, #0x1
     1b8: 71001e3f     	cmp	w17, #0x7
     1bc: 927d75f0     	and	x16, x15, #0x1fffffff8
     1c0: 7a412820     	ccmp	w1, #0x1, #0x0, hs
     1c4: d37df111     	lsl	x17, x8, #3
     1c8: d37ef4c1     	lsl	x1, x6, #2
     1cc: 910040f4     	add	x20, x7, #0x10
     1d0: d37ef506     	lsl	x6, x8, #2
     1d4: aa1f03ec     	mov	x12, xzr
     1d8: 8b0b0212     	add	x18, x16, x11
     1dc: 1a9f07e0     	cset	w0, ne
     1e0: 91002067     	add	x7, x3, #0x8
     1e4: 8b140093     	add	x19, x4, x20
     1e8: 8b140074     	add	x20, x3, x20
     1ec: 14000007     	b	0x208 <sgemm_unrolled+0x208>
     1f0: 9100058c     	add	x12, x12, #0x1
     1f4: 8b0e00e7     	add	x7, x7, x14
     1f8: 8b0e0294     	add	x20, x20, x14
     1fc: eb0a019f     	cmp	x12, x10
     200: 8b0e0063     	add	x3, x3, x14
     204: 54fff780     	b.eq	0xf4 <sgemm_unrolled+0xf4>
     208: 9b087d96     	mul	x22, x12, x8
     20c: aa1f03f5     	mov	x21, xzr
     210: aa1303f7     	mov	x23, x19
     214: aa0403f8     	mov	x24, x4
     218: 8b1608b6     	add	x22, x5, x22, lsl #2
     21c: 1400000a     	b	0x244 <sgemm_unrolled+0x244>
     220: 1e222821     	fadd	s1, s1, s2
     224: 91001318     	add	x24, x24, #0x4
     228: 910012f7     	add	x23, x23, #0x4
     22c: 1e202820     	fadd	s0, s1, s0
     230: 1e232800     	fadd	s0, s0, s3
     234: bc357ac0     	str	s0, [x22, x21, lsl #2]
     238: 910006b5     	add	x21, x21, #0x1
     23c: eb0802bf     	cmp	x21, x8
     240: 54fffd80     	b.eq	0x1f0 <sgemm_unrolled+0x1f0>
     244: 2f00e400     	movi	d0, #0000000000000000
     248: 2f00e401     	movi	d1, #0000000000000000
     24c: aa0703f9     	mov	x25, x7
     250: 2f00e402     	movi	d2, #0000000000000000
     254: 2f00e403     	movi	d3, #0000000000000000
     258: aa1803fa     	mov	x26, x24
     25c: 5280007b     	mov	w27, #0x3               // =3
     260: 2d7f1b25     	ldp	s5, s6, [x25, #-0x8]
     264: 9100137b     	add	x27, x27, #0x4
     268: 2cc24b31     	ldp	s17, s18, [x25], #0x10
     26c: bd400344     	ldr	s4, [x26]
     270: bc687b47     	ldr	s7, [x26, x8, lsl #2]
     274: eb09037f     	cmp	x27, x9
     278: bc716b50     	ldr	s16, [x26, x17]
     27c: bc616b53     	ldr	s19, [x26, x1]
     280: 8b0d035a     	add	x26, x26, x13
     284: 1f050c83     	fmadd	s3, s4, s5, s3
     288: 1f0608e2     	fmadd	s2, s7, s6, s2
     28c: 1f110601     	fmadd	s1, s16, s17, s1
     290: 1f120260     	fmadd	s0, s19, s18, s0
     294: 54fffe63     	b.lo	0x260 <sgemm_unrolled+0x260>
     298: 36000060     	tbz	w0, #0x0, 0x2a4 <sgemm_unrolled+0x2a4>
     29c: aa0b03f9     	mov	x25, x11
     2a0: 14000015     	b	0x2f4 <sgemm_unrolled+0x2f4>
     2a4: 6f00e404     	movi	v4.2d, #0000000000000000
     2a8: 6f00e405     	movi	v5.2d, #0000000000000000
     2ac: aa1403f9     	mov	x25, x20
     2b0: aa1703fa     	mov	x26, x23
     2b4: aa1003fb     	mov	x27, x16
     2b8: 6e040464     	mov	v4.s[0], v3.s[0]
     2bc: ad7f9b23     	ldp	q3, q6, [x25, #-0x10]
     2c0: f100237b     	subs	x27, x27, #0x8
     2c4: ad7fc347     	ldp	q7, q16, [x26, #-0x10]
     2c8: 9100835a     	add	x26, x26, #0x20
     2cc: 91008339     	add	x25, x25, #0x20
     2d0: 4e23cce4     	fmla	v4.4s, v7.4s, v3.4s
     2d4: 4e26ce05     	fmla	v5.4s, v16.4s, v6.4s
     2d8: 54ffff21     	b.ne	0x2bc <sgemm_unrolled+0x2bc>
     2dc: 4e24d4a3     	fadd	v3.4s, v5.4s, v4.4s
     2e0: eb1001ff     	cmp	x15, x16
     2e4: aa1203f9     	mov	x25, x18
     2e8: 6e23d463     	faddp	v3.4s, v3.4s, v3.4s
     2ec: 7e30d863     	faddp	s3, v3.2s
     2f0: 54fff980     	b.eq	0x220 <sgemm_unrolled+0x220>
     2f4: 9b197cda     	mul	x26, x6, x25
     2f8: 8b19087b     	add	x27, x3, x25, lsl #2
     2fc: bc404764     	ldr	s4, [x27], #0x4
     300: bc7a6b05     	ldr	s5, [x24, x26]
     304: 11000739     	add	w25, w25, #0x1
     308: 8b06035a     	add	x26, x26, x6
     30c: 1f040ca3     	fmadd	s3, s5, s4, s3
     310: 6b02033f     	cmp	w25, w2
     314: 54ffff4b     	b.lt	0x2fc <sgemm_unrolled+0x2fc>
     318: 17ffffc2     	b	0x220 <sgemm_unrolled+0x220>
     31c: 9ba07d08     	umull	x8, w8, w0
     320: a9444ff4     	ldp	x20, x19, [sp, #0x40]
     324: a94357f6     	ldp	x22, x21, [sp, #0x30]
     328: aa0503e0     	mov	x0, x5
     32c: a9425ff8     	ldp	x24, x23, [sp, #0x20]
     330: 2a1f03e1     	mov	w1, wzr
     334: a94167fa     	ldp	x26, x25, [sp, #0x10]
     338: d37ef502     	lsl	x2, x8, #2
     33c: f84507fb     	ldr	x27, [sp], #0x50
     340: 14000000     	b	0x340 <sgemm_unrolled+0x340>
