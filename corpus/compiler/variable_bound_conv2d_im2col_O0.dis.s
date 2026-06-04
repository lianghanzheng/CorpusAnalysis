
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
      88: 5400136a     	b.ge	0x2f4 <conv2d_im2col+0x2f4>
      8c: 14000001     	b	0x90 <conv2d_im2col+0x90>
      90: b9001bff     	str	wzr, [sp, #0x18]
      94: 14000001     	b	0x98 <conv2d_im2col+0x98>
      98: b9401be8     	ldr	w8, [sp, #0x18]
      9c: b9404fe9     	ldr	w9, [sp, #0x4c]
      a0: 6b090108     	subs	w8, w8, w9
      a4: 540011ea     	b.ge	0x2e0 <conv2d_im2col+0x2e0>
      a8: 14000001     	b	0xac <conv2d_im2col+0xac>
      ac: b90017ff     	str	wzr, [sp, #0x14]
      b0: 14000001     	b	0xb4 <conv2d_im2col+0xb4>
      b4: b94017e8     	ldr	w8, [sp, #0x14]
      b8: b94027e9     	ldr	w9, [sp, #0x24]
      bc: 6b090108     	subs	w8, w8, w9
      c0: 5400106a     	b.ge	0x2cc <conv2d_im2col+0x2cc>
      c4: 14000001     	b	0xc8 <conv2d_im2col+0xc8>
      c8: b90013ff     	str	wzr, [sp, #0x10]
      cc: 14000001     	b	0xd0 <conv2d_im2col+0xd0>
      d0: b94013e8     	ldr	w8, [sp, #0x10]
      d4: b94023e9     	ldr	w9, [sp, #0x20]
      d8: 6b090108     	subs	w8, w8, w9
      dc: 54000eea     	b.ge	0x2b8 <conv2d_im2col+0x2b8>
      e0: 14000001     	b	0xe4 <conv2d_im2col+0xe4>
      e4: b9000fff     	str	wzr, [sp, #0xc]
      e8: b9000bff     	str	wzr, [sp, #0x8]
      ec: 14000001     	b	0xf0 <conv2d_im2col+0xf0>
      f0: b9400be8     	ldr	w8, [sp, #0x8]
      f4: b94053e9     	ldr	w9, [sp, #0x50]
      f8: 6b090108     	subs	w8, w8, w9
      fc: 54000a8a     	b.ge	0x24c <conv2d_im2col+0x24c>
     100: 14000001     	b	0x104 <conv2d_im2col+0x104>
     104: b90007ff     	str	wzr, [sp, #0x4]
     108: 14000001     	b	0x10c <conv2d_im2col+0x10c>
     10c: b94007e8     	ldr	w8, [sp, #0x4]
     110: b9404be9     	ldr	w9, [sp, #0x48]
     114: 6b090108     	subs	w8, w8, w9
     118: 5400090a     	b.ge	0x238 <conv2d_im2col+0x238>
     11c: 14000001     	b	0x120 <conv2d_im2col+0x120>
     120: b90003ff     	str	wzr, [sp]
     124: 14000001     	b	0x128 <conv2d_im2col+0x128>
     128: b94003e8     	ldr	w8, [sp]
     12c: b94047e9     	ldr	w9, [sp, #0x44]
     130: 6b090108     	subs	w8, w8, w9
     134: 5400078a     	b.ge	0x224 <conv2d_im2col+0x224>
     138: 14000001     	b	0x13c <conv2d_im2col+0x13c>
     13c: f9401fe8     	ldr	x8, [sp, #0x38]
     140: b9401fe9     	ldr	w9, [sp, #0x1c]
     144: b9405bea     	ldr	w10, [sp, #0x58]
     148: 1b0a7d29     	mul	w9, w9, w10
     14c: b94057ea     	ldr	w10, [sp, #0x54]
     150: 1b0a7d29     	mul	w9, w9, w10
     154: b94053ea     	ldr	w10, [sp, #0x50]
     158: 1b0a7d29     	mul	w9, w9, w10
     15c: b94017ea     	ldr	w10, [sp, #0x14]
     160: b94043eb     	ldr	w11, [sp, #0x40]
     164: 1b0b7d4a     	mul	w10, w10, w11
     168: b94007eb     	ldr	w11, [sp, #0x4]
     16c: 0b0b014a     	add	w10, w10, w11
     170: b94057eb     	ldr	w11, [sp, #0x54]
     174: 1b0b7d4a     	mul	w10, w10, w11
     178: b94053eb     	ldr	w11, [sp, #0x50]
     17c: 1b0b7d4a     	mul	w10, w10, w11
     180: 0b0a0129     	add	w9, w9, w10
     184: b94013ea     	ldr	w10, [sp, #0x10]
     188: b94043eb     	ldr	w11, [sp, #0x40]
     18c: 1b0b7d4a     	mul	w10, w10, w11
     190: b94003eb     	ldr	w11, [sp]
     194: 0b0b014a     	add	w10, w10, w11
     198: b94053eb     	ldr	w11, [sp, #0x50]
     19c: 1b0b7d4a     	mul	w10, w10, w11
     1a0: 0b0a0129     	add	w9, w9, w10
     1a4: b9400bea     	ldr	w10, [sp, #0x8]
     1a8: 0b0a0129     	add	w9, w9, w10
     1ac: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     1b0: f9401be8     	ldr	x8, [sp, #0x30]
     1b4: b9401be9     	ldr	w9, [sp, #0x18]
     1b8: b9404bea     	ldr	w10, [sp, #0x48]
     1bc: 1b0a7d29     	mul	w9, w9, w10
     1c0: b94047ea     	ldr	w10, [sp, #0x44]
     1c4: 1b0a7d29     	mul	w9, w9, w10
     1c8: b94053ea     	ldr	w10, [sp, #0x50]
     1cc: 1b0a7d29     	mul	w9, w9, w10
     1d0: b94007ea     	ldr	w10, [sp, #0x4]
     1d4: b94047eb     	ldr	w11, [sp, #0x44]
     1d8: 1b0b7d4a     	mul	w10, w10, w11
     1dc: b94053eb     	ldr	w11, [sp, #0x50]
     1e0: 1b0b7d4a     	mul	w10, w10, w11
     1e4: 0b0a0129     	add	w9, w9, w10
     1e8: b94003ea     	ldr	w10, [sp]
     1ec: b94053eb     	ldr	w11, [sp, #0x50]
     1f0: 1b0b7d4a     	mul	w10, w10, w11
     1f4: 0b0a0129     	add	w9, w9, w10
     1f8: b9400bea     	ldr	w10, [sp, #0x8]
     1fc: 0b0a0129     	add	w9, w9, w10
     200: bc69d901     	ldr	s1, [x8, w9, sxtw #2]
     204: bd400fe2     	ldr	s2, [sp, #0xc]
     208: 1f010800     	fmadd	s0, s0, s1, s2
     20c: bd000fe0     	str	s0, [sp, #0xc]
     210: 14000001     	b	0x214 <conv2d_im2col+0x214>
     214: b94003e8     	ldr	w8, [sp]
     218: 11000508     	add	w8, w8, #0x1
     21c: b90003e8     	str	w8, [sp]
     220: 17ffffc2     	b	0x128 <conv2d_im2col+0x128>
     224: 14000001     	b	0x228 <conv2d_im2col+0x228>
     228: b94007e8     	ldr	w8, [sp, #0x4]
     22c: 11000508     	add	w8, w8, #0x1
     230: b90007e8     	str	w8, [sp, #0x4]
     234: 17ffffb6     	b	0x10c <conv2d_im2col+0x10c>
     238: 14000001     	b	0x23c <conv2d_im2col+0x23c>
     23c: b9400be8     	ldr	w8, [sp, #0x8]
     240: 11000508     	add	w8, w8, #0x1
     244: b9000be8     	str	w8, [sp, #0x8]
     248: 17ffffaa     	b	0xf0 <conv2d_im2col+0xf0>
     24c: bd400fe0     	ldr	s0, [sp, #0xc]
     250: f94017e8     	ldr	x8, [sp, #0x28]
     254: b9401fe9     	ldr	w9, [sp, #0x1c]
     258: b94027ea     	ldr	w10, [sp, #0x24]
     25c: 1b0a7d29     	mul	w9, w9, w10
     260: b94023ea     	ldr	w10, [sp, #0x20]
     264: 1b0a7d29     	mul	w9, w9, w10
     268: b9404fea     	ldr	w10, [sp, #0x4c]
     26c: 1b0a7d29     	mul	w9, w9, w10
     270: b94017ea     	ldr	w10, [sp, #0x14]
     274: b94023eb     	ldr	w11, [sp, #0x20]
     278: 1b0b7d4a     	mul	w10, w10, w11
     27c: b9404feb     	ldr	w11, [sp, #0x4c]
     280: 1b0b7d4a     	mul	w10, w10, w11
     284: 0b0a0129     	add	w9, w9, w10
     288: b94013ea     	ldr	w10, [sp, #0x10]
     28c: b9404feb     	ldr	w11, [sp, #0x4c]
     290: 1b0b7d4a     	mul	w10, w10, w11
     294: 0b0a0129     	add	w9, w9, w10
     298: b9401bea     	ldr	w10, [sp, #0x18]
     29c: 0b0a0129     	add	w9, w9, w10
     2a0: bc29d900     	str	s0, [x8, w9, sxtw #2]
     2a4: 14000001     	b	0x2a8 <conv2d_im2col+0x2a8>
     2a8: b94013e8     	ldr	w8, [sp, #0x10]
     2ac: 11000508     	add	w8, w8, #0x1
     2b0: b90013e8     	str	w8, [sp, #0x10]
     2b4: 17ffff87     	b	0xd0 <conv2d_im2col+0xd0>
     2b8: 14000001     	b	0x2bc <conv2d_im2col+0x2bc>
     2bc: b94017e8     	ldr	w8, [sp, #0x14]
     2c0: 11000508     	add	w8, w8, #0x1
     2c4: b90017e8     	str	w8, [sp, #0x14]
     2c8: 17ffff7b     	b	0xb4 <conv2d_im2col+0xb4>
     2cc: 14000001     	b	0x2d0 <conv2d_im2col+0x2d0>
     2d0: b9401be8     	ldr	w8, [sp, #0x18]
     2d4: 11000508     	add	w8, w8, #0x1
     2d8: b9001be8     	str	w8, [sp, #0x18]
     2dc: 17ffff6f     	b	0x98 <conv2d_im2col+0x98>
     2e0: 14000001     	b	0x2e4 <conv2d_im2col+0x2e4>
     2e4: b9401fe8     	ldr	w8, [sp, #0x1c]
     2e8: 11000508     	add	w8, w8, #0x1
     2ec: b9001fe8     	str	w8, [sp, #0x1c]
     2f0: 17ffff63     	b	0x7c <conv2d_im2col+0x7c>
     2f4: 910183ff     	add	sp, sp, #0x60
     2f8: d65f03c0     	ret
