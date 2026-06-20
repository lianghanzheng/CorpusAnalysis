
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tile_8x8_varK_full_cleanup>:
       0: d10783ff     	sub	sp, sp, #0x1e0
       4: f900ebfd     	str	x29, [sp, #0x1d0]
       8: 9106a3e8     	add	x8, sp, #0x1a8
       c: f90007e8     	str	x8, [sp, #0x8]
      10: b901cfe0     	str	w0, [sp, #0x1cc]
      14: b901cbe1     	str	w1, [sp, #0x1c8]
      18: b901c7e2     	str	w2, [sp, #0x1c4]
      1c: f9000903     	str	x3, [x8, #0x10]
      20: f9000504     	str	x4, [x8, #0x8]
      24: f9000105     	str	x5, [x8]
      28: b901a7e6     	str	w6, [sp, #0x1a4]
      2c: b901a3ff     	str	wzr, [sp, #0x1a0]
      30: b9019fff     	str	wzr, [sp, #0x19c]
      34: b9019bff     	str	wzr, [sp, #0x198]
      38: b90197ff     	str	wzr, [sp, #0x194]
      3c: b90193ff     	str	wzr, [sp, #0x190]
      40: b9018fff     	str	wzr, [sp, #0x18c]
      44: b9018bff     	str	wzr, [sp, #0x188]
      48: b90187ff     	str	wzr, [sp, #0x184]
      4c: b90183ff     	str	wzr, [sp, #0x180]
      50: b9017fff     	str	wzr, [sp, #0x17c]
      54: b9017bff     	str	wzr, [sp, #0x178]
      58: b90177ff     	str	wzr, [sp, #0x174]
      5c: b90173ff     	str	wzr, [sp, #0x170]
      60: b9016fff     	str	wzr, [sp, #0x16c]
      64: b9016bff     	str	wzr, [sp, #0x168]
      68: b90167ff     	str	wzr, [sp, #0x164]
      6c: b90163ff     	str	wzr, [sp, #0x160]
      70: b9015fff     	str	wzr, [sp, #0x15c]
      74: b9015bff     	str	wzr, [sp, #0x158]
      78: b90157ff     	str	wzr, [sp, #0x154]
      7c: b90153ff     	str	wzr, [sp, #0x150]
      80: b9014fff     	str	wzr, [sp, #0x14c]
      84: b9014bff     	str	wzr, [sp, #0x148]
      88: b90147ff     	str	wzr, [sp, #0x144]
      8c: b90143ff     	str	wzr, [sp, #0x140]
      90: b9013fff     	str	wzr, [sp, #0x13c]
      94: b9013bff     	str	wzr, [sp, #0x138]
      98: b90137ff     	str	wzr, [sp, #0x134]
      9c: b90133ff     	str	wzr, [sp, #0x130]
      a0: b9012fff     	str	wzr, [sp, #0x12c]
      a4: b9012bff     	str	wzr, [sp, #0x128]
      a8: b90127ff     	str	wzr, [sp, #0x124]
      ac: b90123ff     	str	wzr, [sp, #0x120]
      b0: b9011fff     	str	wzr, [sp, #0x11c]
      b4: b9011bff     	str	wzr, [sp, #0x118]
      b8: b90117ff     	str	wzr, [sp, #0x114]
      bc: b90113ff     	str	wzr, [sp, #0x110]
      c0: b9010fff     	str	wzr, [sp, #0x10c]
      c4: b9010bff     	str	wzr, [sp, #0x108]
      c8: b90107ff     	str	wzr, [sp, #0x104]
      cc: b90103ff     	str	wzr, [sp, #0x100]
      d0: b900ffff     	str	wzr, [sp, #0xfc]
      d4: b900fbff     	str	wzr, [sp, #0xf8]
      d8: b900f7ff     	str	wzr, [sp, #0xf4]
      dc: b900f3ff     	str	wzr, [sp, #0xf0]
      e0: b900efff     	str	wzr, [sp, #0xec]
      e4: b900ebff     	str	wzr, [sp, #0xe8]
      e8: b900e7ff     	str	wzr, [sp, #0xe4]
      ec: b900e3ff     	str	wzr, [sp, #0xe0]
      f0: b900dfff     	str	wzr, [sp, #0xdc]
      f4: b900dbff     	str	wzr, [sp, #0xd8]
      f8: b900d7ff     	str	wzr, [sp, #0xd4]
      fc: b900d3ff     	str	wzr, [sp, #0xd0]
     100: b900cfff     	str	wzr, [sp, #0xcc]
     104: b900cbff     	str	wzr, [sp, #0xc8]
     108: b900c7ff     	str	wzr, [sp, #0xc4]
     10c: b900c3ff     	str	wzr, [sp, #0xc0]
     110: b900bfff     	str	wzr, [sp, #0xbc]
     114: b900bbff     	str	wzr, [sp, #0xb8]
     118: b900b7ff     	str	wzr, [sp, #0xb4]
     11c: b900b3ff     	str	wzr, [sp, #0xb0]
     120: b900afff     	str	wzr, [sp, #0xac]
     124: b900abff     	str	wzr, [sp, #0xa8]
     128: b900a7ff     	str	wzr, [sp, #0xa4]
     12c: b900a3ff     	str	wzr, [sp, #0xa0]
     130: 14000001     	b	0x134 <sgemm_tile_8x8_varK_full_cleanup+0x134>
     134: b940a3e8     	ldr	w8, [sp, #0xa0]
     138: 11000d08     	add	w8, w8, #0x3
     13c: b941c7e9     	ldr	w9, [sp, #0x1c4]
     140: 6b090108     	subs	w8, w8, w9
     144: 54003a6a     	b.ge	0x890 <sgemm_tile_8x8_varK_full_cleanup+0x890>
     148: 14000001     	b	0x14c <sgemm_tile_8x8_varK_full_cleanup+0x14c>
     14c: b9009fff     	str	wzr, [sp, #0x9c]
     150: 14000001     	b	0x154 <sgemm_tile_8x8_varK_full_cleanup+0x154>
     154: b9409fe8     	ldr	w8, [sp, #0x9c]
     158: 71001108     	subs	w8, w8, #0x4
     15c: 5400390a     	b.ge	0x87c <sgemm_tile_8x8_varK_full_cleanup+0x87c>
     160: 14000001     	b	0x164 <sgemm_tile_8x8_varK_full_cleanup+0x164>
     164: f94007e8     	ldr	x8, [sp, #0x8]
     168: f9400909     	ldr	x9, [x8, #0x10]
     16c: b940a3ea     	ldr	w10, [sp, #0xa0]
     170: b9409feb     	ldr	w11, [sp, #0x9c]
     174: 0b0b014a     	add	w10, w10, w11
     178: 531d714a     	lsl	w10, w10, #3
     17c: 1100014a     	add	w10, w10, #0x0
     180: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     184: bd009be0     	str	s0, [sp, #0x98]
     188: f9400909     	ldr	x9, [x8, #0x10]
     18c: b940a3ea     	ldr	w10, [sp, #0xa0]
     190: b9409feb     	ldr	w11, [sp, #0x9c]
     194: 0b0b014a     	add	w10, w10, w11
     198: 531d714a     	lsl	w10, w10, #3
     19c: 1100054a     	add	w10, w10, #0x1
     1a0: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     1a4: bd0097e0     	str	s0, [sp, #0x94]
     1a8: f9400909     	ldr	x9, [x8, #0x10]
     1ac: b940a3ea     	ldr	w10, [sp, #0xa0]
     1b0: b9409feb     	ldr	w11, [sp, #0x9c]
     1b4: 0b0b014a     	add	w10, w10, w11
     1b8: 531d714a     	lsl	w10, w10, #3
     1bc: 1100094a     	add	w10, w10, #0x2
     1c0: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     1c4: bd0093e0     	str	s0, [sp, #0x90]
     1c8: f9400909     	ldr	x9, [x8, #0x10]
     1cc: b940a3ea     	ldr	w10, [sp, #0xa0]
     1d0: b9409feb     	ldr	w11, [sp, #0x9c]
     1d4: 0b0b014a     	add	w10, w10, w11
     1d8: 531d714a     	lsl	w10, w10, #3
     1dc: 11000d4a     	add	w10, w10, #0x3
     1e0: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     1e4: bd008fe0     	str	s0, [sp, #0x8c]
     1e8: f9400909     	ldr	x9, [x8, #0x10]
     1ec: b940a3ea     	ldr	w10, [sp, #0xa0]
     1f0: b9409feb     	ldr	w11, [sp, #0x9c]
     1f4: 0b0b014a     	add	w10, w10, w11
     1f8: 531d714a     	lsl	w10, w10, #3
     1fc: 1100114a     	add	w10, w10, #0x4
     200: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     204: bd008be0     	str	s0, [sp, #0x88]
     208: f9400909     	ldr	x9, [x8, #0x10]
     20c: b940a3ea     	ldr	w10, [sp, #0xa0]
     210: b9409feb     	ldr	w11, [sp, #0x9c]
     214: 0b0b014a     	add	w10, w10, w11
     218: 531d714a     	lsl	w10, w10, #3
     21c: 1100154a     	add	w10, w10, #0x5
     220: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     224: bd0087e0     	str	s0, [sp, #0x84]
     228: f9400909     	ldr	x9, [x8, #0x10]
     22c: b940a3ea     	ldr	w10, [sp, #0xa0]
     230: b9409feb     	ldr	w11, [sp, #0x9c]
     234: 0b0b014a     	add	w10, w10, w11
     238: 531d714a     	lsl	w10, w10, #3
     23c: 1100194a     	add	w10, w10, #0x6
     240: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     244: bd0083e0     	str	s0, [sp, #0x80]
     248: f9400909     	ldr	x9, [x8, #0x10]
     24c: b940a3ea     	ldr	w10, [sp, #0xa0]
     250: b9409feb     	ldr	w11, [sp, #0x9c]
     254: 0b0b014a     	add	w10, w10, w11
     258: 531d714a     	lsl	w10, w10, #3
     25c: 11001d4a     	add	w10, w10, #0x7
     260: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     264: bd007fe0     	str	s0, [sp, #0x7c]
     268: f9400509     	ldr	x9, [x8, #0x8]
     26c: b940a3ea     	ldr	w10, [sp, #0xa0]
     270: b9409feb     	ldr	w11, [sp, #0x9c]
     274: 0b0b014a     	add	w10, w10, w11
     278: 531d714a     	lsl	w10, w10, #3
     27c: 1100014a     	add	w10, w10, #0x0
     280: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     284: bd007be0     	str	s0, [sp, #0x78]
     288: f9400509     	ldr	x9, [x8, #0x8]
     28c: b940a3ea     	ldr	w10, [sp, #0xa0]
     290: b9409feb     	ldr	w11, [sp, #0x9c]
     294: 0b0b014a     	add	w10, w10, w11
     298: 531d714a     	lsl	w10, w10, #3
     29c: 1100054a     	add	w10, w10, #0x1
     2a0: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     2a4: bd0077e0     	str	s0, [sp, #0x74]
     2a8: f9400509     	ldr	x9, [x8, #0x8]
     2ac: b940a3ea     	ldr	w10, [sp, #0xa0]
     2b0: b9409feb     	ldr	w11, [sp, #0x9c]
     2b4: 0b0b014a     	add	w10, w10, w11
     2b8: 531d714a     	lsl	w10, w10, #3
     2bc: 1100094a     	add	w10, w10, #0x2
     2c0: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     2c4: bd0073e0     	str	s0, [sp, #0x70]
     2c8: f9400509     	ldr	x9, [x8, #0x8]
     2cc: b940a3ea     	ldr	w10, [sp, #0xa0]
     2d0: b9409feb     	ldr	w11, [sp, #0x9c]
     2d4: 0b0b014a     	add	w10, w10, w11
     2d8: 531d714a     	lsl	w10, w10, #3
     2dc: 11000d4a     	add	w10, w10, #0x3
     2e0: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     2e4: bd006fe0     	str	s0, [sp, #0x6c]
     2e8: f9400509     	ldr	x9, [x8, #0x8]
     2ec: b940a3ea     	ldr	w10, [sp, #0xa0]
     2f0: b9409feb     	ldr	w11, [sp, #0x9c]
     2f4: 0b0b014a     	add	w10, w10, w11
     2f8: 531d714a     	lsl	w10, w10, #3
     2fc: 1100114a     	add	w10, w10, #0x4
     300: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     304: bd006be0     	str	s0, [sp, #0x68]
     308: f9400509     	ldr	x9, [x8, #0x8]
     30c: b940a3ea     	ldr	w10, [sp, #0xa0]
     310: b9409feb     	ldr	w11, [sp, #0x9c]
     314: 0b0b014a     	add	w10, w10, w11
     318: 531d714a     	lsl	w10, w10, #3
     31c: 1100154a     	add	w10, w10, #0x5
     320: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     324: bd0067e0     	str	s0, [sp, #0x64]
     328: f9400509     	ldr	x9, [x8, #0x8]
     32c: b940a3ea     	ldr	w10, [sp, #0xa0]
     330: b9409feb     	ldr	w11, [sp, #0x9c]
     334: 0b0b014a     	add	w10, w10, w11
     338: 531d714a     	lsl	w10, w10, #3
     33c: 1100194a     	add	w10, w10, #0x6
     340: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     344: bd0063e0     	str	s0, [sp, #0x60]
     348: f9400508     	ldr	x8, [x8, #0x8]
     34c: b940a3e9     	ldr	w9, [sp, #0xa0]
     350: b9409fea     	ldr	w10, [sp, #0x9c]
     354: 0b0a0129     	add	w9, w9, w10
     358: 531d7129     	lsl	w9, w9, #3
     35c: 11001d29     	add	w9, w9, #0x7
     360: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     364: bd005fe0     	str	s0, [sp, #0x5c]
     368: bd409be0     	ldr	s0, [sp, #0x98]
     36c: bd407be1     	ldr	s1, [sp, #0x78]
     370: bd41a3e2     	ldr	s2, [sp, #0x1a0]
     374: 1f010800     	fmadd	s0, s0, s1, s2
     378: bd01a3e0     	str	s0, [sp, #0x1a0]
     37c: bd409be0     	ldr	s0, [sp, #0x98]
     380: bd4077e1     	ldr	s1, [sp, #0x74]
     384: bd419fe2     	ldr	s2, [sp, #0x19c]
     388: 1f010800     	fmadd	s0, s0, s1, s2
     38c: bd019fe0     	str	s0, [sp, #0x19c]
     390: bd409be0     	ldr	s0, [sp, #0x98]
     394: bd4073e1     	ldr	s1, [sp, #0x70]
     398: bd419be2     	ldr	s2, [sp, #0x198]
     39c: 1f010800     	fmadd	s0, s0, s1, s2
     3a0: bd019be0     	str	s0, [sp, #0x198]
     3a4: bd409be0     	ldr	s0, [sp, #0x98]
     3a8: bd406fe1     	ldr	s1, [sp, #0x6c]
     3ac: bd4197e2     	ldr	s2, [sp, #0x194]
     3b0: 1f010800     	fmadd	s0, s0, s1, s2
     3b4: bd0197e0     	str	s0, [sp, #0x194]
     3b8: bd409be0     	ldr	s0, [sp, #0x98]
     3bc: bd406be1     	ldr	s1, [sp, #0x68]
     3c0: bd4193e2     	ldr	s2, [sp, #0x190]
     3c4: 1f010800     	fmadd	s0, s0, s1, s2
     3c8: bd0193e0     	str	s0, [sp, #0x190]
     3cc: bd409be0     	ldr	s0, [sp, #0x98]
     3d0: bd4067e1     	ldr	s1, [sp, #0x64]
     3d4: bd418fe2     	ldr	s2, [sp, #0x18c]
     3d8: 1f010800     	fmadd	s0, s0, s1, s2
     3dc: bd018fe0     	str	s0, [sp, #0x18c]
     3e0: bd409be0     	ldr	s0, [sp, #0x98]
     3e4: bd4063e1     	ldr	s1, [sp, #0x60]
     3e8: bd418be2     	ldr	s2, [sp, #0x188]
     3ec: 1f010800     	fmadd	s0, s0, s1, s2
     3f0: bd018be0     	str	s0, [sp, #0x188]
     3f4: bd409be0     	ldr	s0, [sp, #0x98]
     3f8: bd405fe1     	ldr	s1, [sp, #0x5c]
     3fc: bd4187e2     	ldr	s2, [sp, #0x184]
     400: 1f010800     	fmadd	s0, s0, s1, s2
     404: bd0187e0     	str	s0, [sp, #0x184]
     408: bd4097e0     	ldr	s0, [sp, #0x94]
     40c: bd407be1     	ldr	s1, [sp, #0x78]
     410: bd4183e2     	ldr	s2, [sp, #0x180]
     414: 1f010800     	fmadd	s0, s0, s1, s2
     418: bd0183e0     	str	s0, [sp, #0x180]
     41c: bd4097e0     	ldr	s0, [sp, #0x94]
     420: bd4077e1     	ldr	s1, [sp, #0x74]
     424: bd417fe2     	ldr	s2, [sp, #0x17c]
     428: 1f010800     	fmadd	s0, s0, s1, s2
     42c: bd017fe0     	str	s0, [sp, #0x17c]
     430: bd4097e0     	ldr	s0, [sp, #0x94]
     434: bd4073e1     	ldr	s1, [sp, #0x70]
     438: bd417be2     	ldr	s2, [sp, #0x178]
     43c: 1f010800     	fmadd	s0, s0, s1, s2
     440: bd017be0     	str	s0, [sp, #0x178]
     444: bd4097e0     	ldr	s0, [sp, #0x94]
     448: bd406fe1     	ldr	s1, [sp, #0x6c]
     44c: bd4177e2     	ldr	s2, [sp, #0x174]
     450: 1f010800     	fmadd	s0, s0, s1, s2
     454: bd0177e0     	str	s0, [sp, #0x174]
     458: bd4097e0     	ldr	s0, [sp, #0x94]
     45c: bd406be1     	ldr	s1, [sp, #0x68]
     460: bd4173e2     	ldr	s2, [sp, #0x170]
     464: 1f010800     	fmadd	s0, s0, s1, s2
     468: bd0173e0     	str	s0, [sp, #0x170]
     46c: bd4097e0     	ldr	s0, [sp, #0x94]
     470: bd4067e1     	ldr	s1, [sp, #0x64]
     474: bd416fe2     	ldr	s2, [sp, #0x16c]
     478: 1f010800     	fmadd	s0, s0, s1, s2
     47c: bd016fe0     	str	s0, [sp, #0x16c]
     480: bd4097e0     	ldr	s0, [sp, #0x94]
     484: bd4063e1     	ldr	s1, [sp, #0x60]
     488: bd416be2     	ldr	s2, [sp, #0x168]
     48c: 1f010800     	fmadd	s0, s0, s1, s2
     490: bd016be0     	str	s0, [sp, #0x168]
     494: bd4097e0     	ldr	s0, [sp, #0x94]
     498: bd405fe1     	ldr	s1, [sp, #0x5c]
     49c: bd4167e2     	ldr	s2, [sp, #0x164]
     4a0: 1f010800     	fmadd	s0, s0, s1, s2
     4a4: bd0167e0     	str	s0, [sp, #0x164]
     4a8: bd4093e0     	ldr	s0, [sp, #0x90]
     4ac: bd407be1     	ldr	s1, [sp, #0x78]
     4b0: bd4163e2     	ldr	s2, [sp, #0x160]
     4b4: 1f010800     	fmadd	s0, s0, s1, s2
     4b8: bd0163e0     	str	s0, [sp, #0x160]
     4bc: bd4093e0     	ldr	s0, [sp, #0x90]
     4c0: bd4077e1     	ldr	s1, [sp, #0x74]
     4c4: bd415fe2     	ldr	s2, [sp, #0x15c]
     4c8: 1f010800     	fmadd	s0, s0, s1, s2
     4cc: bd015fe0     	str	s0, [sp, #0x15c]
     4d0: bd4093e0     	ldr	s0, [sp, #0x90]
     4d4: bd4073e1     	ldr	s1, [sp, #0x70]
     4d8: bd415be2     	ldr	s2, [sp, #0x158]
     4dc: 1f010800     	fmadd	s0, s0, s1, s2
     4e0: bd015be0     	str	s0, [sp, #0x158]
     4e4: bd4093e0     	ldr	s0, [sp, #0x90]
     4e8: bd406fe1     	ldr	s1, [sp, #0x6c]
     4ec: bd4157e2     	ldr	s2, [sp, #0x154]
     4f0: 1f010800     	fmadd	s0, s0, s1, s2
     4f4: bd0157e0     	str	s0, [sp, #0x154]
     4f8: bd4093e0     	ldr	s0, [sp, #0x90]
     4fc: bd406be1     	ldr	s1, [sp, #0x68]
     500: bd4153e2     	ldr	s2, [sp, #0x150]
     504: 1f010800     	fmadd	s0, s0, s1, s2
     508: bd0153e0     	str	s0, [sp, #0x150]
     50c: bd4093e0     	ldr	s0, [sp, #0x90]
     510: bd4067e1     	ldr	s1, [sp, #0x64]
     514: bd414fe2     	ldr	s2, [sp, #0x14c]
     518: 1f010800     	fmadd	s0, s0, s1, s2
     51c: bd014fe0     	str	s0, [sp, #0x14c]
     520: bd4093e0     	ldr	s0, [sp, #0x90]
     524: bd4063e1     	ldr	s1, [sp, #0x60]
     528: bd414be2     	ldr	s2, [sp, #0x148]
     52c: 1f010800     	fmadd	s0, s0, s1, s2
     530: bd014be0     	str	s0, [sp, #0x148]
     534: bd4093e0     	ldr	s0, [sp, #0x90]
     538: bd405fe1     	ldr	s1, [sp, #0x5c]
     53c: bd4147e2     	ldr	s2, [sp, #0x144]
     540: 1f010800     	fmadd	s0, s0, s1, s2
     544: bd0147e0     	str	s0, [sp, #0x144]
     548: bd408fe0     	ldr	s0, [sp, #0x8c]
     54c: bd407be1     	ldr	s1, [sp, #0x78]
     550: bd4143e2     	ldr	s2, [sp, #0x140]
     554: 1f010800     	fmadd	s0, s0, s1, s2
     558: bd0143e0     	str	s0, [sp, #0x140]
     55c: bd408fe0     	ldr	s0, [sp, #0x8c]
     560: bd4077e1     	ldr	s1, [sp, #0x74]
     564: bd413fe2     	ldr	s2, [sp, #0x13c]
     568: 1f010800     	fmadd	s0, s0, s1, s2
     56c: bd013fe0     	str	s0, [sp, #0x13c]
     570: bd408fe0     	ldr	s0, [sp, #0x8c]
     574: bd4073e1     	ldr	s1, [sp, #0x70]
     578: bd413be2     	ldr	s2, [sp, #0x138]
     57c: 1f010800     	fmadd	s0, s0, s1, s2
     580: bd013be0     	str	s0, [sp, #0x138]
     584: bd408fe0     	ldr	s0, [sp, #0x8c]
     588: bd406fe1     	ldr	s1, [sp, #0x6c]
     58c: bd4137e2     	ldr	s2, [sp, #0x134]
     590: 1f010800     	fmadd	s0, s0, s1, s2
     594: bd0137e0     	str	s0, [sp, #0x134]
     598: bd408fe0     	ldr	s0, [sp, #0x8c]
     59c: bd406be1     	ldr	s1, [sp, #0x68]
     5a0: bd4133e2     	ldr	s2, [sp, #0x130]
     5a4: 1f010800     	fmadd	s0, s0, s1, s2
     5a8: bd0133e0     	str	s0, [sp, #0x130]
     5ac: bd408fe0     	ldr	s0, [sp, #0x8c]
     5b0: bd4067e1     	ldr	s1, [sp, #0x64]
     5b4: bd412fe2     	ldr	s2, [sp, #0x12c]
     5b8: 1f010800     	fmadd	s0, s0, s1, s2
     5bc: bd012fe0     	str	s0, [sp, #0x12c]
     5c0: bd408fe0     	ldr	s0, [sp, #0x8c]
     5c4: bd4063e1     	ldr	s1, [sp, #0x60]
     5c8: bd412be2     	ldr	s2, [sp, #0x128]
     5cc: 1f010800     	fmadd	s0, s0, s1, s2
     5d0: bd012be0     	str	s0, [sp, #0x128]
     5d4: bd408fe0     	ldr	s0, [sp, #0x8c]
     5d8: bd405fe1     	ldr	s1, [sp, #0x5c]
     5dc: bd4127e2     	ldr	s2, [sp, #0x124]
     5e0: 1f010800     	fmadd	s0, s0, s1, s2
     5e4: bd0127e0     	str	s0, [sp, #0x124]
     5e8: bd408be0     	ldr	s0, [sp, #0x88]
     5ec: bd407be1     	ldr	s1, [sp, #0x78]
     5f0: bd4123e2     	ldr	s2, [sp, #0x120]
     5f4: 1f010800     	fmadd	s0, s0, s1, s2
     5f8: bd0123e0     	str	s0, [sp, #0x120]
     5fc: bd408be0     	ldr	s0, [sp, #0x88]
     600: bd4077e1     	ldr	s1, [sp, #0x74]
     604: bd411fe2     	ldr	s2, [sp, #0x11c]
     608: 1f010800     	fmadd	s0, s0, s1, s2
     60c: bd011fe0     	str	s0, [sp, #0x11c]
     610: bd408be0     	ldr	s0, [sp, #0x88]
     614: bd4073e1     	ldr	s1, [sp, #0x70]
     618: bd411be2     	ldr	s2, [sp, #0x118]
     61c: 1f010800     	fmadd	s0, s0, s1, s2
     620: bd011be0     	str	s0, [sp, #0x118]
     624: bd408be0     	ldr	s0, [sp, #0x88]
     628: bd406fe1     	ldr	s1, [sp, #0x6c]
     62c: bd4117e2     	ldr	s2, [sp, #0x114]
     630: 1f010800     	fmadd	s0, s0, s1, s2
     634: bd0117e0     	str	s0, [sp, #0x114]
     638: bd408be0     	ldr	s0, [sp, #0x88]
     63c: bd406be1     	ldr	s1, [sp, #0x68]
     640: bd4113e2     	ldr	s2, [sp, #0x110]
     644: 1f010800     	fmadd	s0, s0, s1, s2
     648: bd0113e0     	str	s0, [sp, #0x110]
     64c: bd408be0     	ldr	s0, [sp, #0x88]
     650: bd4067e1     	ldr	s1, [sp, #0x64]
     654: bd410fe2     	ldr	s2, [sp, #0x10c]
     658: 1f010800     	fmadd	s0, s0, s1, s2
     65c: bd010fe0     	str	s0, [sp, #0x10c]
     660: bd408be0     	ldr	s0, [sp, #0x88]
     664: bd4063e1     	ldr	s1, [sp, #0x60]
     668: bd410be2     	ldr	s2, [sp, #0x108]
     66c: 1f010800     	fmadd	s0, s0, s1, s2
     670: bd010be0     	str	s0, [sp, #0x108]
     674: bd408be0     	ldr	s0, [sp, #0x88]
     678: bd405fe1     	ldr	s1, [sp, #0x5c]
     67c: bd4107e2     	ldr	s2, [sp, #0x104]
     680: 1f010800     	fmadd	s0, s0, s1, s2
     684: bd0107e0     	str	s0, [sp, #0x104]
     688: bd4087e0     	ldr	s0, [sp, #0x84]
     68c: bd407be1     	ldr	s1, [sp, #0x78]
     690: bd4103e2     	ldr	s2, [sp, #0x100]
     694: 1f010800     	fmadd	s0, s0, s1, s2
     698: bd0103e0     	str	s0, [sp, #0x100]
     69c: bd4087e0     	ldr	s0, [sp, #0x84]
     6a0: bd4077e1     	ldr	s1, [sp, #0x74]
     6a4: bd40ffe2     	ldr	s2, [sp, #0xfc]
     6a8: 1f010800     	fmadd	s0, s0, s1, s2
     6ac: bd00ffe0     	str	s0, [sp, #0xfc]
     6b0: bd4087e0     	ldr	s0, [sp, #0x84]
     6b4: bd4073e1     	ldr	s1, [sp, #0x70]
     6b8: bd40fbe2     	ldr	s2, [sp, #0xf8]
     6bc: 1f010800     	fmadd	s0, s0, s1, s2
     6c0: bd00fbe0     	str	s0, [sp, #0xf8]
     6c4: bd4087e0     	ldr	s0, [sp, #0x84]
     6c8: bd406fe1     	ldr	s1, [sp, #0x6c]
     6cc: bd40f7e2     	ldr	s2, [sp, #0xf4]
     6d0: 1f010800     	fmadd	s0, s0, s1, s2
     6d4: bd00f7e0     	str	s0, [sp, #0xf4]
     6d8: bd4087e0     	ldr	s0, [sp, #0x84]
     6dc: bd406be1     	ldr	s1, [sp, #0x68]
     6e0: bd40f3e2     	ldr	s2, [sp, #0xf0]
     6e4: 1f010800     	fmadd	s0, s0, s1, s2
     6e8: bd00f3e0     	str	s0, [sp, #0xf0]
     6ec: bd4087e0     	ldr	s0, [sp, #0x84]
     6f0: bd4067e1     	ldr	s1, [sp, #0x64]
     6f4: bd40efe2     	ldr	s2, [sp, #0xec]
     6f8: 1f010800     	fmadd	s0, s0, s1, s2
     6fc: bd00efe0     	str	s0, [sp, #0xec]
     700: bd4087e0     	ldr	s0, [sp, #0x84]
     704: bd4063e1     	ldr	s1, [sp, #0x60]
     708: bd40ebe2     	ldr	s2, [sp, #0xe8]
     70c: 1f010800     	fmadd	s0, s0, s1, s2
     710: bd00ebe0     	str	s0, [sp, #0xe8]
     714: bd4087e0     	ldr	s0, [sp, #0x84]
     718: bd405fe1     	ldr	s1, [sp, #0x5c]
     71c: bd40e7e2     	ldr	s2, [sp, #0xe4]
     720: 1f010800     	fmadd	s0, s0, s1, s2
     724: bd00e7e0     	str	s0, [sp, #0xe4]
     728: bd4083e0     	ldr	s0, [sp, #0x80]
     72c: bd407be1     	ldr	s1, [sp, #0x78]
     730: bd40e3e2     	ldr	s2, [sp, #0xe0]
     734: 1f010800     	fmadd	s0, s0, s1, s2
     738: bd00e3e0     	str	s0, [sp, #0xe0]
     73c: bd4083e0     	ldr	s0, [sp, #0x80]
     740: bd4077e1     	ldr	s1, [sp, #0x74]
     744: bd40dfe2     	ldr	s2, [sp, #0xdc]
     748: 1f010800     	fmadd	s0, s0, s1, s2
     74c: bd00dfe0     	str	s0, [sp, #0xdc]
     750: bd4083e0     	ldr	s0, [sp, #0x80]
     754: bd4073e1     	ldr	s1, [sp, #0x70]
     758: bd40dbe2     	ldr	s2, [sp, #0xd8]
     75c: 1f010800     	fmadd	s0, s0, s1, s2
     760: bd00dbe0     	str	s0, [sp, #0xd8]
     764: bd4083e0     	ldr	s0, [sp, #0x80]
     768: bd406fe1     	ldr	s1, [sp, #0x6c]
     76c: bd40d7e2     	ldr	s2, [sp, #0xd4]
     770: 1f010800     	fmadd	s0, s0, s1, s2
     774: bd00d7e0     	str	s0, [sp, #0xd4]
     778: bd4083e0     	ldr	s0, [sp, #0x80]
     77c: bd406be1     	ldr	s1, [sp, #0x68]
     780: bd40d3e2     	ldr	s2, [sp, #0xd0]
     784: 1f010800     	fmadd	s0, s0, s1, s2
     788: bd00d3e0     	str	s0, [sp, #0xd0]
     78c: bd4083e0     	ldr	s0, [sp, #0x80]
     790: bd4067e1     	ldr	s1, [sp, #0x64]
     794: bd40cfe2     	ldr	s2, [sp, #0xcc]
     798: 1f010800     	fmadd	s0, s0, s1, s2
     79c: bd00cfe0     	str	s0, [sp, #0xcc]
     7a0: bd4083e0     	ldr	s0, [sp, #0x80]
     7a4: bd4063e1     	ldr	s1, [sp, #0x60]
     7a8: bd40cbe2     	ldr	s2, [sp, #0xc8]
     7ac: 1f010800     	fmadd	s0, s0, s1, s2
     7b0: bd00cbe0     	str	s0, [sp, #0xc8]
     7b4: bd4083e0     	ldr	s0, [sp, #0x80]
     7b8: bd405fe1     	ldr	s1, [sp, #0x5c]
     7bc: bd40c7e2     	ldr	s2, [sp, #0xc4]
     7c0: 1f010800     	fmadd	s0, s0, s1, s2
     7c4: bd00c7e0     	str	s0, [sp, #0xc4]
     7c8: bd407fe0     	ldr	s0, [sp, #0x7c]
     7cc: bd407be1     	ldr	s1, [sp, #0x78]
     7d0: bd40c3e2     	ldr	s2, [sp, #0xc0]
     7d4: 1f010800     	fmadd	s0, s0, s1, s2
     7d8: bd00c3e0     	str	s0, [sp, #0xc0]
     7dc: bd407fe0     	ldr	s0, [sp, #0x7c]
     7e0: bd4077e1     	ldr	s1, [sp, #0x74]
     7e4: bd40bfe2     	ldr	s2, [sp, #0xbc]
     7e8: 1f010800     	fmadd	s0, s0, s1, s2
     7ec: bd00bfe0     	str	s0, [sp, #0xbc]
     7f0: bd407fe0     	ldr	s0, [sp, #0x7c]
     7f4: bd4073e1     	ldr	s1, [sp, #0x70]
     7f8: bd40bbe2     	ldr	s2, [sp, #0xb8]
     7fc: 1f010800     	fmadd	s0, s0, s1, s2
     800: bd00bbe0     	str	s0, [sp, #0xb8]
     804: bd407fe0     	ldr	s0, [sp, #0x7c]
     808: bd406fe1     	ldr	s1, [sp, #0x6c]
     80c: bd40b7e2     	ldr	s2, [sp, #0xb4]
     810: 1f010800     	fmadd	s0, s0, s1, s2
     814: bd00b7e0     	str	s0, [sp, #0xb4]
     818: bd407fe0     	ldr	s0, [sp, #0x7c]
     81c: bd406be1     	ldr	s1, [sp, #0x68]
     820: bd40b3e2     	ldr	s2, [sp, #0xb0]
     824: 1f010800     	fmadd	s0, s0, s1, s2
     828: bd00b3e0     	str	s0, [sp, #0xb0]
     82c: bd407fe0     	ldr	s0, [sp, #0x7c]
     830: bd4067e1     	ldr	s1, [sp, #0x64]
     834: bd40afe2     	ldr	s2, [sp, #0xac]
     838: 1f010800     	fmadd	s0, s0, s1, s2
     83c: bd00afe0     	str	s0, [sp, #0xac]
     840: bd407fe0     	ldr	s0, [sp, #0x7c]
     844: bd4063e1     	ldr	s1, [sp, #0x60]
     848: bd40abe2     	ldr	s2, [sp, #0xa8]
     84c: 1f010800     	fmadd	s0, s0, s1, s2
     850: bd00abe0     	str	s0, [sp, #0xa8]
     854: bd407fe0     	ldr	s0, [sp, #0x7c]
     858: bd405fe1     	ldr	s1, [sp, #0x5c]
     85c: bd40a7e2     	ldr	s2, [sp, #0xa4]
     860: 1f010800     	fmadd	s0, s0, s1, s2
     864: bd00a7e0     	str	s0, [sp, #0xa4]
     868: 14000001     	b	0x86c <sgemm_tile_8x8_varK_full_cleanup+0x86c>
     86c: b9409fe8     	ldr	w8, [sp, #0x9c]
     870: 11000508     	add	w8, w8, #0x1
     874: b9009fe8     	str	w8, [sp, #0x9c]
     878: 17fffe37     	b	0x154 <sgemm_tile_8x8_varK_full_cleanup+0x154>
     87c: 14000001     	b	0x880 <sgemm_tile_8x8_varK_full_cleanup+0x880>
     880: b940a3e8     	ldr	w8, [sp, #0xa0]
     884: 11001108     	add	w8, w8, #0x4
     888: b900a3e8     	str	w8, [sp, #0xa0]
     88c: 17fffe2a     	b	0x134 <sgemm_tile_8x8_varK_full_cleanup+0x134>
     890: 14000001     	b	0x894 <sgemm_tile_8x8_varK_full_cleanup+0x894>
     894: b940a3e8     	ldr	w8, [sp, #0xa0]
     898: b941c7e9     	ldr	w9, [sp, #0x1c4]
     89c: 6b090108     	subs	w8, w8, w9
     8a0: 5400350a     	b.ge	0xf40 <sgemm_tile_8x8_varK_full_cleanup+0xf40>
     8a4: 14000001     	b	0x8a8 <sgemm_tile_8x8_varK_full_cleanup+0x8a8>
     8a8: f94007e8     	ldr	x8, [sp, #0x8]
     8ac: f9400909     	ldr	x9, [x8, #0x10]
     8b0: b940a3ea     	ldr	w10, [sp, #0xa0]
     8b4: 531d714a     	lsl	w10, w10, #3
     8b8: 1100014a     	add	w10, w10, #0x0
     8bc: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     8c0: bd005be0     	str	s0, [sp, #0x58]
     8c4: f9400909     	ldr	x9, [x8, #0x10]
     8c8: b940a3ea     	ldr	w10, [sp, #0xa0]
     8cc: 531d714a     	lsl	w10, w10, #3
     8d0: 1100054a     	add	w10, w10, #0x1
     8d4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     8d8: bd0057e0     	str	s0, [sp, #0x54]
     8dc: f9400909     	ldr	x9, [x8, #0x10]
     8e0: b940a3ea     	ldr	w10, [sp, #0xa0]
     8e4: 531d714a     	lsl	w10, w10, #3
     8e8: 1100094a     	add	w10, w10, #0x2
     8ec: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     8f0: bd0053e0     	str	s0, [sp, #0x50]
     8f4: f9400909     	ldr	x9, [x8, #0x10]
     8f8: b940a3ea     	ldr	w10, [sp, #0xa0]
     8fc: 531d714a     	lsl	w10, w10, #3
     900: 11000d4a     	add	w10, w10, #0x3
     904: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     908: bd004fe0     	str	s0, [sp, #0x4c]
     90c: f9400909     	ldr	x9, [x8, #0x10]
     910: b940a3ea     	ldr	w10, [sp, #0xa0]
     914: 531d714a     	lsl	w10, w10, #3
     918: 1100114a     	add	w10, w10, #0x4
     91c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     920: bd004be0     	str	s0, [sp, #0x48]
     924: f9400909     	ldr	x9, [x8, #0x10]
     928: b940a3ea     	ldr	w10, [sp, #0xa0]
     92c: 531d714a     	lsl	w10, w10, #3
     930: 1100154a     	add	w10, w10, #0x5
     934: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     938: bd0047e0     	str	s0, [sp, #0x44]
     93c: f9400909     	ldr	x9, [x8, #0x10]
     940: b940a3ea     	ldr	w10, [sp, #0xa0]
     944: 531d714a     	lsl	w10, w10, #3
     948: 1100194a     	add	w10, w10, #0x6
     94c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     950: bd0043e0     	str	s0, [sp, #0x40]
     954: f9400909     	ldr	x9, [x8, #0x10]
     958: b940a3ea     	ldr	w10, [sp, #0xa0]
     95c: 531d714a     	lsl	w10, w10, #3
     960: 11001d4a     	add	w10, w10, #0x7
     964: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     968: bd003fe0     	str	s0, [sp, #0x3c]
     96c: f9400509     	ldr	x9, [x8, #0x8]
     970: b940a3ea     	ldr	w10, [sp, #0xa0]
     974: 531d714a     	lsl	w10, w10, #3
     978: 1100014a     	add	w10, w10, #0x0
     97c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     980: bd003be0     	str	s0, [sp, #0x38]
     984: f9400509     	ldr	x9, [x8, #0x8]
     988: b940a3ea     	ldr	w10, [sp, #0xa0]
     98c: 531d714a     	lsl	w10, w10, #3
     990: 1100054a     	add	w10, w10, #0x1
     994: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     998: bd0037e0     	str	s0, [sp, #0x34]
     99c: f9400509     	ldr	x9, [x8, #0x8]
     9a0: b940a3ea     	ldr	w10, [sp, #0xa0]
     9a4: 531d714a     	lsl	w10, w10, #3
     9a8: 1100094a     	add	w10, w10, #0x2
     9ac: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     9b0: bd0033e0     	str	s0, [sp, #0x30]
     9b4: f9400509     	ldr	x9, [x8, #0x8]
     9b8: b940a3ea     	ldr	w10, [sp, #0xa0]
     9bc: 531d714a     	lsl	w10, w10, #3
     9c0: 11000d4a     	add	w10, w10, #0x3
     9c4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     9c8: bd002fe0     	str	s0, [sp, #0x2c]
     9cc: f9400509     	ldr	x9, [x8, #0x8]
     9d0: b940a3ea     	ldr	w10, [sp, #0xa0]
     9d4: 531d714a     	lsl	w10, w10, #3
     9d8: 1100114a     	add	w10, w10, #0x4
     9dc: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     9e0: bd002be0     	str	s0, [sp, #0x28]
     9e4: f9400509     	ldr	x9, [x8, #0x8]
     9e8: b940a3ea     	ldr	w10, [sp, #0xa0]
     9ec: 531d714a     	lsl	w10, w10, #3
     9f0: 1100154a     	add	w10, w10, #0x5
     9f4: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     9f8: bd0027e0     	str	s0, [sp, #0x24]
     9fc: f9400509     	ldr	x9, [x8, #0x8]
     a00: b940a3ea     	ldr	w10, [sp, #0xa0]
     a04: 531d714a     	lsl	w10, w10, #3
     a08: 1100194a     	add	w10, w10, #0x6
     a0c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     a10: bd0023e0     	str	s0, [sp, #0x20]
     a14: f9400508     	ldr	x8, [x8, #0x8]
     a18: b940a3e9     	ldr	w9, [sp, #0xa0]
     a1c: 531d7129     	lsl	w9, w9, #3
     a20: 11001d29     	add	w9, w9, #0x7
     a24: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     a28: bd001fe0     	str	s0, [sp, #0x1c]
     a2c: bd405be0     	ldr	s0, [sp, #0x58]
     a30: bd403be1     	ldr	s1, [sp, #0x38]
     a34: bd41a3e2     	ldr	s2, [sp, #0x1a0]
     a38: 1f010800     	fmadd	s0, s0, s1, s2
     a3c: bd01a3e0     	str	s0, [sp, #0x1a0]
     a40: bd405be0     	ldr	s0, [sp, #0x58]
     a44: bd4037e1     	ldr	s1, [sp, #0x34]
     a48: bd419fe2     	ldr	s2, [sp, #0x19c]
     a4c: 1f010800     	fmadd	s0, s0, s1, s2
     a50: bd019fe0     	str	s0, [sp, #0x19c]
     a54: bd405be0     	ldr	s0, [sp, #0x58]
     a58: bd4033e1     	ldr	s1, [sp, #0x30]
     a5c: bd419be2     	ldr	s2, [sp, #0x198]
     a60: 1f010800     	fmadd	s0, s0, s1, s2
     a64: bd019be0     	str	s0, [sp, #0x198]
     a68: bd405be0     	ldr	s0, [sp, #0x58]
     a6c: bd402fe1     	ldr	s1, [sp, #0x2c]
     a70: bd4197e2     	ldr	s2, [sp, #0x194]
     a74: 1f010800     	fmadd	s0, s0, s1, s2
     a78: bd0197e0     	str	s0, [sp, #0x194]
     a7c: bd405be0     	ldr	s0, [sp, #0x58]
     a80: bd402be1     	ldr	s1, [sp, #0x28]
     a84: bd4193e2     	ldr	s2, [sp, #0x190]
     a88: 1f010800     	fmadd	s0, s0, s1, s2
     a8c: bd0193e0     	str	s0, [sp, #0x190]
     a90: bd405be0     	ldr	s0, [sp, #0x58]
     a94: bd4027e1     	ldr	s1, [sp, #0x24]
     a98: bd418fe2     	ldr	s2, [sp, #0x18c]
     a9c: 1f010800     	fmadd	s0, s0, s1, s2
     aa0: bd018fe0     	str	s0, [sp, #0x18c]
     aa4: bd405be0     	ldr	s0, [sp, #0x58]
     aa8: bd4023e1     	ldr	s1, [sp, #0x20]
     aac: bd418be2     	ldr	s2, [sp, #0x188]
     ab0: 1f010800     	fmadd	s0, s0, s1, s2
     ab4: bd018be0     	str	s0, [sp, #0x188]
     ab8: bd405be0     	ldr	s0, [sp, #0x58]
     abc: bd401fe1     	ldr	s1, [sp, #0x1c]
     ac0: bd4187e2     	ldr	s2, [sp, #0x184]
     ac4: 1f010800     	fmadd	s0, s0, s1, s2
     ac8: bd0187e0     	str	s0, [sp, #0x184]
     acc: bd4057e0     	ldr	s0, [sp, #0x54]
     ad0: bd403be1     	ldr	s1, [sp, #0x38]
     ad4: bd4183e2     	ldr	s2, [sp, #0x180]
     ad8: 1f010800     	fmadd	s0, s0, s1, s2
     adc: bd0183e0     	str	s0, [sp, #0x180]
     ae0: bd4057e0     	ldr	s0, [sp, #0x54]
     ae4: bd4037e1     	ldr	s1, [sp, #0x34]
     ae8: bd417fe2     	ldr	s2, [sp, #0x17c]
     aec: 1f010800     	fmadd	s0, s0, s1, s2
     af0: bd017fe0     	str	s0, [sp, #0x17c]
     af4: bd4057e0     	ldr	s0, [sp, #0x54]
     af8: bd4033e1     	ldr	s1, [sp, #0x30]
     afc: bd417be2     	ldr	s2, [sp, #0x178]
     b00: 1f010800     	fmadd	s0, s0, s1, s2
     b04: bd017be0     	str	s0, [sp, #0x178]
     b08: bd4057e0     	ldr	s0, [sp, #0x54]
     b0c: bd402fe1     	ldr	s1, [sp, #0x2c]
     b10: bd4177e2     	ldr	s2, [sp, #0x174]
     b14: 1f010800     	fmadd	s0, s0, s1, s2
     b18: bd0177e0     	str	s0, [sp, #0x174]
     b1c: bd4057e0     	ldr	s0, [sp, #0x54]
     b20: bd402be1     	ldr	s1, [sp, #0x28]
     b24: bd4173e2     	ldr	s2, [sp, #0x170]
     b28: 1f010800     	fmadd	s0, s0, s1, s2
     b2c: bd0173e0     	str	s0, [sp, #0x170]
     b30: bd4057e0     	ldr	s0, [sp, #0x54]
     b34: bd4027e1     	ldr	s1, [sp, #0x24]
     b38: bd416fe2     	ldr	s2, [sp, #0x16c]
     b3c: 1f010800     	fmadd	s0, s0, s1, s2
     b40: bd016fe0     	str	s0, [sp, #0x16c]
     b44: bd4057e0     	ldr	s0, [sp, #0x54]
     b48: bd4023e1     	ldr	s1, [sp, #0x20]
     b4c: bd416be2     	ldr	s2, [sp, #0x168]
     b50: 1f010800     	fmadd	s0, s0, s1, s2
     b54: bd016be0     	str	s0, [sp, #0x168]
     b58: bd4057e0     	ldr	s0, [sp, #0x54]
     b5c: bd401fe1     	ldr	s1, [sp, #0x1c]
     b60: bd4167e2     	ldr	s2, [sp, #0x164]
     b64: 1f010800     	fmadd	s0, s0, s1, s2
     b68: bd0167e0     	str	s0, [sp, #0x164]
     b6c: bd4053e0     	ldr	s0, [sp, #0x50]
     b70: bd403be1     	ldr	s1, [sp, #0x38]
     b74: bd4163e2     	ldr	s2, [sp, #0x160]
     b78: 1f010800     	fmadd	s0, s0, s1, s2
     b7c: bd0163e0     	str	s0, [sp, #0x160]
     b80: bd4053e0     	ldr	s0, [sp, #0x50]
     b84: bd4037e1     	ldr	s1, [sp, #0x34]
     b88: bd415fe2     	ldr	s2, [sp, #0x15c]
     b8c: 1f010800     	fmadd	s0, s0, s1, s2
     b90: bd015fe0     	str	s0, [sp, #0x15c]
     b94: bd4053e0     	ldr	s0, [sp, #0x50]
     b98: bd4033e1     	ldr	s1, [sp, #0x30]
     b9c: bd415be2     	ldr	s2, [sp, #0x158]
     ba0: 1f010800     	fmadd	s0, s0, s1, s2
     ba4: bd015be0     	str	s0, [sp, #0x158]
     ba8: bd4053e0     	ldr	s0, [sp, #0x50]
     bac: bd402fe1     	ldr	s1, [sp, #0x2c]
     bb0: bd4157e2     	ldr	s2, [sp, #0x154]
     bb4: 1f010800     	fmadd	s0, s0, s1, s2
     bb8: bd0157e0     	str	s0, [sp, #0x154]
     bbc: bd4053e0     	ldr	s0, [sp, #0x50]
     bc0: bd402be1     	ldr	s1, [sp, #0x28]
     bc4: bd4153e2     	ldr	s2, [sp, #0x150]
     bc8: 1f010800     	fmadd	s0, s0, s1, s2
     bcc: bd0153e0     	str	s0, [sp, #0x150]
     bd0: bd4053e0     	ldr	s0, [sp, #0x50]
     bd4: bd4027e1     	ldr	s1, [sp, #0x24]
     bd8: bd414fe2     	ldr	s2, [sp, #0x14c]
     bdc: 1f010800     	fmadd	s0, s0, s1, s2
     be0: bd014fe0     	str	s0, [sp, #0x14c]
     be4: bd4053e0     	ldr	s0, [sp, #0x50]
     be8: bd4023e1     	ldr	s1, [sp, #0x20]
     bec: bd414be2     	ldr	s2, [sp, #0x148]
     bf0: 1f010800     	fmadd	s0, s0, s1, s2
     bf4: bd014be0     	str	s0, [sp, #0x148]
     bf8: bd4053e0     	ldr	s0, [sp, #0x50]
     bfc: bd401fe1     	ldr	s1, [sp, #0x1c]
     c00: bd4147e2     	ldr	s2, [sp, #0x144]
     c04: 1f010800     	fmadd	s0, s0, s1, s2
     c08: bd0147e0     	str	s0, [sp, #0x144]
     c0c: bd404fe0     	ldr	s0, [sp, #0x4c]
     c10: bd403be1     	ldr	s1, [sp, #0x38]
     c14: bd4143e2     	ldr	s2, [sp, #0x140]
     c18: 1f010800     	fmadd	s0, s0, s1, s2
     c1c: bd0143e0     	str	s0, [sp, #0x140]
     c20: bd404fe0     	ldr	s0, [sp, #0x4c]
     c24: bd4037e1     	ldr	s1, [sp, #0x34]
     c28: bd413fe2     	ldr	s2, [sp, #0x13c]
     c2c: 1f010800     	fmadd	s0, s0, s1, s2
     c30: bd013fe0     	str	s0, [sp, #0x13c]
     c34: bd404fe0     	ldr	s0, [sp, #0x4c]
     c38: bd4033e1     	ldr	s1, [sp, #0x30]
     c3c: bd413be2     	ldr	s2, [sp, #0x138]
     c40: 1f010800     	fmadd	s0, s0, s1, s2
     c44: bd013be0     	str	s0, [sp, #0x138]
     c48: bd404fe0     	ldr	s0, [sp, #0x4c]
     c4c: bd402fe1     	ldr	s1, [sp, #0x2c]
     c50: bd4137e2     	ldr	s2, [sp, #0x134]
     c54: 1f010800     	fmadd	s0, s0, s1, s2
     c58: bd0137e0     	str	s0, [sp, #0x134]
     c5c: bd404fe0     	ldr	s0, [sp, #0x4c]
     c60: bd402be1     	ldr	s1, [sp, #0x28]
     c64: bd4133e2     	ldr	s2, [sp, #0x130]
     c68: 1f010800     	fmadd	s0, s0, s1, s2
     c6c: bd0133e0     	str	s0, [sp, #0x130]
     c70: bd404fe0     	ldr	s0, [sp, #0x4c]
     c74: bd4027e1     	ldr	s1, [sp, #0x24]
     c78: bd412fe2     	ldr	s2, [sp, #0x12c]
     c7c: 1f010800     	fmadd	s0, s0, s1, s2
     c80: bd012fe0     	str	s0, [sp, #0x12c]
     c84: bd404fe0     	ldr	s0, [sp, #0x4c]
     c88: bd4023e1     	ldr	s1, [sp, #0x20]
     c8c: bd412be2     	ldr	s2, [sp, #0x128]
     c90: 1f010800     	fmadd	s0, s0, s1, s2
     c94: bd012be0     	str	s0, [sp, #0x128]
     c98: bd404fe0     	ldr	s0, [sp, #0x4c]
     c9c: bd401fe1     	ldr	s1, [sp, #0x1c]
     ca0: bd4127e2     	ldr	s2, [sp, #0x124]
     ca4: 1f010800     	fmadd	s0, s0, s1, s2
     ca8: bd0127e0     	str	s0, [sp, #0x124]
     cac: bd404be0     	ldr	s0, [sp, #0x48]
     cb0: bd403be1     	ldr	s1, [sp, #0x38]
     cb4: bd4123e2     	ldr	s2, [sp, #0x120]
     cb8: 1f010800     	fmadd	s0, s0, s1, s2
     cbc: bd0123e0     	str	s0, [sp, #0x120]
     cc0: bd404be0     	ldr	s0, [sp, #0x48]
     cc4: bd4037e1     	ldr	s1, [sp, #0x34]
     cc8: bd411fe2     	ldr	s2, [sp, #0x11c]
     ccc: 1f010800     	fmadd	s0, s0, s1, s2
     cd0: bd011fe0     	str	s0, [sp, #0x11c]
     cd4: bd404be0     	ldr	s0, [sp, #0x48]
     cd8: bd4033e1     	ldr	s1, [sp, #0x30]
     cdc: bd411be2     	ldr	s2, [sp, #0x118]
     ce0: 1f010800     	fmadd	s0, s0, s1, s2
     ce4: bd011be0     	str	s0, [sp, #0x118]
     ce8: bd404be0     	ldr	s0, [sp, #0x48]
     cec: bd402fe1     	ldr	s1, [sp, #0x2c]
     cf0: bd4117e2     	ldr	s2, [sp, #0x114]
     cf4: 1f010800     	fmadd	s0, s0, s1, s2
     cf8: bd0117e0     	str	s0, [sp, #0x114]
     cfc: bd404be0     	ldr	s0, [sp, #0x48]
     d00: bd402be1     	ldr	s1, [sp, #0x28]
     d04: bd4113e2     	ldr	s2, [sp, #0x110]
     d08: 1f010800     	fmadd	s0, s0, s1, s2
     d0c: bd0113e0     	str	s0, [sp, #0x110]
     d10: bd404be0     	ldr	s0, [sp, #0x48]
     d14: bd4027e1     	ldr	s1, [sp, #0x24]
     d18: bd410fe2     	ldr	s2, [sp, #0x10c]
     d1c: 1f010800     	fmadd	s0, s0, s1, s2
     d20: bd010fe0     	str	s0, [sp, #0x10c]
     d24: bd404be0     	ldr	s0, [sp, #0x48]
     d28: bd4023e1     	ldr	s1, [sp, #0x20]
     d2c: bd410be2     	ldr	s2, [sp, #0x108]
     d30: 1f010800     	fmadd	s0, s0, s1, s2
     d34: bd010be0     	str	s0, [sp, #0x108]
     d38: bd404be0     	ldr	s0, [sp, #0x48]
     d3c: bd401fe1     	ldr	s1, [sp, #0x1c]
     d40: bd4107e2     	ldr	s2, [sp, #0x104]
     d44: 1f010800     	fmadd	s0, s0, s1, s2
     d48: bd0107e0     	str	s0, [sp, #0x104]
     d4c: bd4047e0     	ldr	s0, [sp, #0x44]
     d50: bd403be1     	ldr	s1, [sp, #0x38]
     d54: bd4103e2     	ldr	s2, [sp, #0x100]
     d58: 1f010800     	fmadd	s0, s0, s1, s2
     d5c: bd0103e0     	str	s0, [sp, #0x100]
     d60: bd4047e0     	ldr	s0, [sp, #0x44]
     d64: bd4037e1     	ldr	s1, [sp, #0x34]
     d68: bd40ffe2     	ldr	s2, [sp, #0xfc]
     d6c: 1f010800     	fmadd	s0, s0, s1, s2
     d70: bd00ffe0     	str	s0, [sp, #0xfc]
     d74: bd4047e0     	ldr	s0, [sp, #0x44]
     d78: bd4033e1     	ldr	s1, [sp, #0x30]
     d7c: bd40fbe2     	ldr	s2, [sp, #0xf8]
     d80: 1f010800     	fmadd	s0, s0, s1, s2
     d84: bd00fbe0     	str	s0, [sp, #0xf8]
     d88: bd4047e0     	ldr	s0, [sp, #0x44]
     d8c: bd402fe1     	ldr	s1, [sp, #0x2c]
     d90: bd40f7e2     	ldr	s2, [sp, #0xf4]
     d94: 1f010800     	fmadd	s0, s0, s1, s2
     d98: bd00f7e0     	str	s0, [sp, #0xf4]
     d9c: bd4047e0     	ldr	s0, [sp, #0x44]
     da0: bd402be1     	ldr	s1, [sp, #0x28]
     da4: bd40f3e2     	ldr	s2, [sp, #0xf0]
     da8: 1f010800     	fmadd	s0, s0, s1, s2
     dac: bd00f3e0     	str	s0, [sp, #0xf0]
     db0: bd4047e0     	ldr	s0, [sp, #0x44]
     db4: bd4027e1     	ldr	s1, [sp, #0x24]
     db8: bd40efe2     	ldr	s2, [sp, #0xec]
     dbc: 1f010800     	fmadd	s0, s0, s1, s2
     dc0: bd00efe0     	str	s0, [sp, #0xec]
     dc4: bd4047e0     	ldr	s0, [sp, #0x44]
     dc8: bd4023e1     	ldr	s1, [sp, #0x20]
     dcc: bd40ebe2     	ldr	s2, [sp, #0xe8]
     dd0: 1f010800     	fmadd	s0, s0, s1, s2
     dd4: bd00ebe0     	str	s0, [sp, #0xe8]
     dd8: bd4047e0     	ldr	s0, [sp, #0x44]
     ddc: bd401fe1     	ldr	s1, [sp, #0x1c]
     de0: bd40e7e2     	ldr	s2, [sp, #0xe4]
     de4: 1f010800     	fmadd	s0, s0, s1, s2
     de8: bd00e7e0     	str	s0, [sp, #0xe4]
     dec: bd4043e0     	ldr	s0, [sp, #0x40]
     df0: bd403be1     	ldr	s1, [sp, #0x38]
     df4: bd40e3e2     	ldr	s2, [sp, #0xe0]
     df8: 1f010800     	fmadd	s0, s0, s1, s2
     dfc: bd00e3e0     	str	s0, [sp, #0xe0]
     e00: bd4043e0     	ldr	s0, [sp, #0x40]
     e04: bd4037e1     	ldr	s1, [sp, #0x34]
     e08: bd40dfe2     	ldr	s2, [sp, #0xdc]
     e0c: 1f010800     	fmadd	s0, s0, s1, s2
     e10: bd00dfe0     	str	s0, [sp, #0xdc]
     e14: bd4043e0     	ldr	s0, [sp, #0x40]
     e18: bd4033e1     	ldr	s1, [sp, #0x30]
     e1c: bd40dbe2     	ldr	s2, [sp, #0xd8]
     e20: 1f010800     	fmadd	s0, s0, s1, s2
     e24: bd00dbe0     	str	s0, [sp, #0xd8]
     e28: bd4043e0     	ldr	s0, [sp, #0x40]
     e2c: bd402fe1     	ldr	s1, [sp, #0x2c]
     e30: bd40d7e2     	ldr	s2, [sp, #0xd4]
     e34: 1f010800     	fmadd	s0, s0, s1, s2
     e38: bd00d7e0     	str	s0, [sp, #0xd4]
     e3c: bd4043e0     	ldr	s0, [sp, #0x40]
     e40: bd402be1     	ldr	s1, [sp, #0x28]
     e44: bd40d3e2     	ldr	s2, [sp, #0xd0]
     e48: 1f010800     	fmadd	s0, s0, s1, s2
     e4c: bd00d3e0     	str	s0, [sp, #0xd0]
     e50: bd4043e0     	ldr	s0, [sp, #0x40]
     e54: bd4027e1     	ldr	s1, [sp, #0x24]
     e58: bd40cfe2     	ldr	s2, [sp, #0xcc]
     e5c: 1f010800     	fmadd	s0, s0, s1, s2
     e60: bd00cfe0     	str	s0, [sp, #0xcc]
     e64: bd4043e0     	ldr	s0, [sp, #0x40]
     e68: bd4023e1     	ldr	s1, [sp, #0x20]
     e6c: bd40cbe2     	ldr	s2, [sp, #0xc8]
     e70: 1f010800     	fmadd	s0, s0, s1, s2
     e74: bd00cbe0     	str	s0, [sp, #0xc8]
     e78: bd4043e0     	ldr	s0, [sp, #0x40]
     e7c: bd401fe1     	ldr	s1, [sp, #0x1c]
     e80: bd40c7e2     	ldr	s2, [sp, #0xc4]
     e84: 1f010800     	fmadd	s0, s0, s1, s2
     e88: bd00c7e0     	str	s0, [sp, #0xc4]
     e8c: bd403fe0     	ldr	s0, [sp, #0x3c]
     e90: bd403be1     	ldr	s1, [sp, #0x38]
     e94: bd40c3e2     	ldr	s2, [sp, #0xc0]
     e98: 1f010800     	fmadd	s0, s0, s1, s2
     e9c: bd00c3e0     	str	s0, [sp, #0xc0]
     ea0: bd403fe0     	ldr	s0, [sp, #0x3c]
     ea4: bd4037e1     	ldr	s1, [sp, #0x34]
     ea8: bd40bfe2     	ldr	s2, [sp, #0xbc]
     eac: 1f010800     	fmadd	s0, s0, s1, s2
     eb0: bd00bfe0     	str	s0, [sp, #0xbc]
     eb4: bd403fe0     	ldr	s0, [sp, #0x3c]
     eb8: bd4033e1     	ldr	s1, [sp, #0x30]
     ebc: bd40bbe2     	ldr	s2, [sp, #0xb8]
     ec0: 1f010800     	fmadd	s0, s0, s1, s2
     ec4: bd00bbe0     	str	s0, [sp, #0xb8]
     ec8: bd403fe0     	ldr	s0, [sp, #0x3c]
     ecc: bd402fe1     	ldr	s1, [sp, #0x2c]
     ed0: bd40b7e2     	ldr	s2, [sp, #0xb4]
     ed4: 1f010800     	fmadd	s0, s0, s1, s2
     ed8: bd00b7e0     	str	s0, [sp, #0xb4]
     edc: bd403fe0     	ldr	s0, [sp, #0x3c]
     ee0: bd402be1     	ldr	s1, [sp, #0x28]
     ee4: bd40b3e2     	ldr	s2, [sp, #0xb0]
     ee8: 1f010800     	fmadd	s0, s0, s1, s2
     eec: bd00b3e0     	str	s0, [sp, #0xb0]
     ef0: bd403fe0     	ldr	s0, [sp, #0x3c]
     ef4: bd4027e1     	ldr	s1, [sp, #0x24]
     ef8: bd40afe2     	ldr	s2, [sp, #0xac]
     efc: 1f010800     	fmadd	s0, s0, s1, s2
     f00: bd00afe0     	str	s0, [sp, #0xac]
     f04: bd403fe0     	ldr	s0, [sp, #0x3c]
     f08: bd4023e1     	ldr	s1, [sp, #0x20]
     f0c: bd40abe2     	ldr	s2, [sp, #0xa8]
     f10: 1f010800     	fmadd	s0, s0, s1, s2
     f14: bd00abe0     	str	s0, [sp, #0xa8]
     f18: bd403fe0     	ldr	s0, [sp, #0x3c]
     f1c: bd401fe1     	ldr	s1, [sp, #0x1c]
     f20: bd40a7e2     	ldr	s2, [sp, #0xa4]
     f24: 1f010800     	fmadd	s0, s0, s1, s2
     f28: bd00a7e0     	str	s0, [sp, #0xa4]
     f2c: 14000001     	b	0xf30 <sgemm_tile_8x8_varK_full_cleanup+0xf30>
     f30: b940a3e8     	ldr	w8, [sp, #0xa0]
     f34: 11000508     	add	w8, w8, #0x1
     f38: b900a3e8     	str	w8, [sp, #0xa0]
     f3c: 17fffe56     	b	0x894 <sgemm_tile_8x8_varK_full_cleanup+0x894>
     f40: b9001bff     	str	wzr, [sp, #0x18]
     f44: 14000001     	b	0xf48 <sgemm_tile_8x8_varK_full_cleanup+0xf48>
     f48: b9401be8     	ldr	w8, [sp, #0x18]
     f4c: b941cfe9     	ldr	w9, [sp, #0x1cc]
     f50: 6b090108     	subs	w8, w8, w9
     f54: 5400040a     	b.ge	0xfd4 <sgemm_tile_8x8_varK_full_cleanup+0xfd4>
     f58: 14000001     	b	0xf5c <sgemm_tile_8x8_varK_full_cleanup+0xf5c>
     f5c: b90017ff     	str	wzr, [sp, #0x14]
     f60: 14000001     	b	0xf64 <sgemm_tile_8x8_varK_full_cleanup+0xf64>
     f64: b94017e8     	ldr	w8, [sp, #0x14]
     f68: b941cbe9     	ldr	w9, [sp, #0x1c8]
     f6c: 6b090108     	subs	w8, w8, w9
     f70: 5400028a     	b.ge	0xfc0 <sgemm_tile_8x8_varK_full_cleanup+0xfc0>
     f74: 14000001     	b	0xf78 <sgemm_tile_8x8_varK_full_cleanup+0xf78>
     f78: f94007e8     	ldr	x8, [sp, #0x8]
     f7c: f9400109     	ldr	x9, [x8]
     f80: b9401beb     	ldr	w11, [sp, #0x18]
     f84: b94017ea     	ldr	w10, [sp, #0x14]
     f88: 0b0b0d4a     	add	w10, w10, w11, lsl #3
     f8c: bc6ad920     	ldr	s0, [x9, w10, sxtw #2]
     f90: f9400108     	ldr	x8, [x8]
     f94: b9401be9     	ldr	w9, [sp, #0x18]
     f98: b941a7ea     	ldr	w10, [sp, #0x1a4]
     f9c: 1b0a7d29     	mul	w9, w9, w10
     fa0: b94017ea     	ldr	w10, [sp, #0x14]
     fa4: 0b0a0129     	add	w9, w9, w10
     fa8: bc29d900     	str	s0, [x8, w9, sxtw #2]
     fac: 14000001     	b	0xfb0 <sgemm_tile_8x8_varK_full_cleanup+0xfb0>
     fb0: b94017e8     	ldr	w8, [sp, #0x14]
     fb4: 11000508     	add	w8, w8, #0x1
     fb8: b90017e8     	str	w8, [sp, #0x14]
     fbc: 17ffffea     	b	0xf64 <sgemm_tile_8x8_varK_full_cleanup+0xf64>
     fc0: 14000001     	b	0xfc4 <sgemm_tile_8x8_varK_full_cleanup+0xfc4>
     fc4: b9401be8     	ldr	w8, [sp, #0x18]
     fc8: 11000508     	add	w8, w8, #0x1
     fcc: b9001be8     	str	w8, [sp, #0x18]
     fd0: 17ffffde     	b	0xf48 <sgemm_tile_8x8_varK_full_cleanup+0xf48>
     fd4: f940ebfd     	ldr	x29, [sp, #0x1d0]
     fd8: 910783ff     	add	sp, sp, #0x1e0
     fdc: d65f03c0     	ret
