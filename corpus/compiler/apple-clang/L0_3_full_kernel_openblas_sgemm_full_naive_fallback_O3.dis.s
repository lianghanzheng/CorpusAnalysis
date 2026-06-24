
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_full_naive_openblas_fallback>:
       0: f100041f     	cmp	x0, #0x1
       4: 5400254b     	b.lt	0x4ac <sgemm_full_naive_openblas_fallback+0x4ac>
       8: f100043f     	cmp	x1, #0x1
       c: 5400250b     	b.lt	0x4ac <sgemm_full_naive_openblas_fallback+0x4ac>
      10: a9bf4ff4     	stp	x20, x19, [sp, #-0x10]!
      14: f9400be8     	ldr	x8, [sp, #0x10]
      18: f100005f     	cmp	x2, #0x0
      1c: 5400086d     	b.le	0x128 <sgemm_full_naive_openblas_fallback+0x128>
      20: f1001c5f     	cmp	x2, #0x7
      24: 54000ea8     	b.hi	0x1f8 <sgemm_full_naive_openblas_fallback+0x1f8>
      28: 8b04048e     	add	x14, x4, x4, lsl #1
      2c: 8b04088d     	add	x13, x4, x4, lsl #2
      30: 2f00e402     	movi	d2, #0000000000000000
      34: d37df08a     	lsl	x10, x4, #3
      38: d37cec8b     	lsl	x11, x4, #4
      3c: d37ef508     	lsl	x8, x8, #2
      40: d37ef5cc     	lsl	x12, x14, #2
      44: d37ef5ad     	lsl	x13, x13, #2
      48: d37df1ce     	lsl	x14, x14, #3
      4c: d37ef4cf     	lsl	x15, x6, #2
      50: aa1f03e9     	mov	x9, xzr
      54: 910030b0     	add	x16, x5, #0xc
      58: 14000005     	b	0x6c <sgemm_full_naive_openblas_fallback+0x6c>
      5c: 91000529     	add	x9, x9, #0x1
      60: 910010e7     	add	x7, x7, #0x4
      64: eb00013f     	cmp	x9, x0
      68: 54002200     	b.eq	0x4a8 <sgemm_full_naive_openblas_fallback+0x4a8>
      6c: 8b090871     	add	x17, x3, x9, lsl #2
      70: aa1003f2     	mov	x18, x16
      74: aa0703e5     	mov	x5, x7
      78: aa0103e6     	mov	x6, x1
      7c: 14000009     	b	0xa0 <sgemm_full_naive_openblas_fallback+0xa0>
      80: 1e200863     	fmul	s3, s3, s0
      84: bd4000a4     	ldr	s4, [x5]
      88: f10004c6     	subs	x6, x6, #0x1
      8c: 8b0f0252     	add	x18, x18, x15
      90: 1f010c83     	fmadd	s3, s4, s1, s3
      94: bd0000a3     	str	s3, [x5]
      98: 8b0800a5     	add	x5, x5, x8
      9c: 54fffe00     	b.eq	0x5c <sgemm_full_naive_openblas_fallback+0x5c>
      a0: bd400223     	ldr	s3, [x17]
      a4: bc5f4244     	ldur	s4, [x18, #-0xc]
      a8: f100045f     	cmp	x2, #0x1
      ac: 1f040863     	fmadd	s3, s3, s4, s2
      b0: 54fffe80     	b.eq	0x80 <sgemm_full_naive_openblas_fallback+0x80>
      b4: bc647a24     	ldr	s4, [x17, x4, lsl #2]
      b8: bc5f8245     	ldur	s5, [x18, #-0x8]
      bc: f100085f     	cmp	x2, #0x2
      c0: 1f050c83     	fmadd	s3, s4, s5, s3
      c4: 54fffde0     	b.eq	0x80 <sgemm_full_naive_openblas_fallback+0x80>
      c8: bc6a6a24     	ldr	s4, [x17, x10]
      cc: bc5fc245     	ldur	s5, [x18, #-0x4]
      d0: f1000c5f     	cmp	x2, #0x3
      d4: 1f050c83     	fmadd	s3, s4, s5, s3
      d8: 54fffd40     	b.eq	0x80 <sgemm_full_naive_openblas_fallback+0x80>
      dc: bc6c6a24     	ldr	s4, [x17, x12]
      e0: bd400245     	ldr	s5, [x18]
      e4: f100105f     	cmp	x2, #0x4
      e8: 1f050c83     	fmadd	s3, s4, s5, s3
      ec: 54fffca0     	b.eq	0x80 <sgemm_full_naive_openblas_fallback+0x80>
      f0: bc6b6a24     	ldr	s4, [x17, x11]
      f4: bd400645     	ldr	s5, [x18, #0x4]
      f8: f100145f     	cmp	x2, #0x5
      fc: 1f050c83     	fmadd	s3, s4, s5, s3
     100: 54fffc00     	b.eq	0x80 <sgemm_full_naive_openblas_fallback+0x80>
     104: bc6d6a24     	ldr	s4, [x17, x13]
     108: bd400a45     	ldr	s5, [x18, #0x8]
     10c: f100185f     	cmp	x2, #0x6
     110: 1f050c83     	fmadd	s3, s4, s5, s3
     114: 54fffb60     	b.eq	0x80 <sgemm_full_naive_openblas_fallback+0x80>
     118: bc6e6a24     	ldr	s4, [x17, x14]
     11c: bd400e45     	ldr	s5, [x18, #0xc]
     120: 1f050c83     	fmadd	s3, s4, s5, s3
     124: 17ffffd7     	b	0x80 <sgemm_full_naive_openblas_fallback+0x80>
     128: 2f00e402     	movi	d2, #0000000000000000
     12c: f1001c3f     	cmp	x1, #0x7
     130: 1e220800     	fmul	s0, s0, s2
     134: 54000f28     	b.hi	0x318 <sgemm_full_naive_openblas_fallback+0x318>
     138: 52800309     	mov	w9, #0x18               // =24
     13c: 5280028a     	mov	w10, #0x14              // =20
     140: 5280018b     	mov	w11, #0xc               // =12
     144: 9b091d09     	madd	x9, x8, x9, x7
     148: 8b0810ec     	add	x12, x7, x8, lsl #4
     14c: 8b080ced     	add	x13, x7, x8, lsl #3
     150: aa1f03ee     	mov	x14, xzr
     154: 9b0a1d0a     	madd	x10, x8, x10, x7
     158: 9b0b1d0b     	madd	x11, x8, x11, x7
     15c: 8b0808e8     	add	x8, x7, x8, lsl #2
     160: 14000004     	b	0x170 <sgemm_full_naive_openblas_fallback+0x170>
     164: 910005ce     	add	x14, x14, #0x1
     168: eb0e001f     	cmp	x0, x14
     16c: 540019e0     	b.eq	0x4a8 <sgemm_full_naive_openblas_fallback+0x4a8>
     170: bc6e78e2     	ldr	s2, [x7, x14, lsl #2]
     174: f100043f     	cmp	x1, #0x1
     178: 1f010042     	fmadd	s2, s2, s1, s0
     17c: bc2e78e2     	str	s2, [x7, x14, lsl #2]
     180: 54ffff20     	b.eq	0x164 <sgemm_full_naive_openblas_fallback+0x164>
     184: bc6e7902     	ldr	s2, [x8, x14, lsl #2]
     188: f100083f     	cmp	x1, #0x2
     18c: 1f010042     	fmadd	s2, s2, s1, s0
     190: bc2e7902     	str	s2, [x8, x14, lsl #2]
     194: 54fffe80     	b.eq	0x164 <sgemm_full_naive_openblas_fallback+0x164>
     198: bc6e79a2     	ldr	s2, [x13, x14, lsl #2]
     19c: f1000c3f     	cmp	x1, #0x3
     1a0: 1f010042     	fmadd	s2, s2, s1, s0
     1a4: bc2e79a2     	str	s2, [x13, x14, lsl #2]
     1a8: 54fffde0     	b.eq	0x164 <sgemm_full_naive_openblas_fallback+0x164>
     1ac: bc6e7962     	ldr	s2, [x11, x14, lsl #2]
     1b0: f100103f     	cmp	x1, #0x4
     1b4: 1f010042     	fmadd	s2, s2, s1, s0
     1b8: bc2e7962     	str	s2, [x11, x14, lsl #2]
     1bc: 54fffd40     	b.eq	0x164 <sgemm_full_naive_openblas_fallback+0x164>
     1c0: bc6e7982     	ldr	s2, [x12, x14, lsl #2]
     1c4: f100143f     	cmp	x1, #0x5
     1c8: 1f010042     	fmadd	s2, s2, s1, s0
     1cc: bc2e7982     	str	s2, [x12, x14, lsl #2]
     1d0: 54fffca0     	b.eq	0x164 <sgemm_full_naive_openblas_fallback+0x164>
     1d4: bc6e7942     	ldr	s2, [x10, x14, lsl #2]
     1d8: f100183f     	cmp	x1, #0x6
     1dc: 1f010042     	fmadd	s2, s2, s1, s0
     1e0: bc2e7942     	str	s2, [x10, x14, lsl #2]
     1e4: 54fffc00     	b.eq	0x164 <sgemm_full_naive_openblas_fallback+0x164>
     1e8: bc6e7922     	ldr	s2, [x9, x14, lsl #2]
     1ec: 1f010042     	fmadd	s2, s2, s1, s0
     1f0: bc2e7922     	str	s2, [x9, x14, lsl #2]
     1f4: 17ffffdc     	b	0x164 <sgemm_full_naive_openblas_fallback+0x164>
     1f8: f100049f     	cmp	x4, #0x1
     1fc: 54000c01     	b.ne	0x37c <sgemm_full_naive_openblas_fallback+0x37c>
     200: d343fc4c     	lsr	x12, x2, #3
     204: 927dec4a     	and	x10, x2, #0x7ffffffffffffff8
     208: d37ef4cb     	lsl	x11, x6, #2
     20c: d37ef48e     	lsl	x14, x4, #2
     210: aa1f03e9     	mov	x9, xzr
     214: 910040af     	add	x15, x5, #0x10
     218: 9b0c7c8d     	mul	x13, x4, x12
     21c: 8b0c14ac     	add	x12, x5, x12, lsl #5
     220: 91004070     	add	x16, x3, #0x10
     224: cb0a0051     	sub	x17, x2, x10
     228: 8b0d146d     	add	x13, x3, x13, lsl #5
     22c: 14000006     	b	0x244 <sgemm_full_naive_openblas_fallback+0x244>
     230: 91000529     	add	x9, x9, #0x1
     234: 91001210     	add	x16, x16, #0x4
     238: 910011ad     	add	x13, x13, #0x4
     23c: eb00013f     	cmp	x9, x0
     240: 54001340     	b.eq	0x4a8 <sgemm_full_naive_openblas_fallback+0x4a8>
     244: 8b0908e3     	add	x3, x7, x9, lsl #2
     248: aa1f03f2     	mov	x18, xzr
     24c: aa0c03e4     	mov	x4, x12
     250: aa0f03e5     	mov	x5, x15
     254: 1400000b     	b	0x280 <sgemm_full_naive_openblas_fallback+0x280>
     258: 9b087e46     	mul	x6, x18, x8
     25c: 1e200842     	fmul	s2, s2, s0
     260: 91000652     	add	x18, x18, #0x1
     264: eb01025f     	cmp	x18, x1
     268: 8b0b00a5     	add	x5, x5, x11
     26c: 8b0b0084     	add	x4, x4, x11
     270: bc667863     	ldr	s3, [x3, x6, lsl #2]
     274: 1f010862     	fmadd	s2, s3, s1, s2
     278: bc267862     	str	s2, [x3, x6, lsl #2]
     27c: 54fffda0     	b.eq	0x230 <sgemm_full_naive_openblas_fallback+0x230>
     280: 2f00e402     	movi	d2, #0000000000000000
     284: aa1003e6     	mov	x6, x16
     288: aa0503f3     	mov	x19, x5
     28c: aa0a03f4     	mov	x20, x10
     290: ad7f9a63     	ldp	q3, q6, [x19, #-0x10]
     294: f1002294     	subs	x20, x20, #0x8
     298: ad7f94c4     	ldp	q4, q5, [x6, #-0x10]
     29c: 91008273     	add	x19, x19, #0x20
     2a0: 910080c6     	add	x6, x6, #0x20
     2a4: 6e23dc83     	fmul	v3.4s, v4.4s, v3.4s
     2a8: 5e0c0464     	mov	s4, v3.s[1]
     2ac: 1e232842     	fadd	s2, s2, s3
     2b0: 5e140467     	mov	s7, v3.s[2]
     2b4: 5e1c0463     	mov	s3, v3.s[3]
     2b8: 1e242842     	fadd	s2, s2, s4
     2bc: 6e26dca4     	fmul	v4.4s, v5.4s, v6.4s
     2c0: 1e272842     	fadd	s2, s2, s7
     2c4: 5e140485     	mov	s5, v4.s[2]
     2c8: 1e232842     	fadd	s2, s2, s3
     2cc: 5e0c0483     	mov	s3, v4.s[1]
     2d0: 1e242842     	fadd	s2, s2, s4
     2d4: 1e232842     	fadd	s2, s2, s3
     2d8: 5e1c0483     	mov	s3, v4.s[3]
     2dc: 1e252842     	fadd	s2, s2, s5
     2e0: 1e232842     	fadd	s2, s2, s3
     2e4: 54fffd61     	b.ne	0x290 <sgemm_full_naive_openblas_fallback+0x290>
     2e8: eb0a005f     	cmp	x2, x10
     2ec: aa0d03e6     	mov	x6, x13
     2f0: aa0403f3     	mov	x19, x4
     2f4: aa1103f4     	mov	x20, x17
     2f8: 54fffb00     	b.eq	0x258 <sgemm_full_naive_openblas_fallback+0x258>
     2fc: bd4000c3     	ldr	s3, [x6]
     300: bc404664     	ldr	s4, [x19], #0x4
     304: f1000694     	subs	x20, x20, #0x1
     308: 8b0e00c6     	add	x6, x6, x14
     30c: 1f040862     	fmadd	s2, s3, s4, s2
     310: 54ffff61     	b.ne	0x2fc <sgemm_full_naive_openblas_fallback+0x2fc>
     314: 17ffffd1     	b	0x258 <sgemm_full_naive_openblas_fallback+0x258>
     318: f100051f     	cmp	x8, #0x1
     31c: 540006c1     	b.ne	0x3f4 <sgemm_full_naive_openblas_fallback+0x3f4>
     320: 4e040422     	dup	v2.4s, v1.s[0]
     324: 4e040403     	dup	v3.4s, v0.s[0]
     328: 927dec29     	and	x9, x1, #0x7ffffffffffffff8
     32c: eb09002a     	subs	x10, x1, x9
     330: 54000801     	b.ne	0x430 <sgemm_full_naive_openblas_fallback+0x430>
     334: aa1f03e8     	mov	x8, xzr
     338: 910040ea     	add	x10, x7, #0x10
     33c: aa0a03eb     	mov	x11, x10
     340: aa0903ec     	mov	x12, x9
     344: ad7f8560     	ldp	q0, q1, [x11, #-0x10]
     348: 4ea31c64     	mov	v4.16b, v3.16b
     34c: 4ea31c65     	mov	v5.16b, v3.16b
     350: f100218c     	subs	x12, x12, #0x8
     354: 4e20cc44     	fmla	v4.4s, v2.4s, v0.4s
     358: 4e21cc45     	fmla	v5.4s, v2.4s, v1.4s
     35c: ad3f9564     	stp	q4, q5, [x11, #-0x10]
     360: 9100816b     	add	x11, x11, #0x20
     364: 54ffff01     	b.ne	0x344 <sgemm_full_naive_openblas_fallback+0x344>
     368: 91000508     	add	x8, x8, #0x1
     36c: 9100114a     	add	x10, x10, #0x4
     370: eb00011f     	cmp	x8, x0
     374: 54fffe41     	b.ne	0x33c <sgemm_full_naive_openblas_fallback+0x33c>
     378: 1400004c     	b	0x4a8 <sgemm_full_naive_openblas_fallback+0x4a8>
     37c: d37ef4c9     	lsl	x9, x6, #2
     380: d37ef48a     	lsl	x10, x4, #2
     384: aa1f03eb     	mov	x11, xzr
     388: 8b0b08ed     	add	x13, x7, x11, lsl #2
     38c: aa1f03ec     	mov	x12, xzr
     390: aa0503ee     	mov	x14, x5
     394: 2f00e402     	movi	d2, #0000000000000000
     398: aa0303ef     	mov	x15, x3
     39c: aa0e03f0     	mov	x16, x14
     3a0: aa0203f1     	mov	x17, x2
     3a4: bd4001e3     	ldr	s3, [x15]
     3a8: bc404604     	ldr	s4, [x16], #0x4
     3ac: f1000631     	subs	x17, x17, #0x1
     3b0: 8b0a01ef     	add	x15, x15, x10
     3b4: 1f040862     	fmadd	s2, s3, s4, s2
     3b8: 54ffff61     	b.ne	0x3a4 <sgemm_full_naive_openblas_fallback+0x3a4>
     3bc: 9b087d8f     	mul	x15, x12, x8
     3c0: 1e200842     	fmul	s2, s2, s0
     3c4: 9100058c     	add	x12, x12, #0x1
     3c8: eb01019f     	cmp	x12, x1
     3cc: 8b0901ce     	add	x14, x14, x9
     3d0: bc6f79a3     	ldr	s3, [x13, x15, lsl #2]
     3d4: 1f010862     	fmadd	s2, s3, s1, s2
     3d8: bc2f79a2     	str	s2, [x13, x15, lsl #2]
     3dc: 54fffdc1     	b.ne	0x394 <sgemm_full_naive_openblas_fallback+0x394>
     3e0: 9100056b     	add	x11, x11, #0x1
     3e4: 91001063     	add	x3, x3, #0x4
     3e8: eb00017f     	cmp	x11, x0
     3ec: 54fffce1     	b.ne	0x388 <sgemm_full_naive_openblas_fallback+0x388>
     3f0: 1400002e     	b	0x4a8 <sgemm_full_naive_openblas_fallback+0x4a8>
     3f4: d37ef508     	lsl	x8, x8, #2
     3f8: aa1f03e9     	mov	x9, xzr
     3fc: aa0703ea     	mov	x10, x7
     400: aa0103eb     	mov	x11, x1
     404: bd400142     	ldr	s2, [x10]
     408: f100056b     	subs	x11, x11, #0x1
     40c: 1f010042     	fmadd	s2, s2, s1, s0
     410: bd000142     	str	s2, [x10]
     414: 8b08014a     	add	x10, x10, x8
     418: 54ffff61     	b.ne	0x404 <sgemm_full_naive_openblas_fallback+0x404>
     41c: 91000529     	add	x9, x9, #0x1
     420: 910010e7     	add	x7, x7, #0x4
     424: eb00013f     	cmp	x9, x0
     428: 54fffea1     	b.ne	0x3fc <sgemm_full_naive_openblas_fallback+0x3fc>
     42c: 1400001f     	b	0x4a8 <sgemm_full_naive_openblas_fallback+0x4a8>
     430: d343fc2c     	lsr	x12, x1, #3
     434: aa1f03eb     	mov	x11, xzr
     438: 910040ed     	add	x13, x7, #0x10
     43c: 9b0c7d0c     	mul	x12, x8, x12
     440: d37ef508     	lsl	x8, x8, #2
     444: 8b0c14ec     	add	x12, x7, x12, lsl #5
     448: aa0d03ee     	mov	x14, x13
     44c: aa0903ef     	mov	x15, x9
     450: ad7f95c4     	ldp	q4, q5, [x14, #-0x10]
     454: 4ea31c66     	mov	v6.16b, v3.16b
     458: 4ea31c67     	mov	v7.16b, v3.16b
     45c: f10021ef     	subs	x15, x15, #0x8
     460: 4e24cc46     	fmla	v6.4s, v2.4s, v4.4s
     464: 4e25cc47     	fmla	v7.4s, v2.4s, v5.4s
     468: ad3f9dc6     	stp	q6, q7, [x14, #-0x10]
     46c: 910081ce     	add	x14, x14, #0x20
     470: 54ffff01     	b.ne	0x450 <sgemm_full_naive_openblas_fallback+0x450>
     474: aa0c03ee     	mov	x14, x12
     478: aa0a03ef     	mov	x15, x10
     47c: bd4001c4     	ldr	s4, [x14]
     480: f10005ef     	subs	x15, x15, #0x1
     484: 1f010084     	fmadd	s4, s4, s1, s0
     488: bd0001c4     	str	s4, [x14]
     48c: 8b0801ce     	add	x14, x14, x8
     490: 54ffff61     	b.ne	0x47c <sgemm_full_naive_openblas_fallback+0x47c>
     494: 9100056b     	add	x11, x11, #0x1
     498: 910011ad     	add	x13, x13, #0x4
     49c: 9100118c     	add	x12, x12, #0x4
     4a0: eb00017f     	cmp	x11, x0
     4a4: 54fffd21     	b.ne	0x448 <sgemm_full_naive_openblas_fallback+0x448>
     4a8: a8c14ff4     	ldp	x20, x19, [sp], #0x10
     4ac: 2a1f03e0     	mov	w0, wzr
     4b0: d65f03c0     	ret
