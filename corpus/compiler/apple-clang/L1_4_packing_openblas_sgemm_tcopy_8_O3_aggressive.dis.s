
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
      a4: aa0203fb     	mov	x27, x2
      a8: 8b0c0377     	add	x23, x27, x12
      ac: acc10760     	ldp	q0, q1, [x27], #0x20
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
     114: 8b140375     	add	x21, x27, x20
     118: 8b060376     	add	x22, x27, x6
     11c: 8b050377     	add	x23, x27, x5
     120: 8b120378     	add	x24, x27, x18
     124: 8b110379     	add	x25, x27, x17
     128: 8b10037a     	add	x26, x27, x16
     12c: 8b0c037c     	add	x28, x27, x12
     130: 361001c1     	tbz	w1, #0x2, 0x168 <sgemm_tcopy_8+0x168>
     134: 3cc10760     	ldr	q0, [x27], #0x10
     138: 3cc10781     	ldr	q1, [x28], #0x10
     13c: 3cc10742     	ldr	q2, [x26], #0x10
     140: 3cc10723     	ldr	q3, [x25], #0x10
     144: 3cc10704     	ldr	q4, [x24], #0x10
     148: 3cc106e5     	ldr	q5, [x23], #0x10
     14c: 3cc106c6     	ldr	q6, [x22], #0x10
     150: 3cc106a7     	ldr	q7, [x21], #0x10
     154: ad000540     	stp	q0, q1, [x10]
     158: ad010d42     	stp	q2, q3, [x10, #0x20]
     15c: ad021544     	stp	q4, q5, [x10, #0x40]
     160: ad031d46     	stp	q6, q7, [x10, #0x60]
     164: 9102014a     	add	x10, x10, #0x80
     168: 37080061     	tbnz	w1, #0x1, 0x174 <sgemm_tcopy_8+0x174>
     16c: 3607f8a1     	tbz	w1, #0x0, 0x80 <sgemm_tcopy_8+0x80>
     170: 14000011     	b	0x1b4 <sgemm_tcopy_8+0x1b4>
     174: fc408760     	ldr	d0, [x27], #0x8
     178: fc408781     	ldr	d1, [x28], #0x8
     17c: fc408742     	ldr	d2, [x26], #0x8
     180: fc408723     	ldr	d3, [x25], #0x8
     184: 6e180420     	mov	v0.d[1], v1.d[0]
     188: fc408704     	ldr	d4, [x24], #0x8
     18c: fc4086e5     	ldr	d5, [x23], #0x8
     190: 6e180462     	mov	v2.d[1], v3.d[0]
     194: fc4086c6     	ldr	d6, [x22], #0x8
     198: fc4086a1     	ldr	d1, [x21], #0x8
     19c: 6e1804a4     	mov	v4.d[1], v5.d[0]
     1a0: 6e180426     	mov	v6.d[1], v1.d[0]
     1a4: ad000920     	stp	q0, q2, [x9]
     1a8: ad011924     	stp	q4, q6, [x9, #0x20]
     1ac: 91010129     	add	x9, x9, #0x40
     1b0: 3607f681     	tbz	w1, #0x0, 0x80 <sgemm_tcopy_8+0x80>
     1b4: bd400360     	ldr	s0, [x27]
     1b8: bd400381     	ldr	s1, [x28]
     1bc: bd400342     	ldr	s2, [x26]
     1c0: bd400323     	ldr	s3, [x25]
     1c4: bd400304     	ldr	s4, [x24]
     1c8: bd4002e5     	ldr	s5, [x23]
     1cc: bd4002c6     	ldr	s6, [x22]
     1d0: bd4002a7     	ldr	s7, [x21]
     1d4: 2d000500     	stp	s0, s1, [x8]
     1d8: 2d010d02     	stp	s2, s3, [x8, #0x8]
     1dc: 2d021504     	stp	s4, s5, [x8, #0x10]
     1e0: 2d031d06     	stp	s6, s7, [x8, #0x18]
     1e4: 91008108     	add	x8, x8, #0x20
     1e8: 17ffffa6     	b	0x80 <sgemm_tcopy_8+0x80>
     1ec: 8b0c005c     	add	x28, x2, x12
     1f0: aa0203fb     	mov	x27, x2
     1f4: 8b0c039a     	add	x26, x28, x12
     1f8: 8b0c0359     	add	x25, x26, x12
     1fc: 8b0c0338     	add	x24, x25, x12
     200: 8b0c0317     	add	x23, x24, x12
     204: 8b0c02f6     	add	x22, x23, x12
     208: 8b0c02d5     	add	x21, x22, x12
     20c: 3717f941     	tbnz	w1, #0x2, 0x134 <sgemm_tcopy_8+0x134>
     210: 17ffffd6     	b	0x168 <sgemm_tcopy_8+0x168>
     214: 361005e0     	tbz	w0, #0x2, 0x2d0 <sgemm_tcopy_8+0x2d0>
     218: f100057f     	cmp	x11, #0x1
     21c: 54000f4b     	b.lt	0x404 <sgemm_tcopy_8+0x404>
     220: 8b03046d     	add	x13, x3, x3, lsl #1
     224: d37be80e     	lsl	x14, x0, #5
     228: d37df06f     	lsl	x15, x3, #3
     22c: 91000571     	add	x17, x11, #0x1
     230: 91010092     	add	x18, x4, #0x40
     234: d37ef5b0     	lsl	x16, x13, #2
     238: aa0203ed     	mov	x13, x2
     23c: 8b0c01a5     	add	x5, x13, x12
     240: acc105a0     	ldp	q0, q1, [x13], #0x20
     244: ad400ca2     	ldp	q2, q3, [x5]
     248: 8b0c00a5     	add	x5, x5, x12
     24c: ad4014a4     	ldp	q4, q5, [x5]
     250: 8b0c00a5     	add	x5, x5, x12
     254: ad401ca6     	ldp	q6, q7, [x5]
     258: d1000631     	sub	x17, x17, #0x1
     25c: ad3e0640     	stp	q0, q1, [x18, #-0x40]
     260: f100063f     	cmp	x17, #0x1
     264: ad3f0e42     	stp	q2, q3, [x18, #-0x20]
     268: ad001644     	stp	q4, q5, [x18]
     26c: ad011e46     	stp	q6, q7, [x18, #0x20]
     270: 8b0e0252     	add	x18, x18, x14
     274: 54fffe48     	b.hi	0x23c <sgemm_tcopy_8+0x23c>
     278: 8b1001ae     	add	x14, x13, x16
     27c: 8b0f01af     	add	x15, x13, x15
     280: 8b0c01b0     	add	x16, x13, x12
     284: 36100101     	tbz	w1, #0x2, 0x2a4 <sgemm_tcopy_8+0x2a4>
     288: 3cc105a0     	ldr	q0, [x13], #0x10
     28c: 3cc10601     	ldr	q1, [x16], #0x10
     290: 3cc105e2     	ldr	q2, [x15], #0x10
     294: 3cc105c3     	ldr	q3, [x14], #0x10
     298: ad000540     	stp	q0, q1, [x10]
     29c: ad010d42     	stp	q2, q3, [x10, #0x20]
     2a0: 9101014a     	add	x10, x10, #0x40
     2a4: 8b031042     	add	x2, x2, x3, lsl #4
     2a8: 91020084     	add	x4, x4, #0x80
     2ac: 37080801     	tbnz	w1, #0x1, 0x3ac <sgemm_tcopy_8+0x3ac>
     2b0: 36000101     	tbz	w1, #0x0, 0x2d0 <sgemm_tcopy_8+0x2d0>
     2b4: bd4001a0     	ldr	s0, [x13]
     2b8: bd400201     	ldr	s1, [x16]
     2bc: bd4001e2     	ldr	s2, [x15]
     2c0: bd4001c3     	ldr	s3, [x14]
     2c4: 2d000500     	stp	s0, s1, [x8]
     2c8: 2d010d02     	stp	s2, s3, [x8, #0x8]
     2cc: 91004108     	add	x8, x8, #0x10
     2d0: 36080380     	tbz	w0, #0x1, 0x340 <sgemm_tcopy_8+0x340>
     2d4: f100057f     	cmp	x11, #0x1
     2d8: 54000a2b     	b.lt	0x41c <sgemm_tcopy_8+0x41c>
     2dc: d37be80e     	lsl	x14, x0, #5
     2e0: 9100056f     	add	x15, x11, #0x1
     2e4: 91008090     	add	x16, x4, #0x20
     2e8: aa0203ed     	mov	x13, x2
     2ec: 8b0c01b1     	add	x17, x13, x12
     2f0: acc105a0     	ldp	q0, q1, [x13], #0x20
     2f4: ad400e22     	ldp	q2, q3, [x17]
     2f8: d10005ef     	sub	x15, x15, #0x1
     2fc: f10005ff     	cmp	x15, #0x1
     300: ad3f0600     	stp	q0, q1, [x16, #-0x20]
     304: ad000e02     	stp	q2, q3, [x16]
     308: 8b0e0210     	add	x16, x16, x14
     30c: 54ffff08     	b.hi	0x2ec <sgemm_tcopy_8+0x2ec>
     310: 8b0c01ac     	add	x12, x13, x12
     314: 36100081     	tbz	w1, #0x2, 0x324 <sgemm_tcopy_8+0x324>
     318: 3cc105a0     	ldr	q0, [x13], #0x10
     31c: 3cc10581     	ldr	q1, [x12], #0x10
     320: ac810540     	stp	q0, q1, [x10], #0x20
     324: 8b030c42     	add	x2, x2, x3, lsl #3
     328: 91010084     	add	x4, x4, #0x40
     32c: 37080521     	tbnz	w1, #0x1, 0x3d0 <sgemm_tcopy_8+0x3d0>
     330: 36000081     	tbz	w1, #0x0, 0x340 <sgemm_tcopy_8+0x340>
     334: bd4001a0     	ldr	s0, [x13]
     338: bd400181     	ldr	s1, [x12]
     33c: 2c810500     	stp	s0, s1, [x8], #0x8
     340: 36000280     	tbz	w0, #0x0, 0x390 <sgemm_tcopy_8+0x390>
     344: f100057f     	cmp	x11, #0x1
     348: 540001ab     	b.lt	0x37c <sgemm_tcopy_8+0x37c>
     34c: d37be80c     	lsl	x12, x0, #5
     350: 9100408d     	add	x13, x4, #0x10
     354: 9100056b     	add	x11, x11, #0x1
     358: ad400440     	ldp	q0, q1, [x2]
     35c: d100056b     	sub	x11, x11, #0x1
     360: 9100804e     	add	x14, x2, #0x20
     364: f100057f     	cmp	x11, #0x1
     368: aa0e03e2     	mov	x2, x14
     36c: ad3f85a0     	stp	q0, q1, [x13, #-0x10]
     370: 8b0c01ad     	add	x13, x13, x12
     374: 54ffff28     	b.hi	0x358 <sgemm_tcopy_8+0x358>
     378: aa0e03e2     	mov	x2, x14
     37c: 37100361     	tbnz	w1, #0x2, 0x3e8 <sgemm_tcopy_8+0x3e8>
     380: 370803a1     	tbnz	w1, #0x1, 0x3f4 <sgemm_tcopy_8+0x3f4>
     384: 36000061     	tbz	w1, #0x0, 0x390 <sgemm_tcopy_8+0x390>
     388: bd400040     	ldr	s0, [x2]
     38c: bd000100     	str	s0, [x8]
     390: a9444ff4     	ldp	x20, x19, [sp, #0x40]
     394: 2a1f03e0     	mov	w0, wzr
     398: a94357f6     	ldp	x22, x21, [sp, #0x30]
     39c: a9425ff8     	ldp	x24, x23, [sp, #0x20]
     3a0: a94167fa     	ldp	x26, x25, [sp, #0x10]
     3a4: a8c56ffc     	ldp	x28, x27, [sp], #0x50
     3a8: d65f03c0     	ret
     3ac: fc4085a0     	ldr	d0, [x13], #0x8
     3b0: fc408601     	ldr	d1, [x16], #0x8
     3b4: fc4085e2     	ldr	d2, [x15], #0x8
     3b8: fc4085c3     	ldr	d3, [x14], #0x8
     3bc: 6e180420     	mov	v0.d[1], v1.d[0]
     3c0: 6e180462     	mov	v2.d[1], v3.d[0]
     3c4: ac810920     	stp	q0, q2, [x9], #0x20
     3c8: 3707f761     	tbnz	w1, #0x0, 0x2b4 <sgemm_tcopy_8+0x2b4>
     3cc: 17ffffc1     	b	0x2d0 <sgemm_tcopy_8+0x2d0>
     3d0: fc4085a0     	ldr	d0, [x13], #0x8
     3d4: fc408581     	ldr	d1, [x12], #0x8
     3d8: 6e180420     	mov	v0.d[1], v1.d[0]
     3dc: 3c810520     	str	q0, [x9], #0x10
     3e0: 3707faa1     	tbnz	w1, #0x0, 0x334 <sgemm_tcopy_8+0x334>
     3e4: 17ffffd7     	b	0x340 <sgemm_tcopy_8+0x340>
     3e8: 3cc10440     	ldr	q0, [x2], #0x10
     3ec: 3d800140     	str	q0, [x10]
     3f0: 360ffca1     	tbz	w1, #0x1, 0x384 <sgemm_tcopy_8+0x384>
     3f4: fc408440     	ldr	d0, [x2], #0x8
     3f8: fd000120     	str	d0, [x9]
     3fc: 3707fc61     	tbnz	w1, #0x0, 0x388 <sgemm_tcopy_8+0x388>
     400: 17ffffe4     	b	0x390 <sgemm_tcopy_8+0x390>
     404: 8b0c0050     	add	x16, x2, x12
     408: aa0203ed     	mov	x13, x2
     40c: 8b0c020f     	add	x15, x16, x12
     410: 8b0c01ee     	add	x14, x15, x12
     414: 3717f3a1     	tbnz	w1, #0x2, 0x288 <sgemm_tcopy_8+0x288>
     418: 17ffffa3     	b	0x2a4 <sgemm_tcopy_8+0x2a4>
     41c: 8b03084c     	add	x12, x2, x3, lsl #2
     420: aa0203ed     	mov	x13, x2
     424: 3717f7a1     	tbnz	w1, #0x2, 0x318 <sgemm_tcopy_8+0x318>
     428: 17ffffbf     	b	0x324 <sgemm_tcopy_8+0x324>
