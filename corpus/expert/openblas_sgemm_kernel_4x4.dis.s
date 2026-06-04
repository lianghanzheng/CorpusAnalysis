
/tmp/sgemm_kernel_4x4.o:	file format elf64-littleaarch64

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
      4c: 9342fd4a     	asr	x10, x10, #2
      50: f100015f     	cmp	x10, #0x0
      54: 5400758d     	b.le	0xf04 <ASMNAME+0xf04>
      58: aa0503ec     	mov	x12, x5
      5c: 8b0608a5     	add	x5, x5, x6, lsl #2
      60: d37cec47     	lsl	x7, x2, #4
      64: aa0303ef     	mov	x15, x3
      68: 8b0f00f0     	add	x16, x7, x15
      6c: 8b1000f1     	add	x17, x7, x16
      70: 8b1100f2     	add	x18, x7, x17
      74: aa0003e9     	mov	x9, x0
      78: 9344fd29     	asr	x9, x9, #4
      7c: f100013f     	cmp	x9, #0x0
      80: 5400272d     	b.le	0x564 <ASMNAME+0x564>
      84: aa0403eb     	mov	x11, x4
      88: 9341fc48     	asr	x8, x2, #1
      8c: f100091f     	cmp	x8, #0x2
      90: 5400158b     	b.lt	0x340 <ASMNAME+0x340>
      94: 4c407968     	ld1	{ v8.4s }, [x11]
      98: 9100416b     	add	x11, x11, #0x10
      9c: 4c4079e0     	ld1	{ v0.4s }, [x15]
      a0: 910041ef     	add	x15, x15, #0x10
      a4: 4f889010     	fmul	v16.4s, v0.4s, v8.s[0]
      a8: 4fa89014     	fmul	v20.4s, v0.4s, v8.s[1]
      ac: 4c407a02     	ld1	{ v2.4s }, [x16]
      b0: 91004210     	add	x16, x16, #0x10
      b4: 4f889818     	fmul	v24.4s, v0.4s, v8.s[2]
      b8: 4fa8981c     	fmul	v28.4s, v0.4s, v8.s[3]
      bc: 4c407a24     	ld1	{ v4.4s }, [x17]
      c0: 91004231     	add	x17, x17, #0x10
      c4: 4f889051     	fmul	v17.4s, v2.4s, v8.s[0]
      c8: 4fa89055     	fmul	v21.4s, v2.4s, v8.s[1]
      cc: 4c407a46     	ld1	{ v6.4s }, [x18]
      d0: 91004252     	add	x18, x18, #0x10
      d4: 4f889859     	fmul	v25.4s, v2.4s, v8.s[2]
      d8: 4fa8985d     	fmul	v29.4s, v2.4s, v8.s[3]
      dc: 4c40796c     	ld1	{ v12.4s }, [x11]
      e0: 9100416b     	add	x11, x11, #0x10
      e4: 4f889092     	fmul	v18.4s, v4.4s, v8.s[0]
      e8: 4f8890d3     	fmul	v19.4s, v6.4s, v8.s[0]
      ec: 4c4079e1     	ld1	{ v1.4s }, [x15]
      f0: 910041ef     	add	x15, x15, #0x10
      f4: 4fa89096     	fmul	v22.4s, v4.4s, v8.s[1]
      f8: 4fa890d7     	fmul	v23.4s, v6.4s, v8.s[1]
      fc: 4c407a03     	ld1	{ v3.4s }, [x16]
     100: 91004210     	add	x16, x16, #0x10
     104: 4f88989a     	fmul	v26.4s, v4.4s, v8.s[2]
     108: 4f8898db     	fmul	v27.4s, v6.4s, v8.s[2]
     10c: 4c407a25     	ld1	{ v5.4s }, [x17]
     110: 91004231     	add	x17, x17, #0x10
     114: 4fa8989e     	fmul	v30.4s, v4.4s, v8.s[3]
     118: 4fa898df     	fmul	v31.4s, v6.4s, v8.s[3]
     11c: 4c407a47     	ld1	{ v7.4s }, [x18]
     120: 91004252     	add	x18, x18, #0x10
     124: 4f8c1030     	fmla	v16.4s, v1.4s, v12.s[0]
     128: 4f8c1071     	fmla	v17.4s, v3.4s, v12.s[0]
     12c: 4c407968     	ld1	{ v8.4s }, [x11]
     130: 9100416b     	add	x11, x11, #0x10
     134: 4f8c10b2     	fmla	v18.4s, v5.4s, v12.s[0]
     138: 4f8c10f3     	fmla	v19.4s, v7.4s, v12.s[0]
     13c: 4c4079e0     	ld1	{ v0.4s }, [x15]
     140: 910041ef     	add	x15, x15, #0x10
     144: 4fac1034     	fmla	v20.4s, v1.4s, v12.s[1]
     148: 4fac1075     	fmla	v21.4s, v3.4s, v12.s[1]
     14c: 4c407a02     	ld1	{ v2.4s }, [x16]
     150: 91004210     	add	x16, x16, #0x10
     154: 4fac10b6     	fmla	v22.4s, v5.4s, v12.s[1]
     158: 4fac10f7     	fmla	v23.4s, v7.4s, v12.s[1]
     15c: 4c407a24     	ld1	{ v4.4s }, [x17]
     160: 91004231     	add	x17, x17, #0x10
     164: 4f8c1838     	fmla	v24.4s, v1.4s, v12.s[2]
     168: 4f8c1879     	fmla	v25.4s, v3.4s, v12.s[2]
     16c: 4c407a46     	ld1	{ v6.4s }, [x18]
     170: 91004252     	add	x18, x18, #0x10
     174: 4f8c18ba     	fmla	v26.4s, v5.4s, v12.s[2]
     178: 4f8c18fb     	fmla	v27.4s, v7.4s, v12.s[2]
     17c: f9810220     	prfm	pldl1keep, [x17, #0x200]
     180: 4fac183c     	fmla	v28.4s, v1.4s, v12.s[3]
     184: 4fac187d     	fmla	v29.4s, v3.4s, v12.s[3]
     188: f9810240     	prfm	pldl1keep, [x18, #0x200]
     18c: 4fac18be     	fmla	v30.4s, v5.4s, v12.s[3]
     190: 4fac18ff     	fmla	v31.4s, v7.4s, v12.s[3]
     194: f9810160     	prfm	pldl1keep, [x11, #0x200]
     198: f1000908     	subs	x8, x8, #0x2
     19c: 5400078d     	b.le	0x28c <ASMNAME+0x28c>
     1a0: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
     1a4: 4f881051     	fmla	v17.4s, v2.4s, v8.s[0]
     1a8: 4c40796c     	ld1	{ v12.4s }, [x11]
     1ac: 9100416b     	add	x11, x11, #0x10
     1b0: 4f881092     	fmla	v18.4s, v4.4s, v8.s[0]
     1b4: 4f8810d3     	fmla	v19.4s, v6.4s, v8.s[0]
     1b8: 4c4079e1     	ld1	{ v1.4s }, [x15]
     1bc: 910041ef     	add	x15, x15, #0x10
     1c0: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
     1c4: 4fa81055     	fmla	v21.4s, v2.4s, v8.s[1]
     1c8: 4c407a03     	ld1	{ v3.4s }, [x16]
     1cc: 91004210     	add	x16, x16, #0x10
     1d0: 4fa81096     	fmla	v22.4s, v4.4s, v8.s[1]
     1d4: 4fa810d7     	fmla	v23.4s, v6.4s, v8.s[1]
     1d8: 4c407a25     	ld1	{ v5.4s }, [x17]
     1dc: 91004231     	add	x17, x17, #0x10
     1e0: 4f881818     	fmla	v24.4s, v0.4s, v8.s[2]
     1e4: 4f881859     	fmla	v25.4s, v2.4s, v8.s[2]
     1e8: 4c407a47     	ld1	{ v7.4s }, [x18]
     1ec: 91004252     	add	x18, x18, #0x10
     1f0: 4f88189a     	fmla	v26.4s, v4.4s, v8.s[2]
     1f4: 4f8818db     	fmla	v27.4s, v6.4s, v8.s[2]
     1f8: f98101e0     	prfm	pldl1keep, [x15, #0x200]
     1fc: 4fa8181c     	fmla	v28.4s, v0.4s, v8.s[3]
     200: 4fa8185d     	fmla	v29.4s, v2.4s, v8.s[3]
     204: f9810200     	prfm	pldl1keep, [x16, #0x200]
     208: 4fa8189e     	fmla	v30.4s, v4.4s, v8.s[3]
     20c: 4fa818df     	fmla	v31.4s, v6.4s, v8.s[3]
     210: 4f8c1030     	fmla	v16.4s, v1.4s, v12.s[0]
     214: 4f8c1071     	fmla	v17.4s, v3.4s, v12.s[0]
     218: 4c407968     	ld1	{ v8.4s }, [x11]
     21c: 9100416b     	add	x11, x11, #0x10
     220: 4f8c10b2     	fmla	v18.4s, v5.4s, v12.s[0]
     224: 4f8c10f3     	fmla	v19.4s, v7.4s, v12.s[0]
     228: 4c4079e0     	ld1	{ v0.4s }, [x15]
     22c: 910041ef     	add	x15, x15, #0x10
     230: 4fac1034     	fmla	v20.4s, v1.4s, v12.s[1]
     234: 4fac1075     	fmla	v21.4s, v3.4s, v12.s[1]
     238: 4c407a02     	ld1	{ v2.4s }, [x16]
     23c: 91004210     	add	x16, x16, #0x10
     240: 4fac10b6     	fmla	v22.4s, v5.4s, v12.s[1]
     244: 4fac10f7     	fmla	v23.4s, v7.4s, v12.s[1]
     248: 4c407a24     	ld1	{ v4.4s }, [x17]
     24c: 91004231     	add	x17, x17, #0x10
     250: 4f8c1838     	fmla	v24.4s, v1.4s, v12.s[2]
     254: 4f8c1879     	fmla	v25.4s, v3.4s, v12.s[2]
     258: 4c407a46     	ld1	{ v6.4s }, [x18]
     25c: 91004252     	add	x18, x18, #0x10
     260: 4f8c18ba     	fmla	v26.4s, v5.4s, v12.s[2]
     264: 4f8c18fb     	fmla	v27.4s, v7.4s, v12.s[2]
     268: f9810220     	prfm	pldl1keep, [x17, #0x200]
     26c: 4fac183c     	fmla	v28.4s, v1.4s, v12.s[3]
     270: 4fac187d     	fmla	v29.4s, v3.4s, v12.s[3]
     274: f9810240     	prfm	pldl1keep, [x18, #0x200]
     278: 4fac18be     	fmla	v30.4s, v5.4s, v12.s[3]
     27c: 4fac18ff     	fmla	v31.4s, v7.4s, v12.s[3]
     280: f9810160     	prfm	pldl1keep, [x11, #0x200]
     284: f1000508     	subs	x8, x8, #0x1
     288: 54fff8cc     	b.gt	0x1a0 <ASMNAME+0x1a0>
     28c: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
     290: 4f881051     	fmla	v17.4s, v2.4s, v8.s[0]
     294: 4c40796c     	ld1	{ v12.4s }, [x11]
     298: 9100416b     	add	x11, x11, #0x10
     29c: 4f881092     	fmla	v18.4s, v4.4s, v8.s[0]
     2a0: 4f8810d3     	fmla	v19.4s, v6.4s, v8.s[0]
     2a4: 4c4079e1     	ld1	{ v1.4s }, [x15]
     2a8: 910041ef     	add	x15, x15, #0x10
     2ac: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
     2b0: 4fa81055     	fmla	v21.4s, v2.4s, v8.s[1]
     2b4: 4c407a03     	ld1	{ v3.4s }, [x16]
     2b8: 91004210     	add	x16, x16, #0x10
     2bc: 4fa81096     	fmla	v22.4s, v4.4s, v8.s[1]
     2c0: 4fa810d7     	fmla	v23.4s, v6.4s, v8.s[1]
     2c4: 4c407a25     	ld1	{ v5.4s }, [x17]
     2c8: 91004231     	add	x17, x17, #0x10
     2cc: 4f881818     	fmla	v24.4s, v0.4s, v8.s[2]
     2d0: 4f881859     	fmla	v25.4s, v2.4s, v8.s[2]
     2d4: 4c407a47     	ld1	{ v7.4s }, [x18]
     2d8: 91004252     	add	x18, x18, #0x10
     2dc: 4f88189a     	fmla	v26.4s, v4.4s, v8.s[2]
     2e0: 4f8818db     	fmla	v27.4s, v6.4s, v8.s[2]
     2e4: f98101e0     	prfm	pldl1keep, [x15, #0x200]
     2e8: 4fa8181c     	fmla	v28.4s, v0.4s, v8.s[3]
     2ec: 4fa8185d     	fmla	v29.4s, v2.4s, v8.s[3]
     2f0: f9810200     	prfm	pldl1keep, [x16, #0x200]
     2f4: 4fa8189e     	fmla	v30.4s, v4.4s, v8.s[3]
     2f8: 4fa818df     	fmla	v31.4s, v6.4s, v8.s[3]
     2fc: 4f8c1030     	fmla	v16.4s, v1.4s, v12.s[0]
     300: 4f8c1071     	fmla	v17.4s, v3.4s, v12.s[0]
     304: 4f8c10b2     	fmla	v18.4s, v5.4s, v12.s[0]
     308: 4f8c10f3     	fmla	v19.4s, v7.4s, v12.s[0]
     30c: 4fac1034     	fmla	v20.4s, v1.4s, v12.s[1]
     310: 4fac1075     	fmla	v21.4s, v3.4s, v12.s[1]
     314: 4fac10b6     	fmla	v22.4s, v5.4s, v12.s[1]
     318: 4fac10f7     	fmla	v23.4s, v7.4s, v12.s[1]
     31c: 4f8c1838     	fmla	v24.4s, v1.4s, v12.s[2]
     320: 4f8c1879     	fmla	v25.4s, v3.4s, v12.s[2]
     324: 4f8c18ba     	fmla	v26.4s, v5.4s, v12.s[2]
     328: 4f8c18fb     	fmla	v27.4s, v7.4s, v12.s[2]
     32c: 4fac183c     	fmla	v28.4s, v1.4s, v12.s[3]
     330: 4fac187d     	fmla	v29.4s, v3.4s, v12.s[3]
     334: 4fac18be     	fmla	v30.4s, v5.4s, v12.s[3]
     338: 4fac18ff     	fmla	v31.4s, v7.4s, v12.s[3]
     33c: 14000048     	b	0x45c <ASMNAME+0x45c>
     340: f240011f     	tst	x8, #0x1
     344: 540006cd     	b.le	0x41c <ASMNAME+0x41c>
     348: 4c407968     	ld1	{ v8.4s }, [x11]
     34c: 9100416b     	add	x11, x11, #0x10
     350: 4c4079e0     	ld1	{ v0.4s }, [x15]
     354: 910041ef     	add	x15, x15, #0x10
     358: 4f889010     	fmul	v16.4s, v0.4s, v8.s[0]
     35c: 4fa89014     	fmul	v20.4s, v0.4s, v8.s[1]
     360: 4c407a02     	ld1	{ v2.4s }, [x16]
     364: 91004210     	add	x16, x16, #0x10
     368: 4f889818     	fmul	v24.4s, v0.4s, v8.s[2]
     36c: 4fa8981c     	fmul	v28.4s, v0.4s, v8.s[3]
     370: 4c407a24     	ld1	{ v4.4s }, [x17]
     374: 91004231     	add	x17, x17, #0x10
     378: 4f889051     	fmul	v17.4s, v2.4s, v8.s[0]
     37c: 4fa89055     	fmul	v21.4s, v2.4s, v8.s[1]
     380: 4c407a46     	ld1	{ v6.4s }, [x18]
     384: 91004252     	add	x18, x18, #0x10
     388: 4f889859     	fmul	v25.4s, v2.4s, v8.s[2]
     38c: 4fa8985d     	fmul	v29.4s, v2.4s, v8.s[3]
     390: 4c40796c     	ld1	{ v12.4s }, [x11]
     394: 9100416b     	add	x11, x11, #0x10
     398: 4f889092     	fmul	v18.4s, v4.4s, v8.s[0]
     39c: 4f8890d3     	fmul	v19.4s, v6.4s, v8.s[0]
     3a0: 4c4079e1     	ld1	{ v1.4s }, [x15]
     3a4: 910041ef     	add	x15, x15, #0x10
     3a8: 4fa89096     	fmul	v22.4s, v4.4s, v8.s[1]
     3ac: 4fa890d7     	fmul	v23.4s, v6.4s, v8.s[1]
     3b0: 4c407a03     	ld1	{ v3.4s }, [x16]
     3b4: 91004210     	add	x16, x16, #0x10
     3b8: 4f88989a     	fmul	v26.4s, v4.4s, v8.s[2]
     3bc: 4f8898db     	fmul	v27.4s, v6.4s, v8.s[2]
     3c0: 4c407a25     	ld1	{ v5.4s }, [x17]
     3c4: 91004231     	add	x17, x17, #0x10
     3c8: 4fa8989e     	fmul	v30.4s, v4.4s, v8.s[3]
     3cc: 4fa898df     	fmul	v31.4s, v6.4s, v8.s[3]
     3d0: 4c407a47     	ld1	{ v7.4s }, [x18]
     3d4: 91004252     	add	x18, x18, #0x10
     3d8: 4f8c1030     	fmla	v16.4s, v1.4s, v12.s[0]
     3dc: 4f8c1071     	fmla	v17.4s, v3.4s, v12.s[0]
     3e0: 4f8c10b2     	fmla	v18.4s, v5.4s, v12.s[0]
     3e4: 4f8c10f3     	fmla	v19.4s, v7.4s, v12.s[0]
     3e8: 4fac1034     	fmla	v20.4s, v1.4s, v12.s[1]
     3ec: 4fac1075     	fmla	v21.4s, v3.4s, v12.s[1]
     3f0: 4fac10b6     	fmla	v22.4s, v5.4s, v12.s[1]
     3f4: 4fac10f7     	fmla	v23.4s, v7.4s, v12.s[1]
     3f8: 4f8c1838     	fmla	v24.4s, v1.4s, v12.s[2]
     3fc: 4f8c1879     	fmla	v25.4s, v3.4s, v12.s[2]
     400: 4f8c18ba     	fmla	v26.4s, v5.4s, v12.s[2]
     404: 4f8c18fb     	fmla	v27.4s, v7.4s, v12.s[2]
     408: 4fac183c     	fmla	v28.4s, v1.4s, v12.s[3]
     40c: 4fac187d     	fmla	v29.4s, v3.4s, v12.s[3]
     410: 4fac18be     	fmla	v30.4s, v5.4s, v12.s[3]
     414: 4fac18ff     	fmla	v31.4s, v7.4s, v12.s[3]
     418: 14000011     	b	0x45c <ASMNAME+0x45c>
     41c: 1e2703f0     	fmov	s16, wzr
     420: 1e204211     	fmov	s17, s16
     424: 1e204232     	fmov	s18, s17
     428: 1e204213     	fmov	s19, s16
     42c: 1e204234     	fmov	s20, s17
     430: 1e204215     	fmov	s21, s16
     434: 1e204236     	fmov	s22, s17
     438: 1e204217     	fmov	s23, s16
     43c: 1e204238     	fmov	s24, s17
     440: 1e204219     	fmov	s25, s16
     444: 1e20423a     	fmov	s26, s17
     448: 1e20421b     	fmov	s27, s16
     44c: 1e20423c     	fmov	s28, s17
     450: 1e20421d     	fmov	s29, s16
     454: 1e20423e     	fmov	s30, s17
     458: 1e20421f     	fmov	s31, s16
     45c: f2400048     	ands	x8, x2, #0x1
     460: 5400036d     	b.le	0x4cc <ASMNAME+0x4cc>
     464: 4c407968     	ld1	{ v8.4s }, [x11]
     468: 9100416b     	add	x11, x11, #0x10
     46c: 4c4079e0     	ld1	{ v0.4s }, [x15]
     470: 910041ef     	add	x15, x15, #0x10
     474: 4f881010     	fmla	v16.4s, v0.4s, v8.s[0]
     478: 4fa81014     	fmla	v20.4s, v0.4s, v8.s[1]
     47c: 4f881818     	fmla	v24.4s, v0.4s, v8.s[2]
     480: 4fa8181c     	fmla	v28.4s, v0.4s, v8.s[3]
     484: 4c407a02     	ld1	{ v2.4s }, [x16]
     488: 91004210     	add	x16, x16, #0x10
     48c: 4f881051     	fmla	v17.4s, v2.4s, v8.s[0]
     490: 4fa81055     	fmla	v21.4s, v2.4s, v8.s[1]
     494: 4f881859     	fmla	v25.4s, v2.4s, v8.s[2]
     498: 4fa8185d     	fmla	v29.4s, v2.4s, v8.s[3]
     49c: 4c407a24     	ld1	{ v4.4s }, [x17]
     4a0: 91004231     	add	x17, x17, #0x10
     4a4: 4f881092     	fmla	v18.4s, v4.4s, v8.s[0]
     4a8: 4fa81096     	fmla	v22.4s, v4.4s, v8.s[1]
     4ac: 4f88189a     	fmla	v26.4s, v4.4s, v8.s[2]
     4b0: 4fa8189e     	fmla	v30.4s, v4.4s, v8.s[3]
     4b4: 4c407a46     	ld1	{ v6.4s }, [x18]
     4b8: 91004252     	add	x18, x18, #0x10
     4bc: 4f8810d3     	fmla	v19.4s, v6.4s, v8.s[0]
     4c0: 4fa810d7     	fmla	v23.4s, v6.4s, v8.s[1]
     4c4: 4f8818db     	fmla	v27.4s, v6.4s, v8.s[2]
     4c8: 4fa818df     	fmla	v31.4s, v6.4s, v8.s[3]
     4cc: aa0c03ed     	mov	x13, x12
     4d0: 4c4029a0     	ld1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x13]
     4d4: 4f8a1200     	fmla	v0.4s, v16.4s, v10.s[0]
     4d8: 4f8b1221     	fmla	v1.4s, v17.4s, v11.s[0]
     4dc: 4f8e1242     	fmla	v2.4s, v18.4s, v14.s[0]
     4e0: 4f8f1263     	fmla	v3.4s, v19.4s, v15.s[0]
     4e4: 4c0029a0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x13]
     4e8: 8b0601ad     	add	x13, x13, x6
     4ec: 4c4029a4     	ld1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x13]
     4f0: 4f8a1284     	fmla	v4.4s, v20.4s, v10.s[0]
     4f4: 4f8b12a5     	fmla	v5.4s, v21.4s, v11.s[0]
     4f8: 4f8e12c6     	fmla	v6.4s, v22.4s, v14.s[0]
     4fc: 4f8f12e7     	fmla	v7.4s, v23.4s, v15.s[0]
     500: 4c0029a4     	st1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x13]
     504: 8b0601ad     	add	x13, x13, x6
     508: 4c4029a0     	ld1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x13]
     50c: 4f8a1300     	fmla	v0.4s, v24.4s, v10.s[0]
     510: 4f8b1321     	fmla	v1.4s, v25.4s, v11.s[0]
     514: 4f8e1342     	fmla	v2.4s, v26.4s, v14.s[0]
     518: 4f8f1363     	fmla	v3.4s, v27.4s, v15.s[0]
     51c: 4c0029a0     	st1	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x13]
     520: 8b0601ad     	add	x13, x13, x6
     524: 4c4029a4     	ld1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x13]
     528: 4f8a1384     	fmla	v4.4s, v28.4s, v10.s[0]
     52c: 4f8b13a5     	fmla	v5.4s, v29.4s, v11.s[0]
     530: 4f8e13c6     	fmla	v6.4s, v30.4s, v14.s[0]
     534: 4f8f13e7     	fmla	v7.4s, v31.4s, v15.s[0]
     538: 4c0029a4     	st1	{ v4.4s, v5.4s, v6.4s, v7.4s }, [x13]
     53c: 9101018c     	add	x12, x12, #0x40
     540: d37cec47     	lsl	x7, x2, #4
     544: 8b0701ef     	add	x15, x15, x7
     548: 8b0701ef     	add	x15, x15, x7
     54c: 8b0701ef     	add	x15, x15, x7
     550: 8b0701f0     	add	x16, x15, x7
     554: 8b070211     	add	x17, x16, x7
     558: 8b070232     	add	x18, x17, x7
     55c: f1000529     	subs	x9, x9, #0x1
     560: 54ffd921     	b.ne	0x84 <ASMNAME+0x84>
     564: aa0003e9     	mov	x9, x0
     568: f2400d3f     	tst	x9, #0xf
     56c: 54004c4d     	b.le	0xef4 <ASMNAME+0xef4>
     570: f27d013f     	tst	x9, #0x8
     574: 5400218d     	b.le	0x9a4 <ASMNAME+0x9a4>
     578: 1e2703f0     	fmov	s16, wzr
     57c: 1e204211     	fmov	s17, s16
     580: 1e204232     	fmov	s18, s17
     584: 1e204213     	fmov	s19, s16
     588: 1e204234     	fmov	s20, s17
     58c: 1e204215     	fmov	s21, s16
     590: 1e204236     	fmov	s22, s17
     594: 1e204217     	fmov	s23, s16
     598: 1e204238     	fmov	s24, s17
     59c: 1e204219     	fmov	s25, s16
     5a0: 1e20423a     	fmov	s26, s17
     5a4: 1e20421b     	fmov	s27, s16
     5a8: 1e20423c     	fmov	s28, s17
     5ac: 1e20421d     	fmov	s29, s16
     5b0: 1e20423e     	fmov	s30, s17
     5b4: 1e20421f     	fmov	s31, s16
     5b8: aa0403eb     	mov	x11, x4
     5bc: 9343fc48     	asr	x8, x2, #3
     5c0: f100011f     	cmp	x8, #0x0
     5c4: 5400166d     	b.le	0x890 <ASMNAME+0x890>
     5c8: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     5cc: 9100416b     	add	x11, x11, #0x10
     5d0: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     5d4: 910041ef     	add	x15, x15, #0x10
     5d8: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     5dc: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     5e0: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     5e4: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     5e8: 0c40aa02     	ld1	{ v2.2s, v3.2s }, [x16]
     5ec: 91004210     	add	x16, x16, #0x10
     5f0: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     5f4: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     5f8: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     5fc: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     600: 0f881052     	fmla	v18.2s, v2.2s, v8.s[0]
     604: 0fa9107f     	fmla	v31.2s, v3.2s, v9.s[1]
     608: 0fa81056     	fmla	v22.2s, v2.2s, v8.s[1]
     60c: 0f89107b     	fmla	v27.2s, v3.2s, v9.s[0]
     610: 0f89105a     	fmla	v26.2s, v2.2s, v9.s[0]
     614: 0fa81077     	fmla	v23.2s, v3.2s, v8.s[1]
     618: 0fa9105e     	fmla	v30.2s, v2.2s, v9.s[1]
     61c: 0f881073     	fmla	v19.2s, v3.2s, v8.s[0]
     620: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     624: 9100416b     	add	x11, x11, #0x10
     628: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     62c: 910041ef     	add	x15, x15, #0x10
     630: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     634: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     638: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     63c: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     640: 0c40aa02     	ld1	{ v2.2s, v3.2s }, [x16]
     644: 91004210     	add	x16, x16, #0x10
     648: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     64c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     650: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     654: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     658: 0f881052     	fmla	v18.2s, v2.2s, v8.s[0]
     65c: 0fa9107f     	fmla	v31.2s, v3.2s, v9.s[1]
     660: 0fa81056     	fmla	v22.2s, v2.2s, v8.s[1]
     664: 0f89107b     	fmla	v27.2s, v3.2s, v9.s[0]
     668: 0f89105a     	fmla	v26.2s, v2.2s, v9.s[0]
     66c: 0fa81077     	fmla	v23.2s, v3.2s, v8.s[1]
     670: 0fa9105e     	fmla	v30.2s, v2.2s, v9.s[1]
     674: 0f881073     	fmla	v19.2s, v3.2s, v8.s[0]
     678: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     67c: 9100416b     	add	x11, x11, #0x10
     680: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     684: 910041ef     	add	x15, x15, #0x10
     688: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     68c: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     690: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     694: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     698: 0c40aa02     	ld1	{ v2.2s, v3.2s }, [x16]
     69c: 91004210     	add	x16, x16, #0x10
     6a0: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     6a4: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     6a8: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     6ac: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     6b0: 0f881052     	fmla	v18.2s, v2.2s, v8.s[0]
     6b4: 0fa9107f     	fmla	v31.2s, v3.2s, v9.s[1]
     6b8: 0fa81056     	fmla	v22.2s, v2.2s, v8.s[1]
     6bc: 0f89107b     	fmla	v27.2s, v3.2s, v9.s[0]
     6c0: 0f89105a     	fmla	v26.2s, v2.2s, v9.s[0]
     6c4: 0fa81077     	fmla	v23.2s, v3.2s, v8.s[1]
     6c8: 0fa9105e     	fmla	v30.2s, v2.2s, v9.s[1]
     6cc: 0f881073     	fmla	v19.2s, v3.2s, v8.s[0]
     6d0: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     6d4: 9100416b     	add	x11, x11, #0x10
     6d8: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     6dc: 910041ef     	add	x15, x15, #0x10
     6e0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     6e4: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     6e8: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     6ec: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     6f0: 0c40aa02     	ld1	{ v2.2s, v3.2s }, [x16]
     6f4: 91004210     	add	x16, x16, #0x10
     6f8: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     6fc: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     700: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     704: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     708: 0f881052     	fmla	v18.2s, v2.2s, v8.s[0]
     70c: 0fa9107f     	fmla	v31.2s, v3.2s, v9.s[1]
     710: 0fa81056     	fmla	v22.2s, v2.2s, v8.s[1]
     714: 0f89107b     	fmla	v27.2s, v3.2s, v9.s[0]
     718: 0f89105a     	fmla	v26.2s, v2.2s, v9.s[0]
     71c: 0fa81077     	fmla	v23.2s, v3.2s, v8.s[1]
     720: 0fa9105e     	fmla	v30.2s, v2.2s, v9.s[1]
     724: 0f881073     	fmla	v19.2s, v3.2s, v8.s[0]
     728: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     72c: 9100416b     	add	x11, x11, #0x10
     730: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     734: 910041ef     	add	x15, x15, #0x10
     738: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     73c: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     740: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     744: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     748: 0c40aa02     	ld1	{ v2.2s, v3.2s }, [x16]
     74c: 91004210     	add	x16, x16, #0x10
     750: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     754: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     758: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     75c: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     760: 0f881052     	fmla	v18.2s, v2.2s, v8.s[0]
     764: 0fa9107f     	fmla	v31.2s, v3.2s, v9.s[1]
     768: 0fa81056     	fmla	v22.2s, v2.2s, v8.s[1]
     76c: 0f89107b     	fmla	v27.2s, v3.2s, v9.s[0]
     770: 0f89105a     	fmla	v26.2s, v2.2s, v9.s[0]
     774: 0fa81077     	fmla	v23.2s, v3.2s, v8.s[1]
     778: 0fa9105e     	fmla	v30.2s, v2.2s, v9.s[1]
     77c: 0f881073     	fmla	v19.2s, v3.2s, v8.s[0]
     780: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     784: 9100416b     	add	x11, x11, #0x10
     788: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     78c: 910041ef     	add	x15, x15, #0x10
     790: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     794: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     798: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     79c: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     7a0: 0c40aa02     	ld1	{ v2.2s, v3.2s }, [x16]
     7a4: 91004210     	add	x16, x16, #0x10
     7a8: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     7ac: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     7b0: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     7b4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     7b8: 0f881052     	fmla	v18.2s, v2.2s, v8.s[0]
     7bc: 0fa9107f     	fmla	v31.2s, v3.2s, v9.s[1]
     7c0: 0fa81056     	fmla	v22.2s, v2.2s, v8.s[1]
     7c4: 0f89107b     	fmla	v27.2s, v3.2s, v9.s[0]
     7c8: 0f89105a     	fmla	v26.2s, v2.2s, v9.s[0]
     7cc: 0fa81077     	fmla	v23.2s, v3.2s, v8.s[1]
     7d0: 0fa9105e     	fmla	v30.2s, v2.2s, v9.s[1]
     7d4: 0f881073     	fmla	v19.2s, v3.2s, v8.s[0]
     7d8: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     7dc: 9100416b     	add	x11, x11, #0x10
     7e0: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     7e4: 910041ef     	add	x15, x15, #0x10
     7e8: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     7ec: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     7f0: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     7f4: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     7f8: 0c40aa02     	ld1	{ v2.2s, v3.2s }, [x16]
     7fc: 91004210     	add	x16, x16, #0x10
     800: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     804: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     808: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     80c: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     810: 0f881052     	fmla	v18.2s, v2.2s, v8.s[0]
     814: 0fa9107f     	fmla	v31.2s, v3.2s, v9.s[1]
     818: 0fa81056     	fmla	v22.2s, v2.2s, v8.s[1]
     81c: 0f89107b     	fmla	v27.2s, v3.2s, v9.s[0]
     820: 0f89105a     	fmla	v26.2s, v2.2s, v9.s[0]
     824: 0fa81077     	fmla	v23.2s, v3.2s, v8.s[1]
     828: 0fa9105e     	fmla	v30.2s, v2.2s, v9.s[1]
     82c: 0f881073     	fmla	v19.2s, v3.2s, v8.s[0]
     830: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     834: 9100416b     	add	x11, x11, #0x10
     838: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     83c: 910041ef     	add	x15, x15, #0x10
     840: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     844: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     848: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     84c: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     850: 0c40aa02     	ld1	{ v2.2s, v3.2s }, [x16]
     854: 91004210     	add	x16, x16, #0x10
     858: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     85c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     860: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     864: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     868: 0f881052     	fmla	v18.2s, v2.2s, v8.s[0]
     86c: 0fa9107f     	fmla	v31.2s, v3.2s, v9.s[1]
     870: 0fa81056     	fmla	v22.2s, v2.2s, v8.s[1]
     874: 0f89107b     	fmla	v27.2s, v3.2s, v9.s[0]
     878: 0f89105a     	fmla	v26.2s, v2.2s, v9.s[0]
     87c: 0fa81077     	fmla	v23.2s, v3.2s, v8.s[1]
     880: 0fa9105e     	fmla	v30.2s, v2.2s, v9.s[1]
     884: 0f881073     	fmla	v19.2s, v3.2s, v8.s[0]
     888: f1000508     	subs	x8, x8, #0x1
     88c: 54ffe9ec     	b.gt	0x5c8 <ASMNAME+0x5c8>
     890: f2400848     	ands	x8, x2, #0x7
     894: 5400032d     	b.le	0x8f8 <ASMNAME+0x8f8>
     898: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     89c: 9100416b     	add	x11, x11, #0x10
     8a0: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     8a4: 910041ef     	add	x15, x15, #0x10
     8a8: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     8ac: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     8b0: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     8b4: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     8b8: 0c40aa02     	ld1	{ v2.2s, v3.2s }, [x16]
     8bc: 91004210     	add	x16, x16, #0x10
     8c0: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     8c4: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     8c8: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     8cc: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     8d0: 0f881052     	fmla	v18.2s, v2.2s, v8.s[0]
     8d4: 0fa9107f     	fmla	v31.2s, v3.2s, v9.s[1]
     8d8: 0fa81056     	fmla	v22.2s, v2.2s, v8.s[1]
     8dc: 0f89107b     	fmla	v27.2s, v3.2s, v9.s[0]
     8e0: 0f89105a     	fmla	v26.2s, v2.2s, v9.s[0]
     8e4: 0fa81077     	fmla	v23.2s, v3.2s, v8.s[1]
     8e8: 0fa9105e     	fmla	v30.2s, v2.2s, v9.s[1]
     8ec: 0f881073     	fmla	v19.2s, v3.2s, v8.s[0]
     8f0: f1000508     	subs	x8, x8, #0x1
     8f4: 54fffd2c     	b.gt	0x898 <ASMNAME+0x898>
     8f8: aa0c03ed     	mov	x13, x12
     8fc: 0c40a9a0     	ld1	{ v0.2s, v1.2s }, [x13]
     900: 0f8a1200     	fmla	v0.2s, v16.2s, v10.s[0]
     904: 0f8b1221     	fmla	v1.2s, v17.2s, v11.s[0]
     908: 0c00a9a0     	st1	{ v0.2s, v1.2s }, [x13]
     90c: 8b0601ae     	add	x14, x13, x6
     910: 910041ad     	add	x13, x13, #0x10
     914: 0c40a9a2     	ld1	{ v2.2s, v3.2s }, [x13]
     918: 0f8e1242     	fmla	v2.2s, v18.2s, v14.s[0]
     91c: 0f8f1263     	fmla	v3.2s, v19.2s, v15.s[0]
     920: 0c00a9a2     	st1	{ v2.2s, v3.2s }, [x13]
     924: 0c40a9c4     	ld1	{ v4.2s, v5.2s }, [x14]
     928: 0f8a1284     	fmla	v4.2s, v20.2s, v10.s[0]
     92c: 0f8b12a5     	fmla	v5.2s, v21.2s, v11.s[0]
     930: 0c00a9c4     	st1	{ v4.2s, v5.2s }, [x14]
     934: 8b0601cd     	add	x13, x14, x6
     938: 910041ce     	add	x14, x14, #0x10
     93c: 0c40a9c6     	ld1	{ v6.2s, v7.2s }, [x14]
     940: 0f8e12c6     	fmla	v6.2s, v22.2s, v14.s[0]
     944: 0f8f12e7     	fmla	v7.2s, v23.2s, v15.s[0]
     948: 0c00a9c6     	st1	{ v6.2s, v7.2s }, [x14]
     94c: 0c40a9a0     	ld1	{ v0.2s, v1.2s }, [x13]
     950: 0f8a1300     	fmla	v0.2s, v24.2s, v10.s[0]
     954: 0f8b1321     	fmla	v1.2s, v25.2s, v11.s[0]
     958: 0c00a9a0     	st1	{ v0.2s, v1.2s }, [x13]
     95c: 8b0601ae     	add	x14, x13, x6
     960: 910041ad     	add	x13, x13, #0x10
     964: 0c40a9a2     	ld1	{ v2.2s, v3.2s }, [x13]
     968: 0f8e1342     	fmla	v2.2s, v26.2s, v14.s[0]
     96c: 0f8f1363     	fmla	v3.2s, v27.2s, v15.s[0]
     970: 0c00a9a2     	st1	{ v2.2s, v3.2s }, [x13]
     974: 0c40a9c4     	ld1	{ v4.2s, v5.2s }, [x14]
     978: 0f8a1384     	fmla	v4.2s, v28.2s, v10.s[0]
     97c: 0f8b13a5     	fmla	v5.2s, v29.2s, v11.s[0]
     980: 0c00a9c4     	st1	{ v4.2s, v5.2s }, [x14]
     984: 910041ce     	add	x14, x14, #0x10
     988: 0c40a9c6     	ld1	{ v6.2s, v7.2s }, [x14]
     98c: 0f8e13c6     	fmla	v6.2s, v30.2s, v14.s[0]
     990: 0f8f13e7     	fmla	v7.2s, v31.2s, v15.s[0]
     994: 0c00a9c6     	st1	{ v6.2s, v7.2s }, [x14]
     998: 9100818c     	add	x12, x12, #0x20
     99c: d37cec47     	lsl	x7, x2, #4
     9a0: 8b0701ef     	add	x15, x15, x7
     9a4: aa0003e9     	mov	x9, x0
     9a8: f240093f     	tst	x9, #0x7
     9ac: 54002a4d     	b.le	0xef4 <ASMNAME+0xef4>
     9b0: f27e013f     	tst	x9, #0x4
     9b4: 5400126d     	b.le	0xc00 <ASMNAME+0xc00>
     9b8: 1e2703f0     	fmov	s16, wzr
     9bc: 1e204211     	fmov	s17, s16
     9c0: 1e204234     	fmov	s20, s17
     9c4: 1e204215     	fmov	s21, s16
     9c8: 1e204238     	fmov	s24, s17
     9cc: 1e204219     	fmov	s25, s16
     9d0: 1e20423c     	fmov	s28, s17
     9d4: 1e20421d     	fmov	s29, s16
     9d8: aa0403eb     	mov	x11, x4
     9dc: 9343fc48     	asr	x8, x2, #3
     9e0: f100011f     	cmp	x8, #0x0
     9e4: 54000c6d     	b.le	0xb70 <ASMNAME+0xb70>
     9e8: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     9ec: 9100416b     	add	x11, x11, #0x10
     9f0: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     9f4: 910041ef     	add	x15, x15, #0x10
     9f8: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     9fc: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     a00: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     a04: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     a08: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     a0c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     a10: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     a14: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     a18: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     a1c: 9100416b     	add	x11, x11, #0x10
     a20: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     a24: 910041ef     	add	x15, x15, #0x10
     a28: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     a2c: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     a30: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     a34: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     a38: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     a3c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     a40: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     a44: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     a48: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     a4c: 9100416b     	add	x11, x11, #0x10
     a50: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     a54: 910041ef     	add	x15, x15, #0x10
     a58: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     a5c: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     a60: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     a64: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     a68: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     a6c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     a70: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     a74: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     a78: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     a7c: 9100416b     	add	x11, x11, #0x10
     a80: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     a84: 910041ef     	add	x15, x15, #0x10
     a88: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     a8c: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     a90: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     a94: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     a98: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     a9c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     aa0: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     aa4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     aa8: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     aac: 9100416b     	add	x11, x11, #0x10
     ab0: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     ab4: 910041ef     	add	x15, x15, #0x10
     ab8: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     abc: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     ac0: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     ac4: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     ac8: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     acc: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     ad0: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     ad4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     ad8: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     adc: 9100416b     	add	x11, x11, #0x10
     ae0: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     ae4: 910041ef     	add	x15, x15, #0x10
     ae8: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     aec: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     af0: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     af4: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     af8: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     afc: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     b00: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     b04: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     b08: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     b0c: 9100416b     	add	x11, x11, #0x10
     b10: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     b14: 910041ef     	add	x15, x15, #0x10
     b18: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     b1c: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     b20: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     b24: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     b28: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     b2c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     b30: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     b34: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     b38: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     b3c: 9100416b     	add	x11, x11, #0x10
     b40: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     b44: 910041ef     	add	x15, x15, #0x10
     b48: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     b4c: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     b50: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     b54: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     b58: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     b5c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     b60: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     b64: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     b68: f1000508     	subs	x8, x8, #0x1
     b6c: 54fff3ec     	b.gt	0x9e8 <ASMNAME+0x9e8>
     b70: f2400848     	ands	x8, x2, #0x7
     b74: 540001ed     	b.le	0xbb0 <ASMNAME+0xbb0>
     b78: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     b7c: 9100416b     	add	x11, x11, #0x10
     b80: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     b84: 910041ef     	add	x15, x15, #0x10
     b88: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     b8c: 0fa9103d     	fmla	v29.2s, v1.2s, v9.s[1]
     b90: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     b94: 0f891039     	fmla	v25.2s, v1.2s, v9.s[0]
     b98: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     b9c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     ba0: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     ba4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     ba8: f1000508     	subs	x8, x8, #0x1
     bac: 54fffe6c     	b.gt	0xb78 <ASMNAME+0xb78>
     bb0: 0c40a988     	ld1	{ v8.2s, v9.2s }, [x12]
     bb4: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
     bb8: 0f8b1229     	fmla	v9.2s, v17.2s, v11.s[0]
     bbc: 0c00a988     	st1	{ v8.2s, v9.2s }, [x12]
     bc0: 8b06018d     	add	x13, x12, x6
     bc4: 0c40a9ac     	ld1	{ v12.2s, v13.2s }, [x13]
     bc8: 0f8e128c     	fmla	v12.2s, v20.2s, v14.s[0]
     bcc: 0f8f12ad     	fmla	v13.2s, v21.2s, v15.s[0]
     bd0: 0c00a9ac     	st1	{ v12.2s, v13.2s }, [x13]
     bd4: 8b0601ae     	add	x14, x13, x6
     bd8: 0c40a9c8     	ld1	{ v8.2s, v9.2s }, [x14]
     bdc: 0f8a1308     	fmla	v8.2s, v24.2s, v10.s[0]
     be0: 0f8b1329     	fmla	v9.2s, v25.2s, v11.s[0]
     be4: 0c00a9c8     	st1	{ v8.2s, v9.2s }, [x14]
     be8: 8b0601cd     	add	x13, x14, x6
     bec: 0c40a9ac     	ld1	{ v12.2s, v13.2s }, [x13]
     bf0: 0f8e138c     	fmla	v12.2s, v28.2s, v14.s[0]
     bf4: 0f8f13ad     	fmla	v13.2s, v29.2s, v15.s[0]
     bf8: 0c00a9ac     	st1	{ v12.2s, v13.2s }, [x13]
     bfc: 9100418c     	add	x12, x12, #0x10
     c00: aa0003e9     	mov	x9, x0
     c04: f240053f     	tst	x9, #0x3
     c08: 5400176d     	b.le	0xef4 <ASMNAME+0xef4>
     c0c: f27f013f     	tst	x9, #0x2
     c10: 54000ced     	b.le	0xdac <ASMNAME+0xdac>
     c14: 1e2703f0     	fmov	s16, wzr
     c18: 1e204214     	fmov	s20, s16
     c1c: 1e204298     	fmov	s24, s20
     c20: 1e20421c     	fmov	s28, s16
     c24: aa0403eb     	mov	x11, x4
     c28: 9343fc48     	asr	x8, x2, #3
     c2c: f100011f     	cmp	x8, #0x0
     c30: 5400086d     	b.le	0xd3c <ASMNAME+0xd3c>
     c34: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     c38: 9100416b     	add	x11, x11, #0x10
     c3c: 0c4079e0     	ld1	{ v0.2s }, [x15]
     c40: 910021ef     	add	x15, x15, #0x8
     c44: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     c48: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     c4c: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     c50: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     c54: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     c58: 9100416b     	add	x11, x11, #0x10
     c5c: 0c4079e0     	ld1	{ v0.2s }, [x15]
     c60: 910021ef     	add	x15, x15, #0x8
     c64: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     c68: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     c6c: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     c70: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     c74: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     c78: 9100416b     	add	x11, x11, #0x10
     c7c: 0c4079e0     	ld1	{ v0.2s }, [x15]
     c80: 910021ef     	add	x15, x15, #0x8
     c84: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     c88: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     c8c: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     c90: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     c94: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     c98: 9100416b     	add	x11, x11, #0x10
     c9c: 0c4079e0     	ld1	{ v0.2s }, [x15]
     ca0: 910021ef     	add	x15, x15, #0x8
     ca4: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     ca8: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     cac: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     cb0: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     cb4: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     cb8: 9100416b     	add	x11, x11, #0x10
     cbc: 0c4079e0     	ld1	{ v0.2s }, [x15]
     cc0: 910021ef     	add	x15, x15, #0x8
     cc4: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     cc8: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     ccc: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     cd0: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     cd4: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     cd8: 9100416b     	add	x11, x11, #0x10
     cdc: 0c4079e0     	ld1	{ v0.2s }, [x15]
     ce0: 910021ef     	add	x15, x15, #0x8
     ce4: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     ce8: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     cec: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     cf0: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     cf4: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     cf8: 9100416b     	add	x11, x11, #0x10
     cfc: 0c4079e0     	ld1	{ v0.2s }, [x15]
     d00: 910021ef     	add	x15, x15, #0x8
     d04: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     d08: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     d0c: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     d10: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     d14: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     d18: 9100416b     	add	x11, x11, #0x10
     d1c: 0c4079e0     	ld1	{ v0.2s }, [x15]
     d20: 910021ef     	add	x15, x15, #0x8
     d24: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     d28: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     d2c: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     d30: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     d34: f1000508     	subs	x8, x8, #0x1
     d38: 54fff7ec     	b.gt	0xc34 <ASMNAME+0xc34>
     d3c: f2400848     	ands	x8, x2, #0x7
     d40: 5400016d     	b.le	0xd6c <ASMNAME+0xd6c>
     d44: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     d48: 9100416b     	add	x11, x11, #0x10
     d4c: 0c4079e0     	ld1	{ v0.2s }, [x15]
     d50: 910021ef     	add	x15, x15, #0x8
     d54: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     d58: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     d5c: 0f891018     	fmla	v24.2s, v0.2s, v9.s[0]
     d60: 0fa9101c     	fmla	v28.2s, v0.2s, v9.s[1]
     d64: f1000508     	subs	x8, x8, #0x1
     d68: 54fffeec     	b.gt	0xd44 <ASMNAME+0xd44>
     d6c: 0c407988     	ld1	{ v8.2s }, [x12]
     d70: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
     d74: 0c007988     	st1	{ v8.2s }, [x12]
     d78: 8b06018d     	add	x13, x12, x6
     d7c: 0c4079ac     	ld1	{ v12.2s }, [x13]
     d80: 0f8b128c     	fmla	v12.2s, v20.2s, v11.s[0]
     d84: 0c0079ac     	st1	{ v12.2s }, [x13]
     d88: 8b0601ae     	add	x14, x13, x6
     d8c: 0c4079c8     	ld1	{ v8.2s }, [x14]
     d90: 0f8e1308     	fmla	v8.2s, v24.2s, v14.s[0]
     d94: 0c0079c8     	st1	{ v8.2s }, [x14]
     d98: 8b0601cd     	add	x13, x14, x6
     d9c: 0c4079ac     	ld1	{ v12.2s }, [x13]
     da0: 0f8f138c     	fmla	v12.2s, v28.2s, v15.s[0]
     da4: 0c0079ac     	st1	{ v12.2s }, [x13]
     da8: 9100218c     	add	x12, x12, #0x8
     dac: f240013f     	tst	x9, #0x1
     db0: 54000a2d     	b.le	0xef4 <ASMNAME+0xef4>
     db4: 1e2703f0     	fmov	s16, wzr
     db8: 1e204214     	fmov	s20, s16
     dbc: aa0403eb     	mov	x11, x4
     dc0: 9343fc48     	asr	x8, x2, #3
     dc4: f100011f     	cmp	x8, #0x0
     dc8: 5400066d     	b.le	0xe94 <ASMNAME+0xe94>
     dcc: bd4001e0     	ldr	s0, [x15]
     dd0: 910011ef     	add	x15, x15, #0x4
     dd4: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     dd8: 9100416b     	add	x11, x11, #0x10
     ddc: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
     de0: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
     de4: bd4001e0     	ldr	s0, [x15]
     de8: 910011ef     	add	x15, x15, #0x4
     dec: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     df0: 9100416b     	add	x11, x11, #0x10
     df4: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
     df8: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
     dfc: bd4001e0     	ldr	s0, [x15]
     e00: 910011ef     	add	x15, x15, #0x4
     e04: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     e08: 9100416b     	add	x11, x11, #0x10
     e0c: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
     e10: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
     e14: bd4001e0     	ldr	s0, [x15]
     e18: 910011ef     	add	x15, x15, #0x4
     e1c: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     e20: 9100416b     	add	x11, x11, #0x10
     e24: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
     e28: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
     e2c: bd4001e0     	ldr	s0, [x15]
     e30: 910011ef     	add	x15, x15, #0x4
     e34: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     e38: 9100416b     	add	x11, x11, #0x10
     e3c: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
     e40: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
     e44: bd4001e0     	ldr	s0, [x15]
     e48: 910011ef     	add	x15, x15, #0x4
     e4c: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     e50: 9100416b     	add	x11, x11, #0x10
     e54: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
     e58: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
     e5c: bd4001e0     	ldr	s0, [x15]
     e60: 910011ef     	add	x15, x15, #0x4
     e64: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     e68: 9100416b     	add	x11, x11, #0x10
     e6c: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
     e70: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
     e74: bd4001e0     	ldr	s0, [x15]
     e78: 910011ef     	add	x15, x15, #0x4
     e7c: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     e80: 9100416b     	add	x11, x11, #0x10
     e84: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
     e88: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
     e8c: f1000508     	subs	x8, x8, #0x1
     e90: 54fff9ec     	b.gt	0xdcc <ASMNAME+0xdcc>
     e94: f2400848     	ands	x8, x2, #0x7
     e98: 5400012d     	b.le	0xebc <ASMNAME+0xebc>
     e9c: bd4001e0     	ldr	s0, [x15]
     ea0: 910011ef     	add	x15, x15, #0x4
     ea4: 0c40a968     	ld1	{ v8.2s, v9.2s }, [x11]
     ea8: 9100416b     	add	x11, x11, #0x10
     eac: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
     eb0: 0f801134     	fmla	v20.2s, v9.2s, v0.s[0]
     eb4: f1000508     	subs	x8, x8, #0x1
     eb8: 54ffff2c     	b.gt	0xe9c <ASMNAME+0xe9c>
     ebc: 8b06018d     	add	x13, x12, x6
     ec0: 0d408188     	ld1	{ v8.s }[0], [x12]
     ec4: 0d4091a8     	ld1	{ v8.s }[1], [x13]
     ec8: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
     ecc: 0d008188     	st1	{ v8.s }[0], [x12]
     ed0: 0d0091a8     	st1	{ v8.s }[1], [x13]
     ed4: 8b0601ae     	add	x14, x13, x6
     ed8: 8b0601cd     	add	x13, x14, x6
     edc: 0d4081cc     	ld1	{ v12.s }[0], [x14]
     ee0: 0d4091ac     	ld1	{ v12.s }[1], [x13]
     ee4: 0f8b128c     	fmla	v12.2s, v20.2s, v11.s[0]
     ee8: 0d0081cc     	st1	{ v12.s }[0], [x14]
     eec: 0d0091ac     	st1	{ v12.s }[1], [x13]
     ef0: 9100118c     	add	x12, x12, #0x4
     ef4: d37cec47     	lsl	x7, x2, #4
     ef8: 8b070084     	add	x4, x4, x7
     efc: f100054a     	subs	x10, x10, #0x1
     f00: 54ff8acc     	b.gt	0x58 <ASMNAME+0x58>
     f04: aa0103ea     	mov	x10, x1
     f08: f240055f     	tst	x10, #0x3
     f0c: 54003aed     	b.le	0x1668 <ASMNAME+0x1668>
     f10: f27f015f     	tst	x10, #0x2
     f14: 54001fcd     	b.le	0x130c <ASMNAME+0x130c>
     f18: aa0503ec     	mov	x12, x5
     f1c: 8b0604a5     	add	x5, x5, x6, lsl #1
     f20: aa0303ef     	mov	x15, x3
     f24: aa0003e9     	mov	x9, x0
     f28: 9342fd29     	asr	x9, x9, #2
     f2c: f100013f     	cmp	x9, #0x0
     f30: 54000ccd     	b.le	0x10c8 <ASMNAME+0x10c8>
     f34: 1e2703f0     	fmov	s16, wzr
     f38: 1e204211     	fmov	s17, s16
     f3c: 1e204234     	fmov	s20, s17
     f40: 1e204215     	fmov	s21, s16
     f44: aa0403eb     	mov	x11, x4
     f48: 9343fc48     	asr	x8, x2, #3
     f4c: f100011f     	cmp	x8, #0x0
     f50: 540008cd     	b.le	0x1068 <ASMNAME+0x1068>
     f54: d503201f     	nop
     f58: d503201f     	nop
     f5c: d503201f     	nop
     f60: 0c407968     	ld1	{ v8.2s }, [x11]
     f64: 9100216b     	add	x11, x11, #0x8
     f68: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     f6c: 910041ef     	add	x15, x15, #0x10
     f70: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     f74: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     f78: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     f7c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     f80: 0c407968     	ld1	{ v8.2s }, [x11]
     f84: 9100216b     	add	x11, x11, #0x8
     f88: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     f8c: 910041ef     	add	x15, x15, #0x10
     f90: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     f94: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     f98: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     f9c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     fa0: 0c407968     	ld1	{ v8.2s }, [x11]
     fa4: 9100216b     	add	x11, x11, #0x8
     fa8: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     fac: 910041ef     	add	x15, x15, #0x10
     fb0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     fb4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     fb8: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     fbc: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     fc0: 0c407968     	ld1	{ v8.2s }, [x11]
     fc4: 9100216b     	add	x11, x11, #0x8
     fc8: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     fcc: 910041ef     	add	x15, x15, #0x10
     fd0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     fd4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     fd8: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     fdc: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
     fe0: 0c407968     	ld1	{ v8.2s }, [x11]
     fe4: 9100216b     	add	x11, x11, #0x8
     fe8: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
     fec: 910041ef     	add	x15, x15, #0x10
     ff0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
     ff4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
     ff8: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
     ffc: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    1000: 0c407968     	ld1	{ v8.2s }, [x11]
    1004: 9100216b     	add	x11, x11, #0x8
    1008: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    100c: 910041ef     	add	x15, x15, #0x10
    1010: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1014: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1018: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    101c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    1020: 0c407968     	ld1	{ v8.2s }, [x11]
    1024: 9100216b     	add	x11, x11, #0x8
    1028: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    102c: 910041ef     	add	x15, x15, #0x10
    1030: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1034: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1038: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    103c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    1040: 0c407968     	ld1	{ v8.2s }, [x11]
    1044: 9100216b     	add	x11, x11, #0x8
    1048: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    104c: 910041ef     	add	x15, x15, #0x10
    1050: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1054: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1058: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    105c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    1060: f1000508     	subs	x8, x8, #0x1
    1064: 54fff7ec     	b.gt	0xf60 <ASMNAME+0xf60>
    1068: f2400848     	ands	x8, x2, #0x7
    106c: 5400016d     	b.le	0x1098 <ASMNAME+0x1098>
    1070: 0c407968     	ld1	{ v8.2s }, [x11]
    1074: 9100216b     	add	x11, x11, #0x8
    1078: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    107c: 910041ef     	add	x15, x15, #0x10
    1080: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1084: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1088: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    108c: 0fa81035     	fmla	v21.2s, v1.2s, v8.s[1]
    1090: f1000508     	subs	x8, x8, #0x1
    1094: 54fffeec     	b.gt	0x1070 <ASMNAME+0x1070>
    1098: 0c40a988     	ld1	{ v8.2s, v9.2s }, [x12]
    109c: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
    10a0: 0f8b1229     	fmla	v9.2s, v17.2s, v11.s[0]
    10a4: 0c00a988     	st1	{ v8.2s, v9.2s }, [x12]
    10a8: 8b06018d     	add	x13, x12, x6
    10ac: 0c40a9ac     	ld1	{ v12.2s, v13.2s }, [x13]
    10b0: 0f8e128c     	fmla	v12.2s, v20.2s, v14.s[0]
    10b4: 0f8f12ad     	fmla	v13.2s, v21.2s, v15.s[0]
    10b8: 0c00a9ac     	st1	{ v12.2s, v13.2s }, [x13]
    10bc: 9100418c     	add	x12, x12, #0x10
    10c0: f1000529     	subs	x9, x9, #0x1
    10c4: 54fff38c     	b.gt	0xf34 <ASMNAME+0xf34>
    10c8: aa0003e9     	mov	x9, x0
    10cc: f240053f     	tst	x9, #0x3
    10d0: 540011cd     	b.le	0x1308 <ASMNAME+0x1308>
    10d4: f27f013f     	tst	x9, #0x2
    10d8: 5400096d     	b.le	0x1204 <ASMNAME+0x1204>
    10dc: 1e2703f0     	fmov	s16, wzr
    10e0: 1e204214     	fmov	s20, s16
    10e4: aa0403eb     	mov	x11, x4
    10e8: 9343fc48     	asr	x8, x2, #3
    10ec: f100011f     	cmp	x8, #0x0
    10f0: 5400066d     	b.le	0x11bc <ASMNAME+0x11bc>
    10f4: 0c407968     	ld1	{ v8.2s }, [x11]
    10f8: 9100216b     	add	x11, x11, #0x8
    10fc: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1100: 910021ef     	add	x15, x15, #0x8
    1104: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1108: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    110c: 0c407968     	ld1	{ v8.2s }, [x11]
    1110: 9100216b     	add	x11, x11, #0x8
    1114: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1118: 910021ef     	add	x15, x15, #0x8
    111c: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1120: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1124: 0c407968     	ld1	{ v8.2s }, [x11]
    1128: 9100216b     	add	x11, x11, #0x8
    112c: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1130: 910021ef     	add	x15, x15, #0x8
    1134: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1138: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    113c: 0c407968     	ld1	{ v8.2s }, [x11]
    1140: 9100216b     	add	x11, x11, #0x8
    1144: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1148: 910021ef     	add	x15, x15, #0x8
    114c: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1150: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1154: 0c407968     	ld1	{ v8.2s }, [x11]
    1158: 9100216b     	add	x11, x11, #0x8
    115c: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1160: 910021ef     	add	x15, x15, #0x8
    1164: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1168: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    116c: 0c407968     	ld1	{ v8.2s }, [x11]
    1170: 9100216b     	add	x11, x11, #0x8
    1174: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1178: 910021ef     	add	x15, x15, #0x8
    117c: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1180: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    1184: 0c407968     	ld1	{ v8.2s }, [x11]
    1188: 9100216b     	add	x11, x11, #0x8
    118c: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1190: 910021ef     	add	x15, x15, #0x8
    1194: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1198: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    119c: 0c407968     	ld1	{ v8.2s }, [x11]
    11a0: 9100216b     	add	x11, x11, #0x8
    11a4: 0c4079e0     	ld1	{ v0.2s }, [x15]
    11a8: 910021ef     	add	x15, x15, #0x8
    11ac: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    11b0: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    11b4: f1000508     	subs	x8, x8, #0x1
    11b8: 54fff9ec     	b.gt	0x10f4 <ASMNAME+0x10f4>
    11bc: f2400848     	ands	x8, x2, #0x7
    11c0: 5400012d     	b.le	0x11e4 <ASMNAME+0x11e4>
    11c4: 0c407968     	ld1	{ v8.2s }, [x11]
    11c8: 9100216b     	add	x11, x11, #0x8
    11cc: 0c4079e0     	ld1	{ v0.2s }, [x15]
    11d0: 910021ef     	add	x15, x15, #0x8
    11d4: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    11d8: 0fa81014     	fmla	v20.2s, v0.2s, v8.s[1]
    11dc: f1000508     	subs	x8, x8, #0x1
    11e0: 54ffff2c     	b.gt	0x11c4 <ASMNAME+0x11c4>
    11e4: 0c407988     	ld1	{ v8.2s }, [x12]
    11e8: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
    11ec: 0c007988     	st1	{ v8.2s }, [x12]
    11f0: 8b06018d     	add	x13, x12, x6
    11f4: 0c4079ac     	ld1	{ v12.2s }, [x13]
    11f8: 0f8b128c     	fmla	v12.2s, v20.2s, v11.s[0]
    11fc: 0c0079ac     	st1	{ v12.2s }, [x13]
    1200: 9100218c     	add	x12, x12, #0x8
    1204: f240013f     	tst	x9, #0x1
    1208: 5400080d     	b.le	0x1308 <ASMNAME+0x1308>
    120c: 1e2703f0     	fmov	s16, wzr
    1210: aa0403eb     	mov	x11, x4
    1214: 9343fc48     	asr	x8, x2, #3
    1218: f100011f     	cmp	x8, #0x0
    121c: 5400056d     	b.le	0x12c8 <ASMNAME+0x12c8>
    1220: 0c407968     	ld1	{ v8.2s }, [x11]
    1224: 9100216b     	add	x11, x11, #0x8
    1228: bd4001e0     	ldr	s0, [x15]
    122c: 910011ef     	add	x15, x15, #0x4
    1230: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1234: 0c407968     	ld1	{ v8.2s }, [x11]
    1238: 9100216b     	add	x11, x11, #0x8
    123c: bd4001e0     	ldr	s0, [x15]
    1240: 910011ef     	add	x15, x15, #0x4
    1244: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1248: 0c407968     	ld1	{ v8.2s }, [x11]
    124c: 9100216b     	add	x11, x11, #0x8
    1250: bd4001e0     	ldr	s0, [x15]
    1254: 910011ef     	add	x15, x15, #0x4
    1258: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    125c: 0c407968     	ld1	{ v8.2s }, [x11]
    1260: 9100216b     	add	x11, x11, #0x8
    1264: bd4001e0     	ldr	s0, [x15]
    1268: 910011ef     	add	x15, x15, #0x4
    126c: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1270: 0c407968     	ld1	{ v8.2s }, [x11]
    1274: 9100216b     	add	x11, x11, #0x8
    1278: bd4001e0     	ldr	s0, [x15]
    127c: 910011ef     	add	x15, x15, #0x4
    1280: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1284: 0c407968     	ld1	{ v8.2s }, [x11]
    1288: 9100216b     	add	x11, x11, #0x8
    128c: bd4001e0     	ldr	s0, [x15]
    1290: 910011ef     	add	x15, x15, #0x4
    1294: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    1298: 0c407968     	ld1	{ v8.2s }, [x11]
    129c: 9100216b     	add	x11, x11, #0x8
    12a0: bd4001e0     	ldr	s0, [x15]
    12a4: 910011ef     	add	x15, x15, #0x4
    12a8: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    12ac: 0c407968     	ld1	{ v8.2s }, [x11]
    12b0: 9100216b     	add	x11, x11, #0x8
    12b4: bd4001e0     	ldr	s0, [x15]
    12b8: 910011ef     	add	x15, x15, #0x4
    12bc: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    12c0: f1000508     	subs	x8, x8, #0x1
    12c4: 54fffaec     	b.gt	0x1220 <ASMNAME+0x1220>
    12c8: f2400848     	ands	x8, x2, #0x7
    12cc: 5400010d     	b.le	0x12ec <ASMNAME+0x12ec>
    12d0: 0c407968     	ld1	{ v8.2s }, [x11]
    12d4: 9100216b     	add	x11, x11, #0x8
    12d8: bd4001e0     	ldr	s0, [x15]
    12dc: 910011ef     	add	x15, x15, #0x4
    12e0: 0f801110     	fmla	v16.2s, v8.2s, v0.s[0]
    12e4: f1000508     	subs	x8, x8, #0x1
    12e8: 54ffff4c     	b.gt	0x12d0 <ASMNAME+0x12d0>
    12ec: 8b06018d     	add	x13, x12, x6
    12f0: 0d408188     	ld1	{ v8.s }[0], [x12]
    12f4: 0d4091a8     	ld1	{ v8.s }[1], [x13]
    12f8: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
    12fc: 0d008188     	st1	{ v8.s }[0], [x12]
    1300: 0d0091a8     	st1	{ v8.s }[1], [x13]
    1304: 9100118c     	add	x12, x12, #0x4
    1308: 8b020c84     	add	x4, x4, x2, lsl #3
    130c: aa0103ea     	mov	x10, x1
    1310: f240015f     	tst	x10, #0x1
    1314: 54001aad     	b.le	0x1668 <ASMNAME+0x1668>
    1318: aa0503ec     	mov	x12, x5
    131c: 8b0600a5     	add	x5, x5, x6
    1320: aa0303ef     	mov	x15, x3
    1324: aa0003e9     	mov	x9, x0
    1328: 9342fd29     	asr	x9, x9, #2
    132c: f100013f     	cmp	x9, #0x0
    1330: 540009ed     	b.le	0x146c <ASMNAME+0x146c>
    1334: 1e2703f0     	fmov	s16, wzr
    1338: 1e204211     	fmov	s17, s16
    133c: aa0403eb     	mov	x11, x4
    1340: 9343fc48     	asr	x8, x2, #3
    1344: f100011f     	cmp	x8, #0x0
    1348: 5400070d     	b.le	0x1428 <ASMNAME+0x1428>
    134c: d503201f     	nop
    1350: d503201f     	nop
    1354: d503201f     	nop
    1358: d503201f     	nop
    135c: d503201f     	nop
    1360: bd400168     	ldr	s8, [x11]
    1364: 9100116b     	add	x11, x11, #0x4
    1368: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    136c: 910041ef     	add	x15, x15, #0x10
    1370: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1374: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1378: bd400168     	ldr	s8, [x11]
    137c: 9100116b     	add	x11, x11, #0x4
    1380: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    1384: 910041ef     	add	x15, x15, #0x10
    1388: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    138c: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1390: bd400168     	ldr	s8, [x11]
    1394: 9100116b     	add	x11, x11, #0x4
    1398: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    139c: 910041ef     	add	x15, x15, #0x10
    13a0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    13a4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    13a8: bd400168     	ldr	s8, [x11]
    13ac: 9100116b     	add	x11, x11, #0x4
    13b0: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    13b4: 910041ef     	add	x15, x15, #0x10
    13b8: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    13bc: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    13c0: bd400168     	ldr	s8, [x11]
    13c4: 9100116b     	add	x11, x11, #0x4
    13c8: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    13cc: 910041ef     	add	x15, x15, #0x10
    13d0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    13d4: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    13d8: bd400168     	ldr	s8, [x11]
    13dc: 9100116b     	add	x11, x11, #0x4
    13e0: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    13e4: 910041ef     	add	x15, x15, #0x10
    13e8: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    13ec: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    13f0: bd400168     	ldr	s8, [x11]
    13f4: 9100116b     	add	x11, x11, #0x4
    13f8: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    13fc: 910041ef     	add	x15, x15, #0x10
    1400: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1404: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1408: bd400168     	ldr	s8, [x11]
    140c: 9100116b     	add	x11, x11, #0x4
    1410: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    1414: 910041ef     	add	x15, x15, #0x10
    1418: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    141c: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1420: f1000508     	subs	x8, x8, #0x1
    1424: 54fff9ec     	b.gt	0x1360 <ASMNAME+0x1360>
    1428: f2400848     	ands	x8, x2, #0x7
    142c: 5400012d     	b.le	0x1450 <ASMNAME+0x1450>
    1430: bd400168     	ldr	s8, [x11]
    1434: 9100116b     	add	x11, x11, #0x4
    1438: 0c40a9e0     	ld1	{ v0.2s, v1.2s }, [x15]
    143c: 910041ef     	add	x15, x15, #0x10
    1440: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1444: 0f881031     	fmla	v17.2s, v1.2s, v8.s[0]
    1448: f1000508     	subs	x8, x8, #0x1
    144c: 54ffff2c     	b.gt	0x1430 <ASMNAME+0x1430>
    1450: 0c40a988     	ld1	{ v8.2s, v9.2s }, [x12]
    1454: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
    1458: 0f8b1229     	fmla	v9.2s, v17.2s, v11.s[0]
    145c: 0c00a988     	st1	{ v8.2s, v9.2s }, [x12]
    1460: 9100418c     	add	x12, x12, #0x10
    1464: f1000529     	subs	x9, x9, #0x1
    1468: 54fff66c     	b.gt	0x1334 <ASMNAME+0x1334>
    146c: aa0003e9     	mov	x9, x0
    1470: f240053f     	tst	x9, #0x3
    1474: 54000fad     	b.le	0x1668 <ASMNAME+0x1668>
    1478: f27f013f     	tst	x9, #0x2
    147c: 540007ad     	b.le	0x1570 <ASMNAME+0x1570>
    1480: 1e2703f0     	fmov	s16, wzr
    1484: aa0403eb     	mov	x11, x4
    1488: 9343fc48     	asr	x8, x2, #3
    148c: f100011f     	cmp	x8, #0x0
    1490: 5400056d     	b.le	0x153c <ASMNAME+0x153c>
    1494: bd400168     	ldr	s8, [x11]
    1498: 9100116b     	add	x11, x11, #0x4
    149c: 0c4079e0     	ld1	{ v0.2s }, [x15]
    14a0: 910021ef     	add	x15, x15, #0x8
    14a4: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    14a8: bd400168     	ldr	s8, [x11]
    14ac: 9100116b     	add	x11, x11, #0x4
    14b0: 0c4079e0     	ld1	{ v0.2s }, [x15]
    14b4: 910021ef     	add	x15, x15, #0x8
    14b8: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    14bc: bd400168     	ldr	s8, [x11]
    14c0: 9100116b     	add	x11, x11, #0x4
    14c4: 0c4079e0     	ld1	{ v0.2s }, [x15]
    14c8: 910021ef     	add	x15, x15, #0x8
    14cc: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    14d0: bd400168     	ldr	s8, [x11]
    14d4: 9100116b     	add	x11, x11, #0x4
    14d8: 0c4079e0     	ld1	{ v0.2s }, [x15]
    14dc: 910021ef     	add	x15, x15, #0x8
    14e0: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    14e4: bd400168     	ldr	s8, [x11]
    14e8: 9100116b     	add	x11, x11, #0x4
    14ec: 0c4079e0     	ld1	{ v0.2s }, [x15]
    14f0: 910021ef     	add	x15, x15, #0x8
    14f4: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    14f8: bd400168     	ldr	s8, [x11]
    14fc: 9100116b     	add	x11, x11, #0x4
    1500: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1504: 910021ef     	add	x15, x15, #0x8
    1508: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    150c: bd400168     	ldr	s8, [x11]
    1510: 9100116b     	add	x11, x11, #0x4
    1514: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1518: 910021ef     	add	x15, x15, #0x8
    151c: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1520: bd400168     	ldr	s8, [x11]
    1524: 9100116b     	add	x11, x11, #0x4
    1528: 0c4079e0     	ld1	{ v0.2s }, [x15]
    152c: 910021ef     	add	x15, x15, #0x8
    1530: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1534: f1000508     	subs	x8, x8, #0x1
    1538: 54fffaec     	b.gt	0x1494 <ASMNAME+0x1494>
    153c: f2400848     	ands	x8, x2, #0x7
    1540: 5400010d     	b.le	0x1560 <ASMNAME+0x1560>
    1544: bd400168     	ldr	s8, [x11]
    1548: 9100116b     	add	x11, x11, #0x4
    154c: 0c4079e0     	ld1	{ v0.2s }, [x15]
    1550: 910021ef     	add	x15, x15, #0x8
    1554: 0f881010     	fmla	v16.2s, v0.2s, v8.s[0]
    1558: f1000508     	subs	x8, x8, #0x1
    155c: 54ffff4c     	b.gt	0x1544 <ASMNAME+0x1544>
    1560: 0c407988     	ld1	{ v8.2s }, [x12]
    1564: 0f8a1208     	fmla	v8.2s, v16.2s, v10.s[0]
    1568: 0c007988     	st1	{ v8.2s }, [x12]
    156c: 9100218c     	add	x12, x12, #0x8
    1570: f240013f     	tst	x9, #0x1
    1574: 540007ad     	b.le	0x1668 <ASMNAME+0x1668>
    1578: 1e2703f0     	fmov	s16, wzr
    157c: aa0403eb     	mov	x11, x4
    1580: 9343fc48     	asr	x8, x2, #3
    1584: f100011f     	cmp	x8, #0x0
    1588: 5400056d     	b.le	0x1634 <ASMNAME+0x1634>
    158c: bd400168     	ldr	s8, [x11]
    1590: 9100116b     	add	x11, x11, #0x4
    1594: bd4001e0     	ldr	s0, [x15]
    1598: 910011ef     	add	x15, x15, #0x4
    159c: 1f084010     	fmadd	s16, s0, s8, s16
    15a0: bd400168     	ldr	s8, [x11]
    15a4: 9100116b     	add	x11, x11, #0x4
    15a8: bd4001e0     	ldr	s0, [x15]
    15ac: 910011ef     	add	x15, x15, #0x4
    15b0: 1f084010     	fmadd	s16, s0, s8, s16
    15b4: bd400168     	ldr	s8, [x11]
    15b8: 9100116b     	add	x11, x11, #0x4
    15bc: bd4001e0     	ldr	s0, [x15]
    15c0: 910011ef     	add	x15, x15, #0x4
    15c4: 1f084010     	fmadd	s16, s0, s8, s16
    15c8: bd400168     	ldr	s8, [x11]
    15cc: 9100116b     	add	x11, x11, #0x4
    15d0: bd4001e0     	ldr	s0, [x15]
    15d4: 910011ef     	add	x15, x15, #0x4
    15d8: 1f084010     	fmadd	s16, s0, s8, s16
    15dc: bd400168     	ldr	s8, [x11]
    15e0: 9100116b     	add	x11, x11, #0x4
    15e4: bd4001e0     	ldr	s0, [x15]
    15e8: 910011ef     	add	x15, x15, #0x4
    15ec: 1f084010     	fmadd	s16, s0, s8, s16
    15f0: bd400168     	ldr	s8, [x11]
    15f4: 9100116b     	add	x11, x11, #0x4
    15f8: bd4001e0     	ldr	s0, [x15]
    15fc: 910011ef     	add	x15, x15, #0x4
    1600: 1f084010     	fmadd	s16, s0, s8, s16
    1604: bd400168     	ldr	s8, [x11]
    1608: 9100116b     	add	x11, x11, #0x4
    160c: bd4001e0     	ldr	s0, [x15]
    1610: 910011ef     	add	x15, x15, #0x4
    1614: 1f084010     	fmadd	s16, s0, s8, s16
    1618: bd400168     	ldr	s8, [x11]
    161c: 9100116b     	add	x11, x11, #0x4
    1620: bd4001e0     	ldr	s0, [x15]
    1624: 910011ef     	add	x15, x15, #0x4
    1628: 1f084010     	fmadd	s16, s0, s8, s16
    162c: f1000508     	subs	x8, x8, #0x1
    1630: 54fffaec     	b.gt	0x158c <ASMNAME+0x158c>
    1634: f2400848     	ands	x8, x2, #0x7
    1638: 5400010d     	b.le	0x1658 <ASMNAME+0x1658>
    163c: bd400168     	ldr	s8, [x11]
    1640: 9100116b     	add	x11, x11, #0x4
    1644: bd4001e0     	ldr	s0, [x15]
    1648: 910011ef     	add	x15, x15, #0x4
    164c: 1f084010     	fmadd	s16, s0, s8, s16
    1650: f1000508     	subs	x8, x8, #0x1
    1654: 54ffff4c     	b.gt	0x163c <ASMNAME+0x163c>
    1658: bd400188     	ldr	s8, [x12]
    165c: 1f0a2208     	fmadd	s8, s16, s10, s8
    1660: bd000188     	str	s8, [x12]
    1664: 9100118c     	add	x12, x12, #0x4
    1668: d2800000     	mov	x0, #0x0                // =0
    166c: 6d4027e8     	ldp	d8, d9, [sp]
    1670: 6d412fea     	ldp	d10, d11, [sp, #0x10]
    1674: 6d4237ec     	ldp	d12, d13, [sp, #0x20]
    1678: 6d433fee     	ldp	d14, d15, [sp, #0x30]
    167c: 6d4447f0     	ldp	d16, d17, [sp, #0x40]
    1680: a9454ff2     	ldp	x18, x19, [sp, #0x50]
    1684: a94657f4     	ldp	x20, x21, [sp, #0x60]
    1688: a9475ff6     	ldp	x22, x23, [sp, #0x70]
    168c: a94867f8     	ldp	x24, x25, [sp, #0x80]
    1690: a9496ffa     	ldp	x26, x27, [sp, #0x90]
    1694: f94053fc     	ldr	x28, [sp, #0xa0]
    1698: 9102c3ff     	add	sp, sp, #0xb0
    169c: d65f03c0     	ret
