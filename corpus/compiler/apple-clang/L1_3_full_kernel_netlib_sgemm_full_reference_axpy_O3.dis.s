
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_reference_axpy>:
       0: d10203ff     	sub	sp, sp, #0x80
       4: fd000be8     	str	d8, [sp, #0x10]
       8: a9027bfd     	stp	x29, x30, [sp, #0x20]
       c: a9036ffc     	stp	x28, x27, [sp, #0x30]
      10: a90467fa     	stp	x26, x25, [sp, #0x40]
      14: a9055ff8     	stp	x24, x23, [sp, #0x50]
      18: a90657f6     	stp	x22, x21, [sp, #0x60]
      1c: a9074ff4     	stp	x20, x19, [sp, #0x70]
      20: 910083fd     	add	x29, sp, #0x20
      24: 1e204008     	fmov	s8, s0
      28: 1e202028     	fcmp	s1, #0.0
      2c: aa0703f5     	mov	x21, x7
      30: aa0503f3     	mov	x19, x5
      34: aa0303f4     	mov	x20, x3
      38: 2a0203f8     	mov	w24, w2
      3c: 2a0103f6     	mov	w22, w1
      40: 2a0003fa     	mov	w26, w0
      44: f90007e6     	str	x6, [sp, #0x8]
      48: 54000261     	b.ne	0x94 <sgemm_full_reference_axpy+0x94>
      4c: 7100075f     	cmp	w26, #0x1
      50: 54001e4b     	b.lt	0x418 <sgemm_full_reference_axpy+0x418>
      54: 710006df     	cmp	w22, #0x1
      58: 54001e0b     	b.lt	0x418 <sgemm_full_reference_axpy+0x418>
      5c: 2a0403e8     	mov	w8, w4
      60: d37e7edb     	ubfiz	x27, x22, #2, #32
      64: 2a1a03f7     	mov	w23, w26
      68: 937e7d19     	sbfiz	x25, x8, #2, #32
      6c: aa1403fc     	mov	x28, x20
      70: f81f83a4     	stur	x4, [x29, #-0x8]
      74: aa1c03e0     	mov	x0, x28
      78: 2a1f03e1     	mov	w1, wzr
      7c: aa1b03e2     	mov	x2, x27
      80: 94000000     	bl	0x80 <sgemm_full_reference_axpy+0x80>
      84: f10006f7     	subs	x23, x23, #0x1
      88: 8b19039c     	add	x28, x28, x25
      8c: 54ffff41     	b.ne	0x74 <sgemm_full_reference_axpy+0x74>
      90: 14000006     	b	0xa8 <sgemm_full_reference_axpy+0xa8>
      94: 1e2e1000     	fmov	s0, #1.00000000
      98: f81f83a4     	stur	x4, [x29, #-0x8]
      9c: 1e202020     	fcmp	s1, s0
      a0: 7a411b48     	ccmp	w26, #0x1, #0x8, ne
      a4: 54000a2a     	b.ge	0x1e8 <sgemm_full_reference_axpy+0x1e8>
      a8: f85f83af     	ldur	x15, [x29, #-0x8]
      ac: 7100075f     	cmp	w26, #0x1
      b0: 54001b4b     	b.lt	0x418 <sgemm_full_reference_axpy+0x418>
      b4: 7100071f     	cmp	w24, #0x1
      b8: 54001b0b     	b.lt	0x418 <sgemm_full_reference_axpy+0x418>
      bc: 710006df     	cmp	w22, #0x1
      c0: 54001acb     	b.lt	0x418 <sgemm_full_reference_axpy+0x418>
      c4: b94063aa     	ldr	w10, [x29, #0x60]
      c8: f94007e8     	ldr	x8, [sp, #0x8]
      cc: 93407de2     	sxtw	x2, w15
      d0: 710022df     	cmp	w22, #0x8
      d4: 2a1803e9     	mov	w9, w24
      d8: 93407d51     	sxtw	x17, w10
      dc: 93407d0b     	sxtw	x11, w8
      e0: 2a1a03e8     	mov	w8, w26
      e4: 54000e02     	b.hs	0x2a4 <sgemm_full_reference_axpy+0x2a4>
      e8: d37ef56b     	lsl	x11, x11, #2
      ec: d37ef62c     	lsl	x12, x17, #2
      f0: aa1f03ea     	mov	x10, xzr
      f4: 910032ad     	add	x13, x21, #0xc
      f8: 14000005     	b	0x10c <sgemm_full_reference_axpy+0x10c>
      fc: 9100054a     	add	x10, x10, #0x1
     100: 8b0b0273     	add	x19, x19, x11
     104: eb08015f     	cmp	x10, x8
     108: 54001880     	b.eq	0x418 <sgemm_full_reference_axpy+0x418>
     10c: 9b027d4e     	mul	x14, x10, x2
     110: aa0d03ef     	mov	x15, x13
     114: aa1303f0     	mov	x16, x19
     118: aa0903f1     	mov	x17, x9
     11c: 8b0e0a8e     	add	x14, x20, x14, lsl #2
     120: 14000005     	b	0x134 <sgemm_full_reference_axpy+0x134>
     124: f1000631     	subs	x17, x17, #0x1
     128: 91001210     	add	x16, x16, #0x4
     12c: 8b0c01ef     	add	x15, x15, x12
     130: 54fffe60     	b.eq	0xfc <sgemm_full_reference_axpy+0xfc>
     134: bd400200     	ldr	s0, [x16]
     138: 1e202008     	fcmp	s0, #0.0
     13c: 54ffff40     	b.eq	0x124 <sgemm_full_reference_axpy+0x124>
     140: 1e280800     	fmul	s0, s0, s8
     144: bc5f41e1     	ldur	s1, [x15, #-0xc]
     148: bd4001c2     	ldr	s2, [x14]
     14c: 710006df     	cmp	w22, #0x1
     150: 1f010801     	fmadd	s1, s0, s1, s2
     154: bd0001c1     	str	s1, [x14]
     158: 54fffe60     	b.eq	0x124 <sgemm_full_reference_axpy+0x124>
     15c: bc5f81e1     	ldur	s1, [x15, #-0x8]
     160: bd4005c2     	ldr	s2, [x14, #0x4]
     164: 71000adf     	cmp	w22, #0x2
     168: 1f010801     	fmadd	s1, s0, s1, s2
     16c: bd0005c1     	str	s1, [x14, #0x4]
     170: 54fffda0     	b.eq	0x124 <sgemm_full_reference_axpy+0x124>
     174: bc5fc1e1     	ldur	s1, [x15, #-0x4]
     178: bd4009c2     	ldr	s2, [x14, #0x8]
     17c: 71000edf     	cmp	w22, #0x3
     180: 1f010801     	fmadd	s1, s0, s1, s2
     184: bd0009c1     	str	s1, [x14, #0x8]
     188: 54fffce0     	b.eq	0x124 <sgemm_full_reference_axpy+0x124>
     18c: bd4001e1     	ldr	s1, [x15]
     190: bd400dc2     	ldr	s2, [x14, #0xc]
     194: 710012df     	cmp	w22, #0x4
     198: 1f010801     	fmadd	s1, s0, s1, s2
     19c: bd000dc1     	str	s1, [x14, #0xc]
     1a0: 54fffc20     	b.eq	0x124 <sgemm_full_reference_axpy+0x124>
     1a4: bd4005e1     	ldr	s1, [x15, #0x4]
     1a8: bd4011c2     	ldr	s2, [x14, #0x10]
     1ac: 710016df     	cmp	w22, #0x5
     1b0: 1f010801     	fmadd	s1, s0, s1, s2
     1b4: bd0011c1     	str	s1, [x14, #0x10]
     1b8: 54fffb60     	b.eq	0x124 <sgemm_full_reference_axpy+0x124>
     1bc: bd4009e1     	ldr	s1, [x15, #0x8]
     1c0: bd4015c2     	ldr	s2, [x14, #0x14]
     1c4: 71001adf     	cmp	w22, #0x6
     1c8: 1f010801     	fmadd	s1, s0, s1, s2
     1cc: bd0015c1     	str	s1, [x14, #0x14]
     1d0: 54fffaa0     	b.eq	0x124 <sgemm_full_reference_axpy+0x124>
     1d4: bd400de1     	ldr	s1, [x15, #0xc]
     1d8: bd4019c2     	ldr	s2, [x14, #0x18]
     1dc: 1f010800     	fmadd	s0, s0, s1, s2
     1e0: bd0019c0     	str	s0, [x14, #0x18]
     1e4: 17ffffd0     	b	0x124 <sgemm_full_reference_axpy+0x124>
     1e8: f85f83a8     	ldur	x8, [x29, #-0x8]
     1ec: 710006df     	cmp	w22, #0x1
     1f0: 5400114b     	b.lt	0x418 <sgemm_full_reference_axpy+0x418>
     1f4: 71001edf     	cmp	w22, #0x7
     1f8: 2a1a03e9     	mov	w9, w26
     1fc: 93407d08     	sxtw	x8, w8
     200: d37ef508     	lsl	x8, x8, #2
     204: 540011c8     	b.hi	0x43c <sgemm_full_reference_axpy+0x43c>
     208: 9100328a     	add	x10, x20, #0xc
     20c: 14000004     	b	0x21c <sgemm_full_reference_axpy+0x21c>
     210: f1000529     	subs	x9, x9, #0x1
     214: 8b08014a     	add	x10, x10, x8
     218: 54fff480     	b.eq	0xa8 <sgemm_full_reference_axpy+0xa8>
     21c: bc5f4140     	ldur	s0, [x10, #-0xc]
     220: 710006df     	cmp	w22, #0x1
     224: 1e210800     	fmul	s0, s0, s1
     228: bc1f4140     	stur	s0, [x10, #-0xc]
     22c: 54ffff20     	b.eq	0x210 <sgemm_full_reference_axpy+0x210>
     230: bc5f8140     	ldur	s0, [x10, #-0x8]
     234: 71000adf     	cmp	w22, #0x2
     238: 1e210800     	fmul	s0, s0, s1
     23c: bc1f8140     	stur	s0, [x10, #-0x8]
     240: 54fffe80     	b.eq	0x210 <sgemm_full_reference_axpy+0x210>
     244: bc5fc140     	ldur	s0, [x10, #-0x4]
     248: 71000edf     	cmp	w22, #0x3
     24c: 1e210800     	fmul	s0, s0, s1
     250: bc1fc140     	stur	s0, [x10, #-0x4]
     254: 54fffde0     	b.eq	0x210 <sgemm_full_reference_axpy+0x210>
     258: bd400140     	ldr	s0, [x10]
     25c: 710012df     	cmp	w22, #0x4
     260: 1e210800     	fmul	s0, s0, s1
     264: bd000140     	str	s0, [x10]
     268: 54fffd40     	b.eq	0x210 <sgemm_full_reference_axpy+0x210>
     26c: bd400540     	ldr	s0, [x10, #0x4]
     270: 710016df     	cmp	w22, #0x5
     274: 1e210800     	fmul	s0, s0, s1
     278: bd000540     	str	s0, [x10, #0x4]
     27c: 54fffca0     	b.eq	0x210 <sgemm_full_reference_axpy+0x210>
     280: bd400940     	ldr	s0, [x10, #0x8]
     284: 71001adf     	cmp	w22, #0x6
     288: 1e210800     	fmul	s0, s0, s1
     28c: bd000940     	str	s0, [x10, #0x8]
     290: 54fffc00     	b.eq	0x210 <sgemm_full_reference_axpy+0x210>
     294: bd400d40     	ldr	s0, [x10, #0xc]
     298: 1e210800     	fmul	s0, s0, s1
     29c: bd000d40     	str	s0, [x10, #0xc]
     2a0: 17ffffdc     	b	0x210 <sgemm_full_reference_axpy+0x210>
     2a4: d100052e     	sub	x14, x9, #0x1
     2a8: 2a1603ed     	mov	w13, w22
     2ac: d37ef442     	lsl	x2, x2, #2
     2b0: 9b1135c0     	madd	x0, x14, x17, x13
     2b4: d34379b2     	ubfx	x18, x13, #3, #28
     2b8: 937e7dee     	sbfiz	x14, x15, #2, #32
     2bc: 8b364a8f     	add	x15, x20, w22, uxtw #2
     2c0: d37ef631     	lsl	x17, x17, #2
     2c4: aa1f03ec     	mov	x12, xzr
     2c8: d37bea44     	lsl	x4, x18, #5
     2cc: 927d6db2     	and	x18, x13, #0x7ffffff8
     2d0: 910042b0     	add	x16, x21, #0x10
     2d4: 91004281     	add	x1, x20, #0x10
     2d8: cb1201a5     	sub	x5, x13, x18
     2dc: aa1403e6     	mov	x6, x20
     2e0: 8b0402a3     	add	x3, x21, x4
     2e4: 8b040284     	add	x4, x20, x4
     2e8: 8b000aa0     	add	x0, x21, x0, lsl #2
     2ec: 14000007     	b	0x308 <sgemm_full_reference_axpy+0x308>
     2f0: 9100058c     	add	x12, x12, #0x1
     2f4: 8b020021     	add	x1, x1, x2
     2f8: 8b020084     	add	x4, x4, x2
     2fc: eb08019f     	cmp	x12, x8
     300: 8b0200c6     	add	x6, x6, x2
     304: 540008a0     	b.eq	0x418 <sgemm_full_reference_axpy+0x418>
     308: 9b0c7dc7     	mul	x7, x14, x12
     30c: 9b0b7d96     	mul	x22, x12, x11
     310: 8b0701f7     	add	x23, x15, x7
     314: 8b070298     	add	x24, x20, x7
     318: eb1502ff     	cmp	x23, x21
     31c: 8b160a67     	add	x7, x19, x22, lsl #2
     320: fa408302     	ccmp	x24, x0, #0x2, hi
     324: 54000503     	b.lo	0x3c4 <sgemm_full_reference_axpy+0x3c4>
     328: 37f804ea     	tbnz	w10, #0x1f, 0x3c4 <sgemm_full_reference_axpy+0x3c4>
     32c: aa1f03f6     	mov	x22, xzr
     330: aa0303f7     	mov	x23, x3
     334: aa1003f8     	mov	x24, x16
     338: 14000006     	b	0x350 <sgemm_full_reference_axpy+0x350>
     33c: 910006d6     	add	x22, x22, #0x1
     340: 8b110318     	add	x24, x24, x17
     344: 8b1102f7     	add	x23, x23, x17
     348: eb0902df     	cmp	x22, x9
     34c: 54fffd20     	b.eq	0x2f0 <sgemm_full_reference_axpy+0x2f0>
     350: bc7678e0     	ldr	s0, [x7, x22, lsl #2]
     354: 1e202008     	fcmp	s0, #0.0
     358: 54ffff20     	b.eq	0x33c <sgemm_full_reference_axpy+0x33c>
     35c: 1e280800     	fmul	s0, s0, s8
     360: aa1203f9     	mov	x25, x18
     364: aa0103fa     	mov	x26, x1
     368: aa1803fb     	mov	x27, x24
     36c: 4e040401     	dup	v1.4s, v0.s[0]
     370: ad7f9742     	ldp	q2, q5, [x26, #-0x10]
     374: f1002339     	subs	x25, x25, #0x8
     378: ad7f9363     	ldp	q3, q4, [x27, #-0x10]
     37c: 9100837b     	add	x27, x27, #0x20
     380: 4e21cc62     	fmla	v2.4s, v3.4s, v1.4s
     384: 4e21cc85     	fmla	v5.4s, v4.4s, v1.4s
     388: ad3f9742     	stp	q2, q5, [x26, #-0x10]
     38c: 9100835a     	add	x26, x26, #0x20
     390: 54ffff01     	b.ne	0x370 <sgemm_full_reference_axpy+0x370>
     394: eb1201bf     	cmp	x13, x18
     398: 54fffd20     	b.eq	0x33c <sgemm_full_reference_axpy+0x33c>
     39c: aa0503f9     	mov	x25, x5
     3a0: aa0403fa     	mov	x26, x4
     3a4: aa1703fb     	mov	x27, x23
     3a8: bc404761     	ldr	s1, [x27], #0x4
     3ac: bd400342     	ldr	s2, [x26]
     3b0: f1000739     	subs	x25, x25, #0x1
     3b4: 1f010801     	fmadd	s1, s0, s1, s2
     3b8: bc004741     	str	s1, [x26], #0x4
     3bc: 54ffff61     	b.ne	0x3a8 <sgemm_full_reference_axpy+0x3a8>
     3c0: 17ffffdf     	b	0x33c <sgemm_full_reference_axpy+0x33c>
     3c4: aa1f03f6     	mov	x22, xzr
     3c8: aa1503f7     	mov	x23, x21
     3cc: 14000005     	b	0x3e0 <sgemm_full_reference_axpy+0x3e0>
     3d0: 910006d6     	add	x22, x22, #0x1
     3d4: 8b1102f7     	add	x23, x23, x17
     3d8: eb0902df     	cmp	x22, x9
     3dc: 54fff8a0     	b.eq	0x2f0 <sgemm_full_reference_axpy+0x2f0>
     3e0: bc7678e0     	ldr	s0, [x7, x22, lsl #2]
     3e4: 1e202008     	fcmp	s0, #0.0
     3e8: 54ffff40     	b.eq	0x3d0 <sgemm_full_reference_axpy+0x3d0>
     3ec: 1e280800     	fmul	s0, s0, s8
     3f0: aa1703f8     	mov	x24, x23
     3f4: aa0603f9     	mov	x25, x6
     3f8: aa0d03fa     	mov	x26, x13
     3fc: bc404701     	ldr	s1, [x24], #0x4
     400: bd400322     	ldr	s2, [x25]
     404: f100075a     	subs	x26, x26, #0x1
     408: 1f010801     	fmadd	s1, s0, s1, s2
     40c: bc004721     	str	s1, [x25], #0x4
     410: 54ffff61     	b.ne	0x3fc <sgemm_full_reference_axpy+0x3fc>
     414: 17ffffef     	b	0x3d0 <sgemm_full_reference_axpy+0x3d0>
     418: a9474ff4     	ldp	x20, x19, [sp, #0x70]
     41c: fd400be8     	ldr	d8, [sp, #0x10]
     420: a94657f6     	ldp	x22, x21, [sp, #0x60]
     424: a9455ff8     	ldp	x24, x23, [sp, #0x50]
     428: a94467fa     	ldp	x26, x25, [sp, #0x40]
     42c: a9436ffc     	ldp	x28, x27, [sp, #0x30]
     430: a9427bfd     	ldp	x29, x30, [sp, #0x20]
     434: 910203ff     	add	sp, sp, #0x80
     438: d65f03c0     	ret
     43c: 2a1603ed     	mov	w13, w22
     440: 927d6daa     	and	x10, x13, #0x7ffffff8
     444: eb0a01ab     	subs	x11, x13, x10
     448: 54000201     	b.ne	0x488 <sgemm_full_reference_axpy+0x488>
     44c: 9100428c     	add	x12, x20, #0x10
     450: aa0c03ed     	mov	x13, x12
     454: aa0a03ee     	mov	x14, x10
     458: ad7f89a0     	ldp	q0, q2, [x13, #-0x10]
     45c: f10021ce     	subs	x14, x14, #0x8
     460: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     464: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     468: ad3f89a0     	stp	q0, q2, [x13, #-0x10]
     46c: 910081ad     	add	x13, x13, #0x20
     470: 54ffff41     	b.ne	0x458 <sgemm_full_reference_axpy+0x458>
     474: 9100056b     	add	x11, x11, #0x1
     478: 8b08018c     	add	x12, x12, x8
     47c: eb09017f     	cmp	x11, x9
     480: 54fffe81     	b.ne	0x450 <sgemm_full_reference_axpy+0x450>
     484: 17ffff09     	b	0xa8 <sgemm_full_reference_axpy+0xa8>
     488: d34379ad     	ubfx	x13, x13, #3, #28
     48c: aa1f03ec     	mov	x12, xzr
     490: 9100428e     	add	x14, x20, #0x10
     494: 8b0d168d     	add	x13, x20, x13, lsl #5
     498: aa0a03ef     	mov	x15, x10
     49c: aa0e03f0     	mov	x16, x14
     4a0: ad7f8a00     	ldp	q0, q2, [x16, #-0x10]
     4a4: f10021ef     	subs	x15, x15, #0x8
     4a8: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     4ac: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     4b0: ad3f8a00     	stp	q0, q2, [x16, #-0x10]
     4b4: 91008210     	add	x16, x16, #0x20
     4b8: 54ffff41     	b.ne	0x4a0 <sgemm_full_reference_axpy+0x4a0>
     4bc: aa0b03ef     	mov	x15, x11
     4c0: aa0d03f0     	mov	x16, x13
     4c4: bd400200     	ldr	s0, [x16]
     4c8: f10005ef     	subs	x15, x15, #0x1
     4cc: 1e210800     	fmul	s0, s0, s1
     4d0: bc004600     	str	s0, [x16], #0x4
     4d4: 54ffff81     	b.ne	0x4c4 <sgemm_full_reference_axpy+0x4c4>
     4d8: 9100058c     	add	x12, x12, #0x1
     4dc: 8b0801ce     	add	x14, x14, x8
     4e0: 8b0801ad     	add	x13, x13, x8
     4e4: eb09019f     	cmp	x12, x9
     4e8: 54fffd81     	b.ne	0x498 <sgemm_full_reference_axpy+0x498>
     4ec: 17fffeef     	b	0xa8 <sgemm_full_reference_axpy+0xa8>
