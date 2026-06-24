
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_4x4_varK>:
       0: d10243ff     	sub	sp, sp, #0x90
       4: b9008fe0     	str	w0, [sp, #0x8c]
       8: f90043e1     	str	x1, [sp, #0x80]
       c: f9003fe2     	str	x2, [sp, #0x78]
      10: f9003be3     	str	x3, [sp, #0x70]
      14: b9006fff     	str	wzr, [sp, #0x6c]
      18: b9006bff     	str	wzr, [sp, #0x68]
      1c: b90067ff     	str	wzr, [sp, #0x64]
      20: b90063ff     	str	wzr, [sp, #0x60]
      24: b9005fff     	str	wzr, [sp, #0x5c]
      28: b9005bff     	str	wzr, [sp, #0x58]
      2c: b90057ff     	str	wzr, [sp, #0x54]
      30: b90053ff     	str	wzr, [sp, #0x50]
      34: b9004fff     	str	wzr, [sp, #0x4c]
      38: b9004bff     	str	wzr, [sp, #0x48]
      3c: b90047ff     	str	wzr, [sp, #0x44]
      40: b90043ff     	str	wzr, [sp, #0x40]
      44: b9003fff     	str	wzr, [sp, #0x3c]
      48: b9003bff     	str	wzr, [sp, #0x38]
      4c: b90037ff     	str	wzr, [sp, #0x34]
      50: b90033ff     	str	wzr, [sp, #0x30]
      54: b9002fff     	str	wzr, [sp, #0x2c]
      58: 14000001     	b	0x5c <sgemm_micro_4x4_varK+0x5c>
      5c: b9402fe8     	ldr	w8, [sp, #0x2c]
      60: b9408fe9     	ldr	w9, [sp, #0x8c]
      64: 6b090108     	subs	w8, w8, w9
      68: 540010ea     	b.ge	0x284 <sgemm_micro_4x4_varK+0x284>
      6c: 14000001     	b	0x70 <sgemm_micro_4x4_varK+0x70>
      70: f94043e8     	ldr	x8, [sp, #0x80]
      74: b9402fe9     	ldr	w9, [sp, #0x2c]
      78: 531e7529     	lsl	w9, w9, #2
      7c: 11000129     	add	w9, w9, #0x0
      80: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      84: bd002be0     	str	s0, [sp, #0x28]
      88: f94043e8     	ldr	x8, [sp, #0x80]
      8c: b9402fe9     	ldr	w9, [sp, #0x2c]
      90: 531e7529     	lsl	w9, w9, #2
      94: 11000529     	add	w9, w9, #0x1
      98: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      9c: bd0027e0     	str	s0, [sp, #0x24]
      a0: f94043e8     	ldr	x8, [sp, #0x80]
      a4: b9402fe9     	ldr	w9, [sp, #0x2c]
      a8: 531e7529     	lsl	w9, w9, #2
      ac: 11000929     	add	w9, w9, #0x2
      b0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      b4: bd0023e0     	str	s0, [sp, #0x20]
      b8: f94043e8     	ldr	x8, [sp, #0x80]
      bc: b9402fe9     	ldr	w9, [sp, #0x2c]
      c0: 531e7529     	lsl	w9, w9, #2
      c4: 11000d29     	add	w9, w9, #0x3
      c8: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      cc: bd001fe0     	str	s0, [sp, #0x1c]
      d0: f9403fe8     	ldr	x8, [sp, #0x78]
      d4: b9402fe9     	ldr	w9, [sp, #0x2c]
      d8: 531e7529     	lsl	w9, w9, #2
      dc: 11000129     	add	w9, w9, #0x0
      e0: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      e4: bd001be0     	str	s0, [sp, #0x18]
      e8: f9403fe8     	ldr	x8, [sp, #0x78]
      ec: b9402fe9     	ldr	w9, [sp, #0x2c]
      f0: 531e7529     	lsl	w9, w9, #2
      f4: 11000529     	add	w9, w9, #0x1
      f8: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      fc: bd0017e0     	str	s0, [sp, #0x14]
     100: f9403fe8     	ldr	x8, [sp, #0x78]
     104: b9402fe9     	ldr	w9, [sp, #0x2c]
     108: 531e7529     	lsl	w9, w9, #2
     10c: 11000929     	add	w9, w9, #0x2
     110: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     114: bd0013e0     	str	s0, [sp, #0x10]
     118: f9403fe8     	ldr	x8, [sp, #0x78]
     11c: b9402fe9     	ldr	w9, [sp, #0x2c]
     120: 531e7529     	lsl	w9, w9, #2
     124: 11000d29     	add	w9, w9, #0x3
     128: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     12c: bd000fe0     	str	s0, [sp, #0xc]
     130: bd402be0     	ldr	s0, [sp, #0x28]
     134: bd401be1     	ldr	s1, [sp, #0x18]
     138: bd406fe2     	ldr	s2, [sp, #0x6c]
     13c: 1f010800     	fmadd	s0, s0, s1, s2
     140: bd006fe0     	str	s0, [sp, #0x6c]
     144: bd402be0     	ldr	s0, [sp, #0x28]
     148: bd4017e1     	ldr	s1, [sp, #0x14]
     14c: bd406be2     	ldr	s2, [sp, #0x68]
     150: 1f010800     	fmadd	s0, s0, s1, s2
     154: bd006be0     	str	s0, [sp, #0x68]
     158: bd402be0     	ldr	s0, [sp, #0x28]
     15c: bd4013e1     	ldr	s1, [sp, #0x10]
     160: bd4067e2     	ldr	s2, [sp, #0x64]
     164: 1f010800     	fmadd	s0, s0, s1, s2
     168: bd0067e0     	str	s0, [sp, #0x64]
     16c: bd402be0     	ldr	s0, [sp, #0x28]
     170: bd400fe1     	ldr	s1, [sp, #0xc]
     174: bd4063e2     	ldr	s2, [sp, #0x60]
     178: 1f010800     	fmadd	s0, s0, s1, s2
     17c: bd0063e0     	str	s0, [sp, #0x60]
     180: bd4027e0     	ldr	s0, [sp, #0x24]
     184: bd401be1     	ldr	s1, [sp, #0x18]
     188: bd405fe2     	ldr	s2, [sp, #0x5c]
     18c: 1f010800     	fmadd	s0, s0, s1, s2
     190: bd005fe0     	str	s0, [sp, #0x5c]
     194: bd4027e0     	ldr	s0, [sp, #0x24]
     198: bd4017e1     	ldr	s1, [sp, #0x14]
     19c: bd405be2     	ldr	s2, [sp, #0x58]
     1a0: 1f010800     	fmadd	s0, s0, s1, s2
     1a4: bd005be0     	str	s0, [sp, #0x58]
     1a8: bd4027e0     	ldr	s0, [sp, #0x24]
     1ac: bd4013e1     	ldr	s1, [sp, #0x10]
     1b0: bd4057e2     	ldr	s2, [sp, #0x54]
     1b4: 1f010800     	fmadd	s0, s0, s1, s2
     1b8: bd0057e0     	str	s0, [sp, #0x54]
     1bc: bd4027e0     	ldr	s0, [sp, #0x24]
     1c0: bd400fe1     	ldr	s1, [sp, #0xc]
     1c4: bd4053e2     	ldr	s2, [sp, #0x50]
     1c8: 1f010800     	fmadd	s0, s0, s1, s2
     1cc: bd0053e0     	str	s0, [sp, #0x50]
     1d0: bd4023e0     	ldr	s0, [sp, #0x20]
     1d4: bd401be1     	ldr	s1, [sp, #0x18]
     1d8: bd404fe2     	ldr	s2, [sp, #0x4c]
     1dc: 1f010800     	fmadd	s0, s0, s1, s2
     1e0: bd004fe0     	str	s0, [sp, #0x4c]
     1e4: bd4023e0     	ldr	s0, [sp, #0x20]
     1e8: bd4017e1     	ldr	s1, [sp, #0x14]
     1ec: bd404be2     	ldr	s2, [sp, #0x48]
     1f0: 1f010800     	fmadd	s0, s0, s1, s2
     1f4: bd004be0     	str	s0, [sp, #0x48]
     1f8: bd4023e0     	ldr	s0, [sp, #0x20]
     1fc: bd4013e1     	ldr	s1, [sp, #0x10]
     200: bd4047e2     	ldr	s2, [sp, #0x44]
     204: 1f010800     	fmadd	s0, s0, s1, s2
     208: bd0047e0     	str	s0, [sp, #0x44]
     20c: bd4023e0     	ldr	s0, [sp, #0x20]
     210: bd400fe1     	ldr	s1, [sp, #0xc]
     214: bd4043e2     	ldr	s2, [sp, #0x40]
     218: 1f010800     	fmadd	s0, s0, s1, s2
     21c: bd0043e0     	str	s0, [sp, #0x40]
     220: bd401fe0     	ldr	s0, [sp, #0x1c]
     224: bd401be1     	ldr	s1, [sp, #0x18]
     228: bd403fe2     	ldr	s2, [sp, #0x3c]
     22c: 1f010800     	fmadd	s0, s0, s1, s2
     230: bd003fe0     	str	s0, [sp, #0x3c]
     234: bd401fe0     	ldr	s0, [sp, #0x1c]
     238: bd4017e1     	ldr	s1, [sp, #0x14]
     23c: bd403be2     	ldr	s2, [sp, #0x38]
     240: 1f010800     	fmadd	s0, s0, s1, s2
     244: bd003be0     	str	s0, [sp, #0x38]
     248: bd401fe0     	ldr	s0, [sp, #0x1c]
     24c: bd4013e1     	ldr	s1, [sp, #0x10]
     250: bd4037e2     	ldr	s2, [sp, #0x34]
     254: 1f010800     	fmadd	s0, s0, s1, s2
     258: bd0037e0     	str	s0, [sp, #0x34]
     25c: bd401fe0     	ldr	s0, [sp, #0x1c]
     260: bd400fe1     	ldr	s1, [sp, #0xc]
     264: bd4033e2     	ldr	s2, [sp, #0x30]
     268: 1f010800     	fmadd	s0, s0, s1, s2
     26c: bd0033e0     	str	s0, [sp, #0x30]
     270: 14000001     	b	0x274 <sgemm_micro_4x4_varK+0x274>
     274: b9402fe8     	ldr	w8, [sp, #0x2c]
     278: 11000508     	add	w8, w8, #0x1
     27c: b9002fe8     	str	w8, [sp, #0x2c]
     280: 17ffff77     	b	0x5c <sgemm_micro_4x4_varK+0x5c>
     284: bd406fe0     	ldr	s0, [sp, #0x6c]
     288: f9403be8     	ldr	x8, [sp, #0x70]
     28c: bd000100     	str	s0, [x8]
     290: bd406be0     	ldr	s0, [sp, #0x68]
     294: f9403be8     	ldr	x8, [sp, #0x70]
     298: bd000500     	str	s0, [x8, #0x4]
     29c: bd4067e0     	ldr	s0, [sp, #0x64]
     2a0: f9403be8     	ldr	x8, [sp, #0x70]
     2a4: bd000900     	str	s0, [x8, #0x8]
     2a8: bd4063e0     	ldr	s0, [sp, #0x60]
     2ac: f9403be8     	ldr	x8, [sp, #0x70]
     2b0: bd000d00     	str	s0, [x8, #0xc]
     2b4: bd405fe0     	ldr	s0, [sp, #0x5c]
     2b8: f9403be8     	ldr	x8, [sp, #0x70]
     2bc: bd001100     	str	s0, [x8, #0x10]
     2c0: bd405be0     	ldr	s0, [sp, #0x58]
     2c4: f9403be8     	ldr	x8, [sp, #0x70]
     2c8: bd001500     	str	s0, [x8, #0x14]
     2cc: bd4057e0     	ldr	s0, [sp, #0x54]
     2d0: f9403be8     	ldr	x8, [sp, #0x70]
     2d4: bd001900     	str	s0, [x8, #0x18]
     2d8: bd4053e0     	ldr	s0, [sp, #0x50]
     2dc: f9403be8     	ldr	x8, [sp, #0x70]
     2e0: bd001d00     	str	s0, [x8, #0x1c]
     2e4: bd404fe0     	ldr	s0, [sp, #0x4c]
     2e8: f9403be8     	ldr	x8, [sp, #0x70]
     2ec: bd002100     	str	s0, [x8, #0x20]
     2f0: bd404be0     	ldr	s0, [sp, #0x48]
     2f4: f9403be8     	ldr	x8, [sp, #0x70]
     2f8: bd002500     	str	s0, [x8, #0x24]
     2fc: bd4047e0     	ldr	s0, [sp, #0x44]
     300: f9403be8     	ldr	x8, [sp, #0x70]
     304: bd002900     	str	s0, [x8, #0x28]
     308: bd4043e0     	ldr	s0, [sp, #0x40]
     30c: f9403be8     	ldr	x8, [sp, #0x70]
     310: bd002d00     	str	s0, [x8, #0x2c]
     314: bd403fe0     	ldr	s0, [sp, #0x3c]
     318: f9403be8     	ldr	x8, [sp, #0x70]
     31c: bd003100     	str	s0, [x8, #0x30]
     320: bd403be0     	ldr	s0, [sp, #0x38]
     324: f9403be8     	ldr	x8, [sp, #0x70]
     328: bd003500     	str	s0, [x8, #0x34]
     32c: bd4037e0     	ldr	s0, [sp, #0x34]
     330: f9403be8     	ldr	x8, [sp, #0x70]
     334: bd003900     	str	s0, [x8, #0x38]
     338: bd4033e0     	ldr	s0, [sp, #0x30]
     33c: f9403be8     	ldr	x8, [sp, #0x70]
     340: bd003d00     	str	s0, [x8, #0x3c]
     344: 910243ff     	add	sp, sp, #0x90
     348: d65f03c0     	ret
