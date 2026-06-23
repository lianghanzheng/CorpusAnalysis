
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tcopy_8>:
       0: 7100041f     	cmp	w0, #0x1
       4: 540015ab     	b.lt	0x2b8 <sgemm_tcopy_8+0x2b8>
       8: 93407c49     	sxtw	x9, w2
       c: aa1f03eb     	mov	x11, xzr
      10: 7100201f     	cmp	w0, #0x8
      14: 2a0003ea     	mov	w10, w0
      18: d37ef528     	lsl	x8, x9, #2
      1c: 54000243     	b.lo	0x64 <sgemm_tcopy_8+0x64>
      20: 7100045f     	cmp	w2, #0x1
      24: 54000201     	b.ne	0x64 <sgemm_tcopy_8+0x64>
      28: cb01006c     	sub	x12, x3, x1
      2c: f100819f     	cmp	x12, #0x20
      30: 540001a3     	b.lo	0x64 <sgemm_tcopy_8+0x64>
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
      88: 71002c1f     	cmp	w0, #0xb
      8c: 7a418840     	ccmp	w2, #0x1, #0x0, hi
      90: 1a9f17eb     	cset	w11, eq
      94: 540000e1     	b.ne	0xb0 <sgemm_tcopy_8+0xb0>
      98: d37ef54c     	lsl	x12, x10, #2
      9c: 8b03018e     	add	x14, x12, x3
      a0: cb0101cc     	sub	x12, x14, x1
      a4: d100118c     	sub	x12, x12, #0x4
      a8: f100819f     	cmp	x12, #0x20
      ac: 54001082     	b.hs	0x2bc <sgemm_tcopy_8+0x2bc>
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
      e0: 54ffff81     	b.ne	0xd0 <sgemm_tcopy_8+0xd0>
      e4: d37df14c     	lsl	x12, x10, #3
      e8: 340000cb     	cbz	w11, 0x100 <sgemm_tcopy_8+0x100>
      ec: 8b03018f     	add	x15, x12, x3
      f0: cb0101ed     	sub	x13, x15, x1
      f4: d10021ad     	sub	x13, x13, #0x8
      f8: f10081bf     	cmp	x13, #0x20
      fc: 54000fa2     	b.hs	0x2f0 <sgemm_tcopy_8+0x2f0>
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
     12c: 54ffff81     	b.ne	0x11c <sgemm_tcopy_8+0x11c>
     130: 8b0a054c     	add	x12, x10, x10, lsl #1
     134: d37ef58d     	lsl	x13, x12, #2
     138: 340000cb     	cbz	w11, 0x150 <sgemm_tcopy_8+0x150>
     13c: 8b0301b0     	add	x16, x13, x3
     140: cb01020e     	sub	x14, x16, x1
     144: d10031ce     	sub	x14, x14, #0xc
     148: f10081df     	cmp	x14, #0x20
     14c: 54000ec2     	b.hs	0x324 <sgemm_tcopy_8+0x324>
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
     17c: 54ffff81     	b.ne	0x16c <sgemm_tcopy_8+0x16c>
     180: d37ced4d     	lsl	x13, x10, #4
     184: 340000cb     	cbz	w11, 0x19c <sgemm_tcopy_8+0x19c>
     188: 8b0301b0     	add	x16, x13, x3
     18c: cb01020e     	sub	x14, x16, x1
     190: d10041ce     	sub	x14, x14, #0x10
     194: f10081df     	cmp	x14, #0x20
     198: 54000e02     	b.hs	0x358 <sgemm_tcopy_8+0x358>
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
     1c8: 54ffff81     	b.ne	0x1b8 <sgemm_tcopy_8+0x1b8>
     1cc: 8b0a094d     	add	x13, x10, x10, lsl #2
     1d0: d37ef5ad     	lsl	x13, x13, #2
     1d4: 340000cb     	cbz	w11, 0x1ec <sgemm_tcopy_8+0x1ec>
     1d8: 8b0301b0     	add	x16, x13, x3
     1dc: cb01020e     	sub	x14, x16, x1
     1e0: d10051ce     	sub	x14, x14, #0x14
     1e4: f10081df     	cmp	x14, #0x20
     1e8: 54000d22     	b.hs	0x38c <sgemm_tcopy_8+0x38c>
     1ec: aa1f03ee     	mov	x14, xzr
     1f0: 9b297dcf     	smull	x15, w14, w9
     1f4: 8b0e09ad     	add	x13, x13, x14, lsl #2
     1f8: cb0e014e     	sub	x14, x10, x14
     1fc: 8b0d006d     	add	x13, x3, x13
     200: 8b0f082f     	add	x15, x1, x15, lsl #2
     204: 910051ef     	add	x15, x15, #0x14
     208: bd4001e0     	ldr	s0, [x15]
     20c: f10005ce     	subs	x14, x14, #0x1
     210: 8b0801ef     	add	x15, x15, x8
     214: bc0045a0     	str	s0, [x13], #0x4
     218: 54ffff81     	b.ne	0x208 <sgemm_tcopy_8+0x208>
     21c: d37df18c     	lsl	x12, x12, #3
     220: 340000cb     	cbz	w11, 0x238 <sgemm_tcopy_8+0x238>
     224: 8b03018f     	add	x15, x12, x3
     228: cb0101ed     	sub	x13, x15, x1
     22c: d10061ad     	sub	x13, x13, #0x18
     230: f10081bf     	cmp	x13, #0x20
     234: 54000c62     	b.hs	0x3c0 <sgemm_tcopy_8+0x3c0>
     238: aa1f03ed     	mov	x13, xzr
     23c: 9b297dae     	smull	x14, w13, w9
     240: 8b0d098c     	add	x12, x12, x13, lsl #2
     244: cb0d014d     	sub	x13, x10, x13
     248: 8b0c006c     	add	x12, x3, x12
     24c: 8b0e082e     	add	x14, x1, x14, lsl #2
     250: 910061ce     	add	x14, x14, #0x18
     254: bd4001c0     	ldr	s0, [x14]
     258: f10005ad     	subs	x13, x13, #0x1
     25c: 8b0801ce     	add	x14, x14, x8
     260: bc004580     	str	s0, [x12], #0x4
     264: 54ffff81     	b.ne	0x254 <sgemm_tcopy_8+0x254>
     268: d37be94c     	lsl	x12, x10, #5
     26c: cb0a098c     	sub	x12, x12, x10, lsl #2
     270: 340000cb     	cbz	w11, 0x288 <sgemm_tcopy_8+0x288>
     274: 8b03018e     	add	x14, x12, x3
     278: cb0101cb     	sub	x11, x14, x1
     27c: d100716b     	sub	x11, x11, #0x1c
     280: f100817f     	cmp	x11, #0x20
     284: 54000b82     	b.hs	0x3f4 <sgemm_tcopy_8+0x3f4>
     288: aa1f03eb     	mov	x11, xzr
     28c: 9b297d69     	smull	x9, w11, w9
     290: 8b0b098c     	add	x12, x12, x11, lsl #2
     294: cb0b014a     	sub	x10, x10, x11
     298: 8b09082d     	add	x13, x1, x9, lsl #2
     29c: 8b0c0069     	add	x9, x3, x12
     2a0: 910071ab     	add	x11, x13, #0x1c
     2a4: bd400160     	ldr	s0, [x11]
     2a8: f100054a     	subs	x10, x10, #0x1
     2ac: 8b08016b     	add	x11, x11, x8
     2b0: bc004520     	str	s0, [x9], #0x4
     2b4: 54ffff81     	b.ne	0x2a4 <sgemm_tcopy_8+0x2a4>
     2b8: d65f03c0     	ret
     2bc: 927d6d4c     	and	x12, x10, #0x7ffffff8
     2c0: 9100502d     	add	x13, x1, #0x14
     2c4: 910041ce     	add	x14, x14, #0x10
     2c8: aa0c03ef     	mov	x15, x12
     2cc: ad7f85a0     	ldp	q0, q1, [x13, #-0x10]
     2d0: f10021ef     	subs	x15, x15, #0x8
     2d4: 910081ad     	add	x13, x13, #0x20
     2d8: ad3f85c0     	stp	q0, q1, [x14, #-0x10]
     2dc: 910081ce     	add	x14, x14, #0x20
     2e0: 54ffff61     	b.ne	0x2cc <sgemm_tcopy_8+0x2cc>
     2e4: eb0a019f     	cmp	x12, x10
     2e8: 54ffee61     	b.ne	0xb4 <sgemm_tcopy_8+0xb4>
     2ec: 17ffff7e     	b	0xe4 <sgemm_tcopy_8+0xe4>
     2f0: 927d6d4d     	and	x13, x10, #0x7ffffff8
     2f4: 9100602e     	add	x14, x1, #0x18
     2f8: 910041ef     	add	x15, x15, #0x10
     2fc: aa0d03f0     	mov	x16, x13
     300: ad7f85c0     	ldp	q0, q1, [x14, #-0x10]
     304: f1002210     	subs	x16, x16, #0x8
     308: 910081ce     	add	x14, x14, #0x20
     30c: ad3f85e0     	stp	q0, q1, [x15, #-0x10]
     310: 910081ef     	add	x15, x15, #0x20
     314: 54ffff61     	b.ne	0x300 <sgemm_tcopy_8+0x300>
     318: eb0a01bf     	cmp	x13, x10
     31c: 54ffef41     	b.ne	0x104 <sgemm_tcopy_8+0x104>
     320: 17ffff84     	b	0x130 <sgemm_tcopy_8+0x130>
     324: 927d6d4e     	and	x14, x10, #0x7ffffff8
     328: 9100702f     	add	x15, x1, #0x1c
     32c: 91004210     	add	x16, x16, #0x10
     330: aa0e03f1     	mov	x17, x14
     334: ad7f85e0     	ldp	q0, q1, [x15, #-0x10]
     338: f1002231     	subs	x17, x17, #0x8
     33c: 910081ef     	add	x15, x15, #0x20
     340: ad3f8600     	stp	q0, q1, [x16, #-0x10]
     344: 91008210     	add	x16, x16, #0x20
     348: 54ffff61     	b.ne	0x334 <sgemm_tcopy_8+0x334>
     34c: eb0a01df     	cmp	x14, x10
     350: 54fff021     	b.ne	0x154 <sgemm_tcopy_8+0x154>
     354: 17ffff8b     	b	0x180 <sgemm_tcopy_8+0x180>
     358: 927d6d4e     	and	x14, x10, #0x7ffffff8
     35c: 9100802f     	add	x15, x1, #0x20
     360: 91004210     	add	x16, x16, #0x10
     364: aa0e03f1     	mov	x17, x14
     368: ad7f85e0     	ldp	q0, q1, [x15, #-0x10]
     36c: f1002231     	subs	x17, x17, #0x8
     370: 910081ef     	add	x15, x15, #0x20
     374: ad3f8600     	stp	q0, q1, [x16, #-0x10]
     378: 91008210     	add	x16, x16, #0x20
     37c: 54ffff61     	b.ne	0x368 <sgemm_tcopy_8+0x368>
     380: eb0a01df     	cmp	x14, x10
     384: 54fff0e1     	b.ne	0x1a0 <sgemm_tcopy_8+0x1a0>
     388: 17ffff91     	b	0x1cc <sgemm_tcopy_8+0x1cc>
     38c: 927d6d4e     	and	x14, x10, #0x7ffffff8
     390: 9100902f     	add	x15, x1, #0x24
     394: 91004210     	add	x16, x16, #0x10
     398: aa0e03f1     	mov	x17, x14
     39c: ad7f85e0     	ldp	q0, q1, [x15, #-0x10]
     3a0: f1002231     	subs	x17, x17, #0x8
     3a4: 910081ef     	add	x15, x15, #0x20
     3a8: ad3f8600     	stp	q0, q1, [x16, #-0x10]
     3ac: 91008210     	add	x16, x16, #0x20
     3b0: 54ffff61     	b.ne	0x39c <sgemm_tcopy_8+0x39c>
     3b4: eb0a01df     	cmp	x14, x10
     3b8: 54fff1c1     	b.ne	0x1f0 <sgemm_tcopy_8+0x1f0>
     3bc: 17ffff98     	b	0x21c <sgemm_tcopy_8+0x21c>
     3c0: 927d6d4d     	and	x13, x10, #0x7ffffff8
     3c4: 9100a02e     	add	x14, x1, #0x28
     3c8: 910041ef     	add	x15, x15, #0x10
     3cc: aa0d03f0     	mov	x16, x13
     3d0: ad7f85c0     	ldp	q0, q1, [x14, #-0x10]
     3d4: f1002210     	subs	x16, x16, #0x8
     3d8: 910081ce     	add	x14, x14, #0x20
     3dc: ad3f85e0     	stp	q0, q1, [x15, #-0x10]
     3e0: 910081ef     	add	x15, x15, #0x20
     3e4: 54ffff61     	b.ne	0x3d0 <sgemm_tcopy_8+0x3d0>
     3e8: eb0a01bf     	cmp	x13, x10
     3ec: 54fff281     	b.ne	0x23c <sgemm_tcopy_8+0x23c>
     3f0: 17ffff9e     	b	0x268 <sgemm_tcopy_8+0x268>
     3f4: 927d6d4b     	and	x11, x10, #0x7ffffff8
     3f8: 9100b02d     	add	x13, x1, #0x2c
     3fc: 910041ce     	add	x14, x14, #0x10
     400: aa0b03ef     	mov	x15, x11
     404: ad7f85a0     	ldp	q0, q1, [x13, #-0x10]
     408: f10021ef     	subs	x15, x15, #0x8
     40c: 910081ad     	add	x13, x13, #0x20
     410: ad3f85c0     	stp	q0, q1, [x14, #-0x10]
     414: 910081ce     	add	x14, x14, #0x20
     418: 54ffff61     	b.ne	0x404 <sgemm_tcopy_8+0x404>
     41c: eb0a017f     	cmp	x11, x10
     420: 54fff361     	b.ne	0x28c <sgemm_tcopy_8+0x28c>
     424: 17ffffa5     	b	0x2b8 <sgemm_tcopy_8+0x2b8>
