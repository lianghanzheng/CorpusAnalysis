
/tmp/sgemm_tcopy_16.o:	file format elf64-littleaarch64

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
      38: 927cec2e     	and	x14, x1, #0xfffffffffffffff0
      3c: 927df02f     	and	x15, x1, #0xfffffffffffffff8
      40: 927ef430     	and	x16, x1, #0xfffffffffffffffc
      44: 927ff831     	and	x17, x1, #0xfffffffffffffffe
      48: 9b147dce     	mul	x14, x14, x20
      4c: 9b147def     	mul	x15, x15, x20
      50: 9b147e10     	mul	x16, x16, x20
      54: 9b147e31     	mul	x17, x17, x20
      58: 8b0401ce     	add	x14, x14, x4
      5c: 8b0401ef     	add	x15, x15, x4
      60: 8b040210     	add	x16, x16, x4
      64: 8b040231     	add	x17, x17, x4
      68: d37ae405     	lsl	x5, x0, #6
      6c: 9343fc13     	asr	x19, x0, #3
      70: f100027f     	cmp	x19, #0x0
      74: 5400148d     	b.le	0x304 <ASMNAME+0x304>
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
      a8: 910802c4     	add	x4, x22, #0x200
      ac: 9344fc35     	asr	x21, x1, #4
      b0: f10002bf     	cmp	x21, #0x0
      b4: 540005cd     	b.le	0x16c <ASMNAME+0x16c>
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
      e0: 4c4028c0     	ld1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x6]
      e4: 910100c6     	add	x6, x6, #0x40
      e8: 4c002ac0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x22]
      ec: 910102d4     	add	x20, x22, #0x40
      f0: 4c4028e4     	ld1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x7]
      f4: 910100e7     	add	x7, x7, #0x40
      f8: 4c002a84     	st1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x20]
      fc: 91010294     	add	x20, x20, #0x40
     100: 4c402908     	ld1	{ v8.4s, v9.4s, v10.4s, v11.4s }, [x8]
     104: 91010108     	add	x8, x8, #0x40
     108: 4c002a88     	st1	{ v8.4s, v9.4s, v10.4s, v11.4s }, [x20]
     10c: 91010294     	add	x20, x20, #0x40
     110: 4c40292c     	ld1	{ v12.4s, v13.4s, v14.4s, v15.4s }, [x9]
     114: 91010129     	add	x9, x9, #0x40
     118: 4c002a8c     	st1	{ v12.4s, v13.4s, v14.4s, v15.4s }, [x20]
     11c: 91010294     	add	x20, x20, #0x40
     120: 4c402950     	ld1	{ v16.4s, v17.4s, v18.4s, v19.4s }, [x10]
     124: 9101014a     	add	x10, x10, #0x40
     128: 4c002a90     	st1	{ v16.4s, v17.4s, v18.4s, v19.4s }, [x20]
     12c: 91010294     	add	x20, x20, #0x40
     130: 4c402974     	ld1	{ v20.4s, v21.4s, v22.4s, v23.4s }, [x11]
     134: 9101016b     	add	x11, x11, #0x40
     138: 4c002a94     	st1	{ v20.4s, v21.4s, v22.4s, v23.4s }, [x20]
     13c: 91010294     	add	x20, x20, #0x40
     140: 4c402998     	ld1	{ v24.4s, v25.4s, v26.4s, v27.4s }, [x12]
     144: 9101018c     	add	x12, x12, #0x40
     148: 4c002a98     	st1	{ v24.4s, v25.4s, v26.4s, v27.4s }, [x20]
     14c: 91010294     	add	x20, x20, #0x40
     150: 4c4029bc     	ld1	{ v28.4s, v29.4s, v30.4s, v31.4s }, [x13]
     154: 910101ad     	add	x13, x13, #0x40
     158: 4c002a9c     	st1	{ v28.4s, v29.4s, v30.4s, v31.4s }, [x20]
     15c: 91010294     	add	x20, x20, #0x40
     160: 8b0502d6     	add	x22, x22, x5
     164: f10006b5     	subs	x21, x21, #0x1
     168: 54fffac1     	b.ne	0xc0 <ASMNAME+0xc0>
     16c: f27d003f     	tst	x1, #0x8
     170: 5400042d     	b.le	0x1f4 <ASMNAME+0x1f4>
     174: f98080c0     	prfm	pldl1keep, [x6, #0x100]
     178: f98080e0     	prfm	pldl1keep, [x7, #0x100]
     17c: f9808100     	prfm	pldl1keep, [x8, #0x100]
     180: f9808120     	prfm	pldl1keep, [x9, #0x100]
     184: f9808140     	prfm	pldl1keep, [x10, #0x100]
     188: f9808160     	prfm	pldl1keep, [x11, #0x100]
     18c: f9808180     	prfm	pldl1keep, [x12, #0x100]
     190: f98081a0     	prfm	pldl1keep, [x13, #0x100]
     194: ad4004c0     	ldp	q0, q1, [x6]
     198: ad400ce2     	ldp	q2, q3, [x7]
     19c: 910080c6     	add	x6, x6, #0x20
     1a0: 910080e7     	add	x7, x7, #0x20
     1a4: 4c0029c0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x14]
     1a8: 910101ce     	add	x14, x14, #0x40
     1ac: ad401504     	ldp	q4, q5, [x8]
     1b0: ad401d26     	ldp	q6, q7, [x9]
     1b4: 91008108     	add	x8, x8, #0x20
     1b8: 91008129     	add	x9, x9, #0x20
     1bc: 4c0029c4     	st1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x14]
     1c0: 910101ce     	add	x14, x14, #0x40
     1c4: ad402548     	ldp	q8, q9, [x10]
     1c8: ad402d6a     	ldp	q10, q11, [x11]
     1cc: 9100814a     	add	x10, x10, #0x20
     1d0: 9100816b     	add	x11, x11, #0x20
     1d4: 4c0029c8     	st1	{ v8.4s, v9.4s, v10.4s, v11.4s }, [x14]
     1d8: 910101ce     	add	x14, x14, #0x40
     1dc: ad40358c     	ldp	q12, q13, [x12]
     1e0: ad403dae     	ldp	q14, q15, [x13]
     1e4: 9100818c     	add	x12, x12, #0x20
     1e8: 910081ad     	add	x13, x13, #0x20
     1ec: 4c0029cc     	st1	{ v12.4s, v13.4s, v14.4s, v15.4s }, [x14]
     1f0: 910101ce     	add	x14, x14, #0x40
     1f4: f27e003f     	tst	x1, #0x4
     1f8: 540002ad     	b.le	0x24c <ASMNAME+0x24c>
     1fc: 3dc000c0     	ldr	q0, [x6]
     200: 3dc000e1     	ldr	q1, [x7]
     204: 3dc00102     	ldr	q2, [x8]
     208: 3dc00123     	ldr	q3, [x9]
     20c: 910040c6     	add	x6, x6, #0x10
     210: 910040e7     	add	x7, x7, #0x10
     214: 91004108     	add	x8, x8, #0x10
     218: 91004129     	add	x9, x9, #0x10
     21c: 4c0029e0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x15]
     220: 910101ef     	add	x15, x15, #0x40
     224: 3dc00144     	ldr	q4, [x10]
     228: 3dc00165     	ldr	q5, [x11]
     22c: 3dc00186     	ldr	q6, [x12]
     230: 3dc001a7     	ldr	q7, [x13]
     234: 9100414a     	add	x10, x10, #0x10
     238: 9100416b     	add	x11, x11, #0x10
     23c: 9100418c     	add	x12, x12, #0x10
     240: 910041ad     	add	x13, x13, #0x10
     244: 4c0029e4     	st1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x15]
     248: 910101ef     	add	x15, x15, #0x40
     24c: f27f003f     	tst	x1, #0x2
     250: 5400032d     	b.le	0x2b4 <ASMNAME+0x2b4>
     254: fd4000c0     	ldr	d0, [x6]
     258: fd4000e1     	ldr	d1, [x7]
     25c: fd400102     	ldr	d2, [x8]
     260: fd400123     	ldr	d3, [x9]
     264: 910020c6     	add	x6, x6, #0x8
     268: 910020e7     	add	x7, x7, #0x8
     26c: 91002108     	add	x8, x8, #0x8
     270: 91002129     	add	x9, x9, #0x8
     274: 6d000600     	stp	d0, d1, [x16]
     278: 91004210     	add	x16, x16, #0x10
     27c: 6d000e02     	stp	d2, d3, [x16]
     280: 91004210     	add	x16, x16, #0x10
     284: fd400144     	ldr	d4, [x10]
     288: fd400165     	ldr	d5, [x11]
     28c: fd400186     	ldr	d6, [x12]
     290: fd4001a7     	ldr	d7, [x13]
     294: 9100214a     	add	x10, x10, #0x8
     298: 9100216b     	add	x11, x11, #0x8
     29c: 9100218c     	add	x12, x12, #0x8
     2a0: 910021ad     	add	x13, x13, #0x8
     2a4: 6d001604     	stp	d4, d5, [x16]
     2a8: 91004210     	add	x16, x16, #0x10
     2ac: 6d001e06     	stp	d6, d7, [x16]
     2b0: 91004210     	add	x16, x16, #0x10
     2b4: f240003f     	tst	x1, #0x1
     2b8: 5400022d     	b.le	0x2fc <ASMNAME+0x2fc>
     2bc: bd4000c0     	ldr	s0, [x6]
     2c0: bd4000e1     	ldr	s1, [x7]
     2c4: bd400102     	ldr	s2, [x8]
     2c8: bd400123     	ldr	s3, [x9]
     2cc: 2d000620     	stp	s0, s1, [x17]
     2d0: 91002231     	add	x17, x17, #0x8
     2d4: 2d000e22     	stp	s2, s3, [x17]
     2d8: 91002231     	add	x17, x17, #0x8
     2dc: bd400144     	ldr	s4, [x10]
     2e0: bd400165     	ldr	s5, [x11]
     2e4: bd400186     	ldr	s6, [x12]
     2e8: bd4001a7     	ldr	s7, [x13]
     2ec: 2d001624     	stp	s4, s5, [x17]
     2f0: 91002231     	add	x17, x17, #0x8
     2f4: 2d001e26     	stp	s6, s7, [x17]
     2f8: 91002231     	add	x17, x17, #0x8
     2fc: f1000673     	subs	x19, x19, #0x1
     300: 54ffec01     	b.ne	0x80 <ASMNAME+0x80>
     304: f240081f     	tst	x0, #0x7
     308: 540018cd     	b.le	0x620 <ASMNAME+0x620>
     30c: f27e001f     	tst	x0, #0x4
     310: 54000b8d     	b.le	0x480 <ASMNAME+0x480>
     314: aa0203e6     	mov	x6, x2
     318: 8b0300c7     	add	x7, x6, x3
     31c: 8b0300e8     	add	x8, x7, x3
     320: 8b030109     	add	x9, x8, x3
     324: 8b030122     	add	x2, x9, x3
     328: aa0403f6     	mov	x22, x4
     32c: 910402c4     	add	x4, x22, #0x100
     330: 9344fc35     	asr	x21, x1, #4
     334: f10002bf     	cmp	x21, #0x0
     338: 5400030d     	b.le	0x398 <ASMNAME+0x398>
     33c: d503201f     	nop
     340: f98080c0     	prfm	pldl1keep, [x6, #0x100]
     344: f98080e0     	prfm	pldl1keep, [x7, #0x100]
     348: f9808100     	prfm	pldl1keep, [x8, #0x100]
     34c: f9808120     	prfm	pldl1keep, [x9, #0x100]
     350: 4c4028c0     	ld1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x6]
     354: 910100c6     	add	x6, x6, #0x40
     358: 4c002ac0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x22]
     35c: 910102d4     	add	x20, x22, #0x40
     360: 4c4028e4     	ld1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x7]
     364: 910100e7     	add	x7, x7, #0x40
     368: 4c002a84     	st1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x20]
     36c: 91010294     	add	x20, x20, #0x40
     370: 4c402908     	ld1	{ v8.4s, v9.4s, v10.4s, v11.4s }, [x8]
     374: 91010108     	add	x8, x8, #0x40
     378: 4c002a88     	st1	{ v8.4s, v9.4s, v10.4s, v11.4s }, [x20]
     37c: 91010294     	add	x20, x20, #0x40
     380: 4c40292c     	ld1	{ v12.4s, v13.4s, v14.4s, v15.4s }, [x9]
     384: 91010129     	add	x9, x9, #0x40
     388: 4c002a8c     	st1	{ v12.4s, v13.4s, v14.4s, v15.4s }, [x20]
     38c: 8b0502d6     	add	x22, x22, x5
     390: f10006b5     	subs	x21, x21, #0x1
     394: 54fffd61     	b.ne	0x340 <ASMNAME+0x340>
     398: f27d003f     	tst	x1, #0x8
     39c: 5400022d     	b.le	0x3e0 <ASMNAME+0x3e0>
     3a0: f98080c0     	prfm	pldl1keep, [x6, #0x100]
     3a4: f98080e0     	prfm	pldl1keep, [x7, #0x100]
     3a8: f9808100     	prfm	pldl1keep, [x8, #0x100]
     3ac: f9808120     	prfm	pldl1keep, [x9, #0x100]
     3b0: ad4004c0     	ldp	q0, q1, [x6]
     3b4: ad400ce2     	ldp	q2, q3, [x7]
     3b8: 910080c6     	add	x6, x6, #0x20
     3bc: 910080e7     	add	x7, x7, #0x20
     3c0: 4c0029c0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x14]
     3c4: 910101ce     	add	x14, x14, #0x40
     3c8: ad401504     	ldp	q4, q5, [x8]
     3cc: ad401d26     	ldp	q6, q7, [x9]
     3d0: 91008108     	add	x8, x8, #0x20
     3d4: 91008129     	add	x9, x9, #0x20
     3d8: 4c0029c4     	st1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x14]
     3dc: 910101ce     	add	x14, x14, #0x40
     3e0: f27e003f     	tst	x1, #0x4
     3e4: 5400016d     	b.le	0x410 <ASMNAME+0x410>
     3e8: 3dc000c0     	ldr	q0, [x6]
     3ec: 3dc000e1     	ldr	q1, [x7]
     3f0: 3dc00102     	ldr	q2, [x8]
     3f4: 3dc00123     	ldr	q3, [x9]
     3f8: 910040c6     	add	x6, x6, #0x10
     3fc: 910040e7     	add	x7, x7, #0x10
     400: 91004108     	add	x8, x8, #0x10
     404: 91004129     	add	x9, x9, #0x10
     408: 4c0029e0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x15]
     40c: 910101ef     	add	x15, x15, #0x40
     410: f27f003f     	tst	x1, #0x2
     414: 540001ad     	b.le	0x448 <ASMNAME+0x448>
     418: fd4000c0     	ldr	d0, [x6]
     41c: fd4000e1     	ldr	d1, [x7]
     420: fd400102     	ldr	d2, [x8]
     424: fd400123     	ldr	d3, [x9]
     428: 910020c6     	add	x6, x6, #0x8
     42c: 910020e7     	add	x7, x7, #0x8
     430: 91002108     	add	x8, x8, #0x8
     434: 91002129     	add	x9, x9, #0x8
     438: 6d000600     	stp	d0, d1, [x16]
     43c: 91004210     	add	x16, x16, #0x10
     440: 6d000e02     	stp	d2, d3, [x16]
     444: 91004210     	add	x16, x16, #0x10
     448: f240003f     	tst	x1, #0x1
     44c: 540001ad     	b.le	0x480 <ASMNAME+0x480>
     450: bd4000c0     	ldr	s0, [x6]
     454: bd4000e1     	ldr	s1, [x7]
     458: bd400102     	ldr	s2, [x8]
     45c: bd400123     	ldr	s3, [x9]
     460: 910010c6     	add	x6, x6, #0x4
     464: 910010e7     	add	x7, x7, #0x4
     468: 91001108     	add	x8, x8, #0x4
     46c: 91001129     	add	x9, x9, #0x4
     470: 2d000620     	stp	s0, s1, [x17]
     474: 91002231     	add	x17, x17, #0x8
     478: 2d000e22     	stp	s2, s3, [x17]
     47c: 91002231     	add	x17, x17, #0x8
     480: f240041f     	tst	x0, #0x3
     484: 54000ced     	b.le	0x620 <ASMNAME+0x620>
     488: f27f001f     	tst	x0, #0x2
     48c: 5400076d     	b.le	0x578 <ASMNAME+0x578>
     490: aa0203e6     	mov	x6, x2
     494: 8b0300c7     	add	x7, x6, x3
     498: 8b0300e2     	add	x2, x7, x3
     49c: aa0403f6     	mov	x22, x4
     4a0: 910202c4     	add	x4, x22, #0x80
     4a4: 9344fc35     	asr	x21, x1, #4
     4a8: f10002bf     	cmp	x21, #0x0
     4ac: 5400022d     	b.le	0x4f0 <ASMNAME+0x4f0>
     4b0: d503201f     	nop
     4b4: d503201f     	nop
     4b8: d503201f     	nop
     4bc: d503201f     	nop
     4c0: f98080c0     	prfm	pldl1keep, [x6, #0x100]
     4c4: f98080e0     	prfm	pldl1keep, [x7, #0x100]
     4c8: 4c4028c0     	ld1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x6]
     4cc: 910100c6     	add	x6, x6, #0x40
     4d0: 4c4028e4     	ld1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x7]
     4d4: 910100e7     	add	x7, x7, #0x40
     4d8: 4c002ac0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x22]
     4dc: 910102d4     	add	x20, x22, #0x40
     4e0: 4c002a84     	st1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x20]
     4e4: 8b0502d6     	add	x22, x22, x5
     4e8: f10006b5     	subs	x21, x21, #0x1
     4ec: 54fffea1     	b.ne	0x4c0 <ASMNAME+0x4c0>
     4f0: f27d003f     	tst	x1, #0x8
     4f4: 5400012d     	b.le	0x518 <ASMNAME+0x518>
     4f8: f98080c0     	prfm	pldl1keep, [x6, #0x100]
     4fc: f98080e0     	prfm	pldl1keep, [x7, #0x100]
     500: 4c40a8c0     	ld1	{ v0.4s, v1.4s }, [x6]
     504: 4c40a8e2     	ld1	{ v2.4s, v3.4s }, [x7]
     508: 910080c6     	add	x6, x6, #0x20
     50c: 910080e7     	add	x7, x7, #0x20
     510: 4c0029c0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x14]
     514: 910101ce     	add	x14, x14, #0x40
     518: f27e003f     	tst	x1, #0x4
     51c: 540000ed     	b.le	0x538 <ASMNAME+0x538>
     520: 3dc000c0     	ldr	q0, [x6]
     524: 3dc000e1     	ldr	q1, [x7]
     528: 910040c6     	add	x6, x6, #0x10
     52c: 910040e7     	add	x7, x7, #0x10
     530: ad0005e0     	stp	q0, q1, [x15]
     534: 910081ef     	add	x15, x15, #0x20
     538: f27f003f     	tst	x1, #0x2
     53c: 540000ed     	b.le	0x558 <ASMNAME+0x558>
     540: fd4000c0     	ldr	d0, [x6]
     544: fd4000e1     	ldr	d1, [x7]
     548: 910020c6     	add	x6, x6, #0x8
     54c: 910020e7     	add	x7, x7, #0x8
     550: 6d000600     	stp	d0, d1, [x16]
     554: 91004210     	add	x16, x16, #0x10
     558: f240003f     	tst	x1, #0x1
     55c: 540000ed     	b.le	0x578 <ASMNAME+0x578>
     560: bd4000c0     	ldr	s0, [x6]
     564: bd4000e1     	ldr	s1, [x7]
     568: 910010c6     	add	x6, x6, #0x4
     56c: 910010e7     	add	x7, x7, #0x4
     570: 2d000620     	stp	s0, s1, [x17]
     574: 91002231     	add	x17, x17, #0x8
     578: f240001f     	tst	x0, #0x1
     57c: 5400052d     	b.le	0x620 <ASMNAME+0x620>
     580: aa0203e6     	mov	x6, x2
     584: aa0403f6     	mov	x22, x4
     588: 9344fc35     	asr	x21, x1, #4
     58c: f10002bf     	cmp	x21, #0x0
     590: 5400016d     	b.le	0x5bc <ASMNAME+0x5bc>
     594: d503201f     	nop
     598: d503201f     	nop
     59c: d503201f     	nop
     5a0: f98080c0     	prfm	pldl1keep, [x6, #0x100]
     5a4: 4c4028c0     	ld1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x6]
     5a8: 910100c6     	add	x6, x6, #0x40
     5ac: 4c002ac0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x22]
     5b0: 8b0502d6     	add	x22, x22, x5
     5b4: f10006b5     	subs	x21, x21, #0x1
     5b8: 54ffff41     	b.ne	0x5a0 <ASMNAME+0x5a0>
     5bc: f27d003f     	tst	x1, #0x8
     5c0: 540000cd     	b.le	0x5d8 <ASMNAME+0x5d8>
     5c4: f98080c0     	prfm	pldl1keep, [x6, #0x100]
     5c8: ad4004c0     	ldp	q0, q1, [x6]
     5cc: 910080c6     	add	x6, x6, #0x20
     5d0: ad0005c0     	stp	q0, q1, [x14]
     5d4: 910081ce     	add	x14, x14, #0x20
     5d8: f27e003f     	tst	x1, #0x4
     5dc: 540000ad     	b.le	0x5f0 <ASMNAME+0x5f0>
     5e0: 3dc000c0     	ldr	q0, [x6]
     5e4: 910040c6     	add	x6, x6, #0x10
     5e8: 3d8001e0     	str	q0, [x15]
     5ec: 910041ef     	add	x15, x15, #0x10
     5f0: f27f003f     	tst	x1, #0x2
     5f4: 540000ad     	b.le	0x608 <ASMNAME+0x608>
     5f8: fd4000c0     	ldr	d0, [x6]
     5fc: 910020c6     	add	x6, x6, #0x8
     600: fd000200     	str	d0, [x16]
     604: 91002210     	add	x16, x16, #0x8
     608: f240003f     	tst	x1, #0x1
     60c: 540000ad     	b.le	0x620 <ASMNAME+0x620>
     610: bd4000c0     	ldr	s0, [x6]
     614: 910010c6     	add	x6, x6, #0x4
     618: bd000220     	str	s0, [x17]
     61c: 91001231     	add	x17, x17, #0x4
     620: d2800000     	mov	x0, #0x0                // =0
     624: 6d4027e8     	ldp	d8, d9, [sp]
     628: 6d412fea     	ldp	d10, d11, [sp, #0x10]
     62c: 6d4237ec     	ldp	d12, d13, [sp, #0x20]
     630: 6d433fee     	ldp	d14, d15, [sp, #0x30]
     634: 6d4447f0     	ldp	d16, d17, [sp, #0x40]
     638: a9454ff2     	ldp	x18, x19, [sp, #0x50]
     63c: a94657f4     	ldp	x20, x21, [sp, #0x60]
     640: a9475ff6     	ldp	x22, x23, [sp, #0x70]
     644: a94867f8     	ldp	x24, x25, [sp, #0x80]
     648: a9496ffa     	ldp	x26, x27, [sp, #0x90]
     64c: f94053fc     	ldr	x28, [sp, #0xa0]
     650: 9102c3ff     	add	sp, sp, #0xb0
     654: d65f03c0     	ret
