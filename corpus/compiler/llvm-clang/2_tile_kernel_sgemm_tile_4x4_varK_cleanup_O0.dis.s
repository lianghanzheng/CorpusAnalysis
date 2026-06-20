
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_4x4_varK_cleanup>:
       0: d102c3ff     	sub	sp, sp, #0xb0
       4: b900afe0     	str	w0, [sp, #0xac]
       8: f90053e1     	str	x1, [sp, #0xa0]
       c: f9004fe2     	str	x2, [sp, #0x98]
      10: f9004be3     	str	x3, [sp, #0x90]
      14: b9008fff     	str	wzr, [sp, #0x8c]
      18: b9008bff     	str	wzr, [sp, #0x88]
      1c: b90087ff     	str	wzr, [sp, #0x84]
      20: b90083ff     	str	wzr, [sp, #0x80]
      24: b9007fff     	str	wzr, [sp, #0x7c]
      28: b9007bff     	str	wzr, [sp, #0x78]
      2c: b90077ff     	str	wzr, [sp, #0x74]
      30: b90073ff     	str	wzr, [sp, #0x70]
      34: b9006fff     	str	wzr, [sp, #0x6c]
      38: b9006bff     	str	wzr, [sp, #0x68]
      3c: b90067ff     	str	wzr, [sp, #0x64]
      40: b90063ff     	str	wzr, [sp, #0x60]
      44: b9005fff     	str	wzr, [sp, #0x5c]
      48: b9005bff     	str	wzr, [sp, #0x58]
      4c: b90057ff     	str	wzr, [sp, #0x54]
      50: b90053ff     	str	wzr, [sp, #0x50]
      54: b9004fff     	str	wzr, [sp, #0x4c]
      58: 14000001     	b	0x5c <sgemm_tile_4x4_varK_cleanup+0x5c>
      5c: b9404fe8     	ldr	w8, [sp, #0x4c]
      60: 11000d08     	add	w8, w8, #0x3
      64: b940afe9     	ldr	w9, [sp, #0xac]
      68: 6b090108     	subs	w8, w8, w9
      6c: 5400144a     	b.ge	0x2f4 <sgemm_tile_4x4_varK_cleanup+0x2f4>
      70: 14000001     	b	0x74 <sgemm_tile_4x4_varK_cleanup+0x74>
      74: b9004bff     	str	wzr, [sp, #0x48]
      78: 14000001     	b	0x7c <sgemm_tile_4x4_varK_cleanup+0x7c>
      7c: b9404be8     	ldr	w8, [sp, #0x48]
      80: 71001108     	subs	w8, w8, #0x4
      84: 540012ea     	b.ge	0x2e0 <sgemm_tile_4x4_varK_cleanup+0x2e0>
      88: 14000001     	b	0x8c <sgemm_tile_4x4_varK_cleanup+0x8c>
      8c: f94053e8     	ldr	x8, [sp, #0xa0]
      90: b9404fe9     	ldr	w9, [sp, #0x4c]
      94: b9404bea     	ldr	w10, [sp, #0x48]
      98: 0b0a0129     	add	w9, w9, w10
      9c: 531e7529     	lsl	w9, w9, #2
      a0: 11000129     	add	w9, w9, #0x0
      a4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      a8: bd0047e0     	str	s0, [sp, #0x44]
      ac: f94053e8     	ldr	x8, [sp, #0xa0]
      b0: b9404fe9     	ldr	w9, [sp, #0x4c]
      b4: b9404bea     	ldr	w10, [sp, #0x48]
      b8: 0b0a0129     	add	w9, w9, w10
      bc: 531e7529     	lsl	w9, w9, #2
      c0: 11000529     	add	w9, w9, #0x1
      c4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      c8: bd0043e0     	str	s0, [sp, #0x40]
      cc: f94053e8     	ldr	x8, [sp, #0xa0]
      d0: b9404fe9     	ldr	w9, [sp, #0x4c]
      d4: b9404bea     	ldr	w10, [sp, #0x48]
      d8: 0b0a0129     	add	w9, w9, w10
      dc: 531e7529     	lsl	w9, w9, #2
      e0: 11000929     	add	w9, w9, #0x2
      e4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
      e8: bd003fe0     	str	s0, [sp, #0x3c]
      ec: f94053e8     	ldr	x8, [sp, #0xa0]
      f0: b9404fe9     	ldr	w9, [sp, #0x4c]
      f4: b9404bea     	ldr	w10, [sp, #0x48]
      f8: 0b0a0129     	add	w9, w9, w10
      fc: 531e7529     	lsl	w9, w9, #2
     100: 11000d29     	add	w9, w9, #0x3
     104: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     108: bd003be0     	str	s0, [sp, #0x38]
     10c: f9404fe8     	ldr	x8, [sp, #0x98]
     110: b9404fe9     	ldr	w9, [sp, #0x4c]
     114: b9404bea     	ldr	w10, [sp, #0x48]
     118: 0b0a0129     	add	w9, w9, w10
     11c: 531e7529     	lsl	w9, w9, #2
     120: 11000129     	add	w9, w9, #0x0
     124: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     128: bd0037e0     	str	s0, [sp, #0x34]
     12c: f9404fe8     	ldr	x8, [sp, #0x98]
     130: b9404fe9     	ldr	w9, [sp, #0x4c]
     134: b9404bea     	ldr	w10, [sp, #0x48]
     138: 0b0a0129     	add	w9, w9, w10
     13c: 531e7529     	lsl	w9, w9, #2
     140: 11000529     	add	w9, w9, #0x1
     144: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     148: bd0033e0     	str	s0, [sp, #0x30]
     14c: f9404fe8     	ldr	x8, [sp, #0x98]
     150: b9404fe9     	ldr	w9, [sp, #0x4c]
     154: b9404bea     	ldr	w10, [sp, #0x48]
     158: 0b0a0129     	add	w9, w9, w10
     15c: 531e7529     	lsl	w9, w9, #2
     160: 11000929     	add	w9, w9, #0x2
     164: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     168: bd002fe0     	str	s0, [sp, #0x2c]
     16c: f9404fe8     	ldr	x8, [sp, #0x98]
     170: b9404fe9     	ldr	w9, [sp, #0x4c]
     174: b9404bea     	ldr	w10, [sp, #0x48]
     178: 0b0a0129     	add	w9, w9, w10
     17c: 531e7529     	lsl	w9, w9, #2
     180: 11000d29     	add	w9, w9, #0x3
     184: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     188: bd002be0     	str	s0, [sp, #0x28]
     18c: bd4047e0     	ldr	s0, [sp, #0x44]
     190: bd4037e1     	ldr	s1, [sp, #0x34]
     194: bd408fe2     	ldr	s2, [sp, #0x8c]
     198: 1f010800     	fmadd	s0, s0, s1, s2
     19c: bd008fe0     	str	s0, [sp, #0x8c]
     1a0: bd4047e0     	ldr	s0, [sp, #0x44]
     1a4: bd4033e1     	ldr	s1, [sp, #0x30]
     1a8: bd408be2     	ldr	s2, [sp, #0x88]
     1ac: 1f010800     	fmadd	s0, s0, s1, s2
     1b0: bd008be0     	str	s0, [sp, #0x88]
     1b4: bd4047e0     	ldr	s0, [sp, #0x44]
     1b8: bd402fe1     	ldr	s1, [sp, #0x2c]
     1bc: bd4087e2     	ldr	s2, [sp, #0x84]
     1c0: 1f010800     	fmadd	s0, s0, s1, s2
     1c4: bd0087e0     	str	s0, [sp, #0x84]
     1c8: bd4047e0     	ldr	s0, [sp, #0x44]
     1cc: bd402be1     	ldr	s1, [sp, #0x28]
     1d0: bd4083e2     	ldr	s2, [sp, #0x80]
     1d4: 1f010800     	fmadd	s0, s0, s1, s2
     1d8: bd0083e0     	str	s0, [sp, #0x80]
     1dc: bd4043e0     	ldr	s0, [sp, #0x40]
     1e0: bd4037e1     	ldr	s1, [sp, #0x34]
     1e4: bd407fe2     	ldr	s2, [sp, #0x7c]
     1e8: 1f010800     	fmadd	s0, s0, s1, s2
     1ec: bd007fe0     	str	s0, [sp, #0x7c]
     1f0: bd4043e0     	ldr	s0, [sp, #0x40]
     1f4: bd4033e1     	ldr	s1, [sp, #0x30]
     1f8: bd407be2     	ldr	s2, [sp, #0x78]
     1fc: 1f010800     	fmadd	s0, s0, s1, s2
     200: bd007be0     	str	s0, [sp, #0x78]
     204: bd4043e0     	ldr	s0, [sp, #0x40]
     208: bd402fe1     	ldr	s1, [sp, #0x2c]
     20c: bd4077e2     	ldr	s2, [sp, #0x74]
     210: 1f010800     	fmadd	s0, s0, s1, s2
     214: bd0077e0     	str	s0, [sp, #0x74]
     218: bd4043e0     	ldr	s0, [sp, #0x40]
     21c: bd402be1     	ldr	s1, [sp, #0x28]
     220: bd4073e2     	ldr	s2, [sp, #0x70]
     224: 1f010800     	fmadd	s0, s0, s1, s2
     228: bd0073e0     	str	s0, [sp, #0x70]
     22c: bd403fe0     	ldr	s0, [sp, #0x3c]
     230: bd4037e1     	ldr	s1, [sp, #0x34]
     234: bd406fe2     	ldr	s2, [sp, #0x6c]
     238: 1f010800     	fmadd	s0, s0, s1, s2
     23c: bd006fe0     	str	s0, [sp, #0x6c]
     240: bd403fe0     	ldr	s0, [sp, #0x3c]
     244: bd4033e1     	ldr	s1, [sp, #0x30]
     248: bd406be2     	ldr	s2, [sp, #0x68]
     24c: 1f010800     	fmadd	s0, s0, s1, s2
     250: bd006be0     	str	s0, [sp, #0x68]
     254: bd403fe0     	ldr	s0, [sp, #0x3c]
     258: bd402fe1     	ldr	s1, [sp, #0x2c]
     25c: bd4067e2     	ldr	s2, [sp, #0x64]
     260: 1f010800     	fmadd	s0, s0, s1, s2
     264: bd0067e0     	str	s0, [sp, #0x64]
     268: bd403fe0     	ldr	s0, [sp, #0x3c]
     26c: bd402be1     	ldr	s1, [sp, #0x28]
     270: bd4063e2     	ldr	s2, [sp, #0x60]
     274: 1f010800     	fmadd	s0, s0, s1, s2
     278: bd0063e0     	str	s0, [sp, #0x60]
     27c: bd403be0     	ldr	s0, [sp, #0x38]
     280: bd4037e1     	ldr	s1, [sp, #0x34]
     284: bd405fe2     	ldr	s2, [sp, #0x5c]
     288: 1f010800     	fmadd	s0, s0, s1, s2
     28c: bd005fe0     	str	s0, [sp, #0x5c]
     290: bd403be0     	ldr	s0, [sp, #0x38]
     294: bd4033e1     	ldr	s1, [sp, #0x30]
     298: bd405be2     	ldr	s2, [sp, #0x58]
     29c: 1f010800     	fmadd	s0, s0, s1, s2
     2a0: bd005be0     	str	s0, [sp, #0x58]
     2a4: bd403be0     	ldr	s0, [sp, #0x38]
     2a8: bd402fe1     	ldr	s1, [sp, #0x2c]
     2ac: bd4057e2     	ldr	s2, [sp, #0x54]
     2b0: 1f010800     	fmadd	s0, s0, s1, s2
     2b4: bd0057e0     	str	s0, [sp, #0x54]
     2b8: bd403be0     	ldr	s0, [sp, #0x38]
     2bc: bd402be1     	ldr	s1, [sp, #0x28]
     2c0: bd4053e2     	ldr	s2, [sp, #0x50]
     2c4: 1f010800     	fmadd	s0, s0, s1, s2
     2c8: bd0053e0     	str	s0, [sp, #0x50]
     2cc: 14000001     	b	0x2d0 <sgemm_tile_4x4_varK_cleanup+0x2d0>
     2d0: b9404be8     	ldr	w8, [sp, #0x48]
     2d4: 11000508     	add	w8, w8, #0x1
     2d8: b9004be8     	str	w8, [sp, #0x48]
     2dc: 17ffff68     	b	0x7c <sgemm_tile_4x4_varK_cleanup+0x7c>
     2e0: 14000001     	b	0x2e4 <sgemm_tile_4x4_varK_cleanup+0x2e4>
     2e4: b9404fe8     	ldr	w8, [sp, #0x4c]
     2e8: 11001108     	add	w8, w8, #0x4
     2ec: b9004fe8     	str	w8, [sp, #0x4c]
     2f0: 17ffff5b     	b	0x5c <sgemm_tile_4x4_varK_cleanup+0x5c>
     2f4: 14000001     	b	0x2f8 <sgemm_tile_4x4_varK_cleanup+0x2f8>
     2f8: b9404fe8     	ldr	w8, [sp, #0x4c]
     2fc: b940afe9     	ldr	w9, [sp, #0xac]
     300: 6b090108     	subs	w8, w8, w9
     304: 540010ea     	b.ge	0x520 <sgemm_tile_4x4_varK_cleanup+0x520>
     308: 14000001     	b	0x30c <sgemm_tile_4x4_varK_cleanup+0x30c>
     30c: f94053e8     	ldr	x8, [sp, #0xa0]
     310: b9404fe9     	ldr	w9, [sp, #0x4c]
     314: 531e7529     	lsl	w9, w9, #2
     318: 11000129     	add	w9, w9, #0x0
     31c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     320: bd0027e0     	str	s0, [sp, #0x24]
     324: f94053e8     	ldr	x8, [sp, #0xa0]
     328: b9404fe9     	ldr	w9, [sp, #0x4c]
     32c: 531e7529     	lsl	w9, w9, #2
     330: 11000529     	add	w9, w9, #0x1
     334: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     338: bd0023e0     	str	s0, [sp, #0x20]
     33c: f94053e8     	ldr	x8, [sp, #0xa0]
     340: b9404fe9     	ldr	w9, [sp, #0x4c]
     344: 531e7529     	lsl	w9, w9, #2
     348: 11000929     	add	w9, w9, #0x2
     34c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     350: bd001fe0     	str	s0, [sp, #0x1c]
     354: f94053e8     	ldr	x8, [sp, #0xa0]
     358: b9404fe9     	ldr	w9, [sp, #0x4c]
     35c: 531e7529     	lsl	w9, w9, #2
     360: 11000d29     	add	w9, w9, #0x3
     364: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     368: bd001be0     	str	s0, [sp, #0x18]
     36c: f9404fe8     	ldr	x8, [sp, #0x98]
     370: b9404fe9     	ldr	w9, [sp, #0x4c]
     374: 531e7529     	lsl	w9, w9, #2
     378: 11000129     	add	w9, w9, #0x0
     37c: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     380: bd0017e0     	str	s0, [sp, #0x14]
     384: f9404fe8     	ldr	x8, [sp, #0x98]
     388: b9404fe9     	ldr	w9, [sp, #0x4c]
     38c: 531e7529     	lsl	w9, w9, #2
     390: 11000529     	add	w9, w9, #0x1
     394: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     398: bd0013e0     	str	s0, [sp, #0x10]
     39c: f9404fe8     	ldr	x8, [sp, #0x98]
     3a0: b9404fe9     	ldr	w9, [sp, #0x4c]
     3a4: 531e7529     	lsl	w9, w9, #2
     3a8: 11000929     	add	w9, w9, #0x2
     3ac: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3b0: bd000fe0     	str	s0, [sp, #0xc]
     3b4: f9404fe8     	ldr	x8, [sp, #0x98]
     3b8: b9404fe9     	ldr	w9, [sp, #0x4c]
     3bc: 531e7529     	lsl	w9, w9, #2
     3c0: 11000d29     	add	w9, w9, #0x3
     3c4: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     3c8: bd000be0     	str	s0, [sp, #0x8]
     3cc: bd4027e0     	ldr	s0, [sp, #0x24]
     3d0: bd4017e1     	ldr	s1, [sp, #0x14]
     3d4: bd408fe2     	ldr	s2, [sp, #0x8c]
     3d8: 1f010800     	fmadd	s0, s0, s1, s2
     3dc: bd008fe0     	str	s0, [sp, #0x8c]
     3e0: bd4027e0     	ldr	s0, [sp, #0x24]
     3e4: bd4013e1     	ldr	s1, [sp, #0x10]
     3e8: bd408be2     	ldr	s2, [sp, #0x88]
     3ec: 1f010800     	fmadd	s0, s0, s1, s2
     3f0: bd008be0     	str	s0, [sp, #0x88]
     3f4: bd4027e0     	ldr	s0, [sp, #0x24]
     3f8: bd400fe1     	ldr	s1, [sp, #0xc]
     3fc: bd4087e2     	ldr	s2, [sp, #0x84]
     400: 1f010800     	fmadd	s0, s0, s1, s2
     404: bd0087e0     	str	s0, [sp, #0x84]
     408: bd4027e0     	ldr	s0, [sp, #0x24]
     40c: bd400be1     	ldr	s1, [sp, #0x8]
     410: bd4083e2     	ldr	s2, [sp, #0x80]
     414: 1f010800     	fmadd	s0, s0, s1, s2
     418: bd0083e0     	str	s0, [sp, #0x80]
     41c: bd4023e0     	ldr	s0, [sp, #0x20]
     420: bd4017e1     	ldr	s1, [sp, #0x14]
     424: bd407fe2     	ldr	s2, [sp, #0x7c]
     428: 1f010800     	fmadd	s0, s0, s1, s2
     42c: bd007fe0     	str	s0, [sp, #0x7c]
     430: bd4023e0     	ldr	s0, [sp, #0x20]
     434: bd4013e1     	ldr	s1, [sp, #0x10]
     438: bd407be2     	ldr	s2, [sp, #0x78]
     43c: 1f010800     	fmadd	s0, s0, s1, s2
     440: bd007be0     	str	s0, [sp, #0x78]
     444: bd4023e0     	ldr	s0, [sp, #0x20]
     448: bd400fe1     	ldr	s1, [sp, #0xc]
     44c: bd4077e2     	ldr	s2, [sp, #0x74]
     450: 1f010800     	fmadd	s0, s0, s1, s2
     454: bd0077e0     	str	s0, [sp, #0x74]
     458: bd4023e0     	ldr	s0, [sp, #0x20]
     45c: bd400be1     	ldr	s1, [sp, #0x8]
     460: bd4073e2     	ldr	s2, [sp, #0x70]
     464: 1f010800     	fmadd	s0, s0, s1, s2
     468: bd0073e0     	str	s0, [sp, #0x70]
     46c: bd401fe0     	ldr	s0, [sp, #0x1c]
     470: bd4017e1     	ldr	s1, [sp, #0x14]
     474: bd406fe2     	ldr	s2, [sp, #0x6c]
     478: 1f010800     	fmadd	s0, s0, s1, s2
     47c: bd006fe0     	str	s0, [sp, #0x6c]
     480: bd401fe0     	ldr	s0, [sp, #0x1c]
     484: bd4013e1     	ldr	s1, [sp, #0x10]
     488: bd406be2     	ldr	s2, [sp, #0x68]
     48c: 1f010800     	fmadd	s0, s0, s1, s2
     490: bd006be0     	str	s0, [sp, #0x68]
     494: bd401fe0     	ldr	s0, [sp, #0x1c]
     498: bd400fe1     	ldr	s1, [sp, #0xc]
     49c: bd4067e2     	ldr	s2, [sp, #0x64]
     4a0: 1f010800     	fmadd	s0, s0, s1, s2
     4a4: bd0067e0     	str	s0, [sp, #0x64]
     4a8: bd401fe0     	ldr	s0, [sp, #0x1c]
     4ac: bd400be1     	ldr	s1, [sp, #0x8]
     4b0: bd4063e2     	ldr	s2, [sp, #0x60]
     4b4: 1f010800     	fmadd	s0, s0, s1, s2
     4b8: bd0063e0     	str	s0, [sp, #0x60]
     4bc: bd401be0     	ldr	s0, [sp, #0x18]
     4c0: bd4017e1     	ldr	s1, [sp, #0x14]
     4c4: bd405fe2     	ldr	s2, [sp, #0x5c]
     4c8: 1f010800     	fmadd	s0, s0, s1, s2
     4cc: bd005fe0     	str	s0, [sp, #0x5c]
     4d0: bd401be0     	ldr	s0, [sp, #0x18]
     4d4: bd4013e1     	ldr	s1, [sp, #0x10]
     4d8: bd405be2     	ldr	s2, [sp, #0x58]
     4dc: 1f010800     	fmadd	s0, s0, s1, s2
     4e0: bd005be0     	str	s0, [sp, #0x58]
     4e4: bd401be0     	ldr	s0, [sp, #0x18]
     4e8: bd400fe1     	ldr	s1, [sp, #0xc]
     4ec: bd4057e2     	ldr	s2, [sp, #0x54]
     4f0: 1f010800     	fmadd	s0, s0, s1, s2
     4f4: bd0057e0     	str	s0, [sp, #0x54]
     4f8: bd401be0     	ldr	s0, [sp, #0x18]
     4fc: bd400be1     	ldr	s1, [sp, #0x8]
     500: bd4053e2     	ldr	s2, [sp, #0x50]
     504: 1f010800     	fmadd	s0, s0, s1, s2
     508: bd0053e0     	str	s0, [sp, #0x50]
     50c: 14000001     	b	0x510 <sgemm_tile_4x4_varK_cleanup+0x510>
     510: b9404fe8     	ldr	w8, [sp, #0x4c]
     514: 11000508     	add	w8, w8, #0x1
     518: b9004fe8     	str	w8, [sp, #0x4c]
     51c: 17ffff77     	b	0x2f8 <sgemm_tile_4x4_varK_cleanup+0x2f8>
     520: bd408fe0     	ldr	s0, [sp, #0x8c]
     524: f9404be8     	ldr	x8, [sp, #0x90]
     528: bd000100     	str	s0, [x8]
     52c: bd408be0     	ldr	s0, [sp, #0x88]
     530: f9404be8     	ldr	x8, [sp, #0x90]
     534: bd000500     	str	s0, [x8, #0x4]
     538: bd4087e0     	ldr	s0, [sp, #0x84]
     53c: f9404be8     	ldr	x8, [sp, #0x90]
     540: bd000900     	str	s0, [x8, #0x8]
     544: bd4083e0     	ldr	s0, [sp, #0x80]
     548: f9404be8     	ldr	x8, [sp, #0x90]
     54c: bd000d00     	str	s0, [x8, #0xc]
     550: bd407fe0     	ldr	s0, [sp, #0x7c]
     554: f9404be8     	ldr	x8, [sp, #0x90]
     558: bd001100     	str	s0, [x8, #0x10]
     55c: bd407be0     	ldr	s0, [sp, #0x78]
     560: f9404be8     	ldr	x8, [sp, #0x90]
     564: bd001500     	str	s0, [x8, #0x14]
     568: bd4077e0     	ldr	s0, [sp, #0x74]
     56c: f9404be8     	ldr	x8, [sp, #0x90]
     570: bd001900     	str	s0, [x8, #0x18]
     574: bd4073e0     	ldr	s0, [sp, #0x70]
     578: f9404be8     	ldr	x8, [sp, #0x90]
     57c: bd001d00     	str	s0, [x8, #0x1c]
     580: bd406fe0     	ldr	s0, [sp, #0x6c]
     584: f9404be8     	ldr	x8, [sp, #0x90]
     588: bd002100     	str	s0, [x8, #0x20]
     58c: bd406be0     	ldr	s0, [sp, #0x68]
     590: f9404be8     	ldr	x8, [sp, #0x90]
     594: bd002500     	str	s0, [x8, #0x24]
     598: bd4067e0     	ldr	s0, [sp, #0x64]
     59c: f9404be8     	ldr	x8, [sp, #0x90]
     5a0: bd002900     	str	s0, [x8, #0x28]
     5a4: bd4063e0     	ldr	s0, [sp, #0x60]
     5a8: f9404be8     	ldr	x8, [sp, #0x90]
     5ac: bd002d00     	str	s0, [x8, #0x2c]
     5b0: bd405fe0     	ldr	s0, [sp, #0x5c]
     5b4: f9404be8     	ldr	x8, [sp, #0x90]
     5b8: bd003100     	str	s0, [x8, #0x30]
     5bc: bd405be0     	ldr	s0, [sp, #0x58]
     5c0: f9404be8     	ldr	x8, [sp, #0x90]
     5c4: bd003500     	str	s0, [x8, #0x34]
     5c8: bd4057e0     	ldr	s0, [sp, #0x54]
     5cc: f9404be8     	ldr	x8, [sp, #0x90]
     5d0: bd003900     	str	s0, [x8, #0x38]
     5d4: bd4053e0     	ldr	s0, [sp, #0x50]
     5d8: f9404be8     	ldr	x8, [sp, #0x90]
     5dc: bd003d00     	str	s0, [x8, #0x3c]
     5e0: 9102c3ff     	add	sp, sp, #0xb0
     5e4: d65f03c0     	ret
