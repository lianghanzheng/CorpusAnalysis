
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive_openblas_fallback>:
       0: f100041f     	cmp	x0, #0x1
       4: 5400270b     	b.lt	0x4e4 <sgemm_full_naive_openblas_fallback+0x4e4>
       8: f100043f     	cmp	x1, #0x1
       c: 540026cb     	b.lt	0x4e4 <sgemm_full_naive_openblas_fallback+0x4e4>
      10: f81f0ff3     	str	x19, [sp, #-0x10]!
      14: f9400be8     	ldr	x8, [sp, #0x10]
      18: f100005f     	cmp	x2, #0x0
      1c: 5400084d     	b.le	0x124 <sgemm_full_naive_openblas_fallback+0x124>
      20: f1001c5f     	cmp	x2, #0x7
      24: 54000e48     	b.hi	0x1ec <sgemm_full_naive_openblas_fallback+0x1ec>
      28: 8b04048e     	add	x14, x4, x4, lsl #1
      2c: 8b04088d     	add	x13, x4, x4, lsl #2
      30: d37df08a     	lsl	x10, x4, #3
      34: d37cec8b     	lsl	x11, x4, #4
      38: d37ef508     	lsl	x8, x8, #2
      3c: d37ef4cf     	lsl	x15, x6, #2
      40: d37ef5cc     	lsl	x12, x14, #2
      44: d37ef5ad     	lsl	x13, x13, #2
      48: d37df1ce     	lsl	x14, x14, #3
      4c: aa1f03e9     	mov	x9, xzr
      50: 910030b0     	add	x16, x5, #0xc
      54: 14000005     	b	0x68 <sgemm_full_naive_openblas_fallback+0x68>
      58: 91000529     	add	x9, x9, #0x1
      5c: 910010e7     	add	x7, x7, #0x4
      60: eb00013f     	cmp	x9, x0
      64: 540023e0     	b.eq	0x4e0 <sgemm_full_naive_openblas_fallback+0x4e0>
      68: 8b090871     	add	x17, x3, x9, lsl #2
      6c: aa1003f2     	mov	x18, x16
      70: aa0703e5     	mov	x5, x7
      74: aa0103e6     	mov	x6, x1
      78: 14000009     	b	0x9c <sgemm_full_naive_openblas_fallback+0x9c>
      7c: 1e200842     	fmul	s2, s2, s0
      80: bd4000a3     	ldr	s3, [x5]
      84: f10004c6     	subs	x6, x6, #0x1
      88: 8b0f0252     	add	x18, x18, x15
      8c: 1f010862     	fmadd	s2, s3, s1, s2
      90: bd0000a2     	str	s2, [x5]
      94: 8b0800a5     	add	x5, x5, x8
      98: 54fffe00     	b.eq	0x58 <sgemm_full_naive_openblas_fallback+0x58>
      9c: bd400222     	ldr	s2, [x17]
      a0: bc5f4243     	ldur	s3, [x18, #-0xc]
      a4: f100045f     	cmp	x2, #0x1
      a8: 1e220862     	fmul	s2, s3, s2
      ac: 54fffe80     	b.eq	0x7c <sgemm_full_naive_openblas_fallback+0x7c>
      b0: bc647a23     	ldr	s3, [x17, x4, lsl #2]
      b4: bc5f8244     	ldur	s4, [x18, #-0x8]
      b8: f100085f     	cmp	x2, #0x2
      bc: 1f030882     	fmadd	s2, s4, s3, s2
      c0: 54fffde0     	b.eq	0x7c <sgemm_full_naive_openblas_fallback+0x7c>
      c4: bc6a6a23     	ldr	s3, [x17, x10]
      c8: bc5fc244     	ldur	s4, [x18, #-0x4]
      cc: f1000c5f     	cmp	x2, #0x3
      d0: 1f030882     	fmadd	s2, s4, s3, s2
      d4: 54fffd40     	b.eq	0x7c <sgemm_full_naive_openblas_fallback+0x7c>
      d8: bc6c6a23     	ldr	s3, [x17, x12]
      dc: bd400244     	ldr	s4, [x18]
      e0: f100105f     	cmp	x2, #0x4
      e4: 1f030882     	fmadd	s2, s4, s3, s2
      e8: 54fffca0     	b.eq	0x7c <sgemm_full_naive_openblas_fallback+0x7c>
      ec: bc6b6a23     	ldr	s3, [x17, x11]
      f0: bd400644     	ldr	s4, [x18, #0x4]
      f4: f100145f     	cmp	x2, #0x5
      f8: 1f030882     	fmadd	s2, s4, s3, s2
      fc: 54fffc00     	b.eq	0x7c <sgemm_full_naive_openblas_fallback+0x7c>
     100: bc6d6a23     	ldr	s3, [x17, x13]
     104: bd400a44     	ldr	s4, [x18, #0x8]
     108: f100185f     	cmp	x2, #0x6
     10c: 1f030882     	fmadd	s2, s4, s3, s2
     110: 54fffb60     	b.eq	0x7c <sgemm_full_naive_openblas_fallback+0x7c>
     114: bc6e6a23     	ldr	s3, [x17, x14]
     118: bd400e44     	ldr	s4, [x18, #0xc]
     11c: 1f030882     	fmadd	s2, s4, s3, s2
     120: 17ffffd7     	b	0x7c <sgemm_full_naive_openblas_fallback+0x7c>
     124: f1001c3f     	cmp	x1, #0x7
     128: 54000b48     	b.hi	0x290 <sgemm_full_naive_openblas_fallback+0x290>
     12c: 52800309     	mov	w9, #0x18               // =24
     130: 5280028a     	mov	w10, #0x14              // =20
     134: 5280018b     	mov	w11, #0xc               // =12
     138: 9b091d09     	madd	x9, x8, x9, x7
     13c: 8b0810ec     	add	x12, x7, x8, lsl #4
     140: 8b080ced     	add	x13, x7, x8, lsl #3
     144: aa1f03ee     	mov	x14, xzr
     148: 9b0a1d0a     	madd	x10, x8, x10, x7
     14c: 9b0b1d0b     	madd	x11, x8, x11, x7
     150: 8b0808e8     	add	x8, x7, x8, lsl #2
     154: 14000004     	b	0x164 <sgemm_full_naive_openblas_fallback+0x164>
     158: 910005ce     	add	x14, x14, #0x1
     15c: eb0e001f     	cmp	x0, x14
     160: 54001c00     	b.eq	0x4e0 <sgemm_full_naive_openblas_fallback+0x4e0>
     164: bc6e78e0     	ldr	s0, [x7, x14, lsl #2]
     168: f100043f     	cmp	x1, #0x1
     16c: 1e210800     	fmul	s0, s0, s1
     170: bc2e78e0     	str	s0, [x7, x14, lsl #2]
     174: 54ffff20     	b.eq	0x158 <sgemm_full_naive_openblas_fallback+0x158>
     178: bc6e7900     	ldr	s0, [x8, x14, lsl #2]
     17c: f100083f     	cmp	x1, #0x2
     180: 1e210800     	fmul	s0, s0, s1
     184: bc2e7900     	str	s0, [x8, x14, lsl #2]
     188: 54fffe80     	b.eq	0x158 <sgemm_full_naive_openblas_fallback+0x158>
     18c: bc6e79a0     	ldr	s0, [x13, x14, lsl #2]
     190: f1000c3f     	cmp	x1, #0x3
     194: 1e210800     	fmul	s0, s0, s1
     198: bc2e79a0     	str	s0, [x13, x14, lsl #2]
     19c: 54fffde0     	b.eq	0x158 <sgemm_full_naive_openblas_fallback+0x158>
     1a0: bc6e7960     	ldr	s0, [x11, x14, lsl #2]
     1a4: f100103f     	cmp	x1, #0x4
     1a8: 1e210800     	fmul	s0, s0, s1
     1ac: bc2e7960     	str	s0, [x11, x14, lsl #2]
     1b0: 54fffd40     	b.eq	0x158 <sgemm_full_naive_openblas_fallback+0x158>
     1b4: bc6e7980     	ldr	s0, [x12, x14, lsl #2]
     1b8: f100143f     	cmp	x1, #0x5
     1bc: 1e210800     	fmul	s0, s0, s1
     1c0: bc2e7980     	str	s0, [x12, x14, lsl #2]
     1c4: 54fffca0     	b.eq	0x158 <sgemm_full_naive_openblas_fallback+0x158>
     1c8: bc6e7940     	ldr	s0, [x10, x14, lsl #2]
     1cc: f100183f     	cmp	x1, #0x6
     1d0: 1e210800     	fmul	s0, s0, s1
     1d4: bc2e7940     	str	s0, [x10, x14, lsl #2]
     1d8: 54fffc00     	b.eq	0x158 <sgemm_full_naive_openblas_fallback+0x158>
     1dc: bc6e7920     	ldr	s0, [x9, x14, lsl #2]
     1e0: 1e210800     	fmul	s0, s0, s1
     1e4: bc2e7920     	str	s0, [x9, x14, lsl #2]
     1e8: 17ffffdc     	b	0x158 <sgemm_full_naive_openblas_fallback+0x158>
     1ec: f100049f     	cmp	x4, #0x1
     1f0: 540007a1     	b.ne	0x2e4 <sgemm_full_naive_openblas_fallback+0x2e4>
     1f4: 927dec49     	and	x9, x2, #0x7ffffffffffffff8
     1f8: eb09004a     	subs	x10, x2, x9
     1fc: 54000ce1     	b.ne	0x398 <sgemm_full_naive_openblas_fallback+0x398>
     200: d37ef4cb     	lsl	x11, x6, #2
     204: 910040ac     	add	x12, x5, #0x10
     208: 9100406d     	add	x13, x3, #0x10
     20c: 8b0a08ef     	add	x15, x7, x10, lsl #2
     210: aa1f03ee     	mov	x14, xzr
     214: aa0c03f0     	mov	x16, x12
     218: 6f00e402     	movi	v2.2d, #0000000000000000
     21c: 6f00e403     	movi	v3.2d, #0000000000000000
     220: aa0d03f1     	mov	x17, x13
     224: aa1003f2     	mov	x18, x16
     228: aa0903e2     	mov	x2, x9
     22c: ad7f9624     	ldp	q4, q5, [x17, #-0x10]
     230: f1002042     	subs	x2, x2, #0x8
     234: ad7f9e46     	ldp	q6, q7, [x18, #-0x10]
     238: 91008252     	add	x18, x18, #0x20
     23c: 91008231     	add	x17, x17, #0x20
     240: 4e24ccc2     	fmla	v2.4s, v6.4s, v4.4s
     244: 4e25cce3     	fmla	v3.4s, v7.4s, v5.4s
     248: 54ffff21     	b.ne	0x22c <sgemm_full_naive_openblas_fallback+0x22c>
     24c: 4e22d462     	fadd	v2.4s, v3.4s, v2.4s
     250: 9b087dd1     	mul	x17, x14, x8
     254: 910005ce     	add	x14, x14, #0x1
     258: eb0101df     	cmp	x14, x1
     25c: 8b0b0210     	add	x16, x16, x11
     260: 6e22d442     	faddp	v2.4s, v2.4s, v2.4s
     264: bc7179e3     	ldr	s3, [x15, x17, lsl #2]
     268: 7e30d842     	faddp	s2, v2.2s
     26c: 1e200842     	fmul	s2, s2, s0
     270: 1f010862     	fmadd	s2, s3, s1, s2
     274: bc3179e2     	str	s2, [x15, x17, lsl #2]
     278: 54fffd01     	b.ne	0x218 <sgemm_full_naive_openblas_fallback+0x218>
     27c: 9100054a     	add	x10, x10, #0x1
     280: 910011ad     	add	x13, x13, #0x4
     284: eb00015f     	cmp	x10, x0
     288: 54fffc21     	b.ne	0x20c <sgemm_full_naive_openblas_fallback+0x20c>
     28c: 14000095     	b	0x4e0 <sgemm_full_naive_openblas_fallback+0x4e0>
     290: f100051f     	cmp	x8, #0x1
     294: 54000641     	b.ne	0x35c <sgemm_full_naive_openblas_fallback+0x35c>
     298: 927dec29     	and	x9, x1, #0x7ffffffffffffff8
     29c: eb09002a     	subs	x10, x1, x9
     2a0: 54000e81     	b.ne	0x470 <sgemm_full_naive_openblas_fallback+0x470>
     2a4: aa1f03e8     	mov	x8, xzr
     2a8: 910040ea     	add	x10, x7, #0x10
     2ac: aa0a03eb     	mov	x11, x10
     2b0: aa0903ec     	mov	x12, x9
     2b4: ad7f8960     	ldp	q0, q2, [x11, #-0x10]
     2b8: f100218c     	subs	x12, x12, #0x8
     2bc: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     2c0: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     2c4: ad3f8960     	stp	q0, q2, [x11, #-0x10]
     2c8: 9100816b     	add	x11, x11, #0x20
     2cc: 54ffff41     	b.ne	0x2b4 <sgemm_full_naive_openblas_fallback+0x2b4>
     2d0: 91000508     	add	x8, x8, #0x1
     2d4: 9100114a     	add	x10, x10, #0x4
     2d8: eb00011f     	cmp	x8, x0
     2dc: 54fffe81     	b.ne	0x2ac <sgemm_full_naive_openblas_fallback+0x2ac>
     2e0: 14000080     	b	0x4e0 <sgemm_full_naive_openblas_fallback+0x4e0>
     2e4: d37ef4c9     	lsl	x9, x6, #2
     2e8: d37ef48a     	lsl	x10, x4, #2
     2ec: aa1f03eb     	mov	x11, xzr
     2f0: 8b0b08ed     	add	x13, x7, x11, lsl #2
     2f4: aa1f03ec     	mov	x12, xzr
     2f8: aa0503ee     	mov	x14, x5
     2fc: 2f00e402     	movi	d2, #0000000000000000
     300: aa0303ef     	mov	x15, x3
     304: aa0e03f0     	mov	x16, x14
     308: aa0203f1     	mov	x17, x2
     30c: bd4001e3     	ldr	s3, [x15]
     310: bc404604     	ldr	s4, [x16], #0x4
     314: f1000631     	subs	x17, x17, #0x1
     318: 8b0a01ef     	add	x15, x15, x10
     31c: 1f030882     	fmadd	s2, s4, s3, s2
     320: 54ffff61     	b.ne	0x30c <sgemm_full_naive_openblas_fallback+0x30c>
     324: 9b087d8f     	mul	x15, x12, x8
     328: 1e200842     	fmul	s2, s2, s0
     32c: 9100058c     	add	x12, x12, #0x1
     330: eb01019f     	cmp	x12, x1
     334: 8b0901ce     	add	x14, x14, x9
     338: bc6f79a3     	ldr	s3, [x13, x15, lsl #2]
     33c: 1f010862     	fmadd	s2, s3, s1, s2
     340: bc2f79a2     	str	s2, [x13, x15, lsl #2]
     344: 54fffdc1     	b.ne	0x2fc <sgemm_full_naive_openblas_fallback+0x2fc>
     348: 9100056b     	add	x11, x11, #0x1
     34c: 91001063     	add	x3, x3, #0x4
     350: eb00017f     	cmp	x11, x0
     354: 54fffce1     	b.ne	0x2f0 <sgemm_full_naive_openblas_fallback+0x2f0>
     358: 14000062     	b	0x4e0 <sgemm_full_naive_openblas_fallback+0x4e0>
     35c: d37ef508     	lsl	x8, x8, #2
     360: aa1f03e9     	mov	x9, xzr
     364: aa0703ea     	mov	x10, x7
     368: aa0103eb     	mov	x11, x1
     36c: bd400140     	ldr	s0, [x10]
     370: f100056b     	subs	x11, x11, #0x1
     374: 1e210800     	fmul	s0, s0, s1
     378: bd000140     	str	s0, [x10]
     37c: 8b08014a     	add	x10, x10, x8
     380: 54ffff61     	b.ne	0x36c <sgemm_full_naive_openblas_fallback+0x36c>
     384: 91000529     	add	x9, x9, #0x1
     388: 910010e7     	add	x7, x7, #0x4
     38c: eb00013f     	cmp	x9, x0
     390: 54fffea1     	b.ne	0x364 <sgemm_full_naive_openblas_fallback+0x364>
     394: 14000053     	b	0x4e0 <sgemm_full_naive_openblas_fallback+0x4e0>
     398: d343fc4d     	lsr	x13, x2, #3
     39c: d37ef4cc     	lsl	x12, x6, #2
     3a0: d37ef48f     	lsl	x15, x4, #2
     3a4: aa1f03eb     	mov	x11, xzr
     3a8: 910040b0     	add	x16, x5, #0x10
     3ac: 91004071     	add	x17, x3, #0x10
     3b0: 9b0d7c8e     	mul	x14, x4, x13
     3b4: 8b0d14ad     	add	x13, x5, x13, lsl #5
     3b8: 8b0e146e     	add	x14, x3, x14, lsl #5
     3bc: 8b0b08e2     	add	x2, x7, x11, lsl #2
     3c0: aa1f03f2     	mov	x18, xzr
     3c4: aa0d03e3     	mov	x3, x13
     3c8: aa1003e4     	mov	x4, x16
     3cc: 6f00e402     	movi	v2.2d, #0000000000000000
     3d0: 6f00e403     	movi	v3.2d, #0000000000000000
     3d4: aa1103e5     	mov	x5, x17
     3d8: aa0403e6     	mov	x6, x4
     3dc: aa0903f3     	mov	x19, x9
     3e0: ad7f94a4     	ldp	q4, q5, [x5, #-0x10]
     3e4: f1002273     	subs	x19, x19, #0x8
     3e8: ad7f9cc6     	ldp	q6, q7, [x6, #-0x10]
     3ec: 910080c6     	add	x6, x6, #0x20
     3f0: 910080a5     	add	x5, x5, #0x20
     3f4: 4e24ccc2     	fmla	v2.4s, v6.4s, v4.4s
     3f8: 4e25cce3     	fmla	v3.4s, v7.4s, v5.4s
     3fc: 54ffff21     	b.ne	0x3e0 <sgemm_full_naive_openblas_fallback+0x3e0>
     400: 4e22d462     	fadd	v2.4s, v3.4s, v2.4s
     404: aa0e03e5     	mov	x5, x14
     408: aa0303e6     	mov	x6, x3
     40c: aa0a03f3     	mov	x19, x10
     410: 6e22d442     	faddp	v2.4s, v2.4s, v2.4s
     414: 7e30d842     	faddp	s2, v2.2s
     418: bd4000a3     	ldr	s3, [x5]
     41c: bc4044c4     	ldr	s4, [x6], #0x4
     420: f1000673     	subs	x19, x19, #0x1
     424: 8b0f00a5     	add	x5, x5, x15
     428: 1f030882     	fmadd	s2, s4, s3, s2
     42c: 54ffff61     	b.ne	0x418 <sgemm_full_naive_openblas_fallback+0x418>
     430: 9b087e45     	mul	x5, x18, x8
     434: 1e200842     	fmul	s2, s2, s0
     438: 91000652     	add	x18, x18, #0x1
     43c: eb01025f     	cmp	x18, x1
     440: 8b0c0084     	add	x4, x4, x12
     444: 8b0c0063     	add	x3, x3, x12
     448: bc657843     	ldr	s3, [x2, x5, lsl #2]
     44c: 1f010862     	fmadd	s2, s3, s1, s2
     450: bc257842     	str	s2, [x2, x5, lsl #2]
     454: 54fffbc1     	b.ne	0x3cc <sgemm_full_naive_openblas_fallback+0x3cc>
     458: 9100056b     	add	x11, x11, #0x1
     45c: 91001231     	add	x17, x17, #0x4
     460: 910011ce     	add	x14, x14, #0x4
     464: eb00017f     	cmp	x11, x0
     468: 54fffaa1     	b.ne	0x3bc <sgemm_full_naive_openblas_fallback+0x3bc>
     46c: 1400001d     	b	0x4e0 <sgemm_full_naive_openblas_fallback+0x4e0>
     470: d343fc2c     	lsr	x12, x1, #3
     474: aa1f03eb     	mov	x11, xzr
     478: 910040ed     	add	x13, x7, #0x10
     47c: 9b0c7d0c     	mul	x12, x8, x12
     480: d37ef508     	lsl	x8, x8, #2
     484: 8b0c14ec     	add	x12, x7, x12, lsl #5
     488: aa0d03ee     	mov	x14, x13
     48c: aa0903ef     	mov	x15, x9
     490: ad7f89c0     	ldp	q0, q2, [x14, #-0x10]
     494: f10021ef     	subs	x15, x15, #0x8
     498: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
     49c: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
     4a0: ad3f89c0     	stp	q0, q2, [x14, #-0x10]
     4a4: 910081ce     	add	x14, x14, #0x20
     4a8: 54ffff41     	b.ne	0x490 <sgemm_full_naive_openblas_fallback+0x490>
     4ac: aa0c03ee     	mov	x14, x12
     4b0: aa0a03ef     	mov	x15, x10
     4b4: bd4001c0     	ldr	s0, [x14]
     4b8: f10005ef     	subs	x15, x15, #0x1
     4bc: 1e210800     	fmul	s0, s0, s1
     4c0: bd0001c0     	str	s0, [x14]
     4c4: 8b0801ce     	add	x14, x14, x8
     4c8: 54ffff61     	b.ne	0x4b4 <sgemm_full_naive_openblas_fallback+0x4b4>
     4cc: 9100056b     	add	x11, x11, #0x1
     4d0: 910011ad     	add	x13, x13, #0x4
     4d4: 9100118c     	add	x12, x12, #0x4
     4d8: eb00017f     	cmp	x11, x0
     4dc: 54fffd61     	b.ne	0x488 <sgemm_full_naive_openblas_fallback+0x488>
     4e0: f84107f3     	ldr	x19, [sp], #0x10
     4e4: 2a1f03e0     	mov	w0, wzr
     4e8: d65f03c0     	ret
