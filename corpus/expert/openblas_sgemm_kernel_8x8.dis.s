
/tmp/sgemm_kernel_8x8.o:	file format elf64-littleaarch64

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
      30: 1e20400a     	fmov	s10, s0
      34: 1e20400b     	fmov	s11, s0
      38: 1e20400e     	fmov	s14, s0
      3c: 1e20400f     	fmov	s15, s0
      40: d37ef4c6     	lsl	x6, x6, #2
      44: aa0403eb     	mov	x11, x4
      48: aa0103ea     	mov	x10, x1
      4c: 9343fd4a     	asr	x10, x10, #3
      50: f100015f     	cmp	x10, #0x0
      54: 54006a4d     	b.le	0xd9c <ASMNAME+0xd9c>
      58: aa0503ec     	mov	x12, x5
      5c: 8b060ca5     	add	x5, x5, x6, lsl #3
      60: aa0303ef     	mov	x15, x3
      64: aa0003e9     	mov	x9, x0
      68: 9343fd29     	asr	x9, x9, #3
      6c: f100013f     	cmp	x9, #0x0
      70: 540024cd     	b.le	0x508 <ASMNAME+0x508>
      74: aa0403eb     	mov	x11, x4
      78: 9341fc48     	asr	x8, x2, #1
      7c: f100091f     	cmp	x8, #0x2
      80: 5400136b     	b.lt	0x2ec <ASMNAME+0x2ec>
      84: 4c407964     	ld1	{ v4.4s }, [x11]
      88: 9100416b     	add	x11, x11, #0x10
      8c: 4c407965     	ld1	{ v5.4s }, [x11]
      90: 9100416b     	add	x11, x11, #0x10
      94: 4c4079e0     	ld1	{ v0.4s }, [x15]
      98: 910041ef     	add	x15, x15, #0x10
      9c: 4c4079e1     	ld1	{ v1.4s }, [x15]
      a0: 910041ef     	add	x15, x15, #0x10
      a4: 4f849010     	fmul	v16.4s, v0.4s, v4.s[0]
      a8: 4f849031     	fmul	v17.4s, v1.4s, v4.s[0]
      ac: 4fa49012     	fmul	v18.4s, v0.4s, v4.s[1]
      b0: 4fa49033     	fmul	v19.4s, v1.4s, v4.s[1]
      b4: 4f849814     	fmul	v20.4s, v0.4s, v4.s[2]
      b8: 4f849835     	fmul	v21.4s, v1.4s, v4.s[2]
      bc: 4fa49816     	fmul	v22.4s, v0.4s, v4.s[3]
      c0: 4fa49837     	fmul	v23.4s, v1.4s, v4.s[3]
      c4: 4f859018     	fmul	v24.4s, v0.4s, v5.s[0]
      c8: 4f859039     	fmul	v25.4s, v1.4s, v5.s[0]
      cc: 4fa5901a     	fmul	v26.4s, v0.4s, v5.s[1]
      d0: 4fa5903b     	fmul	v27.4s, v1.4s, v5.s[1]
      d4: 4f85981c     	fmul	v28.4s, v0.4s, v5.s[2]
      d8: 4f85983d     	fmul	v29.4s, v1.4s, v5.s[2]
      dc: 4fa5981e     	fmul	v30.4s, v0.4s, v5.s[3]
      e0: 4fa5983f     	fmul	v31.4s, v1.4s, v5.s[3]
      e4: 4c407966     	ld1	{ v6.4s }, [x11]
      e8: 9100416b     	add	x11, x11, #0x10
      ec: 4c407967     	ld1	{ v7.4s }, [x11]
      f0: 9100416b     	add	x11, x11, #0x10
      f4: 4c4079e2     	ld1	{ v2.4s }, [x15]
      f8: 910041ef     	add	x15, x15, #0x10
      fc: 4c4079e3     	ld1	{ v3.4s }, [x15]
     100: 910041ef     	add	x15, x15, #0x10
     104: 4f861050     	fmla	v16.4s, v2.4s, v6.s[0]
     108: 4f861071     	fmla	v17.4s, v3.4s, v6.s[0]
     10c: 4fa61052     	fmla	v18.4s, v2.4s, v6.s[1]
     110: 4fa61073     	fmla	v19.4s, v3.4s, v6.s[1]
     114: 4f861854     	fmla	v20.4s, v2.4s, v6.s[2]
     118: 4f861875     	fmla	v21.4s, v3.4s, v6.s[2]
     11c: 4fa61856     	fmla	v22.4s, v2.4s, v6.s[3]
     120: 4fa61877     	fmla	v23.4s, v3.4s, v6.s[3]
     124: 4f871058     	fmla	v24.4s, v2.4s, v7.s[0]
     128: 4f871079     	fmla	v25.4s, v3.4s, v7.s[0]
     12c: 4fa7105a     	fmla	v26.4s, v2.4s, v7.s[1]
     130: 4fa7107b     	fmla	v27.4s, v3.4s, v7.s[1]
     134: 4f87185c     	fmla	v28.4s, v2.4s, v7.s[2]
     138: 4f87187d     	fmla	v29.4s, v3.4s, v7.s[2]
     13c: 4fa7185e     	fmla	v30.4s, v2.4s, v7.s[3]
     140: 4fa7187f     	fmla	v31.4s, v3.4s, v7.s[3]
     144: 4c407964     	ld1	{ v4.4s }, [x11]
     148: 9100416b     	add	x11, x11, #0x10
     14c: 4c407965     	ld1	{ v5.4s }, [x11]
     150: 9100416b     	add	x11, x11, #0x10
     154: 4c4079e0     	ld1	{ v0.4s }, [x15]
     158: 910041ef     	add	x15, x15, #0x10
     15c: 4c4079e1     	ld1	{ v1.4s }, [x15]
     160: 910041ef     	add	x15, x15, #0x10
     164: f1000908     	subs	x8, x8, #0x2
     168: 5400070d     	b.le	0x248 <ASMNAME+0x248>
     16c: d503201f     	nop
     170: d503201f     	nop
     174: d503201f     	nop
     178: d503201f     	nop
     17c: d503201f     	nop
     180: 4f841010     	fmla	v16.4s, v0.4s, v4.s[0]
     184: 4f841031     	fmla	v17.4s, v1.4s, v4.s[0]
     188: 4fa41012     	fmla	v18.4s, v0.4s, v4.s[1]
     18c: 4fa41033     	fmla	v19.4s, v1.4s, v4.s[1]
     190: 4f841814     	fmla	v20.4s, v0.4s, v4.s[2]
     194: 4f841835     	fmla	v21.4s, v1.4s, v4.s[2]
     198: 4fa41816     	fmla	v22.4s, v0.4s, v4.s[3]
     19c: 4fa41837     	fmla	v23.4s, v1.4s, v4.s[3]
     1a0: 4f851018     	fmla	v24.4s, v0.4s, v5.s[0]
     1a4: 4f851039     	fmla	v25.4s, v1.4s, v5.s[0]
     1a8: 4fa5101a     	fmla	v26.4s, v0.4s, v5.s[1]
     1ac: 4fa5103b     	fmla	v27.4s, v1.4s, v5.s[1]
     1b0: 4f85181c     	fmla	v28.4s, v0.4s, v5.s[2]
     1b4: 4f85183d     	fmla	v29.4s, v1.4s, v5.s[2]
     1b8: 4fa5181e     	fmla	v30.4s, v0.4s, v5.s[3]
     1bc: 4fa5183f     	fmla	v31.4s, v1.4s, v5.s[3]
     1c0: 4c407966     	ld1	{ v6.4s }, [x11]
     1c4: 9100416b     	add	x11, x11, #0x10
     1c8: 4c407967     	ld1	{ v7.4s }, [x11]
     1cc: 9100416b     	add	x11, x11, #0x10
     1d0: 4c4079e2     	ld1	{ v2.4s }, [x15]
     1d4: 910041ef     	add	x15, x15, #0x10
     1d8: 4c4079e3     	ld1	{ v3.4s }, [x15]
     1dc: 910041ef     	add	x15, x15, #0x10
     1e0: 4f861050     	fmla	v16.4s, v2.4s, v6.s[0]
     1e4: 4f861071     	fmla	v17.4s, v3.4s, v6.s[0]
     1e8: 4fa61052     	fmla	v18.4s, v2.4s, v6.s[1]
     1ec: 4fa61073     	fmla	v19.4s, v3.4s, v6.s[1]
     1f0: 4f861854     	fmla	v20.4s, v2.4s, v6.s[2]
     1f4: 4f861875     	fmla	v21.4s, v3.4s, v6.s[2]
     1f8: 4fa61856     	fmla	v22.4s, v2.4s, v6.s[3]
     1fc: 4fa61877     	fmla	v23.4s, v3.4s, v6.s[3]
     200: 4f871058     	fmla	v24.4s, v2.4s, v7.s[0]
     204: 4f871079     	fmla	v25.4s, v3.4s, v7.s[0]
     208: 4fa7105a     	fmla	v26.4s, v2.4s, v7.s[1]
     20c: 4fa7107b     	fmla	v27.4s, v3.4s, v7.s[1]
     210: 4f87185c     	fmla	v28.4s, v2.4s, v7.s[2]
     214: 4f87187d     	fmla	v29.4s, v3.4s, v7.s[2]
     218: 4fa7185e     	fmla	v30.4s, v2.4s, v7.s[3]
     21c: 4fa7187f     	fmla	v31.4s, v3.4s, v7.s[3]
     220: 4c407964     	ld1	{ v4.4s }, [x11]
     224: 9100416b     	add	x11, x11, #0x10
     228: 4c407965     	ld1	{ v5.4s }, [x11]
     22c: 9100416b     	add	x11, x11, #0x10
     230: 4c4079e0     	ld1	{ v0.4s }, [x15]
     234: 910041ef     	add	x15, x15, #0x10
     238: 4c4079e1     	ld1	{ v1.4s }, [x15]
     23c: 910041ef     	add	x15, x15, #0x10
     240: f1000508     	subs	x8, x8, #0x1
     244: 54fff9ec     	b.gt	0x180 <ASMNAME+0x180>
     248: 4f841010     	fmla	v16.4s, v0.4s, v4.s[0]
     24c: 4f841031     	fmla	v17.4s, v1.4s, v4.s[0]
     250: 4fa41012     	fmla	v18.4s, v0.4s, v4.s[1]
     254: 4fa41033     	fmla	v19.4s, v1.4s, v4.s[1]
     258: 4f841814     	fmla	v20.4s, v0.4s, v4.s[2]
     25c: 4f841835     	fmla	v21.4s, v1.4s, v4.s[2]
     260: 4fa41816     	fmla	v22.4s, v0.4s, v4.s[3]
     264: 4fa41837     	fmla	v23.4s, v1.4s, v4.s[3]
     268: 4f851018     	fmla	v24.4s, v0.4s, v5.s[0]
     26c: 4f851039     	fmla	v25.4s, v1.4s, v5.s[0]
     270: 4fa5101a     	fmla	v26.4s, v0.4s, v5.s[1]
     274: 4fa5103b     	fmla	v27.4s, v1.4s, v5.s[1]
     278: 4f85181c     	fmla	v28.4s, v0.4s, v5.s[2]
     27c: 4f85183d     	fmla	v29.4s, v1.4s, v5.s[2]
     280: 4fa5181e     	fmla	v30.4s, v0.4s, v5.s[3]
     284: 4fa5183f     	fmla	v31.4s, v1.4s, v5.s[3]
     288: 4c407966     	ld1	{ v6.4s }, [x11]
     28c: 9100416b     	add	x11, x11, #0x10
     290: 4c407967     	ld1	{ v7.4s }, [x11]
     294: 9100416b     	add	x11, x11, #0x10
     298: 4c4079e2     	ld1	{ v2.4s }, [x15]
     29c: 910041ef     	add	x15, x15, #0x10
     2a0: 4c4079e3     	ld1	{ v3.4s }, [x15]
     2a4: 910041ef     	add	x15, x15, #0x10
     2a8: 4f861050     	fmla	v16.4s, v2.4s, v6.s[0]
     2ac: 4f861071     	fmla	v17.4s, v3.4s, v6.s[0]
     2b0: 4fa61052     	fmla	v18.4s, v2.4s, v6.s[1]
     2b4: 4fa61073     	fmla	v19.4s, v3.4s, v6.s[1]
     2b8: 4f861854     	fmla	v20.4s, v2.4s, v6.s[2]
     2bc: 4f861875     	fmla	v21.4s, v3.4s, v6.s[2]
     2c0: 4fa61856     	fmla	v22.4s, v2.4s, v6.s[3]
     2c4: 4fa61877     	fmla	v23.4s, v3.4s, v6.s[3]
     2c8: 4f871058     	fmla	v24.4s, v2.4s, v7.s[0]
     2cc: 4f871079     	fmla	v25.4s, v3.4s, v7.s[0]
     2d0: 4fa7105a     	fmla	v26.4s, v2.4s, v7.s[1]
     2d4: 4fa7107b     	fmla	v27.4s, v3.4s, v7.s[1]
     2d8: 4f87185c     	fmla	v28.4s, v2.4s, v7.s[2]
     2dc: 4f87187d     	fmla	v29.4s, v3.4s, v7.s[2]
     2e0: 4fa7185e     	fmla	v30.4s, v2.4s, v7.s[3]
     2e4: 4fa7187f     	fmla	v31.4s, v3.4s, v7.s[3]
     2e8: 14000044     	b	0x3f8 <ASMNAME+0x3f8>
     2ec: f240011f     	tst	x8, #0x1
     2f0: 5400064d     	b.le	0x3b8 <ASMNAME+0x3b8>
     2f4: 4c407964     	ld1	{ v4.4s }, [x11]
     2f8: 9100416b     	add	x11, x11, #0x10
     2fc: 4c407965     	ld1	{ v5.4s }, [x11]
     300: 9100416b     	add	x11, x11, #0x10
     304: 4c4079e0     	ld1	{ v0.4s }, [x15]
     308: 910041ef     	add	x15, x15, #0x10
     30c: 4c4079e1     	ld1	{ v1.4s }, [x15]
     310: 910041ef     	add	x15, x15, #0x10
     314: 4f849010     	fmul	v16.4s, v0.4s, v4.s[0]
     318: 4f849031     	fmul	v17.4s, v1.4s, v4.s[0]
     31c: 4fa49012     	fmul	v18.4s, v0.4s, v4.s[1]
     320: 4fa49033     	fmul	v19.4s, v1.4s, v4.s[1]
     324: 4f849814     	fmul	v20.4s, v0.4s, v4.s[2]
     328: 4f849835     	fmul	v21.4s, v1.4s, v4.s[2]
     32c: 4fa49816     	fmul	v22.4s, v0.4s, v4.s[3]
     330: 4fa49837     	fmul	v23.4s, v1.4s, v4.s[3]
     334: 4f859018     	fmul	v24.4s, v0.4s, v5.s[0]
     338: 4f859039     	fmul	v25.4s, v1.4s, v5.s[0]
     33c: 4fa5901a     	fmul	v26.4s, v0.4s, v5.s[1]
     340: 4fa5903b     	fmul	v27.4s, v1.4s, v5.s[1]
     344: 4f85981c     	fmul	v28.4s, v0.4s, v5.s[2]
     348: 4f85983d     	fmul	v29.4s, v1.4s, v5.s[2]
     34c: 4fa5981e     	fmul	v30.4s, v0.4s, v5.s[3]
     350: 4fa5983f     	fmul	v31.4s, v1.4s, v5.s[3]
     354: 4c407966     	ld1	{ v6.4s }, [x11]
     358: 9100416b     	add	x11, x11, #0x10
     35c: 4c407967     	ld1	{ v7.4s }, [x11]
     360: 9100416b     	add	x11, x11, #0x10
     364: 4c4079e2     	ld1	{ v2.4s }, [x15]
     368: 910041ef     	add	x15, x15, #0x10
     36c: 4c4079e3     	ld1	{ v3.4s }, [x15]
     370: 910041ef     	add	x15, x15, #0x10
     374: 4f861050     	fmla	v16.4s, v2.4s, v6.s[0]
     378: 4f861071     	fmla	v17.4s, v3.4s, v6.s[0]
     37c: 4fa61052     	fmla	v18.4s, v2.4s, v6.s[1]
     380: 4fa61073     	fmla	v19.4s, v3.4s, v6.s[1]
     384: 4f861854     	fmla	v20.4s, v2.4s, v6.s[2]
     388: 4f861875     	fmla	v21.4s, v3.4s, v6.s[2]
     38c: 4fa61856     	fmla	v22.4s, v2.4s, v6.s[3]
     390: 4fa61877     	fmla	v23.4s, v3.4s, v6.s[3]
     394: 4f871058     	fmla	v24.4s, v2.4s, v7.s[0]
     398: 4f871079     	fmla	v25.4s, v3.4s, v7.s[0]
     39c: 4fa7105a     	fmla	v26.4s, v2.4s, v7.s[1]
     3a0: 4fa7107b     	fmla	v27.4s, v3.4s, v7.s[1]
     3a4: 4f87185c     	fmla	v28.4s, v2.4s, v7.s[2]
     3a8: 4f87187d     	fmla	v29.4s, v3.4s, v7.s[2]
     3ac: 4fa7185e     	fmla	v30.4s, v2.4s, v7.s[3]
     3b0: 4fa7187f     	fmla	v31.4s, v3.4s, v7.s[3]
     3b4: 14000011     	b	0x3f8 <ASMNAME+0x3f8>
     3b8: 1e2703f0     	fmov	s16, wzr
     3bc: 1e2703f1     	fmov	s17, wzr
     3c0: 1e204212     	fmov	s18, s16
     3c4: 1e204233     	fmov	s19, s17
     3c8: 1e2703f4     	fmov	s20, wzr
     3cc: 1e204215     	fmov	s21, s16
     3d0: 1e204236     	fmov	s22, s17
     3d4: 1e204257     	fmov	s23, s18
     3d8: 1e2703f8     	fmov	s24, wzr
     3dc: 1e204219     	fmov	s25, s16
     3e0: 1e20423a     	fmov	s26, s17
     3e4: 1e20425b     	fmov	s27, s18
     3e8: 1e2703fc     	fmov	s28, wzr
     3ec: 1e20421d     	fmov	s29, s16
     3f0: 1e20423e     	fmov	s30, s17
     3f4: 1e20425f     	fmov	s31, s18
     3f8: f2400048     	ands	x8, x2, #0x1
     3fc: 5400032d     	b.le	0x460 <ASMNAME+0x460>
     400: 4c407964     	ld1	{ v4.4s }, [x11]
     404: 9100416b     	add	x11, x11, #0x10
     408: 4c407965     	ld1	{ v5.4s }, [x11]
     40c: 9100416b     	add	x11, x11, #0x10
     410: 4c4079e0     	ld1	{ v0.4s }, [x15]
     414: 910041ef     	add	x15, x15, #0x10
     418: 4c4079e1     	ld1	{ v1.4s }, [x15]
     41c: 910041ef     	add	x15, x15, #0x10
     420: 4f841010     	fmla	v16.4s, v0.4s, v4.s[0]
     424: 4f841031     	fmla	v17.4s, v1.4s, v4.s[0]
     428: 4fa41012     	fmla	v18.4s, v0.4s, v4.s[1]
     42c: 4fa41033     	fmla	v19.4s, v1.4s, v4.s[1]
     430: 4f841814     	fmla	v20.4s, v0.4s, v4.s[2]
     434: 4f841835     	fmla	v21.4s, v1.4s, v4.s[2]
     438: 4fa41816     	fmla	v22.4s, v0.4s, v4.s[3]
     43c: 4fa41837     	fmla	v23.4s, v1.4s, v4.s[3]
     440: 4f851018     	fmla	v24.4s, v0.4s, v5.s[0]
     444: 4f851039     	fmla	v25.4s, v1.4s, v5.s[0]
     448: 4fa5101a     	fmla	v26.4s, v0.4s, v5.s[1]
     44c: 4fa5103b     	fmla	v27.4s, v1.4s, v5.s[1]
     450: 4f85181c     	fmla	v28.4s, v0.4s, v5.s[2]
     454: 4f85183d     	fmla	v29.4s, v1.4s, v5.s[2]
     458: 4fa5181e     	fmla	v30.4s, v0.4s, v5.s[3]
     45c: 4fa5183f     	fmla	v31.4s, v1.4s, v5.s[3]
     460: 8b06018d     	add	x13, x12, x6
     464: 4c40a980     	ld1	{ v0.4s, v1.4s }, [x12]
     468: 4f8a1200     	fmla	v0.4s, v16.4s, v10.s[0]
     46c: 4f8b1221     	fmla	v1.4s, v17.4s, v11.s[0]
     470: 4c00a980     	st1	{ v0.4s, v1.4s }, [x12]
     474: 8b0601ae     	add	x14, x13, x6
     478: 4c40a9a2     	ld1	{ v2.4s, v3.4s }, [x13]
     47c: 4f8e1242     	fmla	v2.4s, v18.4s, v14.s[0]
     480: 4f8f1263     	fmla	v3.4s, v19.4s, v15.s[0]
     484: 4c00a9a2     	st1	{ v2.4s, v3.4s }, [x13]
     488: 8b0601cd     	add	x13, x14, x6
     48c: 4c40a9c4     	ld1	{ v4.4s, v5.4s }, [x14]
     490: 4f8a1284     	fmla	v4.4s, v20.4s, v10.s[0]
     494: 4f8b12a5     	fmla	v5.4s, v21.4s, v11.s[0]
     498: 4c00a9c4     	st1	{ v4.4s, v5.4s }, [x14]
     49c: 8b0601ae     	add	x14, x13, x6
     4a0: 4c40a9a6     	ld1	{ v6.4s, v7.4s }, [x13]
     4a4: 4f8e12c6     	fmla	v6.4s, v22.4s, v14.s[0]
     4a8: 4f8f12e7     	fmla	v7.4s, v23.4s, v15.s[0]
     4ac: 4c00a9a6     	st1	{ v6.4s, v7.4s }, [x13]
     4b0: 8b0601cd     	add	x13, x14, x6
     4b4: 4c40a9c0     	ld1	{ v0.4s, v1.4s }, [x14]
     4b8: 4f8a1300     	fmla	v0.4s, v24.4s, v10.s[0]
     4bc: 4f8b1321     	fmla	v1.4s, v25.4s, v11.s[0]
     4c0: 4c00a9c0     	st1	{ v0.4s, v1.4s }, [x14]
     4c4: 8b0601ae     	add	x14, x13, x6
     4c8: 4c40a9a2     	ld1	{ v2.4s, v3.4s }, [x13]
     4cc: 4f8e1342     	fmla	v2.4s, v26.4s, v14.s[0]
     4d0: 4f8f1363     	fmla	v3.4s, v27.4s, v15.s[0]
     4d4: 4c00a9a2     	st1	{ v2.4s, v3.4s }, [x13]
     4d8: 8b0601cd     	add	x13, x14, x6
     4dc: 4c40a9c4     	ld1	{ v4.4s, v5.4s }, [x14]
     4e0: 4f8a1384     	fmla	v4.4s, v28.4s, v10.s[0]
     4e4: 4f8b13a5     	fmla	v5.4s, v29.4s, v11.s[0]
     4e8: 4c00a9c4     	st1	{ v4.4s, v5.4s }, [x14]
     4ec: 4c40a9a6     	ld1	{ v6.4s, v7.4s }, [x13]
     4f0: 4f8e13c6     	fmla	v6.4s, v30.4s, v14.s[0]
     4f4: 4f8f13e7     	fmla	v7.4s, v31.4s, v15.s[0]
     4f8: 4c00a9a6     	st1	{ v6.4s, v7.4s }, [x13]
     4fc: 9100818c     	add	x12, x12, #0x20
     500: f1000529     	subs	x9, x9, #0x1
     504: 54ffdb81     	b.ne	0x74 <ASMNAME+0x74>
     508: aa0003e9     	mov	x9, x0
     50c: f240093f     	tst	x9, #0x7
     510: 540043ed     	b.le	0xd8c <ASMNAME+0xd8c>
     514: f27e013f     	tst	x9, #0x4
     518: 540016cd     	b.le	0x7f0 <ASMNAME+0x7f0>
     51c: aa0403eb     	mov	x11, x4
     520: 9341fc48     	asr	x8, x2, #1
     524: f100091f     	cmp	x8, #0x2
     528: 54000b6b     	b.lt	0x694 <ASMNAME+0x694>
     52c: 4c407964     	ld1	{ v4.4s }, [x11]
     530: 9100416b     	add	x11, x11, #0x10
     534: 4c407965     	ld1	{ v5.4s }, [x11]
     538: 9100416b     	add	x11, x11, #0x10
     53c: 4c4079e0     	ld1	{ v0.4s }, [x15]
     540: 910041ef     	add	x15, x15, #0x10
     544: 4f849010     	fmul	v16.4s, v0.4s, v4.s[0]
     548: 4fa49012     	fmul	v18.4s, v0.4s, v4.s[1]
     54c: 4f849814     	fmul	v20.4s, v0.4s, v4.s[2]
     550: 4fa49816     	fmul	v22.4s, v0.4s, v4.s[3]
     554: 4f859018     	fmul	v24.4s, v0.4s, v5.s[0]
     558: 4fa5901a     	fmul	v26.4s, v0.4s, v5.s[1]
     55c: 4f85981c     	fmul	v28.4s, v0.4s, v5.s[2]
     560: 4fa5981e     	fmul	v30.4s, v0.4s, v5.s[3]
     564: 4c407966     	ld1	{ v6.4s }, [x11]
     568: 9100416b     	add	x11, x11, #0x10
     56c: 4c407967     	ld1	{ v7.4s }, [x11]
     570: 9100416b     	add	x11, x11, #0x10
     574: 4c4079e2     	ld1	{ v2.4s }, [x15]
     578: 910041ef     	add	x15, x15, #0x10
     57c: 4f861050     	fmla	v16.4s, v2.4s, v6.s[0]
     580: 4fa61052     	fmla	v18.4s, v2.4s, v6.s[1]
     584: 4f861854     	fmla	v20.4s, v2.4s, v6.s[2]
     588: 4fa61856     	fmla	v22.4s, v2.4s, v6.s[3]
     58c: 4f871058     	fmla	v24.4s, v2.4s, v7.s[0]
     590: 4fa7105a     	fmla	v26.4s, v2.4s, v7.s[1]
     594: 4f87185c     	fmla	v28.4s, v2.4s, v7.s[2]
     598: 4fa7185e     	fmla	v30.4s, v2.4s, v7.s[3]
     59c: 4c407964     	ld1	{ v4.4s }, [x11]
     5a0: 9100416b     	add	x11, x11, #0x10
     5a4: 4c407965     	ld1	{ v5.4s }, [x11]
     5a8: 9100416b     	add	x11, x11, #0x10
     5ac: 4c4079e0     	ld1	{ v0.4s }, [x15]
     5b0: 910041ef     	add	x15, x15, #0x10
     5b4: f1000908     	subs	x8, x8, #0x2
     5b8: 5400040d     	b.le	0x638 <ASMNAME+0x638>
     5bc: d503201f     	nop
     5c0: 4f841010     	fmla	v16.4s, v0.4s, v4.s[0]
     5c4: 4fa41012     	fmla	v18.4s, v0.4s, v4.s[1]
     5c8: 4f841814     	fmla	v20.4s, v0.4s, v4.s[2]
     5cc: 4fa41816     	fmla	v22.4s, v0.4s, v4.s[3]
     5d0: 4f851018     	fmla	v24.4s, v0.4s, v5.s[0]
     5d4: 4fa5101a     	fmla	v26.4s, v0.4s, v5.s[1]
     5d8: 4f85181c     	fmla	v28.4s, v0.4s, v5.s[2]
     5dc: 4fa5181e     	fmla	v30.4s, v0.4s, v5.s[3]
     5e0: 4c407966     	ld1	{ v6.4s }, [x11]
     5e4: 9100416b     	add	x11, x11, #0x10
     5e8: 4c407967     	ld1	{ v7.4s }, [x11]
     5ec: 9100416b     	add	x11, x11, #0x10
     5f0: 4c4079e2     	ld1	{ v2.4s }, [x15]
     5f4: 910041ef     	add	x15, x15, #0x10
     5f8: 4f861050     	fmla	v16.4s, v2.4s, v6.s[0]
     5fc: 4fa61052     	fmla	v18.4s, v2.4s, v6.s[1]
     600: 4f861854     	fmla	v20.4s, v2.4s, v6.s[2]
     604: 4fa61856     	fmla	v22.4s, v2.4s, v6.s[3]
     608: 4f871058     	fmla	v24.4s, v2.4s, v7.s[0]
     60c: 4fa7105a     	fmla	v26.4s, v2.4s, v7.s[1]
     610: 4f87185c     	fmla	v28.4s, v2.4s, v7.s[2]
     614: 4fa7185e     	fmla	v30.4s, v2.4s, v7.s[3]
     618: 4c407964     	ld1	{ v4.4s }, [x11]
     61c: 9100416b     	add	x11, x11, #0x10
     620: 4c407965     	ld1	{ v5.4s }, [x11]
     624: 9100416b     	add	x11, x11, #0x10
     628: 4c4079e0     	ld1	{ v0.4s }, [x15]
     62c: 910041ef     	add	x15, x15, #0x10
     630: f1000508     	subs	x8, x8, #0x1
     634: 54fffc6c     	b.gt	0x5c0 <ASMNAME+0x5c0>
     638: 4f841010     	fmla	v16.4s, v0.4s, v4.s[0]
     63c: 4fa41012     	fmla	v18.4s, v0.4s, v4.s[1]
     640: 4f841814     	fmla	v20.4s, v0.4s, v4.s[2]
     644: 4fa41816     	fmla	v22.4s, v0.4s, v4.s[3]
     648: 4f851018     	fmla	v24.4s, v0.4s, v5.s[0]
     64c: 4fa5101a     	fmla	v26.4s, v0.4s, v5.s[1]
     650: 4f85181c     	fmla	v28.4s, v0.4s, v5.s[2]
     654: 4fa5181e     	fmla	v30.4s, v0.4s, v5.s[3]
     658: 4c407966     	ld1	{ v6.4s }, [x11]
     65c: 9100416b     	add	x11, x11, #0x10
     660: 4c407967     	ld1	{ v7.4s }, [x11]
     664: 9100416b     	add	x11, x11, #0x10
     668: 4c4079e2     	ld1	{ v2.4s }, [x15]
     66c: 910041ef     	add	x15, x15, #0x10
     670: 4f861050     	fmla	v16.4s, v2.4s, v6.s[0]
     674: 4fa61052     	fmla	v18.4s, v2.4s, v6.s[1]
     678: 4f861854     	fmla	v20.4s, v2.4s, v6.s[2]
     67c: 4fa61856     	fmla	v22.4s, v2.4s, v6.s[3]
     680: 4f871058     	fmla	v24.4s, v2.4s, v7.s[0]
     684: 4fa7105a     	fmla	v26.4s, v2.4s, v7.s[1]
     688: 4f87185c     	fmla	v28.4s, v2.4s, v7.s[2]
     68c: 4fa7185e     	fmla	v30.4s, v2.4s, v7.s[3]
     690: 14000028     	b	0x730 <ASMNAME+0x730>
     694: f240011f     	tst	x8, #0x1
     698: 540003cd     	b.le	0x710 <ASMNAME+0x710>
     69c: 4c407964     	ld1	{ v4.4s }, [x11]
     6a0: 9100416b     	add	x11, x11, #0x10
     6a4: 4c407965     	ld1	{ v5.4s }, [x11]
     6a8: 9100416b     	add	x11, x11, #0x10
     6ac: 4c4079e0     	ld1	{ v0.4s }, [x15]
     6b0: 910041ef     	add	x15, x15, #0x10
     6b4: 4f849010     	fmul	v16.4s, v0.4s, v4.s[0]
     6b8: 4fa49012     	fmul	v18.4s, v0.4s, v4.s[1]
     6bc: 4f849814     	fmul	v20.4s, v0.4s, v4.s[2]
     6c0: 4fa49816     	fmul	v22.4s, v0.4s, v4.s[3]
     6c4: 4f859018     	fmul	v24.4s, v0.4s, v5.s[0]
     6c8: 4fa5901a     	fmul	v26.4s, v0.4s, v5.s[1]
     6cc: 4f85981c     	fmul	v28.4s, v0.4s, v5.s[2]
     6d0: 4fa5981e     	fmul	v30.4s, v0.4s, v5.s[3]
     6d4: 4c407966     	ld1	{ v6.4s }, [x11]
     6d8: 9100416b     	add	x11, x11, #0x10
     6dc: 4c407967     	ld1	{ v7.4s }, [x11]
     6e0: 9100416b     	add	x11, x11, #0x10
     6e4: 4c4079e2     	ld1	{ v2.4s }, [x15]
     6e8: 910041ef     	add	x15, x15, #0x10
     6ec: 4f861050     	fmla	v16.4s, v2.4s, v6.s[0]
     6f0: 4fa61052     	fmla	v18.4s, v2.4s, v6.s[1]
     6f4: 4f861854     	fmla	v20.4s, v2.4s, v6.s[2]
     6f8: 4fa61856     	fmla	v22.4s, v2.4s, v6.s[3]
     6fc: 4f871058     	fmla	v24.4s, v2.4s, v7.s[0]
     700: 4fa7105a     	fmla	v26.4s, v2.4s, v7.s[1]
     704: 4f87185c     	fmla	v28.4s, v2.4s, v7.s[2]
     708: 4fa7185e     	fmla	v30.4s, v2.4s, v7.s[3]
     70c: 14000009     	b	0x730 <ASMNAME+0x730>
     710: 1e2703f0     	fmov	s16, wzr
     714: 1e2703f2     	fmov	s18, wzr
     718: 1e2703f4     	fmov	s20, wzr
     71c: 1e204216     	fmov	s22, s16
     720: 1e2703f8     	fmov	s24, wzr
     724: 1e20421a     	fmov	s26, s16
     728: 1e20425c     	fmov	s28, s18
     72c: 1e20429e     	fmov	s30, s20
     730: f2400048     	ands	x8, x2, #0x1
     734: 540001ed     	b.le	0x770 <ASMNAME+0x770>
     738: 4c407964     	ld1	{ v4.4s }, [x11]
     73c: 9100416b     	add	x11, x11, #0x10
     740: 4c407965     	ld1	{ v5.4s }, [x11]
     744: 9100416b     	add	x11, x11, #0x10
     748: 4c4079e0     	ld1	{ v0.4s }, [x15]
     74c: 910041ef     	add	x15, x15, #0x10
     750: 4f841010     	fmla	v16.4s, v0.4s, v4.s[0]
     754: 4fa41012     	fmla	v18.4s, v0.4s, v4.s[1]
     758: 4f841814     	fmla	v20.4s, v0.4s, v4.s[2]
     75c: 4fa41816     	fmla	v22.4s, v0.4s, v4.s[3]
     760: 4f851018     	fmla	v24.4s, v0.4s, v5.s[0]
     764: 4fa5101a     	fmla	v26.4s, v0.4s, v5.s[1]
     768: 4f85181c     	fmla	v28.4s, v0.4s, v5.s[2]
     76c: 4fa5181e     	fmla	v30.4s, v0.4s, v5.s[3]
     770: 8b06018d     	add	x13, x12, x6
     774: 4c407980     	ld1	{ v0.4s }, [x12]
     778: 4f8a1200     	fmla	v0.4s, v16.4s, v10.s[0]
     77c: 4c007980     	st1	{ v0.4s }, [x12]
     780: 8b0601ae     	add	x14, x13, x6
     784: 4c4079a2     	ld1	{ v2.4s }, [x13]
     788: 4f8e1242     	fmla	v2.4s, v18.4s, v14.s[0]
     78c: 4c0079a2     	st1	{ v2.4s }, [x13]
     790: 8b0601cd     	add	x13, x14, x6
     794: 4c4079c4     	ld1	{ v4.4s }, [x14]
     798: 4f8a1284     	fmla	v4.4s, v20.4s, v10.s[0]
     79c: 4c0079c4     	st1	{ v4.4s }, [x14]
     7a0: 8b0601ae     	add	x14, x13, x6
     7a4: 4c4079a6     	ld1	{ v6.4s }, [x13]
     7a8: 4f8e12c6     	fmla	v6.4s, v22.4s, v14.s[0]
     7ac: 4c0079a6     	st1	{ v6.4s }, [x13]
     7b0: 8b0601cd     	add	x13, x14, x6
     7b4: 4c4079c0     	ld1	{ v0.4s }, [x14]
     7b8: 4f8a1300     	fmla	v0.4s, v24.4s, v10.s[0]
     7bc: 4c0079c0     	st1	{ v0.4s }, [x14]
     7c0: 8b0601ae     	add	x14, x13, x6
     7c4: 4c4079a2     	ld1	{ v2.4s }, [x13]
     7c8: 4f8e1342     	fmla	v2.4s, v26.4s, v14.s[0]
     7cc: 4c0079a2     	st1	{ v2.4s }, [x13]
     7d0: 8b0601cd     	add	x13, x14, x6
     7d4: 4c4079c4     	ld1	{ v4.4s }, [x14]
     7d8: 4f8a1384     	fmla	v4.4s, v28.4s, v10.s[0]
     7dc: 4c0079c4     	st1	{ v4.4s }, [x14]
     7e0: 4c4079a6     	ld1	{ v6.4s }, [x13]
     7e4: 4f8e13c6     	fmla	v6.4s, v30.4s, v14.s[0]
     7e8: 4c0079a6     	st1	{ v6.4s }, [x13]
     7ec: 9100418c     	add	x12, x12, #0x10
     7f0: aa0003e9     	mov	x9, x0
     7f4: f240053f     	tst	x9, #0x3
     7f8: 54002cad     	b.le	0xd8c <ASMNAME+0xd8c>
     7fc: f27f013f     	tst	x9, #0x2
     800: 5400162d     	b.le	0xac4 <ASMNAME+0xac4>
     804: 1e2703f0     	fmov	s16, wzr
     808: 1e2703f2     	fmov	s18, wzr
     80c: 1e2703f4     	fmov	s20, wzr
     810: 1e204216     	fmov	s22, s16
     814: 1e2703f8     	fmov	s24, wzr
     818: 1e20421a     	fmov	s26, s16
     81c: 1e20425c     	fmov	s28, s18
     820: 1e20429e     	fmov	s30, s20
     824: aa0403eb     	mov	x11, x4
     828: 9343fc48     	asr	x8, x2, #3
     82c: f100011f     	cmp	x8, #0x0
     830: 54000e6d     	b.le	0x9fc <ASMNAME+0x9fc>
     834: 4c407964     	ld1	{ v4.4s }, [x11]
     838: 9100416b     	add	x11, x11, #0x10
     83c: 4c407965     	ld1	{ v5.4s }, [x11]
     840: 9100416b     	add	x11, x11, #0x10
     844: 0c4079e0     	ld1	{ v0.2s }, [x15]
     848: 910021ef     	add	x15, x15, #0x8
     84c: 0f841010     	fmla	v16.2s, v0.2s, v4.s[0]
     850: 0fa41012     	fmla	v18.2s, v0.2s, v4.s[1]
     854: 0f841814     	fmla	v20.2s, v0.2s, v4.s[2]
     858: 0fa41816     	fmla	v22.2s, v0.2s, v4.s[3]
     85c: 0f851018     	fmla	v24.2s, v0.2s, v5.s[0]
     860: 0fa5101a     	fmla	v26.2s, v0.2s, v5.s[1]
     864: 0f85181c     	fmla	v28.2s, v0.2s, v5.s[2]
     868: 0fa5181e     	fmla	v30.2s, v0.2s, v5.s[3]
     86c: 4c407964     	ld1	{ v4.4s }, [x11]
     870: 9100416b     	add	x11, x11, #0x10
     874: 4c407965     	ld1	{ v5.4s }, [x11]
     878: 9100416b     	add	x11, x11, #0x10
     87c: 0c4079e0     	ld1	{ v0.2s }, [x15]
     880: 910021ef     	add	x15, x15, #0x8
     884: 0f841010     	fmla	v16.2s, v0.2s, v4.s[0]
     888: 0fa41012     	fmla	v18.2s, v0.2s, v4.s[1]
     88c: 0f841814     	fmla	v20.2s, v0.2s, v4.s[2]
     890: 0fa41816     	fmla	v22.2s, v0.2s, v4.s[3]
     894: 0f851018     	fmla	v24.2s, v0.2s, v5.s[0]
     898: 0fa5101a     	fmla	v26.2s, v0.2s, v5.s[1]
     89c: 0f85181c     	fmla	v28.2s, v0.2s, v5.s[2]
     8a0: 0fa5181e     	fmla	v30.2s, v0.2s, v5.s[3]
     8a4: 4c407964     	ld1	{ v4.4s }, [x11]
     8a8: 9100416b     	add	x11, x11, #0x10
     8ac: 4c407965     	ld1	{ v5.4s }, [x11]
     8b0: 9100416b     	add	x11, x11, #0x10
     8b4: 0c4079e0     	ld1	{ v0.2s }, [x15]
     8b8: 910021ef     	add	x15, x15, #0x8
     8bc: 0f841010     	fmla	v16.2s, v0.2s, v4.s[0]
     8c0: 0fa41012     	fmla	v18.2s, v0.2s, v4.s[1]
     8c4: 0f841814     	fmla	v20.2s, v0.2s, v4.s[2]
     8c8: 0fa41816     	fmla	v22.2s, v0.2s, v4.s[3]
     8cc: 0f851018     	fmla	v24.2s, v0.2s, v5.s[0]
     8d0: 0fa5101a     	fmla	v26.2s, v0.2s, v5.s[1]
     8d4: 0f85181c     	fmla	v28.2s, v0.2s, v5.s[2]
     8d8: 0fa5181e     	fmla	v30.2s, v0.2s, v5.s[3]
     8dc: 4c407964     	ld1	{ v4.4s }, [x11]
     8e0: 9100416b     	add	x11, x11, #0x10
     8e4: 4c407965     	ld1	{ v5.4s }, [x11]
     8e8: 9100416b     	add	x11, x11, #0x10
     8ec: 0c4079e0     	ld1	{ v0.2s }, [x15]
     8f0: 910021ef     	add	x15, x15, #0x8
     8f4: 0f841010     	fmla	v16.2s, v0.2s, v4.s[0]
     8f8: 0fa41012     	fmla	v18.2s, v0.2s, v4.s[1]
     8fc: 0f841814     	fmla	v20.2s, v0.2s, v4.s[2]
     900: 0fa41816     	fmla	v22.2s, v0.2s, v4.s[3]
     904: 0f851018     	fmla	v24.2s, v0.2s, v5.s[0]
     908: 0fa5101a     	fmla	v26.2s, v0.2s, v5.s[1]
     90c: 0f85181c     	fmla	v28.2s, v0.2s, v5.s[2]
     910: 0fa5181e     	fmla	v30.2s, v0.2s, v5.s[3]
     914: 4c407964     	ld1	{ v4.4s }, [x11]
     918: 9100416b     	add	x11, x11, #0x10
     91c: 4c407965     	ld1	{ v5.4s }, [x11]
     920: 9100416b     	add	x11, x11, #0x10
     924: 0c4079e0     	ld1	{ v0.2s }, [x15]
     928: 910021ef     	add	x15, x15, #0x8
     92c: 0f841010     	fmla	v16.2s, v0.2s, v4.s[0]
     930: 0fa41012     	fmla	v18.2s, v0.2s, v4.s[1]
     934: 0f841814     	fmla	v20.2s, v0.2s, v4.s[2]
     938: 0fa41816     	fmla	v22.2s, v0.2s, v4.s[3]
     93c: 0f851018     	fmla	v24.2s, v0.2s, v5.s[0]
     940: 0fa5101a     	fmla	v26.2s, v0.2s, v5.s[1]
     944: 0f85181c     	fmla	v28.2s, v0.2s, v5.s[2]
     948: 0fa5181e     	fmla	v30.2s, v0.2s, v5.s[3]
     94c: 4c407964     	ld1	{ v4.4s }, [x11]
     950: 9100416b     	add	x11, x11, #0x10
     954: 4c407965     	ld1	{ v5.4s }, [x11]
     958: 9100416b     	add	x11, x11, #0x10
     95c: 0c4079e0     	ld1	{ v0.2s }, [x15]
     960: 910021ef     	add	x15, x15, #0x8
     964: 0f841010     	fmla	v16.2s, v0.2s, v4.s[0]
     968: 0fa41012     	fmla	v18.2s, v0.2s, v4.s[1]
     96c: 0f841814     	fmla	v20.2s, v0.2s, v4.s[2]
     970: 0fa41816     	fmla	v22.2s, v0.2s, v4.s[3]
     974: 0f851018     	fmla	v24.2s, v0.2s, v5.s[0]
     978: 0fa5101a     	fmla	v26.2s, v0.2s, v5.s[1]
     97c: 0f85181c     	fmla	v28.2s, v0.2s, v5.s[2]
     980: 0fa5181e     	fmla	v30.2s, v0.2s, v5.s[3]
     984: 4c407964     	ld1	{ v4.4s }, [x11]
     988: 9100416b     	add	x11, x11, #0x10
     98c: 4c407965     	ld1	{ v5.4s }, [x11]
     990: 9100416b     	add	x11, x11, #0x10
     994: 0c4079e0     	ld1	{ v0.2s }, [x15]
     998: 910021ef     	add	x15, x15, #0x8
     99c: 0f841010     	fmla	v16.2s, v0.2s, v4.s[0]
     9a0: 0fa41012     	fmla	v18.2s, v0.2s, v4.s[1]
     9a4: 0f841814     	fmla	v20.2s, v0.2s, v4.s[2]
     9a8: 0fa41816     	fmla	v22.2s, v0.2s, v4.s[3]
     9ac: 0f851018     	fmla	v24.2s, v0.2s, v5.s[0]
     9b0: 0fa5101a     	fmla	v26.2s, v0.2s, v5.s[1]
     9b4: 0f85181c     	fmla	v28.2s, v0.2s, v5.s[2]
     9b8: 0fa5181e     	fmla	v30.2s, v0.2s, v5.s[3]
     9bc: 4c407964     	ld1	{ v4.4s }, [x11]
     9c0: 9100416b     	add	x11, x11, #0x10
     9c4: 4c407965     	ld1	{ v5.4s }, [x11]
     9c8: 9100416b     	add	x11, x11, #0x10
     9cc: 0c4079e0     	ld1	{ v0.2s }, [x15]
     9d0: 910021ef     	add	x15, x15, #0x8
     9d4: 0f841010     	fmla	v16.2s, v0.2s, v4.s[0]
     9d8: 0fa41012     	fmla	v18.2s, v0.2s, v4.s[1]
     9dc: 0f841814     	fmla	v20.2s, v0.2s, v4.s[2]
     9e0: 0fa41816     	fmla	v22.2s, v0.2s, v4.s[3]
     9e4: 0f851018     	fmla	v24.2s, v0.2s, v5.s[0]
     9e8: 0fa5101a     	fmla	v26.2s, v0.2s, v5.s[1]
     9ec: 0f85181c     	fmla	v28.2s, v0.2s, v5.s[2]
     9f0: 0fa5181e     	fmla	v30.2s, v0.2s, v5.s[3]
     9f4: f1000508     	subs	x8, x8, #0x1
     9f8: 54fff1ec     	b.gt	0x834 <ASMNAME+0x834>
     9fc: f2400848     	ands	x8, x2, #0x7
     a00: 5400022d     	b.le	0xa44 <ASMNAME+0xa44>
     a04: 4c407964     	ld1	{ v4.4s }, [x11]
     a08: 9100416b     	add	x11, x11, #0x10
     a0c: 4c407965     	ld1	{ v5.4s }, [x11]
     a10: 9100416b     	add	x11, x11, #0x10
     a14: 0c4079e0     	ld1	{ v0.2s }, [x15]
     a18: 910021ef     	add	x15, x15, #0x8
     a1c: 0f841010     	fmla	v16.2s, v0.2s, v4.s[0]
     a20: 0fa41012     	fmla	v18.2s, v0.2s, v4.s[1]
     a24: 0f841814     	fmla	v20.2s, v0.2s, v4.s[2]
     a28: 0fa41816     	fmla	v22.2s, v0.2s, v4.s[3]
     a2c: 0f851018     	fmla	v24.2s, v0.2s, v5.s[0]
     a30: 0fa5101a     	fmla	v26.2s, v0.2s, v5.s[1]
     a34: 0f85181c     	fmla	v28.2s, v0.2s, v5.s[2]
     a38: 0fa5181e     	fmla	v30.2s, v0.2s, v5.s[3]
     a3c: f1000508     	subs	x8, x8, #0x1
     a40: 54fffe2c     	b.gt	0xa04 <ASMNAME+0xa04>
     a44: 8b06018d     	add	x13, x12, x6
     a48: 0c407980     	ld1	{ v0.2s }, [x12]
     a4c: 0f8a1200     	fmla	v0.2s, v16.2s, v10.s[0]
     a50: 0c007980     	st1	{ v0.2s }, [x12]
     a54: 8b0601ae     	add	x14, x13, x6
     a58: 0c4079a2     	ld1	{ v2.2s }, [x13]
     a5c: 0f8e1242     	fmla	v2.2s, v18.2s, v14.s[0]
     a60: 0c0079a2     	st1	{ v2.2s }, [x13]
     a64: 8b0601cd     	add	x13, x14, x6
     a68: 0c4079c4     	ld1	{ v4.2s }, [x14]
     a6c: 0f8a1284     	fmla	v4.2s, v20.2s, v10.s[0]
     a70: 0c0079c4     	st1	{ v4.2s }, [x14]
     a74: 8b0601ae     	add	x14, x13, x6
     a78: 0c4079a6     	ld1	{ v6.2s }, [x13]
     a7c: 0f8e12c6     	fmla	v6.2s, v22.2s, v14.s[0]
     a80: 0c0079a6     	st1	{ v6.2s }, [x13]
     a84: 8b0601cd     	add	x13, x14, x6
     a88: 0c4079c0     	ld1	{ v0.2s }, [x14]
     a8c: 0f8a1300     	fmla	v0.2s, v24.2s, v10.s[0]
     a90: 0c0079c0     	st1	{ v0.2s }, [x14]
     a94: 8b0601ae     	add	x14, x13, x6
     a98: 0c4079a2     	ld1	{ v2.2s }, [x13]
     a9c: 0f8e1342     	fmla	v2.2s, v26.2s, v14.s[0]
     aa0: 0c0079a2     	st1	{ v2.2s }, [x13]
     aa4: 8b0601cd     	add	x13, x14, x6
     aa8: 0c4079c4     	ld1	{ v4.2s }, [x14]
     aac: 0f8a1384     	fmla	v4.2s, v28.2s, v10.s[0]
     ab0: 0c0079c4     	st1	{ v4.2s }, [x14]
     ab4: 0c4079a6     	ld1	{ v6.2s }, [x13]
     ab8: 0f8e13c6     	fmla	v6.2s, v30.2s, v14.s[0]
     abc: 0c0079a6     	st1	{ v6.2s }, [x13]
     ac0: 9100218c     	add	x12, x12, #0x8
     ac4: f240013f     	tst	x9, #0x1
     ac8: 5400162d     	b.le	0xd8c <ASMNAME+0xd8c>
     acc: 1e2703f0     	fmov	s16, wzr
     ad0: 1e2703f2     	fmov	s18, wzr
     ad4: 1e2703f4     	fmov	s20, wzr
     ad8: 1e204216     	fmov	s22, s16
     adc: 1e2703f8     	fmov	s24, wzr
     ae0: 1e20421a     	fmov	s26, s16
     ae4: 1e20425c     	fmov	s28, s18
     ae8: 1e20429e     	fmov	s30, s20
     aec: aa0403eb     	mov	x11, x4
     af0: 9343fc48     	asr	x8, x2, #3
     af4: f100011f     	cmp	x8, #0x0
     af8: 54000e6d     	b.le	0xcc4 <ASMNAME+0xcc4>
     afc: 4c407964     	ld1	{ v4.4s }, [x11]
     b00: 9100416b     	add	x11, x11, #0x10
     b04: 4c407965     	ld1	{ v5.4s }, [x11]
     b08: 9100416b     	add	x11, x11, #0x10
     b0c: bd4001e0     	ldr	s0, [x15]
     b10: 910011ef     	add	x15, x15, #0x4
     b14: 5f841010     	fmla	s16, s0, v4.s[0]
     b18: 5fa41012     	fmla	s18, s0, v4.s[1]
     b1c: 5f841814     	fmla	s20, s0, v4.s[2]
     b20: 5fa41816     	fmla	s22, s0, v4.s[3]
     b24: 5f851018     	fmla	s24, s0, v5.s[0]
     b28: 5fa5101a     	fmla	s26, s0, v5.s[1]
     b2c: 5f85181c     	fmla	s28, s0, v5.s[2]
     b30: 5fa5181e     	fmla	s30, s0, v5.s[3]
     b34: 4c407964     	ld1	{ v4.4s }, [x11]
     b38: 9100416b     	add	x11, x11, #0x10
     b3c: 4c407965     	ld1	{ v5.4s }, [x11]
     b40: 9100416b     	add	x11, x11, #0x10
     b44: bd4001e0     	ldr	s0, [x15]
     b48: 910011ef     	add	x15, x15, #0x4
     b4c: 5f841010     	fmla	s16, s0, v4.s[0]
     b50: 5fa41012     	fmla	s18, s0, v4.s[1]
     b54: 5f841814     	fmla	s20, s0, v4.s[2]
     b58: 5fa41816     	fmla	s22, s0, v4.s[3]
     b5c: 5f851018     	fmla	s24, s0, v5.s[0]
     b60: 5fa5101a     	fmla	s26, s0, v5.s[1]
     b64: 5f85181c     	fmla	s28, s0, v5.s[2]
     b68: 5fa5181e     	fmla	s30, s0, v5.s[3]
     b6c: 4c407964     	ld1	{ v4.4s }, [x11]
     b70: 9100416b     	add	x11, x11, #0x10
     b74: 4c407965     	ld1	{ v5.4s }, [x11]
     b78: 9100416b     	add	x11, x11, #0x10
     b7c: bd4001e0     	ldr	s0, [x15]
     b80: 910011ef     	add	x15, x15, #0x4
     b84: 5f841010     	fmla	s16, s0, v4.s[0]
     b88: 5fa41012     	fmla	s18, s0, v4.s[1]
     b8c: 5f841814     	fmla	s20, s0, v4.s[2]
     b90: 5fa41816     	fmla	s22, s0, v4.s[3]
     b94: 5f851018     	fmla	s24, s0, v5.s[0]
     b98: 5fa5101a     	fmla	s26, s0, v5.s[1]
     b9c: 5f85181c     	fmla	s28, s0, v5.s[2]
     ba0: 5fa5181e     	fmla	s30, s0, v5.s[3]
     ba4: 4c407964     	ld1	{ v4.4s }, [x11]
     ba8: 9100416b     	add	x11, x11, #0x10
     bac: 4c407965     	ld1	{ v5.4s }, [x11]
     bb0: 9100416b     	add	x11, x11, #0x10
     bb4: bd4001e0     	ldr	s0, [x15]
     bb8: 910011ef     	add	x15, x15, #0x4
     bbc: 5f841010     	fmla	s16, s0, v4.s[0]
     bc0: 5fa41012     	fmla	s18, s0, v4.s[1]
     bc4: 5f841814     	fmla	s20, s0, v4.s[2]
     bc8: 5fa41816     	fmla	s22, s0, v4.s[3]
     bcc: 5f851018     	fmla	s24, s0, v5.s[0]
     bd0: 5fa5101a     	fmla	s26, s0, v5.s[1]
     bd4: 5f85181c     	fmla	s28, s0, v5.s[2]
     bd8: 5fa5181e     	fmla	s30, s0, v5.s[3]
     bdc: 4c407964     	ld1	{ v4.4s }, [x11]
     be0: 9100416b     	add	x11, x11, #0x10
     be4: 4c407965     	ld1	{ v5.4s }, [x11]
     be8: 9100416b     	add	x11, x11, #0x10
     bec: bd4001e0     	ldr	s0, [x15]
     bf0: 910011ef     	add	x15, x15, #0x4
     bf4: 5f841010     	fmla	s16, s0, v4.s[0]
     bf8: 5fa41012     	fmla	s18, s0, v4.s[1]
     bfc: 5f841814     	fmla	s20, s0, v4.s[2]
     c00: 5fa41816     	fmla	s22, s0, v4.s[3]
     c04: 5f851018     	fmla	s24, s0, v5.s[0]
     c08: 5fa5101a     	fmla	s26, s0, v5.s[1]
     c0c: 5f85181c     	fmla	s28, s0, v5.s[2]
     c10: 5fa5181e     	fmla	s30, s0, v5.s[3]
     c14: 4c407964     	ld1	{ v4.4s }, [x11]
     c18: 9100416b     	add	x11, x11, #0x10
     c1c: 4c407965     	ld1	{ v5.4s }, [x11]
     c20: 9100416b     	add	x11, x11, #0x10
     c24: bd4001e0     	ldr	s0, [x15]
     c28: 910011ef     	add	x15, x15, #0x4
     c2c: 5f841010     	fmla	s16, s0, v4.s[0]
     c30: 5fa41012     	fmla	s18, s0, v4.s[1]
     c34: 5f841814     	fmla	s20, s0, v4.s[2]
     c38: 5fa41816     	fmla	s22, s0, v4.s[3]
     c3c: 5f851018     	fmla	s24, s0, v5.s[0]
     c40: 5fa5101a     	fmla	s26, s0, v5.s[1]
     c44: 5f85181c     	fmla	s28, s0, v5.s[2]
     c48: 5fa5181e     	fmla	s30, s0, v5.s[3]
     c4c: 4c407964     	ld1	{ v4.4s }, [x11]
     c50: 9100416b     	add	x11, x11, #0x10
     c54: 4c407965     	ld1	{ v5.4s }, [x11]
     c58: 9100416b     	add	x11, x11, #0x10
     c5c: bd4001e0     	ldr	s0, [x15]
     c60: 910011ef     	add	x15, x15, #0x4
     c64: 5f841010     	fmla	s16, s0, v4.s[0]
     c68: 5fa41012     	fmla	s18, s0, v4.s[1]
     c6c: 5f841814     	fmla	s20, s0, v4.s[2]
     c70: 5fa41816     	fmla	s22, s0, v4.s[3]
     c74: 5f851018     	fmla	s24, s0, v5.s[0]
     c78: 5fa5101a     	fmla	s26, s0, v5.s[1]
     c7c: 5f85181c     	fmla	s28, s0, v5.s[2]
     c80: 5fa5181e     	fmla	s30, s0, v5.s[3]
     c84: 4c407964     	ld1	{ v4.4s }, [x11]
     c88: 9100416b     	add	x11, x11, #0x10
     c8c: 4c407965     	ld1	{ v5.4s }, [x11]
     c90: 9100416b     	add	x11, x11, #0x10
     c94: bd4001e0     	ldr	s0, [x15]
     c98: 910011ef     	add	x15, x15, #0x4
     c9c: 5f841010     	fmla	s16, s0, v4.s[0]
     ca0: 5fa41012     	fmla	s18, s0, v4.s[1]
     ca4: 5f841814     	fmla	s20, s0, v4.s[2]
     ca8: 5fa41816     	fmla	s22, s0, v4.s[3]
     cac: 5f851018     	fmla	s24, s0, v5.s[0]
     cb0: 5fa5101a     	fmla	s26, s0, v5.s[1]
     cb4: 5f85181c     	fmla	s28, s0, v5.s[2]
     cb8: 5fa5181e     	fmla	s30, s0, v5.s[3]
     cbc: f1000508     	subs	x8, x8, #0x1
     cc0: 54fff1ec     	b.gt	0xafc <ASMNAME+0xafc>
     cc4: f2400848     	ands	x8, x2, #0x7
     cc8: 5400022d     	b.le	0xd0c <ASMNAME+0xd0c>
     ccc: 4c407964     	ld1	{ v4.4s }, [x11]
     cd0: 9100416b     	add	x11, x11, #0x10
     cd4: 4c407965     	ld1	{ v5.4s }, [x11]
     cd8: 9100416b     	add	x11, x11, #0x10
     cdc: bd4001e0     	ldr	s0, [x15]
     ce0: 910011ef     	add	x15, x15, #0x4
     ce4: 5f841010     	fmla	s16, s0, v4.s[0]
     ce8: 5fa41012     	fmla	s18, s0, v4.s[1]
     cec: 5f841814     	fmla	s20, s0, v4.s[2]
     cf0: 5fa41816     	fmla	s22, s0, v4.s[3]
     cf4: 5f851018     	fmla	s24, s0, v5.s[0]
     cf8: 5fa5101a     	fmla	s26, s0, v5.s[1]
     cfc: 5f85181c     	fmla	s28, s0, v5.s[2]
     d00: 5fa5181e     	fmla	s30, s0, v5.s[3]
     d04: f1000508     	subs	x8, x8, #0x1
     d08: 54fffe2c     	b.gt	0xccc <ASMNAME+0xccc>
     d0c: 8b06018d     	add	x13, x12, x6
     d10: bd400180     	ldr	s0, [x12]
     d14: 5f8a1200     	fmla	s0, s16, v10.s[0]
     d18: bd000180     	str	s0, [x12]
     d1c: 8b0601ae     	add	x14, x13, x6
     d20: bd4001a2     	ldr	s2, [x13]
     d24: 5f8e1242     	fmla	s2, s18, v14.s[0]
     d28: bd0001a2     	str	s2, [x13]
     d2c: 8b0601cd     	add	x13, x14, x6
     d30: bd4001c4     	ldr	s4, [x14]
     d34: 5f8a1284     	fmla	s4, s20, v10.s[0]
     d38: bd0001c4     	str	s4, [x14]
     d3c: 8b0601ae     	add	x14, x13, x6
     d40: bd4001a6     	ldr	s6, [x13]
     d44: 5f8e12c6     	fmla	s6, s22, v14.s[0]
     d48: bd0001a6     	str	s6, [x13]
     d4c: 8b0601cd     	add	x13, x14, x6
     d50: bd4001c0     	ldr	s0, [x14]
     d54: 5f8a1300     	fmla	s0, s24, v10.s[0]
     d58: bd0001c0     	str	s0, [x14]
     d5c: 8b0601ae     	add	x14, x13, x6
     d60: bd4001a2     	ldr	s2, [x13]
     d64: 5f8e1342     	fmla	s2, s26, v14.s[0]
     d68: bd0001a2     	str	s2, [x13]
     d6c: 8b0601cd     	add	x13, x14, x6
     d70: bd4001c4     	ldr	s4, [x14]
     d74: 5f8a1384     	fmla	s4, s28, v10.s[0]
     d78: bd0001c4     	str	s4, [x14]
     d7c: bd4001a6     	ldr	s6, [x13]
     d80: 5f8e13c6     	fmla	s6, s30, v14.s[0]
     d84: bd0001a6     	str	s6, [x13]
     d88: 9100118c     	add	x12, x12, #0x4
     d8c: d37be850     	lsl	x16, x2, #5
     d90: 8b100084     	add	x4, x4, x16
     d94: f100054a     	subs	x10, x10, #0x1
     d98: 54ff960c     	b.gt	0x58 <ASMNAME+0x58>
     d9c: aa0103ea     	mov	x10, x1
     da0: f240095f     	tst	x10, #0x7
     da4: 54009aed     	b.le	0x2100 <ASMNAME+0x2100>
     da8: f27e015f     	tst	x10, #0x4
     dac: 5400434d     	b.le	0x1614 <ASMNAME+0x1614>
     db0: aa0503ec     	mov	x12, x5
     db4: 8b0608a5     	add	x5, x5, x6, lsl #2
     db8: aa0303ef     	mov	x15, x3
     dbc: aa0003e9     	mov	x9, x0
     dc0: 9343fd29     	asr	x9, x9, #3
     dc4: f100013f     	cmp	x9, #0x0
     dc8: 5400160d     	b.le	0x1088 <ASMNAME+0x1088>
     dcc: aa0403eb     	mov	x11, x4
     dd0: 9341fc48     	asr	x8, x2, #1
     dd4: f100091f     	cmp	x8, #0x2
     dd8: 54000beb     	b.lt	0xf54 <ASMNAME+0xf54>
     ddc: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     de0: 9100416b     	add	x11, x11, #0x10
     de4: 4c4079e0     	ld1	{ v0.4s }, [x15]
     de8: 910041ef     	add	x15, x15, #0x10
     dec: 4c4079e1     	ld1	{ v1.4s }, [x15]
     df0: 910041ef     	add	x15, x15, #0x10
     df4: 4f889010     	fmul	v16.4s, v0.4s, v8.s[0]
     df8: 4f889031     	fmul	v17.4s, v1.4s, v8.s[0]
     dfc: 4fa89014     	fmul	v20.4s, v0.4s, v8.s[1]
     e00: 4fa89035     	fmul	v21.4s, v1.4s, v8.s[1]
     e04: 4f899018     	fmul	v24.4s, v0.4s, v9.s[0]
     e08: 4f899039     	fmul	v25.4s, v1.4s, v9.s[0]
     e0c: 4fa9901c     	fmul	v28.4s, v0.4s, v9.s[1]
     e10: 4fa9903d     	fmul	v29.4s, v1.4s, v9.s[1]
     e14: 0c40a96c     	ld1	{ v12.2s, v13.2s }, [x11]
     e18: 9100416b     	add	x11, x11, #0x10
     e1c: 4c4079e4     	ld1	{ v4.4s }, [x15]
     e20: 910041ef     	add	x15, x15, #0x10
     e24: 4c4079e5     	ld1	{ v5.4s }, [x15]
     e28: 910041ef     	add	x15, x15, #0x10
     e2c: 4f8c1090     	fmla	v16.4s, v4.4s, v12.s[0]
     e30: 4f8c10b1     	fmla	v17.4s, v5.4s, v12.s[0]
     e34: 4fac1094     	fmla	v20.4s, v4.4s, v12.s[1]
     e38: 4fac10b5     	fmla	v21.4s, v5.4s, v12.s[1]
     e3c: 4f8d1098     	fmla	v24.4s, v4.4s, v13.s[0]
     e40: 4f8d10b9     	fmla	v25.4s, v5.4s, v13.s[0]
     e44: 4fad109c     	fmla	v28.4s, v4.4s, v13.s[1]
     e48: 4fad10bd     	fmla	v29.4s, v5.4s, v13.s[1]
     e4c: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     e50: 9100416b     	add	x11, x11, #0x10
     e54: 4c4079e0     	ld1	{ v0.4s }, [x15]
     e58: 910041ef     	add	x15, x15, #0x10
     e5c: 4c4079e1     	ld1	{ v1.4s }, [x15]
     e60: 910041ef     	add	x15, x15, #0x10
     e64: f1000908     	subs	x8, x8, #0x2
     e68: 5400048d     	b.le	0xef8 <ASMNAME+0xef8>
     e6c: d503201f     	nop
     e70: d503201f     	nop
     e74: d503201f     	nop
     e78: d503201f     	nop
     e7c: d503201f     	nop
     e80: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
     e84: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
     e88: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
     e8c: 4fa81035     	fmla	v21.4s, v1.4s, v8.s[1]
     e90: 4f891018     	fmla	v24.4s, v0.4s, v9.s[0]
     e94: 4f891039     	fmla	v25.4s, v1.4s, v9.s[0]
     e98: 4fa9101c     	fmla	v28.4s, v0.4s, v9.s[1]
     e9c: 4fa9103d     	fmla	v29.4s, v1.4s, v9.s[1]
     ea0: 0c40a96c     	ld1	{ v12.2s, v13.2s }, [x11]
     ea4: 9100416b     	add	x11, x11, #0x10
     ea8: 4c4079e4     	ld1	{ v4.4s }, [x15]
     eac: 910041ef     	add	x15, x15, #0x10
     eb0: 4c4079e5     	ld1	{ v5.4s }, [x15]
     eb4: 910041ef     	add	x15, x15, #0x10
     eb8: 4f8c1090     	fmla	v16.4s, v4.4s, v12.s[0]
     ebc: 4f8c10b1     	fmla	v17.4s, v5.4s, v12.s[0]
     ec0: 4fac1094     	fmla	v20.4s, v4.4s, v12.s[1]
     ec4: 4fac10b5     	fmla	v21.4s, v5.4s, v12.s[1]
     ec8: 4f8d1098     	fmla	v24.4s, v4.4s, v13.s[0]
     ecc: 4f8d10b9     	fmla	v25.4s, v5.4s, v13.s[0]
     ed0: 4fad109c     	fmla	v28.4s, v4.4s, v13.s[1]
     ed4: 4fad10bd     	fmla	v29.4s, v5.4s, v13.s[1]
     ed8: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     edc: 9100416b     	add	x11, x11, #0x10
     ee0: 4c4079e0     	ld1	{ v0.4s }, [x15]
     ee4: 910041ef     	add	x15, x15, #0x10
     ee8: 4c4079e1     	ld1	{ v1.4s }, [x15]
     eec: 910041ef     	add	x15, x15, #0x10
     ef0: f1000508     	subs	x8, x8, #0x1
     ef4: 54fffc6c     	b.gt	0xe80 <ASMNAME+0xe80>
     ef8: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
     efc: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
     f00: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
     f04: 4fa81035     	fmla	v21.4s, v1.4s, v8.s[1]
     f08: 4f891018     	fmla	v24.4s, v0.4s, v9.s[0]
     f0c: 4f891039     	fmla	v25.4s, v1.4s, v9.s[0]
     f10: 4fa9101c     	fmla	v28.4s, v0.4s, v9.s[1]
     f14: 4fa9103d     	fmla	v29.4s, v1.4s, v9.s[1]
     f18: 0c40a96c     	ld1	{ v12.2s, v13.2s }, [x11]
     f1c: 9100416b     	add	x11, x11, #0x10
     f20: 4c4079e4     	ld1	{ v4.4s }, [x15]
     f24: 910041ef     	add	x15, x15, #0x10
     f28: 4c4079e5     	ld1	{ v5.4s }, [x15]
     f2c: 910041ef     	add	x15, x15, #0x10
     f30: 4f8c1090     	fmla	v16.4s, v4.4s, v12.s[0]
     f34: 4f8c10b1     	fmla	v17.4s, v5.4s, v12.s[0]
     f38: 4fac1094     	fmla	v20.4s, v4.4s, v12.s[1]
     f3c: 4fac10b5     	fmla	v21.4s, v5.4s, v12.s[1]
     f40: 4f8d1098     	fmla	v24.4s, v4.4s, v13.s[0]
     f44: 4f8d10b9     	fmla	v25.4s, v5.4s, v13.s[0]
     f48: 4fad109c     	fmla	v28.4s, v4.4s, v13.s[1]
     f4c: 4fad10bd     	fmla	v29.4s, v5.4s, v13.s[1]
     f50: 14000028     	b	0xff0 <ASMNAME+0xff0>
     f54: f240011f     	tst	x8, #0x1
     f58: 540003cd     	b.le	0xfd0 <ASMNAME+0xfd0>
     f5c: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     f60: 9100416b     	add	x11, x11, #0x10
     f64: 4c4079e0     	ld1	{ v0.4s }, [x15]
     f68: 910041ef     	add	x15, x15, #0x10
     f6c: 4c4079e1     	ld1	{ v1.4s }, [x15]
     f70: 910041ef     	add	x15, x15, #0x10
     f74: 4f889010     	fmul	v16.4s, v0.4s, v8.s[0]
     f78: 4f889031     	fmul	v17.4s, v1.4s, v8.s[0]
     f7c: 4fa89014     	fmul	v20.4s, v0.4s, v8.s[1]
     f80: 4fa89035     	fmul	v21.4s, v1.4s, v8.s[1]
     f84: 4f899018     	fmul	v24.4s, v0.4s, v9.s[0]
     f88: 4f899039     	fmul	v25.4s, v1.4s, v9.s[0]
     f8c: 4fa9901c     	fmul	v28.4s, v0.4s, v9.s[1]
     f90: 4fa9903d     	fmul	v29.4s, v1.4s, v9.s[1]
     f94: 0c40a96c     	ld1	{ v12.2s, v13.2s }, [x11]
     f98: 9100416b     	add	x11, x11, #0x10
     f9c: 4c4079e4     	ld1	{ v4.4s }, [x15]
     fa0: 910041ef     	add	x15, x15, #0x10
     fa4: 4c4079e5     	ld1	{ v5.4s }, [x15]
     fa8: 910041ef     	add	x15, x15, #0x10
     fac: 4f8c1090     	fmla	v16.4s, v4.4s, v12.s[0]
     fb0: 4f8c10b1     	fmla	v17.4s, v5.4s, v12.s[0]
     fb4: 4fac1094     	fmla	v20.4s, v4.4s, v12.s[1]
     fb8: 4fac10b5     	fmla	v21.4s, v5.4s, v12.s[1]
     fbc: 4f8d1098     	fmla	v24.4s, v4.4s, v13.s[0]
     fc0: 4f8d10b9     	fmla	v25.4s, v5.4s, v13.s[0]
     fc4: 4fad109c     	fmla	v28.4s, v4.4s, v13.s[1]
     fc8: 4fad10bd     	fmla	v29.4s, v5.4s, v13.s[1]
     fcc: 14000009     	b	0xff0 <ASMNAME+0xff0>
     fd0: 1e2703f0     	fmov	s16, wzr
     fd4: 1e2703f1     	fmov	s17, wzr
     fd8: 1e2703f4     	fmov	s20, wzr
     fdc: 1e204215     	fmov	s21, s16
     fe0: 1e2703f8     	fmov	s24, wzr
     fe4: 1e204219     	fmov	s25, s16
     fe8: 1e2703fc     	fmov	s28, wzr
     fec: 1e20421d     	fmov	s29, s16
     ff0: f2400048     	ands	x8, x2, #0x1
     ff4: 540001ed     	b.le	0x1030 <ASMNAME+0x1030>
     ff8: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     ffc: 9100416b     	add	x11, x11, #0x10
    1000: 4c4079e0     	ld1	{ v0.4s }, [x15]
    1004: 910041ef     	add	x15, x15, #0x10
    1008: 4c4079e1     	ld1	{ v1.4s }, [x15]
    100c: 910041ef     	add	x15, x15, #0x10
    1010: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    1014: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    1018: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
    101c: 4fa81035     	fmla	v21.4s, v1.4s, v8.s[1]
    1020: 4f891018     	fmla	v24.4s, v0.4s, v9.s[0]
    1024: 4f891039     	fmla	v25.4s, v1.4s, v9.s[0]
    1028: 4fa9101c     	fmla	v28.4s, v0.4s, v9.s[1]
    102c: 4fa9103d     	fmla	v29.4s, v1.4s, v9.s[1]
    1030: 8b06018d     	add	x13, x12, x6
    1034: 4c40a980     	ld1	{ v0.4s, v1.4s }, [x12]
    1038: 4f8a1200     	fmla	v0.4s, v16.4s, v10.s[0]
    103c: 4f8b1221     	fmla	v1.4s, v17.4s, v11.s[0]
    1040: 4c00a980     	st1	{ v0.4s, v1.4s }, [x12]
    1044: 8b0601ae     	add	x14, x13, x6
    1048: 4c40a9a4     	ld1	{ v4.4s, v5.4s }, [x13]
    104c: 4f8a1284     	fmla	v4.4s, v20.4s, v10.s[0]
    1050: 4f8b12a5     	fmla	v5.4s, v21.4s, v11.s[0]
    1054: 4c00a9a4     	st1	{ v4.4s, v5.4s }, [x13]
    1058: 8b0601cd     	add	x13, x14, x6
    105c: 4c40a9c0     	ld1	{ v0.4s, v1.4s }, [x14]
    1060: 4f8a1300     	fmla	v0.4s, v24.4s, v10.s[0]
    1064: 4f8b1321     	fmla	v1.4s, v25.4s, v11.s[0]
    1068: 4c00a9c0     	st1	{ v0.4s, v1.4s }, [x14]
    106c: 4c40a9a4     	ld1	{ v4.4s, v5.4s }, [x13]
    1070: 4f8a1384     	fmla	v4.4s, v28.4s, v10.s[0]
    1074: 4f8b13a5     	fmla	v5.4s, v29.4s, v11.s[0]
    1078: 4c00a9a4     	st1	{ v4.4s, v5.4s }, [x13]
    107c: 9100818c     	add	x12, x12, #0x20
    1080: f1000529     	subs	x9, x9, #0x1
    1084: 54ffea41     	b.ne	0xdcc <ASMNAME+0xdcc>
    1088: aa0003e9     	mov	x9, x0
    108c: f240093f     	tst	x9, #0x7
    1090: 54002c0d     	b.le	0x1610 <ASMNAME+0x1610>
    1094: f27e013f     	tst	x9, #0x4
    1098: 5400142d     	b.le	0x131c <ASMNAME+0x131c>
    109c: aa0403eb     	mov	x11, x4
    10a0: 9341fc48     	asr	x8, x2, #1
    10a4: f100091f     	cmp	x8, #0x2
    10a8: 54000b0b     	b.lt	0x1208 <ASMNAME+0x1208>
    10ac: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    10b0: 9100416b     	add	x11, x11, #0x10
    10b4: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    10b8: 910041ef     	add	x15, x15, #0x10
    10bc: 0f889010     	fmul	v16.2s, v0.2s, v8.s[0]
    10c0: 0fa9903d     	fmul	v29.2s, v1.2s, v9.s[1]
    10c4: 0fa89014     	fmul	v20.2s, v0.2s, v8.s[1]
    10c8: 0f899039     	fmul	v25.2s, v1.2s, v9.s[0]
    10cc: 0f899018     	fmul	v24.2s, v0.2s, v9.s[0]
    10d0: 0fa89035     	fmul	v21.2s, v1.2s, v8.s[1]
    10d4: 0fa9901c     	fmul	v28.2s, v0.2s, v9.s[1]
    10d8: 0f889031     	fmul	v17.2s, v1.2s, v8.s[0]
    10dc: 0c40a96c     	ld1	{ v12.2s, v13.2s }, [x11]
    10e0: 9100416b     	add	x11, x11, #0x10
    10e4: 0c40a9e4     	ld1	{ v4.2s, v5.2s }, [x15]
    10e8: 910041ef     	add	x15, x15, #0x10
    10ec: 0f8c1090     	fmla	v16.2s, v4.2s, v12.s[0]
    10f0: 0fad10bd     	fmla	v29.2s, v5.2s, v13.s[1]
    10f4: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    10f8: 9100416b     	add	x11, x11, #0x10
    10fc: 0fac1094     	fmla	v20.2s, v4.2s, v12.s[1]
    1100: 0f8d10b9     	fmla	v25.2s, v5.2s, v13.s[0]
    1104: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    1108: 910041ef     	add	x15, x15, #0x10
    110c: 0f8d1098     	fmla	v24.2s, v4.2s, v13.s[0]
    1110: 0fac10b5     	fmla	v21.2s, v5.2s, v12.s[1]
    1114: f98101e0     	prfm	pldl1keep, [x15, #0x200]
    1118: 0fad109c     	fmla	v28.2s, v4.2s, v13.s[1]
    111c: 0f8c10b1     	fmla	v17.2s, v5.2s, v12.s[0]
    1120: f1000908     	subs	x8, x8, #0x2
    1124: 5400046d     	b.le	0x11b0 <ASMNAME+0x11b0>
    1128: d503201f     	nop
    112c: d503201f     	nop
    1130: d503201f     	nop
    1134: d503201f     	nop
    1138: d503201f     	nop
    113c: d503201f     	nop
    1140: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1144: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
    1148: 0c40a96c     	ld1	{ v12.2s, v13.2s }, [x11]
    114c: 9100416b     	add	x11, x11, #0x10
    1150: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1154: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
    1158: 0c40a9e4     	ld1	{ v4.2s, v5.2s }, [x15]
    115c: 910041ef     	add	x15, x15, #0x10
    1160: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
    1164: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    1168: f9810160     	prfm	pldl1keep, [x11, #0x200]
    116c: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
    1170: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1174: 0f8c1090     	fmla	v16.2s, v4.2s, v12.s[0]
    1178: 0fad10bd     	fmla	v29.2s, v5.2s, v13.s[1]
    117c: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    1180: 9100416b     	add	x11, x11, #0x10
    1184: 0fac1094     	fmla	v20.2s, v4.2s, v12.s[1]
    1188: 0f8d10b9     	fmla	v25.2s, v5.2s, v13.s[0]
    118c: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    1190: 910041ef     	add	x15, x15, #0x10
    1194: 0f8d1098     	fmla	v24.2s, v4.2s, v13.s[0]
    1198: 0fac10b5     	fmla	v21.2s, v5.2s, v12.s[1]
    119c: f98101e0     	prfm	pldl1keep, [x15, #0x200]
    11a0: 0fad109c     	fmla	v28.2s, v4.2s, v13.s[1]
    11a4: 0f8c10b1     	fmla	v17.2s, v5.2s, v12.s[0]
    11a8: f1000508     	subs	x8, x8, #0x1
    11ac: 54fffcac     	b.gt	0x1140 <ASMNAME+0x1140>
    11b0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    11b4: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
    11b8: 0c40a96c     	ld1	{ v12.2s, v13.2s }, [x11]
    11bc: 9100416b     	add	x11, x11, #0x10
    11c0: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    11c4: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
    11c8: 0c40a9e4     	ld1	{ v4.2s, v5.2s }, [x15]
    11cc: 910041ef     	add	x15, x15, #0x10
    11d0: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
    11d4: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    11d8: f9810160     	prfm	pldl1keep, [x11, #0x200]
    11dc: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
    11e0: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    11e4: 0f8c1090     	fmla	v16.2s, v4.2s, v12.s[0]
    11e8: 0fad10bd     	fmla	v29.2s, v5.2s, v13.s[1]
    11ec: 0fac1094     	fmla	v20.2s, v4.2s, v12.s[1]
    11f0: 0f8d10b9     	fmla	v25.2s, v5.2s, v13.s[0]
    11f4: 0f8d1098     	fmla	v24.2s, v4.2s, v13.s[0]
    11f8: 0fac10b5     	fmla	v21.2s, v5.2s, v12.s[1]
    11fc: 0fad109c     	fmla	v28.2s, v4.2s, v13.s[1]
    1200: 0f8c10b1     	fmla	v17.2s, v5.2s, v12.s[0]
    1204: 14000024     	b	0x1294 <ASMNAME+0x1294>
    1208: f240011f     	tst	x8, #0x1
    120c: 5400034d     	b.le	0x1274 <ASMNAME+0x1274>
    1210: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    1214: 9100416b     	add	x11, x11, #0x10
    1218: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    121c: 910041ef     	add	x15, x15, #0x10
    1220: 0f889010     	fmul	v16.2s, v0.2s, v8.s[0]
    1224: 0fa9903d     	fmul	v29.2s, v1.2s, v9.s[1]
    1228: 0fa89014     	fmul	v20.2s, v0.2s, v8.s[1]
    122c: 0f899039     	fmul	v25.2s, v1.2s, v9.s[0]
    1230: 0f899018     	fmul	v24.2s, v0.2s, v9.s[0]
    1234: 0fa89035     	fmul	v21.2s, v1.2s, v8.s[1]
    1238: 0fa9901c     	fmul	v28.2s, v0.2s, v9.s[1]
    123c: 0f889031     	fmul	v17.2s, v1.2s, v8.s[0]
    1240: 0c40a96c     	ld1	{ v12.2s, v13.2s }, [x11]
    1244: 9100416b     	add	x11, x11, #0x10
    1248: 0c40a9e4     	ld1	{ v4.2s, v5.2s }, [x15]
    124c: 910041ef     	add	x15, x15, #0x10
    1250: 0f8c1090     	fmla	v16.2s, v4.2s, v12.s[0]
    1254: 0fad10bd     	fmla	v29.2s, v5.2s, v13.s[1]
    1258: 0fac1094     	fmla	v20.2s, v4.2s, v12.s[1]
    125c: 0f8d10b9     	fmla	v25.2s, v5.2s, v13.s[0]
    1260: 0f8d1098     	fmla	v24.2s, v4.2s, v13.s[0]
    1264: 0fac10b5     	fmla	v21.2s, v5.2s, v12.s[1]
    1268: 0fad109c     	fmla	v28.2s, v4.2s, v13.s[1]
    126c: 0f8c10b1     	fmla	v17.2s, v5.2s, v12.s[0]
    1270: 14000009     	b	0x1294 <ASMNAME+0x1294>
    1274: 1e2703f0     	fmov	s16, wzr
    1278: 1e204211     	fmov	s17, s16
    127c: 1e204234     	fmov	s20, s17
    1280: 1e204215     	fmov	s21, s16
    1284: 1e204238     	fmov	s24, s17
    1288: 1e204219     	fmov	s25, s16
    128c: 1e20423c     	fmov	s28, s17
    1290: 1e20421d     	fmov	s29, s16
    1294: f2400048     	ands	x8, x2, #0x1
    1298: 540001ad     	b.le	0x12cc <ASMNAME+0x12cc>
    129c: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    12a0: 9100416b     	add	x11, x11, #0x10
    12a4: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    12a8: 910041ef     	add	x15, x15, #0x10
    12ac: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    12b0: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
    12b4: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    12b8: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
    12bc: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
    12c0: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    12c4: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
    12c8: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    12cc: 0c40a988     	ld1	{ v8.2s, v9.2s }, [x12]
    12d0: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
    12d4: 0f8b1229     	fmla	v9.2s, v17.2s, v11.s[0]
    12d8: 0c00a988     	st1	{ v8.2s, v9.2s }, [x12]
    12dc: 8b06018d     	add	x13, x12, x6
    12e0: 0c40a9ac     	ld1	{ v12.2s, v13.2s }, [x13]
    12e4: 0f8e128c     	fmla	v12.2s, v20.2s, v14.s[0]
    12e8: 0f8f12ad     	fmla	v13.2s, v21.2s, v15.s[0]
    12ec: 0c00a9ac     	st1	{ v12.2s, v13.2s }, [x13]
    12f0: 8b0601ae     	add	x14, x13, x6
    12f4: 0c40a9c8     	ld1	{ v8.2s, v9.2s }, [x14]
    12f8: 0f8a1308     	fmla	v8.2s, v24.2s, v10.s[0]
    12fc: 0f8b1329     	fmla	v9.2s, v25.2s, v11.s[0]
    1300: 0c00a9c8     	st1	{ v8.2s, v9.2s }, [x14]
    1304: 8b0601cd     	add	x13, x14, x6
    1308: 0c40a9ac     	ld1	{ v12.2s, v13.2s }, [x13]
    130c: 0f8e138c     	fmla	v12.2s, v28.2s, v14.s[0]
    1310: 0f8f13ad     	fmla	v13.2s, v29.2s, v15.s[0]
    1314: 0c00a9ac     	st1	{ v12.2s, v13.2s }, [x13]
    1318: 9100418c     	add	x12, x12, #0x10
    131c: aa0003e9     	mov	x9, x0
    1320: f240053f     	tst	x9, #0x3
    1324: 5400176d     	b.le	0x1610 <ASMNAME+0x1610>
    1328: f27f013f     	tst	x9, #0x2
    132c: 54000ced     	b.le	0x14c8 <ASMNAME+0x14c8>
    1330: 1e2703f0     	fmov	s16, wzr
    1334: 1e204214     	fmov	s20, s16
    1338: 1e204298     	fmov	s24, s20
    133c: 1e20421c     	fmov	s28, s16
    1340: aa0403eb     	mov	x11, x4
    1344: 9343fc48     	asr	x8, x2, #3
    1348: f100011f     	cmp	x8, #0x0
    134c: 5400086d     	b.le	0x1458 <ASMNAME+0x1458>
    1350: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    1354: 9100416b     	add	x11, x11, #0x10
    1358: 0c4079e0     	ld1	{ v0.2s }, [x15]
    135c: 910021ef     	add	x15, x15, #0x8
    1360: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1364: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1368: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
    136c: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
    1370: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    1374: 9100416b     	add	x11, x11, #0x10
    1378: 0c4079e0     	ld1	{ v0.2s }, [x15]
    137c: 910021ef     	add	x15, x15, #0x8
    1380: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1384: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1388: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
    138c: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
    1390: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    1394: 9100416b     	add	x11, x11, #0x10
    1398: 0c4079e0     	ld1	{ v0.2s }, [x15]
    139c: 910021ef     	add	x15, x15, #0x8
    13a0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    13a4: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    13a8: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
    13ac: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
    13b0: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    13b4: 9100416b     	add	x11, x11, #0x10
    13b8: 0c4079e0     	ld1	{ v0.2s }, [x15]
    13bc: 910021ef     	add	x15, x15, #0x8
    13c0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    13c4: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    13c8: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
    13cc: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
    13d0: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    13d4: 9100416b     	add	x11, x11, #0x10
    13d8: 0c4079e0     	ld1	{ v0.2s }, [x15]
    13dc: 910021ef     	add	x15, x15, #0x8
    13e0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    13e4: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    13e8: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
    13ec: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
    13f0: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    13f4: 9100416b     	add	x11, x11, #0x10
    13f8: 0c4079e0     	ld1	{ v0.2s }, [x15]
    13fc: 910021ef     	add	x15, x15, #0x8
    1400: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1404: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1408: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
    140c: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
    1410: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    1414: 9100416b     	add	x11, x11, #0x10
    1418: 0c4079e0     	ld1	{ v0.2s }, [x15]
    141c: 910021ef     	add	x15, x15, #0x8
    1420: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1424: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1428: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
    142c: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
    1430: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    1434: 9100416b     	add	x11, x11, #0x10
    1438: 0c4079e0     	ld1	{ v0.2s }, [x15]
    143c: 910021ef     	add	x15, x15, #0x8
    1440: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1444: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1448: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
    144c: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
    1450: f1000508     	subs	x8, x8, #0x1
    1454: 54fff7ec     	b.gt	0x1350 <ASMNAME+0x1350>
    1458: f2400848     	ands	x8, x2, #0x7
    145c: 5400016d     	b.le	0x1488 <ASMNAME+0x1488>
    1460: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    1464: 9100416b     	add	x11, x11, #0x10
    1468: 0c4079e0     	ld1	{ v0.2s }, [x15]
    146c: 910021ef     	add	x15, x15, #0x8
    1470: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1474: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1478: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
    147c: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
    1480: f1000508     	subs	x8, x8, #0x1
    1484: 54fffeec     	b.gt	0x1460 <ASMNAME+0x1460>
    1488: 0c407988     	ld1	{ v8.2s }, [x12]
    148c: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
    1490: 0c007988     	st1	{ v8.2s }, [x12]
    1494: 8b06018d     	add	x13, x12, x6
    1498: 0c4079ac     	ld1	{ v12.2s }, [x13]
    149c: 0f8b128c     	fmla	v12.2s, v20.2s, v11.s[0]
    14a0: 0c0079ac     	st1	{ v12.2s }, [x13]
    14a4: 8b0601ae     	add	x14, x13, x6
    14a8: 0c4079c8     	ld1	{ v8.2s }, [x14]
    14ac: 0f8e1308     	fmla	v8.2s, v24.2s, v14.s[0]
    14b0: 0c0079c8     	st1	{ v8.2s }, [x14]
    14b4: 8b0601cd     	add	x13, x14, x6
    14b8: 0c4079ac     	ld1	{ v12.2s }, [x13]
    14bc: 0f8f138c     	fmla	v12.2s, v28.2s, v15.s[0]
    14c0: 0c0079ac     	st1	{ v12.2s }, [x13]
    14c4: 9100218c     	add	x12, x12, #0x8
    14c8: f240013f     	tst	x9, #0x1
    14cc: 54000a2d     	b.le	0x1610 <ASMNAME+0x1610>
    14d0: 1e2703f0     	fmov	s16, wzr
    14d4: 1e204214     	fmov	s20, s16
    14d8: aa0403eb     	mov	x11, x4
    14dc: 9343fc48     	asr	x8, x2, #3
    14e0: f100011f     	cmp	x8, #0x0
    14e4: 5400066d     	b.le	0x15b0 <ASMNAME+0x15b0>
    14e8: bd4001e0     	ldr	s0, [x15]
    14ec: 910011ef     	add	x15, x15, #0x4
    14f0: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    14f4: 9100416b     	add	x11, x11, #0x10
    14f8: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    14fc: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
    1500: bd4001e0     	ldr	s0, [x15]
    1504: 910011ef     	add	x15, x15, #0x4
    1508: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    150c: 9100416b     	add	x11, x11, #0x10
    1510: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1514: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
    1518: bd4001e0     	ldr	s0, [x15]
    151c: 910011ef     	add	x15, x15, #0x4
    1520: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    1524: 9100416b     	add	x11, x11, #0x10
    1528: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    152c: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
    1530: bd4001e0     	ldr	s0, [x15]
    1534: 910011ef     	add	x15, x15, #0x4
    1538: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    153c: 9100416b     	add	x11, x11, #0x10
    1540: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1544: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
    1548: bd4001e0     	ldr	s0, [x15]
    154c: 910011ef     	add	x15, x15, #0x4
    1550: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    1554: 9100416b     	add	x11, x11, #0x10
    1558: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    155c: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
    1560: bd4001e0     	ldr	s0, [x15]
    1564: 910011ef     	add	x15, x15, #0x4
    1568: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    156c: 9100416b     	add	x11, x11, #0x10
    1570: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1574: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
    1578: bd4001e0     	ldr	s0, [x15]
    157c: 910011ef     	add	x15, x15, #0x4
    1580: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    1584: 9100416b     	add	x11, x11, #0x10
    1588: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    158c: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
    1590: bd4001e0     	ldr	s0, [x15]
    1594: 910011ef     	add	x15, x15, #0x4
    1598: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    159c: 9100416b     	add	x11, x11, #0x10
    15a0: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    15a4: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
    15a8: f1000508     	subs	x8, x8, #0x1
    15ac: 54fff9ec     	b.gt	0x14e8 <ASMNAME+0x14e8>
    15b0: f2400848     	ands	x8, x2, #0x7
    15b4: 5400012d     	b.le	0x15d8 <ASMNAME+0x15d8>
    15b8: bd4001e0     	ldr	s0, [x15]
    15bc: 910011ef     	add	x15, x15, #0x4
    15c0: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
    15c4: 9100416b     	add	x11, x11, #0x10
    15c8: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    15cc: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
    15d0: f1000508     	subs	x8, x8, #0x1
    15d4: 54ffff2c     	b.gt	0x15b8 <ASMNAME+0x15b8>
    15d8: 8b06018d     	add	x13, x12, x6
    15dc: 0d408188     	ld1	{ v8.s }[0], [x12]
    15e0: 0d4091a8     	ld1	{ v8.s }[1], [x13]
    15e4: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
    15e8: 0d008188     	st1	{ v8.s }[0], [x12]
    15ec: 0d0091a8     	st1	{ v8.s }[1], [x13]
    15f0: 8b0601ae     	add	x14, x13, x6
    15f4: 8b0601cd     	add	x13, x14, x6
    15f8: 0d4081cc     	ld1	{ v12.s }[0], [x14]
    15fc: 0d4091ac     	ld1	{ v12.s }[1], [x13]
    1600: 0f8b128c     	fmla	v12.2s, v20.2s, v11.s[0]
    1604: 0d0081cc     	st1	{ v12.s }[0], [x14]
    1608: 0d0091ac     	st1	{ v12.s }[1], [x13]
    160c: 9100118c     	add	x12, x12, #0x4
    1610: 8b021084     	add	x4, x4, x2, lsl #4
    1614: aa0103ea     	mov	x10, x1
    1618: f240055f     	tst	x10, #0x3
    161c: 5400572d     	b.le	0x2100 <ASMNAME+0x2100>
    1620: f27f015f     	tst	x10, #0x2
    1624: 5400300d     	b.le	0x1c24 <ASMNAME+0x1c24>
    1628: aa0503ec     	mov	x12, x5
    162c: 8b0604a5     	add	x5, x5, x6, lsl #1
    1630: aa0303ef     	mov	x15, x3
    1634: aa0003e9     	mov	x9, x0
    1638: 9343fd29     	asr	x9, x9, #3
    163c: f100013f     	cmp	x9, #0x0
    1640: 54000fad     	b.le	0x1834 <ASMNAME+0x1834>
    1644: 1e2703f0     	fmov	s16, wzr
    1648: 1e204211     	fmov	s17, s16
    164c: 1e204234     	fmov	s20, s17
    1650: 1e204215     	fmov	s21, s16
    1654: aa0403eb     	mov	x11, x4
    1658: 9343fc48     	asr	x8, x2, #3
    165c: f100011f     	cmp	x8, #0x0
    1660: 54000b4d     	b.le	0x17c8 <ASMNAME+0x17c8>
    1664: d503201f     	nop
    1668: d503201f     	nop
    166c: d503201f     	nop
    1670: d503201f     	nop
    1674: d503201f     	nop
    1678: d503201f     	nop
    167c: d503201f     	nop
    1680: 0c407968     	ld1	{ v8.2s }, [x11]
    1684: 9100216b     	add	x11, x11, #0x8
    1688: 4c4079e0     	ld1	{ v0.4s }, [x15]
    168c: 910041ef     	add	x15, x15, #0x10
    1690: 4c4079e1     	ld1	{ v1.4s }, [x15]
    1694: 910041ef     	add	x15, x15, #0x10
    1698: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    169c: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    16a0: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
    16a4: 4fa81035     	fmla	v21.4s, v1.4s, v8.s[1]
    16a8: 0c407968     	ld1	{ v8.2s }, [x11]
    16ac: 9100216b     	add	x11, x11, #0x8
    16b0: 4c4079e0     	ld1	{ v0.4s }, [x15]
    16b4: 910041ef     	add	x15, x15, #0x10
    16b8: 4c4079e1     	ld1	{ v1.4s }, [x15]
    16bc: 910041ef     	add	x15, x15, #0x10
    16c0: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    16c4: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    16c8: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
    16cc: 4fa81035     	fmla	v21.4s, v1.4s, v8.s[1]
    16d0: 0c407968     	ld1	{ v8.2s }, [x11]
    16d4: 9100216b     	add	x11, x11, #0x8
    16d8: 4c4079e0     	ld1	{ v0.4s }, [x15]
    16dc: 910041ef     	add	x15, x15, #0x10
    16e0: 4c4079e1     	ld1	{ v1.4s }, [x15]
    16e4: 910041ef     	add	x15, x15, #0x10
    16e8: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    16ec: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    16f0: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
    16f4: 4fa81035     	fmla	v21.4s, v1.4s, v8.s[1]
    16f8: 0c407968     	ld1	{ v8.2s }, [x11]
    16fc: 9100216b     	add	x11, x11, #0x8
    1700: 4c4079e0     	ld1	{ v0.4s }, [x15]
    1704: 910041ef     	add	x15, x15, #0x10
    1708: 4c4079e1     	ld1	{ v1.4s }, [x15]
    170c: 910041ef     	add	x15, x15, #0x10
    1710: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    1714: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    1718: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
    171c: 4fa81035     	fmla	v21.4s, v1.4s, v8.s[1]
    1720: 0c407968     	ld1	{ v8.2s }, [x11]
    1724: 9100216b     	add	x11, x11, #0x8
    1728: 4c4079e0     	ld1	{ v0.4s }, [x15]
    172c: 910041ef     	add	x15, x15, #0x10
    1730: 4c4079e1     	ld1	{ v1.4s }, [x15]
    1734: 910041ef     	add	x15, x15, #0x10
    1738: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    173c: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    1740: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
    1744: 4fa81035     	fmla	v21.4s, v1.4s, v8.s[1]
    1748: 0c407968     	ld1	{ v8.2s }, [x11]
    174c: 9100216b     	add	x11, x11, #0x8
    1750: 4c4079e0     	ld1	{ v0.4s }, [x15]
    1754: 910041ef     	add	x15, x15, #0x10
    1758: 4c4079e1     	ld1	{ v1.4s }, [x15]
    175c: 910041ef     	add	x15, x15, #0x10
    1760: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    1764: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    1768: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
    176c: 4fa81035     	fmla	v21.4s, v1.4s, v8.s[1]
    1770: 0c407968     	ld1	{ v8.2s }, [x11]
    1774: 9100216b     	add	x11, x11, #0x8
    1778: 4c4079e0     	ld1	{ v0.4s }, [x15]
    177c: 910041ef     	add	x15, x15, #0x10
    1780: 4c4079e1     	ld1	{ v1.4s }, [x15]
    1784: 910041ef     	add	x15, x15, #0x10
    1788: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    178c: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    1790: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
    1794: 4fa81035     	fmla	v21.4s, v1.4s, v8.s[1]
    1798: 0c407968     	ld1	{ v8.2s }, [x11]
    179c: 9100216b     	add	x11, x11, #0x8
    17a0: 4c4079e0     	ld1	{ v0.4s }, [x15]
    17a4: 910041ef     	add	x15, x15, #0x10
    17a8: 4c4079e1     	ld1	{ v1.4s }, [x15]
    17ac: 910041ef     	add	x15, x15, #0x10
    17b0: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    17b4: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    17b8: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
    17bc: 4fa81035     	fmla	v21.4s, v1.4s, v8.s[1]
    17c0: f1000508     	subs	x8, x8, #0x1
    17c4: 54fff5ec     	b.gt	0x1680 <ASMNAME+0x1680>
    17c8: f2400848     	ands	x8, x2, #0x7
    17cc: 540001ad     	b.le	0x1800 <ASMNAME+0x1800>
    17d0: 0c407968     	ld1	{ v8.2s }, [x11]
    17d4: 9100216b     	add	x11, x11, #0x8
    17d8: 4c4079e0     	ld1	{ v0.4s }, [x15]
    17dc: 910041ef     	add	x15, x15, #0x10
    17e0: 4c4079e1     	ld1	{ v1.4s }, [x15]
    17e4: 910041ef     	add	x15, x15, #0x10
    17e8: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    17ec: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    17f0: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
    17f4: 4fa81035     	fmla	v21.4s, v1.4s, v8.s[1]
    17f8: f1000508     	subs	x8, x8, #0x1
    17fc: 54fffeac     	b.gt	0x17d0 <ASMNAME+0x17d0>
    1800: 8b06018d     	add	x13, x12, x6
    1804: 4c40a980     	ld1	{ v0.4s, v1.4s }, [x12]
    1808: 4f8a1200     	fmla	v0.4s, v16.4s, v10.s[0]
    180c: 4f8b1221     	fmla	v1.4s, v17.4s, v11.s[0]
    1810: 4c00a980     	st1	{ v0.4s, v1.4s }, [x12]
    1814: 8b0601ae     	add	x14, x13, x6
    1818: 4c40a9a4     	ld1	{ v4.4s, v5.4s }, [x13]
    181c: 4f8a1284     	fmla	v4.4s, v20.4s, v10.s[0]
    1820: 4f8b12a5     	fmla	v5.4s, v21.4s, v11.s[0]
    1824: 4c00a9a4     	st1	{ v4.4s, v5.4s }, [x13]
    1828: 9100818c     	add	x12, x12, #0x20
    182c: f1000529     	subs	x9, x9, #0x1
    1830: 54fff0ac     	b.gt	0x1644 <ASMNAME+0x1644>
    1834: aa0003e9     	mov	x9, x0
    1838: f240093f     	tst	x9, #0x7
    183c: 54001f2d     	b.le	0x1c20 <ASMNAME+0x1c20>
    1840: f27e013f     	tst	x9, #0x4
    1844: 54000ced     	b.le	0x19e0 <ASMNAME+0x19e0>
    1848: 1e2703f0     	fmov	s16, wzr
    184c: 1e204211     	fmov	s17, s16
    1850: 1e204234     	fmov	s20, s17
    1854: 1e204215     	fmov	s21, s16
    1858: aa0403eb     	mov	x11, x4
    185c: 9343fc48     	asr	x8, x2, #3
    1860: f100011f     	cmp	x8, #0x0
    1864: 5400092d     	b.le	0x1988 <ASMNAME+0x1988>
    1868: d503201f     	nop
    186c: d503201f     	nop
    1870: d503201f     	nop
    1874: d503201f     	nop
    1878: d503201f     	nop
    187c: d503201f     	nop
    1880: 0c407968     	ld1	{ v8.2s }, [x11]
    1884: 9100216b     	add	x11, x11, #0x8
    1888: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    188c: 910041ef     	add	x15, x15, #0x10
    1890: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1894: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1898: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    189c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    18a0: 0c407968     	ld1	{ v8.2s }, [x11]
    18a4: 9100216b     	add	x11, x11, #0x8
    18a8: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    18ac: 910041ef     	add	x15, x15, #0x10
    18b0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    18b4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    18b8: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    18bc: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    18c0: 0c407968     	ld1	{ v8.2s }, [x11]
    18c4: 9100216b     	add	x11, x11, #0x8
    18c8: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    18cc: 910041ef     	add	x15, x15, #0x10
    18d0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    18d4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    18d8: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    18dc: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    18e0: 0c407968     	ld1	{ v8.2s }, [x11]
    18e4: 9100216b     	add	x11, x11, #0x8
    18e8: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    18ec: 910041ef     	add	x15, x15, #0x10
    18f0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    18f4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    18f8: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    18fc: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    1900: 0c407968     	ld1	{ v8.2s }, [x11]
    1904: 9100216b     	add	x11, x11, #0x8
    1908: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    190c: 910041ef     	add	x15, x15, #0x10
    1910: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1914: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1918: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    191c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    1920: 0c407968     	ld1	{ v8.2s }, [x11]
    1924: 9100216b     	add	x11, x11, #0x8
    1928: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    192c: 910041ef     	add	x15, x15, #0x10
    1930: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1934: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1938: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    193c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    1940: 0c407968     	ld1	{ v8.2s }, [x11]
    1944: 9100216b     	add	x11, x11, #0x8
    1948: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    194c: 910041ef     	add	x15, x15, #0x10
    1950: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1954: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1958: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    195c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    1960: 0c407968     	ld1	{ v8.2s }, [x11]
    1964: 9100216b     	add	x11, x11, #0x8
    1968: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    196c: 910041ef     	add	x15, x15, #0x10
    1970: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1974: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1978: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    197c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    1980: f1000508     	subs	x8, x8, #0x1
    1984: 54fff7ec     	b.gt	0x1880 <ASMNAME+0x1880>
    1988: f2400848     	ands	x8, x2, #0x7
    198c: 5400016d     	b.le	0x19b8 <ASMNAME+0x19b8>
    1990: 0c407968     	ld1	{ v8.2s }, [x11]
    1994: 9100216b     	add	x11, x11, #0x8
    1998: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    199c: 910041ef     	add	x15, x15, #0x10
    19a0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    19a4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    19a8: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    19ac: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    19b0: f1000508     	subs	x8, x8, #0x1
    19b4: 54fffeec     	b.gt	0x1990 <ASMNAME+0x1990>
    19b8: 0c40a988     	ld1	{ v8.2s, v9.2s }, [x12]
    19bc: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
    19c0: 0f8b1229     	fmla	v9.2s, v17.2s, v11.s[0]
    19c4: 0c00a988     	st1	{ v8.2s, v9.2s }, [x12]
    19c8: 8b06018d     	add	x13, x12, x6
    19cc: 0c40a9ac     	ld1	{ v12.2s, v13.2s }, [x13]
    19d0: 0f8e128c     	fmla	v12.2s, v20.2s, v14.s[0]
    19d4: 0f8f12ad     	fmla	v13.2s, v21.2s, v15.s[0]
    19d8: 0c00a9ac     	st1	{ v12.2s, v13.2s }, [x13]
    19dc: 9100418c     	add	x12, x12, #0x10
    19e0: aa0003e9     	mov	x9, x0
    19e4: f240053f     	tst	x9, #0x3
    19e8: 540011cd     	b.le	0x1c20 <ASMNAME+0x1c20>
    19ec: f27f013f     	tst	x9, #0x2
    19f0: 5400096d     	b.le	0x1b1c <ASMNAME+0x1b1c>
    19f4: 1e2703f0     	fmov	s16, wzr
    19f8: 1e204214     	fmov	s20, s16
    19fc: aa0403eb     	mov	x11, x4
    1a00: 9343fc48     	asr	x8, x2, #3
    1a04: f100011f     	cmp	x8, #0x0
    1a08: 5400066d     	b.le	0x1ad4 <ASMNAME+0x1ad4>
    1a0c: 0c407968     	ld1	{ v8.2s }, [x11]
    1a10: 9100216b     	add	x11, x11, #0x8
    1a14: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1a18: 910021ef     	add	x15, x15, #0x8
    1a1c: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1a20: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1a24: 0c407968     	ld1	{ v8.2s }, [x11]
    1a28: 9100216b     	add	x11, x11, #0x8
    1a2c: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1a30: 910021ef     	add	x15, x15, #0x8
    1a34: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1a38: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1a3c: 0c407968     	ld1	{ v8.2s }, [x11]
    1a40: 9100216b     	add	x11, x11, #0x8
    1a44: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1a48: 910021ef     	add	x15, x15, #0x8
    1a4c: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1a50: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1a54: 0c407968     	ld1	{ v8.2s }, [x11]
    1a58: 9100216b     	add	x11, x11, #0x8
    1a5c: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1a60: 910021ef     	add	x15, x15, #0x8
    1a64: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1a68: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1a6c: 0c407968     	ld1	{ v8.2s }, [x11]
    1a70: 9100216b     	add	x11, x11, #0x8
    1a74: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1a78: 910021ef     	add	x15, x15, #0x8
    1a7c: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1a80: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1a84: 0c407968     	ld1	{ v8.2s }, [x11]
    1a88: 9100216b     	add	x11, x11, #0x8
    1a8c: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1a90: 910021ef     	add	x15, x15, #0x8
    1a94: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1a98: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1a9c: 0c407968     	ld1	{ v8.2s }, [x11]
    1aa0: 9100216b     	add	x11, x11, #0x8
    1aa4: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1aa8: 910021ef     	add	x15, x15, #0x8
    1aac: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1ab0: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1ab4: 0c407968     	ld1	{ v8.2s }, [x11]
    1ab8: 9100216b     	add	x11, x11, #0x8
    1abc: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1ac0: 910021ef     	add	x15, x15, #0x8
    1ac4: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1ac8: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1acc: f1000508     	subs	x8, x8, #0x1
    1ad0: 54fff9ec     	b.gt	0x1a0c <ASMNAME+0x1a0c>
    1ad4: f2400848     	ands	x8, x2, #0x7
    1ad8: 5400012d     	b.le	0x1afc <ASMNAME+0x1afc>
    1adc: 0c407968     	ld1	{ v8.2s }, [x11]
    1ae0: 9100216b     	add	x11, x11, #0x8
    1ae4: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1ae8: 910021ef     	add	x15, x15, #0x8
    1aec: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1af0: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1af4: f1000508     	subs	x8, x8, #0x1
    1af8: 54ffff2c     	b.gt	0x1adc <ASMNAME+0x1adc>
    1afc: 0c407988     	ld1	{ v8.2s }, [x12]
    1b00: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
    1b04: 0c007988     	st1	{ v8.2s }, [x12]
    1b08: 8b06018d     	add	x13, x12, x6
    1b0c: 0c4079ac     	ld1	{ v12.2s }, [x13]
    1b10: 0f8b128c     	fmla	v12.2s, v20.2s, v11.s[0]
    1b14: 0c0079ac     	st1	{ v12.2s }, [x13]
    1b18: 9100218c     	add	x12, x12, #0x8
    1b1c: f240013f     	tst	x9, #0x1
    1b20: 5400080d     	b.le	0x1c20 <ASMNAME+0x1c20>
    1b24: 1e2703f0     	fmov	s16, wzr
    1b28: aa0403eb     	mov	x11, x4
    1b2c: 9343fc48     	asr	x8, x2, #3
    1b30: f100011f     	cmp	x8, #0x0
    1b34: 5400056d     	b.le	0x1be0 <ASMNAME+0x1be0>
    1b38: 0c407968     	ld1	{ v8.2s }, [x11]
    1b3c: 9100216b     	add	x11, x11, #0x8
    1b40: bd4001e0     	ldr	s0, [x15]
    1b44: 910011ef     	add	x15, x15, #0x4
    1b48: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1b4c: 0c407968     	ld1	{ v8.2s }, [x11]
    1b50: 9100216b     	add	x11, x11, #0x8
    1b54: bd4001e0     	ldr	s0, [x15]
    1b58: 910011ef     	add	x15, x15, #0x4
    1b5c: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1b60: 0c407968     	ld1	{ v8.2s }, [x11]
    1b64: 9100216b     	add	x11, x11, #0x8
    1b68: bd4001e0     	ldr	s0, [x15]
    1b6c: 910011ef     	add	x15, x15, #0x4
    1b70: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1b74: 0c407968     	ld1	{ v8.2s }, [x11]
    1b78: 9100216b     	add	x11, x11, #0x8
    1b7c: bd4001e0     	ldr	s0, [x15]
    1b80: 910011ef     	add	x15, x15, #0x4
    1b84: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1b88: 0c407968     	ld1	{ v8.2s }, [x11]
    1b8c: 9100216b     	add	x11, x11, #0x8
    1b90: bd4001e0     	ldr	s0, [x15]
    1b94: 910011ef     	add	x15, x15, #0x4
    1b98: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1b9c: 0c407968     	ld1	{ v8.2s }, [x11]
    1ba0: 9100216b     	add	x11, x11, #0x8
    1ba4: bd4001e0     	ldr	s0, [x15]
    1ba8: 910011ef     	add	x15, x15, #0x4
    1bac: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1bb0: 0c407968     	ld1	{ v8.2s }, [x11]
    1bb4: 9100216b     	add	x11, x11, #0x8
    1bb8: bd4001e0     	ldr	s0, [x15]
    1bbc: 910011ef     	add	x15, x15, #0x4
    1bc0: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1bc4: 0c407968     	ld1	{ v8.2s }, [x11]
    1bc8: 9100216b     	add	x11, x11, #0x8
    1bcc: bd4001e0     	ldr	s0, [x15]
    1bd0: 910011ef     	add	x15, x15, #0x4
    1bd4: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1bd8: f1000508     	subs	x8, x8, #0x1
    1bdc: 54fffaec     	b.gt	0x1b38 <ASMNAME+0x1b38>
    1be0: f2400848     	ands	x8, x2, #0x7
    1be4: 5400010d     	b.le	0x1c04 <ASMNAME+0x1c04>
    1be8: 0c407968     	ld1	{ v8.2s }, [x11]
    1bec: 9100216b     	add	x11, x11, #0x8
    1bf0: bd4001e0     	ldr	s0, [x15]
    1bf4: 910011ef     	add	x15, x15, #0x4
    1bf8: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1bfc: f1000508     	subs	x8, x8, #0x1
    1c00: 54ffff4c     	b.gt	0x1be8 <ASMNAME+0x1be8>
    1c04: 8b06018d     	add	x13, x12, x6
    1c08: 0d408188     	ld1	{ v8.s }[0], [x12]
    1c0c: 0d4091a8     	ld1	{ v8.s }[1], [x13]
    1c10: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
    1c14: 0d008188     	st1	{ v8.s }[0], [x12]
    1c18: 0d0091a8     	st1	{ v8.s }[1], [x13]
    1c1c: 9100118c     	add	x12, x12, #0x4
    1c20: 8b020c84     	add	x4, x4, x2, lsl #3
    1c24: aa0103ea     	mov	x10, x1
    1c28: f240015f     	tst	x10, #0x1
    1c2c: 540026ad     	b.le	0x2100 <ASMNAME+0x2100>
    1c30: aa0503ec     	mov	x12, x5
    1c34: 8b0600a5     	add	x5, x5, x6
    1c38: aa0303ef     	mov	x15, x3
    1c3c: aa0003e9     	mov	x9, x0
    1c40: 9343fd29     	asr	x9, x9, #3
    1c44: f100013f     	cmp	x9, #0x0
    1c48: 54000c6d     	b.le	0x1dd4 <ASMNAME+0x1dd4>
    1c4c: 1e2703f0     	fmov	s16, wzr
    1c50: 1e2703f1     	fmov	s17, wzr
    1c54: aa0403eb     	mov	x11, x4
    1c58: 9343fc48     	asr	x8, x2, #3
    1c5c: f100011f     	cmp	x8, #0x0
    1c60: 5400094d     	b.le	0x1d88 <ASMNAME+0x1d88>
    1c64: d503201f     	nop
    1c68: d503201f     	nop
    1c6c: d503201f     	nop
    1c70: d503201f     	nop
    1c74: d503201f     	nop
    1c78: d503201f     	nop
    1c7c: d503201f     	nop
    1c80: bd400168     	ldr	s8, [x11]
    1c84: 9100116b     	add	x11, x11, #0x4
    1c88: 4c4079e0     	ld1	{ v0.4s }, [x15]
    1c8c: 910041ef     	add	x15, x15, #0x10
    1c90: 4c4079e1     	ld1	{ v1.4s }, [x15]
    1c94: 910041ef     	add	x15, x15, #0x10
    1c98: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    1c9c: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    1ca0: bd400168     	ldr	s8, [x11]
    1ca4: 9100116b     	add	x11, x11, #0x4
    1ca8: 4c4079e0     	ld1	{ v0.4s }, [x15]
    1cac: 910041ef     	add	x15, x15, #0x10
    1cb0: 4c4079e1     	ld1	{ v1.4s }, [x15]
    1cb4: 910041ef     	add	x15, x15, #0x10
    1cb8: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    1cbc: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    1cc0: bd400168     	ldr	s8, [x11]
    1cc4: 9100116b     	add	x11, x11, #0x4
    1cc8: 4c4079e0     	ld1	{ v0.4s }, [x15]
    1ccc: 910041ef     	add	x15, x15, #0x10
    1cd0: 4c4079e1     	ld1	{ v1.4s }, [x15]
    1cd4: 910041ef     	add	x15, x15, #0x10
    1cd8: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    1cdc: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    1ce0: bd400168     	ldr	s8, [x11]
    1ce4: 9100116b     	add	x11, x11, #0x4
    1ce8: 4c4079e0     	ld1	{ v0.4s }, [x15]
    1cec: 910041ef     	add	x15, x15, #0x10
    1cf0: 4c4079e1     	ld1	{ v1.4s }, [x15]
    1cf4: 910041ef     	add	x15, x15, #0x10
    1cf8: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    1cfc: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    1d00: bd400168     	ldr	s8, [x11]
    1d04: 9100116b     	add	x11, x11, #0x4
    1d08: 4c4079e0     	ld1	{ v0.4s }, [x15]
    1d0c: 910041ef     	add	x15, x15, #0x10
    1d10: 4c4079e1     	ld1	{ v1.4s }, [x15]
    1d14: 910041ef     	add	x15, x15, #0x10
    1d18: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    1d1c: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    1d20: bd400168     	ldr	s8, [x11]
    1d24: 9100116b     	add	x11, x11, #0x4
    1d28: 4c4079e0     	ld1	{ v0.4s }, [x15]
    1d2c: 910041ef     	add	x15, x15, #0x10
    1d30: 4c4079e1     	ld1	{ v1.4s }, [x15]
    1d34: 910041ef     	add	x15, x15, #0x10
    1d38: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    1d3c: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    1d40: bd400168     	ldr	s8, [x11]
    1d44: 9100116b     	add	x11, x11, #0x4
    1d48: 4c4079e0     	ld1	{ v0.4s }, [x15]
    1d4c: 910041ef     	add	x15, x15, #0x10
    1d50: 4c4079e1     	ld1	{ v1.4s }, [x15]
    1d54: 910041ef     	add	x15, x15, #0x10
    1d58: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    1d5c: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    1d60: bd400168     	ldr	s8, [x11]
    1d64: 9100116b     	add	x11, x11, #0x4
    1d68: 4c4079e0     	ld1	{ v0.4s }, [x15]
    1d6c: 910041ef     	add	x15, x15, #0x10
    1d70: 4c4079e1     	ld1	{ v1.4s }, [x15]
    1d74: 910041ef     	add	x15, x15, #0x10
    1d78: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    1d7c: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    1d80: f1000508     	subs	x8, x8, #0x1
    1d84: 54fff7ec     	b.gt	0x1c80 <ASMNAME+0x1c80>
    1d88: f2400848     	ands	x8, x2, #0x7
    1d8c: 5400016d     	b.le	0x1db8 <ASMNAME+0x1db8>
    1d90: bd400168     	ldr	s8, [x11]
    1d94: 9100116b     	add	x11, x11, #0x4
    1d98: 4c4079e0     	ld1	{ v0.4s }, [x15]
    1d9c: 910041ef     	add	x15, x15, #0x10
    1da0: 4c4079e1     	ld1	{ v1.4s }, [x15]
    1da4: 910041ef     	add	x15, x15, #0x10
    1da8: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
    1dac: 4f881031     	fmla	v17.4s, v1.4s, v8.s[0]
    1db0: f1000508     	subs	x8, x8, #0x1
    1db4: 54fffeec     	b.gt	0x1d90 <ASMNAME+0x1d90>
    1db8: 4c40a980     	ld1	{ v0.4s, v1.4s }, [x12]
    1dbc: 4f8a1200     	fmla	v0.4s, v16.4s, v10.s[0]
    1dc0: 4f8b1221     	fmla	v1.4s, v17.4s, v11.s[0]
    1dc4: 4c00a980     	st1	{ v0.4s, v1.4s }, [x12]
    1dc8: 9100818c     	add	x12, x12, #0x20
    1dcc: f1000529     	subs	x9, x9, #0x1
    1dd0: 54fff3ec     	b.gt	0x1c4c <ASMNAME+0x1c4c>
    1dd4: aa0003e9     	mov	x9, x0
    1dd8: f240093f     	tst	x9, #0x7
    1ddc: 5400192d     	b.le	0x2100 <ASMNAME+0x2100>
    1de0: f27e013f     	tst	x9, #0x4
    1de4: 5400090d     	b.le	0x1f04 <ASMNAME+0x1f04>
    1de8: 1e2703f0     	fmov	s16, wzr
    1dec: 1e204211     	fmov	s17, s16
    1df0: aa0403eb     	mov	x11, x4
    1df4: 9343fc48     	asr	x8, x2, #3
    1df8: f100011f     	cmp	x8, #0x0
    1dfc: 5400066d     	b.le	0x1ec8 <ASMNAME+0x1ec8>
    1e00: bd400168     	ldr	s8, [x11]
    1e04: 9100116b     	add	x11, x11, #0x4
    1e08: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    1e0c: 910041ef     	add	x15, x15, #0x10
    1e10: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1e14: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1e18: bd400168     	ldr	s8, [x11]
    1e1c: 9100116b     	add	x11, x11, #0x4
    1e20: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    1e24: 910041ef     	add	x15, x15, #0x10
    1e28: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1e2c: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1e30: bd400168     	ldr	s8, [x11]
    1e34: 9100116b     	add	x11, x11, #0x4
    1e38: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    1e3c: 910041ef     	add	x15, x15, #0x10
    1e40: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1e44: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1e48: bd400168     	ldr	s8, [x11]
    1e4c: 9100116b     	add	x11, x11, #0x4
    1e50: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    1e54: 910041ef     	add	x15, x15, #0x10
    1e58: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1e5c: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1e60: bd400168     	ldr	s8, [x11]
    1e64: 9100116b     	add	x11, x11, #0x4
    1e68: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    1e6c: 910041ef     	add	x15, x15, #0x10
    1e70: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1e74: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1e78: bd400168     	ldr	s8, [x11]
    1e7c: 9100116b     	add	x11, x11, #0x4
    1e80: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    1e84: 910041ef     	add	x15, x15, #0x10
    1e88: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1e8c: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1e90: bd400168     	ldr	s8, [x11]
    1e94: 9100116b     	add	x11, x11, #0x4
    1e98: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    1e9c: 910041ef     	add	x15, x15, #0x10
    1ea0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1ea4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1ea8: bd400168     	ldr	s8, [x11]
    1eac: 9100116b     	add	x11, x11, #0x4
    1eb0: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    1eb4: 910041ef     	add	x15, x15, #0x10
    1eb8: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1ebc: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1ec0: f1000508     	subs	x8, x8, #0x1
    1ec4: 54fff9ec     	b.gt	0x1e00 <ASMNAME+0x1e00>
    1ec8: f2400848     	ands	x8, x2, #0x7
    1ecc: 5400012d     	b.le	0x1ef0 <ASMNAME+0x1ef0>
    1ed0: bd400168     	ldr	s8, [x11]
    1ed4: 9100116b     	add	x11, x11, #0x4
    1ed8: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    1edc: 910041ef     	add	x15, x15, #0x10
    1ee0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1ee4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1ee8: f1000508     	subs	x8, x8, #0x1
    1eec: 54ffff2c     	b.gt	0x1ed0 <ASMNAME+0x1ed0>
    1ef0: 0c40a988     	ld1	{ v8.2s, v9.2s }, [x12]
    1ef4: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
    1ef8: 0f8b1229     	fmla	v9.2s, v17.2s, v11.s[0]
    1efc: 0c00a988     	st1	{ v8.2s, v9.2s }, [x12]
    1f00: 9100418c     	add	x12, x12, #0x10
    1f04: aa0003e9     	mov	x9, x0
    1f08: f240053f     	tst	x9, #0x3
    1f0c: 54000fad     	b.le	0x2100 <ASMNAME+0x2100>
    1f10: f27f013f     	tst	x9, #0x2
    1f14: 540007ad     	b.le	0x2008 <ASMNAME+0x2008>
    1f18: 1e2703f0     	fmov	s16, wzr
    1f1c: aa0403eb     	mov	x11, x4
    1f20: 9343fc48     	asr	x8, x2, #3
    1f24: f100011f     	cmp	x8, #0x0
    1f28: 5400056d     	b.le	0x1fd4 <ASMNAME+0x1fd4>
    1f2c: bd400168     	ldr	s8, [x11]
    1f30: 9100116b     	add	x11, x11, #0x4
    1f34: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1f38: 910021ef     	add	x15, x15, #0x8
    1f3c: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1f40: bd400168     	ldr	s8, [x11]
    1f44: 9100116b     	add	x11, x11, #0x4
    1f48: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1f4c: 910021ef     	add	x15, x15, #0x8
    1f50: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1f54: bd400168     	ldr	s8, [x11]
    1f58: 9100116b     	add	x11, x11, #0x4
    1f5c: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1f60: 910021ef     	add	x15, x15, #0x8
    1f64: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1f68: bd400168     	ldr	s8, [x11]
    1f6c: 9100116b     	add	x11, x11, #0x4
    1f70: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1f74: 910021ef     	add	x15, x15, #0x8
    1f78: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1f7c: bd400168     	ldr	s8, [x11]
    1f80: 9100116b     	add	x11, x11, #0x4
    1f84: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1f88: 910021ef     	add	x15, x15, #0x8
    1f8c: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1f90: bd400168     	ldr	s8, [x11]
    1f94: 9100116b     	add	x11, x11, #0x4
    1f98: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1f9c: 910021ef     	add	x15, x15, #0x8
    1fa0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1fa4: bd400168     	ldr	s8, [x11]
    1fa8: 9100116b     	add	x11, x11, #0x4
    1fac: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1fb0: 910021ef     	add	x15, x15, #0x8
    1fb4: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1fb8: bd400168     	ldr	s8, [x11]
    1fbc: 9100116b     	add	x11, x11, #0x4
    1fc0: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1fc4: 910021ef     	add	x15, x15, #0x8
    1fc8: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1fcc: f1000508     	subs	x8, x8, #0x1
    1fd0: 54fffaec     	b.gt	0x1f2c <ASMNAME+0x1f2c>
    1fd4: f2400848     	ands	x8, x2, #0x7
    1fd8: 5400010d     	b.le	0x1ff8 <ASMNAME+0x1ff8>
    1fdc: bd400168     	ldr	s8, [x11]
    1fe0: 9100116b     	add	x11, x11, #0x4
    1fe4: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1fe8: 910021ef     	add	x15, x15, #0x8
    1fec: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1ff0: f1000508     	subs	x8, x8, #0x1
    1ff4: 54ffff4c     	b.gt	0x1fdc <ASMNAME+0x1fdc>
    1ff8: 0c407988     	ld1	{ v8.2s }, [x12]
    1ffc: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
    2000: 0c007988     	st1	{ v8.2s }, [x12]
    2004: 9100218c     	add	x12, x12, #0x8
    2008: f240013f     	tst	x9, #0x1
    200c: 540007ad     	b.le	0x2100 <ASMNAME+0x2100>
    2010: 1e2703f0     	fmov	s16, wzr
    2014: aa0403eb     	mov	x11, x4
    2018: 9343fc48     	asr	x8, x2, #3
    201c: f100011f     	cmp	x8, #0x0
    2020: 5400056d     	b.le	0x20cc <ASMNAME+0x20cc>
    2024: bd400168     	ldr	s8, [x11]
    2028: 9100116b     	add	x11, x11, #0x4
    202c: bd4001e0     	ldr	s0, [x15]
    2030: 910011ef     	add	x15, x15, #0x4
    2034: 1f084010     	fmadd	s16, s0, s8, s16
    2038: bd400168     	ldr	s8, [x11]
    203c: 9100116b     	add	x11, x11, #0x4
    2040: bd4001e0     	ldr	s0, [x15]
    2044: 910011ef     	add	x15, x15, #0x4
    2048: 1f084010     	fmadd	s16, s0, s8, s16
    204c: bd400168     	ldr	s8, [x11]
    2050: 9100116b     	add	x11, x11, #0x4
    2054: bd4001e0     	ldr	s0, [x15]
    2058: 910011ef     	add	x15, x15, #0x4
    205c: 1f084010     	fmadd	s16, s0, s8, s16
    2060: bd400168     	ldr	s8, [x11]
    2064: 9100116b     	add	x11, x11, #0x4
    2068: bd4001e0     	ldr	s0, [x15]
    206c: 910011ef     	add	x15, x15, #0x4
    2070: 1f084010     	fmadd	s16, s0, s8, s16
    2074: bd400168     	ldr	s8, [x11]
    2078: 9100116b     	add	x11, x11, #0x4
    207c: bd4001e0     	ldr	s0, [x15]
    2080: 910011ef     	add	x15, x15, #0x4
    2084: 1f084010     	fmadd	s16, s0, s8, s16
    2088: bd400168     	ldr	s8, [x11]
    208c: 9100116b     	add	x11, x11, #0x4
    2090: bd4001e0     	ldr	s0, [x15]
    2094: 910011ef     	add	x15, x15, #0x4
    2098: 1f084010     	fmadd	s16, s0, s8, s16
    209c: bd400168     	ldr	s8, [x11]
    20a0: 9100116b     	add	x11, x11, #0x4
    20a4: bd4001e0     	ldr	s0, [x15]
    20a8: 910011ef     	add	x15, x15, #0x4
    20ac: 1f084010     	fmadd	s16, s0, s8, s16
    20b0: bd400168     	ldr	s8, [x11]
    20b4: 9100116b     	add	x11, x11, #0x4
    20b8: bd4001e0     	ldr	s0, [x15]
    20bc: 910011ef     	add	x15, x15, #0x4
    20c0: 1f084010     	fmadd	s16, s0, s8, s16
    20c4: f1000508     	subs	x8, x8, #0x1
    20c8: 54fffaec     	b.gt	0x2024 <ASMNAME+0x2024>
    20cc: f2400848     	ands	x8, x2, #0x7
    20d0: 5400010d     	b.le	0x20f0 <ASMNAME+0x20f0>
    20d4: bd400168     	ldr	s8, [x11]
    20d8: 9100116b     	add	x11, x11, #0x4
    20dc: bd4001e0     	ldr	s0, [x15]
    20e0: 910011ef     	add	x15, x15, #0x4
    20e4: 1f084010     	fmadd	s16, s0, s8, s16
    20e8: f1000508     	subs	x8, x8, #0x1
    20ec: 54ffff4c     	b.gt	0x20d4 <ASMNAME+0x20d4>
    20f0: bd400188     	ldr	s8, [x12]
    20f4: 5f8a1208     	fmla	s8, s16, v10.s[0]
    20f8: bd000188     	str	s8, [x12]
    20fc: 9100118c     	add	x12, x12, #0x4
    2100: d2800000     	mov	x0, #0x0                // =0
    2104: 6d4027e8     	ldp	d8, d9, [sp]
    2108: 6d412fea     	ldp	d10, d11, [sp, #0x10]
    210c: 6d4237ec     	ldp	d12, d13, [sp, #0x20]
    2110: 6d433fee     	ldp	d14, d15, [sp, #0x30]
    2114: 6d4447f0     	ldp	d16, d17, [sp, #0x40]
    2118: a9454ff2     	ldp	x18, x19, [sp, #0x50]
    211c: a94657f4     	ldp	x20, x21, [sp, #0x60]
    2120: a9475ff6     	ldp	x22, x23, [sp, #0x70]
    2124: a94867f8     	ldp	x24, x25, [sp, #0x80]
    2128: a9496ffa     	ldp	x26, x27, [sp, #0x90]
    212c: f94053fc     	ldr	x28, [sp, #0xa0]
    2130: 9102c3ff     	add	sp, sp, #0xb0
    2134: d65f03c0     	ret
