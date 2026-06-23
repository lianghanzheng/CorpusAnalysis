
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_tiled>:
       0: d10343ff     	sub	sp, sp, #0xd0
       4: a9077bfd     	stp	x29, x30, [sp, #0x70]
       8: a9086ffc     	stp	x28, x27, [sp, #0x80]
       c: a90967fa     	stp	x26, x25, [sp, #0x90]
      10: a90a5ff8     	stp	x24, x23, [sp, #0xa0]
      14: a90b57f6     	stp	x22, x21, [sp, #0xb0]
      18: a90c4ff4     	stp	x20, x19, [sp, #0xc0]
      1c: 7100041f     	cmp	w0, #0x1
      20: f9002fe3     	str	x3, [sp, #0x58]
      24: 5400280b     	b.lt	0x524 <sgemm_full_tiled+0x524>
      28: 7100043f     	cmp	w1, #0x1
      2c: 540027cb     	b.lt	0x524 <sgemm_full_tiled+0x524>
      30: 7100045f     	cmp	w2, #0x1
      34: 5400278b     	b.lt	0x524 <sgemm_full_tiled+0x524>
      38: 7100043f     	cmp	w1, #0x1
      3c: 2a0103e8     	mov	w8, w1
      40: 2a0203e9     	mov	w9, w2
      44: 2a0003fd     	mov	w29, w0
      48: 54001a81     	b.ne	0x398 <sgemm_full_tiled+0x398>
      4c: d37be90a     	lsl	x10, x8, #5
      50: d379e12b     	lsl	x11, x9, #7
      54: d37ef52c     	lsl	x12, x9, #2
      58: d37ef50e     	lsl	x14, x8, #2
      5c: aa1f03e3     	mov	x3, xzr
      60: a90193fd     	stp	x29, x4, [sp, #0x18]
      64: f90027ea     	str	x10, [sp, #0x48]
      68: d379e10a     	lsl	x10, x8, #7
      6c: f90033ea     	str	x10, [sp, #0x60]
      70: 9100408a     	add	x10, x4, #0x10
      74: a900afea     	stp	x10, x11, [sp, #0x8]
      78: f9402fea     	ldr	x10, [sp, #0x58]
      7c: 9100414a     	add	x10, x10, #0x10
      80: f9001bea     	str	x10, [sp, #0x30]
      84: 1400000b     	b	0xb0 <sgemm_full_tiled+0xb0>
      88: a94177eb     	ldp	x11, x29, [sp, #0x10]
      8c: f94013e4     	ldr	x4, [sp, #0x20]
      90: a942abe3     	ldp	x3, x10, [sp, #0x28]
      94: 8b0b014a     	add	x10, x10, x11
      98: eb1d007f     	cmp	x3, x29
      9c: f9001bea     	str	x10, [sp, #0x30]
      a0: f9402fea     	ldr	x10, [sp, #0x58]
      a4: 8b0b014a     	add	x10, x10, x11
      a8: f9002fea     	str	x10, [sp, #0x58]
      ac: 540023c2     	b.hs	0x524 <sgemm_full_tiled+0x524>
      b0: 9100806a     	add	x10, x3, #0x20
      b4: f94007ef     	ldr	x15, [sp, #0x8]
      b8: aa1f03ed     	mov	x13, xzr
      bc: eb1d015f     	cmp	x10, x29
      c0: aa0403f7     	mov	x23, x4
      c4: f90017ea     	str	x10, [sp, #0x28]
      c8: 9a9d3141     	csel	x1, x10, x29, lo
      cc: f90037e3     	str	x3, [sp, #0x68]
      d0: 14000007     	b	0xec <sgemm_full_tiled+0xec>
      d4: a943bfed     	ldp	x13, x15, [sp, #0x38]
      d8: f9402bf7     	ldr	x23, [sp, #0x50]
      dc: 910202f7     	add	x23, x23, #0x80
      e0: eb0801bf     	cmp	x13, x8
      e4: 910201ef     	add	x15, x15, #0x80
      e8: 54fffd02     	b.hs	0x88 <sgemm_full_tiled+0x88>
      ec: 910081aa     	add	x10, x13, #0x20
      f0: f9402ff6     	ldr	x22, [sp, #0x58]
      f4: f9401be2     	ldr	x2, [sp, #0x30]
      f8: eb08015f     	cmp	x10, x8
      fc: aa1f03f4     	mov	x20, xzr
     100: aa1f03f5     	mov	x21, xzr
     104: aa1f03fd     	mov	x29, xzr
     108: 9a883159     	csel	x25, x10, x8, lo
     10c: 5280003b     	mov	w27, #0x1               // =1
     110: 5280041c     	mov	w28, #0x20              // =32
     114: f9002bf7     	str	x23, [sp, #0x50]
     118: a903bfea     	stp	x10, x15, [sp, #0x38]
     11c: 1400000d     	b	0x150 <sgemm_full_tiled+0x150>
     120: a9460fea     	ldp	x10, x3, [sp, #0x60]
     124: 910006b5     	add	x21, x21, #0x1
     128: 9100839c     	add	x28, x28, #0x20
     12c: 9100837b     	add	x27, x27, #0x20
     130: d1008294     	sub	x20, x20, #0x20
     134: 910201ef     	add	x15, x15, #0x80
     138: 91020042     	add	x2, x2, #0x80
     13c: eb09017f     	cmp	x11, x9
     140: 8b0a02f7     	add	x23, x23, x10
     144: 910202d6     	add	x22, x22, #0x80
     148: aa0b03fd     	mov	x29, x11
     14c: 54fffc42     	b.hs	0xd4 <sgemm_full_tiled+0xd4>
     150: eb09039f     	cmp	x28, x9
     154: 910083ab     	add	x11, x29, #0x20
     158: b24003b1     	orr	x17, x29, #0x1
     15c: 9a89338a     	csel	x10, x28, x9, lo
     160: eb1b015f     	cmp	x10, x27
     164: 9a9b814a     	csel	x10, x10, x27, hi
     168: eb09017f     	cmp	x11, x9
     16c: 9a893170     	csel	x16, x11, x9, lo
     170: eb11021f     	cmp	x16, x17
     174: aa1603f1     	mov	x17, x22
     178: 9a9d8600     	csinc	x0, x16, x29, hi
     17c: cb151412     	sub	x18, x0, x21, lsl #5
     180: f1001e5f     	cmp	x18, #0x7
     184: 54000348     	b.hi	0x1ec <sgemm_full_tiled+0x1ec>
     188: 9b087c6a     	mul	x10, x3, x8
     18c: aa1703f2     	mov	x18, x23
     190: aa0d03e0     	mov	x0, x13
     194: 8b0a08aa     	add	x10, x5, x10, lsl #2
     198: bc607940     	ldr	s0, [x10, x0, lsl #2]
     19c: aa1103e4     	mov	x4, x17
     1a0: aa1203e6     	mov	x6, x18
     1a4: aa1d03e7     	mov	x7, x29
     1a8: bc404481     	ldr	s1, [x4], #0x4
     1ac: bd4000c2     	ldr	s2, [x6]
     1b0: 910004e7     	add	x7, x7, #0x1
     1b4: 8b0e00c6     	add	x6, x6, x14
     1b8: 1f020020     	fmadd	s0, s1, s2, s0
     1bc: eb1000ff     	cmp	x7, x16
     1c0: 54ffff43     	b.lo	0x1a8 <sgemm_full_tiled+0x1a8>
     1c4: bc207940     	str	s0, [x10, x0, lsl #2]
     1c8: 91000400     	add	x0, x0, #0x1
     1cc: 91001252     	add	x18, x18, #0x4
     1d0: eb19001f     	cmp	x0, x25
     1d4: 54fffe23     	b.lo	0x198 <sgemm_full_tiled+0x198>
     1d8: 91000463     	add	x3, x3, #0x1
     1dc: 8b0c0231     	add	x17, x17, x12
     1e0: eb01007f     	cmp	x3, x1
     1e4: 54fffd23     	b.lo	0x188 <sgemm_full_tiled+0x188>
     1e8: 17ffffce     	b	0x120 <sgemm_full_tiled+0x120>
     1ec: 8b140143     	add	x3, x10, x20
     1f0: 92400944     	and	x4, x10, #0x7
     1f4: 92400811     	and	x17, x0, #0x7
     1f8: cb040060     	sub	x0, x3, x4
     1fc: b40007b1     	cbz	x17, 0x2f0 <sgemm_full_tiled+0x2f0>
     200: a94493e3     	ldp	x3, x4, [sp, #0x48]
     204: d343fd4a     	lsr	x10, x10, #3
     208: 9b0a1067     	madd	x7, x3, x10, x4
     20c: cb11024a     	sub	x10, x18, x17
     210: f9402fe3     	ldr	x3, [sp, #0x58]
     214: f94037f1     	ldr	x17, [sp, #0x68]
     218: 8b0a03bd     	add	x29, x29, x10
     21c: aa0203f2     	mov	x18, x2
     220: 9b087e2a     	mul	x10, x17, x8
     224: aa0703e4     	mov	x4, x7
     228: aa0d03e6     	mov	x6, x13
     22c: 8b0a08b3     	add	x19, x5, x10, lsl #2
     230: aa0f03ea     	mov	x10, x15
     234: bc667a60     	ldr	s0, [x19, x6, lsl #2]
     238: aa1203f8     	mov	x24, x18
     23c: aa0a03fa     	mov	x26, x10
     240: aa0003fe     	mov	x30, x0
     244: ad7f9341     	ldp	q1, q4, [x26, #-0x10]
     248: f10023de     	subs	x30, x30, #0x8
     24c: ad7f8f02     	ldp	q2, q3, [x24, #-0x10]
     250: 9100835a     	add	x26, x26, #0x20
     254: 91008318     	add	x24, x24, #0x20
     258: 6e21dc41     	fmul	v1.4s, v2.4s, v1.4s
     25c: 5e0c0422     	mov	s2, v1.s[1]
     260: 1e212800     	fadd	s0, s0, s1
     264: 5e140425     	mov	s5, v1.s[2]
     268: 5e1c0421     	mov	s1, v1.s[3]
     26c: 1e222800     	fadd	s0, s0, s2
     270: 6e24dc62     	fmul	v2.4s, v3.4s, v4.4s
     274: 1e252800     	fadd	s0, s0, s5
     278: 5e140443     	mov	s3, v2.s[2]
     27c: 1e212800     	fadd	s0, s0, s1
     280: 5e0c0441     	mov	s1, v2.s[1]
     284: 1e222800     	fadd	s0, s0, s2
     288: 1e212800     	fadd	s0, s0, s1
     28c: 5e1c0441     	mov	s1, v2.s[3]
     290: 1e232800     	fadd	s0, s0, s3
     294: 1e212800     	fadd	s0, s0, s1
     298: 54fffd61     	b.ne	0x244 <sgemm_full_tiled+0x244>
     29c: aa0403f8     	mov	x24, x4
     2a0: aa1d03fa     	mov	x26, x29
     2a4: bc7a7861     	ldr	s1, [x3, x26, lsl #2]
     2a8: bd400302     	ldr	s2, [x24]
     2ac: 9100075a     	add	x26, x26, #0x1
     2b0: eb10035f     	cmp	x26, x16
     2b4: 8b0e0318     	add	x24, x24, x14
     2b8: 1f020020     	fmadd	s0, s1, s2, s0
     2bc: 54ffff43     	b.lo	0x2a4 <sgemm_full_tiled+0x2a4>
     2c0: bc267a60     	str	s0, [x19, x6, lsl #2]
     2c4: 910004c6     	add	x6, x6, #0x1
     2c8: 9100114a     	add	x10, x10, #0x4
     2cc: eb1900df     	cmp	x6, x25
     2d0: 91001084     	add	x4, x4, #0x4
     2d4: 54fffb03     	b.lo	0x234 <sgemm_full_tiled+0x234>
     2d8: 91000631     	add	x17, x17, #0x1
     2dc: 8b0c0252     	add	x18, x18, x12
     2e0: 8b0c0063     	add	x3, x3, x12
     2e4: eb01023f     	cmp	x17, x1
     2e8: 54fff9c3     	b.lo	0x220 <sgemm_full_tiled+0x220>
     2ec: 17ffff8d     	b	0x120 <sgemm_full_tiled+0x120>
     2f0: f94037f1     	ldr	x17, [sp, #0x68]
     2f4: aa0203f0     	mov	x16, x2
     2f8: 9b087e2a     	mul	x10, x17, x8
     2fc: aa0f03e4     	mov	x4, x15
     300: aa0d03e6     	mov	x6, x13
     304: 8b0a08a3     	add	x3, x5, x10, lsl #2
     308: bc667860     	ldr	s0, [x3, x6, lsl #2]
     30c: aa1003f2     	mov	x18, x16
     310: aa0403ea     	mov	x10, x4
     314: aa0003e7     	mov	x7, x0
     318: ad7f9141     	ldp	q1, q4, [x10, #-0x10]
     31c: f10020e7     	subs	x7, x7, #0x8
     320: ad7f8e42     	ldp	q2, q3, [x18, #-0x10]
     324: 9100814a     	add	x10, x10, #0x20
     328: 91008252     	add	x18, x18, #0x20
     32c: 6e21dc41     	fmul	v1.4s, v2.4s, v1.4s
     330: 5e0c0422     	mov	s2, v1.s[1]
     334: 1e212800     	fadd	s0, s0, s1
     338: 5e140425     	mov	s5, v1.s[2]
     33c: 5e1c0421     	mov	s1, v1.s[3]
     340: 1e222800     	fadd	s0, s0, s2
     344: 6e24dc62     	fmul	v2.4s, v3.4s, v4.4s
     348: 1e252800     	fadd	s0, s0, s5
     34c: 5e140443     	mov	s3, v2.s[2]
     350: 1e212800     	fadd	s0, s0, s1
     354: 5e0c0441     	mov	s1, v2.s[1]
     358: 1e222800     	fadd	s0, s0, s2
     35c: 1e212800     	fadd	s0, s0, s1
     360: 5e1c0441     	mov	s1, v2.s[3]
     364: 1e232800     	fadd	s0, s0, s3
     368: 1e212800     	fadd	s0, s0, s1
     36c: 54fffd61     	b.ne	0x318 <sgemm_full_tiled+0x318>
     370: bc267860     	str	s0, [x3, x6, lsl #2]
     374: 910004c6     	add	x6, x6, #0x1
     378: 91001084     	add	x4, x4, #0x4
     37c: eb1900df     	cmp	x6, x25
     380: 54fffc43     	b.lo	0x308 <sgemm_full_tiled+0x308>
     384: 91000631     	add	x17, x17, #0x1
     388: 8b0c0210     	add	x16, x16, x12
     38c: eb01023f     	cmp	x17, x1
     390: 54fffb43     	b.lo	0x2f8 <sgemm_full_tiled+0x2f8>
     394: 17ffff63     	b	0x120 <sgemm_full_tiled+0x120>
     398: d379e12b     	lsl	x11, x9, #7
     39c: d37ef52c     	lsl	x12, x9, #2
     3a0: d379e10d     	lsl	x13, x8, #7
     3a4: d37ef50e     	lsl	x14, x8, #2
     3a8: aa1f03ef     	mov	x15, xzr
     3ac: 14000007     	b	0x3c8 <sgemm_full_tiled+0x3c8>
     3b0: f9402fea     	ldr	x10, [sp, #0x58]
     3b4: eb1d021f     	cmp	x16, x29
     3b8: aa1003ef     	mov	x15, x16
     3bc: 8b0b014a     	add	x10, x10, x11
     3c0: f9002fea     	str	x10, [sp, #0x58]
     3c4: 54000b02     	b.hs	0x524 <sgemm_full_tiled+0x524>
     3c8: 910081f0     	add	x16, x15, #0x20
     3cc: aa1f03f2     	mov	x18, xzr
     3d0: aa0403e0     	mov	x0, x4
     3d4: eb1d021f     	cmp	x16, x29
     3d8: 9a9d3211     	csel	x17, x16, x29, lo
     3dc: 14000005     	b	0x3f0 <sgemm_full_tiled+0x3f0>
     3e0: eb08003f     	cmp	x1, x8
     3e4: 91020000     	add	x0, x0, #0x80
     3e8: aa0103f2     	mov	x18, x1
     3ec: 54fffe22     	b.hs	0x3b0 <sgemm_full_tiled+0x3b0>
     3f0: 91008241     	add	x1, x18, #0x20
     3f4: f9402ff3     	ldr	x19, [sp, #0x58]
     3f8: aa1f03e2     	mov	x2, xzr
     3fc: eb08003f     	cmp	x1, x8
     400: aa1f03f4     	mov	x20, xzr
     404: aa0003e7     	mov	x7, x0
     408: 9a883026     	csel	x6, x1, x8, lo
     40c: 14000007     	b	0x428 <sgemm_full_tiled+0x428>
     410: 91000442     	add	x2, x2, #0x1
     414: eb0902bf     	cmp	x21, x9
     418: 91020273     	add	x19, x19, #0x80
     41c: 8b0d00e7     	add	x7, x7, x13
     420: aa1503f4     	mov	x20, x21
     424: 54fffde2     	b.hs	0x3e0 <sgemm_full_tiled+0x3e0>
     428: 91008295     	add	x21, x20, #0x20
     42c: b240028a     	orr	x10, x20, #0x1
     430: aa0f03e3     	mov	x3, x15
     434: eb0902bf     	cmp	x21, x9
     438: 9a8932b6     	csel	x22, x21, x9, lo
     43c: eb0a02df     	cmp	x22, x10
     440: 9a9486ca     	csinc	x10, x22, x20, hi
     444: cb02154a     	sub	x10, x10, x2, lsl #5
     448: f100215f     	cmp	x10, #0x8
     44c: aa1303ea     	mov	x10, x19
     450: 54000382     	b.hs	0x4c0 <sgemm_full_tiled+0x4c0>
     454: aa1303ea     	mov	x10, x19
     458: aa0f03e3     	mov	x3, x15
     45c: 9b087c77     	mul	x23, x3, x8
     460: aa1203f8     	mov	x24, x18
     464: 8b1708bc     	add	x28, x5, x23, lsl #2
     468: aa0703f7     	mov	x23, x7
     46c: bc787b80     	ldr	s0, [x28, x24, lsl #2]
     470: aa0a03f9     	mov	x25, x10
     474: aa1703fa     	mov	x26, x23
     478: aa1403fb     	mov	x27, x20
     47c: bc404721     	ldr	s1, [x25], #0x4
     480: bd400342     	ldr	s2, [x26]
     484: 9100077b     	add	x27, x27, #0x1
     488: 8b0e035a     	add	x26, x26, x14
     48c: 1f020020     	fmadd	s0, s1, s2, s0
     490: eb16037f     	cmp	x27, x22
     494: 54ffff43     	b.lo	0x47c <sgemm_full_tiled+0x47c>
     498: bc387b80     	str	s0, [x28, x24, lsl #2]
     49c: 91000718     	add	x24, x24, #0x1
     4a0: 910012f7     	add	x23, x23, #0x4
     4a4: eb06031f     	cmp	x24, x6
     4a8: 54fffe23     	b.lo	0x46c <sgemm_full_tiled+0x46c>
     4ac: 91000463     	add	x3, x3, #0x1
     4b0: 8b0c014a     	add	x10, x10, x12
     4b4: eb11007f     	cmp	x3, x17
     4b8: 54fffd23     	b.lo	0x45c <sgemm_full_tiled+0x45c>
     4bc: 17ffffd5     	b	0x410 <sgemm_full_tiled+0x410>
     4c0: 9b087c77     	mul	x23, x3, x8
     4c4: aa1203f8     	mov	x24, x18
     4c8: 8b1708bc     	add	x28, x5, x23, lsl #2
     4cc: aa0703f7     	mov	x23, x7
     4d0: bc787b80     	ldr	s0, [x28, x24, lsl #2]
     4d4: aa1703f9     	mov	x25, x23
     4d8: aa0a03fa     	mov	x26, x10
     4dc: aa1403fb     	mov	x27, x20
     4e0: bc404741     	ldr	s1, [x26], #0x4
     4e4: bd400322     	ldr	s2, [x25]
     4e8: 9100077b     	add	x27, x27, #0x1
     4ec: 8b0e0339     	add	x25, x25, x14
     4f0: 1f020020     	fmadd	s0, s1, s2, s0
     4f4: eb16037f     	cmp	x27, x22
     4f8: 54ffff43     	b.lo	0x4e0 <sgemm_full_tiled+0x4e0>
     4fc: bc387b80     	str	s0, [x28, x24, lsl #2]
     500: 91000718     	add	x24, x24, #0x1
     504: 910012f7     	add	x23, x23, #0x4
     508: eb06031f     	cmp	x24, x6
     50c: 54fffe23     	b.lo	0x4d0 <sgemm_full_tiled+0x4d0>
     510: 91000463     	add	x3, x3, #0x1
     514: 8b0c014a     	add	x10, x10, x12
     518: eb11007f     	cmp	x3, x17
     51c: 54fffd23     	b.lo	0x4c0 <sgemm_full_tiled+0x4c0>
     520: 17ffffbc     	b	0x410 <sgemm_full_tiled+0x410>
     524: a94c4ff4     	ldp	x20, x19, [sp, #0xc0]
     528: a94b57f6     	ldp	x22, x21, [sp, #0xb0]
     52c: a94a5ff8     	ldp	x24, x23, [sp, #0xa0]
     530: a94967fa     	ldp	x26, x25, [sp, #0x90]
     534: a9486ffc     	ldp	x28, x27, [sp, #0x80]
     538: a9477bfd     	ldp	x29, x30, [sp, #0x70]
     53c: 910343ff     	add	sp, sp, #0xd0
     540: d65f03c0     	ret
