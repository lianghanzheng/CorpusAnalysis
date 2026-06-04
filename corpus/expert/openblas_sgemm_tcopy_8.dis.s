
/tmp/sgemm_tcopy_8.o:	file format elf64-littleaarch64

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
      34: d37ef414     	lsl	x20, x0, #2
      38: 927df02e     	and	x14, x1, #0xfffffffffffffff8
      3c: 927ef42f     	and	x15, x1, #0xfffffffffffffffc
      40: 927ff830     	and	x16, x1, #0xfffffffffffffffe
      44: 9b147dce     	mul	x14, x14, x20
      48: 9b147def     	mul	x15, x15, x20
      4c: 9b147e10     	mul	x16, x16, x20
      50: 8b0401ce     	add	x14, x14, x4
      54: 8b0401ef     	add	x15, x15, x4
      58: 8b040210     	add	x16, x16, x4
      5c: d37be805     	lsl	x5, x0, #5
      60: 9343fc13     	asr	x19, x0, #3
      64: f100027f     	cmp	x19, #0x0
      68: 540010ad     	b.le	0x27c <ASMNAME+0x27c>
      6c: d503201f     	nop
      70: d503201f     	nop
      74: d503201f     	nop
      78: d503201f     	nop
      7c: d503201f     	nop
      80: aa0203e6     	mov	x6, x2
      84: 8b0300c7     	add	x7, x6, x3
      88: 8b0300e8     	add	x8, x7, x3
      8c: 8b030109     	add	x9, x8, x3
      90: 8b03012a     	add	x10, x9, x3
      94: 8b03014b     	add	x11, x10, x3
      98: 8b03016c     	add	x12, x11, x3
      9c: 8b03018d     	add	x13, x12, x3
      a0: 8b0301a2     	add	x2, x13, x3
      a4: aa0403f6     	mov	x22, x4
      a8: 910402c4     	add	x4, x22, #0x100
      ac: 9343fc32     	asr	x18, x1, #3
      b0: f100025f     	cmp	x18, #0x0
      b4: 540004cd     	b.le	0x14c <ASMNAME+0x14c>
      b8: d503201f     	nop
      bc: d503201f     	nop
      c0: f98080c0     	prfm	pldl1keep, [x6, #0x100]
      c4: f98080e0     	prfm	pldl1keep, [x7, #0x100]
      c8: f9808100     	prfm	pldl1keep, [x8, #0x100]
      cc: f9808120     	prfm	pldl1keep, [x9, #0x100]
      d0: f9808140     	prfm	pldl1keep, [x10, #0x100]
      d4: f9808160     	prfm	pldl1keep, [x11, #0x100]
      d8: f9808180     	prfm	pldl1keep, [x12, #0x100]
      dc: f98081a0     	prfm	pldl1keep, [x13, #0x100]
      e0: ad4004c0     	ldp	q0, q1, [x6]
      e4: ad400ce2     	ldp	q2, q3, [x7]
      e8: 910080c6     	add	x6, x6, #0x20
      ec: 910080e7     	add	x7, x7, #0x20
      f0: 4c002ac0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x22]
      f4: 910102d4     	add	x20, x22, #0x40
      f8: ad401504     	ldp	q4, q5, [x8]
      fc: ad401d26     	ldp	q6, q7, [x9]
     100: 91008108     	add	x8, x8, #0x20
     104: 91008129     	add	x9, x9, #0x20
     108: 4c002a84     	st1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x20]
     10c: 91010294     	add	x20, x20, #0x40
     110: ad402548     	ldp	q8, q9, [x10]
     114: ad402d6a     	ldp	q10, q11, [x11]
     118: 9100814a     	add	x10, x10, #0x20
     11c: 9100816b     	add	x11, x11, #0x20
     120: 4c002a88     	st1	{ v8.4s, v9.4s, v10.4s, v11.4s }, [x20]
     124: 91010294     	add	x20, x20, #0x40
     128: ad40358c     	ldp	q12, q13, [x12]
     12c: ad403dae     	ldp	q14, q15, [x13]
     130: 9100818c     	add	x12, x12, #0x20
     134: 910081ad     	add	x13, x13, #0x20
     138: 4c002a8c     	st1	{ v12.4s, v13.4s, v14.4s, v15.4s }, [x20]
     13c: 91010294     	add	x20, x20, #0x40
     140: 8b0502d6     	add	x22, x22, x5
     144: f1000652     	subs	x18, x18, #0x1
     148: 54fffbc1     	b.ne	0xc0 <ASMNAME+0xc0>
     14c: f27e003f     	tst	x1, #0x4
     150: 540002ad     	b.le	0x1a4 <ASMNAME+0x1a4>
     154: 3dc000c0     	ldr	q0, [x6]
     158: 3dc000e1     	ldr	q1, [x7]
     15c: 3dc00102     	ldr	q2, [x8]
     160: 3dc00123     	ldr	q3, [x9]
     164: 910040c6     	add	x6, x6, #0x10
     168: 910040e7     	add	x7, x7, #0x10
     16c: 91004108     	add	x8, x8, #0x10
     170: 91004129     	add	x9, x9, #0x10
     174: 4c0029c0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x14]
     178: 910101ce     	add	x14, x14, #0x40
     17c: 3dc00144     	ldr	q4, [x10]
     180: 3dc00165     	ldr	q5, [x11]
     184: 3dc00186     	ldr	q6, [x12]
     188: 3dc001a7     	ldr	q7, [x13]
     18c: 9100414a     	add	x10, x10, #0x10
     190: 9100416b     	add	x11, x11, #0x10
     194: 9100418c     	add	x12, x12, #0x10
     198: 910041ad     	add	x13, x13, #0x10
     19c: 4c0029c4     	st1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x14]
     1a0: 910101ce     	add	x14, x14, #0x40
     1a4: f27f003f     	tst	x1, #0x2
     1a8: 5400032d     	b.le	0x20c <ASMNAME+0x20c>
     1ac: fd4000c0     	ldr	d0, [x6]
     1b0: fd4000e1     	ldr	d1, [x7]
     1b4: fd400102     	ldr	d2, [x8]
     1b8: fd400123     	ldr	d3, [x9]
     1bc: 910020c6     	add	x6, x6, #0x8
     1c0: 910020e7     	add	x7, x7, #0x8
     1c4: 91002108     	add	x8, x8, #0x8
     1c8: 91002129     	add	x9, x9, #0x8
     1cc: 6d0005e0     	stp	d0, d1, [x15]
     1d0: 910041ef     	add	x15, x15, #0x10
     1d4: 6d000de2     	stp	d2, d3, [x15]
     1d8: 910041ef     	add	x15, x15, #0x10
     1dc: fd400144     	ldr	d4, [x10]
     1e0: fd400165     	ldr	d5, [x11]
     1e4: fd400186     	ldr	d6, [x12]
     1e8: fd4001a7     	ldr	d7, [x13]
     1ec: 9100214a     	add	x10, x10, #0x8
     1f0: 9100216b     	add	x11, x11, #0x8
     1f4: 9100218c     	add	x12, x12, #0x8
     1f8: 910021ad     	add	x13, x13, #0x8
     1fc: 6d0015e4     	stp	d4, d5, [x15]
     200: 910041ef     	add	x15, x15, #0x10
     204: 6d001de6     	stp	d6, d7, [x15]
     208: 910041ef     	add	x15, x15, #0x10
     20c: f240003f     	tst	x1, #0x1
     210: 5400032d     	b.le	0x274 <ASMNAME+0x274>
     214: bd4000c0     	ldr	s0, [x6]
     218: bd4000e1     	ldr	s1, [x7]
     21c: bd400102     	ldr	s2, [x8]
     220: bd400123     	ldr	s3, [x9]
     224: 910010c6     	add	x6, x6, #0x4
     228: 910010e7     	add	x7, x7, #0x4
     22c: 91001108     	add	x8, x8, #0x4
     230: 91001129     	add	x9, x9, #0x4
     234: 2d000600     	stp	s0, s1, [x16]
     238: 91002210     	add	x16, x16, #0x8
     23c: 2d000e02     	stp	s2, s3, [x16]
     240: 91002210     	add	x16, x16, #0x8
     244: bd400144     	ldr	s4, [x10]
     248: bd400165     	ldr	s5, [x11]
     24c: bd400186     	ldr	s6, [x12]
     250: bd4001a7     	ldr	s7, [x13]
     254: fc408544     	ldr	d4, [x10], #0x8
     258: fc408565     	ldr	d5, [x11], #0x8
     25c: fc408586     	ldr	d6, [x12], #0x8
     260: fc4085a7     	ldr	d7, [x13], #0x8
     264: 2d001604     	stp	s4, s5, [x16]
     268: 91002210     	add	x16, x16, #0x8
     26c: 2d001e06     	stp	s6, s7, [x16]
     270: 91002210     	add	x16, x16, #0x8
     274: f1000673     	subs	x19, x19, #0x1
     278: 54fff041     	b.ne	0x80 <ASMNAME+0x80>
     27c: f240081f     	tst	x0, #0x7
     280: 5400142d     	b.le	0x504 <ASMNAME+0x504>
     284: f27e001f     	tst	x0, #0x4
     288: 5400092d     	b.le	0x3ac <ASMNAME+0x3ac>
     28c: aa0203e6     	mov	x6, x2
     290: 8b0300c7     	add	x7, x6, x3
     294: 8b0300e8     	add	x8, x7, x3
     298: 8b030109     	add	x9, x8, x3
     29c: 8b030122     	add	x2, x9, x3
     2a0: aa0403f6     	mov	x22, x4
     2a4: 910202c4     	add	x4, x22, #0x80
     2a8: 9343fc32     	asr	x18, x1, #3
     2ac: f100025f     	cmp	x18, #0x0
     2b0: 540002ed     	b.le	0x30c <ASMNAME+0x30c>
     2b4: d503201f     	nop
     2b8: d503201f     	nop
     2bc: d503201f     	nop
     2c0: f98080c0     	prfm	pldl1keep, [x6, #0x100]
     2c4: f98080e0     	prfm	pldl1keep, [x7, #0x100]
     2c8: f9808100     	prfm	pldl1keep, [x8, #0x100]
     2cc: f9808120     	prfm	pldl1keep, [x9, #0x100]
     2d0: ad4004c0     	ldp	q0, q1, [x6]
     2d4: ad400ce2     	ldp	q2, q3, [x7]
     2d8: 910080c6     	add	x6, x6, #0x20
     2dc: 910080e7     	add	x7, x7, #0x20
     2e0: 4c002ac0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x22]
     2e4: 910102d4     	add	x20, x22, #0x40
     2e8: ad401504     	ldp	q4, q5, [x8]
     2ec: ad401d26     	ldp	q6, q7, [x9]
     2f0: 91008108     	add	x8, x8, #0x20
     2f4: 91008129     	add	x9, x9, #0x20
     2f8: 4c002a84     	st1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x20]
     2fc: 91010294     	add	x20, x20, #0x40
     300: 8b0502d6     	add	x22, x22, x5
     304: f1000652     	subs	x18, x18, #0x1
     308: 54fffdc1     	b.ne	0x2c0 <ASMNAME+0x2c0>
     30c: f27e003f     	tst	x1, #0x4
     310: 5400016d     	b.le	0x33c <ASMNAME+0x33c>
     314: 3dc000c0     	ldr	q0, [x6]
     318: 3dc000e1     	ldr	q1, [x7]
     31c: 3dc00102     	ldr	q2, [x8]
     320: 3dc00123     	ldr	q3, [x9]
     324: 910040c6     	add	x6, x6, #0x10
     328: 910040e7     	add	x7, x7, #0x10
     32c: 91004108     	add	x8, x8, #0x10
     330: 91004129     	add	x9, x9, #0x10
     334: 4c0029c0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x14]
     338: 910101ce     	add	x14, x14, #0x40
     33c: f27f003f     	tst	x1, #0x2
     340: 540001ad     	b.le	0x374 <ASMNAME+0x374>
     344: fd4000c0     	ldr	d0, [x6]
     348: fd4000e1     	ldr	d1, [x7]
     34c: fd400102     	ldr	d2, [x8]
     350: fd400123     	ldr	d3, [x9]
     354: 910020c6     	add	x6, x6, #0x8
     358: 910020e7     	add	x7, x7, #0x8
     35c: 91002108     	add	x8, x8, #0x8
     360: 91002129     	add	x9, x9, #0x8
     364: 6d0005e0     	stp	d0, d1, [x15]
     368: 910041ef     	add	x15, x15, #0x10
     36c: 6d000de2     	stp	d2, d3, [x15]
     370: 910041ef     	add	x15, x15, #0x10
     374: f240003f     	tst	x1, #0x1
     378: 540001ad     	b.le	0x3ac <ASMNAME+0x3ac>
     37c: bd4000c0     	ldr	s0, [x6]
     380: bd4000e1     	ldr	s1, [x7]
     384: bd400102     	ldr	s2, [x8]
     388: bd400123     	ldr	s3, [x9]
     38c: 910010c6     	add	x6, x6, #0x4
     390: 910010e7     	add	x7, x7, #0x4
     394: 91001108     	add	x8, x8, #0x4
     398: 91001129     	add	x9, x9, #0x4
     39c: 2d000600     	stp	s0, s1, [x16]
     3a0: 91002210     	add	x16, x16, #0x8
     3a4: 2d000e02     	stp	s2, s3, [x16]
     3a8: 91002210     	add	x16, x16, #0x8
     3ac: f240041f     	tst	x0, #0x3
     3b0: 54000aad     	b.le	0x504 <ASMNAME+0x504>
     3b4: f27f001f     	tst	x0, #0x2
     3b8: 5400058d     	b.le	0x468 <ASMNAME+0x468>
     3bc: aa0203e6     	mov	x6, x2
     3c0: 8b0300c7     	add	x7, x6, x3
     3c4: 8b0300e2     	add	x2, x7, x3
     3c8: aa0403f6     	mov	x22, x4
     3cc: 910102c4     	add	x4, x22, #0x40
     3d0: 9343fc32     	asr	x18, x1, #3
     3d4: f100025f     	cmp	x18, #0x0
     3d8: 5400018d     	b.le	0x408 <ASMNAME+0x408>
     3dc: d503201f     	nop
     3e0: f98080c0     	prfm	pldl1keep, [x6, #0x100]
     3e4: f98080e0     	prfm	pldl1keep, [x7, #0x100]
     3e8: 4c40a8c0     	ld1	{ v0.4s, v1.4s }, [x6]
     3ec: 4c40a8e2     	ld1	{ v2.4s, v3.4s }, [x7]
     3f0: 910080c6     	add	x6, x6, #0x20
     3f4: 910080e7     	add	x7, x7, #0x20
     3f8: 4c002ac0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x22]
     3fc: 8b0502d6     	add	x22, x22, x5
     400: f1000652     	subs	x18, x18, #0x1
     404: 54fffee1     	b.ne	0x3e0 <ASMNAME+0x3e0>
     408: f27e003f     	tst	x1, #0x4
     40c: 540000ed     	b.le	0x428 <ASMNAME+0x428>
     410: 3dc000c0     	ldr	q0, [x6]
     414: 3dc000e1     	ldr	q1, [x7]
     418: 910040c6     	add	x6, x6, #0x10
     41c: 910040e7     	add	x7, x7, #0x10
     420: ad0005c0     	stp	q0, q1, [x14]
     424: 910081ce     	add	x14, x14, #0x20
     428: f27f003f     	tst	x1, #0x2
     42c: 540000ed     	b.le	0x448 <ASMNAME+0x448>
     430: fd4000c0     	ldr	d0, [x6]
     434: fd4000e1     	ldr	d1, [x7]
     438: 910020c6     	add	x6, x6, #0x8
     43c: 910020e7     	add	x7, x7, #0x8
     440: 6d0005e0     	stp	d0, d1, [x15]
     444: 910041ef     	add	x15, x15, #0x10
     448: f240003f     	tst	x1, #0x1
     44c: 540000ed     	b.le	0x468 <ASMNAME+0x468>
     450: bd4000c0     	ldr	s0, [x6]
     454: bd4000e1     	ldr	s1, [x7]
     458: 910010c6     	add	x6, x6, #0x4
     45c: 910010e7     	add	x7, x7, #0x4
     460: 2d000600     	stp	s0, s1, [x16]
     464: 91002210     	add	x16, x16, #0x8
     468: f240001f     	tst	x0, #0x1
     46c: 540004cd     	b.le	0x504 <ASMNAME+0x504>
     470: aa0203e6     	mov	x6, x2
     474: aa0403f6     	mov	x22, x4
     478: 9343fc32     	asr	x18, x1, #3
     47c: f100025f     	cmp	x18, #0x0
     480: 540001ed     	b.le	0x4bc <ASMNAME+0x4bc>
     484: d503201f     	nop
     488: d503201f     	nop
     48c: d503201f     	nop
     490: d503201f     	nop
     494: d503201f     	nop
     498: d503201f     	nop
     49c: d503201f     	nop
     4a0: f98080c0     	prfm	pldl1keep, [x6, #0x100]
     4a4: ad4004c0     	ldp	q0, q1, [x6]
     4a8: 910080c6     	add	x6, x6, #0x20
     4ac: ad0006c0     	stp	q0, q1, [x22]
     4b0: 8b0502d6     	add	x22, x22, x5
     4b4: f1000652     	subs	x18, x18, #0x1
     4b8: 54ffff41     	b.ne	0x4a0 <ASMNAME+0x4a0>
     4bc: f27e003f     	tst	x1, #0x4
     4c0: 540000ad     	b.le	0x4d4 <ASMNAME+0x4d4>
     4c4: 3dc000c0     	ldr	q0, [x6]
     4c8: 910040c6     	add	x6, x6, #0x10
     4cc: 3d8001c0     	str	q0, [x14]
     4d0: 910041ce     	add	x14, x14, #0x10
     4d4: f27f003f     	tst	x1, #0x2
     4d8: 540000ad     	b.le	0x4ec <ASMNAME+0x4ec>
     4dc: fd4000c0     	ldr	d0, [x6]
     4e0: 910020c6     	add	x6, x6, #0x8
     4e4: fd0001e0     	str	d0, [x15]
     4e8: 910021ef     	add	x15, x15, #0x8
     4ec: f240003f     	tst	x1, #0x1
     4f0: 540000ad     	b.le	0x504 <ASMNAME+0x504>
     4f4: bd4000c0     	ldr	s0, [x6]
     4f8: 910010c6     	add	x6, x6, #0x4
     4fc: bd000200     	str	s0, [x16]
     500: 91001210     	add	x16, x16, #0x4
     504: d2800000     	mov	x0, #0x0                // =0
     508: 6d4027e8     	ldp	d8, d9, [sp]
     50c: 6d412fea     	ldp	d10, d11, [sp, #0x10]
     510: 6d4237ec     	ldp	d12, d13, [sp, #0x20]
     514: 6d433fee     	ldp	d14, d15, [sp, #0x30]
     518: 6d4447f0     	ldp	d16, d17, [sp, #0x40]
     51c: a9454ff2     	ldp	x18, x19, [sp, #0x50]
     520: a94657f4     	ldp	x20, x21, [sp, #0x60]
     524: a9475ff6     	ldp	x22, x23, [sp, #0x70]
     528: a94867f8     	ldp	x24, x25, [sp, #0x80]
     52c: a9496ffa     	ldp	x26, x27, [sp, #0x90]
     530: f94053fc     	ldr	x28, [sp, #0xa0]
     534: 9102c3ff     	add	sp, sp, #0xb0
     538: d65f03c0     	ret
