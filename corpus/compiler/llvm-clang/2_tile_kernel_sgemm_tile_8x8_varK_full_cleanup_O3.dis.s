
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_8x8_varK_full_cleanup>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400072b     	b.lt	0xe8 <sgemm_tile_8x8_varK_full_cleanup+0xe8>
       8: 7100043f     	cmp	w1, #0x1
       c: 540006eb     	b.lt	0xe8 <sgemm_tile_8x8_varK_full_cleanup+0xe8>
      10: 93407ccb     	sxtw	x11, w6
      14: 2a0003e9     	mov	w9, w0
      18: 2a0103ea     	mov	w10, w1
      1c: d100052c     	sub	x12, x9, #0x1
      20: aa1f03e8     	mov	x8, xzr
      24: 910040ae     	add	x14, x5, #0x10
      28: 9b0b298b     	madd	x11, x12, x11, x10
      2c: 8b0914ac     	add	x12, x5, x9, lsl #5
      30: aa0503ef     	mov	x15, x5
      34: 910040b0     	add	x16, x5, #0x10
      38: 8b21498c     	add	x12, x12, w1, uxtw #2
      3c: d100818c     	sub	x12, x12, #0x20
      40: 8b0b08ab     	add	x11, x5, x11, lsl #2
      44: eb0c00bf     	cmp	x5, x12
      48: 927d6d4c     	and	x12, x10, #0x7ffffff8
      4c: fa4b30a2     	ccmp	x5, x11, #0x2, lo
      50: 937e7ccb     	sbfiz	x11, x6, #2, #32
      54: 7a4028c8     	ccmp	w6, #0x0, #0x8, hs
      58: 1a9f57ed     	cset	w13, mi
      5c: 14000008     	b	0x7c <sgemm_tile_8x8_varK_full_cleanup+0x7c>
      60: 91000508     	add	x8, x8, #0x1
      64: 8b0b0210     	add	x16, x16, x11
      68: 910081ce     	add	x14, x14, #0x20
      6c: eb09011f     	cmp	x8, x9
      70: 8b0b01ef     	add	x15, x15, x11
      74: 910080a5     	add	x5, x5, #0x20
      78: 54000380     	b.eq	0xe8 <sgemm_tile_8x8_varK_full_cleanup+0xe8>
      7c: 7100203f     	cmp	w1, #0x8
      80: 1a9f27f1     	cset	w17, lo
      84: 2a0d0231     	orr	w17, w17, w13
      88: 36000071     	tbz	w17, #0x0, 0x94 <sgemm_tile_8x8_varK_full_cleanup+0x94>
      8c: aa1f03e0     	mov	x0, xzr
      90: 1400000d     	b	0xc4 <sgemm_tile_8x8_varK_full_cleanup+0xc4>
      94: aa0e03f1     	mov	x17, x14
      98: aa1003f2     	mov	x18, x16
      9c: 927d6d40     	and	x0, x10, #0x7ffffff8
      a0: ad7f8620     	ldp	q0, q1, [x17, #-0x10]
      a4: f1002000     	subs	x0, x0, #0x8
      a8: 91008231     	add	x17, x17, #0x20
      ac: ad3f8640     	stp	q0, q1, [x18, #-0x10]
      b0: 91008252     	add	x18, x18, #0x20
      b4: 54ffff61     	b.ne	0xa0 <sgemm_tile_8x8_varK_full_cleanup+0xa0>
      b8: eb0a019f     	cmp	x12, x10
      bc: 927d6d40     	and	x0, x10, #0x7ffffff8
      c0: 54fffd00     	b.eq	0x60 <sgemm_tile_8x8_varK_full_cleanup+0x60>
      c4: d37ef412     	lsl	x18, x0, #2
      c8: cb000140     	sub	x0, x10, x0
      cc: 8b1201f1     	add	x17, x15, x18
      d0: 8b1200b2     	add	x18, x5, x18
      d4: bc404640     	ldr	s0, [x18], #0x4
      d8: f1000400     	subs	x0, x0, #0x1
      dc: bc004620     	str	s0, [x17], #0x4
      e0: 54ffffa1     	b.ne	0xd4 <sgemm_tile_8x8_varK_full_cleanup+0xd4>
      e4: 17ffffdf     	b	0x60 <sgemm_tile_8x8_varK_full_cleanup+0x60>
      e8: d65f03c0     	ret
