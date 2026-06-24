
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tcopy_8>:
       0: 7100041f     	cmp	w0, #0x1
       4: 54000bab     	b.lt	0x178 <sgemm_tcopy_8+0x178>
       8: 93407c4c     	sxtw	x12, w2
       c: 93407c0a     	sxtw	x10, w0
      10: aa1f03eb     	mov	x11, xzr
      14: 7100201f     	cmp	w0, #0x8
      18: 2a0003e9     	mov	w9, w0
      1c: d37ef588     	lsl	x8, x12, #2
      20: 54000243     	b.lo	0x68 <sgemm_tcopy_8+0x68>
      24: 7100045f     	cmp	w2, #0x1
      28: 54000201     	b.ne	0x68 <sgemm_tcopy_8+0x68>
      2c: cb01006d     	sub	x13, x3, x1
      30: f10081bf     	cmp	x13, #0x20
      34: 540001a3     	b.lo	0x68 <sgemm_tcopy_8+0x68>
      38: 927d6d2b     	and	x11, x9, #0x7ffffff8
      3c: 9100406d     	add	x13, x3, #0x10
      40: 9100402e     	add	x14, x1, #0x10
      44: 927d6d2f     	and	x15, x9, #0x7ffffff8
      48: ad7f85c0     	ldp	q0, q1, [x14, #-0x10]
      4c: f10021ef     	subs	x15, x15, #0x8
      50: 910081ce     	add	x14, x14, #0x20
      54: ad3f85a0     	stp	q0, q1, [x13, #-0x10]
      58: 910081ad     	add	x13, x13, #0x20
      5c: 54ffff61     	b.ne	0x48 <sgemm_tcopy_8+0x48>
      60: eb09017f     	cmp	x11, x9
      64: 54000140     	b.eq	0x8c <sgemm_tcopy_8+0x8c>
      68: 9b2c7d6d     	smull	x13, w11, w12
      6c: 8b0b086c     	add	x12, x3, x11, lsl #2
      70: cb0b012b     	sub	x11, x9, x11
      74: 8b0d082d     	add	x13, x1, x13, lsl #2
      78: bd4001a0     	ldr	s0, [x13]
      7c: f100056b     	subs	x11, x11, #0x1
      80: 8b0801ad     	add	x13, x13, x8
      84: bc004580     	str	s0, [x12], #0x4
      88: 54ffff81     	b.ne	0x78 <sgemm_tcopy_8+0x78>
      8c: 8b0a086b     	add	x11, x3, x10, lsl #2
      90: 9100102c     	add	x12, x1, #0x4
      94: aa0903ed     	mov	x13, x9
      98: bd400180     	ldr	s0, [x12]
      9c: f10005ad     	subs	x13, x13, #0x1
      a0: 8b08018c     	add	x12, x12, x8
      a4: bc004560     	str	s0, [x11], #0x4
      a8: 54ffff81     	b.ne	0x98 <sgemm_tcopy_8+0x98>
      ac: 8b0a0c6b     	add	x11, x3, x10, lsl #3
      b0: 9100202c     	add	x12, x1, #0x8
      b4: aa0903ed     	mov	x13, x9
      b8: bd400180     	ldr	s0, [x12]
      bc: f10005ad     	subs	x13, x13, #0x1
      c0: 8b08018c     	add	x12, x12, x8
      c4: bc004560     	str	s0, [x11], #0x4
      c8: 54ffff81     	b.ne	0xb8 <sgemm_tcopy_8+0xb8>
      cc: 5280018b     	mov	w11, #0xc               // =12
      d0: 9100302c     	add	x12, x1, #0xc
      d4: aa0903ed     	mov	x13, x9
      d8: 9b2b0d4b     	smaddl	x11, w10, w11, x3
      dc: bd400180     	ldr	s0, [x12]
      e0: f10005ad     	subs	x13, x13, #0x1
      e4: 8b08018c     	add	x12, x12, x8
      e8: bc004560     	str	s0, [x11], #0x4
      ec: 54ffff81     	b.ne	0xdc <sgemm_tcopy_8+0xdc>
      f0: 8b0a106b     	add	x11, x3, x10, lsl #4
      f4: 9100402c     	add	x12, x1, #0x10
      f8: aa0903ed     	mov	x13, x9
      fc: bd400180     	ldr	s0, [x12]
     100: f10005ad     	subs	x13, x13, #0x1
     104: 8b08018c     	add	x12, x12, x8
     108: bc004560     	str	s0, [x11], #0x4
     10c: 54ffff81     	b.ne	0xfc <sgemm_tcopy_8+0xfc>
     110: 5280028b     	mov	w11, #0x14              // =20
     114: 9100502c     	add	x12, x1, #0x14
     118: aa0903ed     	mov	x13, x9
     11c: 9b2b0d4b     	smaddl	x11, w10, w11, x3
     120: bd400180     	ldr	s0, [x12]
     124: f10005ad     	subs	x13, x13, #0x1
     128: 8b08018c     	add	x12, x12, x8
     12c: bc004560     	str	s0, [x11], #0x4
     130: 54ffff81     	b.ne	0x120 <sgemm_tcopy_8+0x120>
     134: 5280030b     	mov	w11, #0x18              // =24
     138: 9100602c     	add	x12, x1, #0x18
     13c: aa0903ed     	mov	x13, x9
     140: 9b2b0d4b     	smaddl	x11, w10, w11, x3
     144: bd400180     	ldr	s0, [x12]
     148: f10005ad     	subs	x13, x13, #0x1
     14c: 8b08018c     	add	x12, x12, x8
     150: bc004560     	str	s0, [x11], #0x4
     154: 54ffff81     	b.ne	0x144 <sgemm_tcopy_8+0x144>
     158: 5280038b     	mov	w11, #0x1c              // =28
     15c: 9b2b0d4a     	smaddl	x10, w10, w11, x3
     160: 9100702b     	add	x11, x1, #0x1c
     164: bd400160     	ldr	s0, [x11]
     168: f1000529     	subs	x9, x9, #0x1
     16c: 8b08016b     	add	x11, x11, x8
     170: bc004540     	str	s0, [x10], #0x4
     174: 54ffff81     	b.ne	0x164 <sgemm_tcopy_8+0x164>
     178: d65f03c0     	ret
