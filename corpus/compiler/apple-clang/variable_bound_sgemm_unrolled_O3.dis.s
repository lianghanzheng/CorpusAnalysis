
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
      40: 54000b01     	b.ne	0x1a0 <sgemm_unrolled+0x1a0>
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
      b0: 1f040ca3     	fmadd	s3, s5, s4, s3
      b4: 1f0708c2     	fmadd	s2, s6, s7, s2
      b8: 1f100621     	fmadd	s1, s17, s16, s1
      bc: 1f130240     	fmadd	s0, s18, s19, s0
      c0: 54fffe63     	b.lo	0x8c <sgemm_unrolled+0x8c>
      c4: 1e232842     	fadd	s2, s2, s3
      c8: 91001000     	add	x0, x0, #0x4
      cc: 1e222821     	fadd	s1, s1, s2
      d0: 1e212800     	fadd	s0, s0, s1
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
     110: 540011ad     	b.le	0x344 <sgemm_unrolled+0x344>
     114: 2f00e400     	movi	d0, #0000000000000000
     118: d37ef50a     	lsl	x10, x8, #2
     11c: 8b080c88     	add	x8, x4, x8, lsl #3
     120: aa1f03e9     	mov	x9, xzr
     124: 2a0203eb     	mov	w11, w2
     128: 2a0003ec     	mov	w12, w0
     12c: 8b0a008d     	add	x13, x4, x10
     130: 14000005     	b	0x144 <sgemm_unrolled+0x144>
     134: 91000529     	add	x9, x9, #0x1
     138: 8b0a00a5     	add	x5, x5, x10
     13c: eb0c013f     	cmp	x9, x12
     140: 54fffda0     	b.eq	0xf4 <sgemm_unrolled+0xf4>
     144: 9b0b7d2e     	mul	x14, x9, x11
     148: aa1f03ef     	mov	x15, xzr
     14c: 8b0e086e     	add	x14, x3, x14, lsl #2
     150: 14000006     	b	0x168 <sgemm_unrolled+0x168>
     154: 1e202821     	fadd	s1, s1, s0
     158: bc2f68a1     	str	s1, [x5, x15]
     15c: 910011ef     	add	x15, x15, #0x4
     160: eb0f015f     	cmp	x10, x15
     164: 54fffe80     	b.eq	0x134 <sgemm_unrolled+0x134>
     168: bd4001c1     	ldr	s1, [x14]
     16c: bc6f6882     	ldr	s2, [x4, x15]
     170: 7100045f     	cmp	w2, #0x1
     174: 1f020021     	fmadd	s1, s1, s2, s0
     178: 54fffee0     	b.eq	0x154 <sgemm_unrolled+0x154>
     17c: bd4005c2     	ldr	s2, [x14, #0x4]
     180: bc6f69a3     	ldr	s3, [x13, x15]
     184: 7100085f     	cmp	w2, #0x2
     188: 1f030441     	fmadd	s1, s2, s3, s1
     18c: 54fffe40     	b.eq	0x154 <sgemm_unrolled+0x154>
     190: bd4009c2     	ldr	s2, [x14, #0x8]
     194: bc6f6903     	ldr	s3, [x8, x15]
     198: 1f030441     	fmadd	s1, s2, s3, s1
     19c: 17ffffee     	b	0x154 <sgemm_unrolled+0x154>
     1a0: d3427850     	ubfx	x16, x2, #2, #29
     1a4: 1200044f     	and	w15, w2, #0x3
     1a8: 8b080506     	add	x6, x8, x8, lsl #1
     1ac: 510005f1     	sub	w17, w15, #0x1
     1b0: d37ced0d     	lsl	x13, x8, #4
     1b4: d37ef52e     	lsl	x14, x9, #2
     1b8: d37cee07     	lsl	x7, x16, #4
     1bc: 9100062f     	add	x15, x17, #0x1
     1c0: 71001e3f     	cmp	w17, #0x7
     1c4: 927d75f0     	and	x16, x15, #0x1fffffff8
     1c8: 7a412820     	ccmp	w1, #0x1, #0x0, hs
     1cc: d37df111     	lsl	x17, x8, #3
     1d0: d37ef4c1     	lsl	x1, x6, #2
     1d4: 910040f4     	add	x20, x7, #0x10
     1d8: d37ef506     	lsl	x6, x8, #2
     1dc: aa1f03ec     	mov	x12, xzr
     1e0: 8b0b0212     	add	x18, x16, x11
     1e4: 1a9f07e0     	cset	w0, ne
     1e8: 91002067     	add	x7, x3, #0x8
     1ec: 8b140093     	add	x19, x4, x20
     1f0: 8b140074     	add	x20, x3, x20
     1f4: 14000007     	b	0x210 <sgemm_unrolled+0x210>
     1f8: 9100058c     	add	x12, x12, #0x1
     1fc: 8b0e00e7     	add	x7, x7, x14
     200: 8b0e0294     	add	x20, x20, x14
     204: eb0a019f     	cmp	x12, x10
     208: 8b0e0063     	add	x3, x3, x14
     20c: 54fff740     	b.eq	0xf4 <sgemm_unrolled+0xf4>
     210: 9b087d96     	mul	x22, x12, x8
     214: aa1f03f5     	mov	x21, xzr
     218: aa1303f7     	mov	x23, x19
     21c: aa0403f8     	mov	x24, x4
     220: 8b1608b6     	add	x22, x5, x22, lsl #2
     224: 1400000a     	b	0x24c <sgemm_unrolled+0x24c>
     228: 1e232842     	fadd	s2, s2, s3
     22c: 91001318     	add	x24, x24, #0x4
     230: 910012f7     	add	x23, x23, #0x4
     234: 1e222821     	fadd	s1, s1, s2
     238: 1e212800     	fadd	s0, s0, s1
     23c: bc357ac0     	str	s0, [x22, x21, lsl #2]
     240: 910006b5     	add	x21, x21, #0x1
     244: eb0802bf     	cmp	x21, x8
     248: 54fffd80     	b.eq	0x1f8 <sgemm_unrolled+0x1f8>
     24c: 2f00e400     	movi	d0, #0000000000000000
     250: 2f00e401     	movi	d1, #0000000000000000
     254: aa0703f9     	mov	x25, x7
     258: 2f00e402     	movi	d2, #0000000000000000
     25c: 2f00e403     	movi	d3, #0000000000000000
     260: aa1803fa     	mov	x26, x24
     264: 5280007b     	mov	w27, #0x3               // =3
     268: 2d7f1b25     	ldp	s5, s6, [x25, #-0x8]
     26c: 9100137b     	add	x27, x27, #0x4
     270: 2cc24b31     	ldp	s17, s18, [x25], #0x10
     274: bd400344     	ldr	s4, [x26]
     278: bc687b47     	ldr	s7, [x26, x8, lsl #2]
     27c: eb09037f     	cmp	x27, x9
     280: bc716b50     	ldr	s16, [x26, x17]
     284: bc616b53     	ldr	s19, [x26, x1]
     288: 8b0d035a     	add	x26, x26, x13
     28c: 1f040ca3     	fmadd	s3, s5, s4, s3
     290: 1f0708c2     	fmadd	s2, s6, s7, s2
     294: 1f100621     	fmadd	s1, s17, s16, s1
     298: 1f130240     	fmadd	s0, s18, s19, s0
     29c: 54fffe63     	b.lo	0x268 <sgemm_unrolled+0x268>
     2a0: 36000060     	tbz	w0, #0x0, 0x2ac <sgemm_unrolled+0x2ac>
     2a4: aa0b03f9     	mov	x25, x11
     2a8: 1400001d     	b	0x31c <sgemm_unrolled+0x31c>
     2ac: aa1403f9     	mov	x25, x20
     2b0: aa1703fa     	mov	x26, x23
     2b4: aa1003fb     	mov	x27, x16
     2b8: ad7f9f44     	ldp	q4, q7, [x26, #-0x10]
     2bc: f100237b     	subs	x27, x27, #0x8
     2c0: ad7f9b25     	ldp	q5, q6, [x25, #-0x10]
     2c4: 9100835a     	add	x26, x26, #0x20
     2c8: 91008339     	add	x25, x25, #0x20
     2cc: 6e24dca4     	fmul	v4.4s, v5.4s, v4.4s
     2d0: 5e0c0485     	mov	s5, v4.s[1]
     2d4: 1e242863     	fadd	s3, s3, s4
     2d8: 5e140490     	mov	s16, v4.s[2]
     2dc: 5e1c0484     	mov	s4, v4.s[3]
     2e0: 1e252863     	fadd	s3, s3, s5
     2e4: 6e27dcc5     	fmul	v5.4s, v6.4s, v7.4s
     2e8: 1e302863     	fadd	s3, s3, s16
     2ec: 5e1404a6     	mov	s6, v5.s[2]
     2f0: 1e242863     	fadd	s3, s3, s4
     2f4: 5e0c04a4     	mov	s4, v5.s[1]
     2f8: 1e252863     	fadd	s3, s3, s5
     2fc: 1e242863     	fadd	s3, s3, s4
     300: 5e1c04a4     	mov	s4, v5.s[3]
     304: 1e262863     	fadd	s3, s3, s6
     308: 1e242863     	fadd	s3, s3, s4
     30c: 54fffd61     	b.ne	0x2b8 <sgemm_unrolled+0x2b8>
     310: eb1001ff     	cmp	x15, x16
     314: aa1203f9     	mov	x25, x18
     318: 54fff880     	b.eq	0x228 <sgemm_unrolled+0x228>
     31c: 9b197cda     	mul	x26, x6, x25
     320: 8b19087b     	add	x27, x3, x25, lsl #2
     324: bc404764     	ldr	s4, [x27], #0x4
     328: bc7a6b05     	ldr	s5, [x24, x26]
     32c: 11000739     	add	w25, w25, #0x1
     330: 8b06035a     	add	x26, x26, x6
     334: 1f050c83     	fmadd	s3, s4, s5, s3
     338: 6b02033f     	cmp	w25, w2
     33c: 54ffff4b     	b.lt	0x324 <sgemm_unrolled+0x324>
     340: 17ffffba     	b	0x228 <sgemm_unrolled+0x228>
     344: 9ba07d08     	umull	x8, w8, w0
     348: a9444ff4     	ldp	x20, x19, [sp, #0x40]
     34c: a94357f6     	ldp	x22, x21, [sp, #0x30]
     350: aa0503e0     	mov	x0, x5
     354: a9425ff8     	ldp	x24, x23, [sp, #0x20]
     358: 2a1f03e1     	mov	w1, wzr
     35c: a94167fa     	ldp	x26, x25, [sp, #0x10]
     360: d37ef502     	lsl	x2, x8, #2
     364: f84507fb     	ldr	x27, [sp], #0x50
     368: 14000000     	b	0x368 <sgemm_unrolled+0x368>
