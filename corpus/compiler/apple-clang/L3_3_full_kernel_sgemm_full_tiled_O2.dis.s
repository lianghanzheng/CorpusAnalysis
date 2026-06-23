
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
      20: f9000be4     	str	x4, [sp, #0x10]
      24: f9001fe2     	str	x2, [sp, #0x38]
      28: a9050fe1     	stp	x1, x3, [sp, #0x50]
      2c: 540013eb     	b.lt	0x2a8 <sgemm_full_tiled+0x2a8>
      30: 2a0003eb     	mov	w11, w0
      34: f9401fec     	ldr	x12, [sp, #0x38]
      38: f9402bed     	ldr	x13, [sp, #0x50]
      3c: f90013eb     	str	x11, [sp, #0x20]
      40: f9402feb     	ldr	x11, [sp, #0x58]
      44: aa1f03ee     	mov	x14, xzr
      48: 93407d89     	sxtw	x9, w12
      4c: 93407daa     	sxtw	x10, w13
      50: d37e7d8f     	ubfiz	x15, x12, #2, #32
      54: 9100416b     	add	x11, x11, #0x10
      58: d37e7db0     	ubfiz	x16, x13, #2, #32
      5c: 2a0d03e8     	mov	w8, w13
      60: f9001beb     	str	x11, [sp, #0x30]
      64: d3797d8b     	ubfiz	x11, x12, #7, #32
      68: f9000feb     	str	x11, [sp, #0x18]
      6c: f9400beb     	ldr	x11, [sp, #0x10]
      70: 9100416b     	add	x11, x11, #0x10
      74: f90007eb     	str	x11, [sp, #0x8]
      78: 1400000b     	b	0xa4 <sgemm_full_tiled+0xa4>
      7c: a9423beb     	ldp	x11, x14, [sp, #0x20]
      80: f9400fec     	ldr	x12, [sp, #0x18]
      84: eb0b01df     	cmp	x14, x11
      88: f9401beb     	ldr	x11, [sp, #0x30]
      8c: 8b0c016b     	add	x11, x11, x12
      90: f9001beb     	str	x11, [sp, #0x30]
      94: f9402feb     	ldr	x11, [sp, #0x58]
      98: 8b0c016b     	add	x11, x11, x12
      9c: f9002feb     	str	x11, [sp, #0x58]
      a0: 54001042     	b.hs	0x2a8 <sgemm_full_tiled+0x2a8>
      a4: f9402beb     	ldr	x11, [sp, #0x50]
      a8: 7100057f     	cmp	w11, #0x1
      ac: 910081cb     	add	x11, x14, #0x20
      b0: f90017eb     	str	x11, [sp, #0x28]
      b4: 54fffe4b     	b.lt	0x7c <sgemm_full_tiled+0x7c>
      b8: a94233eb     	ldp	x11, x12, [sp, #0x20]
      bc: aa1f03f4     	mov	x20, xzr
      c0: eb0b019f     	cmp	x12, x11
      c4: 9a8b3187     	csel	x7, x12, x11, lo
      c8: a94083eb     	ldp	x11, x0, [sp, #0x8]
      cc: a9043beb     	stp	x11, x14, [sp, #0x40]
      d0: 14000008     	b	0xf0 <sgemm_full_tiled+0xf0>
      d4: f94023eb     	ldr	x11, [sp, #0x40]
      d8: eb0a02df     	cmp	x22, x10
      dc: 91020000     	add	x0, x0, #0x80
      e0: aa1603f4     	mov	x20, x22
      e4: 9102016b     	add	x11, x11, #0x80
      e8: f90023eb     	str	x11, [sp, #0x40]
      ec: 54fffc8a     	b.ge	0x7c <sgemm_full_tiled+0x7c>
      f0: f9401feb     	ldr	x11, [sp, #0x38]
      f4: 91008296     	add	x22, x20, #0x20
      f8: 7100057f     	cmp	w11, #0x1
      fc: 54fffecb     	b.lt	0xd4 <sgemm_full_tiled+0xd4>
     100: f94023e1     	ldr	x1, [sp, #0x40]
     104: f9401bf2     	ldr	x18, [sp, #0x30]
     108: aa1f03f1     	mov	x17, xzr
     10c: aa1f03f8     	mov	x24, xzr
     110: 9280000c     	mov	x12, #-0x1              // =-1
     114: 5280003b     	mov	w27, #0x1               // =1
     118: 1400000b     	b	0x144 <sgemm_full_tiled+0x144>
     11c: a94647ec     	ldp	x12, x17, [sp, #0x60]
     120: 9100837b     	add	x27, x27, #0x20
     124: f94027ee     	ldr	x14, [sp, #0x48]
     128: eb0903bf     	cmp	x29, x9
     12c: 91020252     	add	x18, x18, #0x80
     130: 91020021     	add	x1, x1, #0x80
     134: aa1d03f8     	mov	x24, x29
     138: 91000631     	add	x17, x17, #0x1
     13c: d100818c     	sub	x12, x12, #0x20
     140: 54fffcaa     	b.ge	0xd4 <sgemm_full_tiled+0xd4>
     144: eb09037f     	cmp	x27, x9
     148: 9280000d     	mov	x13, #-0x1              // =-1
     14c: a90647ec     	stp	x12, x17, [sp, #0x60]
     150: 9a89c36b     	csel	x11, x27, x9, gt
     154: ca1115ad     	eor	x13, x13, x17, lsl #5
     158: 528003f1     	mov	w17, #0x1f              // =31
     15c: 8b0c016b     	add	x11, x11, x12
     160: b240030c     	orr	x12, x24, #0x1
     164: 9100831d     	add	x29, x24, #0x20
     168: f1007d7f     	cmp	x11, #0x1f
     16c: 9a91316b     	csel	x11, x11, x17, lo
     170: eb09019f     	cmp	x12, x9
     174: 9a98d52c     	csinc	x12, x9, x24, le
     178: 1100056b     	add	w11, w11, #0x1
     17c: 8b0d018c     	add	x12, x12, x13
     180: 927d0977     	and	x23, x11, #0x38
     184: f1007d9f     	cmp	x12, #0x1f
     188: 9a91318d     	csel	x13, x12, x17, lo
     18c: f100199f     	cmp	x12, #0x6
     190: a9450fec     	ldp	x12, x3, [sp, #0x50]
     194: 910005be     	add	x30, x13, #0x1
     198: 927d0bd1     	and	x17, x30, #0x38
     19c: 8b11030b     	add	x11, x24, x17
     1a0: 7a418980     	ccmp	w12, #0x1, #0x0, hi
     1a4: aa1203ec     	mov	x12, x18
     1a8: 1a9f17ed     	cset	w13, eq
     1ac: 14000006     	b	0x1c4 <sgemm_full_tiled+0x1c4>
     1b0: 910005ce     	add	x14, x14, #0x1
     1b4: 8b0f018c     	add	x12, x12, x15
     1b8: 8b0f0063     	add	x3, x3, x15
     1bc: eb0701df     	cmp	x14, x7
     1c0: 54fffae2     	b.hs	0x11c <sgemm_full_tiled+0x11c>
     1c4: 9b087dc2     	mul	x2, x14, x8
     1c8: aa0003f3     	mov	x19, x0
     1cc: aa0103e6     	mov	x6, x1
     1d0: aa1403f5     	mov	x21, x20
     1d4: 8b0208a2     	add	x2, x5, x2, lsl #2
     1d8: bc757840     	ldr	s0, [x2, x21, lsl #2]
     1dc: aa1803fc     	mov	x28, x24
     1e0: aa0603f9     	mov	x25, x6
     1e4: aa0c03fa     	mov	x26, x12
     1e8: aa1703e4     	mov	x4, x23
     1ec: 3400034d     	cbz	w13, 0x254 <sgemm_full_tiled+0x254>
     1f0: ad7f9321     	ldp	q1, q4, [x25, #-0x10]
     1f4: f1002084     	subs	x4, x4, #0x8
     1f8: ad7f8f42     	ldp	q2, q3, [x26, #-0x10]
     1fc: 9100835a     	add	x26, x26, #0x20
     200: 91008339     	add	x25, x25, #0x20
     204: 6e21dc41     	fmul	v1.4s, v2.4s, v1.4s
     208: 5e0c0422     	mov	s2, v1.s[1]
     20c: 1e212800     	fadd	s0, s0, s1
     210: 5e140425     	mov	s5, v1.s[2]
     214: 5e1c0421     	mov	s1, v1.s[3]
     218: 1e222800     	fadd	s0, s0, s2
     21c: 6e24dc62     	fmul	v2.4s, v3.4s, v4.4s
     220: 1e252800     	fadd	s0, s0, s5
     224: 5e140443     	mov	s3, v2.s[2]
     228: 1e212800     	fadd	s0, s0, s1
     22c: 5e0c0441     	mov	s1, v2.s[1]
     230: 1e222800     	fadd	s0, s0, s2
     234: 1e212800     	fadd	s0, s0, s1
     238: 5e1c0441     	mov	s1, v2.s[3]
     23c: 1e232800     	fadd	s0, s0, s3
     240: 1e212800     	fadd	s0, s0, s1
     244: 54fffd61     	b.ne	0x1f0 <sgemm_full_tiled+0x1f0>
     248: eb1103df     	cmp	x30, x17
     24c: aa0b03fc     	mov	x28, x11
     250: 540001a0     	b.eq	0x284 <sgemm_full_tiled+0x284>
     254: 9b1c4e04     	madd	x4, x16, x28, x19
     258: 8b1c0879     	add	x25, x3, x28, lsl #2
     25c: 9100079a     	add	x26, x28, #0x1
     260: bc404721     	ldr	s1, [x25], #0x4
     264: bd400082     	ldr	s2, [x4]
     268: eb1d035f     	cmp	x26, x29
     26c: 1f020020     	fmadd	s0, s1, s2, s0
     270: 540000a2     	b.hs	0x284 <sgemm_full_tiled+0x284>
     274: eb09035f     	cmp	x26, x9
     278: 9100075a     	add	x26, x26, #0x1
     27c: 8b100084     	add	x4, x4, x16
     280: 54ffff0b     	b.lt	0x260 <sgemm_full_tiled+0x260>
     284: bc357840     	str	s0, [x2, x21, lsl #2]
     288: 910006b5     	add	x21, x21, #0x1
     28c: eb1602bf     	cmp	x21, x22
     290: 54fff902     	b.hs	0x1b0 <sgemm_full_tiled+0x1b0>
     294: eb0a02bf     	cmp	x21, x10
     298: 910010c6     	add	x6, x6, #0x4
     29c: 91001273     	add	x19, x19, #0x4
     2a0: 54fff9cb     	b.lt	0x1d8 <sgemm_full_tiled+0x1d8>
     2a4: 17ffffc3     	b	0x1b0 <sgemm_full_tiled+0x1b0>
     2a8: a94c4ff4     	ldp	x20, x19, [sp, #0xc0]
     2ac: a94b57f6     	ldp	x22, x21, [sp, #0xb0]
     2b0: a94a5ff8     	ldp	x24, x23, [sp, #0xa0]
     2b4: a94967fa     	ldp	x26, x25, [sp, #0x90]
     2b8: a9486ffc     	ldp	x28, x27, [sp, #0x80]
     2bc: a9477bfd     	ldp	x29, x30, [sp, #0x70]
     2c0: 910343ff     	add	sp, sp, #0xd0
     2c4: d65f03c0     	ret
