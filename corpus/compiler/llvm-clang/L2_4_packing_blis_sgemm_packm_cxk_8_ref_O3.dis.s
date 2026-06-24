
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <bli_spackm_cxk_8_ref>:
       0: f100047f     	cmp	x3, #0x1
       4: 5400094b     	b.lt	0x12c <bli_spackm_cxk_8_ref+0x12c>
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
      44: 14000007     	b	0x60 <bli_spackm_cxk_8_ref+0x60>
      48: d1000610     	sub	x16, x16, #0x1
      4c: bd000e20     	str	s0, [x17, #0xc]
      50: 8b0d00a5     	add	x5, x5, x13
      54: f100061f     	cmp	x16, #0x1
      58: 8b0e0231     	add	x17, x17, x14
      5c: 5400068d     	b.le	0x12c <bli_spackm_cxk_8_ref+0x12c>
      60: f100043f     	cmp	x1, #0x1
      64: 540003eb     	b.lt	0xe0 <bli_spackm_cxk_8_ref+0xe0>
      68: bd4000a0     	ldr	s0, [x5]
      6c: bc1f0220     	stur	s0, [x17, #-0x10]
      70: 540003e9     	b.ls	0xec <bli_spackm_cxk_8_ref+0xec>
      74: bc6678a0     	ldr	s0, [x5, x6, lsl #2]
      78: f100083f     	cmp	x1, #0x2
      7c: bc1f4220     	stur	s0, [x17, #-0xc]
      80: 540003e9     	b.ls	0xfc <bli_spackm_cxk_8_ref+0xfc>
      84: bc6868a0     	ldr	s0, [x5, x8]
      88: f1000c3f     	cmp	x1, #0x3
      8c: bc1f8220     	stur	s0, [x17, #-0x8]
      90: 54000309     	b.ls	0xf0 <bli_spackm_cxk_8_ref+0xf0>
      94: bc6a68a0     	ldr	s0, [x5, x10]
      98: f100103f     	cmp	x1, #0x4
      9c: bc1fc220     	stur	s0, [x17, #-0x4]
      a0: 54000429     	b.ls	0x124 <bli_spackm_cxk_8_ref+0x124>
      a4: bc6968a0     	ldr	s0, [x5, x9]
      a8: f100143f     	cmp	x1, #0x5
      ac: bd000220     	str	s0, [x17]
      b0: 54000229     	b.ls	0xf4 <bli_spackm_cxk_8_ref+0xf4>
      b4: bc6b68a0     	ldr	s0, [x5, x11]
      b8: f100183f     	cmp	x1, #0x6
      bc: bd000620     	str	s0, [x17, #0x4]
      c0: 54000209     	b.ls	0x100 <bli_spackm_cxk_8_ref+0x100>
      c4: 2f00e400     	movi	d0, #0000000000000000
      c8: bc6c68a1     	ldr	s1, [x5, x12]
      cc: f100203f     	cmp	x1, #0x8
      d0: bd000a21     	str	s1, [x17, #0x8]
      d4: 54fffba3     	b.lo	0x48 <bli_spackm_cxk_8_ref+0x48>
      d8: bc6f68a0     	ldr	s0, [x5, x15]
      dc: 17ffffdb     	b	0x48 <bli_spackm_cxk_8_ref+0x48>
      e0: a93f7e3f     	stp	xzr, xzr, [x17, #-0x10]
      e4: f900023f     	str	xzr, [x17]
      e8: 14000006     	b	0x100 <bli_spackm_cxk_8_ref+0x100>
      ec: f81f423f     	stur	xzr, [x17, #-0xc]
      f0: f81fc23f     	stur	xzr, [x17, #-0x4]
      f4: b900063f     	str	wzr, [x17, #0x4]
      f8: 14000002     	b	0x100 <bli_spackm_cxk_8_ref+0x100>
      fc: a93ffe3f     	stp	xzr, xzr, [x17, #-0x8]
     100: 2f00e400     	movi	d0, #0000000000000000
     104: b9000a3f     	str	wzr, [x17, #0x8]
     108: d1000610     	sub	x16, x16, #0x1
     10c: bd000e20     	str	s0, [x17, #0xc]
     110: 8b0d00a5     	add	x5, x5, x13
     114: f100061f     	cmp	x16, #0x1
     118: 8b0e0231     	add	x17, x17, x14
     11c: 54fffa2c     	b.gt	0x60 <bli_spackm_cxk_8_ref+0x60>
     120: 14000003     	b	0x12c <bli_spackm_cxk_8_ref+0x12c>
     124: f900023f     	str	xzr, [x17]
     128: 17fffff6     	b	0x100 <bli_spackm_cxk_8_ref+0x100>
     12c: d65f03c0     	ret
