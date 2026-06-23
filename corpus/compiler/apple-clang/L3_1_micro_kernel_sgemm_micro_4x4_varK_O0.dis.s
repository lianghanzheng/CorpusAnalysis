
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_4x4_varK>:
       0: d10243ff     	sub	sp, sp, #0x90
       4: b9008fe0     	str	w0, [sp, #0x8c]
       8: f90043e1     	str	x1, [sp, #0x80]
       c: f9003fe2     	str	x2, [sp, #0x78]
      10: f9003be3     	str	x3, [sp, #0x70]
      14: 2f00e400     	movi	d0, #0000000000000000
      18: bd000be0     	str	s0, [sp, #0x8]
      1c: bd006fe0     	str	s0, [sp, #0x6c]
      20: bd006be0     	str	s0, [sp, #0x68]
      24: bd0067e0     	str	s0, [sp, #0x64]
      28: bd0063e0     	str	s0, [sp, #0x60]
      2c: bd005fe0     	str	s0, [sp, #0x5c]
      30: bd005be0     	str	s0, [sp, #0x58]
      34: bd0057e0     	str	s0, [sp, #0x54]
      38: bd0053e0     	str	s0, [sp, #0x50]
      3c: bd004fe0     	str	s0, [sp, #0x4c]
      40: bd004be0     	str	s0, [sp, #0x48]
      44: bd0047e0     	str	s0, [sp, #0x44]
      48: bd0043e0     	str	s0, [sp, #0x40]
      4c: bd003fe0     	str	s0, [sp, #0x3c]
      50: bd003be0     	str	s0, [sp, #0x38]
      54: bd0037e0     	str	s0, [sp, #0x34]
      58: bd0033e0     	str	s0, [sp, #0x30]
      5c: b9002fff     	str	wzr, [sp, #0x2c]
      60: 14000001     	b	0x64 <sgemm_micro_4x4_varK+0x64>
      64: b9402fe8     	ldr	w8, [sp, #0x2c]
      68: b9408fe9     	ldr	w9, [sp, #0x8c]
      6c: 6b090108     	subs	w8, w8, w9
      70: 540010ea     	b.ge	0x28c <sgemm_micro_4x4_varK+0x28c>
      74: 14000001     	b	0x78 <sgemm_micro_4x4_varK+0x78>
      78: f94043e8     	ldr	x8, [sp, #0x80]
      7c: b9402fe9     	ldr	w9, [sp, #0x2c]
      80: 531e7529     	lsl	w9, w9, #2
      84: 11000129     	add	w9, w9, #0x0
      88: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      8c: bd002be0     	str	s0, [sp, #0x28]
      90: f94043e8     	ldr	x8, [sp, #0x80]
      94: b9402fe9     	ldr	w9, [sp, #0x2c]
      98: 531e7529     	lsl	w9, w9, #2
      9c: 11000529     	add	w9, w9, #0x1
      a0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      a4: bd0027e0     	str	s0, [sp, #0x24]
      a8: f94043e8     	ldr	x8, [sp, #0x80]
      ac: b9402fe9     	ldr	w9, [sp, #0x2c]
      b0: 531e7529     	lsl	w9, w9, #2
      b4: 11000929     	add	w9, w9, #0x2
      b8: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      bc: bd0023e0     	str	s0, [sp, #0x20]
      c0: f94043e8     	ldr	x8, [sp, #0x80]
      c4: b9402fe9     	ldr	w9, [sp, #0x2c]
      c8: 531e7529     	lsl	w9, w9, #2
      cc: 11000d29     	add	w9, w9, #0x3
      d0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      d4: bd001fe0     	str	s0, [sp, #0x1c]
      d8: f9403fe8     	ldr	x8, [sp, #0x78]
      dc: b9402fe9     	ldr	w9, [sp, #0x2c]
      e0: 531e7529     	lsl	w9, w9, #2
      e4: 11000129     	add	w9, w9, #0x0
      e8: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      ec: bd001be0     	str	s0, [sp, #0x18]
      f0: f9403fe8     	ldr	x8, [sp, #0x78]
      f4: b9402fe9     	ldr	w9, [sp, #0x2c]
      f8: 531e7529     	lsl	w9, w9, #2
      fc: 11000529     	add	w9, w9, #0x1
     100: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     104: bd0017e0     	str	s0, [sp, #0x14]
     108: f9403fe8     	ldr	x8, [sp, #0x78]
     10c: b9402fe9     	ldr	w9, [sp, #0x2c]
     110: 531e7529     	lsl	w9, w9, #2
     114: 11000929     	add	w9, w9, #0x2
     118: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     11c: bd0013e0     	str	s0, [sp, #0x10]
     120: f9403fe8     	ldr	x8, [sp, #0x78]
     124: b9402fe9     	ldr	w9, [sp, #0x2c]
     128: 531e7529     	lsl	w9, w9, #2
     12c: 11000d29     	add	w9, w9, #0x3
     130: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     134: bd000fe0     	str	s0, [sp, #0xc]
     138: bd402be0     	ldr	s0, [sp, #0x28]
     13c: bd401be1     	ldr	s1, [sp, #0x18]
     140: bd406fe2     	ldr	s2, [sp, #0x6c]
     144: 1f010800     	fmadd	s0, s0, s1, s2
     148: bd006fe0     	str	s0, [sp, #0x6c]
     14c: bd402be0     	ldr	s0, [sp, #0x28]
     150: bd4017e1     	ldr	s1, [sp, #0x14]
     154: bd406be2     	ldr	s2, [sp, #0x68]
     158: 1f010800     	fmadd	s0, s0, s1, s2
     15c: bd006be0     	str	s0, [sp, #0x68]
     160: bd402be0     	ldr	s0, [sp, #0x28]
     164: bd4013e1     	ldr	s1, [sp, #0x10]
     168: bd4067e2     	ldr	s2, [sp, #0x64]
     16c: 1f010800     	fmadd	s0, s0, s1, s2
     170: bd0067e0     	str	s0, [sp, #0x64]
     174: bd402be0     	ldr	s0, [sp, #0x28]
     178: bd400fe1     	ldr	s1, [sp, #0xc]
     17c: bd4063e2     	ldr	s2, [sp, #0x60]
     180: 1f010800     	fmadd	s0, s0, s1, s2
     184: bd0063e0     	str	s0, [sp, #0x60]
     188: bd4027e0     	ldr	s0, [sp, #0x24]
     18c: bd401be1     	ldr	s1, [sp, #0x18]
     190: bd405fe2     	ldr	s2, [sp, #0x5c]
     194: 1f010800     	fmadd	s0, s0, s1, s2
     198: bd005fe0     	str	s0, [sp, #0x5c]
     19c: bd4027e0     	ldr	s0, [sp, #0x24]
     1a0: bd4017e1     	ldr	s1, [sp, #0x14]
     1a4: bd405be2     	ldr	s2, [sp, #0x58]
     1a8: 1f010800     	fmadd	s0, s0, s1, s2
     1ac: bd005be0     	str	s0, [sp, #0x58]
     1b0: bd4027e0     	ldr	s0, [sp, #0x24]
     1b4: bd4013e1     	ldr	s1, [sp, #0x10]
     1b8: bd4057e2     	ldr	s2, [sp, #0x54]
     1bc: 1f010800     	fmadd	s0, s0, s1, s2
     1c0: bd0057e0     	str	s0, [sp, #0x54]
     1c4: bd4027e0     	ldr	s0, [sp, #0x24]
     1c8: bd400fe1     	ldr	s1, [sp, #0xc]
     1cc: bd4053e2     	ldr	s2, [sp, #0x50]
     1d0: 1f010800     	fmadd	s0, s0, s1, s2
     1d4: bd0053e0     	str	s0, [sp, #0x50]
     1d8: bd4023e0     	ldr	s0, [sp, #0x20]
     1dc: bd401be1     	ldr	s1, [sp, #0x18]
     1e0: bd404fe2     	ldr	s2, [sp, #0x4c]
     1e4: 1f010800     	fmadd	s0, s0, s1, s2
     1e8: bd004fe0     	str	s0, [sp, #0x4c]
     1ec: bd4023e0     	ldr	s0, [sp, #0x20]
     1f0: bd4017e1     	ldr	s1, [sp, #0x14]
     1f4: bd404be2     	ldr	s2, [sp, #0x48]
     1f8: 1f010800     	fmadd	s0, s0, s1, s2
     1fc: bd004be0     	str	s0, [sp, #0x48]
     200: bd4023e0     	ldr	s0, [sp, #0x20]
     204: bd4013e1     	ldr	s1, [sp, #0x10]
     208: bd4047e2     	ldr	s2, [sp, #0x44]
     20c: 1f010800     	fmadd	s0, s0, s1, s2
     210: bd0047e0     	str	s0, [sp, #0x44]
     214: bd4023e0     	ldr	s0, [sp, #0x20]
     218: bd400fe1     	ldr	s1, [sp, #0xc]
     21c: bd4043e2     	ldr	s2, [sp, #0x40]
     220: 1f010800     	fmadd	s0, s0, s1, s2
     224: bd0043e0     	str	s0, [sp, #0x40]
     228: bd401fe0     	ldr	s0, [sp, #0x1c]
     22c: bd401be1     	ldr	s1, [sp, #0x18]
     230: bd403fe2     	ldr	s2, [sp, #0x3c]
     234: 1f010800     	fmadd	s0, s0, s1, s2
     238: bd003fe0     	str	s0, [sp, #0x3c]
     23c: bd401fe0     	ldr	s0, [sp, #0x1c]
     240: bd4017e1     	ldr	s1, [sp, #0x14]
     244: bd403be2     	ldr	s2, [sp, #0x38]
     248: 1f010800     	fmadd	s0, s0, s1, s2
     24c: bd003be0     	str	s0, [sp, #0x38]
     250: bd401fe0     	ldr	s0, [sp, #0x1c]
     254: bd4013e1     	ldr	s1, [sp, #0x10]
     258: bd4037e2     	ldr	s2, [sp, #0x34]
     25c: 1f010800     	fmadd	s0, s0, s1, s2
     260: bd0037e0     	str	s0, [sp, #0x34]
     264: bd401fe0     	ldr	s0, [sp, #0x1c]
     268: bd400fe1     	ldr	s1, [sp, #0xc]
     26c: bd4033e2     	ldr	s2, [sp, #0x30]
     270: 1f010800     	fmadd	s0, s0, s1, s2
     274: bd0033e0     	str	s0, [sp, #0x30]
     278: 14000001     	b	0x27c <sgemm_micro_4x4_varK+0x27c>
     27c: b9402fe8     	ldr	w8, [sp, #0x2c]
     280: 11000508     	add	w8, w8, #0x1
     284: b9002fe8     	str	w8, [sp, #0x2c]
     288: 17ffff77     	b	0x64 <sgemm_micro_4x4_varK+0x64>
     28c: bd406fe0     	ldr	s0, [sp, #0x6c]
     290: f9403be8     	ldr	x8, [sp, #0x70]
     294: bd000100     	str	s0, [x8]
     298: bd406be0     	ldr	s0, [sp, #0x68]
     29c: f9403be8     	ldr	x8, [sp, #0x70]
     2a0: bd000500     	str	s0, [x8, #0x4]
     2a4: bd4067e0     	ldr	s0, [sp, #0x64]
     2a8: f9403be8     	ldr	x8, [sp, #0x70]
     2ac: bd000900     	str	s0, [x8, #0x8]
     2b0: bd4063e0     	ldr	s0, [sp, #0x60]
     2b4: f9403be8     	ldr	x8, [sp, #0x70]
     2b8: bd000d00     	str	s0, [x8, #0xc]
     2bc: bd405fe0     	ldr	s0, [sp, #0x5c]
     2c0: f9403be8     	ldr	x8, [sp, #0x70]
     2c4: bd001100     	str	s0, [x8, #0x10]
     2c8: bd405be0     	ldr	s0, [sp, #0x58]
     2cc: f9403be8     	ldr	x8, [sp, #0x70]
     2d0: bd001500     	str	s0, [x8, #0x14]
     2d4: bd4057e0     	ldr	s0, [sp, #0x54]
     2d8: f9403be8     	ldr	x8, [sp, #0x70]
     2dc: bd001900     	str	s0, [x8, #0x18]
     2e0: bd4053e0     	ldr	s0, [sp, #0x50]
     2e4: f9403be8     	ldr	x8, [sp, #0x70]
     2e8: bd001d00     	str	s0, [x8, #0x1c]
     2ec: bd404fe0     	ldr	s0, [sp, #0x4c]
     2f0: f9403be8     	ldr	x8, [sp, #0x70]
     2f4: bd002100     	str	s0, [x8, #0x20]
     2f8: bd404be0     	ldr	s0, [sp, #0x48]
     2fc: f9403be8     	ldr	x8, [sp, #0x70]
     300: bd002500     	str	s0, [x8, #0x24]
     304: bd4047e0     	ldr	s0, [sp, #0x44]
     308: f9403be8     	ldr	x8, [sp, #0x70]
     30c: bd002900     	str	s0, [x8, #0x28]
     310: bd4043e0     	ldr	s0, [sp, #0x40]
     314: f9403be8     	ldr	x8, [sp, #0x70]
     318: bd002d00     	str	s0, [x8, #0x2c]
     31c: bd403fe0     	ldr	s0, [sp, #0x3c]
     320: f9403be8     	ldr	x8, [sp, #0x70]
     324: bd003100     	str	s0, [x8, #0x30]
     328: bd403be0     	ldr	s0, [sp, #0x38]
     32c: f9403be8     	ldr	x8, [sp, #0x70]
     330: bd003500     	str	s0, [x8, #0x34]
     334: bd4037e0     	ldr	s0, [sp, #0x34]
     338: f9403be8     	ldr	x8, [sp, #0x70]
     33c: bd003900     	str	s0, [x8, #0x38]
     340: bd4033e0     	ldr	s0, [sp, #0x30]
     344: f9403be8     	ldr	x8, [sp, #0x70]
     348: bd003d00     	str	s0, [x8, #0x3c]
     34c: 910243ff     	add	sp, sp, #0x90
     350: d65f03c0     	ret
