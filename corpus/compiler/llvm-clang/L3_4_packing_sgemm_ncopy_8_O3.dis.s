
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_ncopy_8>:
       0: 7100041f     	cmp	w0, #0x1
       4: 540008eb     	b.lt	0x120 <sgemm_ncopy_8+0x120>
       8: aa1f03e9     	mov	x9, xzr
       c: 7100041f     	cmp	w0, #0x1
      10: 2a0003e8     	mov	w8, w0
      14: 540004e0     	b.eq	0xb0 <sgemm_ncopy_8+0xb0>
      18: 7100045f     	cmp	w2, #0x1
      1c: 540004a1     	b.ne	0xb0 <sgemm_ncopy_8+0xb0>
      20: 8b080829     	add	x9, x1, x8, lsl #2
      24: 91007129     	add	x9, x9, #0x1c
      28: eb09007f     	cmp	x3, x9
      2c: 540000c2     	b.hs	0x44 <sgemm_ncopy_8+0x44>
      30: 8b081469     	add	x9, x3, x8, lsl #5
      34: eb09003f     	cmp	x1, x9
      38: 54000062     	b.hs	0x44 <sgemm_ncopy_8+0x44>
      3c: aa1f03e9     	mov	x9, xzr
      40: 1400001c     	b	0xb0 <sgemm_ncopy_8+0xb0>
      44: 9100402d     	add	x13, x1, #0x10
      48: 927f7509     	and	x9, x8, #0x7ffffffe
      4c: 927f750a     	and	x10, x8, #0x7ffffffe
      50: aa0303eb     	mov	x11, x3
      54: aa0d03ec     	mov	x12, x13
      58: 6d7f19a0     	ldp	d0, d6, [x13, #-0x10]
      5c: f100094a     	subs	x10, x10, #0x2
      60: fd4001a1     	ldr	d1, [x13]
      64: fc4041a2     	ldur	d2, [x13, #0x4]
      68: fc40c1a4     	ldur	d4, [x13, #0xc]
      6c: fc408d83     	ldr	d3, [x12, #0x8]!
      70: fc5f41a5     	ldur	d5, [x13, #-0xc]
      74: fc5fc1a7     	ldur	d7, [x13, #-0x4]
      78: 6e180441     	mov	v1.d[1], v2.d[0]
      7c: aa0c03ed     	mov	x13, x12
      80: 6e180483     	mov	v3.d[1], v4.d[0]
      84: 6e1804a0     	mov	v0.d[1], v5.d[0]
      88: 6e1804e6     	mov	v6.d[1], v7.d[0]
      8c: 4e835822     	uzp2	v2.4s, v1.4s, v3.4s
      90: 4e831821     	uzp1	v1.4s, v1.4s, v3.4s
      94: 4e865804     	uzp2	v4.4s, v0.4s, v6.4s
      98: 4e861800     	uzp1	v0.4s, v0.4s, v6.4s
      9c: ad010964     	stp	q4, q2, [x11, #0x20]
      a0: ac820560     	stp	q0, q1, [x11], #0x40
      a4: 54fffda1     	b.ne	0x58 <sgemm_ncopy_8+0x58>
      a8: eb08013f     	cmp	x9, x8
      ac: 540003a0     	b.eq	0x120 <sgemm_ncopy_8+0x120>
      b0: 93407c4a     	sxtw	x10, w2
      b4: 8b09146c     	add	x12, x3, x9, lsl #5
      b8: cb090108     	sub	x8, x8, x9
      bc: 9b2a7d2b     	smull	x11, w9, w10
      c0: d37ef54a     	lsl	x10, x10, #2
      c4: 91004189     	add	x9, x12, #0x10
      c8: 8b0b082b     	add	x11, x1, x11, lsl #2
      cc: 9100416b     	add	x11, x11, #0x10
      d0: bc5f0160     	ldur	s0, [x11, #-0x10]
      d4: f1000508     	subs	x8, x8, #0x1
      d8: bc1f0120     	stur	s0, [x9, #-0x10]
      dc: bc5f4160     	ldur	s0, [x11, #-0xc]
      e0: bc1f4120     	stur	s0, [x9, #-0xc]
      e4: bc5f8160     	ldur	s0, [x11, #-0x8]
      e8: bc1f8120     	stur	s0, [x9, #-0x8]
      ec: bc5fc160     	ldur	s0, [x11, #-0x4]
      f0: bc1fc120     	stur	s0, [x9, #-0x4]
      f4: bd400160     	ldr	s0, [x11]
      f8: bd000120     	str	s0, [x9]
      fc: bd400560     	ldr	s0, [x11, #0x4]
     100: bd000520     	str	s0, [x9, #0x4]
     104: bd400960     	ldr	s0, [x11, #0x8]
     108: bd000920     	str	s0, [x9, #0x8]
     10c: bd400d60     	ldr	s0, [x11, #0xc]
     110: 8b0a016b     	add	x11, x11, x10
     114: bd000d20     	str	s0, [x9, #0xc]
     118: 91008129     	add	x9, x9, #0x20
     11c: 54fffda1     	b.ne	0xd0 <sgemm_ncopy_8+0xd0>
     120: d65f03c0     	ret
