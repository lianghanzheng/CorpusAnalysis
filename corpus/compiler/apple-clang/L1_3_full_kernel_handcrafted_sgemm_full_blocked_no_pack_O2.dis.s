
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_no_pack>:
       0: d10303ff     	sub	sp, sp, #0xc0
       4: a9067bfd     	stp	x29, x30, [sp, #0x60]
       8: a9076ffc     	stp	x28, x27, [sp, #0x70]
       c: a90867fa     	stp	x26, x25, [sp, #0x80]
      10: a9095ff8     	stp	x24, x23, [sp, #0x90]
      14: a90a57f6     	stp	x22, x21, [sp, #0xa0]
      18: a90b4ff4     	stp	x20, x19, [sp, #0xb0]
      1c: 7100041f     	cmp	w0, #0x1
      20: f9000fe7     	str	x7, [sp, #0x18]
      24: f9002be3     	str	x3, [sp, #0x50]
      28: a9038be5     	stp	x5, x2, [sp, #0x38]
      2c: b90017e0     	str	w0, [sp, #0x14]
      30: 5400168b     	b.lt	0x300 <sgemm_full_blocked_no_pack+0x300>
      34: b94017ea     	ldr	w10, [sp, #0x14]
      38: f9402bef     	ldr	x15, [sp, #0x50]
      3c: 93407c88     	sxtw	x8, w4
      40: b940c3ed     	ldr	w13, [sp, #0xc0]
      44: 937e7c8b     	sbfiz	x11, x4, #2, #32
      48: aa1f03e9     	mov	x9, xzr
      4c: 2a0a03ea     	mov	w10, w10
      50: 910041ee     	add	x14, x15, #0x10
      54: f9001bea     	str	x10, [sp, #0x30]
      58: 2a0103ea     	mov	w10, w1
      5c: 927d6d4c     	and	x12, x10, #0x7ffffff8
      60: 14000007     	b	0x7c <sgemm_full_blocked_no_pack+0x7c>
      64: f9401bf0     	ldr	x16, [sp, #0x30]
      68: 91000529     	add	x9, x9, #0x1
      6c: 8b0b01ce     	add	x14, x14, x11
      70: 8b0b01ef     	add	x15, x15, x11
      74: eb10013f     	cmp	x9, x16
      78: 54000360     	b.eq	0xe4 <sgemm_full_blocked_no_pack+0xe4>
      7c: 7100043f     	cmp	w1, #0x1
      80: 54ffff2b     	b.lt	0x64 <sgemm_full_blocked_no_pack+0x64>
      84: 7100203f     	cmp	w1, #0x8
      88: aa0c03f0     	mov	x16, x12
      8c: aa0e03f1     	mov	x17, x14
      90: 54000062     	b.hs	0x9c <sgemm_full_blocked_no_pack+0x9c>
      94: aa1f03f1     	mov	x17, xzr
      98: 1400000b     	b	0xc4 <sgemm_full_blocked_no_pack+0xc4>
      9c: ad7f8e22     	ldp	q2, q3, [x17, #-0x10]
      a0: f1002210     	subs	x16, x16, #0x8
      a4: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
      a8: 4f819063     	fmul	v3.4s, v3.4s, v1.s[0]
      ac: ad3f8e22     	stp	q2, q3, [x17, #-0x10]
      b0: 91008231     	add	x17, x17, #0x20
      b4: 54ffff41     	b.ne	0x9c <sgemm_full_blocked_no_pack+0x9c>
      b8: eb0a019f     	cmp	x12, x10
      bc: aa0c03f1     	mov	x17, x12
      c0: 54fffd20     	b.eq	0x64 <sgemm_full_blocked_no_pack+0x64>
      c4: 8b1109f0     	add	x16, x15, x17, lsl #2
      c8: cb110151     	sub	x17, x10, x17
      cc: bd400202     	ldr	s2, [x16]
      d0: f1000631     	subs	x17, x17, #0x1
      d4: 1e210842     	fmul	s2, s2, s1
      d8: bc004602     	str	s2, [x16], #0x4
      dc: 54ffff81     	b.ne	0xcc <sgemm_full_blocked_no_pack+0xcc>
      e0: 17ffffe1     	b	0x64 <sgemm_full_blocked_no_pack+0x64>
      e4: f94023eb     	ldr	x11, [sp, #0x40]
      e8: d37ef510     	lsl	x16, x8, #2
      ec: aa1f03ee     	mov	x14, xzr
      f0: 93407cc9     	sxtw	x9, w6
      f4: 93407c2a     	sxtw	x10, w1
      f8: 93797dac     	sbfiz	x12, x13, #7, #32
      fc: 93407d6b     	sxtw	x11, w11
     100: 937e7dad     	sbfiz	x13, x13, #2, #32
     104: 52800404     	mov	w4, #0x20               // =32
     108: f9002feb     	str	x11, [sp, #0x58]
     10c: d379e10b     	lsl	x11, x8, #7
     110: f9400fe8     	ldr	x8, [sp, #0x18]
     114: 91004108     	add	x8, x8, #0x10
     118: f90013eb     	str	x11, [sp, #0x20]
     11c: f90007e8     	str	x8, [sp, #0x8]
     120: f9402be8     	ldr	x8, [sp, #0x50]
     124: 91004108     	add	x8, x8, #0x10
     128: f90027e8     	str	x8, [sp, #0x48]
     12c: 1400000b     	b	0x158 <sgemm_full_blocked_no_pack+0x158>
     130: a942a3ee     	ldp	x14, x8, [sp, #0x28]
     134: f94013eb     	ldr	x11, [sp, #0x20]
     138: eb0801df     	cmp	x14, x8
     13c: f94027e8     	ldr	x8, [sp, #0x48]
     140: 8b0b0108     	add	x8, x8, x11
     144: f90027e8     	str	x8, [sp, #0x48]
     148: f9402be8     	ldr	x8, [sp, #0x50]
     14c: 8b0b0108     	add	x8, x8, x11
     150: f9002be8     	str	x8, [sp, #0x50]
     154: 54000d62     	b.hs	0x300 <sgemm_full_blocked_no_pack+0x300>
     158: f94023e8     	ldr	x8, [sp, #0x40]
     15c: 7100051f     	cmp	w8, #0x1
     160: 910081c8     	add	x8, x14, #0x20
     164: f90017e8     	str	x8, [sp, #0x28]
     168: 54fffe4b     	b.lt	0x130 <sgemm_full_blocked_no_pack+0x130>
     16c: a942bff1     	ldp	x17, x15, [sp, #0x28]
     170: aa1f03e8     	mov	x8, xzr
     174: b94017eb     	ldr	w11, [sp, #0x14]
     178: f9400fe0     	ldr	x0, [sp, #0x18]
     17c: 4b0e016b     	sub	w11, w11, w14
     180: eb0f023f     	cmp	x17, x15
     184: 1a84816b     	csel	w11, w11, w4, hi
     188: 93407d73     	sxtw	x19, w11
     18c: f94007eb     	ldr	x11, [sp, #0x8]
     190: 14000007     	b	0x1ac <sgemm_full_blocked_no_pack+0x1ac>
     194: f9402fe8     	ldr	x8, [sp, #0x58]
     198: 8b0c016b     	add	x11, x11, x12
     19c: 8b0c0000     	add	x0, x0, x12
     1a0: eb0802df     	cmp	x22, x8
     1a4: aa1603e8     	mov	x8, x22
     1a8: 54fffc4a     	b.ge	0x130 <sgemm_full_blocked_no_pack+0x130>
     1ac: 7100043f     	cmp	w1, #0x1
     1b0: 91008116     	add	x22, x8, #0x20
     1b4: 54ffff0b     	b.lt	0x194 <sgemm_full_blocked_no_pack+0x194>
     1b8: a9440bf1     	ldp	x17, x2, [sp, #0x40]
     1bc: aa1f03ef     	mov	x15, xzr
     1c0: a9454be3     	ldp	x3, x18, [sp, #0x50]
     1c4: aa0003f4     	mov	x20, x0
     1c8: aa0b03e5     	mov	x5, x11
     1cc: 4b080231     	sub	w17, w17, w8
     1d0: eb1202df     	cmp	x22, x18
     1d4: f9401ff2     	ldr	x18, [sp, #0x38]
     1d8: 1a84c231     	csel	w17, w17, w4, gt
     1dc: 8b080a57     	add	x23, x18, x8, lsl #2
     1e0: 93407e38     	sxtw	x24, w17
     1e4: 14000008     	b	0x204 <sgemm_full_blocked_no_pack+0x204>
     1e8: 910200a5     	add	x5, x5, #0x80
     1ec: 91020042     	add	x2, x2, #0x80
     1f0: eb0a03bf     	cmp	x29, x10
     1f4: 91020063     	add	x3, x3, #0x80
     1f8: 91020294     	add	x20, x20, #0x80
     1fc: aa1d03ef     	mov	x15, x29
     200: 54fffcaa     	b.ge	0x194 <sgemm_full_blocked_no_pack+0x194>
     204: 7100067f     	cmp	w19, #0x1
     208: 910081fd     	add	x29, x15, #0x20
     20c: 54fffeeb     	b.lt	0x1e8 <sgemm_full_blocked_no_pack+0x1e8>
     210: 4b0f0028     	sub	w8, w1, w15
     214: eb0a03bf     	cmp	x29, x10
     218: aa1f03fe     	mov	x30, xzr
     21c: 1a84c108     	csel	w8, w8, w4, gt
     220: aa0303fa     	mov	x26, x3
     224: aa0203f2     	mov	x18, x2
     228: 93407d11     	sxtw	x17, w8
     22c: 927d6e28     	and	x8, x17, #0x7ffffff8
     230: 14000006     	b	0x248 <sgemm_full_blocked_no_pack+0x248>
     234: 910007de     	add	x30, x30, #0x1
     238: 8b100252     	add	x18, x18, x16
     23c: 8b10035a     	add	x26, x26, x16
     240: eb1303df     	cmp	x30, x19
     244: 54fffd2a     	b.ge	0x1e8 <sgemm_full_blocked_no_pack+0x1e8>
     248: 7100071f     	cmp	w24, #0x1
     24c: 54ffff4b     	b.lt	0x234 <sgemm_full_blocked_no_pack+0x234>
     250: 8b0e03c6     	add	x6, x30, x14
     254: aa1f03ef     	mov	x15, xzr
     258: aa1403f9     	mov	x25, x20
     25c: 9b097cc6     	mul	x6, x6, x9
     260: aa0503f5     	mov	x21, x5
     264: 8b060ae6     	add	x6, x23, x6, lsl #2
     268: 14000006     	b	0x280 <sgemm_full_blocked_no_pack+0x280>
     26c: 910005ef     	add	x15, x15, #0x1
     270: 8b0d02b5     	add	x21, x21, x13
     274: 8b0d0339     	add	x25, x25, x13
     278: eb1801ff     	cmp	x15, x24
     27c: 54fffdca     	b.ge	0x234 <sgemm_full_blocked_no_pack+0x234>
     280: 7100063f     	cmp	w17, #0x1
     284: 54ffff4b     	b.lt	0x26c <sgemm_full_blocked_no_pack+0x26c>
     288: bc6f78c1     	ldr	s1, [x6, x15, lsl #2]
     28c: 71001e3f     	cmp	w17, #0x7
     290: 1e200821     	fmul	s1, s1, s0
     294: 54000068     	b.hi	0x2a0 <sgemm_full_blocked_no_pack+0x2a0>
     298: aa1f03e7     	mov	x7, xzr
     29c: 14000011     	b	0x2e0 <sgemm_full_blocked_no_pack+0x2e0>
     2a0: 4e040422     	dup	v2.4s, v1.s[0]
     2a4: aa0803e7     	mov	x7, x8
     2a8: aa1203fb     	mov	x27, x18
     2ac: aa1503fc     	mov	x28, x21
     2b0: ad7f9b63     	ldp	q3, q6, [x27, #-0x10]
     2b4: f10020e7     	subs	x7, x7, #0x8
     2b8: ad7f9784     	ldp	q4, q5, [x28, #-0x10]
     2bc: 9100839c     	add	x28, x28, #0x20
     2c0: 4e22cc83     	fmla	v3.4s, v4.4s, v2.4s
     2c4: 4e22cca6     	fmla	v6.4s, v5.4s, v2.4s
     2c8: ad3f9b63     	stp	q3, q6, [x27, #-0x10]
     2cc: 9100837b     	add	x27, x27, #0x20
     2d0: 54ffff01     	b.ne	0x2b0 <sgemm_full_blocked_no_pack+0x2b0>
     2d4: eb11011f     	cmp	x8, x17
     2d8: aa0803e7     	mov	x7, x8
     2dc: 54fffc80     	b.eq	0x26c <sgemm_full_blocked_no_pack+0x26c>
     2e0: bc677b22     	ldr	s2, [x25, x7, lsl #2]
     2e4: bc677b43     	ldr	s3, [x26, x7, lsl #2]
     2e8: 1f020c22     	fmadd	s2, s1, s2, s3
     2ec: bc277b42     	str	s2, [x26, x7, lsl #2]
     2f0: 910004e7     	add	x7, x7, #0x1
     2f4: eb1100ff     	cmp	x7, x17
     2f8: 54ffff4b     	b.lt	0x2e0 <sgemm_full_blocked_no_pack+0x2e0>
     2fc: 17ffffdc     	b	0x26c <sgemm_full_blocked_no_pack+0x26c>
     300: a94b4ff4     	ldp	x20, x19, [sp, #0xb0]
     304: a94a57f6     	ldp	x22, x21, [sp, #0xa0]
     308: a9495ff8     	ldp	x24, x23, [sp, #0x90]
     30c: a94867fa     	ldp	x26, x25, [sp, #0x80]
     310: a9476ffc     	ldp	x28, x27, [sp, #0x70]
     314: a9467bfd     	ldp	x29, x30, [sp, #0x60]
     318: 910303ff     	add	sp, sp, #0xc0
     31c: d65f03c0     	ret
