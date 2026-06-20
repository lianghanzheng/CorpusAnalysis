
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tcopy_16>:
       0: 52800789     	mov	w9, #0x3c               // =60
       4: d37e7c0a     	ubfiz	x10, x0, #2, #32
       8: 71001c1f     	cmp	w0, #0x7
       c: 9b290c09     	smaddl	x9, w0, w9, x3
      10: 7a418840     	ccmp	w2, #0x1, #0x0, hi
      14: 937e7c4c     	sbfiz	x12, x2, #2, #32
      18: 8b0a002b     	add	x11, x1, x10
      1c: 1a9f17ee     	cset	w14, eq
      20: aa1f03e8     	mov	x8, xzr
      24: 9100f16b     	add	x11, x11, #0x3c
      28: 9100402d     	add	x13, x1, #0x10
      2c: 8b0a0129     	add	x9, x9, x10
      30: eb03017f     	cmp	x11, x3
      34: 937e7c0b     	sbfiz	x11, x0, #2, #32
      38: fa418120     	ccmp	x9, x1, #0x0, hi
      3c: 2a0003e9     	mov	w9, w0
      40: 1a9f97ef     	cset	w15, hi
      44: 927d6d2a     	and	x10, x9, #0x7ffffff8
      48: 2a2e01ee     	orn	w14, w15, w14
      4c: 9100406f     	add	x15, x3, #0x10
      50: 14000008     	b	0x70 <sgemm_tcopy_16+0x70>
      54: 91000508     	add	x8, x8, #0x1
      58: 910011ad     	add	x13, x13, #0x4
      5c: 8b0b01ef     	add	x15, x15, x11
      60: f100411f     	cmp	x8, #0x10
      64: 8b0b0063     	add	x3, x3, x11
      68: 91001021     	add	x1, x1, #0x4
      6c: 54000360     	b.eq	0xd8 <sgemm_tcopy_16+0xd8>
      70: 7100041f     	cmp	w0, #0x1
      74: 54ffff0b     	b.lt	0x54 <sgemm_tcopy_16+0x54>
      78: 3600006e     	tbz	w14, #0x0, 0x84 <sgemm_tcopy_16+0x84>
      7c: aa1f03f2     	mov	x18, xzr
      80: 1400000d     	b	0xb4 <sgemm_tcopy_16+0xb4>
      84: aa0a03f0     	mov	x16, x10
      88: aa0f03f1     	mov	x17, x15
      8c: aa0d03f2     	mov	x18, x13
      90: ad7f8640     	ldp	q0, q1, [x18, #-0x10]
      94: f1002210     	subs	x16, x16, #0x8
      98: 91008252     	add	x18, x18, #0x20
      9c: ad3f8620     	stp	q0, q1, [x17, #-0x10]
      a0: 91008231     	add	x17, x17, #0x20
      a4: 54ffff61     	b.ne	0x90 <sgemm_tcopy_16+0x90>
      a8: eb09015f     	cmp	x10, x9
      ac: aa0a03f2     	mov	x18, x10
      b0: 54fffd20     	b.eq	0x54 <sgemm_tcopy_16+0x54>
      b4: 9b120590     	madd	x16, x12, x18, x1
      b8: 8b120871     	add	x17, x3, x18, lsl #2
      bc: cb120132     	sub	x18, x9, x18
      c0: bd400200     	ldr	s0, [x16]
      c4: f1000652     	subs	x18, x18, #0x1
      c8: 8b0c0210     	add	x16, x16, x12
      cc: bc004620     	str	s0, [x17], #0x4
      d0: 54ffff81     	b.ne	0xc0 <sgemm_tcopy_16+0xc0>
      d4: 17ffffe0     	b	0x54 <sgemm_tcopy_16+0x54>
      d8: d65f03c0     	ret
