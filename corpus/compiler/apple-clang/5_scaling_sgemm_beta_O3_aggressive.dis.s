
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_beta>:
       0: 7100041f     	cmp	w0, #0x1
       4: 54000bab     	b.lt	0x178 <sgemm_beta+0x178>
       8: 7100043f     	cmp	w1, #0x1
       c: 54000b6b     	b.lt	0x178 <sgemm_beta+0x178>
      10: 93407c6c     	sxtw	x12, w3
      14: 71001c3f     	cmp	w1, #0x7
      18: 2a0003e8     	mov	w8, w0
      1c: 54000528     	b.hi	0xc0 <sgemm_beta+0xc0>
      20: d37ef589     	lsl	x9, x12, #2
      24: 9100304a     	add	x10, x2, #0xc
      28: 14000004     	b	0x38 <sgemm_beta+0x38>
      2c: f1000508     	subs	x8, x8, #0x1
      30: 8b09014a     	add	x10, x10, x9
      34: 54000a20     	b.eq	0x178 <sgemm_beta+0x178>
      38: bc5f4141     	ldur	s1, [x10, #-0xc]
      3c: 7100043f     	cmp	w1, #0x1
      40: 1e200821     	fmul	s1, s1, s0
      44: bc1f4141     	stur	s1, [x10, #-0xc]
      48: 54ffff20     	b.eq	0x2c <sgemm_beta+0x2c>
      4c: bc5f8141     	ldur	s1, [x10, #-0x8]
      50: 7100083f     	cmp	w1, #0x2
      54: 1e200821     	fmul	s1, s1, s0
      58: bc1f8141     	stur	s1, [x10, #-0x8]
      5c: 54fffe80     	b.eq	0x2c <sgemm_beta+0x2c>
      60: bc5fc141     	ldur	s1, [x10, #-0x4]
      64: 71000c3f     	cmp	w1, #0x3
      68: 1e200821     	fmul	s1, s1, s0
      6c: bc1fc141     	stur	s1, [x10, #-0x4]
      70: 54fffde0     	b.eq	0x2c <sgemm_beta+0x2c>
      74: bd400141     	ldr	s1, [x10]
      78: 7100103f     	cmp	w1, #0x4
      7c: 1e200821     	fmul	s1, s1, s0
      80: bd000141     	str	s1, [x10]
      84: 54fffd40     	b.eq	0x2c <sgemm_beta+0x2c>
      88: bd400541     	ldr	s1, [x10, #0x4]
      8c: 7100143f     	cmp	w1, #0x5
      90: 1e200821     	fmul	s1, s1, s0
      94: bd000541     	str	s1, [x10, #0x4]
      98: 54fffca0     	b.eq	0x2c <sgemm_beta+0x2c>
      9c: bd400941     	ldr	s1, [x10, #0x8]
      a0: 7100183f     	cmp	w1, #0x6
      a4: 1e200821     	fmul	s1, s1, s0
      a8: bd000941     	str	s1, [x10, #0x8]
      ac: 54fffc00     	b.eq	0x2c <sgemm_beta+0x2c>
      b0: bd400d41     	ldr	s1, [x10, #0xc]
      b4: 1e200821     	fmul	s1, s1, s0
      b8: bd000d41     	str	s1, [x10, #0xc]
      bc: 17ffffdc     	b	0x2c <sgemm_beta+0x2c>
      c0: 2a0103ed     	mov	w13, w1
      c4: 927d6da9     	and	x9, x13, #0x7ffffff8
      c8: eb0901aa     	subs	x10, x13, x9
      cc: 54000221     	b.ne	0x110 <sgemm_beta+0x110>
      d0: d37ef58b     	lsl	x11, x12, #2
      d4: 9100404c     	add	x12, x2, #0x10
      d8: aa0c03ed     	mov	x13, x12
      dc: aa0903ee     	mov	x14, x9
      e0: ad7f89a1     	ldp	q1, q2, [x13, #-0x10]
      e4: f10021ce     	subs	x14, x14, #0x8
      e8: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
      ec: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
      f0: ad3f89a1     	stp	q1, q2, [x13, #-0x10]
      f4: 910081ad     	add	x13, x13, #0x20
      f8: 54ffff41     	b.ne	0xe0 <sgemm_beta+0xe0>
      fc: 9100054a     	add	x10, x10, #0x1
     100: 8b0b018c     	add	x12, x12, x11
     104: eb08015f     	cmp	x10, x8
     108: 54fffe81     	b.ne	0xd8 <sgemm_beta+0xd8>
     10c: 1400001b     	b	0x178 <sgemm_beta+0x178>
     110: d34379ad     	ubfx	x13, x13, #3, #28
     114: d37ef58c     	lsl	x12, x12, #2
     118: aa1f03eb     	mov	x11, xzr
     11c: 9100404e     	add	x14, x2, #0x10
     120: 8b0d144d     	add	x13, x2, x13, lsl #5
     124: aa0903ef     	mov	x15, x9
     128: aa0e03f0     	mov	x16, x14
     12c: ad7f8a01     	ldp	q1, q2, [x16, #-0x10]
     130: f10021ef     	subs	x15, x15, #0x8
     134: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
     138: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
     13c: ad3f8a01     	stp	q1, q2, [x16, #-0x10]
     140: 91008210     	add	x16, x16, #0x20
     144: 54ffff41     	b.ne	0x12c <sgemm_beta+0x12c>
     148: aa0a03ef     	mov	x15, x10
     14c: aa0d03f0     	mov	x16, x13
     150: bd400201     	ldr	s1, [x16]
     154: f10005ef     	subs	x15, x15, #0x1
     158: 1e200821     	fmul	s1, s1, s0
     15c: bc004601     	str	s1, [x16], #0x4
     160: 54ffff81     	b.ne	0x150 <sgemm_beta+0x150>
     164: 9100056b     	add	x11, x11, #0x1
     168: 8b0c01ce     	add	x14, x14, x12
     16c: 8b0c01ad     	add	x13, x13, x12
     170: eb08017f     	cmp	x11, x8
     174: 54fffd81     	b.ne	0x124 <sgemm_beta+0x124>
     178: d65f03c0     	ret
