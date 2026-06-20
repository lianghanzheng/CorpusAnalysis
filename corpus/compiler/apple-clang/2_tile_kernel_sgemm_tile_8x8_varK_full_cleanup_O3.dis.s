
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_8x8_varK_full_cleanup>:
       0: 7100041f     	cmp	w0, #0x1
       4: 54000f0b     	b.lt	0x1e4 <sgemm_tile_8x8_varK_full_cleanup+0x1e4>
       8: 7100043f     	cmp	w1, #0x1
       c: 54000ecb     	b.lt	0x1e4 <sgemm_tile_8x8_varK_full_cleanup+0x1e4>
      10: 93407cce     	sxtw	x14, w6
      14: 71001c3f     	cmp	w1, #0x7
      18: 2a0003e8     	mov	w8, w0
      1c: 54000488     	b.hi	0xac <sgemm_tile_8x8_varK_full_cleanup+0xac>
      20: 910030a9     	add	x9, x5, #0xc
      24: d37ef5ca     	lsl	x10, x14, #2
      28: aa0903eb     	mov	x11, x9
      2c: 14000005     	b	0x40 <sgemm_tile_8x8_varK_full_cleanup+0x40>
      30: f1000508     	subs	x8, x8, #0x1
      34: 8b0a016b     	add	x11, x11, x10
      38: 91008129     	add	x9, x9, #0x20
      3c: 54000d40     	b.eq	0x1e4 <sgemm_tile_8x8_varK_full_cleanup+0x1e4>
      40: bc5f4120     	ldur	s0, [x9, #-0xc]
      44: 7100043f     	cmp	w1, #0x1
      48: bc1f4160     	stur	s0, [x11, #-0xc]
      4c: 54ffff20     	b.eq	0x30 <sgemm_tile_8x8_varK_full_cleanup+0x30>
      50: bc5f8120     	ldur	s0, [x9, #-0x8]
      54: 7100083f     	cmp	w1, #0x2
      58: bc1f8160     	stur	s0, [x11, #-0x8]
      5c: 54fffea0     	b.eq	0x30 <sgemm_tile_8x8_varK_full_cleanup+0x30>
      60: bc5fc120     	ldur	s0, [x9, #-0x4]
      64: 71000c3f     	cmp	w1, #0x3
      68: bc1fc160     	stur	s0, [x11, #-0x4]
      6c: 54fffe20     	b.eq	0x30 <sgemm_tile_8x8_varK_full_cleanup+0x30>
      70: bd400120     	ldr	s0, [x9]
      74: 7100103f     	cmp	w1, #0x4
      78: bd000160     	str	s0, [x11]
      7c: 54fffda0     	b.eq	0x30 <sgemm_tile_8x8_varK_full_cleanup+0x30>
      80: bd400520     	ldr	s0, [x9, #0x4]
      84: 7100143f     	cmp	w1, #0x5
      88: bd000560     	str	s0, [x11, #0x4]
      8c: 54fffd20     	b.eq	0x30 <sgemm_tile_8x8_varK_full_cleanup+0x30>
      90: bd400920     	ldr	s0, [x9, #0x8]
      94: 7100183f     	cmp	w1, #0x6
      98: bd000960     	str	s0, [x11, #0x8]
      9c: 54fffca0     	b.eq	0x30 <sgemm_tile_8x8_varK_full_cleanup+0x30>
      a0: bd400d20     	ldr	s0, [x9, #0xc]
      a4: bd000d60     	str	s0, [x11, #0xc]
      a8: 17ffffe2     	b	0x30 <sgemm_tile_8x8_varK_full_cleanup+0x30>
      ac: d1000509     	sub	x9, x8, #0x1
      b0: 2a0103ec     	mov	w12, w1
      b4: 8b0814aa     	add	x10, x5, x8, lsl #5
      b8: 9b0e3129     	madd	x9, x9, x14, x12
      bc: 8b0c094a     	add	x10, x10, x12, lsl #2
      c0: d100814a     	sub	x10, x10, #0x20
      c4: 8b0908a9     	add	x9, x5, x9, lsl #2
      c8: eb05013f     	cmp	x9, x5
      cc: fa458140     	ccmp	x10, x5, #0x0, hi
      d0: 540002e8     	b.hi	0x12c <sgemm_tile_8x8_varK_full_cleanup+0x12c>
      d4: 37f802c6     	tbnz	w6, #0x1f, 0x12c <sgemm_tile_8x8_varK_full_cleanup+0x12c>
      d8: 927d6d89     	and	x9, x12, #0x7ffffff8
      dc: eb09018a     	subs	x10, x12, x9
      e0: 54000461     	b.ne	0x16c <sgemm_tile_8x8_varK_full_cleanup+0x16c>
      e4: 910040ab     	add	x11, x5, #0x10
      e8: d37ef5cc     	lsl	x12, x14, #2
      ec: aa0b03ed     	mov	x13, x11
      f0: aa0b03ee     	mov	x14, x11
      f4: aa0d03ef     	mov	x15, x13
      f8: aa0903f0     	mov	x16, x9
      fc: ad7f85c0     	ldp	q0, q1, [x14, #-0x10]
     100: f1002210     	subs	x16, x16, #0x8
     104: 910081ce     	add	x14, x14, #0x20
     108: ad3f85e0     	stp	q0, q1, [x15, #-0x10]
     10c: 910081ef     	add	x15, x15, #0x20
     110: 54ffff61     	b.ne	0xfc <sgemm_tile_8x8_varK_full_cleanup+0xfc>
     114: 9100054a     	add	x10, x10, #0x1
     118: 8b0c01ad     	add	x13, x13, x12
     11c: 9100816b     	add	x11, x11, #0x20
     120: eb08015f     	cmp	x10, x8
     124: 54fffe61     	b.ne	0xf0 <sgemm_tile_8x8_varK_full_cleanup+0xf0>
     128: 1400002f     	b	0x1e4 <sgemm_tile_8x8_varK_full_cleanup+0x1e4>
     12c: d37ef5ca     	lsl	x10, x14, #2
     130: aa1f03e9     	mov	x9, xzr
     134: aa0503eb     	mov	x11, x5
     138: aa0503ed     	mov	x13, x5
     13c: aa0b03ee     	mov	x14, x11
     140: aa0c03ef     	mov	x15, x12
     144: bc4045a0     	ldr	s0, [x13], #0x4
     148: f10005ef     	subs	x15, x15, #0x1
     14c: bc0045c0     	str	s0, [x14], #0x4
     150: 54ffffa1     	b.ne	0x144 <sgemm_tile_8x8_varK_full_cleanup+0x144>
     154: 91000529     	add	x9, x9, #0x1
     158: 8b0a016b     	add	x11, x11, x10
     15c: 910080a5     	add	x5, x5, #0x20
     160: eb08013f     	cmp	x9, x8
     164: 54fffea1     	b.ne	0x138 <sgemm_tile_8x8_varK_full_cleanup+0x138>
     168: 1400001f     	b	0x1e4 <sgemm_tile_8x8_varK_full_cleanup+0x1e4>
     16c: d343798c     	ubfx	x12, x12, #3, #28
     170: 910040ad     	add	x13, x5, #0x10
     174: d37ef5ce     	lsl	x14, x14, #2
     178: aa1f03eb     	mov	x11, xzr
     17c: aa0d03f0     	mov	x16, x13
     180: 8b0c14ac     	add	x12, x5, x12, lsl #5
     184: aa0c03ef     	mov	x15, x12
     188: aa0903f1     	mov	x17, x9
     18c: aa0d03f2     	mov	x18, x13
     190: aa1003e0     	mov	x0, x16
     194: ad7f8400     	ldp	q0, q1, [x0, #-0x10]
     198: f1002231     	subs	x17, x17, #0x8
     19c: 91008000     	add	x0, x0, #0x20
     1a0: ad3f8640     	stp	q0, q1, [x18, #-0x10]
     1a4: 91008252     	add	x18, x18, #0x20
     1a8: 54ffff61     	b.ne	0x194 <sgemm_tile_8x8_varK_full_cleanup+0x194>
     1ac: aa0a03f1     	mov	x17, x10
     1b0: aa0c03f2     	mov	x18, x12
     1b4: aa0f03e0     	mov	x0, x15
     1b8: bc404640     	ldr	s0, [x18], #0x4
     1bc: f1000631     	subs	x17, x17, #0x1
     1c0: bc004400     	str	s0, [x0], #0x4
     1c4: 54ffffa1     	b.ne	0x1b8 <sgemm_tile_8x8_varK_full_cleanup+0x1b8>
     1c8: 9100056b     	add	x11, x11, #0x1
     1cc: 91008210     	add	x16, x16, #0x20
     1d0: 8b0e01ad     	add	x13, x13, x14
     1d4: eb08017f     	cmp	x11, x8
     1d8: 8b0e01ef     	add	x15, x15, x14
     1dc: 9100818c     	add	x12, x12, #0x20
     1e0: 54fffd41     	b.ne	0x188 <sgemm_tile_8x8_varK_full_cleanup+0x188>
     1e4: d65f03c0     	ret
