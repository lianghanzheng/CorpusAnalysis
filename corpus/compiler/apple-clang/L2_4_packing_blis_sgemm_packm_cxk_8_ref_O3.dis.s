
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <bli_spackm_cxk_8_ref>:
       0: f100047f     	cmp	x3, #0x1
       4: 5400092b     	b.lt	0x128 <bli_spackm_cxk_8_ref+0x128>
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
      40: 14000007     	b	0x5c <bli_spackm_cxk_8_ref+0x5c>
      44: d1000610     	sub	x16, x16, #0x1
      48: bd000e20     	str	s0, [x17, #0xc]
      4c: 8b0800a5     	add	x5, x5, x8
      50: f100061f     	cmp	x16, #0x1
      54: 8b0e0231     	add	x17, x17, x14
      58: 5400068d     	b.le	0x128 <bli_spackm_cxk_8_ref+0x128>
      5c: f100043f     	cmp	x1, #0x1
      60: 540003eb     	b.lt	0xdc <bli_spackm_cxk_8_ref+0xdc>
      64: bd4000a0     	ldr	s0, [x5]
      68: bc1f0220     	stur	s0, [x17, #-0x10]
      6c: 540003e9     	b.ls	0xe8 <bli_spackm_cxk_8_ref+0xe8>
      70: bc6868a0     	ldr	s0, [x5, x8]
      74: f100083f     	cmp	x1, #0x2
      78: bc1f4220     	stur	s0, [x17, #-0xc]
      7c: 540003e9     	b.ls	0xf8 <bli_spackm_cxk_8_ref+0xf8>
      80: bc6968a0     	ldr	s0, [x5, x9]
      84: f1000c3f     	cmp	x1, #0x3
      88: bc1f8220     	stur	s0, [x17, #-0x8]
      8c: 54000309     	b.ls	0xec <bli_spackm_cxk_8_ref+0xec>
      90: bc6a68a0     	ldr	s0, [x5, x10]
      94: f100103f     	cmp	x1, #0x4
      98: bc1fc220     	stur	s0, [x17, #-0x4]
      9c: 54000429     	b.ls	0x120 <bli_spackm_cxk_8_ref+0x120>
      a0: bc6b68a0     	ldr	s0, [x5, x11]
      a4: f100143f     	cmp	x1, #0x5
      a8: bd000220     	str	s0, [x17]
      ac: 54000229     	b.ls	0xf0 <bli_spackm_cxk_8_ref+0xf0>
      b0: bc6c68a0     	ldr	s0, [x5, x12]
      b4: f100183f     	cmp	x1, #0x6
      b8: bd000620     	str	s0, [x17, #0x4]
      bc: 54000209     	b.ls	0xfc <bli_spackm_cxk_8_ref+0xfc>
      c0: 2f00e400     	movi	d0, #0000000000000000
      c4: bc6d68a1     	ldr	s1, [x5, x13]
      c8: f100203f     	cmp	x1, #0x8
      cc: bd000a21     	str	s1, [x17, #0x8]
      d0: 54fffba3     	b.lo	0x44 <bli_spackm_cxk_8_ref+0x44>
      d4: bc6f68a0     	ldr	s0, [x5, x15]
      d8: 17ffffdb     	b	0x44 <bli_spackm_cxk_8_ref+0x44>
      dc: a93f7e3f     	stp	xzr, xzr, [x17, #-0x10]
      e0: f900023f     	str	xzr, [x17]
      e4: 14000006     	b	0xfc <bli_spackm_cxk_8_ref+0xfc>
      e8: f81f423f     	stur	xzr, [x17, #-0xc]
      ec: f81fc23f     	stur	xzr, [x17, #-0x4]
      f0: b900063f     	str	wzr, [x17, #0x4]
      f4: 14000002     	b	0xfc <bli_spackm_cxk_8_ref+0xfc>
      f8: a93ffe3f     	stp	xzr, xzr, [x17, #-0x8]
      fc: 2f00e400     	movi	d0, #0000000000000000
     100: b9000a3f     	str	wzr, [x17, #0x8]
     104: d1000610     	sub	x16, x16, #0x1
     108: bd000e20     	str	s0, [x17, #0xc]
     10c: 8b0800a5     	add	x5, x5, x8
     110: f100061f     	cmp	x16, #0x1
     114: 8b0e0231     	add	x17, x17, x14
     118: 54fffa2c     	b.gt	0x5c <bli_spackm_cxk_8_ref+0x5c>
     11c: 14000003     	b	0x128 <bli_spackm_cxk_8_ref+0x128>
     120: f900023f     	str	xzr, [x17]
     124: 17fffff6     	b	0xfc <bli_spackm_cxk_8_ref+0xfc>
     128: d65f03c0     	ret
