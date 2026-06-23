
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tcopy_16>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400290b     	b.lt	0x524 <sgemm_tcopy_16+0x524>
       8: 93407c49     	sxtw	x9, w2
       c: aa1f03eb     	mov	x11, xzr
      10: 7100201f     	cmp	w0, #0x8
      14: 2a0003ea     	mov	w10, w0
      18: d37ef528     	lsl	x8, x9, #2
      1c: 54000243     	b.lo	0x64 <sgemm_tcopy_16+0x64>
      20: 7100045f     	cmp	w2, #0x1
      24: 54000201     	b.ne	0x64 <sgemm_tcopy_16+0x64>
      28: cb01006c     	sub	x12, x3, x1
      2c: f100819f     	cmp	x12, #0x20
      30: 540001a3     	b.lo	0x64 <sgemm_tcopy_16+0x64>
      34: 927d6d4b     	and	x11, x10, #0x7ffffff8
      38: 9100402c     	add	x12, x1, #0x10
      3c: 9100406d     	add	x13, x3, #0x10
      40: aa0b03ee     	mov	x14, x11
      44: ad7f8580     	ldp	q0, q1, [x12, #-0x10]
      48: f10021ce     	subs	x14, x14, #0x8
      4c: 9100818c     	add	x12, x12, #0x20
      50: ad3f85a0     	stp	q0, q1, [x13, #-0x10]
      54: 910081ad     	add	x13, x13, #0x20
      58: 54ffff61     	b.ne	0x44 <sgemm_tcopy_16+0x44>
      5c: eb0a017f     	cmp	x11, x10
      60: 54000140     	b.eq	0x88 <sgemm_tcopy_16+0x88>
      64: 9b297d6d     	smull	x13, w11, w9
      68: 8b0b086c     	add	x12, x3, x11, lsl #2
      6c: cb0b014b     	sub	x11, x10, x11
      70: 8b0d082d     	add	x13, x1, x13, lsl #2
      74: bd4001a0     	ldr	s0, [x13]
      78: f100056b     	subs	x11, x11, #0x1
      7c: 8b0801ad     	add	x13, x13, x8
      80: bc004580     	str	s0, [x12], #0x4
      84: 54ffff81     	b.ne	0x74 <sgemm_tcopy_16+0x74>
      88: 71002c1f     	cmp	w0, #0xb
      8c: 7a418840     	ccmp	w2, #0x1, #0x0, hi
      90: 1a9f17eb     	cset	w11, eq
      94: 540000e1     	b.ne	0xb0 <sgemm_tcopy_16+0xb0>
      98: d37ef54c     	lsl	x12, x10, #2
      9c: 8b03018e     	add	x14, x12, x3
      a0: cb0101cc     	sub	x12, x14, x1
      a4: d100118c     	sub	x12, x12, #0x4
      a8: f100819f     	cmp	x12, #0x20
      ac: 540023e2     	b.hs	0x528 <sgemm_tcopy_16+0x528>
      b0: aa1f03ec     	mov	x12, xzr
      b4: 9b297d8d     	smull	x13, w12, w9
      b8: d37ef58e     	lsl	x14, x12, #2
      bc: cb0c014c     	sub	x12, x10, x12
      c0: 8b0a09ce     	add	x14, x14, x10, lsl #2
      c4: 8b0d082f     	add	x15, x1, x13, lsl #2
      c8: 8b0e006d     	add	x13, x3, x14
      cc: 910011ee     	add	x14, x15, #0x4
      d0: bd4001c0     	ldr	s0, [x14]
      d4: f100058c     	subs	x12, x12, #0x1
      d8: 8b0801ce     	add	x14, x14, x8
      dc: bc0045a0     	str	s0, [x13], #0x4
      e0: 54ffff81     	b.ne	0xd0 <sgemm_tcopy_16+0xd0>
      e4: d37df14c     	lsl	x12, x10, #3
      e8: 340000cb     	cbz	w11, 0x100 <sgemm_tcopy_16+0x100>
      ec: 8b03018f     	add	x15, x12, x3
      f0: cb0101ed     	sub	x13, x15, x1
      f4: d10021ad     	sub	x13, x13, #0x8
      f8: f10081bf     	cmp	x13, #0x20
      fc: 54002302     	b.hs	0x55c <sgemm_tcopy_16+0x55c>
     100: aa1f03ed     	mov	x13, xzr
     104: 9b297dae     	smull	x14, w13, w9
     108: 8b0d098c     	add	x12, x12, x13, lsl #2
     10c: cb0d014d     	sub	x13, x10, x13
     110: 8b0c006c     	add	x12, x3, x12
     114: 8b0e082e     	add	x14, x1, x14, lsl #2
     118: 910021ce     	add	x14, x14, #0x8
     11c: bd4001c0     	ldr	s0, [x14]
     120: f10005ad     	subs	x13, x13, #0x1
     124: 8b0801ce     	add	x14, x14, x8
     128: bc004580     	str	s0, [x12], #0x4
     12c: 54ffff81     	b.ne	0x11c <sgemm_tcopy_16+0x11c>
     130: 8b0a054c     	add	x12, x10, x10, lsl #1
     134: d37ef58d     	lsl	x13, x12, #2
     138: 340000cb     	cbz	w11, 0x150 <sgemm_tcopy_16+0x150>
     13c: 8b0301b0     	add	x16, x13, x3
     140: cb01020e     	sub	x14, x16, x1
     144: d10031ce     	sub	x14, x14, #0xc
     148: f10081df     	cmp	x14, #0x20
     14c: 54002222     	b.hs	0x590 <sgemm_tcopy_16+0x590>
     150: aa1f03ee     	mov	x14, xzr
     154: 9b297dcf     	smull	x15, w14, w9
     158: 8b0e09ad     	add	x13, x13, x14, lsl #2
     15c: cb0e014e     	sub	x14, x10, x14
     160: 8b0d006d     	add	x13, x3, x13
     164: 8b0f082f     	add	x15, x1, x15, lsl #2
     168: 910031ef     	add	x15, x15, #0xc
     16c: bd4001e0     	ldr	s0, [x15]
     170: f10005ce     	subs	x14, x14, #0x1
     174: 8b0801ef     	add	x15, x15, x8
     178: bc0045a0     	str	s0, [x13], #0x4
     17c: 54ffff81     	b.ne	0x16c <sgemm_tcopy_16+0x16c>
     180: d37ced4d     	lsl	x13, x10, #4
     184: 340000cb     	cbz	w11, 0x19c <sgemm_tcopy_16+0x19c>
     188: 8b0301b0     	add	x16, x13, x3
     18c: cb01020e     	sub	x14, x16, x1
     190: d10041ce     	sub	x14, x14, #0x10
     194: f10081df     	cmp	x14, #0x20
     198: 54002162     	b.hs	0x5c4 <sgemm_tcopy_16+0x5c4>
     19c: aa1f03ee     	mov	x14, xzr
     1a0: 9b297dcf     	smull	x15, w14, w9
     1a4: 8b0e09ad     	add	x13, x13, x14, lsl #2
     1a8: cb0e014e     	sub	x14, x10, x14
     1ac: 8b0d006d     	add	x13, x3, x13
     1b0: 8b0f082f     	add	x15, x1, x15, lsl #2
     1b4: 910041ef     	add	x15, x15, #0x10
     1b8: bd4001e0     	ldr	s0, [x15]
     1bc: f10005ce     	subs	x14, x14, #0x1
     1c0: 8b0801ef     	add	x15, x15, x8
     1c4: bc0045a0     	str	s0, [x13], #0x4
     1c8: 54ffff81     	b.ne	0x1b8 <sgemm_tcopy_16+0x1b8>
     1cc: 8b0a094d     	add	x13, x10, x10, lsl #2
     1d0: d37ef5ae     	lsl	x14, x13, #2
     1d4: 340000cb     	cbz	w11, 0x1ec <sgemm_tcopy_16+0x1ec>
     1d8: 8b0301d1     	add	x17, x14, x3
     1dc: cb01022f     	sub	x15, x17, x1
     1e0: d10051ef     	sub	x15, x15, #0x14
     1e4: f10081ff     	cmp	x15, #0x20
     1e8: 54002082     	b.hs	0x5f8 <sgemm_tcopy_16+0x5f8>
     1ec: aa1f03ef     	mov	x15, xzr
     1f0: 9b297df0     	smull	x16, w15, w9
     1f4: 8b0f09ce     	add	x14, x14, x15, lsl #2
     1f8: cb0f014f     	sub	x15, x10, x15
     1fc: 8b0e006e     	add	x14, x3, x14
     200: 8b100830     	add	x16, x1, x16, lsl #2
     204: 91005210     	add	x16, x16, #0x14
     208: bd400200     	ldr	s0, [x16]
     20c: f10005ef     	subs	x15, x15, #0x1
     210: 8b080210     	add	x16, x16, x8
     214: bc0045c0     	str	s0, [x14], #0x4
     218: 54ffff81     	b.ne	0x208 <sgemm_tcopy_16+0x208>
     21c: d37df18e     	lsl	x14, x12, #3
     220: 340000cb     	cbz	w11, 0x238 <sgemm_tcopy_16+0x238>
     224: 8b0301d1     	add	x17, x14, x3
     228: cb01022f     	sub	x15, x17, x1
     22c: d10061ef     	sub	x15, x15, #0x18
     230: f10081ff     	cmp	x15, #0x20
     234: 54001fc2     	b.hs	0x62c <sgemm_tcopy_16+0x62c>
     238: aa1f03ef     	mov	x15, xzr
     23c: 9b297df0     	smull	x16, w15, w9
     240: 8b0f09ce     	add	x14, x14, x15, lsl #2
     244: cb0f014f     	sub	x15, x10, x15
     248: 8b0e006e     	add	x14, x3, x14
     24c: 8b100830     	add	x16, x1, x16, lsl #2
     250: 91006210     	add	x16, x16, #0x18
     254: bd400200     	ldr	s0, [x16]
     258: f10005ef     	subs	x15, x15, #0x1
     25c: 8b080210     	add	x16, x16, x8
     260: bc0045c0     	str	s0, [x14], #0x4
     264: 54ffff81     	b.ne	0x254 <sgemm_tcopy_16+0x254>
     268: d37be94e     	lsl	x14, x10, #5
     26c: cb0a09cf     	sub	x15, x14, x10, lsl #2
     270: 340000cb     	cbz	w11, 0x288 <sgemm_tcopy_16+0x288>
     274: 8b0301f2     	add	x18, x15, x3
     278: cb010250     	sub	x16, x18, x1
     27c: d1007210     	sub	x16, x16, #0x1c
     280: f100821f     	cmp	x16, #0x20
     284: 54001ee2     	b.hs	0x660 <sgemm_tcopy_16+0x660>
     288: aa1f03f0     	mov	x16, xzr
     28c: 9b297e11     	smull	x17, w16, w9
     290: 8b1009ef     	add	x15, x15, x16, lsl #2
     294: cb100150     	sub	x16, x10, x16
     298: 8b0f006f     	add	x15, x3, x15
     29c: 8b110831     	add	x17, x1, x17, lsl #2
     2a0: 91007231     	add	x17, x17, #0x1c
     2a4: bd400220     	ldr	s0, [x17]
     2a8: f1000610     	subs	x16, x16, #0x1
     2ac: 8b080231     	add	x17, x17, x8
     2b0: bc0045e0     	str	s0, [x15], #0x4
     2b4: 54ffff81     	b.ne	0x2a4 <sgemm_tcopy_16+0x2a4>
     2b8: 340000cb     	cbz	w11, 0x2d0 <sgemm_tcopy_16+0x2d0>
     2bc: 8b0301d1     	add	x17, x14, x3
     2c0: cb01022f     	sub	x15, x17, x1
     2c4: d10081ef     	sub	x15, x15, #0x20
     2c8: f10081ff     	cmp	x15, #0x20
     2cc: 54001e42     	b.hs	0x694 <sgemm_tcopy_16+0x694>
     2d0: aa1f03ef     	mov	x15, xzr
     2d4: 9b297df0     	smull	x16, w15, w9
     2d8: 8b0f09ce     	add	x14, x14, x15, lsl #2
     2dc: cb0f014f     	sub	x15, x10, x15
     2e0: 8b0e006e     	add	x14, x3, x14
     2e4: 8b100830     	add	x16, x1, x16, lsl #2
     2e8: 91008210     	add	x16, x16, #0x20
     2ec: bd400200     	ldr	s0, [x16]
     2f0: f10005ef     	subs	x15, x15, #0x1
     2f4: 8b080210     	add	x16, x16, x8
     2f8: bc0045c0     	str	s0, [x14], #0x4
     2fc: 54ffff81     	b.ne	0x2ec <sgemm_tcopy_16+0x2ec>
     300: 8b0a0d4e     	add	x14, x10, x10, lsl #3
     304: d37ef5ce     	lsl	x14, x14, #2
     308: 340000cb     	cbz	w11, 0x320 <sgemm_tcopy_16+0x320>
     30c: 8b0301d1     	add	x17, x14, x3
     310: cb01022f     	sub	x15, x17, x1
     314: d10091ef     	sub	x15, x15, #0x24
     318: f10081ff     	cmp	x15, #0x20
     31c: 54001d62     	b.hs	0x6c8 <sgemm_tcopy_16+0x6c8>
     320: aa1f03ef     	mov	x15, xzr
     324: 9b297df0     	smull	x16, w15, w9
     328: 8b0f09ce     	add	x14, x14, x15, lsl #2
     32c: cb0f014f     	sub	x15, x10, x15
     330: 8b0e006e     	add	x14, x3, x14
     334: 8b100830     	add	x16, x1, x16, lsl #2
     338: 91009210     	add	x16, x16, #0x24
     33c: bd400200     	ldr	s0, [x16]
     340: f10005ef     	subs	x15, x15, #0x1
     344: 8b080210     	add	x16, x16, x8
     348: bc0045c0     	str	s0, [x14], #0x4
     34c: 54ffff81     	b.ne	0x33c <sgemm_tcopy_16+0x33c>
     350: d37df1ad     	lsl	x13, x13, #3
     354: 340000cb     	cbz	w11, 0x36c <sgemm_tcopy_16+0x36c>
     358: 8b0301b0     	add	x16, x13, x3
     35c: cb01020e     	sub	x14, x16, x1
     360: d100a1ce     	sub	x14, x14, #0x28
     364: f10081df     	cmp	x14, #0x20
     368: 54001ca2     	b.hs	0x6fc <sgemm_tcopy_16+0x6fc>
     36c: aa1f03ee     	mov	x14, xzr
     370: 9b297dcf     	smull	x15, w14, w9
     374: 8b0e09ad     	add	x13, x13, x14, lsl #2
     378: cb0e014e     	sub	x14, x10, x14
     37c: 8b0d006d     	add	x13, x3, x13
     380: 8b0f082f     	add	x15, x1, x15, lsl #2
     384: 9100a1ef     	add	x15, x15, #0x28
     388: bd4001e0     	ldr	s0, [x15]
     38c: f10005ce     	subs	x14, x14, #0x1
     390: 8b0801ef     	add	x15, x15, x8
     394: bc0045a0     	str	s0, [x13], #0x4
     398: 54ffff81     	b.ne	0x388 <sgemm_tcopy_16+0x388>
     39c: 5280058d     	mov	w13, #0x2c              // =44
     3a0: 9bad7d4d     	umull	x13, w10, w13
     3a4: 340000cb     	cbz	w11, 0x3bc <sgemm_tcopy_16+0x3bc>
     3a8: 8b0301b0     	add	x16, x13, x3
     3ac: cb01020e     	sub	x14, x16, x1
     3b0: d100b1ce     	sub	x14, x14, #0x2c
     3b4: f10081df     	cmp	x14, #0x20
     3b8: 54001bc2     	b.hs	0x730 <sgemm_tcopy_16+0x730>
     3bc: aa1f03ee     	mov	x14, xzr
     3c0: 9b297dcf     	smull	x15, w14, w9
     3c4: 8b0e09ad     	add	x13, x13, x14, lsl #2
     3c8: cb0e014e     	sub	x14, x10, x14
     3cc: 8b0d006d     	add	x13, x3, x13
     3d0: 8b0f082f     	add	x15, x1, x15, lsl #2
     3d4: 9100b1ef     	add	x15, x15, #0x2c
     3d8: bd4001e0     	ldr	s0, [x15]
     3dc: f10005ce     	subs	x14, x14, #0x1
     3e0: 8b0801ef     	add	x15, x15, x8
     3e4: bc0045a0     	str	s0, [x13], #0x4
     3e8: 54ffff81     	b.ne	0x3d8 <sgemm_tcopy_16+0x3d8>
     3ec: d37ced8c     	lsl	x12, x12, #4
     3f0: 340000cb     	cbz	w11, 0x408 <sgemm_tcopy_16+0x408>
     3f4: 8b03018f     	add	x15, x12, x3
     3f8: cb0101ed     	sub	x13, x15, x1
     3fc: d100c1ad     	sub	x13, x13, #0x30
     400: f10081bf     	cmp	x13, #0x20
     404: 54001b02     	b.hs	0x764 <sgemm_tcopy_16+0x764>
     408: aa1f03ed     	mov	x13, xzr
     40c: 9b297dae     	smull	x14, w13, w9
     410: 8b0d098c     	add	x12, x12, x13, lsl #2
     414: cb0d014d     	sub	x13, x10, x13
     418: 8b0c006c     	add	x12, x3, x12
     41c: 8b0e082e     	add	x14, x1, x14, lsl #2
     420: 9100c1ce     	add	x14, x14, #0x30
     424: bd4001c0     	ldr	s0, [x14]
     428: f10005ad     	subs	x13, x13, #0x1
     42c: 8b0801ce     	add	x14, x14, x8
     430: bc004580     	str	s0, [x12], #0x4
     434: 54ffff81     	b.ne	0x424 <sgemm_tcopy_16+0x424>
     438: 5280068c     	mov	w12, #0x34              // =52
     43c: 9bac7d4c     	umull	x12, w10, w12
     440: 340000cb     	cbz	w11, 0x458 <sgemm_tcopy_16+0x458>
     444: 8b03018f     	add	x15, x12, x3
     448: cb0101ed     	sub	x13, x15, x1
     44c: d100d1ad     	sub	x13, x13, #0x34
     450: f10081bf     	cmp	x13, #0x20
     454: 54001a22     	b.hs	0x798 <sgemm_tcopy_16+0x798>
     458: aa1f03ed     	mov	x13, xzr
     45c: 9b297dae     	smull	x14, w13, w9
     460: 8b0d098c     	add	x12, x12, x13, lsl #2
     464: cb0d014d     	sub	x13, x10, x13
     468: 8b0c006c     	add	x12, x3, x12
     46c: 8b0e082e     	add	x14, x1, x14, lsl #2
     470: 9100d1ce     	add	x14, x14, #0x34
     474: bd4001c0     	ldr	s0, [x14]
     478: f10005ad     	subs	x13, x13, #0x1
     47c: 8b0801ce     	add	x14, x14, x8
     480: bc004580     	str	s0, [x12], #0x4
     484: 54ffff81     	b.ne	0x474 <sgemm_tcopy_16+0x474>
     488: d37ae54c     	lsl	x12, x10, #6
     48c: cb0a0d8d     	sub	x13, x12, x10, lsl #3
     490: 340000cb     	cbz	w11, 0x4a8 <sgemm_tcopy_16+0x4a8>
     494: 8b0301b0     	add	x16, x13, x3
     498: cb01020e     	sub	x14, x16, x1
     49c: d100e1ce     	sub	x14, x14, #0x38
     4a0: f10081df     	cmp	x14, #0x20
     4a4: 54001942     	b.hs	0x7cc <sgemm_tcopy_16+0x7cc>
     4a8: aa1f03ee     	mov	x14, xzr
     4ac: 9b297dcf     	smull	x15, w14, w9
     4b0: 8b0e09ad     	add	x13, x13, x14, lsl #2
     4b4: cb0e014e     	sub	x14, x10, x14
     4b8: 8b0d006d     	add	x13, x3, x13
     4bc: 8b0f082f     	add	x15, x1, x15, lsl #2
     4c0: 9100e1ef     	add	x15, x15, #0x38
     4c4: bd4001e0     	ldr	s0, [x15]
     4c8: f10005ce     	subs	x14, x14, #0x1
     4cc: 8b0801ef     	add	x15, x15, x8
     4d0: bc0045a0     	str	s0, [x13], #0x4
     4d4: 54ffff81     	b.ne	0x4c4 <sgemm_tcopy_16+0x4c4>
     4d8: cb0a098c     	sub	x12, x12, x10, lsl #2
     4dc: 340000cb     	cbz	w11, 0x4f4 <sgemm_tcopy_16+0x4f4>
     4e0: 8b03018e     	add	x14, x12, x3
     4e4: cb0101cb     	sub	x11, x14, x1
     4e8: d100f16b     	sub	x11, x11, #0x3c
     4ec: f100817f     	cmp	x11, #0x20
     4f0: 54001882     	b.hs	0x800 <sgemm_tcopy_16+0x800>
     4f4: aa1f03eb     	mov	x11, xzr
     4f8: 9b297d69     	smull	x9, w11, w9
     4fc: 8b0b098c     	add	x12, x12, x11, lsl #2
     500: cb0b014a     	sub	x10, x10, x11
     504: 8b09082d     	add	x13, x1, x9, lsl #2
     508: 8b0c0069     	add	x9, x3, x12
     50c: 9100f1ab     	add	x11, x13, #0x3c
     510: bd400160     	ldr	s0, [x11]
     514: f100054a     	subs	x10, x10, #0x1
     518: 8b08016b     	add	x11, x11, x8
     51c: bc004520     	str	s0, [x9], #0x4
     520: 54ffff81     	b.ne	0x510 <sgemm_tcopy_16+0x510>
     524: d65f03c0     	ret
     528: 927d6d4c     	and	x12, x10, #0x7ffffff8
     52c: 9100502d     	add	x13, x1, #0x14
     530: 910041ce     	add	x14, x14, #0x10
     534: aa0c03ef     	mov	x15, x12
     538: ad7f85a0     	ldp	q0, q1, [x13, #-0x10]
     53c: f10021ef     	subs	x15, x15, #0x8
     540: 910081ad     	add	x13, x13, #0x20
     544: ad3f85c0     	stp	q0, q1, [x14, #-0x10]
     548: 910081ce     	add	x14, x14, #0x20
     54c: 54ffff61     	b.ne	0x538 <sgemm_tcopy_16+0x538>
     550: eb0a019f     	cmp	x12, x10
     554: 54ffdb01     	b.ne	0xb4 <sgemm_tcopy_16+0xb4>
     558: 17fffee3     	b	0xe4 <sgemm_tcopy_16+0xe4>
     55c: 927d6d4d     	and	x13, x10, #0x7ffffff8
     560: 9100602e     	add	x14, x1, #0x18
     564: 910041ef     	add	x15, x15, #0x10
     568: aa0d03f0     	mov	x16, x13
     56c: ad7f85c0     	ldp	q0, q1, [x14, #-0x10]
     570: f1002210     	subs	x16, x16, #0x8
     574: 910081ce     	add	x14, x14, #0x20
     578: ad3f85e0     	stp	q0, q1, [x15, #-0x10]
     57c: 910081ef     	add	x15, x15, #0x20
     580: 54ffff61     	b.ne	0x56c <sgemm_tcopy_16+0x56c>
     584: eb0a01bf     	cmp	x13, x10
     588: 54ffdbe1     	b.ne	0x104 <sgemm_tcopy_16+0x104>
     58c: 17fffee9     	b	0x130 <sgemm_tcopy_16+0x130>
     590: 927d6d4e     	and	x14, x10, #0x7ffffff8
     594: 9100702f     	add	x15, x1, #0x1c
     598: 91004210     	add	x16, x16, #0x10
     59c: aa0e03f1     	mov	x17, x14
     5a0: ad7f85e0     	ldp	q0, q1, [x15, #-0x10]
     5a4: f1002231     	subs	x17, x17, #0x8
     5a8: 910081ef     	add	x15, x15, #0x20
     5ac: ad3f8600     	stp	q0, q1, [x16, #-0x10]
     5b0: 91008210     	add	x16, x16, #0x20
     5b4: 54ffff61     	b.ne	0x5a0 <sgemm_tcopy_16+0x5a0>
     5b8: eb0a01df     	cmp	x14, x10
     5bc: 54ffdcc1     	b.ne	0x154 <sgemm_tcopy_16+0x154>
     5c0: 17fffef0     	b	0x180 <sgemm_tcopy_16+0x180>
     5c4: 927d6d4e     	and	x14, x10, #0x7ffffff8
     5c8: 9100802f     	add	x15, x1, #0x20
     5cc: 91004210     	add	x16, x16, #0x10
     5d0: aa0e03f1     	mov	x17, x14
     5d4: ad7f85e0     	ldp	q0, q1, [x15, #-0x10]
     5d8: f1002231     	subs	x17, x17, #0x8
     5dc: 910081ef     	add	x15, x15, #0x20
     5e0: ad3f8600     	stp	q0, q1, [x16, #-0x10]
     5e4: 91008210     	add	x16, x16, #0x20
     5e8: 54ffff61     	b.ne	0x5d4 <sgemm_tcopy_16+0x5d4>
     5ec: eb0a01df     	cmp	x14, x10
     5f0: 54ffdd81     	b.ne	0x1a0 <sgemm_tcopy_16+0x1a0>
     5f4: 17fffef6     	b	0x1cc <sgemm_tcopy_16+0x1cc>
     5f8: 927d6d4f     	and	x15, x10, #0x7ffffff8
     5fc: 91009030     	add	x16, x1, #0x24
     600: 91004231     	add	x17, x17, #0x10
     604: aa0f03f2     	mov	x18, x15
     608: ad7f8600     	ldp	q0, q1, [x16, #-0x10]
     60c: f1002252     	subs	x18, x18, #0x8
     610: 91008210     	add	x16, x16, #0x20
     614: ad3f8620     	stp	q0, q1, [x17, #-0x10]
     618: 91008231     	add	x17, x17, #0x20
     61c: 54ffff61     	b.ne	0x608 <sgemm_tcopy_16+0x608>
     620: eb0a01ff     	cmp	x15, x10
     624: 54ffde61     	b.ne	0x1f0 <sgemm_tcopy_16+0x1f0>
     628: 17fffefd     	b	0x21c <sgemm_tcopy_16+0x21c>
     62c: 927d6d4f     	and	x15, x10, #0x7ffffff8
     630: 9100a030     	add	x16, x1, #0x28
     634: 91004231     	add	x17, x17, #0x10
     638: aa0f03f2     	mov	x18, x15
     63c: ad7f8600     	ldp	q0, q1, [x16, #-0x10]
     640: f1002252     	subs	x18, x18, #0x8
     644: 91008210     	add	x16, x16, #0x20
     648: ad3f8620     	stp	q0, q1, [x17, #-0x10]
     64c: 91008231     	add	x17, x17, #0x20
     650: 54ffff61     	b.ne	0x63c <sgemm_tcopy_16+0x63c>
     654: eb0a01ff     	cmp	x15, x10
     658: 54ffdf21     	b.ne	0x23c <sgemm_tcopy_16+0x23c>
     65c: 17ffff03     	b	0x268 <sgemm_tcopy_16+0x268>
     660: 927d6d50     	and	x16, x10, #0x7ffffff8
     664: 9100b031     	add	x17, x1, #0x2c
     668: 91004252     	add	x18, x18, #0x10
     66c: aa1003e0     	mov	x0, x16
     670: ad7f8620     	ldp	q0, q1, [x17, #-0x10]
     674: f1002000     	subs	x0, x0, #0x8
     678: 91008231     	add	x17, x17, #0x20
     67c: ad3f8640     	stp	q0, q1, [x18, #-0x10]
     680: 91008252     	add	x18, x18, #0x20
     684: 54ffff61     	b.ne	0x670 <sgemm_tcopy_16+0x670>
     688: eb0a021f     	cmp	x16, x10
     68c: 54ffe001     	b.ne	0x28c <sgemm_tcopy_16+0x28c>
     690: 17ffff0a     	b	0x2b8 <sgemm_tcopy_16+0x2b8>
     694: 927d6d4f     	and	x15, x10, #0x7ffffff8
     698: 9100c030     	add	x16, x1, #0x30
     69c: 91004231     	add	x17, x17, #0x10
     6a0: aa0f03f2     	mov	x18, x15
     6a4: ad7f8600     	ldp	q0, q1, [x16, #-0x10]
     6a8: f1002252     	subs	x18, x18, #0x8
     6ac: 91008210     	add	x16, x16, #0x20
     6b0: ad3f8620     	stp	q0, q1, [x17, #-0x10]
     6b4: 91008231     	add	x17, x17, #0x20
     6b8: 54ffff61     	b.ne	0x6a4 <sgemm_tcopy_16+0x6a4>
     6bc: eb0a01ff     	cmp	x15, x10
     6c0: 54ffe0a1     	b.ne	0x2d4 <sgemm_tcopy_16+0x2d4>
     6c4: 17ffff0f     	b	0x300 <sgemm_tcopy_16+0x300>
     6c8: 927d6d4f     	and	x15, x10, #0x7ffffff8
     6cc: 9100d030     	add	x16, x1, #0x34
     6d0: 91004231     	add	x17, x17, #0x10
     6d4: aa0f03f2     	mov	x18, x15
     6d8: ad7f8600     	ldp	q0, q1, [x16, #-0x10]
     6dc: f1002252     	subs	x18, x18, #0x8
     6e0: 91008210     	add	x16, x16, #0x20
     6e4: ad3f8620     	stp	q0, q1, [x17, #-0x10]
     6e8: 91008231     	add	x17, x17, #0x20
     6ec: 54ffff61     	b.ne	0x6d8 <sgemm_tcopy_16+0x6d8>
     6f0: eb0a01ff     	cmp	x15, x10
     6f4: 54ffe181     	b.ne	0x324 <sgemm_tcopy_16+0x324>
     6f8: 17ffff16     	b	0x350 <sgemm_tcopy_16+0x350>
     6fc: 927d6d4e     	and	x14, x10, #0x7ffffff8
     700: 9100e02f     	add	x15, x1, #0x38
     704: 91004210     	add	x16, x16, #0x10
     708: aa0e03f1     	mov	x17, x14
     70c: ad7f85e0     	ldp	q0, q1, [x15, #-0x10]
     710: f1002231     	subs	x17, x17, #0x8
     714: 910081ef     	add	x15, x15, #0x20
     718: ad3f8600     	stp	q0, q1, [x16, #-0x10]
     71c: 91008210     	add	x16, x16, #0x20
     720: 54ffff61     	b.ne	0x70c <sgemm_tcopy_16+0x70c>
     724: eb0a01df     	cmp	x14, x10
     728: 54ffe241     	b.ne	0x370 <sgemm_tcopy_16+0x370>
     72c: 17ffff1c     	b	0x39c <sgemm_tcopy_16+0x39c>
     730: 927d6d4e     	and	x14, x10, #0x7ffffff8
     734: 9100f02f     	add	x15, x1, #0x3c
     738: 91004210     	add	x16, x16, #0x10
     73c: aa0e03f1     	mov	x17, x14
     740: ad7f85e0     	ldp	q0, q1, [x15, #-0x10]
     744: f1002231     	subs	x17, x17, #0x8
     748: 910081ef     	add	x15, x15, #0x20
     74c: ad3f8600     	stp	q0, q1, [x16, #-0x10]
     750: 91008210     	add	x16, x16, #0x20
     754: 54ffff61     	b.ne	0x740 <sgemm_tcopy_16+0x740>
     758: eb0a01df     	cmp	x14, x10
     75c: 54ffe321     	b.ne	0x3c0 <sgemm_tcopy_16+0x3c0>
     760: 17ffff23     	b	0x3ec <sgemm_tcopy_16+0x3ec>
     764: 927d6d4d     	and	x13, x10, #0x7ffffff8
     768: 9101002e     	add	x14, x1, #0x40
     76c: 910041ef     	add	x15, x15, #0x10
     770: aa0d03f0     	mov	x16, x13
     774: ad7f85c0     	ldp	q0, q1, [x14, #-0x10]
     778: f1002210     	subs	x16, x16, #0x8
     77c: 910081ce     	add	x14, x14, #0x20
     780: ad3f85e0     	stp	q0, q1, [x15, #-0x10]
     784: 910081ef     	add	x15, x15, #0x20
     788: 54ffff61     	b.ne	0x774 <sgemm_tcopy_16+0x774>
     78c: eb0a01bf     	cmp	x13, x10
     790: 54ffe3e1     	b.ne	0x40c <sgemm_tcopy_16+0x40c>
     794: 17ffff29     	b	0x438 <sgemm_tcopy_16+0x438>
     798: 927d6d4d     	and	x13, x10, #0x7ffffff8
     79c: 9101102e     	add	x14, x1, #0x44
     7a0: 910041ef     	add	x15, x15, #0x10
     7a4: aa0d03f0     	mov	x16, x13
     7a8: ad7f85c0     	ldp	q0, q1, [x14, #-0x10]
     7ac: f1002210     	subs	x16, x16, #0x8
     7b0: 910081ce     	add	x14, x14, #0x20
     7b4: ad3f85e0     	stp	q0, q1, [x15, #-0x10]
     7b8: 910081ef     	add	x15, x15, #0x20
     7bc: 54ffff61     	b.ne	0x7a8 <sgemm_tcopy_16+0x7a8>
     7c0: eb0a01bf     	cmp	x13, x10
     7c4: 54ffe4c1     	b.ne	0x45c <sgemm_tcopy_16+0x45c>
     7c8: 17ffff30     	b	0x488 <sgemm_tcopy_16+0x488>
     7cc: 927d6d4e     	and	x14, x10, #0x7ffffff8
     7d0: 9101202f     	add	x15, x1, #0x48
     7d4: 91004210     	add	x16, x16, #0x10
     7d8: aa0e03f1     	mov	x17, x14
     7dc: ad7f85e0     	ldp	q0, q1, [x15, #-0x10]
     7e0: f1002231     	subs	x17, x17, #0x8
     7e4: 910081ef     	add	x15, x15, #0x20
     7e8: ad3f8600     	stp	q0, q1, [x16, #-0x10]
     7ec: 91008210     	add	x16, x16, #0x20
     7f0: 54ffff61     	b.ne	0x7dc <sgemm_tcopy_16+0x7dc>
     7f4: eb0a01df     	cmp	x14, x10
     7f8: 54ffe5a1     	b.ne	0x4ac <sgemm_tcopy_16+0x4ac>
     7fc: 17ffff37     	b	0x4d8 <sgemm_tcopy_16+0x4d8>
     800: 927d6d4b     	and	x11, x10, #0x7ffffff8
     804: 9101302d     	add	x13, x1, #0x4c
     808: 910041ce     	add	x14, x14, #0x10
     80c: aa0b03ef     	mov	x15, x11
     810: ad7f85a0     	ldp	q0, q1, [x13, #-0x10]
     814: f10021ef     	subs	x15, x15, #0x8
     818: 910081ad     	add	x13, x13, #0x20
     81c: ad3f85c0     	stp	q0, q1, [x14, #-0x10]
     820: 910081ce     	add	x14, x14, #0x20
     824: 54ffff61     	b.ne	0x810 <sgemm_tcopy_16+0x810>
     828: eb0a017f     	cmp	x11, x10
     82c: 54ffe661     	b.ne	0x4f8 <sgemm_tcopy_16+0x4f8>
     830: 17ffff3d     	b	0x524 <sgemm_tcopy_16+0x524>
