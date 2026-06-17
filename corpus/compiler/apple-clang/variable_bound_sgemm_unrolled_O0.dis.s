
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_unrolled>:
       0: d10143ff     	sub	sp, sp, #0x50
       4: b9004fe0     	str	w0, [sp, #0x4c]
       8: b9004be1     	str	w1, [sp, #0x48]
       c: b90047e2     	str	w2, [sp, #0x44]
      10: f9001fe3     	str	x3, [sp, #0x38]
      14: f9001be4     	str	x4, [sp, #0x30]
      18: f90017e5     	str	x5, [sp, #0x28]
      1c: b90027ff     	str	wzr, [sp, #0x24]
      20: 14000001     	b	0x24 <sgemm_unrolled+0x24>
      24: b94027e8     	ldr	w8, [sp, #0x24]
      28: b9404fe9     	ldr	w9, [sp, #0x4c]
      2c: 6b090108     	subs	w8, w8, w9
      30: 5400136a     	b.ge	0x29c <sgemm_unrolled+0x29c>
      34: 14000001     	b	0x38 <sgemm_unrolled+0x38>
      38: b90023ff     	str	wzr, [sp, #0x20]
      3c: 14000001     	b	0x40 <sgemm_unrolled+0x40>
      40: b94023e8     	ldr	w8, [sp, #0x20]
      44: b9404be9     	ldr	w9, [sp, #0x48]
      48: 6b090108     	subs	w8, w8, w9
      4c: 540011ea     	b.ge	0x288 <sgemm_unrolled+0x288>
      50: 14000001     	b	0x54 <sgemm_unrolled+0x54>
      54: 2f00e400     	movi	d0, #0000000000000000
      58: bd001fe0     	str	s0, [sp, #0x1c]
      5c: bd001be0     	str	s0, [sp, #0x18]
      60: bd0017e0     	str	s0, [sp, #0x14]
      64: bd0013e0     	str	s0, [sp, #0x10]
      68: b9000fff     	str	wzr, [sp, #0xc]
      6c: 14000001     	b	0x70 <sgemm_unrolled+0x70>
      70: b9400fe8     	ldr	w8, [sp, #0xc]
      74: 11000d08     	add	w8, w8, #0x3
      78: b94047e9     	ldr	w9, [sp, #0x44]
      7c: 6b090108     	subs	w8, w8, w9
      80: 54000a6a     	b.ge	0x1cc <sgemm_unrolled+0x1cc>
      84: 14000001     	b	0x88 <sgemm_unrolled+0x88>
      88: f9401fe8     	ldr	x8, [sp, #0x38]
      8c: b94027e9     	ldr	w9, [sp, #0x24]
      90: b94047ea     	ldr	w10, [sp, #0x44]
      94: 1b0a7d29     	mul	w9, w9, w10
      98: b9400fea     	ldr	w10, [sp, #0xc]
      9c: 0b0a0129     	add	w9, w9, w10
      a0: 11000129     	add	w9, w9, #0x0
      a4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      a8: f9401be8     	ldr	x8, [sp, #0x30]
      ac: b9400fe9     	ldr	w9, [sp, #0xc]
      b0: 11000129     	add	w9, w9, #0x0
      b4: b9404bea     	ldr	w10, [sp, #0x48]
      b8: 1b0a7d29     	mul	w9, w9, w10
      bc: b94023ea     	ldr	w10, [sp, #0x20]
      c0: 0b0a0129     	add	w9, w9, w10
      c4: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
      c8: bd401fe2     	ldr	s2, [sp, #0x1c]
      cc: 1f010800     	fmadd	s0, s0, s1, s2
      d0: bd001fe0     	str	s0, [sp, #0x1c]
      d4: f9401fe8     	ldr	x8, [sp, #0x38]
      d8: b94027e9     	ldr	w9, [sp, #0x24]
      dc: b94047ea     	ldr	w10, [sp, #0x44]
      e0: 1b0a7d29     	mul	w9, w9, w10
      e4: b9400fea     	ldr	w10, [sp, #0xc]
      e8: 0b0a0129     	add	w9, w9, w10
      ec: 11000529     	add	w9, w9, #0x1
      f0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      f4: f9401be8     	ldr	x8, [sp, #0x30]
      f8: b9400fe9     	ldr	w9, [sp, #0xc]
      fc: 11000529     	add	w9, w9, #0x1
     100: b9404bea     	ldr	w10, [sp, #0x48]
     104: 1b0a7d29     	mul	w9, w9, w10
     108: b94023ea     	ldr	w10, [sp, #0x20]
     10c: 0b0a0129     	add	w9, w9, w10
     110: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
     114: bd401be2     	ldr	s2, [sp, #0x18]
     118: 1f010800     	fmadd	s0, s0, s1, s2
     11c: bd001be0     	str	s0, [sp, #0x18]
     120: f9401fe8     	ldr	x8, [sp, #0x38]
     124: b94027e9     	ldr	w9, [sp, #0x24]
     128: b94047ea     	ldr	w10, [sp, #0x44]
     12c: 1b0a7d29     	mul	w9, w9, w10
     130: b9400fea     	ldr	w10, [sp, #0xc]
     134: 0b0a0129     	add	w9, w9, w10
     138: 11000929     	add	w9, w9, #0x2
     13c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     140: f9401be8     	ldr	x8, [sp, #0x30]
     144: b9400fe9     	ldr	w9, [sp, #0xc]
     148: 11000929     	add	w9, w9, #0x2
     14c: b9404bea     	ldr	w10, [sp, #0x48]
     150: 1b0a7d29     	mul	w9, w9, w10
     154: b94023ea     	ldr	w10, [sp, #0x20]
     158: 0b0a0129     	add	w9, w9, w10
     15c: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
     160: bd4017e2     	ldr	s2, [sp, #0x14]
     164: 1f010800     	fmadd	s0, s0, s1, s2
     168: bd0017e0     	str	s0, [sp, #0x14]
     16c: f9401fe8     	ldr	x8, [sp, #0x38]
     170: b94027e9     	ldr	w9, [sp, #0x24]
     174: b94047ea     	ldr	w10, [sp, #0x44]
     178: 1b0a7d29     	mul	w9, w9, w10
     17c: b9400fea     	ldr	w10, [sp, #0xc]
     180: 0b0a0129     	add	w9, w9, w10
     184: 11000d29     	add	w9, w9, #0x3
     188: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     18c: f9401be8     	ldr	x8, [sp, #0x30]
     190: b9400fe9     	ldr	w9, [sp, #0xc]
     194: 11000d29     	add	w9, w9, #0x3
     198: b9404bea     	ldr	w10, [sp, #0x48]
     19c: 1b0a7d29     	mul	w9, w9, w10
     1a0: b94023ea     	ldr	w10, [sp, #0x20]
     1a4: 0b0a0129     	add	w9, w9, w10
     1a8: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
     1ac: bd4013e2     	ldr	s2, [sp, #0x10]
     1b0: 1f010800     	fmadd	s0, s0, s1, s2
     1b4: bd0013e0     	str	s0, [sp, #0x10]
     1b8: 14000001     	b	0x1bc <sgemm_unrolled+0x1bc>
     1bc: b9400fe8     	ldr	w8, [sp, #0xc]
     1c0: 11001108     	add	w8, w8, #0x4
     1c4: b9000fe8     	str	w8, [sp, #0xc]
     1c8: 17ffffaa     	b	0x70 <sgemm_unrolled+0x70>
     1cc: 14000001     	b	0x1d0 <sgemm_unrolled+0x1d0>
     1d0: b9400fe8     	ldr	w8, [sp, #0xc]
     1d4: b94047e9     	ldr	w9, [sp, #0x44]
     1d8: 6b090108     	subs	w8, w8, w9
     1dc: 5400030a     	b.ge	0x23c <sgemm_unrolled+0x23c>
     1e0: 14000001     	b	0x1e4 <sgemm_unrolled+0x1e4>
     1e4: f9401fe8     	ldr	x8, [sp, #0x38]
     1e8: b94027e9     	ldr	w9, [sp, #0x24]
     1ec: b94047ea     	ldr	w10, [sp, #0x44]
     1f0: 1b0a7d29     	mul	w9, w9, w10
     1f4: b9400fea     	ldr	w10, [sp, #0xc]
     1f8: 0b0a0129     	add	w9, w9, w10
     1fc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     200: f9401be8     	ldr	x8, [sp, #0x30]
     204: b9400fe9     	ldr	w9, [sp, #0xc]
     208: b9404bea     	ldr	w10, [sp, #0x48]
     20c: 1b0a7d29     	mul	w9, w9, w10
     210: b94023ea     	ldr	w10, [sp, #0x20]
     214: 0b0a0129     	add	w9, w9, w10
     218: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
     21c: bd401fe2     	ldr	s2, [sp, #0x1c]
     220: 1f010800     	fmadd	s0, s0, s1, s2
     224: bd001fe0     	str	s0, [sp, #0x1c]
     228: 14000001     	b	0x22c <sgemm_unrolled+0x22c>
     22c: b9400fe8     	ldr	w8, [sp, #0xc]
     230: 11000508     	add	w8, w8, #0x1
     234: b9000fe8     	str	w8, [sp, #0xc]
     238: 17ffffe6     	b	0x1d0 <sgemm_unrolled+0x1d0>
     23c: bd401fe0     	ldr	s0, [sp, #0x1c]
     240: bd401be1     	ldr	s1, [sp, #0x18]
     244: 1e212800     	fadd	s0, s0, s1
     248: bd4017e1     	ldr	s1, [sp, #0x14]
     24c: 1e212800     	fadd	s0, s0, s1
     250: bd4013e1     	ldr	s1, [sp, #0x10]
     254: 1e212800     	fadd	s0, s0, s1
     258: f94017e8     	ldr	x8, [sp, #0x28]
     25c: b94027e9     	ldr	w9, [sp, #0x24]
     260: b9404bea     	ldr	w10, [sp, #0x48]
     264: 1b0a7d29     	mul	w9, w9, w10
     268: b94023ea     	ldr	w10, [sp, #0x20]
     26c: 0b0a0129     	add	w9, w9, w10
     270: bc29d900     	str	s0, [x8, w9, sxtw #2]
     274: 14000001     	b	0x278 <sgemm_unrolled+0x278>
     278: b94023e8     	ldr	w8, [sp, #0x20]
     27c: 11000508     	add	w8, w8, #0x1
     280: b90023e8     	str	w8, [sp, #0x20]
     284: 17ffff6f     	b	0x40 <sgemm_unrolled+0x40>
     288: 14000001     	b	0x28c <sgemm_unrolled+0x28c>
     28c: b94027e8     	ldr	w8, [sp, #0x24]
     290: 11000508     	add	w8, w8, #0x1
     294: b90027e8     	str	w8, [sp, #0x24]
     298: 17ffff63     	b	0x24 <sgemm_unrolled+0x24>
     29c: 910143ff     	add	sp, sp, #0x50
     2a0: d65f03c0     	ret
