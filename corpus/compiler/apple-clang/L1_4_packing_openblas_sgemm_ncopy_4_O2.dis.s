
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_ncopy_4>:
       0: f81f0ff3     	str	x19, [sp, #-0x10]!
       4: 9342fc29     	asr	x9, x1, #2
       8: 9342fc08     	asr	x8, x0, #2
       c: f100053f     	cmp	x9, #0x1
      10: 5400086b     	b.lt	0x11c <sgemm_ncopy_4+0x11c>
      14: d37cec6a     	lsl	x10, x3, #4
      18: 9240040b     	and	x11, x0, #0x3
      1c: d37ef46c     	lsl	x12, x3, #2
      20: d1000d6d     	sub	x13, x11, #0x3
      24: 9100050e     	add	x14, x8, #0x1
      28: 14000005     	b	0x3c <sgemm_ncopy_4+0x3c>
      2c: 91004084     	add	x4, x4, #0x10
      30: f1000529     	subs	x9, x9, #0x1
      34: 8b0a0042     	add	x2, x2, x10
      38: 5400072d     	b.le	0x11c <sgemm_ncopy_4+0x11c>
      3c: 8b0c004f     	add	x15, x2, x12
      40: f100051f     	cmp	x8, #0x1
      44: 8b0c01f0     	add	x16, x15, x12
      48: 8b0c0212     	add	x18, x16, x12
      4c: 5400030b     	b.lt	0xac <sgemm_ncopy_4+0xac>
      50: aa0e03e5     	mov	x5, x14
      54: aa0203f1     	mov	x17, x2
      58: 8b0c0226     	add	x6, x17, x12
      5c: d10004a5     	sub	x5, x5, #0x1
      60: 910041ef     	add	x15, x15, #0x10
      64: 8b0c00c7     	add	x7, x6, x12
      68: 6d4014c1     	ldp	d1, d5, [x6]
      6c: 8b0c00f3     	add	x19, x7, x12
      70: 6d4018e2     	ldp	d2, d6, [x7]
      74: 6cc11220     	ldp	d0, d4, [x17], #0x10
      78: 6d401e63     	ldp	d3, d7, [x19]
      7c: 91010087     	add	x7, x4, #0x40
      80: aa1203e6     	mov	x6, x18
      84: 91004210     	add	x16, x16, #0x10
      88: f10004bf     	cmp	x5, #0x1
      8c: 91004272     	add	x18, x19, #0x10
      90: 0c9f0880     	st4	{ v0.2s, v1.2s, v2.2s, v3.2s }, [x4], #32
      94: 0c000884     	st4	{ v4.2s, v5.2s, v6.2s, v7.2s }, [x4]
      98: aa0703e4     	mov	x4, x7
      9c: 54fffde8     	b.hi	0x58 <sgemm_ncopy_4+0x58>
      a0: 910040d2     	add	x18, x6, #0x10
      a4: b500008b     	cbnz	x11, 0xb4 <sgemm_ncopy_4+0xb4>
      a8: 17ffffe2     	b	0x30 <sgemm_ncopy_4+0x30>
      ac: aa0203f1     	mov	x17, x2
      b0: b4fffc0b     	cbz	x11, 0x30 <sgemm_ncopy_4+0x30>
      b4: bd400220     	ldr	s0, [x17]
      b8: bd4001e1     	ldr	s1, [x15]
      bc: f100057f     	cmp	x11, #0x1
      c0: bd400202     	ldr	s2, [x16]
      c4: bd400243     	ldr	s3, [x18]
      c8: 2d000480     	stp	s0, s1, [x4]
      cc: 2d010c82     	stp	s2, s3, [x4, #0x8]
      d0: 54fffae0     	b.eq	0x2c <sgemm_ncopy_4+0x2c>
      d4: bd400620     	ldr	s0, [x17, #0x4]
      d8: bd4005e1     	ldr	s1, [x15, #0x4]
      dc: b1000dbf     	cmn	x13, #0x3
      e0: bd400602     	ldr	s2, [x16, #0x4]
      e4: bd400643     	ldr	s3, [x18, #0x4]
      e8: 2d020480     	stp	s0, s1, [x4, #0x10]
      ec: 2d030c82     	stp	s2, s3, [x4, #0x18]
      f0: 54000128     	b.hi	0x114 <sgemm_ncopy_4+0x114>
      f4: bd400a20     	ldr	s0, [x17, #0x8]
      f8: bd4009e1     	ldr	s1, [x15, #0x8]
      fc: bd400a02     	ldr	s2, [x16, #0x8]
     100: bd400a43     	ldr	s3, [x18, #0x8]
     104: 2d040480     	stp	s0, s1, [x4, #0x20]
     108: 2d050c82     	stp	s2, s3, [x4, #0x28]
     10c: 9100c084     	add	x4, x4, #0x30
     110: 17ffffc8     	b	0x30 <sgemm_ncopy_4+0x30>
     114: 91008084     	add	x4, x4, #0x20
     118: 17ffffc6     	b	0x30 <sgemm_ncopy_4+0x30>
     11c: 37080081     	tbnz	w1, #0x1, 0x12c <sgemm_ncopy_4+0x12c>
     120: aa0203e9     	mov	x9, x2
     124: 37000b01     	tbnz	w1, #0x0, 0x284 <sgemm_ncopy_4+0x284>
     128: 1400007b     	b	0x314 <sgemm_ncopy_4+0x314>
     12c: 8b03084a     	add	x10, x2, x3, lsl #2
     130: 8b030c49     	add	x9, x2, x3, lsl #3
     134: f100051f     	cmp	x8, #0x1
     138: 5400020b     	b.lt	0x178 <sgemm_ncopy_4+0x178>
     13c: f100111f     	cmp	x8, #0x4
     140: 540003a2     	b.hs	0x1b4 <sgemm_ncopy_4+0x1b4>
     144: aa0403eb     	mov	x11, x4
     148: aa0203ec     	mov	x12, x2
     14c: aa0803ed     	mov	x13, x8
     150: 910005ad     	add	x13, x13, #0x1
     154: 6cc10d40     	ldp	d0, d3, [x10], #0x10
     158: 6cc10981     	ldp	d1, d2, [x12], #0x10
     15c: d10005ad     	sub	x13, x13, #0x1
     160: f10005bf     	cmp	x13, #0x1
     164: 4e803820     	zip1	v0.4s, v1.4s, v0.4s
     168: 4e833841     	zip1	v1.4s, v2.4s, v3.4s
     16c: ac810560     	stp	q0, q1, [x11], #0x20
     170: 54ffff28     	b.hi	0x154 <sgemm_ncopy_4+0x154>
     174: 14000003     	b	0x180 <sgemm_ncopy_4+0x180>
     178: aa0403eb     	mov	x11, x4
     17c: aa0203ec     	mov	x12, x2
     180: f240040d     	ands	x13, x0, #0x3
     184: 54000120     	b.eq	0x1a8 <sgemm_ncopy_4+0x1a8>
     188: bd400180     	ldr	s0, [x12]
     18c: bd400141     	ldr	s1, [x10]
     190: f10005bf     	cmp	x13, #0x1
     194: 2d000560     	stp	s0, s1, [x11]
     198: 540005a1     	b.ne	0x24c <sgemm_ncopy_4+0x24c>
     19c: 91002164     	add	x4, x11, #0x8
     1a0: 37000721     	tbnz	w1, #0x0, 0x284 <sgemm_ncopy_4+0x284>
     1a4: 1400005c     	b	0x314 <sgemm_ncopy_4+0x314>
     1a8: aa0b03e4     	mov	x4, x11
     1ac: 370006c1     	tbnz	w1, #0x0, 0x284 <sgemm_ncopy_4+0x284>
     1b0: 14000059     	b	0x314 <sgemm_ncopy_4+0x314>
     1b4: d37ced0b     	lsl	x11, x8, #4
     1b8: 8b08148c     	add	x12, x4, x8, lsl #5
     1bc: 8b0b004d     	add	x13, x2, x11
     1c0: 8b03096b     	add	x11, x11, x3, lsl #2
     1c4: eb0d009f     	cmp	x4, x13
     1c8: fa4c3042     	ccmp	x2, x12, #0x2, lo
     1cc: 8b0b004d     	add	x13, x2, x11
     1d0: 1a9f27eb     	cset	w11, lo
     1d4: eb0c015f     	cmp	x10, x12
     1d8: fa4d3082     	ccmp	x4, x13, #0x2, lo
     1dc: 54fffb43     	b.lo	0x144 <sgemm_ncopy_4+0x144>
     1e0: 3707fb2b     	tbnz	w11, #0x0, 0x144 <sgemm_ncopy_4+0x144>
     1e4: 927ff50e     	and	x14, x8, #0x7ffffffffffffffe
     1e8: d342080d     	ubfx	x13, x0, #2, #1
     1ec: d37ef46f     	lsl	x15, x3, #2
     1f0: d37cedcc     	lsl	x12, x14, #4
     1f4: 8b0e148b     	add	x11, x4, x14, lsl #5
     1f8: aa0e03f0     	mov	x16, x14
     1fc: 8b0c014a     	add	x10, x10, x12
     200: 8b0c004c     	add	x12, x2, x12
     204: 8b0f0051     	add	x17, x2, x15
     208: 0cdf0840     	ld4	{ v0.2s, v1.2s, v2.2s, v3.2s }, [x2], #32
     20c: f1000a10     	subs	x16, x16, #0x2
     210: 0c400a24     	ld4	{ v4.2s, v5.2s, v6.2s, v7.2s }, [x17]
     214: 6e180480     	mov	v0.d[1], v4.d[0]
     218: 6e1804a1     	mov	v1.d[1], v5.d[0]
     21c: 6e1804c2     	mov	v2.d[1], v6.d[0]
     220: 6e1804e3     	mov	v3.d[1], v7.d[0]
     224: 4e815805     	uzp2	v5.4s, v0.4s, v1.4s
     228: 4e811800     	uzp1	v0.4s, v0.4s, v1.4s
     22c: 4e835844     	uzp2	v4.4s, v2.4s, v3.4s
     230: 4e831846     	uzp1	v6.4s, v2.4s, v3.4s
     234: ad011085     	stp	q5, q4, [x4, #0x20]
     238: ac821880     	stp	q0, q6, [x4], #0x40
     23c: 54fffe41     	b.ne	0x204 <sgemm_ncopy_4+0x204>
     240: eb0e011f     	cmp	x8, x14
     244: 54fff861     	b.ne	0x150 <sgemm_ncopy_4+0x150>
     248: 17ffffce     	b	0x180 <sgemm_ncopy_4+0x180>
     24c: bd400580     	ldr	s0, [x12, #0x4]
     250: bd400541     	ldr	s1, [x10, #0x4]
     254: d1000dad     	sub	x13, x13, #0x3
     258: b1000dbf     	cmn	x13, #0x3
     25c: 2d010560     	stp	s0, s1, [x11, #0x8]
     260: 540000e8     	b.hi	0x27c <sgemm_ncopy_4+0x27c>
     264: bd400980     	ldr	s0, [x12, #0x8]
     268: bd400941     	ldr	s1, [x10, #0x8]
     26c: 91006164     	add	x4, x11, #0x18
     270: 2d020560     	stp	s0, s1, [x11, #0x10]
     274: 37000081     	tbnz	w1, #0x0, 0x284 <sgemm_ncopy_4+0x284>
     278: 14000027     	b	0x314 <sgemm_ncopy_4+0x314>
     27c: 91004164     	add	x4, x11, #0x10
     280: 360004a1     	tbz	w1, #0x0, 0x314 <sgemm_ncopy_4+0x314>
     284: f100051f     	cmp	x8, #0x1
     288: 5400028b     	b.lt	0x2d8 <sgemm_ncopy_4+0x2d8>
     28c: f100211f     	cmp	x8, #0x8
     290: 54000103     	b.lo	0x2b0 <sgemm_ncopy_4+0x2b0>
     294: d37ced0a     	lsl	x10, x8, #4
     298: 8b0a012b     	add	x11, x9, x10
     29c: eb0b009f     	cmp	x4, x11
     2a0: 54000402     	b.hs	0x320 <sgemm_ncopy_4+0x320>
     2a4: 8b0a008a     	add	x10, x4, x10
     2a8: eb0a013f     	cmp	x9, x10
     2ac: 540003a2     	b.hs	0x320 <sgemm_ncopy_4+0x320>
     2b0: aa0403ea     	mov	x10, x4
     2b4: aa0903eb     	mov	x11, x9
     2b8: aa0803ec     	mov	x12, x8
     2bc: 91000588     	add	x8, x12, #0x1
     2c0: 3cc10560     	ldr	q0, [x11], #0x10
     2c4: d1000508     	sub	x8, x8, #0x1
     2c8: f100051f     	cmp	x8, #0x1
     2cc: 3c810540     	str	q0, [x10], #0x10
     2d0: 54ffff88     	b.hi	0x2c0 <sgemm_ncopy_4+0x2c0>
     2d4: 14000003     	b	0x2e0 <sgemm_ncopy_4+0x2e0>
     2d8: aa0403ea     	mov	x10, x4
     2dc: aa0903eb     	mov	x11, x9
     2e0: f2400408     	ands	x8, x0, #0x3
     2e4: 54000180     	b.eq	0x314 <sgemm_ncopy_4+0x314>
     2e8: bd400160     	ldr	s0, [x11]
     2ec: f100051f     	cmp	x8, #0x1
     2f0: bd000140     	str	s0, [x10]
     2f4: 54000100     	b.eq	0x314 <sgemm_ncopy_4+0x314>
     2f8: bd400560     	ldr	s0, [x11, #0x4]
     2fc: d1000d08     	sub	x8, x8, #0x3
     300: b1000d1f     	cmn	x8, #0x3
     304: bd000540     	str	s0, [x10, #0x4]
     308: 54000068     	b.hi	0x314 <sgemm_ncopy_4+0x314>
     30c: bd400960     	ldr	s0, [x11, #0x8]
     310: bd000940     	str	s0, [x10, #0x8]
     314: 2a1f03e0     	mov	w0, wzr
     318: f84107f3     	ldr	x19, [sp], #0x10
     31c: d65f03c0     	ret
     320: 927ded0d     	and	x13, x8, #0x7ffffffffffffff8
     324: d342100c     	ubfx	x12, x0, #2, #3
     328: 9101008e     	add	x14, x4, #0x40
     32c: d37cedab     	lsl	x11, x13, #4
     330: aa0d03ef     	mov	x15, x13
     334: 8b0b008a     	add	x10, x4, x11
     338: 8b0b012b     	add	x11, x9, x11
     33c: 91010129     	add	x9, x9, #0x40
     340: ad7f0121     	ldp	q1, q0, [x9, #-0x20]
     344: f10021ef     	subs	x15, x15, #0x8
     348: ad7e0923     	ldp	q3, q2, [x9, #-0x40]
     34c: ad401125     	ldp	q5, q4, [x9]
     350: ad411927     	ldp	q7, q6, [x9, #0x20]
     354: 91020129     	add	x9, x9, #0x80
     358: ad3e09c3     	stp	q3, q2, [x14, #-0x40]
     35c: ad3f01c1     	stp	q1, q0, [x14, #-0x20]
     360: ad0119c7     	stp	q7, q6, [x14, #0x20]
     364: ac8411c5     	stp	q5, q4, [x14], #0x80
     368: 54fffec1     	b.ne	0x340 <sgemm_ncopy_4+0x340>
     36c: eb0d011f     	cmp	x8, x13
     370: 54fffa61     	b.ne	0x2bc <sgemm_ncopy_4+0x2bc>
     374: 17ffffdb     	b	0x2e0 <sgemm_ncopy_4+0x2e0>
