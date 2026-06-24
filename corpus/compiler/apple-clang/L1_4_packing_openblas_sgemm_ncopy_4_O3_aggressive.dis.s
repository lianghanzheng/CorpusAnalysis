
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_ncopy_4>:
       0: 9342fc2b     	asr	x11, x1, #2
       4: 9342fc08     	asr	x8, x0, #2
       8: f100057f     	cmp	x11, #0x1
       c: 54000dcb     	b.lt	0x1c4 <sgemm_ncopy_4+0x1c4>
      10: d37cec69     	lsl	x9, x3, #4
      14: f100051f     	cmp	x8, #0x1
      18: 9240040a     	and	x10, x0, #0x3
      1c: 5400076b     	b.lt	0x108 <sgemm_ncopy_4+0x108>
      20: 8b03046c     	add	x12, x3, x3, lsl #1
      24: d37df06d     	lsl	x13, x3, #3
      28: d37ef46e     	lsl	x14, x3, #2
      2c: d1000d4f     	sub	x15, x10, #0x3
      30: 91000510     	add	x16, x8, #0x1
      34: d37ef58c     	lsl	x12, x12, #2
      38: 14000005     	b	0x4c <sgemm_ncopy_4+0x4c>
      3c: 91014244     	add	x4, x18, #0x50
      40: f100056b     	subs	x11, x11, #0x1
      44: 8b090042     	add	x2, x2, x9
      48: 54000bed     	b.le	0x1c4 <sgemm_ncopy_4+0x1c4>
      4c: aa1003e5     	mov	x5, x16
      50: aa0203f1     	mov	x17, x2
      54: 8b0e0232     	add	x18, x17, x14
      58: 8b0d0226     	add	x6, x17, x13
      5c: 8b0c0227     	add	x7, x17, x12
      60: 6cc11220     	ldp	d0, d4, [x17], #0x10
      64: d10004a5     	sub	x5, x5, #0x1
      68: 6d401641     	ldp	d1, d5, [x18]
      6c: aa0403f2     	mov	x18, x4
      70: 6d4018c2     	ldp	d2, d6, [x6]
      74: aa0403e6     	mov	x6, x4
      78: 6d401ce3     	ldp	d3, d7, [x7]
      7c: f10004bf     	cmp	x5, #0x1
      80: 91010084     	add	x4, x4, #0x40
      84: 0c9f08c0     	st4	{ v0.2s, v1.2s, v2.2s, v3.2s }, [x6], #32
      88: 0c0008c4     	st4	{ v4.2s, v5.2s, v6.2s, v7.2s }, [x6]
      8c: 54fffe48     	b.hi	0x54 <sgemm_ncopy_4+0x54>
      90: b4fffd8a     	cbz	x10, 0x40 <sgemm_ncopy_4+0x40>
      94: bd400220     	ldr	s0, [x17]
      98: bc6e6a21     	ldr	s1, [x17, x14]
      9c: f100055f     	cmp	x10, #0x1
      a0: bc6d6a22     	ldr	s2, [x17, x13]
      a4: bc6c6a23     	ldr	s3, [x17, x12]
      a8: 2d000480     	stp	s0, s1, [x4]
      ac: 2d010c82     	stp	s2, s3, [x4, #0x8]
      b0: 54fffc60     	b.eq	0x3c <sgemm_ncopy_4+0x3c>
      b4: 8b0e0224     	add	x4, x17, x14
      b8: 8b0d0225     	add	x5, x17, x13
      bc: 8b0c0226     	add	x6, x17, x12
      c0: bd400620     	ldr	s0, [x17, #0x4]
      c4: bd400481     	ldr	s1, [x4, #0x4]
      c8: bd4004a2     	ldr	s2, [x5, #0x4]
      cc: bd4004c3     	ldr	s3, [x6, #0x4]
      d0: b1000dff     	cmn	x15, #0x3
      d4: 2d0a0640     	stp	s0, s1, [x18, #0x50]
      d8: 2d0b0e42     	stp	s2, s3, [x18, #0x58]
      dc: 54000128     	b.hi	0x100 <sgemm_ncopy_4+0x100>
      e0: bd400a20     	ldr	s0, [x17, #0x8]
      e4: bd400881     	ldr	s1, [x4, #0x8]
      e8: 9101c244     	add	x4, x18, #0x70
      ec: bd4008a2     	ldr	s2, [x5, #0x8]
      f0: bd4008c3     	ldr	s3, [x6, #0x8]
      f4: 2d0c0640     	stp	s0, s1, [x18, #0x60]
      f8: 2d0d0e42     	stp	s2, s3, [x18, #0x68]
      fc: 17ffffd1     	b	0x40 <sgemm_ncopy_4+0x40>
     100: 91018244     	add	x4, x18, #0x60
     104: 17ffffcf     	b	0x40 <sgemm_ncopy_4+0x40>
     108: b400066a     	cbz	x10, 0x1d4 <sgemm_ncopy_4+0x1d4>
     10c: 8b03046c     	add	x12, x3, x3, lsl #1
     110: d37ef46d     	lsl	x13, x3, #2
     114: d37df06e     	lsl	x14, x3, #3
     118: d1000d4f     	sub	x15, x10, #0x3
     11c: 91000570     	add	x16, x11, #0x1
     120: 9100204b     	add	x11, x2, #0x8
     124: d37ef58c     	lsl	x12, x12, #2
     128: 14000006     	b	0x140 <sgemm_ncopy_4+0x140>
     12c: 91004084     	add	x4, x4, #0x10
     130: d1000610     	sub	x16, x16, #0x1
     134: 8b09016b     	add	x11, x11, x9
     138: f100061f     	cmp	x16, #0x1
     13c: 5400042d     	b.le	0x1c0 <sgemm_ncopy_4+0x1c0>
     140: aa0b03f1     	mov	x17, x11
     144: f100055f     	cmp	x10, #0x1
     148: bc5f8e20     	ldr	s0, [x17, #-0x8]!
     14c: 8b0d0231     	add	x17, x17, x13
     150: bd400221     	ldr	s1, [x17]
     154: 8b0d0231     	add	x17, x17, x13
     158: bd400222     	ldr	s2, [x17]
     15c: bc6d6a23     	ldr	s3, [x17, x13]
     160: 2d000480     	stp	s0, s1, [x4]
     164: 2d010c82     	stp	s2, s3, [x4, #0x8]
     168: 54fffe20     	b.eq	0x12c <sgemm_ncopy_4+0x12c>
     16c: 8b0d0171     	add	x17, x11, x13
     170: 8b0c0172     	add	x18, x11, x12
     174: 8b0e0162     	add	x2, x11, x14
     178: bc5fc160     	ldur	s0, [x11, #-0x4]
     17c: bc5fc221     	ldur	s1, [x17, #-0x4]
     180: bc5fc042     	ldur	s2, [x2, #-0x4]
     184: bc5fc243     	ldur	s3, [x18, #-0x4]
     188: b1000dff     	cmn	x15, #0x3
     18c: 2d020480     	stp	s0, s1, [x4, #0x10]
     190: 2d030c82     	stp	s2, s3, [x4, #0x18]
     194: 54000128     	b.hi	0x1b8 <sgemm_ncopy_4+0x1b8>
     198: bd400160     	ldr	s0, [x11]
     19c: bc6d6961     	ldr	s1, [x11, x13]
     1a0: bc6e6962     	ldr	s2, [x11, x14]
     1a4: bc6c6963     	ldr	s3, [x11, x12]
     1a8: 2d040480     	stp	s0, s1, [x4, #0x20]
     1ac: 2d050c82     	stp	s2, s3, [x4, #0x28]
     1b0: 9100c084     	add	x4, x4, #0x30
     1b4: 17ffffdf     	b	0x130 <sgemm_ncopy_4+0x130>
     1b8: 91008084     	add	x4, x4, #0x20
     1bc: 17ffffdd     	b	0x130 <sgemm_ncopy_4+0x130>
     1c0: d1002162     	sub	x2, x11, #0x8
     1c4: 370800e1     	tbnz	w1, #0x1, 0x1e0 <sgemm_ncopy_4+0x1e0>
     1c8: aa0203e9     	mov	x9, x2
     1cc: 36000b01     	tbz	w1, #0x0, 0x32c <sgemm_ncopy_4+0x32c>
     1d0: 1400005b     	b	0x33c <sgemm_ncopy_4+0x33c>
     1d4: 9b037d69     	mul	x9, x11, x3
     1d8: 8b091042     	add	x2, x2, x9, lsl #4
     1dc: 360fff61     	tbz	w1, #0x1, 0x1c8 <sgemm_ncopy_4+0x1c8>
     1e0: 8b03084a     	add	x10, x2, x3, lsl #2
     1e4: 8b030c49     	add	x9, x2, x3, lsl #3
     1e8: f100051f     	cmp	x8, #0x1
     1ec: 5400020b     	b.lt	0x22c <sgemm_ncopy_4+0x22c>
     1f0: f100111f     	cmp	x8, #0x4
     1f4: 540003a2     	b.hs	0x268 <sgemm_ncopy_4+0x268>
     1f8: aa0403eb     	mov	x11, x4
     1fc: aa0203ec     	mov	x12, x2
     200: aa0803ed     	mov	x13, x8
     204: 910005ad     	add	x13, x13, #0x1
     208: 6cc10d40     	ldp	d0, d3, [x10], #0x10
     20c: 6cc10981     	ldp	d1, d2, [x12], #0x10
     210: d10005ad     	sub	x13, x13, #0x1
     214: f10005bf     	cmp	x13, #0x1
     218: 4e803820     	zip1	v0.4s, v1.4s, v0.4s
     21c: 4e833841     	zip1	v1.4s, v2.4s, v3.4s
     220: ac810560     	stp	q0, q1, [x11], #0x20
     224: 54ffff28     	b.hi	0x208 <sgemm_ncopy_4+0x208>
     228: 14000003     	b	0x234 <sgemm_ncopy_4+0x234>
     22c: aa0403eb     	mov	x11, x4
     230: aa0203ec     	mov	x12, x2
     234: f240040d     	ands	x13, x0, #0x3
     238: 54000120     	b.eq	0x25c <sgemm_ncopy_4+0x25c>
     23c: bd400180     	ldr	s0, [x12]
     240: bd400141     	ldr	s1, [x10]
     244: f10005bf     	cmp	x13, #0x1
     248: 2d000560     	stp	s0, s1, [x11]
     24c: 540005a1     	b.ne	0x300 <sgemm_ncopy_4+0x300>
     250: 91002164     	add	x4, x11, #0x8
     254: 360006c1     	tbz	w1, #0x0, 0x32c <sgemm_ncopy_4+0x32c>
     258: 14000039     	b	0x33c <sgemm_ncopy_4+0x33c>
     25c: aa0b03e4     	mov	x4, x11
     260: 36000661     	tbz	w1, #0x0, 0x32c <sgemm_ncopy_4+0x32c>
     264: 14000036     	b	0x33c <sgemm_ncopy_4+0x33c>
     268: d37ced0b     	lsl	x11, x8, #4
     26c: 8b08148c     	add	x12, x4, x8, lsl #5
     270: 8b0b004d     	add	x13, x2, x11
     274: 8b03096b     	add	x11, x11, x3, lsl #2
     278: eb0d009f     	cmp	x4, x13
     27c: fa4c3042     	ccmp	x2, x12, #0x2, lo
     280: 8b0b004d     	add	x13, x2, x11
     284: 1a9f27eb     	cset	w11, lo
     288: eb0c015f     	cmp	x10, x12
     28c: fa4d3082     	ccmp	x4, x13, #0x2, lo
     290: 54fffb43     	b.lo	0x1f8 <sgemm_ncopy_4+0x1f8>
     294: 3707fb2b     	tbnz	w11, #0x0, 0x1f8 <sgemm_ncopy_4+0x1f8>
     298: 927ff50e     	and	x14, x8, #0x7ffffffffffffffe
     29c: d342080d     	ubfx	x13, x0, #2, #1
     2a0: d37ef46f     	lsl	x15, x3, #2
     2a4: d37cedcc     	lsl	x12, x14, #4
     2a8: 8b0e148b     	add	x11, x4, x14, lsl #5
     2ac: aa0e03f0     	mov	x16, x14
     2b0: 8b0c014a     	add	x10, x10, x12
     2b4: 8b0c004c     	add	x12, x2, x12
     2b8: 8b0f0051     	add	x17, x2, x15
     2bc: 0cdf0840     	ld4	{ v0.2s, v1.2s, v2.2s, v3.2s }, [x2], #32
     2c0: f1000a10     	subs	x16, x16, #0x2
     2c4: 0c400a24     	ld4	{ v4.2s, v5.2s, v6.2s, v7.2s }, [x17]
     2c8: 6e180480     	mov	v0.d[1], v4.d[0]
     2cc: 6e1804a1     	mov	v1.d[1], v5.d[0]
     2d0: 6e1804c2     	mov	v2.d[1], v6.d[0]
     2d4: 6e1804e3     	mov	v3.d[1], v7.d[0]
     2d8: 4e815805     	uzp2	v5.4s, v0.4s, v1.4s
     2dc: 4e811800     	uzp1	v0.4s, v0.4s, v1.4s
     2e0: 4e835844     	uzp2	v4.4s, v2.4s, v3.4s
     2e4: 4e831846     	uzp1	v6.4s, v2.4s, v3.4s
     2e8: ad011085     	stp	q5, q4, [x4, #0x20]
     2ec: ac821880     	stp	q0, q6, [x4], #0x40
     2f0: 54fffe41     	b.ne	0x2b8 <sgemm_ncopy_4+0x2b8>
     2f4: eb0e011f     	cmp	x8, x14
     2f8: 54fff861     	b.ne	0x204 <sgemm_ncopy_4+0x204>
     2fc: 17ffffce     	b	0x234 <sgemm_ncopy_4+0x234>
     300: bd400580     	ldr	s0, [x12, #0x4]
     304: bd400541     	ldr	s1, [x10, #0x4]
     308: d1000dad     	sub	x13, x13, #0x3
     30c: b1000dbf     	cmn	x13, #0x3
     310: 2d010560     	stp	s0, s1, [x11, #0x8]
     314: 54000108     	b.hi	0x334 <sgemm_ncopy_4+0x334>
     318: bd400980     	ldr	s0, [x12, #0x8]
     31c: bd400941     	ldr	s1, [x10, #0x8]
     320: 91006164     	add	x4, x11, #0x18
     324: 2d020560     	stp	s0, s1, [x11, #0x10]
     328: 370000a1     	tbnz	w1, #0x0, 0x33c <sgemm_ncopy_4+0x33c>
     32c: 2a1f03e0     	mov	w0, wzr
     330: d65f03c0     	ret
     334: 91004164     	add	x4, x11, #0x10
     338: 3607ffa1     	tbz	w1, #0x0, 0x32c <sgemm_ncopy_4+0x32c>
     33c: f100051f     	cmp	x8, #0x1
     340: 5400028b     	b.lt	0x390 <sgemm_ncopy_4+0x390>
     344: f100211f     	cmp	x8, #0x8
     348: 54000103     	b.lo	0x368 <sgemm_ncopy_4+0x368>
     34c: d37ced0a     	lsl	x10, x8, #4
     350: 8b0a012b     	add	x11, x9, x10
     354: eb0b009f     	cmp	x4, x11
     358: 540003e2     	b.hs	0x3d4 <sgemm_ncopy_4+0x3d4>
     35c: 8b0a008a     	add	x10, x4, x10
     360: eb0a013f     	cmp	x9, x10
     364: 54000382     	b.hs	0x3d4 <sgemm_ncopy_4+0x3d4>
     368: aa0403ea     	mov	x10, x4
     36c: aa0903eb     	mov	x11, x9
     370: aa0803ec     	mov	x12, x8
     374: 91000588     	add	x8, x12, #0x1
     378: 3cc10560     	ldr	q0, [x11], #0x10
     37c: d1000508     	sub	x8, x8, #0x1
     380: f100051f     	cmp	x8, #0x1
     384: 3c810540     	str	q0, [x10], #0x10
     388: 54ffff88     	b.hi	0x378 <sgemm_ncopy_4+0x378>
     38c: 14000003     	b	0x398 <sgemm_ncopy_4+0x398>
     390: aa0403ea     	mov	x10, x4
     394: aa0903eb     	mov	x11, x9
     398: f2400408     	ands	x8, x0, #0x3
     39c: 54fffc80     	b.eq	0x32c <sgemm_ncopy_4+0x32c>
     3a0: bd400160     	ldr	s0, [x11]
     3a4: f100051f     	cmp	x8, #0x1
     3a8: bd000140     	str	s0, [x10]
     3ac: 54fffc00     	b.eq	0x32c <sgemm_ncopy_4+0x32c>
     3b0: bd400560     	ldr	s0, [x11, #0x4]
     3b4: d1000d08     	sub	x8, x8, #0x3
     3b8: b1000d1f     	cmn	x8, #0x3
     3bc: bd000540     	str	s0, [x10, #0x4]
     3c0: 54fffb68     	b.hi	0x32c <sgemm_ncopy_4+0x32c>
     3c4: bd400960     	ldr	s0, [x11, #0x8]
     3c8: bd000940     	str	s0, [x10, #0x8]
     3cc: 2a1f03e0     	mov	w0, wzr
     3d0: d65f03c0     	ret
     3d4: 927ded0d     	and	x13, x8, #0x7ffffffffffffff8
     3d8: d342100c     	ubfx	x12, x0, #2, #3
     3dc: 9101008e     	add	x14, x4, #0x40
     3e0: d37cedab     	lsl	x11, x13, #4
     3e4: aa0d03ef     	mov	x15, x13
     3e8: 8b0b008a     	add	x10, x4, x11
     3ec: 8b0b012b     	add	x11, x9, x11
     3f0: 91010129     	add	x9, x9, #0x40
     3f4: ad7f0121     	ldp	q1, q0, [x9, #-0x20]
     3f8: f10021ef     	subs	x15, x15, #0x8
     3fc: ad7e0923     	ldp	q3, q2, [x9, #-0x40]
     400: ad401125     	ldp	q5, q4, [x9]
     404: ad411927     	ldp	q7, q6, [x9, #0x20]
     408: 91020129     	add	x9, x9, #0x80
     40c: ad3e09c3     	stp	q3, q2, [x14, #-0x40]
     410: ad3f01c1     	stp	q1, q0, [x14, #-0x20]
     414: ad0119c7     	stp	q7, q6, [x14, #0x20]
     418: ac8411c5     	stp	q5, q4, [x14], #0x80
     41c: 54fffec1     	b.ne	0x3f4 <sgemm_ncopy_4+0x3f4>
     420: eb0d011f     	cmp	x8, x13
     424: 54fffa81     	b.ne	0x374 <sgemm_ncopy_4+0x374>
     428: 17ffffdc     	b	0x398 <sgemm_ncopy_4+0x398>
