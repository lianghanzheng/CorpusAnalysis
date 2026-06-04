
/tmp/sgemm_ncopy_8.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <ASMNAME>:
       0: d102c3ff     	sub	sp, sp, #0xb0
       4: 6d0027e8     	stp	d8, d9, [sp]
       8: 6d012fea     	stp	d10, d11, [sp, #0x10]
       c: 6d0237ec     	stp	d12, d13, [sp, #0x20]
      10: 6d033fee     	stp	d14, d15, [sp, #0x30]
      14: 6d0447f0     	stp	d16, d17, [sp, #0x40]
      18: a9054ff2     	stp	x18, x19, [sp, #0x50]
      1c: a90657f4     	stp	x20, x21, [sp, #0x60]
      20: a9075ff6     	stp	x22, x23, [sp, #0x70]
      24: a90867f8     	stp	x24, x25, [sp, #0x80]
      28: a9096ffa     	stp	x26, x27, [sp, #0x90]
      2c: f90053fc     	str	x28, [sp, #0xa0]
      30: d37ef463     	lsl	x3, x3, #2
      34: 9343fc2e     	asr	x14, x1, #3
      38: f10001df     	cmp	x14, #0x0
      3c: 540012ed     	b.le	0x298 <ASMNAME+0x298>
      40: aa0203e5     	mov	x5, x2
      44: 8b0300a6     	add	x6, x5, x3
      48: 8b0300c7     	add	x7, x6, x3
      4c: 8b0300e8     	add	x8, x7, x3
      50: 8b030109     	add	x9, x8, x3
      54: 8b03012a     	add	x10, x9, x3
      58: 8b03014b     	add	x11, x10, x3
      5c: 8b03016c     	add	x12, x11, x3
      60: 8b030182     	add	x2, x12, x3
      64: 9342fc0d     	asr	x13, x0, #2
      68: f10001bf     	cmp	x13, #0x0
      6c: 54000c2d     	b.le	0x1f0 <ASMNAME+0x1f0>
      70: 9344fc0f     	asr	x15, x0, #4
      74: aa0503f0     	mov	x16, x5
      78: d503201f     	nop
      7c: d503201f     	nop
      80: bc440600     	ldr	s0, [x16], #0x40
      84: f10005ef     	subs	x15, x15, #0x1
      88: 54ffffcc     	b.gt	0x80 <ASMNAME+0x80>
      8c: 9344fc0f     	asr	x15, x0, #4
      90: aa0603f0     	mov	x16, x6
      94: d503201f     	nop
      98: d503201f     	nop
      9c: d503201f     	nop
      a0: bc440600     	ldr	s0, [x16], #0x40
      a4: f10005ef     	subs	x15, x15, #0x1
      a8: 54ffffcc     	b.gt	0xa0 <ASMNAME+0xa0>
      ac: 9344fc0f     	asr	x15, x0, #4
      b0: aa0703f0     	mov	x16, x7
      b4: d503201f     	nop
      b8: d503201f     	nop
      bc: d503201f     	nop
      c0: bc440600     	ldr	s0, [x16], #0x40
      c4: f10005ef     	subs	x15, x15, #0x1
      c8: 54ffffcc     	b.gt	0xc0 <ASMNAME+0xc0>
      cc: 9344fc0f     	asr	x15, x0, #4
      d0: aa0803f0     	mov	x16, x8
      d4: d503201f     	nop
      d8: d503201f     	nop
      dc: d503201f     	nop
      e0: bc440600     	ldr	s0, [x16], #0x40
      e4: f10005ef     	subs	x15, x15, #0x1
      e8: 54ffffcc     	b.gt	0xe0 <ASMNAME+0xe0>
      ec: 9344fc0f     	asr	x15, x0, #4
      f0: aa0903f0     	mov	x16, x9
      f4: d503201f     	nop
      f8: d503201f     	nop
      fc: d503201f     	nop
     100: bc440600     	ldr	s0, [x16], #0x40
     104: f10005ef     	subs	x15, x15, #0x1
     108: 54ffffcc     	b.gt	0x100 <ASMNAME+0x100>
     10c: 9344fc0f     	asr	x15, x0, #4
     110: aa0a03f0     	mov	x16, x10
     114: d503201f     	nop
     118: d503201f     	nop
     11c: d503201f     	nop
     120: bc440600     	ldr	s0, [x16], #0x40
     124: f10005ef     	subs	x15, x15, #0x1
     128: 54ffffcc     	b.gt	0x120 <ASMNAME+0x120>
     12c: 9344fc0f     	asr	x15, x0, #4
     130: aa0b03f0     	mov	x16, x11
     134: d503201f     	nop
     138: d503201f     	nop
     13c: d503201f     	nop
     140: bc440600     	ldr	s0, [x16], #0x40
     144: f10005ef     	subs	x15, x15, #0x1
     148: 54ffffcc     	b.gt	0x140 <ASMNAME+0x140>
     14c: 9344fc0f     	asr	x15, x0, #4
     150: aa0c03f0     	mov	x16, x12
     154: d503201f     	nop
     158: d503201f     	nop
     15c: d503201f     	nop
     160: bc440600     	ldr	s0, [x16], #0x40
     164: f10005ef     	subs	x15, x15, #0x1
     168: 54ffffcc     	b.gt	0x160 <ASMNAME+0x160>
     16c: d503201f     	nop
     170: d503201f     	nop
     174: d503201f     	nop
     178: d503201f     	nop
     17c: d503201f     	nop
     180: 3cc104a0     	ldr	q0, [x5], #0x10
     184: 3cc104c1     	ldr	q1, [x6], #0x10
     188: 3cc104e2     	ldr	q2, [x7], #0x10
     18c: 3cc10503     	ldr	q3, [x8], #0x10
     190: 4e813810     	zip1	v16.4s, v0.4s, v1.4s
     194: 4e833851     	zip1	v17.4s, v2.4s, v3.4s
     198: 4e817812     	zip2	v18.4s, v0.4s, v1.4s
     19c: 4e837853     	zip2	v19.4s, v2.4s, v3.4s
     1a0: 4ed13a08     	zip1	v8.2d, v16.2d, v17.2d
     1a4: 4ed17a0a     	zip2	v10.2d, v16.2d, v17.2d
     1a8: 4ed33a4c     	zip1	v12.2d, v18.2d, v19.2d
     1ac: 4ed37a4e     	zip2	v14.2d, v18.2d, v19.2d
     1b0: 3cc10524     	ldr	q4, [x9], #0x10
     1b4: 3cc10545     	ldr	q5, [x10], #0x10
     1b8: 3cc10566     	ldr	q6, [x11], #0x10
     1bc: 3cc10587     	ldr	q7, [x12], #0x10
     1c0: 4e853890     	zip1	v16.4s, v4.4s, v5.4s
     1c4: 4e8738d1     	zip1	v17.4s, v6.4s, v7.4s
     1c8: 4e857892     	zip2	v18.4s, v4.4s, v5.4s
     1cc: 4e8778d3     	zip2	v19.4s, v6.4s, v7.4s
     1d0: 4ed13a09     	zip1	v9.2d, v16.2d, v17.2d
     1d4: 4ed17a0b     	zip2	v11.2d, v16.2d, v17.2d
     1d8: 4ed33a4d     	zip1	v13.2d, v18.2d, v19.2d
     1dc: 4ed37a4f     	zip2	v15.2d, v18.2d, v19.2d
     1e0: 4c9f2888     	st1	{ v8.4s, v9.4s, v10.4s, v11.4s }, [x4], #64
     1e4: 4c9f288c     	st1	{ v12.4s, v13.4s, v14.4s, v15.4s }, [x4], #64
     1e8: f10005ad     	subs	x13, x13, #0x1
     1ec: 54fffca1     	b.ne	0x180 <ASMNAME+0x180>
     1f0: 927f000d     	and	x13, x0, #0x2
     1f4: f10001bf     	cmp	x13, #0x0
     1f8: 5400024d     	b.le	0x240 <ASMNAME+0x240>
     1fc: fc4084a0     	ldr	d0, [x5], #0x8
     200: fc4084c1     	ldr	d1, [x6], #0x8
     204: fc4084e2     	ldr	d2, [x7], #0x8
     208: fc408503     	ldr	d3, [x8], #0x8
     20c: 4e81380c     	zip1	v12.4s, v0.4s, v1.4s
     210: 4e83384d     	zip1	v13.4s, v2.4s, v3.4s
     214: 4ecd3988     	zip1	v8.2d, v12.2d, v13.2d
     218: 4ecd798a     	zip2	v10.2d, v12.2d, v13.2d
     21c: fc408524     	ldr	d4, [x9], #0x8
     220: fc408545     	ldr	d5, [x10], #0x8
     224: fc408566     	ldr	d6, [x11], #0x8
     228: fc408587     	ldr	d7, [x12], #0x8
     22c: 4e85388c     	zip1	v12.4s, v4.4s, v5.4s
     230: 4e8738cd     	zip1	v13.4s, v6.4s, v7.4s
     234: 4ecd3989     	zip1	v9.2d, v12.2d, v13.2d
     238: 4ecd798b     	zip2	v11.2d, v12.2d, v13.2d
     23c: 4c9f2888     	st1	{ v8.4s, v9.4s, v10.4s, v11.4s }, [x4], #64
     240: 9240000d     	and	x13, x0, #0x1
     244: f10001bf     	cmp	x13, #0x0
     248: 5400024d     	b.le	0x290 <ASMNAME+0x290>
     24c: bc4044a0     	ldr	s0, [x5], #0x4
     250: bc4044c1     	ldr	s1, [x6], #0x4
     254: 6e040408     	mov	v8.s[0], v0.s[0]
     258: 6e0c0428     	mov	v8.s[1], v1.s[0]
     25c: bc4044e2     	ldr	s2, [x7], #0x4
     260: bc404503     	ldr	s3, [x8], #0x4
     264: 6e140448     	mov	v8.s[2], v2.s[0]
     268: 6e1c0468     	mov	v8.s[3], v3.s[0]
     26c: bc404524     	ldr	s4, [x9], #0x4
     270: bc404545     	ldr	s5, [x10], #0x4
     274: 6e040489     	mov	v9.s[0], v4.s[0]
     278: 6e0c04a9     	mov	v9.s[1], v5.s[0]
     27c: bc404566     	ldr	s6, [x11], #0x4
     280: bc404587     	ldr	s7, [x12], #0x4
     284: 6e1404c9     	mov	v9.s[2], v6.s[0]
     288: 6e1c04e9     	mov	v9.s[3], v7.s[0]
     28c: 4c9fa888     	st1	{ v8.4s, v9.4s }, [x4], #32
     290: f10005ce     	subs	x14, x14, #0x1
     294: 54ffed61     	b.ne	0x40 <ASMNAME+0x40>
     298: f240083f     	tst	x1, #0x7
     29c: 54000dad     	b.le	0x450 <ASMNAME+0x450>
     2a0: f27e003f     	tst	x1, #0x4
     2a4: 540006cd     	b.le	0x37c <ASMNAME+0x37c>
     2a8: aa0203e5     	mov	x5, x2
     2ac: 8b0300a6     	add	x6, x5, x3
     2b0: 8b0300c7     	add	x7, x6, x3
     2b4: 8b0300e8     	add	x8, x7, x3
     2b8: 8b030102     	add	x2, x8, x3
     2bc: 9342fc0d     	asr	x13, x0, #2
     2c0: f10001bf     	cmp	x13, #0x0
     2c4: 540002cd     	b.le	0x31c <ASMNAME+0x31c>
     2c8: d503201f     	nop
     2cc: d503201f     	nop
     2d0: d503201f     	nop
     2d4: d503201f     	nop
     2d8: d503201f     	nop
     2dc: d503201f     	nop
     2e0: 3cc104a0     	ldr	q0, [x5], #0x10
     2e4: 3cc104c1     	ldr	q1, [x6], #0x10
     2e8: 3cc104e2     	ldr	q2, [x7], #0x10
     2ec: 3cc10503     	ldr	q3, [x8], #0x10
     2f0: 4e81380c     	zip1	v12.4s, v0.4s, v1.4s
     2f4: 4e83384d     	zip1	v13.4s, v2.4s, v3.4s
     2f8: 4e81780e     	zip2	v14.4s, v0.4s, v1.4s
     2fc: 4e83784f     	zip2	v15.4s, v2.4s, v3.4s
     300: 4ecd3988     	zip1	v8.2d, v12.2d, v13.2d
     304: 4ecd7989     	zip2	v9.2d, v12.2d, v13.2d
     308: 4ecf39ca     	zip1	v10.2d, v14.2d, v15.2d
     30c: 4ecf79cb     	zip2	v11.2d, v14.2d, v15.2d
     310: 4c9f2888     	st1	{ v8.4s, v9.4s, v10.4s, v11.4s }, [x4], #64
     314: f10005ad     	subs	x13, x13, #0x1
     318: 54fffe41     	b.ne	0x2e0 <ASMNAME+0x2e0>
     31c: 927f000d     	and	x13, x0, #0x2
     320: f10001bf     	cmp	x13, #0x0
     324: 5400014d     	b.le	0x34c <ASMNAME+0x34c>
     328: fc4084a0     	ldr	d0, [x5], #0x8
     32c: fc4084c1     	ldr	d1, [x6], #0x8
     330: fc4084e2     	ldr	d2, [x7], #0x8
     334: fc408503     	ldr	d3, [x8], #0x8
     338: 4e81380a     	zip1	v10.4s, v0.4s, v1.4s
     33c: 4e83384b     	zip1	v11.4s, v2.4s, v3.4s
     340: 4ecb3948     	zip1	v8.2d, v10.2d, v11.2d
     344: 4ecb7949     	zip2	v9.2d, v10.2d, v11.2d
     348: 4c9fa888     	st1	{ v8.4s, v9.4s }, [x4], #32
     34c: 9240000d     	and	x13, x0, #0x1
     350: f10001bf     	cmp	x13, #0x0
     354: 5400014d     	b.le	0x37c <ASMNAME+0x37c>
     358: bc4044a0     	ldr	s0, [x5], #0x4
     35c: bc4044c1     	ldr	s1, [x6], #0x4
     360: 6e040408     	mov	v8.s[0], v0.s[0]
     364: 6e0c0428     	mov	v8.s[1], v1.s[0]
     368: bc4044e2     	ldr	s2, [x7], #0x4
     36c: bc404503     	ldr	s3, [x8], #0x4
     370: 6e140448     	mov	v8.s[2], v2.s[0]
     374: 6e1c0468     	mov	v8.s[3], v3.s[0]
     378: 4c9f7888     	st1	{ v8.4s }, [x4], #16
     37c: f27f003f     	tst	x1, #0x2
     380: 5400046d     	b.le	0x40c <ASMNAME+0x40c>
     384: aa0203e5     	mov	x5, x2
     388: 8b0300a6     	add	x6, x5, x3
     38c: 8b0300c2     	add	x2, x6, x3
     390: 9342fc0d     	asr	x13, x0, #2
     394: f10001bf     	cmp	x13, #0x0
     398: 540001ad     	b.le	0x3cc <ASMNAME+0x3cc>
     39c: d503201f     	nop
     3a0: 3cc104a0     	ldr	q0, [x5], #0x10
     3a4: 3cc104c1     	ldr	q1, [x6], #0x10
     3a8: 4e81380c     	zip1	v12.4s, v0.4s, v1.4s
     3ac: 4e81780d     	zip2	v13.4s, v0.4s, v1.4s
     3b0: 4e080588     	dup	v8.2d, v12.d[0]
     3b4: 4e180589     	dup	v9.2d, v12.d[1]
     3b8: 4e0805aa     	dup	v10.2d, v13.d[0]
     3bc: 4e1805ab     	dup	v11.2d, v13.d[1]
     3c0: 0c9f2888     	st1	{ v8.2s, v9.2s, v10.2s, v11.2s }, [x4], #32
     3c4: f10005ad     	subs	x13, x13, #0x1
     3c8: 54fffec1     	b.ne	0x3a0 <ASMNAME+0x3a0>
     3cc: 927f000d     	and	x13, x0, #0x2
     3d0: f10001bf     	cmp	x13, #0x0
     3d4: 540000cd     	b.le	0x3ec <ASMNAME+0x3ec>
     3d8: fc4084a0     	ldr	d0, [x5], #0x8
     3dc: fc4084c1     	ldr	d1, [x6], #0x8
     3e0: 0e813808     	zip1	v8.2s, v0.2s, v1.2s
     3e4: 0e817809     	zip2	v9.2s, v0.2s, v1.2s
     3e8: 0c9fa888     	st1	{ v8.2s, v9.2s }, [x4], #16
     3ec: 9240000d     	and	x13, x0, #0x1
     3f0: f10001bf     	cmp	x13, #0x0
     3f4: 540000cd     	b.le	0x40c <ASMNAME+0x40c>
     3f8: bc4044a0     	ldr	s0, [x5], #0x4
     3fc: bc4044c1     	ldr	s1, [x6], #0x4
     400: 6e040408     	mov	v8.s[0], v0.s[0]
     404: 6e0c0428     	mov	v8.s[1], v1.s[0]
     408: 0c9f7888     	st1	{ v8.2s }, [x4], #8
     40c: f240003f     	tst	x1, #0x1
     410: 5400020d     	b.le	0x450 <ASMNAME+0x450>
     414: aa0203e5     	mov	x5, x2
     418: aa0003ed     	mov	x13, x0
     41c: f10001bf     	cmp	x13, #0x0
     420: 5400018d     	b.le	0x450 <ASMNAME+0x450>
     424: d503201f     	nop
     428: d503201f     	nop
     42c: d503201f     	nop
     430: d503201f     	nop
     434: d503201f     	nop
     438: d503201f     	nop
     43c: d503201f     	nop
     440: bc4044a0     	ldr	s0, [x5], #0x4
     444: bc004480     	str	s0, [x4], #0x4
     448: f10005ad     	subs	x13, x13, #0x1
     44c: 54ffffa1     	b.ne	0x440 <ASMNAME+0x440>
     450: d2800000     	mov	x0, #0x0                // =0
     454: 6d4027e8     	ldp	d8, d9, [sp]
     458: 6d412fea     	ldp	d10, d11, [sp, #0x10]
     45c: 6d4237ec     	ldp	d12, d13, [sp, #0x20]
     460: 6d433fee     	ldp	d14, d15, [sp, #0x30]
     464: 6d4447f0     	ldp	d16, d17, [sp, #0x40]
     468: a9454ff2     	ldp	x18, x19, [sp, #0x50]
     46c: a94657f4     	ldp	x20, x21, [sp, #0x60]
     470: a9475ff6     	ldp	x22, x23, [sp, #0x70]
     474: a94867f8     	ldp	x24, x25, [sp, #0x80]
     478: a9496ffa     	ldp	x26, x27, [sp, #0x90]
     47c: f94053fc     	ldr	x28, [sp, #0xa0]
     480: 9102c3ff     	add	sp, sp, #0xb0
     484: d65f03c0     	ret
