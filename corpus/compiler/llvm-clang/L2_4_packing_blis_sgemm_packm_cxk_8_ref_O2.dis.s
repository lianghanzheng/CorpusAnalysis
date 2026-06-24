
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <bli_spackm_cxk_8_ref>:
       0: f100047f     	cmp	x3, #0x1
       4: 5400086b     	b.lt	0x110 <bli_spackm_cxk_8_ref+0x110>
       8: d37ef4cf     	lsl	x15, x6, #2
       c: a9403bf1     	ldp	x17, x14, [sp]
      10: 8b0604cc     	add	x12, x6, x6, lsl #1
      14: d37be8d0     	lsl	x16, x6, #5
      18: d37df0c8     	lsl	x8, x6, #3
      1c: 8b0601eb     	add	x11, x15, x6
      20: d37cecc9     	lsl	x9, x6, #4
      24: d37ef4ed     	lsl	x13, x7, #2
      28: d37ef58a     	lsl	x10, x12, #2
      2c: d37ef56b     	lsl	x11, x11, #2
      30: d37df18c     	lsl	x12, x12, #3
      34: d37ef5ce     	lsl	x14, x14, #2
      38: cb0f020f     	sub	x15, x16, x15
      3c: 91000470     	add	x16, x3, #0x1
      40: 91004231     	add	x17, x17, #0x10
      44: f100043f     	cmp	x1, #0x1
      48: 540003eb     	b.lt	0xc4 <bli_spackm_cxk_8_ref+0xc4>
      4c: bd4000a0     	ldr	s0, [x5]
      50: bc1f0220     	stur	s0, [x17, #-0x10]
      54: 540003e9     	b.ls	0xd0 <bli_spackm_cxk_8_ref+0xd0>
      58: bc6678a0     	ldr	s0, [x5, x6, lsl #2]
      5c: f100083f     	cmp	x1, #0x2
      60: bc1f4220     	stur	s0, [x17, #-0xc]
      64: 540003e9     	b.ls	0xe0 <bli_spackm_cxk_8_ref+0xe0>
      68: bc6868a0     	ldr	s0, [x5, x8]
      6c: f1000c3f     	cmp	x1, #0x3
      70: bc1f8220     	stur	s0, [x17, #-0x8]
      74: 54000309     	b.ls	0xd4 <bli_spackm_cxk_8_ref+0xd4>
      78: bc6a68a0     	ldr	s0, [x5, x10]
      7c: f100103f     	cmp	x1, #0x4
      80: bc1fc220     	stur	s0, [x17, #-0x4]
      84: 54000429     	b.ls	0x108 <bli_spackm_cxk_8_ref+0x108>
      88: bc6968a0     	ldr	s0, [x5, x9]
      8c: f100143f     	cmp	x1, #0x5
      90: bd000220     	str	s0, [x17]
      94: 54000229     	b.ls	0xd8 <bli_spackm_cxk_8_ref+0xd8>
      98: bc6b68a0     	ldr	s0, [x5, x11]
      9c: f100183f     	cmp	x1, #0x6
      a0: bd000620     	str	s0, [x17, #0x4]
      a4: 54000209     	b.ls	0xe4 <bli_spackm_cxk_8_ref+0xe4>
      a8: 2f00e400     	movi	d0, #0000000000000000
      ac: bc6c68a1     	ldr	s1, [x5, x12]
      b0: f100203f     	cmp	x1, #0x8
      b4: bd000a21     	str	s1, [x17, #0x8]
      b8: 540001a3     	b.lo	0xec <bli_spackm_cxk_8_ref+0xec>
      bc: bc6f68a0     	ldr	s0, [x5, x15]
      c0: 1400000b     	b	0xec <bli_spackm_cxk_8_ref+0xec>
      c4: a93f7e3f     	stp	xzr, xzr, [x17, #-0x10]
      c8: f900023f     	str	xzr, [x17]
      cc: 14000006     	b	0xe4 <bli_spackm_cxk_8_ref+0xe4>
      d0: f81f423f     	stur	xzr, [x17, #-0xc]
      d4: f81fc23f     	stur	xzr, [x17, #-0x4]
      d8: b900063f     	str	wzr, [x17, #0x4]
      dc: 14000002     	b	0xe4 <bli_spackm_cxk_8_ref+0xe4>
      e0: a93ffe3f     	stp	xzr, xzr, [x17, #-0x8]
      e4: 2f00e400     	movi	d0, #0000000000000000
      e8: b9000a3f     	str	wzr, [x17, #0x8]
      ec: d1000610     	sub	x16, x16, #0x1
      f0: bd000e20     	str	s0, [x17, #0xc]
      f4: 8b0d00a5     	add	x5, x5, x13
      f8: f100061f     	cmp	x16, #0x1
      fc: 8b0e0231     	add	x17, x17, x14
     100: 54fffa2c     	b.gt	0x44 <bli_spackm_cxk_8_ref+0x44>
     104: 14000003     	b	0x110 <bli_spackm_cxk_8_ref+0x110>
     108: f900023f     	str	xzr, [x17]
     10c: 17fffff6     	b	0xe4 <bli_spackm_cxk_8_ref+0xe4>
     110: d65f03c0     	ret
