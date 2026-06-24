
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_blocked_no_pack>:
       0: d102c3ff     	sub	sp, sp, #0xb0
       4: a9057bfd     	stp	x29, x30, [sp, #0x50]
       8: a9066ffc     	stp	x28, x27, [sp, #0x60]
       c: a90767fa     	stp	x26, x25, [sp, #0x70]
      10: a9085ff8     	stp	x24, x23, [sp, #0x80]
      14: a90957f6     	stp	x22, x21, [sp, #0x90]
      18: a90a4ff4     	stp	x20, x19, [sp, #0xa0]
      1c: 7100041f     	cmp	w0, #0x1
      20: f90003e7     	str	x7, [sp]
      24: f90017e5     	str	x5, [sp, #0x28]
      28: f9001fe3     	str	x3, [sp, #0x38]
      2c: b9004fe2     	str	w2, [sp, #0x4c]
      30: b9001fe0     	str	w0, [sp, #0x1c]
      34: 5400156b     	b.lt	0x2e0 <sgemm_full_blocked_no_pack+0x2e0>
      38: 7100043f     	cmp	w1, #0x1
      3c: 5400152b     	b.lt	0x2e0 <sgemm_full_blocked_no_pack+0x2e0>
      40: b9401fe8     	ldr	w8, [sp, #0x1c]
      44: f9401fed     	ldr	x13, [sp, #0x38]
      48: 2a0103e9     	mov	w9, w1
      4c: b940b3ef     	ldr	w15, [sp, #0xb0]
      50: aa1f03ea     	mov	x10, xzr
      54: 927d6d2b     	and	x11, x9, #0x7ffffff8
      58: 2a0803f1     	mov	w17, w8
      5c: 937e7c88     	sbfiz	x8, x4, #2, #32
      60: 910041ac     	add	x12, x13, #0x10
      64: 14000006     	b	0x7c <sgemm_full_blocked_no_pack+0x7c>
      68: 9100054a     	add	x10, x10, #0x1
      6c: 8b08018c     	add	x12, x12, x8
      70: 8b0801ad     	add	x13, x13, x8
      74: eb11015f     	cmp	x10, x17
      78: 54000320     	b.eq	0xdc <sgemm_full_blocked_no_pack+0xdc>
      7c: 7100203f     	cmp	w1, #0x8
      80: 54000062     	b.hs	0x8c <sgemm_full_blocked_no_pack+0x8c>
      84: aa1f03f0     	mov	x16, xzr
      88: 1400000d     	b	0xbc <sgemm_full_blocked_no_pack+0xbc>
      8c: aa0c03ee     	mov	x14, x12
      90: 927d6d30     	and	x16, x9, #0x7ffffff8
      94: ad7f8dc2     	ldp	q2, q3, [x14, #-0x10]
      98: f1002210     	subs	x16, x16, #0x8
      9c: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
      a0: 4f819063     	fmul	v3.4s, v3.4s, v1.s[0]
      a4: ad3f8dc2     	stp	q2, q3, [x14, #-0x10]
      a8: 910081ce     	add	x14, x14, #0x20
      ac: 54ffff41     	b.ne	0x94 <sgemm_full_blocked_no_pack+0x94>
      b0: eb09017f     	cmp	x11, x9
      b4: 927d6d30     	and	x16, x9, #0x7ffffff8
      b8: 54fffd80     	b.eq	0x68 <sgemm_full_blocked_no_pack+0x68>
      bc: 8b1009ae     	add	x14, x13, x16, lsl #2
      c0: cb100130     	sub	x16, x9, x16
      c4: bd4001c2     	ldr	s2, [x14]
      c8: f1000610     	subs	x16, x16, #0x1
      cc: 1e220822     	fmul	s2, s1, s2
      d0: bc0045c2     	str	s2, [x14], #0x4
      d4: 54ffff81     	b.ne	0xc4 <sgemm_full_blocked_no_pack+0xc4>
      d8: 17ffffe4     	b	0x68 <sgemm_full_blocked_no_pack+0x68>
      dc: b9401fe8     	ldr	w8, [sp, #0x1c]
      e0: 7100051f     	cmp	w8, #0x1
      e4: 54000feb     	b.lt	0x2e0 <sgemm_full_blocked_no_pack+0x2e0>
      e8: b9404fe8     	ldr	w8, [sp, #0x4c]
      ec: 7100051f     	cmp	w8, #0x1
      f0: 54000f8b     	b.lt	0x2e0 <sgemm_full_blocked_no_pack+0x2e0>
      f4: 93797c88     	sbfiz	x8, x4, #7, #32
      f8: 93407cca     	sxtw	x10, w6
      fc: 937e7c8d     	sbfiz	x13, x4, #2, #32
     100: aa1f03ec     	mov	x12, xzr
     104: 52800412     	mov	w18, #0x20              // =32
     108: a900c7e8     	stp	x8, x17, [sp, #0x8]
     10c: 93797de8     	sbfiz	x8, x15, #7, #32
     110: 937e7def     	sbfiz	x15, x15, #2, #32
     114: f90023e8     	str	x8, [sp, #0x40]
     118: b9404fe8     	ldr	w8, [sp, #0x4c]
     11c: 2a0803f0     	mov	w16, w8
     120: f9401fe8     	ldr	x8, [sp, #0x38]
     124: 91004108     	add	x8, x8, #0x10
     128: f9001be8     	str	x8, [sp, #0x30]
     12c: 1400000b     	b	0x158 <sgemm_full_blocked_no_pack+0x158>
     130: a940c7eb     	ldp	x11, x17, [sp, #0x8]
     134: f9401be8     	ldr	x8, [sp, #0x30]
     138: f94013ec     	ldr	x12, [sp, #0x20]
     13c: 8b0b0108     	add	x8, x8, x11
     140: eb11019f     	cmp	x12, x17
     144: f9001be8     	str	x8, [sp, #0x30]
     148: f9401fe8     	ldr	x8, [sp, #0x38]
     14c: 8b0b0108     	add	x8, x8, x11
     150: f9001fe8     	str	x8, [sp, #0x38]
     154: 54000c62     	b.hs	0x2e0 <sgemm_full_blocked_no_pack+0x2e0>
     158: b9401fe8     	ldr	w8, [sp, #0x1c]
     15c: 9100818e     	add	x14, x12, #0x20
     160: 9100818b     	add	x11, x12, #0x20
     164: eb1101df     	cmp	x14, x17
     168: f90013eb     	str	x11, [sp, #0x20]
     16c: 4b0c0108     	sub	w8, w8, w12
     170: 1a928106     	csel	w6, w8, w18, hi
     174: 710004df     	cmp	w6, #0x1
     178: 54fffdcb     	b.lt	0x130 <sgemm_full_blocked_no_pack+0x130>
     17c: f94003eb     	ldr	x11, [sp]
     180: aa1f03e8     	mov	x8, xzr
     184: aa0b03e7     	mov	x7, x11
     188: 91004160     	add	x0, x11, #0x10
     18c: 14000007     	b	0x1a8 <sgemm_full_blocked_no_pack+0x1a8>
     190: f94023e8     	ldr	x8, [sp, #0x40]
     194: eb1002bf     	cmp	x21, x16
     198: 8b080000     	add	x0, x0, x8
     19c: 8b0800e7     	add	x7, x7, x8
     1a0: aa1503e8     	mov	x8, x21
     1a4: 54fffc62     	b.hs	0x130 <sgemm_full_blocked_no_pack+0x130>
     1a8: b9404feb     	ldr	w11, [sp, #0x4c]
     1ac: 91008115     	add	x21, x8, #0x20
     1b0: eb1002bf     	cmp	x21, x16
     1b4: 4b08016b     	sub	w11, w11, w8
     1b8: 1a928176     	csel	w22, w11, w18, hi
     1bc: 710006df     	cmp	w22, #0x1
     1c0: 54fffe8b     	b.lt	0x190 <sgemm_full_blocked_no_pack+0x190>
     1c4: a9428bee     	ldp	x14, x2, [sp, #0x28]
     1c8: aa1f03eb     	mov	x11, xzr
     1cc: f9401fe3     	ldr	x3, [sp, #0x38]
     1d0: aa0703f3     	mov	x19, x7
     1d4: aa0003e5     	mov	x5, x0
     1d8: 8b0809d7     	add	x23, x14, x8, lsl #2
     1dc: 14000008     	b	0x1fc <sgemm_full_blocked_no_pack+0x1fc>
     1e0: 91020042     	add	x2, x2, #0x80
     1e4: 910200a5     	add	x5, x5, #0x80
     1e8: eb09039f     	cmp	x28, x9
     1ec: 91020273     	add	x19, x19, #0x80
     1f0: 91020063     	add	x3, x3, #0x80
     1f4: aa1c03eb     	mov	x11, x28
     1f8: 54fffcc2     	b.hs	0x190 <sgemm_full_blocked_no_pack+0x190>
     1fc: 9100817c     	add	x28, x11, #0x20
     200: 4b0b0028     	sub	w8, w1, w11
     204: eb09039f     	cmp	x28, x9
     208: 1a92811d     	csel	w29, w8, w18, hi
     20c: 710007bf     	cmp	w29, #0x1
     210: 54fffe8b     	b.lt	0x1e0 <sgemm_full_blocked_no_pack+0x1e0>
     214: aa1f03fe     	mov	x30, xzr
     218: 927d6fab     	and	x11, x29, #0x7ffffff8
     21c: aa0303f8     	mov	x24, x3
     220: aa0203f1     	mov	x17, x2
     224: 14000006     	b	0x23c <sgemm_full_blocked_no_pack+0x23c>
     228: 910007de     	add	x30, x30, #0x1
     22c: 8b0d0231     	add	x17, x17, x13
     230: 8b0d0318     	add	x24, x24, x13
     234: eb0603df     	cmp	x30, x6
     238: 54fffd42     	b.hs	0x1e0 <sgemm_full_blocked_no_pack+0x1e0>
     23c: 8b0c03ce     	add	x14, x30, x12
     240: aa1f03e8     	mov	x8, xzr
     244: aa1303f9     	mov	x25, x19
     248: 9b0a7dce     	mul	x14, x14, x10
     24c: aa0503f4     	mov	x20, x5
     250: 8b0e0ae4     	add	x4, x23, x14, lsl #2
     254: 14000006     	b	0x26c <sgemm_full_blocked_no_pack+0x26c>
     258: 91000508     	add	x8, x8, #0x1
     25c: 8b0f0294     	add	x20, x20, x15
     260: 8b0f0339     	add	x25, x25, x15
     264: eb16011f     	cmp	x8, x22
     268: 54fffe02     	b.hs	0x228 <sgemm_full_blocked_no_pack+0x228>
     26c: bc687881     	ldr	s1, [x4, x8, lsl #2]
     270: 710023bf     	cmp	w29, #0x8
     274: 1e210801     	fmul	s1, s0, s1
     278: 54000062     	b.hs	0x284 <sgemm_full_blocked_no_pack+0x284>
     27c: aa1f03ee     	mov	x14, xzr
     280: 14000010     	b	0x2c0 <sgemm_full_blocked_no_pack+0x2c0>
     284: aa1403fa     	mov	x26, x20
     288: aa1103fb     	mov	x27, x17
     28c: 927d6fae     	and	x14, x29, #0x7ffffff8
     290: ad7f9762     	ldp	q2, q5, [x27, #-0x10]
     294: f10021ce     	subs	x14, x14, #0x8
     298: ad7f9343     	ldp	q3, q4, [x26, #-0x10]
     29c: 9100835a     	add	x26, x26, #0x20
     2a0: 4f811062     	fmla	v2.4s, v3.4s, v1.s[0]
     2a4: 4f811085     	fmla	v5.4s, v4.4s, v1.s[0]
     2a8: ad3f9762     	stp	q2, q5, [x27, #-0x10]
     2ac: 9100837b     	add	x27, x27, #0x20
     2b0: 54ffff01     	b.ne	0x290 <sgemm_full_blocked_no_pack+0x290>
     2b4: eb1d017f     	cmp	x11, x29
     2b8: 927d6fae     	and	x14, x29, #0x7ffffff8
     2bc: 54fffce0     	b.eq	0x258 <sgemm_full_blocked_no_pack+0x258>
     2c0: bc6e7b22     	ldr	s2, [x25, x14, lsl #2]
     2c4: bc6e7b03     	ldr	s3, [x24, x14, lsl #2]
     2c8: 1f020c22     	fmadd	s2, s1, s2, s3
     2cc: bc2e7b02     	str	s2, [x24, x14, lsl #2]
     2d0: 910005ce     	add	x14, x14, #0x1
     2d4: eb1d01df     	cmp	x14, x29
     2d8: 54ffff43     	b.lo	0x2c0 <sgemm_full_blocked_no_pack+0x2c0>
     2dc: 17ffffdf     	b	0x258 <sgemm_full_blocked_no_pack+0x258>
     2e0: a94a4ff4     	ldp	x20, x19, [sp, #0xa0]
     2e4: a94957f6     	ldp	x22, x21, [sp, #0x90]
     2e8: a9485ff8     	ldp	x24, x23, [sp, #0x80]
     2ec: a94767fa     	ldp	x26, x25, [sp, #0x70]
     2f0: a9466ffc     	ldp	x28, x27, [sp, #0x60]
     2f4: a9457bfd     	ldp	x29, x30, [sp, #0x50]
     2f8: 9102c3ff     	add	sp, sp, #0xb0
     2fc: d65f03c0     	ret
