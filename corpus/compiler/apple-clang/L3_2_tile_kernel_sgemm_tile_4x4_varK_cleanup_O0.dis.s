
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_4x4_varK_cleanup>:
       0: d102c3ff     	sub	sp, sp, #0xb0
       4: b900afe0     	str	w0, [sp, #0xac]
       8: f90053e1     	str	x1, [sp, #0xa0]
       c: f9004fe2     	str	x2, [sp, #0x98]
      10: f9004be3     	str	x3, [sp, #0x90]
      14: 2f00e400     	movi	d0, #0000000000000000
      18: bd0007e0     	str	s0, [sp, #0x4]
      1c: bd008fe0     	str	s0, [sp, #0x8c]
      20: bd008be0     	str	s0, [sp, #0x88]
      24: bd0087e0     	str	s0, [sp, #0x84]
      28: bd0083e0     	str	s0, [sp, #0x80]
      2c: bd007fe0     	str	s0, [sp, #0x7c]
      30: bd007be0     	str	s0, [sp, #0x78]
      34: bd0077e0     	str	s0, [sp, #0x74]
      38: bd0073e0     	str	s0, [sp, #0x70]
      3c: bd006fe0     	str	s0, [sp, #0x6c]
      40: bd006be0     	str	s0, [sp, #0x68]
      44: bd0067e0     	str	s0, [sp, #0x64]
      48: bd0063e0     	str	s0, [sp, #0x60]
      4c: bd005fe0     	str	s0, [sp, #0x5c]
      50: bd005be0     	str	s0, [sp, #0x58]
      54: bd0057e0     	str	s0, [sp, #0x54]
      58: bd0053e0     	str	s0, [sp, #0x50]
      5c: b9004fff     	str	wzr, [sp, #0x4c]
      60: 14000001     	b	0x64 <sgemm_tile_4x4_varK_cleanup+0x64>
      64: b9404fe8     	ldr	w8, [sp, #0x4c]
      68: 11000d08     	add	w8, w8, #0x3
      6c: b940afe9     	ldr	w9, [sp, #0xac]
      70: 6b090108     	subs	w8, w8, w9
      74: 5400144a     	b.ge	0x2fc <sgemm_tile_4x4_varK_cleanup+0x2fc>
      78: 14000001     	b	0x7c <sgemm_tile_4x4_varK_cleanup+0x7c>
      7c: b9004bff     	str	wzr, [sp, #0x48]
      80: 14000001     	b	0x84 <sgemm_tile_4x4_varK_cleanup+0x84>
      84: b9404be8     	ldr	w8, [sp, #0x48]
      88: 71001108     	subs	w8, w8, #0x4
      8c: 540012ea     	b.ge	0x2e8 <sgemm_tile_4x4_varK_cleanup+0x2e8>
      90: 14000001     	b	0x94 <sgemm_tile_4x4_varK_cleanup+0x94>
      94: f94053e8     	ldr	x8, [sp, #0xa0]
      98: b9404fe9     	ldr	w9, [sp, #0x4c]
      9c: b9404bea     	ldr	w10, [sp, #0x48]
      a0: 0b0a0129     	add	w9, w9, w10
      a4: 531e7529     	lsl	w9, w9, #2
      a8: 11000129     	add	w9, w9, #0x0
      ac: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      b0: bd0047e0     	str	s0, [sp, #0x44]
      b4: f94053e8     	ldr	x8, [sp, #0xa0]
      b8: b9404fe9     	ldr	w9, [sp, #0x4c]
      bc: b9404bea     	ldr	w10, [sp, #0x48]
      c0: 0b0a0129     	add	w9, w9, w10
      c4: 531e7529     	lsl	w9, w9, #2
      c8: 11000529     	add	w9, w9, #0x1
      cc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      d0: bd0043e0     	str	s0, [sp, #0x40]
      d4: f94053e8     	ldr	x8, [sp, #0xa0]
      d8: b9404fe9     	ldr	w9, [sp, #0x4c]
      dc: b9404bea     	ldr	w10, [sp, #0x48]
      e0: 0b0a0129     	add	w9, w9, w10
      e4: 531e7529     	lsl	w9, w9, #2
      e8: 11000929     	add	w9, w9, #0x2
      ec: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      f0: bd003fe0     	str	s0, [sp, #0x3c]
      f4: f94053e8     	ldr	x8, [sp, #0xa0]
      f8: b9404fe9     	ldr	w9, [sp, #0x4c]
      fc: b9404bea     	ldr	w10, [sp, #0x48]
     100: 0b0a0129     	add	w9, w9, w10
     104: 531e7529     	lsl	w9, w9, #2
     108: 11000d29     	add	w9, w9, #0x3
     10c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     110: bd003be0     	str	s0, [sp, #0x38]
     114: f9404fe8     	ldr	x8, [sp, #0x98]
     118: b9404fe9     	ldr	w9, [sp, #0x4c]
     11c: b9404bea     	ldr	w10, [sp, #0x48]
     120: 0b0a0129     	add	w9, w9, w10
     124: 531e7529     	lsl	w9, w9, #2
     128: 11000129     	add	w9, w9, #0x0
     12c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     130: bd0037e0     	str	s0, [sp, #0x34]
     134: f9404fe8     	ldr	x8, [sp, #0x98]
     138: b9404fe9     	ldr	w9, [sp, #0x4c]
     13c: b9404bea     	ldr	w10, [sp, #0x48]
     140: 0b0a0129     	add	w9, w9, w10
     144: 531e7529     	lsl	w9, w9, #2
     148: 11000529     	add	w9, w9, #0x1
     14c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     150: bd0033e0     	str	s0, [sp, #0x30]
     154: f9404fe8     	ldr	x8, [sp, #0x98]
     158: b9404fe9     	ldr	w9, [sp, #0x4c]
     15c: b9404bea     	ldr	w10, [sp, #0x48]
     160: 0b0a0129     	add	w9, w9, w10
     164: 531e7529     	lsl	w9, w9, #2
     168: 11000929     	add	w9, w9, #0x2
     16c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     170: bd002fe0     	str	s0, [sp, #0x2c]
     174: f9404fe8     	ldr	x8, [sp, #0x98]
     178: b9404fe9     	ldr	w9, [sp, #0x4c]
     17c: b9404bea     	ldr	w10, [sp, #0x48]
     180: 0b0a0129     	add	w9, w9, w10
     184: 531e7529     	lsl	w9, w9, #2
     188: 11000d29     	add	w9, w9, #0x3
     18c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     190: bd002be0     	str	s0, [sp, #0x28]
     194: bd4047e0     	ldr	s0, [sp, #0x44]
     198: bd4037e1     	ldr	s1, [sp, #0x34]
     19c: bd408fe2     	ldr	s2, [sp, #0x8c]
     1a0: 1f010800     	fmadd	s0, s0, s1, s2
     1a4: bd008fe0     	str	s0, [sp, #0x8c]
     1a8: bd4047e0     	ldr	s0, [sp, #0x44]
     1ac: bd4033e1     	ldr	s1, [sp, #0x30]
     1b0: bd408be2     	ldr	s2, [sp, #0x88]
     1b4: 1f010800     	fmadd	s0, s0, s1, s2
     1b8: bd008be0     	str	s0, [sp, #0x88]
     1bc: bd4047e0     	ldr	s0, [sp, #0x44]
     1c0: bd402fe1     	ldr	s1, [sp, #0x2c]
     1c4: bd4087e2     	ldr	s2, [sp, #0x84]
     1c8: 1f010800     	fmadd	s0, s0, s1, s2
     1cc: bd0087e0     	str	s0, [sp, #0x84]
     1d0: bd4047e0     	ldr	s0, [sp, #0x44]
     1d4: bd402be1     	ldr	s1, [sp, #0x28]
     1d8: bd4083e2     	ldr	s2, [sp, #0x80]
     1dc: 1f010800     	fmadd	s0, s0, s1, s2
     1e0: bd0083e0     	str	s0, [sp, #0x80]
     1e4: bd4043e0     	ldr	s0, [sp, #0x40]
     1e8: bd4037e1     	ldr	s1, [sp, #0x34]
     1ec: bd407fe2     	ldr	s2, [sp, #0x7c]
     1f0: 1f010800     	fmadd	s0, s0, s1, s2
     1f4: bd007fe0     	str	s0, [sp, #0x7c]
     1f8: bd4043e0     	ldr	s0, [sp, #0x40]
     1fc: bd4033e1     	ldr	s1, [sp, #0x30]
     200: bd407be2     	ldr	s2, [sp, #0x78]
     204: 1f010800     	fmadd	s0, s0, s1, s2
     208: bd007be0     	str	s0, [sp, #0x78]
     20c: bd4043e0     	ldr	s0, [sp, #0x40]
     210: bd402fe1     	ldr	s1, [sp, #0x2c]
     214: bd4077e2     	ldr	s2, [sp, #0x74]
     218: 1f010800     	fmadd	s0, s0, s1, s2
     21c: bd0077e0     	str	s0, [sp, #0x74]
     220: bd4043e0     	ldr	s0, [sp, #0x40]
     224: bd402be1     	ldr	s1, [sp, #0x28]
     228: bd4073e2     	ldr	s2, [sp, #0x70]
     22c: 1f010800     	fmadd	s0, s0, s1, s2
     230: bd0073e0     	str	s0, [sp, #0x70]
     234: bd403fe0     	ldr	s0, [sp, #0x3c]
     238: bd4037e1     	ldr	s1, [sp, #0x34]
     23c: bd406fe2     	ldr	s2, [sp, #0x6c]
     240: 1f010800     	fmadd	s0, s0, s1, s2
     244: bd006fe0     	str	s0, [sp, #0x6c]
     248: bd403fe0     	ldr	s0, [sp, #0x3c]
     24c: bd4033e1     	ldr	s1, [sp, #0x30]
     250: bd406be2     	ldr	s2, [sp, #0x68]
     254: 1f010800     	fmadd	s0, s0, s1, s2
     258: bd006be0     	str	s0, [sp, #0x68]
     25c: bd403fe0     	ldr	s0, [sp, #0x3c]
     260: bd402fe1     	ldr	s1, [sp, #0x2c]
     264: bd4067e2     	ldr	s2, [sp, #0x64]
     268: 1f010800     	fmadd	s0, s0, s1, s2
     26c: bd0067e0     	str	s0, [sp, #0x64]
     270: bd403fe0     	ldr	s0, [sp, #0x3c]
     274: bd402be1     	ldr	s1, [sp, #0x28]
     278: bd4063e2     	ldr	s2, [sp, #0x60]
     27c: 1f010800     	fmadd	s0, s0, s1, s2
     280: bd0063e0     	str	s0, [sp, #0x60]
     284: bd403be0     	ldr	s0, [sp, #0x38]
     288: bd4037e1     	ldr	s1, [sp, #0x34]
     28c: bd405fe2     	ldr	s2, [sp, #0x5c]
     290: 1f010800     	fmadd	s0, s0, s1, s2
     294: bd005fe0     	str	s0, [sp, #0x5c]
     298: bd403be0     	ldr	s0, [sp, #0x38]
     29c: bd4033e1     	ldr	s1, [sp, #0x30]
     2a0: bd405be2     	ldr	s2, [sp, #0x58]
     2a4: 1f010800     	fmadd	s0, s0, s1, s2
     2a8: bd005be0     	str	s0, [sp, #0x58]
     2ac: bd403be0     	ldr	s0, [sp, #0x38]
     2b0: bd402fe1     	ldr	s1, [sp, #0x2c]
     2b4: bd4057e2     	ldr	s2, [sp, #0x54]
     2b8: 1f010800     	fmadd	s0, s0, s1, s2
     2bc: bd0057e0     	str	s0, [sp, #0x54]
     2c0: bd403be0     	ldr	s0, [sp, #0x38]
     2c4: bd402be1     	ldr	s1, [sp, #0x28]
     2c8: bd4053e2     	ldr	s2, [sp, #0x50]
     2cc: 1f010800     	fmadd	s0, s0, s1, s2
     2d0: bd0053e0     	str	s0, [sp, #0x50]
     2d4: 14000001     	b	0x2d8 <sgemm_tile_4x4_varK_cleanup+0x2d8>
     2d8: b9404be8     	ldr	w8, [sp, #0x48]
     2dc: 11000508     	add	w8, w8, #0x1
     2e0: b9004be8     	str	w8, [sp, #0x48]
     2e4: 17ffff68     	b	0x84 <sgemm_tile_4x4_varK_cleanup+0x84>
     2e8: 14000001     	b	0x2ec <sgemm_tile_4x4_varK_cleanup+0x2ec>
     2ec: b9404fe8     	ldr	w8, [sp, #0x4c]
     2f0: 11001108     	add	w8, w8, #0x4
     2f4: b9004fe8     	str	w8, [sp, #0x4c]
     2f8: 17ffff5b     	b	0x64 <sgemm_tile_4x4_varK_cleanup+0x64>
     2fc: 14000001     	b	0x300 <sgemm_tile_4x4_varK_cleanup+0x300>
     300: b9404fe8     	ldr	w8, [sp, #0x4c]
     304: b940afe9     	ldr	w9, [sp, #0xac]
     308: 6b090108     	subs	w8, w8, w9
     30c: 540010ea     	b.ge	0x528 <sgemm_tile_4x4_varK_cleanup+0x528>
     310: 14000001     	b	0x314 <sgemm_tile_4x4_varK_cleanup+0x314>
     314: f94053e8     	ldr	x8, [sp, #0xa0]
     318: b9404fe9     	ldr	w9, [sp, #0x4c]
     31c: 531e7529     	lsl	w9, w9, #2
     320: 11000129     	add	w9, w9, #0x0
     324: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     328: bd0027e0     	str	s0, [sp, #0x24]
     32c: f94053e8     	ldr	x8, [sp, #0xa0]
     330: b9404fe9     	ldr	w9, [sp, #0x4c]
     334: 531e7529     	lsl	w9, w9, #2
     338: 11000529     	add	w9, w9, #0x1
     33c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     340: bd0023e0     	str	s0, [sp, #0x20]
     344: f94053e8     	ldr	x8, [sp, #0xa0]
     348: b9404fe9     	ldr	w9, [sp, #0x4c]
     34c: 531e7529     	lsl	w9, w9, #2
     350: 11000929     	add	w9, w9, #0x2
     354: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     358: bd001fe0     	str	s0, [sp, #0x1c]
     35c: f94053e8     	ldr	x8, [sp, #0xa0]
     360: b9404fe9     	ldr	w9, [sp, #0x4c]
     364: 531e7529     	lsl	w9, w9, #2
     368: 11000d29     	add	w9, w9, #0x3
     36c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     370: bd001be0     	str	s0, [sp, #0x18]
     374: f9404fe8     	ldr	x8, [sp, #0x98]
     378: b9404fe9     	ldr	w9, [sp, #0x4c]
     37c: 531e7529     	lsl	w9, w9, #2
     380: 11000129     	add	w9, w9, #0x0
     384: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     388: bd0017e0     	str	s0, [sp, #0x14]
     38c: f9404fe8     	ldr	x8, [sp, #0x98]
     390: b9404fe9     	ldr	w9, [sp, #0x4c]
     394: 531e7529     	lsl	w9, w9, #2
     398: 11000529     	add	w9, w9, #0x1
     39c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3a0: bd0013e0     	str	s0, [sp, #0x10]
     3a4: f9404fe8     	ldr	x8, [sp, #0x98]
     3a8: b9404fe9     	ldr	w9, [sp, #0x4c]
     3ac: 531e7529     	lsl	w9, w9, #2
     3b0: 11000929     	add	w9, w9, #0x2
     3b4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3b8: bd000fe0     	str	s0, [sp, #0xc]
     3bc: f9404fe8     	ldr	x8, [sp, #0x98]
     3c0: b9404fe9     	ldr	w9, [sp, #0x4c]
     3c4: 531e7529     	lsl	w9, w9, #2
     3c8: 11000d29     	add	w9, w9, #0x3
     3cc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3d0: bd000be0     	str	s0, [sp, #0x8]
     3d4: bd4027e0     	ldr	s0, [sp, #0x24]
     3d8: bd4017e1     	ldr	s1, [sp, #0x14]
     3dc: bd408fe2     	ldr	s2, [sp, #0x8c]
     3e0: 1f010800     	fmadd	s0, s0, s1, s2
     3e4: bd008fe0     	str	s0, [sp, #0x8c]
     3e8: bd4027e0     	ldr	s0, [sp, #0x24]
     3ec: bd4013e1     	ldr	s1, [sp, #0x10]
     3f0: bd408be2     	ldr	s2, [sp, #0x88]
     3f4: 1f010800     	fmadd	s0, s0, s1, s2
     3f8: bd008be0     	str	s0, [sp, #0x88]
     3fc: bd4027e0     	ldr	s0, [sp, #0x24]
     400: bd400fe1     	ldr	s1, [sp, #0xc]
     404: bd4087e2     	ldr	s2, [sp, #0x84]
     408: 1f010800     	fmadd	s0, s0, s1, s2
     40c: bd0087e0     	str	s0, [sp, #0x84]
     410: bd4027e0     	ldr	s0, [sp, #0x24]
     414: bd400be1     	ldr	s1, [sp, #0x8]
     418: bd4083e2     	ldr	s2, [sp, #0x80]
     41c: 1f010800     	fmadd	s0, s0, s1, s2
     420: bd0083e0     	str	s0, [sp, #0x80]
     424: bd4023e0     	ldr	s0, [sp, #0x20]
     428: bd4017e1     	ldr	s1, [sp, #0x14]
     42c: bd407fe2     	ldr	s2, [sp, #0x7c]
     430: 1f010800     	fmadd	s0, s0, s1, s2
     434: bd007fe0     	str	s0, [sp, #0x7c]
     438: bd4023e0     	ldr	s0, [sp, #0x20]
     43c: bd4013e1     	ldr	s1, [sp, #0x10]
     440: bd407be2     	ldr	s2, [sp, #0x78]
     444: 1f010800     	fmadd	s0, s0, s1, s2
     448: bd007be0     	str	s0, [sp, #0x78]
     44c: bd4023e0     	ldr	s0, [sp, #0x20]
     450: bd400fe1     	ldr	s1, [sp, #0xc]
     454: bd4077e2     	ldr	s2, [sp, #0x74]
     458: 1f010800     	fmadd	s0, s0, s1, s2
     45c: bd0077e0     	str	s0, [sp, #0x74]
     460: bd4023e0     	ldr	s0, [sp, #0x20]
     464: bd400be1     	ldr	s1, [sp, #0x8]
     468: bd4073e2     	ldr	s2, [sp, #0x70]
     46c: 1f010800     	fmadd	s0, s0, s1, s2
     470: bd0073e0     	str	s0, [sp, #0x70]
     474: bd401fe0     	ldr	s0, [sp, #0x1c]
     478: bd4017e1     	ldr	s1, [sp, #0x14]
     47c: bd406fe2     	ldr	s2, [sp, #0x6c]
     480: 1f010800     	fmadd	s0, s0, s1, s2
     484: bd006fe0     	str	s0, [sp, #0x6c]
     488: bd401fe0     	ldr	s0, [sp, #0x1c]
     48c: bd4013e1     	ldr	s1, [sp, #0x10]
     490: bd406be2     	ldr	s2, [sp, #0x68]
     494: 1f010800     	fmadd	s0, s0, s1, s2
     498: bd006be0     	str	s0, [sp, #0x68]
     49c: bd401fe0     	ldr	s0, [sp, #0x1c]
     4a0: bd400fe1     	ldr	s1, [sp, #0xc]
     4a4: bd4067e2     	ldr	s2, [sp, #0x64]
     4a8: 1f010800     	fmadd	s0, s0, s1, s2
     4ac: bd0067e0     	str	s0, [sp, #0x64]
     4b0: bd401fe0     	ldr	s0, [sp, #0x1c]
     4b4: bd400be1     	ldr	s1, [sp, #0x8]
     4b8: bd4063e2     	ldr	s2, [sp, #0x60]
     4bc: 1f010800     	fmadd	s0, s0, s1, s2
     4c0: bd0063e0     	str	s0, [sp, #0x60]
     4c4: bd401be0     	ldr	s0, [sp, #0x18]
     4c8: bd4017e1     	ldr	s1, [sp, #0x14]
     4cc: bd405fe2     	ldr	s2, [sp, #0x5c]
     4d0: 1f010800     	fmadd	s0, s0, s1, s2
     4d4: bd005fe0     	str	s0, [sp, #0x5c]
     4d8: bd401be0     	ldr	s0, [sp, #0x18]
     4dc: bd4013e1     	ldr	s1, [sp, #0x10]
     4e0: bd405be2     	ldr	s2, [sp, #0x58]
     4e4: 1f010800     	fmadd	s0, s0, s1, s2
     4e8: bd005be0     	str	s0, [sp, #0x58]
     4ec: bd401be0     	ldr	s0, [sp, #0x18]
     4f0: bd400fe1     	ldr	s1, [sp, #0xc]
     4f4: bd4057e2     	ldr	s2, [sp, #0x54]
     4f8: 1f010800     	fmadd	s0, s0, s1, s2
     4fc: bd0057e0     	str	s0, [sp, #0x54]
     500: bd401be0     	ldr	s0, [sp, #0x18]
     504: bd400be1     	ldr	s1, [sp, #0x8]
     508: bd4053e2     	ldr	s2, [sp, #0x50]
     50c: 1f010800     	fmadd	s0, s0, s1, s2
     510: bd0053e0     	str	s0, [sp, #0x50]
     514: 14000001     	b	0x518 <sgemm_tile_4x4_varK_cleanup+0x518>
     518: b9404fe8     	ldr	w8, [sp, #0x4c]
     51c: 11000508     	add	w8, w8, #0x1
     520: b9004fe8     	str	w8, [sp, #0x4c]
     524: 17ffff77     	b	0x300 <sgemm_tile_4x4_varK_cleanup+0x300>
     528: bd408fe0     	ldr	s0, [sp, #0x8c]
     52c: f9404be8     	ldr	x8, [sp, #0x90]
     530: bd000100     	str	s0, [x8]
     534: bd408be0     	ldr	s0, [sp, #0x88]
     538: f9404be8     	ldr	x8, [sp, #0x90]
     53c: bd000500     	str	s0, [x8, #0x4]
     540: bd4087e0     	ldr	s0, [sp, #0x84]
     544: f9404be8     	ldr	x8, [sp, #0x90]
     548: bd000900     	str	s0, [x8, #0x8]
     54c: bd4083e0     	ldr	s0, [sp, #0x80]
     550: f9404be8     	ldr	x8, [sp, #0x90]
     554: bd000d00     	str	s0, [x8, #0xc]
     558: bd407fe0     	ldr	s0, [sp, #0x7c]
     55c: f9404be8     	ldr	x8, [sp, #0x90]
     560: bd001100     	str	s0, [x8, #0x10]
     564: bd407be0     	ldr	s0, [sp, #0x78]
     568: f9404be8     	ldr	x8, [sp, #0x90]
     56c: bd001500     	str	s0, [x8, #0x14]
     570: bd4077e0     	ldr	s0, [sp, #0x74]
     574: f9404be8     	ldr	x8, [sp, #0x90]
     578: bd001900     	str	s0, [x8, #0x18]
     57c: bd4073e0     	ldr	s0, [sp, #0x70]
     580: f9404be8     	ldr	x8, [sp, #0x90]
     584: bd001d00     	str	s0, [x8, #0x1c]
     588: bd406fe0     	ldr	s0, [sp, #0x6c]
     58c: f9404be8     	ldr	x8, [sp, #0x90]
     590: bd002100     	str	s0, [x8, #0x20]
     594: bd406be0     	ldr	s0, [sp, #0x68]
     598: f9404be8     	ldr	x8, [sp, #0x90]
     59c: bd002500     	str	s0, [x8, #0x24]
     5a0: bd4067e0     	ldr	s0, [sp, #0x64]
     5a4: f9404be8     	ldr	x8, [sp, #0x90]
     5a8: bd002900     	str	s0, [x8, #0x28]
     5ac: bd4063e0     	ldr	s0, [sp, #0x60]
     5b0: f9404be8     	ldr	x8, [sp, #0x90]
     5b4: bd002d00     	str	s0, [x8, #0x2c]
     5b8: bd405fe0     	ldr	s0, [sp, #0x5c]
     5bc: f9404be8     	ldr	x8, [sp, #0x90]
     5c0: bd003100     	str	s0, [x8, #0x30]
     5c4: bd405be0     	ldr	s0, [sp, #0x58]
     5c8: f9404be8     	ldr	x8, [sp, #0x90]
     5cc: bd003500     	str	s0, [x8, #0x34]
     5d0: bd4057e0     	ldr	s0, [sp, #0x54]
     5d4: f9404be8     	ldr	x8, [sp, #0x90]
     5d8: bd003900     	str	s0, [x8, #0x38]
     5dc: bd4053e0     	ldr	s0, [sp, #0x50]
     5e0: f9404be8     	ldr	x8, [sp, #0x90]
     5e4: bd003d00     	str	s0, [x8, #0x3c]
     5e8: 9102c3ff     	add	sp, sp, #0xb0
     5ec: d65f03c0     	ret
