
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive_polybench>:
       0: d10183ff     	sub	sp, sp, #0x60
       4: b9005fe0     	str	w0, [sp, #0x5c]
       8: b9005be1     	str	w1, [sp, #0x58]
       c: b90057e2     	str	w2, [sp, #0x54]
      10: bd0053e0     	str	s0, [sp, #0x50]
      14: bd004fe1     	str	s1, [sp, #0x4c]
      18: f90023e3     	str	x3, [sp, #0x40]
      1c: f9001fe4     	str	x4, [sp, #0x38]
      20: f9001be5     	str	x5, [sp, #0x30]
      24: b9405be8     	ldr	w8, [sp, #0x58]
      28: f90007e8     	str	x8, [sp, #0x8]
      2c: b94057e8     	ldr	w8, [sp, #0x54]
      30: f9000be8     	str	x8, [sp, #0x10]
      34: b9405be8     	ldr	w8, [sp, #0x58]
      38: f9000fe8     	str	x8, [sp, #0x18]
      3c: b9002fff     	str	wzr, [sp, #0x2c]
      40: 14000001     	b	0x44 <sgemm_full_naive_polybench+0x44>
      44: b9402fe8     	ldr	w8, [sp, #0x2c]
      48: b9405fe9     	ldr	w9, [sp, #0x5c]
      4c: 6b090108     	subs	w8, w8, w9
      50: 540009ca     	b.ge	0x188 <sgemm_full_naive_polybench+0x188>
      54: 14000001     	b	0x58 <sgemm_full_naive_polybench+0x58>
      58: b9002bff     	str	wzr, [sp, #0x28]
      5c: 14000001     	b	0x60 <sgemm_full_naive_polybench+0x60>
      60: b9402be8     	ldr	w8, [sp, #0x28]
      64: b9405be9     	ldr	w9, [sp, #0x58]
      68: 6b090108     	subs	w8, w8, w9
      6c: 5400022a     	b.ge	0xb0 <sgemm_full_naive_polybench+0xb0>
      70: 14000001     	b	0x74 <sgemm_full_naive_polybench+0x74>
      74: f94007ea     	ldr	x10, [sp, #0x8]
      78: bd404fe1     	ldr	s1, [sp, #0x4c]
      7c: f94023e8     	ldr	x8, [sp, #0x40]
      80: b9802fe9     	ldrsw	x9, [sp, #0x2c]
      84: 9b0a7d29     	mul	x9, x9, x10
      88: 8b090908     	add	x8, x8, x9, lsl #2
      8c: b9802be9     	ldrsw	x9, [sp, #0x28]
      90: bc697900     	ldr	s0, [x8, x9, lsl #2]
      94: 1e210800     	fmul	s0, s0, s1
      98: bc297900     	str	s0, [x8, x9, lsl #2]
      9c: 14000001     	b	0xa0 <sgemm_full_naive_polybench+0xa0>
      a0: b9402be8     	ldr	w8, [sp, #0x28]
      a4: 11000508     	add	w8, w8, #0x1
      a8: b9002be8     	str	w8, [sp, #0x28]
      ac: 17ffffed     	b	0x60 <sgemm_full_naive_polybench+0x60>
      b0: b90027ff     	str	wzr, [sp, #0x24]
      b4: 14000001     	b	0xb8 <sgemm_full_naive_polybench+0xb8>
      b8: b94027e8     	ldr	w8, [sp, #0x24]
      bc: b94057e9     	ldr	w9, [sp, #0x54]
      c0: 6b090108     	subs	w8, w8, w9
      c4: 5400058a     	b.ge	0x174 <sgemm_full_naive_polybench+0x174>
      c8: 14000001     	b	0xcc <sgemm_full_naive_polybench+0xcc>
      cc: b9002bff     	str	wzr, [sp, #0x28]
      d0: 14000001     	b	0xd4 <sgemm_full_naive_polybench+0xd4>
      d4: b9402be8     	ldr	w8, [sp, #0x28]
      d8: b9405be9     	ldr	w9, [sp, #0x58]
      dc: 6b090108     	subs	w8, w8, w9
      e0: 5400040a     	b.ge	0x160 <sgemm_full_naive_polybench+0x160>
      e4: 14000001     	b	0xe8 <sgemm_full_naive_polybench+0xe8>
      e8: f94007ea     	ldr	x10, [sp, #0x8]
      ec: f9400feb     	ldr	x11, [sp, #0x18]
      f0: f9400bec     	ldr	x12, [sp, #0x10]
      f4: bd4053e0     	ldr	s0, [sp, #0x50]
      f8: f9401fe8     	ldr	x8, [sp, #0x38]
      fc: b9802fe9     	ldrsw	x9, [sp, #0x2c]
     100: 9b0c7d29     	mul	x9, x9, x12
     104: 8b090908     	add	x8, x8, x9, lsl #2
     108: b98027e9     	ldrsw	x9, [sp, #0x24]
     10c: bc697901     	ldr	s1, [x8, x9, lsl #2]
     110: 1e210800     	fmul	s0, s0, s1
     114: f9401be8     	ldr	x8, [sp, #0x30]
     118: b98027e9     	ldrsw	x9, [sp, #0x24]
     11c: 9b0b7d29     	mul	x9, x9, x11
     120: 8b090908     	add	x8, x8, x9, lsl #2
     124: b9802be9     	ldrsw	x9, [sp, #0x28]
     128: bc697901     	ldr	s1, [x8, x9, lsl #2]
     12c: f94023e8     	ldr	x8, [sp, #0x40]
     130: b9802fe9     	ldrsw	x9, [sp, #0x2c]
     134: 9b0a7d29     	mul	x9, x9, x10
     138: 8b090908     	add	x8, x8, x9, lsl #2
     13c: b9802be9     	ldrsw	x9, [sp, #0x28]
     140: bc697902     	ldr	s2, [x8, x9, lsl #2]
     144: 1f010800     	fmadd	s0, s0, s1, s2
     148: bc297900     	str	s0, [x8, x9, lsl #2]
     14c: 14000001     	b	0x150 <sgemm_full_naive_polybench+0x150>
     150: b9402be8     	ldr	w8, [sp, #0x28]
     154: 11000508     	add	w8, w8, #0x1
     158: b9002be8     	str	w8, [sp, #0x28]
     15c: 17ffffde     	b	0xd4 <sgemm_full_naive_polybench+0xd4>
     160: 14000001     	b	0x164 <sgemm_full_naive_polybench+0x164>
     164: b94027e8     	ldr	w8, [sp, #0x24]
     168: 11000508     	add	w8, w8, #0x1
     16c: b90027e8     	str	w8, [sp, #0x24]
     170: 17ffffd2     	b	0xb8 <sgemm_full_naive_polybench+0xb8>
     174: 14000001     	b	0x178 <sgemm_full_naive_polybench+0x178>
     178: b9402fe8     	ldr	w8, [sp, #0x2c]
     17c: 11000508     	add	w8, w8, #0x1
     180: b9002fe8     	str	w8, [sp, #0x2c]
     184: 17ffffb0     	b	0x44 <sgemm_full_naive_polybench+0x44>
     188: 910183ff     	add	sp, sp, #0x60
     18c: d65f03c0     	ret
