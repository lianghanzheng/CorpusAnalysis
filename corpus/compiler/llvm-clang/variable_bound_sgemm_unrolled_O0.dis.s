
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
      30: 5400134a     	b.ge	0x298 <sgemm_unrolled+0x298>
      34: 14000001     	b	0x38 <sgemm_unrolled+0x38>
      38: b90023ff     	str	wzr, [sp, #0x20]
      3c: 14000001     	b	0x40 <sgemm_unrolled+0x40>
      40: b94023e8     	ldr	w8, [sp, #0x20]
      44: b9404be9     	ldr	w9, [sp, #0x48]
      48: 6b090108     	subs	w8, w8, w9
      4c: 540011ca     	b.ge	0x284 <sgemm_unrolled+0x284>
      50: 14000001     	b	0x54 <sgemm_unrolled+0x54>
      54: b9001fff     	str	wzr, [sp, #0x1c]
      58: b9001bff     	str	wzr, [sp, #0x18]
      5c: b90017ff     	str	wzr, [sp, #0x14]
      60: b90013ff     	str	wzr, [sp, #0x10]
      64: b9000fff     	str	wzr, [sp, #0xc]
      68: 14000001     	b	0x6c <sgemm_unrolled+0x6c>
      6c: b9400fe8     	ldr	w8, [sp, #0xc]
      70: 11000d08     	add	w8, w8, #0x3
      74: b94047e9     	ldr	w9, [sp, #0x44]
      78: 6b090108     	subs	w8, w8, w9
      7c: 54000a6a     	b.ge	0x1c8 <sgemm_unrolled+0x1c8>
      80: 14000001     	b	0x84 <sgemm_unrolled+0x84>
      84: f9401fe8     	ldr	x8, [sp, #0x38]
      88: b94027e9     	ldr	w9, [sp, #0x24]
      8c: b94047ea     	ldr	w10, [sp, #0x44]
      90: 1b0a7d29     	mul	w9, w9, w10
      94: b9400fea     	ldr	w10, [sp, #0xc]
      98: 0b0a0129     	add	w9, w9, w10
      9c: 11000129     	add	w9, w9, #0x0
      a0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      a4: f9401be8     	ldr	x8, [sp, #0x30]
      a8: b9400fe9     	ldr	w9, [sp, #0xc]
      ac: 11000129     	add	w9, w9, #0x0
      b0: b9404bea     	ldr	w10, [sp, #0x48]
      b4: 1b0a7d29     	mul	w9, w9, w10
      b8: b94023ea     	ldr	w10, [sp, #0x20]
      bc: 0b0a0129     	add	w9, w9, w10
      c0: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
      c4: bd401fe2     	ldr	s2, [sp, #0x1c]
      c8: 1f010800     	fmadd	s0, s0, s1, s2
      cc: bd001fe0     	str	s0, [sp, #0x1c]
      d0: f9401fe8     	ldr	x8, [sp, #0x38]
      d4: b94027e9     	ldr	w9, [sp, #0x24]
      d8: b94047ea     	ldr	w10, [sp, #0x44]
      dc: 1b0a7d29     	mul	w9, w9, w10
      e0: b9400fea     	ldr	w10, [sp, #0xc]
      e4: 0b0a0129     	add	w9, w9, w10
      e8: 11000529     	add	w9, w9, #0x1
      ec: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      f0: f9401be8     	ldr	x8, [sp, #0x30]
      f4: b9400fe9     	ldr	w9, [sp, #0xc]
      f8: 11000529     	add	w9, w9, #0x1
      fc: b9404bea     	ldr	w10, [sp, #0x48]
     100: 1b0a7d29     	mul	w9, w9, w10
     104: b94023ea     	ldr	w10, [sp, #0x20]
     108: 0b0a0129     	add	w9, w9, w10
     10c: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
     110: bd401be2     	ldr	s2, [sp, #0x18]
     114: 1f010800     	fmadd	s0, s0, s1, s2
     118: bd001be0     	str	s0, [sp, #0x18]
     11c: f9401fe8     	ldr	x8, [sp, #0x38]
     120: b94027e9     	ldr	w9, [sp, #0x24]
     124: b94047ea     	ldr	w10, [sp, #0x44]
     128: 1b0a7d29     	mul	w9, w9, w10
     12c: b9400fea     	ldr	w10, [sp, #0xc]
     130: 0b0a0129     	add	w9, w9, w10
     134: 11000929     	add	w9, w9, #0x2
     138: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     13c: f9401be8     	ldr	x8, [sp, #0x30]
     140: b9400fe9     	ldr	w9, [sp, #0xc]
     144: 11000929     	add	w9, w9, #0x2
     148: b9404bea     	ldr	w10, [sp, #0x48]
     14c: 1b0a7d29     	mul	w9, w9, w10
     150: b94023ea     	ldr	w10, [sp, #0x20]
     154: 0b0a0129     	add	w9, w9, w10
     158: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
     15c: bd4017e2     	ldr	s2, [sp, #0x14]
     160: 1f010800     	fmadd	s0, s0, s1, s2
     164: bd0017e0     	str	s0, [sp, #0x14]
     168: f9401fe8     	ldr	x8, [sp, #0x38]
     16c: b94027e9     	ldr	w9, [sp, #0x24]
     170: b94047ea     	ldr	w10, [sp, #0x44]
     174: 1b0a7d29     	mul	w9, w9, w10
     178: b9400fea     	ldr	w10, [sp, #0xc]
     17c: 0b0a0129     	add	w9, w9, w10
     180: 11000d29     	add	w9, w9, #0x3
     184: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     188: f9401be8     	ldr	x8, [sp, #0x30]
     18c: b9400fe9     	ldr	w9, [sp, #0xc]
     190: 11000d29     	add	w9, w9, #0x3
     194: b9404bea     	ldr	w10, [sp, #0x48]
     198: 1b0a7d29     	mul	w9, w9, w10
     19c: b94023ea     	ldr	w10, [sp, #0x20]
     1a0: 0b0a0129     	add	w9, w9, w10
     1a4: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
     1a8: bd4013e2     	ldr	s2, [sp, #0x10]
     1ac: 1f010800     	fmadd	s0, s0, s1, s2
     1b0: bd0013e0     	str	s0, [sp, #0x10]
     1b4: 14000001     	b	0x1b8 <sgemm_unrolled+0x1b8>
     1b8: b9400fe8     	ldr	w8, [sp, #0xc]
     1bc: 11001108     	add	w8, w8, #0x4
     1c0: b9000fe8     	str	w8, [sp, #0xc]
     1c4: 17ffffaa     	b	0x6c <sgemm_unrolled+0x6c>
     1c8: 14000001     	b	0x1cc <sgemm_unrolled+0x1cc>
     1cc: b9400fe8     	ldr	w8, [sp, #0xc]
     1d0: b94047e9     	ldr	w9, [sp, #0x44]
     1d4: 6b090108     	subs	w8, w8, w9
     1d8: 5400030a     	b.ge	0x238 <sgemm_unrolled+0x238>
     1dc: 14000001     	b	0x1e0 <sgemm_unrolled+0x1e0>
     1e0: f9401fe8     	ldr	x8, [sp, #0x38]
     1e4: b94027e9     	ldr	w9, [sp, #0x24]
     1e8: b94047ea     	ldr	w10, [sp, #0x44]
     1ec: 1b0a7d29     	mul	w9, w9, w10
     1f0: b9400fea     	ldr	w10, [sp, #0xc]
     1f4: 0b0a0129     	add	w9, w9, w10
     1f8: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     1fc: f9401be8     	ldr	x8, [sp, #0x30]
     200: b9400fe9     	ldr	w9, [sp, #0xc]
     204: b9404bea     	ldr	w10, [sp, #0x48]
     208: 1b0a7d29     	mul	w9, w9, w10
     20c: b94023ea     	ldr	w10, [sp, #0x20]
     210: 0b0a0129     	add	w9, w9, w10
     214: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
     218: bd401fe2     	ldr	s2, [sp, #0x1c]
     21c: 1f010800     	fmadd	s0, s0, s1, s2
     220: bd001fe0     	str	s0, [sp, #0x1c]
     224: 14000001     	b	0x228 <sgemm_unrolled+0x228>
     228: b9400fe8     	ldr	w8, [sp, #0xc]
     22c: 11000508     	add	w8, w8, #0x1
     230: b9000fe8     	str	w8, [sp, #0xc]
     234: 17ffffe6     	b	0x1cc <sgemm_unrolled+0x1cc>
     238: bd401fe0     	ldr	s0, [sp, #0x1c]
     23c: bd401be1     	ldr	s1, [sp, #0x18]
     240: 1e212800     	fadd	s0, s0, s1
     244: bd4017e1     	ldr	s1, [sp, #0x14]
     248: 1e212800     	fadd	s0, s0, s1
     24c: bd4013e1     	ldr	s1, [sp, #0x10]
     250: 1e212800     	fadd	s0, s0, s1
     254: f94017e8     	ldr	x8, [sp, #0x28]
     258: b94027e9     	ldr	w9, [sp, #0x24]
     25c: b9404bea     	ldr	w10, [sp, #0x48]
     260: 1b0a7d29     	mul	w9, w9, w10
     264: b94023ea     	ldr	w10, [sp, #0x20]
     268: 0b0a0129     	add	w9, w9, w10
     26c: bc29d900     	str	s0, [x8, w9, sxtw #2]
     270: 14000001     	b	0x274 <sgemm_unrolled+0x274>
     274: b94023e8     	ldr	w8, [sp, #0x20]
     278: 11000508     	add	w8, w8, #0x1
     27c: b90023e8     	str	w8, [sp, #0x20]
     280: 17ffff70     	b	0x40 <sgemm_unrolled+0x40>
     284: 14000001     	b	0x288 <sgemm_unrolled+0x288>
     288: b94027e8     	ldr	w8, [sp, #0x24]
     28c: 11000508     	add	w8, w8, #0x1
     290: b90027e8     	str	w8, [sp, #0x24]
     294: 17ffff64     	b	0x24 <sgemm_unrolled+0x24>
     298: 910143ff     	add	sp, sp, #0x50
     29c: d65f03c0     	ret
