
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_ncopy_4>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400064b     	b.lt	0xcc <sgemm_ncopy_4+0xcc>
       8: aa1f03e9     	mov	x9, xzr
       c: 7100101f     	cmp	w0, #0x4
      10: 2a0003e8     	mov	w8, w0
      14: 54000343     	b.lo	0x7c <sgemm_ncopy_4+0x7c>
      18: 7100045f     	cmp	w2, #0x1
      1c: 54000301     	b.ne	0x7c <sgemm_ncopy_4+0x7c>
      20: 8b080829     	add	x9, x1, x8, lsl #2
      24: 91003129     	add	x9, x9, #0xc
      28: eb09007f     	cmp	x3, x9
      2c: 540000c2     	b.hs	0x44 <sgemm_ncopy_4+0x44>
      30: 8b081069     	add	x9, x3, x8, lsl #4
      34: eb09003f     	cmp	x1, x9
      38: 54000062     	b.hs	0x44 <sgemm_ncopy_4+0x44>
      3c: aa1f03e9     	mov	x9, xzr
      40: 1400000f     	b	0x7c <sgemm_ncopy_4+0x7c>
      44: 927e7109     	and	x9, x8, #0x7ffffffc
      48: 9100202a     	add	x10, x1, #0x8
      4c: 927e710b     	and	x11, x8, #0x7ffffffc
      50: aa0303ec     	mov	x12, x3
      54: 3cdf8140     	ldur	q0, [x10, #-0x8]
      58: f100116b     	subs	x11, x11, #0x4
      5c: 3cdfc141     	ldur	q1, [x10, #-0x4]
      60: 3dc00142     	ldr	q2, [x10]
      64: 3cc04143     	ldur	q3, [x10, #0x4]
      68: 9100414a     	add	x10, x10, #0x10
      6c: 4c9f0980     	st4	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x12], #64
      70: 54ffff21     	b.ne	0x54 <sgemm_ncopy_4+0x54>
      74: eb08013f     	cmp	x9, x8
      78: 540002a0     	b.eq	0xcc <sgemm_ncopy_4+0xcc>
      7c: 93407c4a     	sxtw	x10, w2
      80: 8b09106c     	add	x12, x3, x9, lsl #4
      84: cb090108     	sub	x8, x8, x9
      88: 9b2a7d2b     	smull	x11, w9, w10
      8c: d37ef54a     	lsl	x10, x10, #2
      90: 91002189     	add	x9, x12, #0x8
      94: 8b0b082b     	add	x11, x1, x11, lsl #2
      98: 9100216b     	add	x11, x11, #0x8
      9c: bc5f8160     	ldur	s0, [x11, #-0x8]
      a0: f1000508     	subs	x8, x8, #0x1
      a4: bc1f8120     	stur	s0, [x9, #-0x8]
      a8: bc5fc160     	ldur	s0, [x11, #-0x4]
      ac: bc1fc120     	stur	s0, [x9, #-0x4]
      b0: bd400160     	ldr	s0, [x11]
      b4: bd000120     	str	s0, [x9]
      b8: bd400560     	ldr	s0, [x11, #0x4]
      bc: 8b0a016b     	add	x11, x11, x10
      c0: bd000520     	str	s0, [x9, #0x4]
      c4: 91004129     	add	x9, x9, #0x10
      c8: 54fffea1     	b.ne	0x9c <sgemm_ncopy_4+0x9c>
      cc: d65f03c0     	ret
