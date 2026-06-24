
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tcopy_16>:
       0: 7100041f     	cmp	w0, #0x1
       4: 5400146b     	b.lt	0x290 <sgemm_tcopy_16+0x290>
       8: 93407c4b     	sxtw	x11, w2
       c: aa1f03ea     	mov	x10, xzr
      10: 7100201f     	cmp	w0, #0x8
      14: 2a0003e9     	mov	w9, w0
      18: d37ef568     	lsl	x8, x11, #2
      1c: 54000243     	b.lo	0x64 <sgemm_tcopy_16+0x64>
      20: 7100045f     	cmp	w2, #0x1
      24: 54000201     	b.ne	0x64 <sgemm_tcopy_16+0x64>
      28: cb01006c     	sub	x12, x3, x1
      2c: f100819f     	cmp	x12, #0x20
      30: 540001a3     	b.lo	0x64 <sgemm_tcopy_16+0x64>
      34: 927d6d2a     	and	x10, x9, #0x7ffffff8
      38: 9100406c     	add	x12, x3, #0x10
      3c: 9100402d     	add	x13, x1, #0x10
      40: 927d6d2e     	and	x14, x9, #0x7ffffff8
      44: ad7f85a0     	ldp	q0, q1, [x13, #-0x10]
      48: f10021ce     	subs	x14, x14, #0x8
      4c: 910081ad     	add	x13, x13, #0x20
      50: ad3f8580     	stp	q0, q1, [x12, #-0x10]
      54: 9100818c     	add	x12, x12, #0x20
      58: 54ffff61     	b.ne	0x44 <sgemm_tcopy_16+0x44>
      5c: eb09015f     	cmp	x10, x9
      60: 54000140     	b.eq	0x88 <sgemm_tcopy_16+0x88>
      64: 9b2b7d4c     	smull	x12, w10, w11
      68: 8b0a086b     	add	x11, x3, x10, lsl #2
      6c: cb0a012a     	sub	x10, x9, x10
      70: 8b0c082c     	add	x12, x1, x12, lsl #2
      74: bd400180     	ldr	s0, [x12]
      78: f100054a     	subs	x10, x10, #0x1
      7c: 8b08018c     	add	x12, x12, x8
      80: bc004560     	str	s0, [x11], #0x4
      84: 54ffff81     	b.ne	0x74 <sgemm_tcopy_16+0x74>
      88: 8b09086a     	add	x10, x3, x9, lsl #2
      8c: 9100102b     	add	x11, x1, #0x4
      90: aa0903ec     	mov	x12, x9
      94: bd400160     	ldr	s0, [x11]
      98: f100058c     	subs	x12, x12, #0x1
      9c: 8b08016b     	add	x11, x11, x8
      a0: bc004540     	str	s0, [x10], #0x4
      a4: 54ffff81     	b.ne	0x94 <sgemm_tcopy_16+0x94>
      a8: 8b090c6a     	add	x10, x3, x9, lsl #3
      ac: 9100202b     	add	x11, x1, #0x8
      b0: aa0903ec     	mov	x12, x9
      b4: bd400160     	ldr	s0, [x11]
      b8: f100058c     	subs	x12, x12, #0x1
      bc: 8b08016b     	add	x11, x11, x8
      c0: bc004540     	str	s0, [x10], #0x4
      c4: 54ffff81     	b.ne	0xb4 <sgemm_tcopy_16+0xb4>
      c8: 5280018a     	mov	w10, #0xc               // =12
      cc: 9100302b     	add	x11, x1, #0xc
      d0: aa0903ec     	mov	x12, x9
      d4: 9baa0d2a     	umaddl	x10, w9, w10, x3
      d8: bd400160     	ldr	s0, [x11]
      dc: f100058c     	subs	x12, x12, #0x1
      e0: 8b08016b     	add	x11, x11, x8
      e4: bc004540     	str	s0, [x10], #0x4
      e8: 54ffff81     	b.ne	0xd8 <sgemm_tcopy_16+0xd8>
      ec: 8b09106a     	add	x10, x3, x9, lsl #4
      f0: 9100402b     	add	x11, x1, #0x10
      f4: aa0903ec     	mov	x12, x9
      f8: bd400160     	ldr	s0, [x11]
      fc: f100058c     	subs	x12, x12, #0x1
     100: 8b08016b     	add	x11, x11, x8
     104: bc004540     	str	s0, [x10], #0x4
     108: 54ffff81     	b.ne	0xf8 <sgemm_tcopy_16+0xf8>
     10c: 5280028a     	mov	w10, #0x14              // =20
     110: 9100502b     	add	x11, x1, #0x14
     114: aa0903ec     	mov	x12, x9
     118: 9baa0d2a     	umaddl	x10, w9, w10, x3
     11c: bd400160     	ldr	s0, [x11]
     120: f100058c     	subs	x12, x12, #0x1
     124: 8b08016b     	add	x11, x11, x8
     128: bc004540     	str	s0, [x10], #0x4
     12c: 54ffff81     	b.ne	0x11c <sgemm_tcopy_16+0x11c>
     130: 5280030a     	mov	w10, #0x18              // =24
     134: 9100602b     	add	x11, x1, #0x18
     138: aa0903ec     	mov	x12, x9
     13c: 9baa0d2a     	umaddl	x10, w9, w10, x3
     140: bd400160     	ldr	s0, [x11]
     144: f100058c     	subs	x12, x12, #0x1
     148: 8b08016b     	add	x11, x11, x8
     14c: bc004540     	str	s0, [x10], #0x4
     150: 54ffff81     	b.ne	0x140 <sgemm_tcopy_16+0x140>
     154: 5280038a     	mov	w10, #0x1c              // =28
     158: 9100702b     	add	x11, x1, #0x1c
     15c: aa0903ec     	mov	x12, x9
     160: 9baa0d2a     	umaddl	x10, w9, w10, x3
     164: bd400160     	ldr	s0, [x11]
     168: f100058c     	subs	x12, x12, #0x1
     16c: 8b08016b     	add	x11, x11, x8
     170: bc004540     	str	s0, [x10], #0x4
     174: 54ffff81     	b.ne	0x164 <sgemm_tcopy_16+0x164>
     178: 8b09146a     	add	x10, x3, x9, lsl #5
     17c: 9100802b     	add	x11, x1, #0x20
     180: aa0903ec     	mov	x12, x9
     184: bd400160     	ldr	s0, [x11]
     188: f100058c     	subs	x12, x12, #0x1
     18c: 8b08016b     	add	x11, x11, x8
     190: bc004540     	str	s0, [x10], #0x4
     194: 54ffff81     	b.ne	0x184 <sgemm_tcopy_16+0x184>
     198: 5280048a     	mov	w10, #0x24              // =36
     19c: 9100902b     	add	x11, x1, #0x24
     1a0: aa0903ec     	mov	x12, x9
     1a4: 9baa0d2a     	umaddl	x10, w9, w10, x3
     1a8: bd400160     	ldr	s0, [x11]
     1ac: f100058c     	subs	x12, x12, #0x1
     1b0: 8b08016b     	add	x11, x11, x8
     1b4: bc004540     	str	s0, [x10], #0x4
     1b8: 54ffff81     	b.ne	0x1a8 <sgemm_tcopy_16+0x1a8>
     1bc: 5280050a     	mov	w10, #0x28              // =40
     1c0: 9100a02b     	add	x11, x1, #0x28
     1c4: aa0903ec     	mov	x12, x9
     1c8: 9baa0d2a     	umaddl	x10, w9, w10, x3
     1cc: bd400160     	ldr	s0, [x11]
     1d0: f100058c     	subs	x12, x12, #0x1
     1d4: 8b08016b     	add	x11, x11, x8
     1d8: bc004540     	str	s0, [x10], #0x4
     1dc: 54ffff81     	b.ne	0x1cc <sgemm_tcopy_16+0x1cc>
     1e0: 5280058a     	mov	w10, #0x2c              // =44
     1e4: 9100b02b     	add	x11, x1, #0x2c
     1e8: aa0903ec     	mov	x12, x9
     1ec: 9baa0d2a     	umaddl	x10, w9, w10, x3
     1f0: bd400160     	ldr	s0, [x11]
     1f4: f100058c     	subs	x12, x12, #0x1
     1f8: 8b08016b     	add	x11, x11, x8
     1fc: bc004540     	str	s0, [x10], #0x4
     200: 54ffff81     	b.ne	0x1f0 <sgemm_tcopy_16+0x1f0>
     204: 5280060a     	mov	w10, #0x30              // =48
     208: 9100c02b     	add	x11, x1, #0x30
     20c: aa0903ec     	mov	x12, x9
     210: 9baa0d2a     	umaddl	x10, w9, w10, x3
     214: bd400160     	ldr	s0, [x11]
     218: f100058c     	subs	x12, x12, #0x1
     21c: 8b08016b     	add	x11, x11, x8
     220: bc004540     	str	s0, [x10], #0x4
     224: 54ffff81     	b.ne	0x214 <sgemm_tcopy_16+0x214>
     228: 5280068a     	mov	w10, #0x34              // =52
     22c: 9100d02b     	add	x11, x1, #0x34
     230: aa0903ec     	mov	x12, x9
     234: 9baa0d2a     	umaddl	x10, w9, w10, x3
     238: bd400160     	ldr	s0, [x11]
     23c: f100058c     	subs	x12, x12, #0x1
     240: 8b08016b     	add	x11, x11, x8
     244: bc004540     	str	s0, [x10], #0x4
     248: 54ffff81     	b.ne	0x238 <sgemm_tcopy_16+0x238>
     24c: 5280070a     	mov	w10, #0x38              // =56
     250: 9100e02b     	add	x11, x1, #0x38
     254: aa0903ec     	mov	x12, x9
     258: 9baa0d2a     	umaddl	x10, w9, w10, x3
     25c: bd400160     	ldr	s0, [x11]
     260: f100058c     	subs	x12, x12, #0x1
     264: 8b08016b     	add	x11, x11, x8
     268: bc004540     	str	s0, [x10], #0x4
     26c: 54ffff81     	b.ne	0x25c <sgemm_tcopy_16+0x25c>
     270: 5280078a     	mov	w10, #0x3c              // =60
     274: 9100f02b     	add	x11, x1, #0x3c
     278: 9baa0d2a     	umaddl	x10, w9, w10, x3
     27c: bd400160     	ldr	s0, [x11]
     280: f1000529     	subs	x9, x9, #0x1
     284: 8b08016b     	add	x11, x11, x8
     288: bc004540     	str	s0, [x10], #0x4
     28c: 54ffff81     	b.ne	0x27c <sgemm_tcopy_16+0x27c>
     290: d65f03c0     	ret
