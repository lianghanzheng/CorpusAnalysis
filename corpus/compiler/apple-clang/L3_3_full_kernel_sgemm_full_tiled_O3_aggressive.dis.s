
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
      24: 540025cb     	b.lt	0x4dc <sgemm_full_tiled+0x4dc>
      28: 7100043f     	cmp	w1, #0x1
      2c: 5400258b     	b.lt	0x4dc <sgemm_full_tiled+0x4dc>
      30: 7100045f     	cmp	w2, #0x1
      34: 5400254b     	b.lt	0x4dc <sgemm_full_tiled+0x4dc>
      38: 7100043f     	cmp	w1, #0x1
      3c: 2a0103e8     	mov	w8, w1
      40: 2a0203e9     	mov	w9, w2
      44: 2a0003fd     	mov	w29, w0
      48: 54001841     	b.ne	0x350 <sgemm_full_tiled+0x350>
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
      ac: 54002182     	b.hs	0x4dc <sgemm_full_tiled+0x4dc>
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
     18c: aa1703e6     	mov	x6, x23
     190: aa0d03e7     	mov	x7, x13
     194: 8b0a08a4     	add	x4, x5, x10, lsl #2
     198: bc677880     	ldr	s0, [x4, x7, lsl #2]
     19c: aa1103ea     	mov	x10, x17
     1a0: aa0603f2     	mov	x18, x6
     1a4: aa1d03e0     	mov	x0, x29
     1a8: bc404541     	ldr	s1, [x10], #0x4
     1ac: bd400242     	ldr	s2, [x18]
     1b0: 91000400     	add	x0, x0, #0x1
     1b4: 8b0e0252     	add	x18, x18, x14
     1b8: 1f010040     	fmadd	s0, s2, s1, s0
     1bc: eb10001f     	cmp	x0, x16
     1c0: 54ffff43     	b.lo	0x1a8 <sgemm_full_tiled+0x1a8>
     1c4: bc277880     	str	s0, [x4, x7, lsl #2]
     1c8: 910004e7     	add	x7, x7, #0x1
     1cc: 910010c6     	add	x6, x6, #0x4
     1d0: eb1900ff     	cmp	x7, x25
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
     1fc: b4000691     	cbz	x17, 0x2cc <sgemm_full_tiled+0x2cc>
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
     234: 8b060a78     	add	x24, x19, x6, lsl #2
     238: 6f00e400     	movi	v0.2d, #0000000000000000
     23c: aa0a03fa     	mov	x26, x10
     240: aa0003fe     	mov	x30, x0
     244: bd400301     	ldr	s1, [x24]
     248: aa1203f8     	mov	x24, x18
     24c: ad7f8f02     	ldp	q2, q3, [x24, #-0x10]
     250: f10023de     	subs	x30, x30, #0x8
     254: ad7f9744     	ldp	q4, q5, [x26, #-0x10]
     258: 9100835a     	add	x26, x26, #0x20
     25c: 91008318     	add	x24, x24, #0x20
     260: 4e22cc81     	fmla	v1.4s, v4.4s, v2.4s
     264: 4e23cca0     	fmla	v0.4s, v5.4s, v3.4s
     268: 54ffff21     	b.ne	0x24c <sgemm_full_tiled+0x24c>
     26c: 4e21d400     	fadd	v0.4s, v0.4s, v1.4s
     270: aa0403f8     	mov	x24, x4
     274: aa1d03fa     	mov	x26, x29
     278: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     27c: 7e30d800     	faddp	s0, v0.2s
     280: bc7a7861     	ldr	s1, [x3, x26, lsl #2]
     284: bd400302     	ldr	s2, [x24]
     288: 9100075a     	add	x26, x26, #0x1
     28c: eb10035f     	cmp	x26, x16
     290: 8b0e0318     	add	x24, x24, x14
     294: 1f010040     	fmadd	s0, s2, s1, s0
     298: 54ffff43     	b.lo	0x280 <sgemm_full_tiled+0x280>
     29c: bc267a60     	str	s0, [x19, x6, lsl #2]
     2a0: 910004c6     	add	x6, x6, #0x1
     2a4: 9100114a     	add	x10, x10, #0x4
     2a8: eb1900df     	cmp	x6, x25
     2ac: 91001084     	add	x4, x4, #0x4
     2b0: 54fffc23     	b.lo	0x234 <sgemm_full_tiled+0x234>
     2b4: 91000631     	add	x17, x17, #0x1
     2b8: 8b0c0252     	add	x18, x18, x12
     2bc: 8b0c0063     	add	x3, x3, x12
     2c0: eb01023f     	cmp	x17, x1
     2c4: 54fffae3     	b.lo	0x220 <sgemm_full_tiled+0x220>
     2c8: 17ffff96     	b	0x120 <sgemm_full_tiled+0x120>
     2cc: f94037f1     	ldr	x17, [sp, #0x68]
     2d0: aa0203f0     	mov	x16, x2
     2d4: 9b087e2a     	mul	x10, x17, x8
     2d8: aa0f03e4     	mov	x4, x15
     2dc: aa0d03e6     	mov	x6, x13
     2e0: 8b0a08a3     	add	x3, x5, x10, lsl #2
     2e4: 8b06086a     	add	x10, x3, x6, lsl #2
     2e8: 6f00e400     	movi	v0.2d, #0000000000000000
     2ec: aa1003f2     	mov	x18, x16
     2f0: aa0003e7     	mov	x7, x0
     2f4: bd400141     	ldr	s1, [x10]
     2f8: aa0403ea     	mov	x10, x4
     2fc: ad7f8e42     	ldp	q2, q3, [x18, #-0x10]
     300: f10020e7     	subs	x7, x7, #0x8
     304: ad7f9544     	ldp	q4, q5, [x10, #-0x10]
     308: 9100814a     	add	x10, x10, #0x20
     30c: 91008252     	add	x18, x18, #0x20
     310: 4e22cc81     	fmla	v1.4s, v4.4s, v2.4s
     314: 4e23cca0     	fmla	v0.4s, v5.4s, v3.4s
     318: 54ffff21     	b.ne	0x2fc <sgemm_full_tiled+0x2fc>
     31c: 4e21d400     	fadd	v0.4s, v0.4s, v1.4s
     320: 91001084     	add	x4, x4, #0x4
     324: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     328: 7e30d800     	faddp	s0, v0.2s
     32c: bc267860     	str	s0, [x3, x6, lsl #2]
     330: 910004c6     	add	x6, x6, #0x1
     334: eb1900df     	cmp	x6, x25
     338: 54fffd63     	b.lo	0x2e4 <sgemm_full_tiled+0x2e4>
     33c: 91000631     	add	x17, x17, #0x1
     340: 8b0c0210     	add	x16, x16, x12
     344: eb01023f     	cmp	x17, x1
     348: 54fffc63     	b.lo	0x2d4 <sgemm_full_tiled+0x2d4>
     34c: 17ffff75     	b	0x120 <sgemm_full_tiled+0x120>
     350: d379e12b     	lsl	x11, x9, #7
     354: d37ef52c     	lsl	x12, x9, #2
     358: d379e10d     	lsl	x13, x8, #7
     35c: d37ef50e     	lsl	x14, x8, #2
     360: aa1f03ef     	mov	x15, xzr
     364: 14000007     	b	0x380 <sgemm_full_tiled+0x380>
     368: f9402fea     	ldr	x10, [sp, #0x58]
     36c: eb1d021f     	cmp	x16, x29
     370: aa1003ef     	mov	x15, x16
     374: 8b0b014a     	add	x10, x10, x11
     378: f9002fea     	str	x10, [sp, #0x58]
     37c: 54000b02     	b.hs	0x4dc <sgemm_full_tiled+0x4dc>
     380: 910081f0     	add	x16, x15, #0x20
     384: aa1f03f2     	mov	x18, xzr
     388: aa0403e0     	mov	x0, x4
     38c: eb1d021f     	cmp	x16, x29
     390: 9a9d3211     	csel	x17, x16, x29, lo
     394: 14000005     	b	0x3a8 <sgemm_full_tiled+0x3a8>
     398: eb08003f     	cmp	x1, x8
     39c: 91020000     	add	x0, x0, #0x80
     3a0: aa0103f2     	mov	x18, x1
     3a4: 54fffe22     	b.hs	0x368 <sgemm_full_tiled+0x368>
     3a8: 91008241     	add	x1, x18, #0x20
     3ac: f9402ff3     	ldr	x19, [sp, #0x58]
     3b0: aa1f03e2     	mov	x2, xzr
     3b4: eb08003f     	cmp	x1, x8
     3b8: aa1f03f4     	mov	x20, xzr
     3bc: aa0003e7     	mov	x7, x0
     3c0: 9a883026     	csel	x6, x1, x8, lo
     3c4: 14000007     	b	0x3e0 <sgemm_full_tiled+0x3e0>
     3c8: 91000442     	add	x2, x2, #0x1
     3cc: eb0902bf     	cmp	x21, x9
     3d0: 91020273     	add	x19, x19, #0x80
     3d4: 8b0d00e7     	add	x7, x7, x13
     3d8: aa1503f4     	mov	x20, x21
     3dc: 54fffde2     	b.hs	0x398 <sgemm_full_tiled+0x398>
     3e0: 91008295     	add	x21, x20, #0x20
     3e4: b240028a     	orr	x10, x20, #0x1
     3e8: aa0f03e3     	mov	x3, x15
     3ec: eb0902bf     	cmp	x21, x9
     3f0: 9a8932b6     	csel	x22, x21, x9, lo
     3f4: eb0a02df     	cmp	x22, x10
     3f8: 9a9486ca     	csinc	x10, x22, x20, hi
     3fc: cb02154a     	sub	x10, x10, x2, lsl #5
     400: f100215f     	cmp	x10, #0x8
     404: aa1303ea     	mov	x10, x19
     408: 54000382     	b.hs	0x478 <sgemm_full_tiled+0x478>
     40c: aa1303ea     	mov	x10, x19
     410: aa0f03e3     	mov	x3, x15
     414: 9b087c77     	mul	x23, x3, x8
     418: aa1203f8     	mov	x24, x18
     41c: 8b1708bc     	add	x28, x5, x23, lsl #2
     420: aa0703f7     	mov	x23, x7
     424: bc787b80     	ldr	s0, [x28, x24, lsl #2]
     428: aa0a03f9     	mov	x25, x10
     42c: aa1703fa     	mov	x26, x23
     430: aa1403fb     	mov	x27, x20
     434: bc404721     	ldr	s1, [x25], #0x4
     438: bd400342     	ldr	s2, [x26]
     43c: 9100077b     	add	x27, x27, #0x1
     440: 8b0e035a     	add	x26, x26, x14
     444: 1f010040     	fmadd	s0, s2, s1, s0
     448: eb16037f     	cmp	x27, x22
     44c: 54ffff43     	b.lo	0x434 <sgemm_full_tiled+0x434>
     450: bc387b80     	str	s0, [x28, x24, lsl #2]
     454: 91000718     	add	x24, x24, #0x1
     458: 910012f7     	add	x23, x23, #0x4
     45c: eb06031f     	cmp	x24, x6
     460: 54fffe23     	b.lo	0x424 <sgemm_full_tiled+0x424>
     464: 91000463     	add	x3, x3, #0x1
     468: 8b0c014a     	add	x10, x10, x12
     46c: eb11007f     	cmp	x3, x17
     470: 54fffd23     	b.lo	0x414 <sgemm_full_tiled+0x414>
     474: 17ffffd5     	b	0x3c8 <sgemm_full_tiled+0x3c8>
     478: 9b087c77     	mul	x23, x3, x8
     47c: aa1203f8     	mov	x24, x18
     480: 8b1708bc     	add	x28, x5, x23, lsl #2
     484: aa0703f7     	mov	x23, x7
     488: bc787b80     	ldr	s0, [x28, x24, lsl #2]
     48c: aa1703f9     	mov	x25, x23
     490: aa0a03fa     	mov	x26, x10
     494: aa1403fb     	mov	x27, x20
     498: bc404741     	ldr	s1, [x26], #0x4
     49c: bd400322     	ldr	s2, [x25]
     4a0: 9100077b     	add	x27, x27, #0x1
     4a4: 8b0e0339     	add	x25, x25, x14
     4a8: 1f010040     	fmadd	s0, s2, s1, s0
     4ac: eb16037f     	cmp	x27, x22
     4b0: 54ffff43     	b.lo	0x498 <sgemm_full_tiled+0x498>
     4b4: bc387b80     	str	s0, [x28, x24, lsl #2]
     4b8: 91000718     	add	x24, x24, #0x1
     4bc: 910012f7     	add	x23, x23, #0x4
     4c0: eb06031f     	cmp	x24, x6
     4c4: 54fffe23     	b.lo	0x488 <sgemm_full_tiled+0x488>
     4c8: 91000463     	add	x3, x3, #0x1
     4cc: 8b0c014a     	add	x10, x10, x12
     4d0: eb11007f     	cmp	x3, x17
     4d4: 54fffd23     	b.lo	0x478 <sgemm_full_tiled+0x478>
     4d8: 17ffffbc     	b	0x3c8 <sgemm_full_tiled+0x3c8>
     4dc: a94c4ff4     	ldp	x20, x19, [sp, #0xc0]
     4e0: a94b57f6     	ldp	x22, x21, [sp, #0xb0]
     4e4: a94a5ff8     	ldp	x24, x23, [sp, #0xa0]
     4e8: a94967fa     	ldp	x26, x25, [sp, #0x90]
     4ec: a9486ffc     	ldp	x28, x27, [sp, #0x80]
     4f0: a9477bfd     	ldp	x29, x30, [sp, #0x70]
     4f4: 910343ff     	add	sp, sp, #0xd0
     4f8: d65f03c0     	ret
