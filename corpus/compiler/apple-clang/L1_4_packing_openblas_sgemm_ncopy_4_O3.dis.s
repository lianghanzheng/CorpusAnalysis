
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_ncopy_4>:
       0: 9342fc2b     	asr	x11, x1, #2
       4: 9342fc08     	asr	x8, x0, #2
       8: f100057f     	cmp	x11, #0x1
       c: 54000e8b     	b.lt	0x1dc <sgemm_ncopy_4+0x1dc>
      10: d37cec69     	lsl	x9, x3, #4
      14: f100051f     	cmp	x8, #0x1
      18: 9240040a     	and	x10, x0, #0x3
      1c: 5400082b     	b.lt	0x120 <sgemm_ncopy_4+0x120>
      20: 8b03046e     	add	x14, x3, x3, lsl #1
      24: d37ef46c     	lsl	x12, x3, #2
      28: d37df071     	lsl	x17, x3, #3
      2c: d1000d4d     	sub	x13, x10, #0x3
      30: 9100050f     	add	x15, x8, #0x1
      34: d37ef5ce     	lsl	x14, x14, #2
      38: 91002190     	add	x16, x12, #0x8
      3c: 91002231     	add	x17, x17, #0x8
      40: 14000005     	b	0x54 <sgemm_ncopy_4+0x54>
      44: d100c084     	sub	x4, x4, #0x30
      48: f100056b     	subs	x11, x11, #0x1
      4c: 8b090042     	add	x2, x2, x9
      50: 54000c6d     	b.le	0x1dc <sgemm_ncopy_4+0x1dc>
      54: 9100c084     	add	x4, x4, #0x30
      58: aa0f03e5     	mov	x5, x15
      5c: aa0203f2     	mov	x18, x2
      60: 8b0c0246     	add	x6, x18, x12
      64: d10004a5     	sub	x5, x5, #0x1
      68: 8b0c00c7     	add	x7, x6, x12
      6c: 6d4014c1     	ldp	d1, d5, [x6]
      70: 8b0c00e6     	add	x6, x7, x12
      74: 6d4018e2     	ldp	d2, d6, [x7]
      78: 6cc11240     	ldp	d0, d4, [x18], #0x10
      7c: 6d401cc3     	ldp	d3, d7, [x6]
      80: d100c087     	sub	x7, x4, #0x30
      84: d1004086     	sub	x6, x4, #0x10
      88: f10004bf     	cmp	x5, #0x1
      8c: 91010084     	add	x4, x4, #0x40
      90: 0c0008e0     	st4	{ v0.2s, v1.2s, v2.2s, v3.2s }, [x7]
      94: 0c0008c4     	st4	{ v4.2s, v5.2s, v6.2s, v7.2s }, [x6]
      98: 54fffe48     	b.hi	0x60 <sgemm_ncopy_4+0x60>
      9c: b4fffd4a     	cbz	x10, 0x44 <sgemm_ncopy_4+0x44>
      a0: 8b100245     	add	x5, x18, x16
      a4: 8b110246     	add	x6, x18, x17
      a8: bd400240     	ldr	s0, [x18]
      ac: bc5f80a1     	ldur	s1, [x5, #-0x8]
      b0: bc6e6a42     	ldr	s2, [x18, x14]
      b4: bc5f80c3     	ldur	s3, [x6, #-0x8]
      b8: f100055f     	cmp	x10, #0x1
      bc: 2d3a0480     	stp	s0, s1, [x4, #-0x30]
      c0: 2d3b0883     	stp	s3, s2, [x4, #-0x28]
      c4: 54000061     	b.ne	0xd0 <sgemm_ncopy_4+0xd0>
      c8: d1008084     	sub	x4, x4, #0x20
      cc: 17ffffdf     	b	0x48 <sgemm_ncopy_4+0x48>
      d0: 8b100246     	add	x6, x18, x16
      d4: 8b0e0245     	add	x5, x18, x14
      d8: 8b110247     	add	x7, x18, x17
      dc: bd400640     	ldr	s0, [x18, #0x4]
      e0: bc5fc0c1     	ldur	s1, [x6, #-0x4]
      e4: bc5fc0e2     	ldur	s2, [x7, #-0x4]
      e8: bd4004a3     	ldr	s3, [x5, #0x4]
      ec: b1000dbf     	cmn	x13, #0x3
      f0: 2d3c0480     	stp	s0, s1, [x4, #-0x20]
      f4: 2d3d0c82     	stp	s2, s3, [x4, #-0x18]
      f8: 54000108     	b.hi	0x118 <sgemm_ncopy_4+0x118>
      fc: bd400a40     	ldr	s0, [x18, #0x8]
     100: bc706a41     	ldr	s1, [x18, x16]
     104: bc716a42     	ldr	s2, [x18, x17]
     108: bd4008a3     	ldr	s3, [x5, #0x8]
     10c: 2d3e0480     	stp	s0, s1, [x4, #-0x10]
     110: 2d3f0c82     	stp	s2, s3, [x4, #-0x8]
     114: 17ffffcd     	b	0x48 <sgemm_ncopy_4+0x48>
     118: d1004084     	sub	x4, x4, #0x10
     11c: 17ffffcb     	b	0x48 <sgemm_ncopy_4+0x48>
     120: b400066a     	cbz	x10, 0x1ec <sgemm_ncopy_4+0x1ec>
     124: 8b03046c     	add	x12, x3, x3, lsl #1
     128: d37ef46d     	lsl	x13, x3, #2
     12c: d37df06e     	lsl	x14, x3, #3
     130: d1000d4f     	sub	x15, x10, #0x3
     134: 91000570     	add	x16, x11, #0x1
     138: 9100204b     	add	x11, x2, #0x8
     13c: d37ef58c     	lsl	x12, x12, #2
     140: 14000006     	b	0x158 <sgemm_ncopy_4+0x158>
     144: 91004084     	add	x4, x4, #0x10
     148: d1000610     	sub	x16, x16, #0x1
     14c: 8b09016b     	add	x11, x11, x9
     150: f100061f     	cmp	x16, #0x1
     154: 5400042d     	b.le	0x1d8 <sgemm_ncopy_4+0x1d8>
     158: aa0b03f1     	mov	x17, x11
     15c: f100055f     	cmp	x10, #0x1
     160: bc5f8e20     	ldr	s0, [x17, #-0x8]!
     164: 8b0d0231     	add	x17, x17, x13
     168: bd400221     	ldr	s1, [x17]
     16c: 8b0d0231     	add	x17, x17, x13
     170: bd400222     	ldr	s2, [x17]
     174: bc6d6a23     	ldr	s3, [x17, x13]
     178: 2d000480     	stp	s0, s1, [x4]
     17c: 2d010c82     	stp	s2, s3, [x4, #0x8]
     180: 54fffe20     	b.eq	0x144 <sgemm_ncopy_4+0x144>
     184: 8b0d0171     	add	x17, x11, x13
     188: 8b0c0172     	add	x18, x11, x12
     18c: 8b0e0162     	add	x2, x11, x14
     190: bc5fc160     	ldur	s0, [x11, #-0x4]
     194: bc5fc221     	ldur	s1, [x17, #-0x4]
     198: bc5fc042     	ldur	s2, [x2, #-0x4]
     19c: bc5fc243     	ldur	s3, [x18, #-0x4]
     1a0: b1000dff     	cmn	x15, #0x3
     1a4: 2d020480     	stp	s0, s1, [x4, #0x10]
     1a8: 2d030c82     	stp	s2, s3, [x4, #0x18]
     1ac: 54000128     	b.hi	0x1d0 <sgemm_ncopy_4+0x1d0>
     1b0: bd400160     	ldr	s0, [x11]
     1b4: bc6d6961     	ldr	s1, [x11, x13]
     1b8: bc6e6962     	ldr	s2, [x11, x14]
     1bc: bc6c6963     	ldr	s3, [x11, x12]
     1c0: 2d040480     	stp	s0, s1, [x4, #0x20]
     1c4: 2d050c82     	stp	s2, s3, [x4, #0x28]
     1c8: 9100c084     	add	x4, x4, #0x30
     1cc: 17ffffdf     	b	0x148 <sgemm_ncopy_4+0x148>
     1d0: 91008084     	add	x4, x4, #0x20
     1d4: 17ffffdd     	b	0x148 <sgemm_ncopy_4+0x148>
     1d8: d1002162     	sub	x2, x11, #0x8
     1dc: 370800e1     	tbnz	w1, #0x1, 0x1f8 <sgemm_ncopy_4+0x1f8>
     1e0: aa0203e9     	mov	x9, x2
     1e4: 36000b01     	tbz	w1, #0x0, 0x344 <sgemm_ncopy_4+0x344>
     1e8: 1400005b     	b	0x354 <sgemm_ncopy_4+0x354>
     1ec: 9b037d69     	mul	x9, x11, x3
     1f0: 8b091042     	add	x2, x2, x9, lsl #4
     1f4: 360fff61     	tbz	w1, #0x1, 0x1e0 <sgemm_ncopy_4+0x1e0>
     1f8: 8b03084a     	add	x10, x2, x3, lsl #2
     1fc: 8b030c49     	add	x9, x2, x3, lsl #3
     200: f100051f     	cmp	x8, #0x1
     204: 5400020b     	b.lt	0x244 <sgemm_ncopy_4+0x244>
     208: f100111f     	cmp	x8, #0x4
     20c: 540003a2     	b.hs	0x280 <sgemm_ncopy_4+0x280>
     210: aa0403eb     	mov	x11, x4
     214: aa0203ec     	mov	x12, x2
     218: aa0803ed     	mov	x13, x8
     21c: 910005ad     	add	x13, x13, #0x1
     220: 6cc10d40     	ldp	d0, d3, [x10], #0x10
     224: 6cc10981     	ldp	d1, d2, [x12], #0x10
     228: d10005ad     	sub	x13, x13, #0x1
     22c: f10005bf     	cmp	x13, #0x1
     230: 4e803820     	zip1	v0.4s, v1.4s, v0.4s
     234: 4e833841     	zip1	v1.4s, v2.4s, v3.4s
     238: ac810560     	stp	q0, q1, [x11], #0x20
     23c: 54ffff28     	b.hi	0x220 <sgemm_ncopy_4+0x220>
     240: 14000003     	b	0x24c <sgemm_ncopy_4+0x24c>
     244: aa0403eb     	mov	x11, x4
     248: aa0203ec     	mov	x12, x2
     24c: f240040d     	ands	x13, x0, #0x3
     250: 54000120     	b.eq	0x274 <sgemm_ncopy_4+0x274>
     254: bd400180     	ldr	s0, [x12]
     258: bd400141     	ldr	s1, [x10]
     25c: f10005bf     	cmp	x13, #0x1
     260: 2d000560     	stp	s0, s1, [x11]
     264: 540005a1     	b.ne	0x318 <sgemm_ncopy_4+0x318>
     268: 91002164     	add	x4, x11, #0x8
     26c: 360006c1     	tbz	w1, #0x0, 0x344 <sgemm_ncopy_4+0x344>
     270: 14000039     	b	0x354 <sgemm_ncopy_4+0x354>
     274: aa0b03e4     	mov	x4, x11
     278: 36000661     	tbz	w1, #0x0, 0x344 <sgemm_ncopy_4+0x344>
     27c: 14000036     	b	0x354 <sgemm_ncopy_4+0x354>
     280: d37ced0b     	lsl	x11, x8, #4
     284: 8b08148c     	add	x12, x4, x8, lsl #5
     288: 8b0b004d     	add	x13, x2, x11
     28c: 8b03096b     	add	x11, x11, x3, lsl #2
     290: eb0d009f     	cmp	x4, x13
     294: fa4c3042     	ccmp	x2, x12, #0x2, lo
     298: 8b0b004d     	add	x13, x2, x11
     29c: 1a9f27eb     	cset	w11, lo
     2a0: eb0c015f     	cmp	x10, x12
     2a4: fa4d3082     	ccmp	x4, x13, #0x2, lo
     2a8: 54fffb43     	b.lo	0x210 <sgemm_ncopy_4+0x210>
     2ac: 3707fb2b     	tbnz	w11, #0x0, 0x210 <sgemm_ncopy_4+0x210>
     2b0: 927ff50e     	and	x14, x8, #0x7ffffffffffffffe
     2b4: d342080d     	ubfx	x13, x0, #2, #1
     2b8: d37ef46f     	lsl	x15, x3, #2
     2bc: d37cedcc     	lsl	x12, x14, #4
     2c0: 8b0e148b     	add	x11, x4, x14, lsl #5
     2c4: aa0e03f0     	mov	x16, x14
     2c8: 8b0c014a     	add	x10, x10, x12
     2cc: 8b0c004c     	add	x12, x2, x12
     2d0: 8b0f0051     	add	x17, x2, x15
     2d4: 0cdf0840     	ld4	{ v0.2s, v1.2s, v2.2s, v3.2s }, [x2], #32
     2d8: f1000a10     	subs	x16, x16, #0x2
     2dc: 0c400a24     	ld4	{ v4.2s, v5.2s, v6.2s, v7.2s }, [x17]
     2e0: 6e180480     	mov	v0.d[1], v4.d[0]
     2e4: 6e1804a1     	mov	v1.d[1], v5.d[0]
     2e8: 6e1804c2     	mov	v2.d[1], v6.d[0]
     2ec: 6e1804e3     	mov	v3.d[1], v7.d[0]
     2f0: 4e815805     	uzp2	v5.4s, v0.4s, v1.4s
     2f4: 4e811800     	uzp1	v0.4s, v0.4s, v1.4s
     2f8: 4e835844     	uzp2	v4.4s, v2.4s, v3.4s
     2fc: 4e831846     	uzp1	v6.4s, v2.4s, v3.4s
     300: ad011085     	stp	q5, q4, [x4, #0x20]
     304: ac821880     	stp	q0, q6, [x4], #0x40
     308: 54fffe41     	b.ne	0x2d0 <sgemm_ncopy_4+0x2d0>
     30c: eb0e011f     	cmp	x8, x14
     310: 54fff861     	b.ne	0x21c <sgemm_ncopy_4+0x21c>
     314: 17ffffce     	b	0x24c <sgemm_ncopy_4+0x24c>
     318: bd400580     	ldr	s0, [x12, #0x4]
     31c: bd400541     	ldr	s1, [x10, #0x4]
     320: d1000dad     	sub	x13, x13, #0x3
     324: b1000dbf     	cmn	x13, #0x3
     328: 2d010560     	stp	s0, s1, [x11, #0x8]
     32c: 54000108     	b.hi	0x34c <sgemm_ncopy_4+0x34c>
     330: bd400980     	ldr	s0, [x12, #0x8]
     334: bd400941     	ldr	s1, [x10, #0x8]
     338: 91006164     	add	x4, x11, #0x18
     33c: 2d020560     	stp	s0, s1, [x11, #0x10]
     340: 370000a1     	tbnz	w1, #0x0, 0x354 <sgemm_ncopy_4+0x354>
     344: 2a1f03e0     	mov	w0, wzr
     348: d65f03c0     	ret
     34c: 91004164     	add	x4, x11, #0x10
     350: 3607ffa1     	tbz	w1, #0x0, 0x344 <sgemm_ncopy_4+0x344>
     354: f100051f     	cmp	x8, #0x1
     358: 5400028b     	b.lt	0x3a8 <sgemm_ncopy_4+0x3a8>
     35c: f100211f     	cmp	x8, #0x8
     360: 54000103     	b.lo	0x380 <sgemm_ncopy_4+0x380>
     364: d37ced0a     	lsl	x10, x8, #4
     368: 8b0a012b     	add	x11, x9, x10
     36c: eb0b009f     	cmp	x4, x11
     370: 540003e2     	b.hs	0x3ec <sgemm_ncopy_4+0x3ec>
     374: 8b0a008a     	add	x10, x4, x10
     378: eb0a013f     	cmp	x9, x10
     37c: 54000382     	b.hs	0x3ec <sgemm_ncopy_4+0x3ec>
     380: aa0403ea     	mov	x10, x4
     384: aa0903eb     	mov	x11, x9
     388: aa0803ec     	mov	x12, x8
     38c: 91000588     	add	x8, x12, #0x1
     390: 3cc10560     	ldr	q0, [x11], #0x10
     394: d1000508     	sub	x8, x8, #0x1
     398: f100051f     	cmp	x8, #0x1
     39c: 3c810540     	str	q0, [x10], #0x10
     3a0: 54ffff88     	b.hi	0x390 <sgemm_ncopy_4+0x390>
     3a4: 14000003     	b	0x3b0 <sgemm_ncopy_4+0x3b0>
     3a8: aa0403ea     	mov	x10, x4
     3ac: aa0903eb     	mov	x11, x9
     3b0: f2400408     	ands	x8, x0, #0x3
     3b4: 54fffc80     	b.eq	0x344 <sgemm_ncopy_4+0x344>
     3b8: bd400160     	ldr	s0, [x11]
     3bc: f100051f     	cmp	x8, #0x1
     3c0: bd000140     	str	s0, [x10]
     3c4: 54fffc00     	b.eq	0x344 <sgemm_ncopy_4+0x344>
     3c8: bd400560     	ldr	s0, [x11, #0x4]
     3cc: d1000d08     	sub	x8, x8, #0x3
     3d0: b1000d1f     	cmn	x8, #0x3
     3d4: bd000540     	str	s0, [x10, #0x4]
     3d8: 54fffb68     	b.hi	0x344 <sgemm_ncopy_4+0x344>
     3dc: bd400960     	ldr	s0, [x11, #0x8]
     3e0: bd000940     	str	s0, [x10, #0x8]
     3e4: 2a1f03e0     	mov	w0, wzr
     3e8: d65f03c0     	ret
     3ec: 927ded0d     	and	x13, x8, #0x7ffffffffffffff8
     3f0: d342100c     	ubfx	x12, x0, #2, #3
     3f4: 9101008e     	add	x14, x4, #0x40
     3f8: d37cedab     	lsl	x11, x13, #4
     3fc: aa0d03ef     	mov	x15, x13
     400: 8b0b008a     	add	x10, x4, x11
     404: 8b0b012b     	add	x11, x9, x11
     408: 91010129     	add	x9, x9, #0x40
     40c: ad7f0121     	ldp	q1, q0, [x9, #-0x20]
     410: f10021ef     	subs	x15, x15, #0x8
     414: ad7e0923     	ldp	q3, q2, [x9, #-0x40]
     418: ad401125     	ldp	q5, q4, [x9]
     41c: ad411927     	ldp	q7, q6, [x9, #0x20]
     420: 91020129     	add	x9, x9, #0x80
     424: ad3e09c3     	stp	q3, q2, [x14, #-0x40]
     428: ad3f01c1     	stp	q1, q0, [x14, #-0x20]
     42c: ad0119c7     	stp	q7, q6, [x14, #0x20]
     430: ac8411c5     	stp	q5, q4, [x14], #0x80
     434: 54fffec1     	b.ne	0x40c <sgemm_ncopy_4+0x40c>
     438: eb0d011f     	cmp	x8, x13
     43c: 54fffa81     	b.ne	0x38c <sgemm_ncopy_4+0x38c>
     440: 17ffffdc     	b	0x3b0 <sgemm_ncopy_4+0x3b0>
