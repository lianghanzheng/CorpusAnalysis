
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_4x4_constK8>:
       0: d10203ff     	sub	sp, sp, #0x80
       4: f9003fe0     	str	x0, [sp, #0x78]
       8: f9003be1     	str	x1, [sp, #0x70]
       c: f90037e2     	str	x2, [sp, #0x68]
      10: b90067ff     	str	wzr, [sp, #0x64]
      14: b90063ff     	str	wzr, [sp, #0x60]
      18: b9005fff     	str	wzr, [sp, #0x5c]
      1c: b9005bff     	str	wzr, [sp, #0x58]
      20: b90057ff     	str	wzr, [sp, #0x54]
      24: b90053ff     	str	wzr, [sp, #0x50]
      28: b9004fff     	str	wzr, [sp, #0x4c]
      2c: b9004bff     	str	wzr, [sp, #0x48]
      30: b90047ff     	str	wzr, [sp, #0x44]
      34: b90043ff     	str	wzr, [sp, #0x40]
      38: b9003fff     	str	wzr, [sp, #0x3c]
      3c: b9003bff     	str	wzr, [sp, #0x38]
      40: b90037ff     	str	wzr, [sp, #0x34]
      44: b90033ff     	str	wzr, [sp, #0x30]
      48: b9002fff     	str	wzr, [sp, #0x2c]
      4c: b9002bff     	str	wzr, [sp, #0x28]
      50: b90027ff     	str	wzr, [sp, #0x24]
      54: 14000001     	b	0x58 <sgemm_micro_4x4_constK8+0x58>
      58: b94027e8     	ldr	w8, [sp, #0x24]
      5c: 71002108     	subs	w8, w8, #0x8
      60: 540010ea     	b.ge	0x27c <sgemm_micro_4x4_constK8+0x27c>
      64: 14000001     	b	0x68 <sgemm_micro_4x4_constK8+0x68>
      68: f9403fe8     	ldr	x8, [sp, #0x78]
      6c: b94027e9     	ldr	w9, [sp, #0x24]
      70: 531e7529     	lsl	w9, w9, #2
      74: 11000129     	add	w9, w9, #0x0
      78: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      7c: bd0023e0     	str	s0, [sp, #0x20]
      80: f9403fe8     	ldr	x8, [sp, #0x78]
      84: b94027e9     	ldr	w9, [sp, #0x24]
      88: 531e7529     	lsl	w9, w9, #2
      8c: 11000529     	add	w9, w9, #0x1
      90: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      94: bd001fe0     	str	s0, [sp, #0x1c]
      98: f9403fe8     	ldr	x8, [sp, #0x78]
      9c: b94027e9     	ldr	w9, [sp, #0x24]
      a0: 531e7529     	lsl	w9, w9, #2
      a4: 11000929     	add	w9, w9, #0x2
      a8: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      ac: bd001be0     	str	s0, [sp, #0x18]
      b0: f9403fe8     	ldr	x8, [sp, #0x78]
      b4: b94027e9     	ldr	w9, [sp, #0x24]
      b8: 531e7529     	lsl	w9, w9, #2
      bc: 11000d29     	add	w9, w9, #0x3
      c0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      c4: bd0017e0     	str	s0, [sp, #0x14]
      c8: f9403be8     	ldr	x8, [sp, #0x70]
      cc: b94027e9     	ldr	w9, [sp, #0x24]
      d0: 531e7529     	lsl	w9, w9, #2
      d4: 11000129     	add	w9, w9, #0x0
      d8: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      dc: bd0013e0     	str	s0, [sp, #0x10]
      e0: f9403be8     	ldr	x8, [sp, #0x70]
      e4: b94027e9     	ldr	w9, [sp, #0x24]
      e8: 531e7529     	lsl	w9, w9, #2
      ec: 11000529     	add	w9, w9, #0x1
      f0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      f4: bd000fe0     	str	s0, [sp, #0xc]
      f8: f9403be8     	ldr	x8, [sp, #0x70]
      fc: b94027e9     	ldr	w9, [sp, #0x24]
     100: 531e7529     	lsl	w9, w9, #2
     104: 11000929     	add	w9, w9, #0x2
     108: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     10c: bd000be0     	str	s0, [sp, #0x8]
     110: f9403be8     	ldr	x8, [sp, #0x70]
     114: b94027e9     	ldr	w9, [sp, #0x24]
     118: 531e7529     	lsl	w9, w9, #2
     11c: 11000d29     	add	w9, w9, #0x3
     120: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     124: bd0007e0     	str	s0, [sp, #0x4]
     128: bd4023e0     	ldr	s0, [sp, #0x20]
     12c: bd4013e1     	ldr	s1, [sp, #0x10]
     130: bd4067e2     	ldr	s2, [sp, #0x64]
     134: 1f010800     	fmadd	s0, s0, s1, s2
     138: bd0067e0     	str	s0, [sp, #0x64]
     13c: bd4023e0     	ldr	s0, [sp, #0x20]
     140: bd400fe1     	ldr	s1, [sp, #0xc]
     144: bd4063e2     	ldr	s2, [sp, #0x60]
     148: 1f010800     	fmadd	s0, s0, s1, s2
     14c: bd0063e0     	str	s0, [sp, #0x60]
     150: bd4023e0     	ldr	s0, [sp, #0x20]
     154: bd400be1     	ldr	s1, [sp, #0x8]
     158: bd405fe2     	ldr	s2, [sp, #0x5c]
     15c: 1f010800     	fmadd	s0, s0, s1, s2
     160: bd005fe0     	str	s0, [sp, #0x5c]
     164: bd4023e0     	ldr	s0, [sp, #0x20]
     168: bd4007e1     	ldr	s1, [sp, #0x4]
     16c: bd405be2     	ldr	s2, [sp, #0x58]
     170: 1f010800     	fmadd	s0, s0, s1, s2
     174: bd005be0     	str	s0, [sp, #0x58]
     178: bd401fe0     	ldr	s0, [sp, #0x1c]
     17c: bd4013e1     	ldr	s1, [sp, #0x10]
     180: bd4057e2     	ldr	s2, [sp, #0x54]
     184: 1f010800     	fmadd	s0, s0, s1, s2
     188: bd0057e0     	str	s0, [sp, #0x54]
     18c: bd401fe0     	ldr	s0, [sp, #0x1c]
     190: bd400fe1     	ldr	s1, [sp, #0xc]
     194: bd4053e2     	ldr	s2, [sp, #0x50]
     198: 1f010800     	fmadd	s0, s0, s1, s2
     19c: bd0053e0     	str	s0, [sp, #0x50]
     1a0: bd401fe0     	ldr	s0, [sp, #0x1c]
     1a4: bd400be1     	ldr	s1, [sp, #0x8]
     1a8: bd404fe2     	ldr	s2, [sp, #0x4c]
     1ac: 1f010800     	fmadd	s0, s0, s1, s2
     1b0: bd004fe0     	str	s0, [sp, #0x4c]
     1b4: bd401fe0     	ldr	s0, [sp, #0x1c]
     1b8: bd4007e1     	ldr	s1, [sp, #0x4]
     1bc: bd404be2     	ldr	s2, [sp, #0x48]
     1c0: 1f010800     	fmadd	s0, s0, s1, s2
     1c4: bd004be0     	str	s0, [sp, #0x48]
     1c8: bd401be0     	ldr	s0, [sp, #0x18]
     1cc: bd4013e1     	ldr	s1, [sp, #0x10]
     1d0: bd4047e2     	ldr	s2, [sp, #0x44]
     1d4: 1f010800     	fmadd	s0, s0, s1, s2
     1d8: bd0047e0     	str	s0, [sp, #0x44]
     1dc: bd401be0     	ldr	s0, [sp, #0x18]
     1e0: bd400fe1     	ldr	s1, [sp, #0xc]
     1e4: bd4043e2     	ldr	s2, [sp, #0x40]
     1e8: 1f010800     	fmadd	s0, s0, s1, s2
     1ec: bd0043e0     	str	s0, [sp, #0x40]
     1f0: bd401be0     	ldr	s0, [sp, #0x18]
     1f4: bd400be1     	ldr	s1, [sp, #0x8]
     1f8: bd403fe2     	ldr	s2, [sp, #0x3c]
     1fc: 1f010800     	fmadd	s0, s0, s1, s2
     200: bd003fe0     	str	s0, [sp, #0x3c]
     204: bd401be0     	ldr	s0, [sp, #0x18]
     208: bd4007e1     	ldr	s1, [sp, #0x4]
     20c: bd403be2     	ldr	s2, [sp, #0x38]
     210: 1f010800     	fmadd	s0, s0, s1, s2
     214: bd003be0     	str	s0, [sp, #0x38]
     218: bd4017e0     	ldr	s0, [sp, #0x14]
     21c: bd4013e1     	ldr	s1, [sp, #0x10]
     220: bd4037e2     	ldr	s2, [sp, #0x34]
     224: 1f010800     	fmadd	s0, s0, s1, s2
     228: bd0037e0     	str	s0, [sp, #0x34]
     22c: bd4017e0     	ldr	s0, [sp, #0x14]
     230: bd400fe1     	ldr	s1, [sp, #0xc]
     234: bd4033e2     	ldr	s2, [sp, #0x30]
     238: 1f010800     	fmadd	s0, s0, s1, s2
     23c: bd0033e0     	str	s0, [sp, #0x30]
     240: bd4017e0     	ldr	s0, [sp, #0x14]
     244: bd400be1     	ldr	s1, [sp, #0x8]
     248: bd402fe2     	ldr	s2, [sp, #0x2c]
     24c: 1f010800     	fmadd	s0, s0, s1, s2
     250: bd002fe0     	str	s0, [sp, #0x2c]
     254: bd4017e0     	ldr	s0, [sp, #0x14]
     258: bd4007e1     	ldr	s1, [sp, #0x4]
     25c: bd402be2     	ldr	s2, [sp, #0x28]
     260: 1f010800     	fmadd	s0, s0, s1, s2
     264: bd002be0     	str	s0, [sp, #0x28]
     268: 14000001     	b	0x26c <sgemm_micro_4x4_constK8+0x26c>
     26c: b94027e8     	ldr	w8, [sp, #0x24]
     270: 11000508     	add	w8, w8, #0x1
     274: b90027e8     	str	w8, [sp, #0x24]
     278: 17ffff78     	b	0x58 <sgemm_micro_4x4_constK8+0x58>
     27c: bd4067e0     	ldr	s0, [sp, #0x64]
     280: f94037e8     	ldr	x8, [sp, #0x68]
     284: bd000100     	str	s0, [x8]
     288: bd4063e0     	ldr	s0, [sp, #0x60]
     28c: f94037e8     	ldr	x8, [sp, #0x68]
     290: bd000500     	str	s0, [x8, #0x4]
     294: bd405fe0     	ldr	s0, [sp, #0x5c]
     298: f94037e8     	ldr	x8, [sp, #0x68]
     29c: bd000900     	str	s0, [x8, #0x8]
     2a0: bd405be0     	ldr	s0, [sp, #0x58]
     2a4: f94037e8     	ldr	x8, [sp, #0x68]
     2a8: bd000d00     	str	s0, [x8, #0xc]
     2ac: bd4057e0     	ldr	s0, [sp, #0x54]
     2b0: f94037e8     	ldr	x8, [sp, #0x68]
     2b4: bd001100     	str	s0, [x8, #0x10]
     2b8: bd4053e0     	ldr	s0, [sp, #0x50]
     2bc: f94037e8     	ldr	x8, [sp, #0x68]
     2c0: bd001500     	str	s0, [x8, #0x14]
     2c4: bd404fe0     	ldr	s0, [sp, #0x4c]
     2c8: f94037e8     	ldr	x8, [sp, #0x68]
     2cc: bd001900     	str	s0, [x8, #0x18]
     2d0: bd404be0     	ldr	s0, [sp, #0x48]
     2d4: f94037e8     	ldr	x8, [sp, #0x68]
     2d8: bd001d00     	str	s0, [x8, #0x1c]
     2dc: bd4047e0     	ldr	s0, [sp, #0x44]
     2e0: f94037e8     	ldr	x8, [sp, #0x68]
     2e4: bd002100     	str	s0, [x8, #0x20]
     2e8: bd4043e0     	ldr	s0, [sp, #0x40]
     2ec: f94037e8     	ldr	x8, [sp, #0x68]
     2f0: bd002500     	str	s0, [x8, #0x24]
     2f4: bd403fe0     	ldr	s0, [sp, #0x3c]
     2f8: f94037e8     	ldr	x8, [sp, #0x68]
     2fc: bd002900     	str	s0, [x8, #0x28]
     300: bd403be0     	ldr	s0, [sp, #0x38]
     304: f94037e8     	ldr	x8, [sp, #0x68]
     308: bd002d00     	str	s0, [x8, #0x2c]
     30c: bd4037e0     	ldr	s0, [sp, #0x34]
     310: f94037e8     	ldr	x8, [sp, #0x68]
     314: bd003100     	str	s0, [x8, #0x30]
     318: bd4033e0     	ldr	s0, [sp, #0x30]
     31c: f94037e8     	ldr	x8, [sp, #0x68]
     320: bd003500     	str	s0, [x8, #0x34]
     324: bd402fe0     	ldr	s0, [sp, #0x2c]
     328: f94037e8     	ldr	x8, [sp, #0x68]
     32c: bd003900     	str	s0, [x8, #0x38]
     330: bd402be0     	ldr	s0, [sp, #0x28]
     334: f94037e8     	ldr	x8, [sp, #0x68]
     338: bd003d00     	str	s0, [x8, #0x3c]
     33c: 910203ff     	add	sp, sp, #0x80
     340: d65f03c0     	ret
