
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_tiled>:
       0: d10143ff     	sub	sp, sp, #0x50
       4: b9004fe0     	str	w0, [sp, #0x4c]
       8: b9004be1     	str	w1, [sp, #0x48]
       c: b90047e2     	str	w2, [sp, #0x44]
      10: f9001fe3     	str	x3, [sp, #0x38]
      14: f9001be4     	str	x4, [sp, #0x30]
      18: f90017e5     	str	x5, [sp, #0x28]
      1c: b90027ff     	str	wzr, [sp, #0x24]
      20: 14000001     	b	0x24 <sgemm_full_tiled+0x24>
      24: b94027e8     	ldr	w8, [sp, #0x24]
      28: b9404fe9     	ldr	w9, [sp, #0x4c]
      2c: 6b090108     	subs	w8, w8, w9
      30: 5400116a     	b.ge	0x25c <sgemm_full_tiled+0x25c>
      34: 14000001     	b	0x38 <sgemm_full_tiled+0x38>
      38: b90023ff     	str	wzr, [sp, #0x20]
      3c: 14000001     	b	0x40 <sgemm_full_tiled+0x40>
      40: b94023e8     	ldr	w8, [sp, #0x20]
      44: b9404be9     	ldr	w9, [sp, #0x48]
      48: 6b090108     	subs	w8, w8, w9
      4c: 54000fea     	b.ge	0x248 <sgemm_full_tiled+0x248>
      50: 14000001     	b	0x54 <sgemm_full_tiled+0x54>
      54: b9001fff     	str	wzr, [sp, #0x1c]
      58: 14000001     	b	0x5c <sgemm_full_tiled+0x5c>
      5c: b9401fe8     	ldr	w8, [sp, #0x1c]
      60: b94047e9     	ldr	w9, [sp, #0x44]
      64: 6b090108     	subs	w8, w8, w9
      68: 54000e6a     	b.ge	0x234 <sgemm_full_tiled+0x234>
      6c: 14000001     	b	0x70 <sgemm_full_tiled+0x70>
      70: b94027e8     	ldr	w8, [sp, #0x24]
      74: b9001be8     	str	w8, [sp, #0x18]
      78: 14000001     	b	0x7c <sgemm_full_tiled+0x7c>
      7c: b9401be9     	ldr	w9, [sp, #0x18]
      80: b94027e8     	ldr	w8, [sp, #0x24]
      84: 1100810a     	add	w10, w8, #0x20
      88: 52800008     	mov	w8, #0x0                // =0
      8c: 6b0a0129     	subs	w9, w9, w10
      90: b9000be8     	str	w8, [sp, #0x8]
      94: 5400010a     	b.ge	0xb4 <sgemm_full_tiled+0xb4>
      98: 14000001     	b	0x9c <sgemm_full_tiled+0x9c>
      9c: b9401be8     	ldr	w8, [sp, #0x18]
      a0: b9404fe9     	ldr	w9, [sp, #0x4c]
      a4: 6b090108     	subs	w8, w8, w9
      a8: 1a9fa7e8     	cset	w8, lt
      ac: b9000be8     	str	w8, [sp, #0x8]
      b0: 14000001     	b	0xb4 <sgemm_full_tiled+0xb4>
      b4: b9400be8     	ldr	w8, [sp, #0x8]
      b8: 36000b48     	tbz	w8, #0x0, 0x220 <sgemm_full_tiled+0x220>
      bc: 14000001     	b	0xc0 <sgemm_full_tiled+0xc0>
      c0: b94023e8     	ldr	w8, [sp, #0x20]
      c4: b90017e8     	str	w8, [sp, #0x14]
      c8: 14000001     	b	0xcc <sgemm_full_tiled+0xcc>
      cc: b94017e9     	ldr	w9, [sp, #0x14]
      d0: b94023e8     	ldr	w8, [sp, #0x20]
      d4: 1100810a     	add	w10, w8, #0x20
      d8: 52800008     	mov	w8, #0x0                // =0
      dc: 6b0a0129     	subs	w9, w9, w10
      e0: b90007e8     	str	w8, [sp, #0x4]
      e4: 5400010a     	b.ge	0x104 <sgemm_full_tiled+0x104>
      e8: 14000001     	b	0xec <sgemm_full_tiled+0xec>
      ec: b94017e8     	ldr	w8, [sp, #0x14]
      f0: b9404be9     	ldr	w9, [sp, #0x48]
      f4: 6b090108     	subs	w8, w8, w9
      f8: 1a9fa7e8     	cset	w8, lt
      fc: b90007e8     	str	w8, [sp, #0x4]
     100: 14000001     	b	0x104 <sgemm_full_tiled+0x104>
     104: b94007e8     	ldr	w8, [sp, #0x4]
     108: 36000828     	tbz	w8, #0x0, 0x20c <sgemm_full_tiled+0x20c>
     10c: 14000001     	b	0x110 <sgemm_full_tiled+0x110>
     110: f94017e8     	ldr	x8, [sp, #0x28]
     114: b9401be9     	ldr	w9, [sp, #0x18]
     118: b9404bea     	ldr	w10, [sp, #0x48]
     11c: 1b0a7d29     	mul	w9, w9, w10
     120: b94017ea     	ldr	w10, [sp, #0x14]
     124: 0b0a0129     	add	w9, w9, w10
     128: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     12c: bd0013e0     	str	s0, [sp, #0x10]
     130: b9401fe8     	ldr	w8, [sp, #0x1c]
     134: b9000fe8     	str	w8, [sp, #0xc]
     138: 14000001     	b	0x13c <sgemm_full_tiled+0x13c>
     13c: b9400fe9     	ldr	w9, [sp, #0xc]
     140: b9401fe8     	ldr	w8, [sp, #0x1c]
     144: 1100810a     	add	w10, w8, #0x20
     148: 52800008     	mov	w8, #0x0                // =0
     14c: 6b0a0129     	subs	w9, w9, w10
     150: b90003e8     	str	w8, [sp]
     154: 5400010a     	b.ge	0x174 <sgemm_full_tiled+0x174>
     158: 14000001     	b	0x15c <sgemm_full_tiled+0x15c>
     15c: b9400fe8     	ldr	w8, [sp, #0xc]
     160: b94047e9     	ldr	w9, [sp, #0x44]
     164: 6b090108     	subs	w8, w8, w9
     168: 1a9fa7e8     	cset	w8, lt
     16c: b90003e8     	str	w8, [sp]
     170: 14000001     	b	0x174 <sgemm_full_tiled+0x174>
     174: b94003e8     	ldr	w8, [sp]
     178: 36000308     	tbz	w8, #0x0, 0x1d8 <sgemm_full_tiled+0x1d8>
     17c: 14000001     	b	0x180 <sgemm_full_tiled+0x180>
     180: f9401fe8     	ldr	x8, [sp, #0x38]
     184: b9401be9     	ldr	w9, [sp, #0x18]
     188: b94047ea     	ldr	w10, [sp, #0x44]
     18c: 1b0a7d29     	mul	w9, w9, w10
     190: b9400fea     	ldr	w10, [sp, #0xc]
     194: 0b0a0129     	add	w9, w9, w10
     198: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     19c: f9401be8     	ldr	x8, [sp, #0x30]
     1a0: b9400fe9     	ldr	w9, [sp, #0xc]
     1a4: b9404bea     	ldr	w10, [sp, #0x48]
     1a8: 1b0a7d29     	mul	w9, w9, w10
     1ac: b94017ea     	ldr	w10, [sp, #0x14]
     1b0: 0b0a0129     	add	w9, w9, w10
     1b4: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
     1b8: bd4013e2     	ldr	s2, [sp, #0x10]
     1bc: 1f010800     	fmadd	s0, s0, s1, s2
     1c0: bd0013e0     	str	s0, [sp, #0x10]
     1c4: 14000001     	b	0x1c8 <sgemm_full_tiled+0x1c8>
     1c8: b9400fe8     	ldr	w8, [sp, #0xc]
     1cc: 11000508     	add	w8, w8, #0x1
     1d0: b9000fe8     	str	w8, [sp, #0xc]
     1d4: 17ffffda     	b	0x13c <sgemm_full_tiled+0x13c>
     1d8: bd4013e0     	ldr	s0, [sp, #0x10]
     1dc: f94017e8     	ldr	x8, [sp, #0x28]
     1e0: b9401be9     	ldr	w9, [sp, #0x18]
     1e4: b9404bea     	ldr	w10, [sp, #0x48]
     1e8: 1b0a7d29     	mul	w9, w9, w10
     1ec: b94017ea     	ldr	w10, [sp, #0x14]
     1f0: 0b0a0129     	add	w9, w9, w10
     1f4: bc29d900     	str	s0, [x8, w9, sxtw #2]
     1f8: 14000001     	b	0x1fc <sgemm_full_tiled+0x1fc>
     1fc: b94017e8     	ldr	w8, [sp, #0x14]
     200: 11000508     	add	w8, w8, #0x1
     204: b90017e8     	str	w8, [sp, #0x14]
     208: 17ffffb1     	b	0xcc <sgemm_full_tiled+0xcc>
     20c: 14000001     	b	0x210 <sgemm_full_tiled+0x210>
     210: b9401be8     	ldr	w8, [sp, #0x18]
     214: 11000508     	add	w8, w8, #0x1
     218: b9001be8     	str	w8, [sp, #0x18]
     21c: 17ffff98     	b	0x7c <sgemm_full_tiled+0x7c>
     220: 14000001     	b	0x224 <sgemm_full_tiled+0x224>
     224: b9401fe8     	ldr	w8, [sp, #0x1c]
     228: 11008108     	add	w8, w8, #0x20
     22c: b9001fe8     	str	w8, [sp, #0x1c]
     230: 17ffff8b     	b	0x5c <sgemm_full_tiled+0x5c>
     234: 14000001     	b	0x238 <sgemm_full_tiled+0x238>
     238: b94023e8     	ldr	w8, [sp, #0x20]
     23c: 11008108     	add	w8, w8, #0x20
     240: b90023e8     	str	w8, [sp, #0x20]
     244: 17ffff7f     	b	0x40 <sgemm_full_tiled+0x40>
     248: 14000001     	b	0x24c <sgemm_full_tiled+0x24c>
     24c: b94027e8     	ldr	w8, [sp, #0x24]
     250: 11008108     	add	w8, w8, #0x20
     254: b90027e8     	str	w8, [sp, #0x24]
     258: 17ffff73     	b	0x24 <sgemm_full_tiled+0x24>
     25c: 910143ff     	add	sp, sp, #0x50
     260: d65f03c0     	ret
