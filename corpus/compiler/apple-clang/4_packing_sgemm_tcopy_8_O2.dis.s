
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tcopy_8>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400244b     	b.lt	0x48c <sgemm_tcopy_8+0x48c>
       8: 93407c49     	sxtw	x9, w2
       c: aa1f03eb     	mov	x11, xzr
      10: 7100201f     	cmp	w0, #0x8
      14: 2a0003ea     	mov	w10, w0
      18: d37ef528     	lsl	x8, x9, #2
      1c: 54000243     	b.lo	0x64 <sgemm_tcopy_8+0x64>
      20: 7100045f     	cmp	w2, #0x1
      24: 54000201     	b.ne	0x64 <sgemm_tcopy_8+0x64>
      28: cb01006c     	sub	x12, x3, x1
      2c: f1007d9f     	cmp	x12, #0x1f
      30: 540001a9     	b.ls	0x64 <sgemm_tcopy_8+0x64>
      34: 927d6d4b     	and	x11, x10, #0x7ffffff8
      38: 9100402c     	add	x12, x1, #0x10
      3c: 9100406d     	add	x13, x3, #0x10
      40: aa0b03ee     	mov	x14, x11
      44: ad7f8580     	ldp	q0, q1, [x12, #-0x10]
      48: f10021ce     	subs	x14, x14, #0x8
      4c: 9100818c     	add	x12, x12, #0x20
      50: ad3f85a0     	stp	q0, q1, [x13, #-0x10]
      54: 910081ad     	add	x13, x13, #0x20
      58: 54ffff61     	b.ne	0x44 <sgemm_tcopy_8+0x44>
      5c: eb0a017f     	cmp	x11, x10
      60: 54000140     	b.eq	0x88 <sgemm_tcopy_8+0x88>
      64: 9b297d6d     	smull	x13, w11, w9
      68: 8b0b086c     	add	x12, x3, x11, lsl #2
      6c: cb0b014b     	sub	x11, x10, x11
      70: 8b0d082d     	add	x13, x1, x13, lsl #2
      74: bd4001a0     	ldr	s0, [x13]
      78: f100056b     	subs	x11, x11, #0x1
      7c: 8b0801ad     	add	x13, x13, x8
      80: bc004580     	str	s0, [x12], #0x4
      84: 54ffff81     	b.ne	0x74 <sgemm_tcopy_8+0x74>
      88: 93407c0b     	sxtw	x11, w0
      8c: 7100301f     	cmp	w0, #0xc
      90: aa1f03ec     	mov	x12, xzr
      94: 540002e3     	b.lo	0xf0 <sgemm_tcopy_8+0xf0>
      98: 7100045f     	cmp	w2, #0x1
      9c: 540002a1     	b.ne	0xf0 <sgemm_tcopy_8+0xf0>
      a0: d37ef56c     	lsl	x12, x11, #2
      a4: 8b03018e     	add	x14, x12, x3
      a8: cb0101cc     	sub	x12, x14, x1
      ac: d100118c     	sub	x12, x12, #0x4
      b0: f100819f     	cmp	x12, #0x20
      b4: 54000062     	b.hs	0xc0 <sgemm_tcopy_8+0xc0>
      b8: aa1f03ec     	mov	x12, xzr
      bc: 1400000d     	b	0xf0 <sgemm_tcopy_8+0xf0>
      c0: 927d6d4c     	and	x12, x10, #0x7ffffff8
      c4: 9100502d     	add	x13, x1, #0x14
      c8: 910041ce     	add	x14, x14, #0x10
      cc: aa0c03ef     	mov	x15, x12
      d0: ad7f85a0     	ldp	q0, q1, [x13, #-0x10]
      d4: f10021ef     	subs	x15, x15, #0x8
      d8: 910081ad     	add	x13, x13, #0x20
      dc: ad3f85c0     	stp	q0, q1, [x14, #-0x10]
      e0: 910081ce     	add	x14, x14, #0x20
      e4: 54ffff61     	b.ne	0xd0 <sgemm_tcopy_8+0xd0>
      e8: eb0a019f     	cmp	x12, x10
      ec: 540001a0     	b.eq	0x120 <sgemm_tcopy_8+0x120>
      f0: 9b297d8d     	smull	x13, w12, w9
      f4: d37ef58e     	lsl	x14, x12, #2
      f8: cb0c014c     	sub	x12, x10, x12
      fc: 8b0b09ce     	add	x14, x14, x11, lsl #2
     100: 8b0d082f     	add	x15, x1, x13, lsl #2
     104: 8b0e006d     	add	x13, x3, x14
     108: 910011ee     	add	x14, x15, #0x4
     10c: bd4001c0     	ldr	s0, [x14]
     110: f100058c     	subs	x12, x12, #0x1
     114: 8b0801ce     	add	x14, x14, x8
     118: bc0045a0     	str	s0, [x13], #0x4
     11c: 54ffff81     	b.ne	0x10c <sgemm_tcopy_8+0x10c>
     120: d37df16c     	lsl	x12, x11, #3
     124: 7100301f     	cmp	w0, #0xc
     128: aa1f03ed     	mov	x13, xzr
     12c: 540002c3     	b.lo	0x184 <sgemm_tcopy_8+0x184>
     130: 7100045f     	cmp	w2, #0x1
     134: 54000281     	b.ne	0x184 <sgemm_tcopy_8+0x184>
     138: 8b03018f     	add	x15, x12, x3
     13c: cb0101ed     	sub	x13, x15, x1
     140: d10021ad     	sub	x13, x13, #0x8
     144: f10081bf     	cmp	x13, #0x20
     148: 54000062     	b.hs	0x154 <sgemm_tcopy_8+0x154>
     14c: aa1f03ed     	mov	x13, xzr
     150: 1400000d     	b	0x184 <sgemm_tcopy_8+0x184>
     154: 927d6d4d     	and	x13, x10, #0x7ffffff8
     158: 9100602e     	add	x14, x1, #0x18
     15c: 910041ef     	add	x15, x15, #0x10
     160: aa0d03f0     	mov	x16, x13
     164: ad7f85c0     	ldp	q0, q1, [x14, #-0x10]
     168: f1002210     	subs	x16, x16, #0x8
     16c: 910081ce     	add	x14, x14, #0x20
     170: ad3f85e0     	stp	q0, q1, [x15, #-0x10]
     174: 910081ef     	add	x15, x15, #0x20
     178: 54ffff61     	b.ne	0x164 <sgemm_tcopy_8+0x164>
     17c: eb0a01bf     	cmp	x13, x10
     180: 54000180     	b.eq	0x1b0 <sgemm_tcopy_8+0x1b0>
     184: 9b297dae     	smull	x14, w13, w9
     188: 8b0d098c     	add	x12, x12, x13, lsl #2
     18c: cb0d014d     	sub	x13, x10, x13
     190: 8b0c006c     	add	x12, x3, x12
     194: 8b0e082e     	add	x14, x1, x14, lsl #2
     198: 910021ce     	add	x14, x14, #0x8
     19c: bd4001c0     	ldr	s0, [x14]
     1a0: f10005ad     	subs	x13, x13, #0x1
     1a4: 8b0801ce     	add	x14, x14, x8
     1a8: bc004580     	str	s0, [x12], #0x4
     1ac: 54ffff81     	b.ne	0x19c <sgemm_tcopy_8+0x19c>
     1b0: 8b0b056c     	add	x12, x11, x11, lsl #1
     1b4: 7100301f     	cmp	w0, #0xc
     1b8: aa1f03ee     	mov	x14, xzr
     1bc: d37ef58d     	lsl	x13, x12, #2
     1c0: 540002c3     	b.lo	0x218 <sgemm_tcopy_8+0x218>
     1c4: 7100045f     	cmp	w2, #0x1
     1c8: 54000281     	b.ne	0x218 <sgemm_tcopy_8+0x218>
     1cc: 8b0301b0     	add	x16, x13, x3
     1d0: cb01020e     	sub	x14, x16, x1
     1d4: d10031ce     	sub	x14, x14, #0xc
     1d8: f10081df     	cmp	x14, #0x20
     1dc: 54000062     	b.hs	0x1e8 <sgemm_tcopy_8+0x1e8>
     1e0: aa1f03ee     	mov	x14, xzr
     1e4: 1400000d     	b	0x218 <sgemm_tcopy_8+0x218>
     1e8: 927d6d4e     	and	x14, x10, #0x7ffffff8
     1ec: 9100702f     	add	x15, x1, #0x1c
     1f0: 91004210     	add	x16, x16, #0x10
     1f4: aa0e03f1     	mov	x17, x14
     1f8: ad7f85e0     	ldp	q0, q1, [x15, #-0x10]
     1fc: f1002231     	subs	x17, x17, #0x8
     200: 910081ef     	add	x15, x15, #0x20
     204: ad3f8600     	stp	q0, q1, [x16, #-0x10]
     208: 91008210     	add	x16, x16, #0x20
     20c: 54ffff61     	b.ne	0x1f8 <sgemm_tcopy_8+0x1f8>
     210: eb0a01df     	cmp	x14, x10
     214: 54000180     	b.eq	0x244 <sgemm_tcopy_8+0x244>
     218: 9b297dcf     	smull	x15, w14, w9
     21c: 8b0e09ad     	add	x13, x13, x14, lsl #2
     220: cb0e014e     	sub	x14, x10, x14
     224: 8b0d006d     	add	x13, x3, x13
     228: 8b0f082f     	add	x15, x1, x15, lsl #2
     22c: 910031ef     	add	x15, x15, #0xc
     230: bd4001e0     	ldr	s0, [x15]
     234: f10005ce     	subs	x14, x14, #0x1
     238: 8b0801ef     	add	x15, x15, x8
     23c: bc0045a0     	str	s0, [x13], #0x4
     240: 54ffff81     	b.ne	0x230 <sgemm_tcopy_8+0x230>
     244: d37ced6d     	lsl	x13, x11, #4
     248: 7100301f     	cmp	w0, #0xc
     24c: aa1f03ee     	mov	x14, xzr
     250: 540002c3     	b.lo	0x2a8 <sgemm_tcopy_8+0x2a8>
     254: 7100045f     	cmp	w2, #0x1
     258: 54000281     	b.ne	0x2a8 <sgemm_tcopy_8+0x2a8>
     25c: 8b0301b0     	add	x16, x13, x3
     260: cb01020e     	sub	x14, x16, x1
     264: d10041ce     	sub	x14, x14, #0x10
     268: f10081df     	cmp	x14, #0x20
     26c: 54000062     	b.hs	0x278 <sgemm_tcopy_8+0x278>
     270: aa1f03ee     	mov	x14, xzr
     274: 1400000d     	b	0x2a8 <sgemm_tcopy_8+0x2a8>
     278: 927d6d4e     	and	x14, x10, #0x7ffffff8
     27c: 9100802f     	add	x15, x1, #0x20
     280: 91004210     	add	x16, x16, #0x10
     284: aa0e03f1     	mov	x17, x14
     288: ad7f85e0     	ldp	q0, q1, [x15, #-0x10]
     28c: f1002231     	subs	x17, x17, #0x8
     290: 910081ef     	add	x15, x15, #0x20
     294: ad3f8600     	stp	q0, q1, [x16, #-0x10]
     298: 91008210     	add	x16, x16, #0x20
     29c: 54ffff61     	b.ne	0x288 <sgemm_tcopy_8+0x288>
     2a0: eb0a01df     	cmp	x14, x10
     2a4: 54000180     	b.eq	0x2d4 <sgemm_tcopy_8+0x2d4>
     2a8: 9b297dcf     	smull	x15, w14, w9
     2ac: 8b0e09ad     	add	x13, x13, x14, lsl #2
     2b0: cb0e014e     	sub	x14, x10, x14
     2b4: 8b0d006d     	add	x13, x3, x13
     2b8: 8b0f082f     	add	x15, x1, x15, lsl #2
     2bc: 910041ef     	add	x15, x15, #0x10
     2c0: bd4001e0     	ldr	s0, [x15]
     2c4: f10005ce     	subs	x14, x14, #0x1
     2c8: 8b0801ef     	add	x15, x15, x8
     2cc: bc0045a0     	str	s0, [x13], #0x4
     2d0: 54ffff81     	b.ne	0x2c0 <sgemm_tcopy_8+0x2c0>
     2d4: 8b0b096d     	add	x13, x11, x11, lsl #2
     2d8: 7100301f     	cmp	w0, #0xc
     2dc: aa1f03ee     	mov	x14, xzr
     2e0: d37ef5ad     	lsl	x13, x13, #2
     2e4: 540002c3     	b.lo	0x33c <sgemm_tcopy_8+0x33c>
     2e8: 7100045f     	cmp	w2, #0x1
     2ec: 54000281     	b.ne	0x33c <sgemm_tcopy_8+0x33c>
     2f0: 8b0301b0     	add	x16, x13, x3
     2f4: cb01020e     	sub	x14, x16, x1
     2f8: d10051ce     	sub	x14, x14, #0x14
     2fc: f10081df     	cmp	x14, #0x20
     300: 54000062     	b.hs	0x30c <sgemm_tcopy_8+0x30c>
     304: aa1f03ee     	mov	x14, xzr
     308: 1400000d     	b	0x33c <sgemm_tcopy_8+0x33c>
     30c: 927d6d4e     	and	x14, x10, #0x7ffffff8
     310: 9100902f     	add	x15, x1, #0x24
     314: 91004210     	add	x16, x16, #0x10
     318: aa0e03f1     	mov	x17, x14
     31c: ad7f85e0     	ldp	q0, q1, [x15, #-0x10]
     320: f1002231     	subs	x17, x17, #0x8
     324: 910081ef     	add	x15, x15, #0x20
     328: ad3f8600     	stp	q0, q1, [x16, #-0x10]
     32c: 91008210     	add	x16, x16, #0x20
     330: 54ffff61     	b.ne	0x31c <sgemm_tcopy_8+0x31c>
     334: eb0a01df     	cmp	x14, x10
     338: 54000180     	b.eq	0x368 <sgemm_tcopy_8+0x368>
     33c: 9b297dcf     	smull	x15, w14, w9
     340: 8b0e09ad     	add	x13, x13, x14, lsl #2
     344: cb0e014e     	sub	x14, x10, x14
     348: 8b0d006d     	add	x13, x3, x13
     34c: 8b0f082f     	add	x15, x1, x15, lsl #2
     350: 910051ef     	add	x15, x15, #0x14
     354: bd4001e0     	ldr	s0, [x15]
     358: f10005ce     	subs	x14, x14, #0x1
     35c: 8b0801ef     	add	x15, x15, x8
     360: bc0045a0     	str	s0, [x13], #0x4
     364: 54ffff81     	b.ne	0x354 <sgemm_tcopy_8+0x354>
     368: d37df18c     	lsl	x12, x12, #3
     36c: 7100301f     	cmp	w0, #0xc
     370: aa1f03ed     	mov	x13, xzr
     374: 540002c3     	b.lo	0x3cc <sgemm_tcopy_8+0x3cc>
     378: 7100045f     	cmp	w2, #0x1
     37c: 54000281     	b.ne	0x3cc <sgemm_tcopy_8+0x3cc>
     380: 8b03018f     	add	x15, x12, x3
     384: cb0101ed     	sub	x13, x15, x1
     388: d10061ad     	sub	x13, x13, #0x18
     38c: f10081bf     	cmp	x13, #0x20
     390: 54000062     	b.hs	0x39c <sgemm_tcopy_8+0x39c>
     394: aa1f03ed     	mov	x13, xzr
     398: 1400000d     	b	0x3cc <sgemm_tcopy_8+0x3cc>
     39c: 927d6d4d     	and	x13, x10, #0x7ffffff8
     3a0: 9100a02e     	add	x14, x1, #0x28
     3a4: 910041ef     	add	x15, x15, #0x10
     3a8: aa0d03f0     	mov	x16, x13
     3ac: ad7f85c0     	ldp	q0, q1, [x14, #-0x10]
     3b0: f1002210     	subs	x16, x16, #0x8
     3b4: 910081ce     	add	x14, x14, #0x20
     3b8: ad3f85e0     	stp	q0, q1, [x15, #-0x10]
     3bc: 910081ef     	add	x15, x15, #0x20
     3c0: 54ffff61     	b.ne	0x3ac <sgemm_tcopy_8+0x3ac>
     3c4: eb0a01bf     	cmp	x13, x10
     3c8: 54000180     	b.eq	0x3f8 <sgemm_tcopy_8+0x3f8>
     3cc: 9b297dae     	smull	x14, w13, w9
     3d0: 8b0d098c     	add	x12, x12, x13, lsl #2
     3d4: cb0d014d     	sub	x13, x10, x13
     3d8: 8b0c006c     	add	x12, x3, x12
     3dc: 8b0e082e     	add	x14, x1, x14, lsl #2
     3e0: 910061ce     	add	x14, x14, #0x18
     3e4: bd4001c0     	ldr	s0, [x14]
     3e8: f10005ad     	subs	x13, x13, #0x1
     3ec: 8b0801ce     	add	x14, x14, x8
     3f0: bc004580     	str	s0, [x12], #0x4
     3f4: 54ffff81     	b.ne	0x3e4 <sgemm_tcopy_8+0x3e4>
     3f8: d37be96c     	lsl	x12, x11, #5
     3fc: 7100301f     	cmp	w0, #0xc
     400: cb0b098b     	sub	x11, x12, x11, lsl #2
     404: aa1f03ec     	mov	x12, xzr
     408: 540002c3     	b.lo	0x460 <sgemm_tcopy_8+0x460>
     40c: 7100045f     	cmp	w2, #0x1
     410: 54000281     	b.ne	0x460 <sgemm_tcopy_8+0x460>
     414: 8b03016e     	add	x14, x11, x3
     418: cb0101cc     	sub	x12, x14, x1
     41c: d100718c     	sub	x12, x12, #0x1c
     420: f100819f     	cmp	x12, #0x20
     424: 54000062     	b.hs	0x430 <sgemm_tcopy_8+0x430>
     428: aa1f03ec     	mov	x12, xzr
     42c: 1400000d     	b	0x460 <sgemm_tcopy_8+0x460>
     430: 927d6d4c     	and	x12, x10, #0x7ffffff8
     434: 9100b02d     	add	x13, x1, #0x2c
     438: 910041ce     	add	x14, x14, #0x10
     43c: aa0c03ef     	mov	x15, x12
     440: ad7f85a0     	ldp	q0, q1, [x13, #-0x10]
     444: f10021ef     	subs	x15, x15, #0x8
     448: 910081ad     	add	x13, x13, #0x20
     44c: ad3f85c0     	stp	q0, q1, [x14, #-0x10]
     450: 910081ce     	add	x14, x14, #0x20
     454: 54ffff61     	b.ne	0x440 <sgemm_tcopy_8+0x440>
     458: eb0a019f     	cmp	x12, x10
     45c: 54000180     	b.eq	0x48c <sgemm_tcopy_8+0x48c>
     460: 9b297d89     	smull	x9, w12, w9
     464: 8b0c096b     	add	x11, x11, x12, lsl #2
     468: cb0c014a     	sub	x10, x10, x12
     46c: 8b09082d     	add	x13, x1, x9, lsl #2
     470: 8b0b0069     	add	x9, x3, x11
     474: 910071ab     	add	x11, x13, #0x1c
     478: bd400160     	ldr	s0, [x11]
     47c: f100054a     	subs	x10, x10, #0x1
     480: 8b08016b     	add	x11, x11, x8
     484: bc004520     	str	s0, [x9], #0x4
     488: 54ffff81     	b.ne	0x478 <sgemm_tcopy_8+0x478>
     48c: d65f03c0     	ret
