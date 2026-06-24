
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <bli_spackm_cxk_8_ref>:
       0: f100047f     	cmp	x3, #0x1
       4: 5400084b     	b.lt	0x10c <bli_spackm_cxk_8_ref+0x10c>
       8: d37ef4e8     	lsl	x8, x7, #2
       c: a9403bf1     	ldp	x17, x14, [sp]
      10: 8b0704ed     	add	x13, x7, x7, lsl #1
      14: d37be8ef     	lsl	x15, x7, #5
      18: d37df0e9     	lsl	x9, x7, #3
      1c: 8b07010c     	add	x12, x8, x7
      20: d37ceceb     	lsl	x11, x7, #4
      24: 91000470     	add	x16, x3, #0x1
      28: d37ef5aa     	lsl	x10, x13, #2
      2c: d37ef58c     	lsl	x12, x12, #2
      30: d37df1ad     	lsl	x13, x13, #3
      34: d37ef5ce     	lsl	x14, x14, #2
      38: cb0801ef     	sub	x15, x15, x8
      3c: 91004231     	add	x17, x17, #0x10
      40: f100043f     	cmp	x1, #0x1
      44: 540003eb     	b.lt	0xc0 <bli_spackm_cxk_8_ref+0xc0>
      48: bd4000a0     	ldr	s0, [x5]
      4c: bc1f0220     	stur	s0, [x17, #-0x10]
      50: 540003e9     	b.ls	0xcc <bli_spackm_cxk_8_ref+0xcc>
      54: bc6868a0     	ldr	s0, [x5, x8]
      58: f100083f     	cmp	x1, #0x2
      5c: bc1f4220     	stur	s0, [x17, #-0xc]
      60: 540003e9     	b.ls	0xdc <bli_spackm_cxk_8_ref+0xdc>
      64: bc6968a0     	ldr	s0, [x5, x9]
      68: f1000c3f     	cmp	x1, #0x3
      6c: bc1f8220     	stur	s0, [x17, #-0x8]
      70: 54000309     	b.ls	0xd0 <bli_spackm_cxk_8_ref+0xd0>
      74: bc6a68a0     	ldr	s0, [x5, x10]
      78: f100103f     	cmp	x1, #0x4
      7c: bc1fc220     	stur	s0, [x17, #-0x4]
      80: 54000429     	b.ls	0x104 <bli_spackm_cxk_8_ref+0x104>
      84: bc6b68a0     	ldr	s0, [x5, x11]
      88: f100143f     	cmp	x1, #0x5
      8c: bd000220     	str	s0, [x17]
      90: 54000229     	b.ls	0xd4 <bli_spackm_cxk_8_ref+0xd4>
      94: bc6c68a0     	ldr	s0, [x5, x12]
      98: f100183f     	cmp	x1, #0x6
      9c: bd000620     	str	s0, [x17, #0x4]
      a0: 54000209     	b.ls	0xe0 <bli_spackm_cxk_8_ref+0xe0>
      a4: 2f00e400     	movi	d0, #0000000000000000
      a8: bc6d68a1     	ldr	s1, [x5, x13]
      ac: f100203f     	cmp	x1, #0x8
      b0: bd000a21     	str	s1, [x17, #0x8]
      b4: 540001a3     	b.lo	0xe8 <bli_spackm_cxk_8_ref+0xe8>
      b8: bc6f68a0     	ldr	s0, [x5, x15]
      bc: 1400000b     	b	0xe8 <bli_spackm_cxk_8_ref+0xe8>
      c0: a93f7e3f     	stp	xzr, xzr, [x17, #-0x10]
      c4: f900023f     	str	xzr, [x17]
      c8: 14000006     	b	0xe0 <bli_spackm_cxk_8_ref+0xe0>
      cc: f81f423f     	stur	xzr, [x17, #-0xc]
      d0: f81fc23f     	stur	xzr, [x17, #-0x4]
      d4: b900063f     	str	wzr, [x17, #0x4]
      d8: 14000002     	b	0xe0 <bli_spackm_cxk_8_ref+0xe0>
      dc: a93ffe3f     	stp	xzr, xzr, [x17, #-0x8]
      e0: 2f00e400     	movi	d0, #0000000000000000
      e4: b9000a3f     	str	wzr, [x17, #0x8]
      e8: d1000610     	sub	x16, x16, #0x1
      ec: bd000e20     	str	s0, [x17, #0xc]
      f0: 8b0800a5     	add	x5, x5, x8
      f4: f100061f     	cmp	x16, #0x1
      f8: 8b0e0231     	add	x17, x17, x14
      fc: 54fffa2c     	b.gt	0x40 <bli_spackm_cxk_8_ref+0x40>
     100: 14000003     	b	0x10c <bli_spackm_cxk_8_ref+0x10c>
     104: f900023f     	str	xzr, [x17]
     108: 17fffff6     	b	0xe0 <bli_spackm_cxk_8_ref+0xe0>
     10c: d65f03c0     	ret
