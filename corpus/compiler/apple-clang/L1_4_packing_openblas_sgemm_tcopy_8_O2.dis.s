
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
      48: 54000e8b     	b.lt	0x218 <sgemm_tcopy_8+0x218>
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
      90: 54000c4d     	b.le	0x218 <sgemm_tcopy_8+0x218>
      94: f100057f     	cmp	x11, #0x1
      98: 54000acb     	b.lt	0x1f0 <sgemm_tcopy_8+0x1f0>
      9c: aa1303f5     	mov	x21, x19
      a0: aa0703f6     	mov	x22, x7
      a4: aa0203f9     	mov	x25, x2
      a8: 8b0c0337     	add	x23, x25, x12
      ac: ad400720     	ldp	q0, q1, [x25]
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
      f0: 91008339     	add	x25, x25, #0x20
      f4: ad3d0ea2     	stp	q2, q3, [x21, #-0x60]
      f8: ad3e16a4     	stp	q4, q5, [x21, #-0x40]
      fc: ad3f1ea6     	stp	q6, q7, [x21, #-0x20]
     100: ad0046b0     	stp	q16, q17, [x21]
     104: ad014eb2     	stp	q18, q19, [x21, #0x20]
     108: ad0256b4     	stp	q20, q21, [x21, #0x40]
     10c: ad035eb6     	stp	q22, q23, [x21, #0x60]
     110: 8b0f02b5     	add	x21, x21, x15
     114: 54fffca8     	b.hi	0xa8 <sgemm_tcopy_8+0xa8>
     118: 8b0c0335     	add	x21, x25, x12
     11c: 8b100336     	add	x22, x25, x16
     120: 8b110337     	add	x23, x25, x17
     124: 8b120338     	add	x24, x25, x18
     128: 8b05033a     	add	x26, x25, x5
     12c: 8b06033b     	add	x27, x25, x6
     130: 8b14033c     	add	x28, x25, x20
     134: 361001c1     	tbz	w1, #0x2, 0x16c <sgemm_tcopy_8+0x16c>
     138: 3cc10720     	ldr	q0, [x25], #0x10
     13c: 3cc106a1     	ldr	q1, [x21], #0x10
     140: 3cc106c2     	ldr	q2, [x22], #0x10
     144: 3cc106e3     	ldr	q3, [x23], #0x10
     148: 3cc10704     	ldr	q4, [x24], #0x10
     14c: 3cc10745     	ldr	q5, [x26], #0x10
     150: 3cc10766     	ldr	q6, [x27], #0x10
     154: 3cc10787     	ldr	q7, [x28], #0x10
     158: ad000540     	stp	q0, q1, [x10]
     15c: ad010d42     	stp	q2, q3, [x10, #0x20]
     160: ad021544     	stp	q4, q5, [x10, #0x40]
     164: ad031d46     	stp	q6, q7, [x10, #0x60]
     168: 9102014a     	add	x10, x10, #0x80
     16c: 37080061     	tbnz	w1, #0x1, 0x178 <sgemm_tcopy_8+0x178>
     170: 3607f881     	tbz	w1, #0x0, 0x80 <sgemm_tcopy_8+0x80>
     174: 14000011     	b	0x1b8 <sgemm_tcopy_8+0x1b8>
     178: fc408720     	ldr	d0, [x25], #0x8
     17c: fc4086a1     	ldr	d1, [x21], #0x8
     180: fc4086c2     	ldr	d2, [x22], #0x8
     184: fc4086e3     	ldr	d3, [x23], #0x8
     188: 6e180420     	mov	v0.d[1], v1.d[0]
     18c: fc408704     	ldr	d4, [x24], #0x8
     190: fc408745     	ldr	d5, [x26], #0x8
     194: 6e180462     	mov	v2.d[1], v3.d[0]
     198: fc408766     	ldr	d6, [x27], #0x8
     19c: fc408781     	ldr	d1, [x28], #0x8
     1a0: 6e1804a4     	mov	v4.d[1], v5.d[0]
     1a4: 6e180426     	mov	v6.d[1], v1.d[0]
     1a8: ad000920     	stp	q0, q2, [x9]
     1ac: ad011924     	stp	q4, q6, [x9, #0x20]
     1b0: 91010129     	add	x9, x9, #0x40
     1b4: 3607f661     	tbz	w1, #0x0, 0x80 <sgemm_tcopy_8+0x80>
     1b8: bd400320     	ldr	s0, [x25]
     1bc: bd4002a1     	ldr	s1, [x21]
     1c0: bd4002c2     	ldr	s2, [x22]
     1c4: bd4002e3     	ldr	s3, [x23]
     1c8: bd400304     	ldr	s4, [x24]
     1cc: bd400345     	ldr	s5, [x26]
     1d0: bd400366     	ldr	s6, [x27]
     1d4: bd400387     	ldr	s7, [x28]
     1d8: 2d000500     	stp	s0, s1, [x8]
     1dc: 2d010d02     	stp	s2, s3, [x8, #0x8]
     1e0: 2d021504     	stp	s4, s5, [x8, #0x10]
     1e4: 2d031d06     	stp	s6, s7, [x8, #0x18]
     1e8: 91008108     	add	x8, x8, #0x20
     1ec: 17ffffa5     	b	0x80 <sgemm_tcopy_8+0x80>
     1f0: 8b0c0055     	add	x21, x2, x12
     1f4: aa0203f9     	mov	x25, x2
     1f8: 8b0c02b6     	add	x22, x21, x12
     1fc: 8b0c02d7     	add	x23, x22, x12
     200: 8b0c02f8     	add	x24, x23, x12
     204: 8b0c031a     	add	x26, x24, x12
     208: 8b0c035b     	add	x27, x26, x12
     20c: 8b0c037c     	add	x28, x27, x12
     210: 3717f941     	tbnz	w1, #0x2, 0x138 <sgemm_tcopy_8+0x138>
     214: 17ffffd6     	b	0x16c <sgemm_tcopy_8+0x16c>
     218: 361006a0     	tbz	w0, #0x2, 0x2ec <sgemm_tcopy_8+0x2ec>
     21c: f100057f     	cmp	x11, #0x1
     220: 54000ecb     	b.lt	0x3f8 <sgemm_tcopy_8+0x3f8>
     224: d37be80e     	lsl	x14, x0, #5
     228: 9100056f     	add	x15, x11, #0x1
     22c: 91010090     	add	x16, x4, #0x40
     230: aa0203ed     	mov	x13, x2
     234: 8b0c01b1     	add	x17, x13, x12
     238: ad4005a0     	ldp	q0, q1, [x13]
     23c: ad400e22     	ldp	q2, q3, [x17]
     240: 8b0c0231     	add	x17, x17, x12
     244: ad401624     	ldp	q4, q5, [x17]
     248: 8b0c0231     	add	x17, x17, x12
     24c: ad401e26     	ldp	q6, q7, [x17]
     250: d10005ef     	sub	x15, x15, #0x1
     254: ad3e0600     	stp	q0, q1, [x16, #-0x40]
     258: f10005ff     	cmp	x15, #0x1
     25c: 910081ad     	add	x13, x13, #0x20
     260: ad3f0e02     	stp	q2, q3, [x16, #-0x20]
     264: ad001604     	stp	q4, q5, [x16]
     268: ad011e06     	stp	q6, q7, [x16, #0x20]
     26c: 8b0e0210     	add	x16, x16, x14
     270: 54fffe28     	b.hi	0x234 <sgemm_tcopy_8+0x234>
     274: 5280018e     	mov	w14, #0xc               // =12
     278: 8b030db0     	add	x16, x13, x3, lsl #3
     27c: 9b0e346f     	madd	x15, x3, x14, x13
     280: 8b0309ae     	add	x14, x13, x3, lsl #2
     284: 36100101     	tbz	w1, #0x2, 0x2a4 <sgemm_tcopy_8+0x2a4>
     288: 3cc105a0     	ldr	q0, [x13], #0x10
     28c: 3cc105c1     	ldr	q1, [x14], #0x10
     290: 3cc10602     	ldr	q2, [x16], #0x10
     294: 3cc105e3     	ldr	q3, [x15], #0x10
     298: ad000540     	stp	q0, q1, [x10]
     29c: ad010d42     	stp	q2, q3, [x10, #0x20]
     2a0: 9101014a     	add	x10, x10, #0x40
     2a4: 8b031042     	add	x2, x2, x3, lsl #4
     2a8: 91020084     	add	x4, x4, #0x80
     2ac: 36080101     	tbz	w1, #0x1, 0x2cc <sgemm_tcopy_8+0x2cc>
     2b0: fc4085a0     	ldr	d0, [x13], #0x8
     2b4: fc4085c1     	ldr	d1, [x14], #0x8
     2b8: fc408602     	ldr	d2, [x16], #0x8
     2bc: fc4085e3     	ldr	d3, [x15], #0x8
     2c0: 6e180420     	mov	v0.d[1], v1.d[0]
     2c4: 6e180462     	mov	v2.d[1], v3.d[0]
     2c8: ac810920     	stp	q0, q2, [x9], #0x20
     2cc: 36000101     	tbz	w1, #0x0, 0x2ec <sgemm_tcopy_8+0x2ec>
     2d0: bd4001a0     	ldr	s0, [x13]
     2d4: bd4001c1     	ldr	s1, [x14]
     2d8: bd400202     	ldr	s2, [x16]
     2dc: bd4001e3     	ldr	s3, [x15]
     2e0: 2d000500     	stp	s0, s1, [x8]
     2e4: 2d010d02     	stp	s2, s3, [x8, #0x8]
     2e8: 91004108     	add	x8, x8, #0x10
     2ec: 36080420     	tbz	w0, #0x1, 0x370 <sgemm_tcopy_8+0x370>
     2f0: f100057f     	cmp	x11, #0x1
     2f4: 540008eb     	b.lt	0x410 <sgemm_tcopy_8+0x410>
     2f8: d37be80e     	lsl	x14, x0, #5
     2fc: 9100056f     	add	x15, x11, #0x1
     300: 91008090     	add	x16, x4, #0x20
     304: aa0203ed     	mov	x13, x2
     308: 8b0c01b1     	add	x17, x13, x12
     30c: ad4005a0     	ldp	q0, q1, [x13]
     310: ad400e22     	ldp	q2, q3, [x17]
     314: d10005ef     	sub	x15, x15, #0x1
     318: f10005ff     	cmp	x15, #0x1
     31c: 910081ad     	add	x13, x13, #0x20
     320: ad3f0600     	stp	q0, q1, [x16, #-0x20]
     324: ad000e02     	stp	q2, q3, [x16]
     328: 8b0e0210     	add	x16, x16, x14
     32c: 54fffee8     	b.hi	0x308 <sgemm_tcopy_8+0x308>
     330: 8b0309ac     	add	x12, x13, x3, lsl #2
     334: 36100081     	tbz	w1, #0x2, 0x344 <sgemm_tcopy_8+0x344>
     338: 3cc105a0     	ldr	q0, [x13], #0x10
     33c: 3cc10581     	ldr	q1, [x12], #0x10
     340: ac810540     	stp	q0, q1, [x10], #0x20
     344: 8b030c42     	add	x2, x2, x3, lsl #3
     348: 91010084     	add	x4, x4, #0x40
     34c: 360800a1     	tbz	w1, #0x1, 0x360 <sgemm_tcopy_8+0x360>
     350: fc4085a0     	ldr	d0, [x13], #0x8
     354: fc408581     	ldr	d1, [x12], #0x8
     358: 6e180420     	mov	v0.d[1], v1.d[0]
     35c: 3c810520     	str	q0, [x9], #0x10
     360: 36000081     	tbz	w1, #0x0, 0x370 <sgemm_tcopy_8+0x370>
     364: bd4001a0     	ldr	s0, [x13]
     368: bd400181     	ldr	s1, [x12]
     36c: 2c810500     	stp	s0, s1, [x8], #0x8
     370: 36000280     	tbz	w0, #0x0, 0x3c0 <sgemm_tcopy_8+0x3c0>
     374: f100057f     	cmp	x11, #0x1
     378: 540001ab     	b.lt	0x3ac <sgemm_tcopy_8+0x3ac>
     37c: d37be80c     	lsl	x12, x0, #5
     380: 9100408d     	add	x13, x4, #0x10
     384: 9100056b     	add	x11, x11, #0x1
     388: ad400440     	ldp	q0, q1, [x2]
     38c: d100056b     	sub	x11, x11, #0x1
     390: 9100804e     	add	x14, x2, #0x20
     394: f100057f     	cmp	x11, #0x1
     398: aa0e03e2     	mov	x2, x14
     39c: ad3f85a0     	stp	q0, q1, [x13, #-0x10]
     3a0: 8b0c01ad     	add	x13, x13, x12
     3a4: 54ffff28     	b.hi	0x388 <sgemm_tcopy_8+0x388>
     3a8: aa0e03e2     	mov	x2, x14
     3ac: 37100181     	tbnz	w1, #0x2, 0x3dc <sgemm_tcopy_8+0x3dc>
     3b0: 370801c1     	tbnz	w1, #0x1, 0x3e8 <sgemm_tcopy_8+0x3e8>
     3b4: 36000061     	tbz	w1, #0x0, 0x3c0 <sgemm_tcopy_8+0x3c0>
     3b8: bd400040     	ldr	s0, [x2]
     3bc: bd000100     	str	s0, [x8]
     3c0: a9444ff4     	ldp	x20, x19, [sp, #0x40]
     3c4: 2a1f03e0     	mov	w0, wzr
     3c8: a94357f6     	ldp	x22, x21, [sp, #0x30]
     3cc: a9425ff8     	ldp	x24, x23, [sp, #0x20]
     3d0: a94167fa     	ldp	x26, x25, [sp, #0x10]
     3d4: a8c56ffc     	ldp	x28, x27, [sp], #0x50
     3d8: d65f03c0     	ret
     3dc: 3cc10440     	ldr	q0, [x2], #0x10
     3e0: 3d800140     	str	q0, [x10]
     3e4: 360ffe81     	tbz	w1, #0x1, 0x3b4 <sgemm_tcopy_8+0x3b4>
     3e8: fc408440     	ldr	d0, [x2], #0x8
     3ec: fd000120     	str	d0, [x9]
     3f0: 3707fe41     	tbnz	w1, #0x0, 0x3b8 <sgemm_tcopy_8+0x3b8>
     3f4: 17fffff3     	b	0x3c0 <sgemm_tcopy_8+0x3c0>
     3f8: 8b0c004e     	add	x14, x2, x12
     3fc: aa0203ed     	mov	x13, x2
     400: 8b0c01d0     	add	x16, x14, x12
     404: 8b0c020f     	add	x15, x16, x12
     408: 3717f401     	tbnz	w1, #0x2, 0x288 <sgemm_tcopy_8+0x288>
     40c: 17ffffa6     	b	0x2a4 <sgemm_tcopy_8+0x2a4>
     410: 8b03084c     	add	x12, x2, x3, lsl #2
     414: aa0203ed     	mov	x13, x2
     418: 3717f901     	tbnz	w1, #0x2, 0x338 <sgemm_tcopy_8+0x338>
     41c: 17ffffca     	b	0x344 <sgemm_tcopy_8+0x344>
