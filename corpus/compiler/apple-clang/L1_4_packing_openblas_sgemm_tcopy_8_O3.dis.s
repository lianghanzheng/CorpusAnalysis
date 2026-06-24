
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tcopy_8>:
       0: a9bb6ffc     	stp	x28, x27, [sp, #-0x50]!
       4: a90167fa     	stp	x26, x25, [sp, #0x10]
       8: a9025ff8     	stp	x24, x23, [sp, #0x20]
       c: a90357f6     	stp	x22, x21, [sp, #0x30]
      10: a9044ff4     	stp	x20, x19, [sp, #0x40]
      14: 927de828     	and	x8, x1, #0x3ffffffffffffff8
      18: 927eec29     	and	x9, x1, #0x3ffffffffffffffc
      1c: 927ff02a     	and	x10, x1, #0x3ffffffffffffffe
      20: 9b007d08     	mul	x8, x8, x0
      24: 9343fc0d     	asr	x13, x0, #3
      28: d37ef46c     	lsl	x12, x3, #2
      2c: 9b007d29     	mul	x9, x9, x0
      30: f10005bf     	cmp	x13, #0x1
      34: 9b007d4b     	mul	x11, x10, x0
      38: 8b08088a     	add	x10, x4, x8, lsl #2
      3c: 8b090889     	add	x9, x4, x9, lsl #2
      40: 8b0b0888     	add	x8, x4, x11, lsl #2
      44: 9343fc2b     	asr	x11, x1, #3
      48: 54000e6b     	b.lt	0x214 <sgemm_tcopy_8+0x214>
      4c: 8b030466     	add	x6, x3, x3, lsl #1
      50: d37be86e     	lsl	x14, x3, #5
      54: 8b030185     	add	x5, x12, x3
      58: d37be80f     	lsl	x15, x0, #5
      5c: d37df070     	lsl	x16, x3, #3
      60: d37cec72     	lsl	x18, x3, #4
      64: d37ef4d1     	lsl	x17, x6, #2
      68: d37ef4a5     	lsl	x5, x5, #2
      6c: d37df0c6     	lsl	x6, x6, #3
      70: 91000567     	add	x7, x11, #0x1
      74: 91020093     	add	x19, x4, #0x80
      78: cb0c01d4     	sub	x20, x14, x12
      7c: 14000006     	b	0x94 <sgemm_tcopy_8+0x94>
      80: f10005ad     	subs	x13, x13, #0x1
      84: 8b0e0042     	add	x2, x2, x14
      88: 91040084     	add	x4, x4, #0x100
      8c: 91040273     	add	x19, x19, #0x100
      90: 54000c2d     	b.le	0x214 <sgemm_tcopy_8+0x214>
      94: f100057f     	cmp	x11, #0x1
      98: 54000aab     	b.lt	0x1ec <sgemm_tcopy_8+0x1ec>
      9c: aa1303f5     	mov	x21, x19
      a0: aa0703f6     	mov	x22, x7
      a4: aa0203f9     	mov	x25, x2
      a8: 8b0c0337     	add	x23, x25, x12
      ac: acc10720     	ldp	q0, q1, [x25], #0x20
      b0: ad400ee2     	ldp	q2, q3, [x23]
      b4: 8b0c02f7     	add	x23, x23, x12
      b8: ad4016e4     	ldp	q4, q5, [x23]
      bc: 8b0c02f7     	add	x23, x23, x12
      c0: ad401ee6     	ldp	q6, q7, [x23]
      c4: 8b0c02f7     	add	x23, x23, x12
      c8: ad4046f0     	ldp	q16, q17, [x23]
      cc: 8b0c02f7     	add	x23, x23, x12
      d0: ad404ef2     	ldp	q18, q19, [x23]
      d4: 8b0c02f7     	add	x23, x23, x12
      d8: ad4056f4     	ldp	q20, q21, [x23]
      dc: 8b0c02f7     	add	x23, x23, x12
      e0: ad405ef6     	ldp	q22, q23, [x23]
      e4: d10006d6     	sub	x22, x22, #0x1
      e8: ad3c06a0     	stp	q0, q1, [x21, #-0x80]
      ec: f10006df     	cmp	x22, #0x1
      f0: ad3d0ea2     	stp	q2, q3, [x21, #-0x60]
      f4: ad3e16a4     	stp	q4, q5, [x21, #-0x40]
      f8: ad3f1ea6     	stp	q6, q7, [x21, #-0x20]
      fc: ad0046b0     	stp	q16, q17, [x21]
     100: ad014eb2     	stp	q18, q19, [x21, #0x20]
     104: ad0256b4     	stp	q20, q21, [x21, #0x40]
     108: ad035eb6     	stp	q22, q23, [x21, #0x60]
     10c: 8b0f02b5     	add	x21, x21, x15
     110: 54fffcc8     	b.hi	0xa8 <sgemm_tcopy_8+0xa8>
     114: 8b0c0335     	add	x21, x25, x12
     118: 8b100336     	add	x22, x25, x16
     11c: 8b110337     	add	x23, x25, x17
     120: 8b120338     	add	x24, x25, x18
     124: 8b05033a     	add	x26, x25, x5
     128: 8b06033b     	add	x27, x25, x6
     12c: 8b14033c     	add	x28, x25, x20
     130: 361001c1     	tbz	w1, #0x2, 0x168 <sgemm_tcopy_8+0x168>
     134: 3cc10720     	ldr	q0, [x25], #0x10
     138: 3cc106a1     	ldr	q1, [x21], #0x10
     13c: 3cc106c2     	ldr	q2, [x22], #0x10
     140: 3cc106e3     	ldr	q3, [x23], #0x10
     144: 3cc10704     	ldr	q4, [x24], #0x10
     148: 3cc10745     	ldr	q5, [x26], #0x10
     14c: 3cc10766     	ldr	q6, [x27], #0x10
     150: 3cc10787     	ldr	q7, [x28], #0x10
     154: ad000540     	stp	q0, q1, [x10]
     158: ad010d42     	stp	q2, q3, [x10, #0x20]
     15c: ad021544     	stp	q4, q5, [x10, #0x40]
     160: ad031d46     	stp	q6, q7, [x10, #0x60]
     164: 9102014a     	add	x10, x10, #0x80
     168: 37080061     	tbnz	w1, #0x1, 0x174 <sgemm_tcopy_8+0x174>
     16c: 3607f8a1     	tbz	w1, #0x0, 0x80 <sgemm_tcopy_8+0x80>
     170: 14000011     	b	0x1b4 <sgemm_tcopy_8+0x1b4>
     174: fc408720     	ldr	d0, [x25], #0x8
     178: fc4086a1     	ldr	d1, [x21], #0x8
     17c: fc4086c2     	ldr	d2, [x22], #0x8
     180: fc4086e3     	ldr	d3, [x23], #0x8
     184: 6e180420     	mov	v0.d[1], v1.d[0]
     188: fc408704     	ldr	d4, [x24], #0x8
     18c: fc408745     	ldr	d5, [x26], #0x8
     190: 6e180462     	mov	v2.d[1], v3.d[0]
     194: fc408766     	ldr	d6, [x27], #0x8
     198: fc408781     	ldr	d1, [x28], #0x8
     19c: 6e1804a4     	mov	v4.d[1], v5.d[0]
     1a0: 6e180426     	mov	v6.d[1], v1.d[0]
     1a4: ad000920     	stp	q0, q2, [x9]
     1a8: ad011924     	stp	q4, q6, [x9, #0x20]
     1ac: 91010129     	add	x9, x9, #0x40
     1b0: 3607f681     	tbz	w1, #0x0, 0x80 <sgemm_tcopy_8+0x80>
     1b4: bd400320     	ldr	s0, [x25]
     1b8: bd4002a1     	ldr	s1, [x21]
     1bc: bd4002c2     	ldr	s2, [x22]
     1c0: bd4002e3     	ldr	s3, [x23]
     1c4: bd400304     	ldr	s4, [x24]
     1c8: bd400345     	ldr	s5, [x26]
     1cc: bd400366     	ldr	s6, [x27]
     1d0: bd400387     	ldr	s7, [x28]
     1d4: 2d000500     	stp	s0, s1, [x8]
     1d8: 2d010d02     	stp	s2, s3, [x8, #0x8]
     1dc: 2d021504     	stp	s4, s5, [x8, #0x10]
     1e0: 2d031d06     	stp	s6, s7, [x8, #0x18]
     1e4: 91008108     	add	x8, x8, #0x20
     1e8: 17ffffa6     	b	0x80 <sgemm_tcopy_8+0x80>
     1ec: 8b0c0055     	add	x21, x2, x12
     1f0: aa0203f9     	mov	x25, x2
     1f4: 8b0c02b6     	add	x22, x21, x12
     1f8: 8b0c02d7     	add	x23, x22, x12
     1fc: 8b0c02f8     	add	x24, x23, x12
     200: 8b0c031a     	add	x26, x24, x12
     204: 8b0c035b     	add	x27, x26, x12
     208: 8b0c037c     	add	x28, x27, x12
     20c: 3717f941     	tbnz	w1, #0x2, 0x134 <sgemm_tcopy_8+0x134>
     210: 17ffffd6     	b	0x168 <sgemm_tcopy_8+0x168>
     214: 361005a0     	tbz	w0, #0x2, 0x2c8 <sgemm_tcopy_8+0x2c8>
     218: f100057f     	cmp	x11, #0x1
     21c: 54000f0b     	b.lt	0x3fc <sgemm_tcopy_8+0x3fc>
     220: d37be80e     	lsl	x14, x0, #5
     224: 9100056f     	add	x15, x11, #0x1
     228: 91010090     	add	x16, x4, #0x40
     22c: aa0203ed     	mov	x13, x2
     230: 8b0c01b1     	add	x17, x13, x12
     234: acc105a0     	ldp	q0, q1, [x13], #0x20
     238: ad400e22     	ldp	q2, q3, [x17]
     23c: 8b0c0231     	add	x17, x17, x12
     240: ad401624     	ldp	q4, q5, [x17]
     244: 8b0c0231     	add	x17, x17, x12
     248: ad401e26     	ldp	q6, q7, [x17]
     24c: d10005ef     	sub	x15, x15, #0x1
     250: ad3e0600     	stp	q0, q1, [x16, #-0x40]
     254: f10005ff     	cmp	x15, #0x1
     258: ad3f0e02     	stp	q2, q3, [x16, #-0x20]
     25c: ad001604     	stp	q4, q5, [x16]
     260: ad011e06     	stp	q6, q7, [x16, #0x20]
     264: 8b0e0210     	add	x16, x16, x14
     268: 54fffe48     	b.hi	0x230 <sgemm_tcopy_8+0x230>
     26c: 5280018e     	mov	w14, #0xc               // =12
     270: 8b030db0     	add	x16, x13, x3, lsl #3
     274: 9b0e346f     	madd	x15, x3, x14, x13
     278: 8b0309ae     	add	x14, x13, x3, lsl #2
     27c: 36100101     	tbz	w1, #0x2, 0x29c <sgemm_tcopy_8+0x29c>
     280: 3cc105a0     	ldr	q0, [x13], #0x10
     284: 3cc105c1     	ldr	q1, [x14], #0x10
     288: 3cc10602     	ldr	q2, [x16], #0x10
     28c: 3cc105e3     	ldr	q3, [x15], #0x10
     290: ad000540     	stp	q0, q1, [x10]
     294: ad010d42     	stp	q2, q3, [x10, #0x20]
     298: 9101014a     	add	x10, x10, #0x40
     29c: 8b031042     	add	x2, x2, x3, lsl #4
     2a0: 91020084     	add	x4, x4, #0x80
     2a4: 37080801     	tbnz	w1, #0x1, 0x3a4 <sgemm_tcopy_8+0x3a4>
     2a8: 36000101     	tbz	w1, #0x0, 0x2c8 <sgemm_tcopy_8+0x2c8>
     2ac: bd4001a0     	ldr	s0, [x13]
     2b0: bd4001c1     	ldr	s1, [x14]
     2b4: bd400202     	ldr	s2, [x16]
     2b8: bd4001e3     	ldr	s3, [x15]
     2bc: 2d000500     	stp	s0, s1, [x8]
     2c0: 2d010d02     	stp	s2, s3, [x8, #0x8]
     2c4: 91004108     	add	x8, x8, #0x10
     2c8: 36080380     	tbz	w0, #0x1, 0x338 <sgemm_tcopy_8+0x338>
     2cc: f100057f     	cmp	x11, #0x1
     2d0: 54000a2b     	b.lt	0x414 <sgemm_tcopy_8+0x414>
     2d4: d37be80e     	lsl	x14, x0, #5
     2d8: 9100056f     	add	x15, x11, #0x1
     2dc: 91008090     	add	x16, x4, #0x20
     2e0: aa0203ed     	mov	x13, x2
     2e4: 8b0c01b1     	add	x17, x13, x12
     2e8: acc105a0     	ldp	q0, q1, [x13], #0x20
     2ec: ad400e22     	ldp	q2, q3, [x17]
     2f0: d10005ef     	sub	x15, x15, #0x1
     2f4: f10005ff     	cmp	x15, #0x1
     2f8: ad3f0600     	stp	q0, q1, [x16, #-0x20]
     2fc: ad000e02     	stp	q2, q3, [x16]
     300: 8b0e0210     	add	x16, x16, x14
     304: 54ffff08     	b.hi	0x2e4 <sgemm_tcopy_8+0x2e4>
     308: 8b0309ac     	add	x12, x13, x3, lsl #2
     30c: 36100081     	tbz	w1, #0x2, 0x31c <sgemm_tcopy_8+0x31c>
     310: 3cc105a0     	ldr	q0, [x13], #0x10
     314: 3cc10581     	ldr	q1, [x12], #0x10
     318: ac810540     	stp	q0, q1, [x10], #0x20
     31c: 8b030c42     	add	x2, x2, x3, lsl #3
     320: 91010084     	add	x4, x4, #0x40
     324: 37080521     	tbnz	w1, #0x1, 0x3c8 <sgemm_tcopy_8+0x3c8>
     328: 36000081     	tbz	w1, #0x0, 0x338 <sgemm_tcopy_8+0x338>
     32c: bd4001a0     	ldr	s0, [x13]
     330: bd400181     	ldr	s1, [x12]
     334: 2c810500     	stp	s0, s1, [x8], #0x8
     338: 36000280     	tbz	w0, #0x0, 0x388 <sgemm_tcopy_8+0x388>
     33c: f100057f     	cmp	x11, #0x1
     340: 540001ab     	b.lt	0x374 <sgemm_tcopy_8+0x374>
     344: d37be80c     	lsl	x12, x0, #5
     348: 9100408d     	add	x13, x4, #0x10
     34c: 9100056b     	add	x11, x11, #0x1
     350: ad400440     	ldp	q0, q1, [x2]
     354: d100056b     	sub	x11, x11, #0x1
     358: 9100804e     	add	x14, x2, #0x20
     35c: f100057f     	cmp	x11, #0x1
     360: aa0e03e2     	mov	x2, x14
     364: ad3f85a0     	stp	q0, q1, [x13, #-0x10]
     368: 8b0c01ad     	add	x13, x13, x12
     36c: 54ffff28     	b.hi	0x350 <sgemm_tcopy_8+0x350>
     370: aa0e03e2     	mov	x2, x14
     374: 37100361     	tbnz	w1, #0x2, 0x3e0 <sgemm_tcopy_8+0x3e0>
     378: 370803a1     	tbnz	w1, #0x1, 0x3ec <sgemm_tcopy_8+0x3ec>
     37c: 36000061     	tbz	w1, #0x0, 0x388 <sgemm_tcopy_8+0x388>
     380: bd400040     	ldr	s0, [x2]
     384: bd000100     	str	s0, [x8]
     388: a9444ff4     	ldp	x20, x19, [sp, #0x40]
     38c: 2a1f03e0     	mov	w0, wzr
     390: a94357f6     	ldp	x22, x21, [sp, #0x30]
     394: a9425ff8     	ldp	x24, x23, [sp, #0x20]
     398: a94167fa     	ldp	x26, x25, [sp, #0x10]
     39c: a8c56ffc     	ldp	x28, x27, [sp], #0x50
     3a0: d65f03c0     	ret
     3a4: fc4085a0     	ldr	d0, [x13], #0x8
     3a8: fc4085c1     	ldr	d1, [x14], #0x8
     3ac: fc408602     	ldr	d2, [x16], #0x8
     3b0: fc4085e3     	ldr	d3, [x15], #0x8
     3b4: 6e180420     	mov	v0.d[1], v1.d[0]
     3b8: 6e180462     	mov	v2.d[1], v3.d[0]
     3bc: ac810920     	stp	q0, q2, [x9], #0x20
     3c0: 3707f761     	tbnz	w1, #0x0, 0x2ac <sgemm_tcopy_8+0x2ac>
     3c4: 17ffffc1     	b	0x2c8 <sgemm_tcopy_8+0x2c8>
     3c8: fc4085a0     	ldr	d0, [x13], #0x8
     3cc: fc408581     	ldr	d1, [x12], #0x8
     3d0: 6e180420     	mov	v0.d[1], v1.d[0]
     3d4: 3c810520     	str	q0, [x9], #0x10
     3d8: 3707faa1     	tbnz	w1, #0x0, 0x32c <sgemm_tcopy_8+0x32c>
     3dc: 17ffffd7     	b	0x338 <sgemm_tcopy_8+0x338>
     3e0: 3cc10440     	ldr	q0, [x2], #0x10
     3e4: 3d800140     	str	q0, [x10]
     3e8: 360ffca1     	tbz	w1, #0x1, 0x37c <sgemm_tcopy_8+0x37c>
     3ec: fc408440     	ldr	d0, [x2], #0x8
     3f0: fd000120     	str	d0, [x9]
     3f4: 3707fc61     	tbnz	w1, #0x0, 0x380 <sgemm_tcopy_8+0x380>
     3f8: 17ffffe4     	b	0x388 <sgemm_tcopy_8+0x388>
     3fc: 8b0c004e     	add	x14, x2, x12
     400: aa0203ed     	mov	x13, x2
     404: 8b0c01d0     	add	x16, x14, x12
     408: 8b0c020f     	add	x15, x16, x12
     40c: 3717f3a1     	tbnz	w1, #0x2, 0x280 <sgemm_tcopy_8+0x280>
     410: 17ffffa3     	b	0x29c <sgemm_tcopy_8+0x29c>
     414: 8b03084c     	add	x12, x2, x3, lsl #2
     418: aa0203ed     	mov	x13, x2
     41c: 3717f7a1     	tbnz	w1, #0x2, 0x310 <sgemm_tcopy_8+0x310>
     420: 17ffffbf     	b	0x31c <sgemm_tcopy_8+0x31c>
