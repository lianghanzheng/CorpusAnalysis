
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_reference_axpy>:
       0: d10203ff     	sub	sp, sp, #0x80
       4: b94083e8     	ldr	w8, [sp, #0x80]
       8: b9007fe0     	str	w0, [sp, #0x7c]
       c: b9007be1     	str	w1, [sp, #0x78]
      10: b90077e2     	str	w2, [sp, #0x74]
      14: bd0073e0     	str	s0, [sp, #0x70]
      18: bd006fe1     	str	s1, [sp, #0x6c]
      1c: f90033e3     	str	x3, [sp, #0x60]
      20: b9005fe4     	str	w4, [sp, #0x5c]
      24: f9002be5     	str	x5, [sp, #0x50]
      28: b9004fe6     	str	w6, [sp, #0x4c]
      2c: f90023e7     	str	x7, [sp, #0x40]
      30: b9003fe8     	str	w8, [sp, #0x3c]
      34: bd406fe0     	ldr	s0, [sp, #0x6c]
      38: 1e202008     	fcmp	s0, #0.0
      3c: 54000461     	b.ne	0xc8 <sgemm_full_reference_axpy+0xc8>
      40: 14000001     	b	0x44 <sgemm_full_reference_axpy+0x44>
      44: b9003bff     	str	wzr, [sp, #0x38]
      48: 14000001     	b	0x4c <sgemm_full_reference_axpy+0x4c>
      4c: b9403be8     	ldr	w8, [sp, #0x38]
      50: b9407fe9     	ldr	w9, [sp, #0x7c]
      54: 6b090108     	subs	w8, w8, w9
      58: 5400036a     	b.ge	0xc4 <sgemm_full_reference_axpy+0xc4>
      5c: 14000001     	b	0x60 <sgemm_full_reference_axpy+0x60>
      60: b90037ff     	str	wzr, [sp, #0x34]
      64: 14000001     	b	0x68 <sgemm_full_reference_axpy+0x68>
      68: b94037e8     	ldr	w8, [sp, #0x34]
      6c: b9407be9     	ldr	w9, [sp, #0x78]
      70: 6b090108     	subs	w8, w8, w9
      74: 540001ea     	b.ge	0xb0 <sgemm_full_reference_axpy+0xb0>
      78: 14000001     	b	0x7c <sgemm_full_reference_axpy+0x7c>
      7c: f94033e8     	ldr	x8, [sp, #0x60]
      80: b9403be9     	ldr	w9, [sp, #0x38]
      84: b9405fea     	ldr	w10, [sp, #0x5c]
      88: 1b0a7d29     	mul	w9, w9, w10
      8c: b94037ea     	ldr	w10, [sp, #0x34]
      90: 0b0a0129     	add	w9, w9, w10
      94: 2f00e400     	movi	d0, #0000000000000000
      98: bc29d900     	str	s0, [x8, w9, sxtw #2]
      9c: 14000001     	b	0xa0 <sgemm_full_reference_axpy+0xa0>
      a0: b94037e8     	ldr	w8, [sp, #0x34]
      a4: 11000508     	add	w8, w8, #0x1
      a8: b90037e8     	str	w8, [sp, #0x34]
      ac: 17ffffef     	b	0x68 <sgemm_full_reference_axpy+0x68>
      b0: 14000001     	b	0xb4 <sgemm_full_reference_axpy+0xb4>
      b4: b9403be8     	ldr	w8, [sp, #0x38]
      b8: 11000508     	add	w8, w8, #0x1
      bc: b9003be8     	str	w8, [sp, #0x38]
      c0: 17ffffe3     	b	0x4c <sgemm_full_reference_axpy+0x4c>
      c4: 1400002a     	b	0x16c <sgemm_full_reference_axpy+0x16c>
      c8: bd406fe0     	ldr	s0, [sp, #0x6c]
      cc: 1e2e1001     	fmov	s1, #1.00000000
      d0: 1e212000     	fcmp	s0, s1
      d4: 540004a0     	b.eq	0x168 <sgemm_full_reference_axpy+0x168>
      d8: 14000001     	b	0xdc <sgemm_full_reference_axpy+0xdc>
      dc: b90033ff     	str	wzr, [sp, #0x30]
      e0: 14000001     	b	0xe4 <sgemm_full_reference_axpy+0xe4>
      e4: b94033e8     	ldr	w8, [sp, #0x30]
      e8: b9407fe9     	ldr	w9, [sp, #0x7c]
      ec: 6b090108     	subs	w8, w8, w9
      f0: 540003aa     	b.ge	0x164 <sgemm_full_reference_axpy+0x164>
      f4: 14000001     	b	0xf8 <sgemm_full_reference_axpy+0xf8>
      f8: b9002fff     	str	wzr, [sp, #0x2c]
      fc: 14000001     	b	0x100 <sgemm_full_reference_axpy+0x100>
     100: b9402fe8     	ldr	w8, [sp, #0x2c]
     104: b9407be9     	ldr	w9, [sp, #0x78]
     108: 6b090108     	subs	w8, w8, w9
     10c: 5400022a     	b.ge	0x150 <sgemm_full_reference_axpy+0x150>
     110: 14000001     	b	0x114 <sgemm_full_reference_axpy+0x114>
     114: bd406fe1     	ldr	s1, [sp, #0x6c]
     118: f94033e8     	ldr	x8, [sp, #0x60]
     11c: b94033e9     	ldr	w9, [sp, #0x30]
     120: b9405fea     	ldr	w10, [sp, #0x5c]
     124: 1b0a7d29     	mul	w9, w9, w10
     128: b9402fea     	ldr	w10, [sp, #0x2c]
     12c: 0b0a0129     	add	w9, w9, w10
     130: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     134: 1e210800     	fmul	s0, s0, s1
     138: bc29d900     	str	s0, [x8, w9, sxtw #2]
     13c: 14000001     	b	0x140 <sgemm_full_reference_axpy+0x140>
     140: b9402fe8     	ldr	w8, [sp, #0x2c]
     144: 11000508     	add	w8, w8, #0x1
     148: b9002fe8     	str	w8, [sp, #0x2c]
     14c: 17ffffed     	b	0x100 <sgemm_full_reference_axpy+0x100>
     150: 14000001     	b	0x154 <sgemm_full_reference_axpy+0x154>
     154: b94033e8     	ldr	w8, [sp, #0x30]
     158: 11000508     	add	w8, w8, #0x1
     15c: b90033e8     	str	w8, [sp, #0x30]
     160: 17ffffe1     	b	0xe4 <sgemm_full_reference_axpy+0xe4>
     164: 14000001     	b	0x168 <sgemm_full_reference_axpy+0x168>
     168: 14000001     	b	0x16c <sgemm_full_reference_axpy+0x16c>
     16c: b9002bff     	str	wzr, [sp, #0x28]
     170: 14000001     	b	0x174 <sgemm_full_reference_axpy+0x174>
     174: b9402be8     	ldr	w8, [sp, #0x28]
     178: b9407fe9     	ldr	w9, [sp, #0x7c]
     17c: 6b090108     	subs	w8, w8, w9
     180: 540008aa     	b.ge	0x294 <sgemm_full_reference_axpy+0x294>
     184: 14000001     	b	0x188 <sgemm_full_reference_axpy+0x188>
     188: b90027ff     	str	wzr, [sp, #0x24]
     18c: 14000001     	b	0x190 <sgemm_full_reference_axpy+0x190>
     190: b94027e8     	ldr	w8, [sp, #0x24]
     194: b94077e9     	ldr	w9, [sp, #0x74]
     198: 6b090108     	subs	w8, w8, w9
     19c: 5400072a     	b.ge	0x280 <sgemm_full_reference_axpy+0x280>
     1a0: 14000001     	b	0x1a4 <sgemm_full_reference_axpy+0x1a4>
     1a4: f9402be8     	ldr	x8, [sp, #0x50]
     1a8: b9402be9     	ldr	w9, [sp, #0x28]
     1ac: b9404fea     	ldr	w10, [sp, #0x4c]
     1b0: 1b0a7d29     	mul	w9, w9, w10
     1b4: b94027ea     	ldr	w10, [sp, #0x24]
     1b8: 0b0a0129     	add	w9, w9, w10
     1bc: bc69d900     	ldr	s0, [x8, w9, sxtw #2]
     1c0: bd0023e0     	str	s0, [sp, #0x20]
     1c4: bd4023e0     	ldr	s0, [sp, #0x20]
     1c8: 1e202008     	fcmp	s0, #0.0
     1cc: 54000061     	b.ne	0x1d8 <sgemm_full_reference_axpy+0x1d8>
     1d0: 14000001     	b	0x1d4 <sgemm_full_reference_axpy+0x1d4>
     1d4: 14000027     	b	0x270 <sgemm_full_reference_axpy+0x270>
     1d8: bd4073e0     	ldr	s0, [sp, #0x70]
     1dc: bd4023e1     	ldr	s1, [sp, #0x20]
     1e0: 1e210800     	fmul	s0, s0, s1
     1e4: bd001fe0     	str	s0, [sp, #0x1c]
     1e8: f94023e8     	ldr	x8, [sp, #0x40]
     1ec: b94027e9     	ldr	w9, [sp, #0x24]
     1f0: b9403fea     	ldr	w10, [sp, #0x3c]
     1f4: 1b0a7d29     	mul	w9, w9, w10
     1f8: 8b29c908     	add	x8, x8, w9, sxtw #2
     1fc: f9000be8     	str	x8, [sp, #0x10]
     200: f94033e8     	ldr	x8, [sp, #0x60]
     204: b9402be9     	ldr	w9, [sp, #0x28]
     208: b9405fea     	ldr	w10, [sp, #0x5c]
     20c: 1b0a7d29     	mul	w9, w9, w10
     210: 8b29c908     	add	x8, x8, w9, sxtw #2
     214: f90007e8     	str	x8, [sp, #0x8]
     218: b90007ff     	str	wzr, [sp, #0x4]
     21c: 14000001     	b	0x220 <sgemm_full_reference_axpy+0x220>
     220: b94007e8     	ldr	w8, [sp, #0x4]
     224: b9407be9     	ldr	w9, [sp, #0x78]
     228: 6b090108     	subs	w8, w8, w9
     22c: 5400020a     	b.ge	0x26c <sgemm_full_reference_axpy+0x26c>
     230: 14000001     	b	0x234 <sgemm_full_reference_axpy+0x234>
     234: bd401fe0     	ldr	s0, [sp, #0x1c]
     238: f9400be8     	ldr	x8, [sp, #0x10]
     23c: b98007e9     	ldrsw	x9, [sp, #0x4]
     240: bc697901     	ldr	s1, [x8, x9, lsl #2]
     244: f94007e8     	ldr	x8, [sp, #0x8]
     248: b98007e9     	ldrsw	x9, [sp, #0x4]
     24c: bc697902     	ldr	s2, [x8, x9, lsl #2]
     250: 1f010800     	fmadd	s0, s0, s1, s2
     254: bc297900     	str	s0, [x8, x9, lsl #2]
     258: 14000001     	b	0x25c <sgemm_full_reference_axpy+0x25c>
     25c: b94007e8     	ldr	w8, [sp, #0x4]
     260: 11000508     	add	w8, w8, #0x1
     264: b90007e8     	str	w8, [sp, #0x4]
     268: 17ffffee     	b	0x220 <sgemm_full_reference_axpy+0x220>
     26c: 14000001     	b	0x270 <sgemm_full_reference_axpy+0x270>
     270: b94027e8     	ldr	w8, [sp, #0x24]
     274: 11000508     	add	w8, w8, #0x1
     278: b90027e8     	str	w8, [sp, #0x24]
     27c: 17ffffc5     	b	0x190 <sgemm_full_reference_axpy+0x190>
     280: 14000001     	b	0x284 <sgemm_full_reference_axpy+0x284>
     284: b9402be8     	ldr	w8, [sp, #0x28]
     288: 11000508     	add	w8, w8, #0x1
     28c: b9002be8     	str	w8, [sp, #0x28]
     290: 17ffffb9     	b	0x174 <sgemm_full_reference_axpy+0x174>
     294: 910203ff     	add	sp, sp, #0x80
     298: d65f03c0     	ret
