
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <conv2d_im2col>:
       0: d10183ff     	sub	sp, sp, #0x60
       4: f94033ea     	ldr	x10, [sp, #0x60]
       8: f94037e9     	ldr	x9, [sp, #0x68]
       c: f9403be8     	ldr	x8, [sp, #0x70]
      10: b9005fe0     	str	w0, [sp, #0x5c]
      14: b9005be1     	str	w1, [sp, #0x58]
      18: b90057e2     	str	w2, [sp, #0x54]
      1c: b90053e3     	str	w3, [sp, #0x50]
      20: b9004fe4     	str	w4, [sp, #0x4c]
      24: b9004be5     	str	w5, [sp, #0x48]
      28: b90047e6     	str	w6, [sp, #0x44]
      2c: b90043e7     	str	w7, [sp, #0x40]
      30: f9001fea     	str	x10, [sp, #0x38]
      34: f9001be9     	str	x9, [sp, #0x30]
      38: f90017e8     	str	x8, [sp, #0x28]
      3c: b9405be8     	ldr	w8, [sp, #0x58]
      40: b9404be9     	ldr	w9, [sp, #0x48]
      44: 6b090108     	subs	w8, w8, w9
      48: b94043e9     	ldr	w9, [sp, #0x40]
      4c: 1ac90d08     	sdiv	w8, w8, w9
      50: 11000508     	add	w8, w8, #0x1
      54: b90027e8     	str	w8, [sp, #0x24]
      58: b94057e8     	ldr	w8, [sp, #0x54]
      5c: b94047e9     	ldr	w9, [sp, #0x44]
      60: 6b090108     	subs	w8, w8, w9
      64: b94043e9     	ldr	w9, [sp, #0x40]
      68: 1ac90d08     	sdiv	w8, w8, w9
      6c: 11000508     	add	w8, w8, #0x1
      70: b90023e8     	str	w8, [sp, #0x20]
      74: b9001fff     	str	wzr, [sp, #0x1c]
      78: 14000001     	b	0x7c <conv2d_im2col+0x7c>
      7c: b9401fe8     	ldr	w8, [sp, #0x1c]
      80: b9405fe9     	ldr	w9, [sp, #0x5c]
      84: 6b090108     	subs	w8, w8, w9
      88: 5400138a     	b.ge	0x2f8 <conv2d_im2col+0x2f8>
      8c: 14000001     	b	0x90 <conv2d_im2col+0x90>
      90: b9001bff     	str	wzr, [sp, #0x18]
      94: 14000001     	b	0x98 <conv2d_im2col+0x98>
      98: b9401be8     	ldr	w8, [sp, #0x18]
      9c: b9404fe9     	ldr	w9, [sp, #0x4c]
      a0: 6b090108     	subs	w8, w8, w9
      a4: 5400120a     	b.ge	0x2e4 <conv2d_im2col+0x2e4>
      a8: 14000001     	b	0xac <conv2d_im2col+0xac>
      ac: b90017ff     	str	wzr, [sp, #0x14]
      b0: 14000001     	b	0xb4 <conv2d_im2col+0xb4>
      b4: b94017e8     	ldr	w8, [sp, #0x14]
      b8: b94027e9     	ldr	w9, [sp, #0x24]
      bc: 6b090108     	subs	w8, w8, w9
      c0: 5400108a     	b.ge	0x2d0 <conv2d_im2col+0x2d0>
      c4: 14000001     	b	0xc8 <conv2d_im2col+0xc8>
      c8: b90013ff     	str	wzr, [sp, #0x10]
      cc: 14000001     	b	0xd0 <conv2d_im2col+0xd0>
      d0: b94013e8     	ldr	w8, [sp, #0x10]
      d4: b94023e9     	ldr	w9, [sp, #0x20]
      d8: 6b090108     	subs	w8, w8, w9
      dc: 54000f0a     	b.ge	0x2bc <conv2d_im2col+0x2bc>
      e0: 14000001     	b	0xe4 <conv2d_im2col+0xe4>
      e4: 2f00e400     	movi	d0, #0000000000000000
      e8: bd000fe0     	str	s0, [sp, #0xc]
      ec: b9000bff     	str	wzr, [sp, #0x8]
      f0: 14000001     	b	0xf4 <conv2d_im2col+0xf4>
      f4: b9400be8     	ldr	w8, [sp, #0x8]
      f8: b94053e9     	ldr	w9, [sp, #0x50]
      fc: 6b090108     	subs	w8, w8, w9
     100: 54000a8a     	b.ge	0x250 <conv2d_im2col+0x250>
     104: 14000001     	b	0x108 <conv2d_im2col+0x108>
     108: b90007ff     	str	wzr, [sp, #0x4]
     10c: 14000001     	b	0x110 <conv2d_im2col+0x110>
     110: b94007e8     	ldr	w8, [sp, #0x4]
     114: b9404be9     	ldr	w9, [sp, #0x48]
     118: 6b090108     	subs	w8, w8, w9
     11c: 5400090a     	b.ge	0x23c <conv2d_im2col+0x23c>
     120: 14000001     	b	0x124 <conv2d_im2col+0x124>
     124: b90003ff     	str	wzr, [sp]
     128: 14000001     	b	0x12c <conv2d_im2col+0x12c>
     12c: b94003e8     	ldr	w8, [sp]
     130: b94047e9     	ldr	w9, [sp, #0x44]
     134: 6b090108     	subs	w8, w8, w9
     138: 5400078a     	b.ge	0x228 <conv2d_im2col+0x228>
     13c: 14000001     	b	0x140 <conv2d_im2col+0x140>
     140: f9401fe8     	ldr	x8, [sp, #0x38]
     144: b9401fe9     	ldr	w9, [sp, #0x1c]
     148: b9405bea     	ldr	w10, [sp, #0x58]
     14c: 1b0a7d29     	mul	w9, w9, w10
     150: b94057ea     	ldr	w10, [sp, #0x54]
     154: 1b0a7d29     	mul	w9, w9, w10
     158: b94053ea     	ldr	w10, [sp, #0x50]
     15c: 1b0a7d29     	mul	w9, w9, w10
     160: b94017ea     	ldr	w10, [sp, #0x14]
     164: b94043eb     	ldr	w11, [sp, #0x40]
     168: 1b0b7d4a     	mul	w10, w10, w11
     16c: b94007eb     	ldr	w11, [sp, #0x4]
     170: 0b0b014a     	add	w10, w10, w11
     174: b94057eb     	ldr	w11, [sp, #0x54]
     178: 1b0b7d4a     	mul	w10, w10, w11
     17c: b94053eb     	ldr	w11, [sp, #0x50]
     180: 1b0b7d4a     	mul	w10, w10, w11
     184: 0b0a0129     	add	w9, w9, w10
     188: b94013ea     	ldr	w10, [sp, #0x10]
     18c: b94043eb     	ldr	w11, [sp, #0x40]
     190: 1b0b7d4a     	mul	w10, w10, w11
     194: b94003eb     	ldr	w11, [sp]
     198: 0b0b014a     	add	w10, w10, w11
     19c: b94053eb     	ldr	w11, [sp, #0x50]
     1a0: 1b0b7d4a     	mul	w10, w10, w11
     1a4: 0b0a0129     	add	w9, w9, w10
     1a8: b9400bea     	ldr	w10, [sp, #0x8]
     1ac: 0b0a0129     	add	w9, w9, w10
     1b0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     1b4: f9401be8     	ldr	x8, [sp, #0x30]
     1b8: b9401be9     	ldr	w9, [sp, #0x18]
     1bc: b9404bea     	ldr	w10, [sp, #0x48]
     1c0: 1b0a7d29     	mul	w9, w9, w10
     1c4: b94047ea     	ldr	w10, [sp, #0x44]
     1c8: 1b0a7d29     	mul	w9, w9, w10
     1cc: b94053ea     	ldr	w10, [sp, #0x50]
     1d0: 1b0a7d29     	mul	w9, w9, w10
     1d4: b94007ea     	ldr	w10, [sp, #0x4]
     1d8: b94047eb     	ldr	w11, [sp, #0x44]
     1dc: 1b0b7d4a     	mul	w10, w10, w11
     1e0: b94053eb     	ldr	w11, [sp, #0x50]
     1e4: 1b0b7d4a     	mul	w10, w10, w11
     1e8: 0b0a0129     	add	w9, w9, w10
     1ec: b94003ea     	ldr	w10, [sp]
     1f0: b94053eb     	ldr	w11, [sp, #0x50]
     1f4: 1b0b7d4a     	mul	w10, w10, w11
     1f8: 0b0a0129     	add	w9, w9, w10
     1fc: b9400bea     	ldr	w10, [sp, #0x8]
     200: 0b0a0129     	add	w9, w9, w10
     204: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
     208: bd400fe2     	ldr	s2, [sp, #0xc]
     20c: 1f010800     	fmadd	s0, s0, s1, s2
     210: bd000fe0     	str	s0, [sp, #0xc]
     214: 14000001     	b	0x218 <conv2d_im2col+0x218>
     218: b94003e8     	ldr	w8, [sp]
     21c: 11000508     	add	w8, w8, #0x1
     220: b90003e8     	str	w8, [sp]
     224: 17ffffc2     	b	0x12c <conv2d_im2col+0x12c>
     228: 14000001     	b	0x22c <conv2d_im2col+0x22c>
     22c: b94007e8     	ldr	w8, [sp, #0x4]
     230: 11000508     	add	w8, w8, #0x1
     234: b90007e8     	str	w8, [sp, #0x4]
     238: 17ffffb6     	b	0x110 <conv2d_im2col+0x110>
     23c: 14000001     	b	0x240 <conv2d_im2col+0x240>
     240: b9400be8     	ldr	w8, [sp, #0x8]
     244: 11000508     	add	w8, w8, #0x1
     248: b9000be8     	str	w8, [sp, #0x8]
     24c: 17ffffaa     	b	0xf4 <conv2d_im2col+0xf4>
     250: bd400fe0     	ldr	s0, [sp, #0xc]
     254: f94017e8     	ldr	x8, [sp, #0x28]
     258: b9401fe9     	ldr	w9, [sp, #0x1c]
     25c: b94027ea     	ldr	w10, [sp, #0x24]
     260: 1b0a7d29     	mul	w9, w9, w10
     264: b94023ea     	ldr	w10, [sp, #0x20]
     268: 1b0a7d29     	mul	w9, w9, w10
     26c: b9404fea     	ldr	w10, [sp, #0x4c]
     270: 1b0a7d29     	mul	w9, w9, w10
     274: b94017ea     	ldr	w10, [sp, #0x14]
     278: b94023eb     	ldr	w11, [sp, #0x20]
     27c: 1b0b7d4a     	mul	w10, w10, w11
     280: b9404feb     	ldr	w11, [sp, #0x4c]
     284: 1b0b7d4a     	mul	w10, w10, w11
     288: 0b0a0129     	add	w9, w9, w10
     28c: b94013ea     	ldr	w10, [sp, #0x10]
     290: b9404feb     	ldr	w11, [sp, #0x4c]
     294: 1b0b7d4a     	mul	w10, w10, w11
     298: 0b0a0129     	add	w9, w9, w10
     29c: b9401bea     	ldr	w10, [sp, #0x18]
     2a0: 0b0a0129     	add	w9, w9, w10
     2a4: bc29d900     	str	s0, [x8, w9, sxtw #2]
     2a8: 14000001     	b	0x2ac <conv2d_im2col+0x2ac>
     2ac: b94013e8     	ldr	w8, [sp, #0x10]
     2b0: 11000508     	add	w8, w8, #0x1
     2b4: b90013e8     	str	w8, [sp, #0x10]
     2b8: 17ffff86     	b	0xd0 <conv2d_im2col+0xd0>
     2bc: 14000001     	b	0x2c0 <conv2d_im2col+0x2c0>
     2c0: b94017e8     	ldr	w8, [sp, #0x14]
     2c4: 11000508     	add	w8, w8, #0x1
     2c8: b90017e8     	str	w8, [sp, #0x14]
     2cc: 17ffff7a     	b	0xb4 <conv2d_im2col+0xb4>
     2d0: 14000001     	b	0x2d4 <conv2d_im2col+0x2d4>
     2d4: b9401be8     	ldr	w8, [sp, #0x18]
     2d8: 11000508     	add	w8, w8, #0x1
     2dc: b9001be8     	str	w8, [sp, #0x18]
     2e0: 17ffff6e     	b	0x98 <conv2d_im2col+0x98>
     2e4: 14000001     	b	0x2e8 <conv2d_im2col+0x2e8>
     2e8: b9401fe8     	ldr	w8, [sp, #0x1c]
     2ec: 11000508     	add	w8, w8, #0x1
     2f0: b9001fe8     	str	w8, [sp, #0x1c]
     2f4: 17ffff62     	b	0x7c <conv2d_im2col+0x7c>
     2f8: 910183ff     	add	sp, sp, #0x60
     2fc: d65f03c0     	ret
