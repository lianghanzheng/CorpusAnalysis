
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_4x4_constK8>:
       0: d10203ff     	sub	sp, sp, #0x80
       4: f9003fe0     	str	x0, [sp, #0x78]
       8: f9003be1     	str	x1, [sp, #0x70]
       c: f90037e2     	str	x2, [sp, #0x68]
      10: 2f00e400     	movi	d0, #0000000000000000
      14: bd0003e0     	str	s0, [sp]
      18: bd0067e0     	str	s0, [sp, #0x64]
      1c: bd0063e0     	str	s0, [sp, #0x60]
      20: bd005fe0     	str	s0, [sp, #0x5c]
      24: bd005be0     	str	s0, [sp, #0x58]
      28: bd0057e0     	str	s0, [sp, #0x54]
      2c: bd0053e0     	str	s0, [sp, #0x50]
      30: bd004fe0     	str	s0, [sp, #0x4c]
      34: bd004be0     	str	s0, [sp, #0x48]
      38: bd0047e0     	str	s0, [sp, #0x44]
      3c: bd0043e0     	str	s0, [sp, #0x40]
      40: bd003fe0     	str	s0, [sp, #0x3c]
      44: bd003be0     	str	s0, [sp, #0x38]
      48: bd0037e0     	str	s0, [sp, #0x34]
      4c: bd0033e0     	str	s0, [sp, #0x30]
      50: bd002fe0     	str	s0, [sp, #0x2c]
      54: bd002be0     	str	s0, [sp, #0x28]
      58: b90027ff     	str	wzr, [sp, #0x24]
      5c: 14000001     	b	0x60 <sgemm_micro_4x4_constK8+0x60>
      60: b94027e8     	ldr	w8, [sp, #0x24]
      64: 71002108     	subs	w8, w8, #0x8
      68: 540010ea     	b.ge	0x284 <sgemm_micro_4x4_constK8+0x284>
      6c: 14000001     	b	0x70 <sgemm_micro_4x4_constK8+0x70>
      70: f9403fe8     	ldr	x8, [sp, #0x78]
      74: b94027e9     	ldr	w9, [sp, #0x24]
      78: 531e7529     	lsl	w9, w9, #2
      7c: 11000129     	add	w9, w9, #0x0
      80: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      84: bd0023e0     	str	s0, [sp, #0x20]
      88: f9403fe8     	ldr	x8, [sp, #0x78]
      8c: b94027e9     	ldr	w9, [sp, #0x24]
      90: 531e7529     	lsl	w9, w9, #2
      94: 11000529     	add	w9, w9, #0x1
      98: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      9c: bd001fe0     	str	s0, [sp, #0x1c]
      a0: f9403fe8     	ldr	x8, [sp, #0x78]
      a4: b94027e9     	ldr	w9, [sp, #0x24]
      a8: 531e7529     	lsl	w9, w9, #2
      ac: 11000929     	add	w9, w9, #0x2
      b0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      b4: bd001be0     	str	s0, [sp, #0x18]
      b8: f9403fe8     	ldr	x8, [sp, #0x78]
      bc: b94027e9     	ldr	w9, [sp, #0x24]
      c0: 531e7529     	lsl	w9, w9, #2
      c4: 11000d29     	add	w9, w9, #0x3
      c8: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      cc: bd0017e0     	str	s0, [sp, #0x14]
      d0: f9403be8     	ldr	x8, [sp, #0x70]
      d4: b94027e9     	ldr	w9, [sp, #0x24]
      d8: 531e7529     	lsl	w9, w9, #2
      dc: 11000129     	add	w9, w9, #0x0
      e0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      e4: bd0013e0     	str	s0, [sp, #0x10]
      e8: f9403be8     	ldr	x8, [sp, #0x70]
      ec: b94027e9     	ldr	w9, [sp, #0x24]
      f0: 531e7529     	lsl	w9, w9, #2
      f4: 11000529     	add	w9, w9, #0x1
      f8: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      fc: bd000fe0     	str	s0, [sp, #0xc]
     100: f9403be8     	ldr	x8, [sp, #0x70]
     104: b94027e9     	ldr	w9, [sp, #0x24]
     108: 531e7529     	lsl	w9, w9, #2
     10c: 11000929     	add	w9, w9, #0x2
     110: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     114: bd000be0     	str	s0, [sp, #0x8]
     118: f9403be8     	ldr	x8, [sp, #0x70]
     11c: b94027e9     	ldr	w9, [sp, #0x24]
     120: 531e7529     	lsl	w9, w9, #2
     124: 11000d29     	add	w9, w9, #0x3
     128: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     12c: bd0007e0     	str	s0, [sp, #0x4]
     130: bd4023e0     	ldr	s0, [sp, #0x20]
     134: bd4013e1     	ldr	s1, [sp, #0x10]
     138: bd4067e2     	ldr	s2, [sp, #0x64]
     13c: 1f010800     	fmadd	s0, s0, s1, s2
     140: bd0067e0     	str	s0, [sp, #0x64]
     144: bd4023e0     	ldr	s0, [sp, #0x20]
     148: bd400fe1     	ldr	s1, [sp, #0xc]
     14c: bd4063e2     	ldr	s2, [sp, #0x60]
     150: 1f010800     	fmadd	s0, s0, s1, s2
     154: bd0063e0     	str	s0, [sp, #0x60]
     158: bd4023e0     	ldr	s0, [sp, #0x20]
     15c: bd400be1     	ldr	s1, [sp, #0x8]
     160: bd405fe2     	ldr	s2, [sp, #0x5c]
     164: 1f010800     	fmadd	s0, s0, s1, s2
     168: bd005fe0     	str	s0, [sp, #0x5c]
     16c: bd4023e0     	ldr	s0, [sp, #0x20]
     170: bd4007e1     	ldr	s1, [sp, #0x4]
     174: bd405be2     	ldr	s2, [sp, #0x58]
     178: 1f010800     	fmadd	s0, s0, s1, s2
     17c: bd005be0     	str	s0, [sp, #0x58]
     180: bd401fe0     	ldr	s0, [sp, #0x1c]
     184: bd4013e1     	ldr	s1, [sp, #0x10]
     188: bd4057e2     	ldr	s2, [sp, #0x54]
     18c: 1f010800     	fmadd	s0, s0, s1, s2
     190: bd0057e0     	str	s0, [sp, #0x54]
     194: bd401fe0     	ldr	s0, [sp, #0x1c]
     198: bd400fe1     	ldr	s1, [sp, #0xc]
     19c: bd4053e2     	ldr	s2, [sp, #0x50]
     1a0: 1f010800     	fmadd	s0, s0, s1, s2
     1a4: bd0053e0     	str	s0, [sp, #0x50]
     1a8: bd401fe0     	ldr	s0, [sp, #0x1c]
     1ac: bd400be1     	ldr	s1, [sp, #0x8]
     1b0: bd404fe2     	ldr	s2, [sp, #0x4c]
     1b4: 1f010800     	fmadd	s0, s0, s1, s2
     1b8: bd004fe0     	str	s0, [sp, #0x4c]
     1bc: bd401fe0     	ldr	s0, [sp, #0x1c]
     1c0: bd4007e1     	ldr	s1, [sp, #0x4]
     1c4: bd404be2     	ldr	s2, [sp, #0x48]
     1c8: 1f010800     	fmadd	s0, s0, s1, s2
     1cc: bd004be0     	str	s0, [sp, #0x48]
     1d0: bd401be0     	ldr	s0, [sp, #0x18]
     1d4: bd4013e1     	ldr	s1, [sp, #0x10]
     1d8: bd4047e2     	ldr	s2, [sp, #0x44]
     1dc: 1f010800     	fmadd	s0, s0, s1, s2
     1e0: bd0047e0     	str	s0, [sp, #0x44]
     1e4: bd401be0     	ldr	s0, [sp, #0x18]
     1e8: bd400fe1     	ldr	s1, [sp, #0xc]
     1ec: bd4043e2     	ldr	s2, [sp, #0x40]
     1f0: 1f010800     	fmadd	s0, s0, s1, s2
     1f4: bd0043e0     	str	s0, [sp, #0x40]
     1f8: bd401be0     	ldr	s0, [sp, #0x18]
     1fc: bd400be1     	ldr	s1, [sp, #0x8]
     200: bd403fe2     	ldr	s2, [sp, #0x3c]
     204: 1f010800     	fmadd	s0, s0, s1, s2
     208: bd003fe0     	str	s0, [sp, #0x3c]
     20c: bd401be0     	ldr	s0, [sp, #0x18]
     210: bd4007e1     	ldr	s1, [sp, #0x4]
     214: bd403be2     	ldr	s2, [sp, #0x38]
     218: 1f010800     	fmadd	s0, s0, s1, s2
     21c: bd003be0     	str	s0, [sp, #0x38]
     220: bd4017e0     	ldr	s0, [sp, #0x14]
     224: bd4013e1     	ldr	s1, [sp, #0x10]
     228: bd4037e2     	ldr	s2, [sp, #0x34]
     22c: 1f010800     	fmadd	s0, s0, s1, s2
     230: bd0037e0     	str	s0, [sp, #0x34]
     234: bd4017e0     	ldr	s0, [sp, #0x14]
     238: bd400fe1     	ldr	s1, [sp, #0xc]
     23c: bd4033e2     	ldr	s2, [sp, #0x30]
     240: 1f010800     	fmadd	s0, s0, s1, s2
     244: bd0033e0     	str	s0, [sp, #0x30]
     248: bd4017e0     	ldr	s0, [sp, #0x14]
     24c: bd400be1     	ldr	s1, [sp, #0x8]
     250: bd402fe2     	ldr	s2, [sp, #0x2c]
     254: 1f010800     	fmadd	s0, s0, s1, s2
     258: bd002fe0     	str	s0, [sp, #0x2c]
     25c: bd4017e0     	ldr	s0, [sp, #0x14]
     260: bd4007e1     	ldr	s1, [sp, #0x4]
     264: bd402be2     	ldr	s2, [sp, #0x28]
     268: 1f010800     	fmadd	s0, s0, s1, s2
     26c: bd002be0     	str	s0, [sp, #0x28]
     270: 14000001     	b	0x274 <sgemm_micro_4x4_constK8+0x274>
     274: b94027e8     	ldr	w8, [sp, #0x24]
     278: 11000508     	add	w8, w8, #0x1
     27c: b90027e8     	str	w8, [sp, #0x24]
     280: 17ffff78     	b	0x60 <sgemm_micro_4x4_constK8+0x60>
     284: bd4067e0     	ldr	s0, [sp, #0x64]
     288: f94037e8     	ldr	x8, [sp, #0x68]
     28c: bd000100     	str	s0, [x8]
     290: bd4063e0     	ldr	s0, [sp, #0x60]
     294: f94037e8     	ldr	x8, [sp, #0x68]
     298: bd000500     	str	s0, [x8, #0x4]
     29c: bd405fe0     	ldr	s0, [sp, #0x5c]
     2a0: f94037e8     	ldr	x8, [sp, #0x68]
     2a4: bd000900     	str	s0, [x8, #0x8]
     2a8: bd405be0     	ldr	s0, [sp, #0x58]
     2ac: f94037e8     	ldr	x8, [sp, #0x68]
     2b0: bd000d00     	str	s0, [x8, #0xc]
     2b4: bd4057e0     	ldr	s0, [sp, #0x54]
     2b8: f94037e8     	ldr	x8, [sp, #0x68]
     2bc: bd001100     	str	s0, [x8, #0x10]
     2c0: bd4053e0     	ldr	s0, [sp, #0x50]
     2c4: f94037e8     	ldr	x8, [sp, #0x68]
     2c8: bd001500     	str	s0, [x8, #0x14]
     2cc: bd404fe0     	ldr	s0, [sp, #0x4c]
     2d0: f94037e8     	ldr	x8, [sp, #0x68]
     2d4: bd001900     	str	s0, [x8, #0x18]
     2d8: bd404be0     	ldr	s0, [sp, #0x48]
     2dc: f94037e8     	ldr	x8, [sp, #0x68]
     2e0: bd001d00     	str	s0, [x8, #0x1c]
     2e4: bd4047e0     	ldr	s0, [sp, #0x44]
     2e8: f94037e8     	ldr	x8, [sp, #0x68]
     2ec: bd002100     	str	s0, [x8, #0x20]
     2f0: bd4043e0     	ldr	s0, [sp, #0x40]
     2f4: f94037e8     	ldr	x8, [sp, #0x68]
     2f8: bd002500     	str	s0, [x8, #0x24]
     2fc: bd403fe0     	ldr	s0, [sp, #0x3c]
     300: f94037e8     	ldr	x8, [sp, #0x68]
     304: bd002900     	str	s0, [x8, #0x28]
     308: bd403be0     	ldr	s0, [sp, #0x38]
     30c: f94037e8     	ldr	x8, [sp, #0x68]
     310: bd002d00     	str	s0, [x8, #0x2c]
     314: bd4037e0     	ldr	s0, [sp, #0x34]
     318: f94037e8     	ldr	x8, [sp, #0x68]
     31c: bd003100     	str	s0, [x8, #0x30]
     320: bd4033e0     	ldr	s0, [sp, #0x30]
     324: f94037e8     	ldr	x8, [sp, #0x68]
     328: bd003500     	str	s0, [x8, #0x34]
     32c: bd402fe0     	ldr	s0, [sp, #0x2c]
     330: f94037e8     	ldr	x8, [sp, #0x68]
     334: bd003900     	str	s0, [x8, #0x38]
     338: bd402be0     	ldr	s0, [sp, #0x28]
     33c: f94037e8     	ldr	x8, [sp, #0x68]
     340: bd003d00     	str	s0, [x8, #0x3c]
     344: 910203ff     	add	sp, sp, #0x80
     348: d65f03c0     	ret
