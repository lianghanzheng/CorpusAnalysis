
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_micro_2x2>:
       0: 6db63bef     	stp	d15, d14, [sp, #-0xa0]!
       4: 6d0133ed     	stp	d13, d12, [sp, #0x10]
       8: 6d022beb     	stp	d11, d10, [sp, #0x20]
       c: 6d0323e9     	stp	d9, d8, [sp, #0x30]
      10: a9047bfd     	stp	x29, x30, [sp, #0x40]
      14: a9056ffc     	stp	x28, x27, [sp, #0x50]
      18: a90667fa     	stp	x26, x25, [sp, #0x60]
      1c: a9075ff8     	stp	x24, x23, [sp, #0x70]
      20: a90857f6     	stp	x22, x21, [sp, #0x80]
      24: a9094ff4     	stp	x20, x19, [sp, #0x90]
      28: d10583ff     	sub	sp, sp, #0x160
      2c: 1e204012     	fmov	s18, s0
      30: f100083f     	cmp	x1, #0x2
      34: f9000be1     	str	x1, [sp, #0x10]
      38: 540032cb     	b.lt	0x690 <sgemm_micro_2x2+0x690>
      3c: 91000c49     	add	x9, x2, #0x3
      40: f100005f     	cmp	x2, #0x0
      44: 8b41fc2f     	add	x15, x1, x1, lsr #63
      48: 9a82b12b     	csel	x11, x9, x2, lt
      4c: 8b40fc10     	add	x16, x0, x0, lsr #63
      50: 92400449     	and	x9, x2, #0x3
      54: 9342fd6b     	asr	x11, x11, #2
      58: 927dec4d     	and	x13, x2, #0x7ffffffffffffff8
      5c: f240001f     	tst	x0, #0x1
      60: d37df04a     	lsl	x10, x2, #3
      64: d37df0cc     	lsl	x12, x6, #3
      68: d37df12e     	lsl	x14, x9, #3
      6c: 927de573     	and	x19, x11, #0x1ffffffffffffff8
      70: 9341fdef     	asr	x15, x15, #1
      74: 9341fe11     	asr	x17, x16, #1
      78: d37be972     	lsl	x18, x11, #5
      7c: d37bea67     	lsl	x7, x19, #5
      80: fa411848     	ccmp	x2, #0x1, #0x8, ne
      84: d37df1b0     	lsl	x16, x13, #3
      88: d37ef5b4     	lsl	x20, x13, #2
      8c: aa1f03e8     	mov	x8, xzr
      90: 1a9fa7f5     	cset	w21, lt
      94: 91020081     	add	x1, x4, #0x80
      98: 91008097     	add	x23, x4, #0x20
      9c: f9000ff0     	str	x16, [sp, #0x18]
      a0: 3d800bf2     	str	q18, [sp, #0x20]
      a4: 1400000e     	b	0xdc <sgemm_micro_2x2+0xdc>
      a8: bd400322     	ldr	s2, [x25]
      ac: 1f120821     	fmadd	s1, s1, s18, s2
      b0: bd000321     	str	s1, [x25]
      b4: bd400301     	ldr	s1, [x24]
      b8: 1f120400     	fmadd	s0, s0, s18, s1
      bc: bd000300     	str	s0, [x24]
      c0: 91000508     	add	x8, x8, #0x1
      c4: 8b0a0084     	add	x4, x4, x10
      c8: 8b0c00a5     	add	x5, x5, x12
      cc: eb0f011f     	cmp	x8, x15
      d0: 8b0a0021     	add	x1, x1, x10
      d4: 8b0a02f7     	add	x23, x23, x10
      d8: 54002dc0     	b.eq	0x690 <sgemm_micro_2x2+0x690>
      dc: 8b0608b8     	add	x24, x5, x6, lsl #2
      e0: f100081f     	cmp	x0, #0x2
      e4: 5400272b     	b.lt	0x5c8 <sgemm_micro_2x2+0x5c8>
      e8: aa1f03fb     	mov	x27, xzr
      ec: 8b07009c     	add	x28, x4, x7
      f0: aa0303fa     	mov	x26, x3
      f4: aa0503f9     	mov	x25, x5
      f8: 1400000b     	b	0x124 <sgemm_micro_2x2+0x124>
      fc: 8b0e035a     	add	x26, x26, x14
     100: fd400320     	ldr	d0, [x25]
     104: 9100077b     	add	x27, x27, #0x1
     108: eb11037f     	cmp	x27, x17
     10c: 0f921020     	fmla	v0.2s, v1.2s, v18.s[0]
     110: fc008720     	str	d0, [x25], #0x8
     114: fd400300     	ldr	d0, [x24]
     118: 0f921040     	fmla	v0.2s, v2.2s, v18.s[0]
     11c: fc008700     	str	d0, [x24], #0x8
     120: 54002580     	b.eq	0x5d0 <sgemm_micro_2x2+0x5d0>
     124: 2f00e401     	movi	d1, #0000000000000000
     128: f100105f     	cmp	x2, #0x4
     12c: 5400012b     	b.lt	0x150 <sgemm_micro_2x2+0x150>
     130: f1001d7f     	cmp	x11, #0x7
     134: 54000168     	b.hi	0x160 <sgemm_micro_2x2+0x160>
     138: 2f00e401     	movi	d1, #0000000000000000
     13c: 2f00e402     	movi	d2, #0000000000000000
     140: aa1f03f6     	mov	x22, xzr
     144: aa0403f0     	mov	x16, x4
     148: aa1a03fd     	mov	x29, x26
     14c: 140000f9     	b	0x530 <sgemm_micro_2x2+0x530>
     150: 2f00e402     	movi	d2, #0000000000000000
     154: aa0403f0     	mov	x16, x4
     158: b5002169     	cbnz	x9, 0x584 <sgemm_micro_2x2+0x584>
     15c: 17ffffe9     	b	0x100 <sgemm_micro_2x2+0x100>
     160: 6f00e402     	movi	v2.2d, #0000000000000000
     164: 6f00e410     	movi	v16.2d, #0000000000000000
     168: 8b07035d     	add	x29, x26, x7
     16c: 6f00e406     	movi	v6.2d, #0000000000000000
     170: 6f00e407     	movi	v7.2d, #0000000000000000
     174: 9102035e     	add	x30, x26, #0x80
     178: 6f00e404     	movi	v4.2d, #0000000000000000
     17c: 6f00e405     	movi	v5.2d, #0000000000000000
     180: aa1303f0     	mov	x16, x19
     184: 6f00e41a     	movi	v26.2d, #0000000000000000
     188: 6f00e403     	movi	v3.2d, #0000000000000000
     18c: aa0103f6     	mov	x22, x1
     190: ad7f07c0     	ldp	q0, q1, [x30, #-0x20]
     194: f1002210     	subs	x16, x16, #0x8
     198: ad432bd4     	ldp	q20, q10, [x30, #0x60]
     19c: 3dc013c9     	ldr	q9, [x30, #0x40]
     1a0: 3dc003c8     	ldr	q8, [x30]
     1a4: 3cdc02dd     	ldur	q29, [x22, #-0x40]
     1a8: 3cda02cf     	ldur	q15, [x22, #-0x60]
     1ac: 3d804be1     	str	q1, [sp, #0x120]
     1b0: 3cd802ce     	ldur	q14, [x22, #-0x80]
     1b4: 4e943932     	zip1	v18.4s, v9.4s, v20.4s
     1b8: ad7e07d1     	ldp	q17, q1, [x30, #-0x40]
     1bc: 3d8057e1     	str	q1, [sp, #0x150]
     1c0: ad7d07cd     	ldp	q13, q1, [x30, #-0x60]
     1c4: 4e803a2b     	zip1	v11.4s, v17.4s, v0.4s
     1c8: 6e124137     	ext	v23.16b, v9.16b, v18.16b, #0x8
     1cc: 4e807a38     	zip2	v24.4s, v17.4s, v0.4s
     1d0: ad07abe1     	stp	q1, q10, [sp, #0xf0]
     1d4: ad7c07dc     	ldp	q28, q1, [x30, #-0x80]
     1d8: 3d803be1     	str	q1, [sp, #0xe0]
     1dc: 3dc017c1     	ldr	q1, [x30, #0x50]
     1e0: 4e8d3b99     	zip1	v25.4s, v28.4s, v13.4s
     1e4: 4e8d5b93     	uzp2	v19.4s, v28.4s, v13.4s
     1e8: 4e8d6b8c     	trn2	v12.4s, v28.4s, v13.4s
     1ec: 3d804fe1     	str	q1, [sp, #0x130]
     1f0: ad4107d5     	ldp	q21, q1, [x30, #0x20]
     1f4: 3d8053e1     	str	q1, [sp, #0x140]
     1f8: 6e0b4221     	ext	v1.16b, v17.16b, v11.16b, #0x8
     1fc: 4e95691b     	trn2	v27.4s, v8.4s, v21.4s
     200: 6e1c4411     	mov	v17.s[3], v0.s[2]
     204: 4e8d7b80     	zip2	v0.4s, v28.4s, v13.4s
     208: 4e95790d     	zip2	v13.4s, v8.4s, v21.4s
     20c: 4e9c5a7c     	uzp2	v28.4s, v19.4s, v28.4s
     210: 4e95391f     	zip1	v31.4s, v8.4s, v21.4s
     214: 4e955915     	uzp2	v21.4s, v8.4s, v21.4s
     218: 6e18456c     	mov	v12.d[1], v11.d[1]
     21c: 4ebd1fab     	mov	v11.16b, v29.16b
     220: 3d8047e1     	str	q1, [sp, #0x110]
     224: 3cde02c1     	ldur	q1, [x22, #-0x20]
     228: 6e18465b     	mov	v27.d[1], v18.d[1]
     22c: ad48cbfe     	ldp	q30, q18, [sp, #0x110]
     230: 6e184620     	mov	v0.d[1], v17.d[1]
     234: 3d802fe1     	str	q1, [sp, #0xb0]
     238: 4e813bb6     	zip1	v22.4s, v29.4s, v1.4s
     23c: 4e947921     	zip2	v1.4s, v9.4s, v20.4s
     240: 6e1847d9     	mov	v25.d[1], v30.d[1]
     244: 6e1c4689     	mov	v9.s[3], v20.s[2]
     248: 4e8f39d4     	zip1	v20.4s, v14.4s, v15.4s
     24c: 6e1846ff     	mov	v31.d[1], v23.d[1]
     250: 4e8f69d7     	trn2	v23.4s, v14.4s, v15.4s
     254: 6e18471c     	mov	v28.d[1], v24.d[1]
     258: ad0603e1     	stp	q1, q0, [sp, #0xc0]
     25c: 3dc04fe0     	ldr	q0, [sp, #0x130]
     260: 3dc01ade     	ldr	q30, [x22, #0x60]
     264: 6e1643a1     	ext	v1.16b, v29.16b, v22.16b, #0x8
     268: 3d8013f9     	str	q25, [sp, #0x40]
     26c: 3dc057f9     	ldr	q25, [sp, #0x150]
     270: 6e18452d     	mov	v13.d[1], v9.d[1]
     274: 6e1846d7     	mov	v23.d[1], v22.d[1]
     278: 4e8a3818     	zip1	v24.4s, v0.4s, v10.4s
     27c: 3d802bff     	str	q31, [sp, #0xa0]
     280: 4e923b33     	zip1	v19.4s, v25.4s, v18.4s
     284: 3dc007df     	ldr	q31, [x30, #0x10]
     288: 3dc053ea     	ldr	q10, [sp, #0x140]
     28c: 6e184434     	mov	v20.d[1], v1.d[1]
     290: 4e885aa1     	uzp2	v1.4s, v21.4s, v8.4s
     294: 3dc012d2     	ldr	q18, [x22, #0x40]
     298: 4e8a3bf6     	zip1	v22.4s, v31.4s, v10.4s
     29c: 3d8047ed     	str	q13, [sp, #0x110]
     2a0: 3dc00ad5     	ldr	q21, [x22, #0x20]
     2a4: 4e2ccee2     	fmla	v2.4s, v23.4s, v12.4s
     2a8: 4e9e3a4d     	zip1	v13.4s, v18.4s, v30.4s
     2ac: 3d800fff     	str	q31, [sp, #0x30]
     2b0: ad046ff3     	stp	q19, q27, [sp, #0x80]
     2b4: ad4727fb     	ldp	q27, q9, [sp, #0xe0]
     2b8: 4e34cd84     	fmla	v4.4s, v12.4s, v20.4s
     2bc: 910403de     	add	x30, x30, #0x100
     2c0: 4e893b71     	zip1	v17.4s, v27.4s, v9.4s
     2c4: 4e896b68     	trn2	v8.4s, v27.4s, v9.4s
     2c8: ad0307f1     	stp	q17, q1, [sp, #0x60]
     2cc: 6e134331     	ext	v17.16b, v25.16b, v19.16b, #0x8
     2d0: 6e0d4241     	ext	v1.16b, v18.16b, v13.16b, #0x8
     2d4: 4e8f59d3     	uzp2	v19.4s, v14.4s, v15.4s
     2d8: 4e8f79cf     	zip2	v15.4s, v14.4s, v15.4s
     2dc: 3d8017f1     	str	q17, [sp, #0x50]
     2e0: 3dc013f1     	ldr	q17, [sp, #0x40]
     2e4: 4e8e5a73     	uzp2	v19.4s, v19.4s, v14.4s
     2e8: 4e31ce9a     	fmla	v26.4s, v20.4s, v17.4s
     2ec: 4e31cee6     	fmla	v6.4s, v23.4s, v17.4s
     2f0: 6e184011     	ext	v17.16b, v0.16b, v24.16b, #0x8
     2f4: 4e8a6bf7     	trn2	v23.4s, v31.4s, v10.4s
     2f8: 3dc002d4     	ldr	q20, [x22]
     2fc: ad45e7ff     	ldp	q31, q25, [sp, #0xb0]
     300: 4e953a80     	zip1	v0.4s, v20.4s, v21.4s
     304: 4e956a8a     	trn2	v10.4s, v20.4s, v21.4s
     308: 6e184636     	mov	v22.d[1], v17.d[1]
     30c: 3dc023f1     	ldr	q17, [sp, #0x80]
     310: 6e184717     	mov	v23.d[1], v24.d[1]
     314: 6e1c47eb     	mov	v11.s[3], v31.s[2]
     318: 4e9f7bbd     	zip2	v29.4s, v29.4s, v31.4s
     31c: 6e184628     	mov	v8.d[1], v17.d[1]
     320: ad4333ff     	ldp	q31, q12, [sp, #0x60]
     324: 6e184420     	mov	v0.d[1], v1.d[1]
     328: 3dc04be1     	ldr	q1, [sp, #0x120]
     32c: 6e1845aa     	mov	v10.d[1], v13.d[1]
     330: 3dc016cd     	ldr	q13, [x22, #0x50]
     334: ad05dbf7     	stp	q23, q22, [sp, #0xb0]
     338: 3dc057f6     	ldr	q22, [sp, #0x150]
     33c: 3cdd02d7     	ldur	q23, [x22, #-0x30]
     340: 6e18456f     	mov	v15.d[1], v11.d[1]
     344: 6e1847b3     	mov	v19.d[1], v29.d[1]
     348: 3dc037eb     	ldr	q11, [sp, #0xd0]
     34c: 4eb61ed1     	mov	v17.16b, v22.16b
     350: 4e817ad6     	zip2	v22.4s, v22.4s, v1.4s
     354: 3cdb02dd     	ldur	q29, [x22, #-0x50]
     358: 6e18472c     	mov	v12.d[1], v25.d[1]
     35c: 3dc017f9     	ldr	q25, [sp, #0x50]
     360: 6e1c4431     	mov	v17.s[3], v1.s[2]
     364: ad44e3e1     	ldp	q1, q24, [sp, #0x90]
     368: 3d8057f6     	str	q22, [sp, #0x150]
     36c: 3cdf02d6     	ldur	q22, [x22, #-0x10]
     370: 4e2bcdfa     	fmla	v26.4s, v15.4s, v11.4s
     374: 4e2fcf84     	fmla	v4.4s, v28.4s, v15.4s
     378: 3dc04fef     	ldr	q15, [sp, #0x130]
     37c: 4e2bce66     	fmla	v6.4s, v19.4s, v11.4s
     380: 4e38cc03     	fmla	v3.4s, v0.4s, v24.4s
     384: 4e20cc25     	fmla	v5.4s, v1.4s, v0.4s
     388: 4e955a80     	uzp2	v0.4s, v20.4s, v21.4s
     38c: 4e38cd47     	fmla	v7.4s, v10.4s, v24.4s
     390: 4e9e7a58     	zip2	v24.4s, v18.4s, v30.4s
     394: 6e1c47d2     	mov	v18.s[3], v30.s[2]
     398: 4e957a95     	zip2	v21.4s, v20.4s, v21.4s
     39c: 4e21cd50     	fmla	v16.4s, v10.4s, v1.4s
     3a0: 4e963aea     	zip1	v10.4s, v23.4s, v22.4s
     3a4: 4ebb1f61     	mov	v1.16b, v27.16b
     3a8: 4e895b7b     	uzp2	v27.4s, v27.4s, v9.4s
     3ac: 3cd902de     	ldur	q30, [x22, #-0x70]
     3b0: 4e945800     	uzp2	v0.4s, v0.4s, v20.4s
     3b4: 4e3cce62     	fmla	v2.4s, v19.4s, v28.4s
     3b8: 3d804bf1     	str	q17, [sp, #0x120]
     3bc: 4e9d3bcb     	zip1	v11.4s, v30.4s, v29.4s
     3c0: 4e9d6bce     	trn2	v14.4s, v30.4s, v29.4s
     3c4: 3dc01ed4     	ldr	q20, [x22, #0x70]
     3c8: 6e184655     	mov	v21.d[1], v18.d[1]
     3cc: 3dc043f2     	ldr	q18, [sp, #0x100]
     3d0: 6e0a42fc     	ext	v28.16b, v23.16b, v10.16b, #0x8
     3d4: 4e897833     	zip2	v19.4s, v1.4s, v9.4s
     3d8: 6e18473f     	mov	v31.d[1], v25.d[1]
     3dc: 3dc00ff9     	ldr	q25, [sp, #0x30]
     3e0: 6e184700     	mov	v0.d[1], v24.d[1]
     3e4: 4e9279f1     	zip2	v17.4s, v15.4s, v18.4s
     3e8: 6e1c464f     	mov	v15.s[3], v18.s[2]
     3ec: 4e815b72     	uzp2	v18.4s, v27.4s, v1.4s
     3f0: 3dc047e1     	ldr	q1, [sp, #0x110]
     3f4: 4e9439b8     	zip1	v24.4s, v13.4s, v20.4s
     3f8: 6e18478b     	mov	v11.d[1], v28.d[1]
     3fc: 6e18454e     	mov	v14.d[1], v10.d[1]
     400: 4e35cd85     	fmla	v5.4s, v12.4s, v21.4s
     404: 4e21cea3     	fmla	v3.4s, v21.4s, v1.4s
     408: 4e9d5bca     	uzp2	v10.4s, v30.4s, v29.4s
     40c: 3dc00edb     	ldr	q27, [x22, #0x30]
     410: 4e21cc07     	fmla	v7.4s, v0.4s, v1.4s
     414: 3dc053e1     	ldr	q1, [sp, #0x140]
     418: 3dc006dc     	ldr	q28, [x22, #0x10]
     41c: 3d8037f1     	str	q17, [sp, #0xd0]
     420: 4e967af1     	zip2	v17.4s, v23.4s, v22.4s
     424: 6e1c46d7     	mov	v23.s[3], v22.s[2]
     428: 4e815b35     	uzp2	v21.4s, v25.4s, v1.4s
     42c: 4e9d7bdd     	zip2	v29.4s, v30.4s, v29.4s
     430: 4e2ccc10     	fmla	v16.4s, v0.4s, v12.4s
     434: 4e9b3b80     	zip1	v0.4s, v28.4s, v27.4s
     438: 6e1841ac     	ext	v12.16b, v13.16b, v24.16b, #0x8
     43c: 4e3fcd7a     	fmla	v26.4s, v11.4s, v31.4s
     440: 4e2bcd04     	fmla	v4.4s, v8.4s, v11.4s
     444: 4e9b6b89     	trn2	v9.4s, v28.4s, v27.4s
     448: 4e9b5b8b     	uzp2	v11.4s, v28.4s, v27.4s
     44c: 4e3fcdc6     	fmla	v6.4s, v14.4s, v31.4s
     450: 4e9e595e     	uzp2	v30.4s, v10.4s, v30.4s
     454: 4ead1dbf     	mov	v31.16b, v13.16b
     458: 4e995ab5     	uzp2	v21.4s, v21.4s, v25.4s
     45c: 6e1846fd     	mov	v29.d[1], v23.d[1]
     460: 3dc037f7     	ldr	q23, [sp, #0xd0]
     464: 4e817b36     	zip2	v22.4s, v25.4s, v1.4s
     468: 6e184580     	mov	v0.d[1], v12.d[1]
     46c: 4e9b7b9b     	zip2	v27.4s, v28.4s, v27.4s
     470: 6e1c469f     	mov	v31.s[3], v20.s[2]
     474: 4e9479b4     	zip2	v20.4s, v13.4s, v20.4s
     478: 6e184709     	mov	v9.d[1], v24.d[1]
     47c: 4e9c5961     	uzp2	v1.4s, v11.4s, v28.4s
     480: 3dc04bf8     	ldr	q24, [sp, #0x120]
     484: 6e18463e     	mov	v30.d[1], v17.d[1]
     488: 6e1846f5     	mov	v21.d[1], v23.d[1]
     48c: ad45c7f7     	ldp	q23, q17, [sp, #0xb0]
     490: 6e184713     	mov	v19.d[1], v24.d[1]
     494: 3dc057f8     	ldr	q24, [sp, #0x150]
     498: 4e28cdc2     	fmla	v2.4s, v14.4s, v8.4s
     49c: 6e1845f6     	mov	v22.d[1], v15.d[1]
     4a0: 6e1847fb     	mov	v27.d[1], v31.d[1]
     4a4: 910402d6     	add	x22, x22, #0x100
     4a8: 6e184712     	mov	v18.d[1], v24.d[1]
     4ac: 4e31cc03     	fmla	v3.4s, v0.4s, v17.4s
     4b0: 4e20cee5     	fmla	v5.4s, v23.4s, v0.4s
     4b4: 4e31cd27     	fmla	v7.4s, v9.4s, v17.4s
     4b8: 4e37cd30     	fmla	v16.4s, v9.4s, v23.4s
     4bc: 6e184681     	mov	v1.d[1], v20.d[1]
     4c0: 4e33cfba     	fmla	v26.4s, v29.4s, v19.4s
     4c4: 4e33cfc6     	fmla	v6.4s, v30.4s, v19.4s
     4c8: 4e3dce44     	fmla	v4.4s, v18.4s, v29.4s
     4cc: 4e32cfc2     	fmla	v2.4s, v30.4s, v18.4s
     4d0: 4e36cf63     	fmla	v3.4s, v27.4s, v22.4s
     4d4: 4e3bcea5     	fmla	v5.4s, v21.4s, v27.4s
     4d8: 4e36cc27     	fmla	v7.4s, v1.4s, v22.4s
     4dc: 4e35cc30     	fmla	v16.4s, v1.4s, v21.4s
     4e0: 54ffe581     	b.ne	0x190 <sgemm_micro_2x2+0x190>
     4e4: 4e22d600     	fadd	v0.4s, v16.4s, v2.4s
     4e8: 4e26d4e1     	fadd	v1.4s, v7.4s, v6.4s
     4ec: 3dc00bf2     	ldr	q18, [sp, #0x20]
     4f0: 4e24d4a2     	fadd	v2.4s, v5.4s, v4.4s
     4f4: 4e3ad463     	fadd	v3.4s, v3.4s, v26.4s
     4f8: eb13017f     	cmp	x11, x19
     4fc: aa1c03f0     	mov	x16, x28
     500: aa1303f6     	mov	x22, x19
     504: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     508: 6e21d421     	faddp	v1.4s, v1.4s, v1.4s
     50c: 6e22d444     	faddp	v4.4s, v2.4s, v2.4s
     510: 6e23d463     	faddp	v3.4s, v3.4s, v3.4s
     514: 7e30d800     	faddp	s0, v0.2s
     518: 7e30d822     	faddp	s2, v1.2s
     51c: 7e30d884     	faddp	s4, v4.2s
     520: 7e30d861     	faddp	s1, v3.2s
     524: 6e0c0402     	mov	v2.s[1], v0.s[0]
     528: 6e0c0481     	mov	v1.s[1], v4.s[0]
     52c: 54000280     	b.eq	0x57c <sgemm_micro_2x2+0x57c>
     530: cb160176     	sub	x22, x11, x22
     534: 2d400e00     	ldp	s0, s3, [x16]
     538: f10006d6     	subs	x22, x22, #0x1
     53c: 6d4017a4     	ldp	d4, d5, [x29]
     540: 0f801081     	fmla	v1.2s, v4.2s, v0.s[0]
     544: 0f831082     	fmla	v2.2s, v4.2s, v3.s[0]
     548: 2d410e00     	ldp	s0, s3, [x16, #0x8]
     54c: 0f8010a1     	fmla	v1.2s, v5.2s, v0.s[0]
     550: 0f8310a2     	fmla	v2.2s, v5.2s, v3.s[0]
     554: 2d420e00     	ldp	s0, s3, [x16, #0x10]
     558: 6d4117a4     	ldp	d4, d5, [x29, #0x10]
     55c: 910083bd     	add	x29, x29, #0x20
     560: 0f801081     	fmla	v1.2s, v4.2s, v0.s[0]
     564: 0f831082     	fmla	v2.2s, v4.2s, v3.s[0]
     568: 2d430e00     	ldp	s0, s3, [x16, #0x18]
     56c: 91008210     	add	x16, x16, #0x20
     570: 0f8010a1     	fmla	v1.2s, v5.2s, v0.s[0]
     574: 0f8310a2     	fmla	v2.2s, v5.2s, v3.s[0]
     578: 54fffde1     	b.ne	0x534 <sgemm_micro_2x2+0x534>
     57c: 8b12035a     	add	x26, x26, x18
     580: b4ffdc09     	cbz	x9, 0x100 <sgemm_micro_2x2+0x100>
     584: 2d401203     	ldp	s3, s4, [x16]
     588: f100053f     	cmp	x9, #0x1
     58c: fd400340     	ldr	d0, [x26]
     590: 0f831001     	fmla	v1.2s, v0.2s, v3.s[0]
     594: 0f841002     	fmla	v2.2s, v0.2s, v4.s[0]
     598: 54ffdb20     	b.eq	0xfc <sgemm_micro_2x2+0xfc>
     59c: 2d411203     	ldp	s3, s4, [x16, #0x8]
     5a0: f100093f     	cmp	x9, #0x2
     5a4: fd400740     	ldr	d0, [x26, #0x8]
     5a8: 0f831001     	fmla	v1.2s, v0.2s, v3.s[0]
     5ac: 0f841002     	fmla	v2.2s, v0.2s, v4.s[0]
     5b0: 54ffda60     	b.eq	0xfc <sgemm_micro_2x2+0xfc>
     5b4: 2d421203     	ldp	s3, s4, [x16, #0x10]
     5b8: fd400b40     	ldr	d0, [x26, #0x10]
     5bc: 0f831001     	fmla	v1.2s, v0.2s, v3.s[0]
     5c0: 0f841002     	fmla	v2.2s, v0.2s, v4.s[0]
     5c4: 17fffece     	b	0xfc <sgemm_micro_2x2+0xfc>
     5c8: aa0503f9     	mov	x25, x5
     5cc: aa0303fa     	mov	x26, x3
     5d0: 3707d795     	tbnz	w21, #0x0, 0xc0 <sgemm_micro_2x2+0xc0>
     5d4: f100205f     	cmp	x2, #0x8
     5d8: 540000e2     	b.hs	0x5f4 <sgemm_micro_2x2+0x5f4>
     5dc: aa1f03fb     	mov	x27, xzr
     5e0: 2f00e400     	movi	d0, #0000000000000000
     5e4: 2f00e401     	movi	d1, #0000000000000000
     5e8: aa0403f0     	mov	x16, x4
     5ec: aa1a03f6     	mov	x22, x26
     5f0: 14000020     	b	0x670 <sgemm_micro_2x2+0x670>
     5f4: 6f00e400     	movi	v0.2d, #0000000000000000
     5f8: 6f00e403     	movi	v3.2d, #0000000000000000
     5fc: f9400ff0     	ldr	x16, [sp, #0x18]
     600: 6f00e401     	movi	v1.2d, #0000000000000000
     604: 6f00e402     	movi	v2.2d, #0000000000000000
     608: 8b140356     	add	x22, x26, x20
     60c: 8b100090     	add	x16, x4, x16
     610: 9100435a     	add	x26, x26, #0x10
     614: aa0d03fb     	mov	x27, x13
     618: aa1703fc     	mov	x28, x23
     61c: d100839d     	sub	x29, x28, #0x20
     620: 4c408b86     	ld2	{ v6.4s, v7.4s }, [x28]
     624: f100237b     	subs	x27, x27, #0x8
     628: 9101039c     	add	x28, x28, #0x40
     62c: ad7fc750     	ldp	q16, q17, [x26, #-0x10]
     630: 9100835a     	add	x26, x26, #0x20
     634: 4c408ba4     	ld2	{ v4.4s, v5.4s }, [x29]
     638: 4e31ccc2     	fmla	v2.4s, v6.4s, v17.4s
     63c: 4e31cce3     	fmla	v3.4s, v7.4s, v17.4s
     640: 4e30cc81     	fmla	v1.4s, v4.4s, v16.4s
     644: 4e30cca0     	fmla	v0.4s, v5.4s, v16.4s
     648: 54fffea1     	b.ne	0x61c <sgemm_micro_2x2+0x61c>
     64c: 4e20d460     	fadd	v0.4s, v3.4s, v0.4s
     650: 4e21d441     	fadd	v1.4s, v2.4s, v1.4s
     654: eb0201bf     	cmp	x13, x2
     658: aa0d03fb     	mov	x27, x13
     65c: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     660: 6e21d421     	faddp	v1.4s, v1.4s, v1.4s
     664: 7e30d800     	faddp	s0, v0.2s
     668: 7e30d821     	faddp	s1, v1.2s
     66c: 54ffd1e0     	b.eq	0xa8 <sgemm_micro_2x2+0xa8>
     670: cb1b005a     	sub	x26, x2, x27
     674: 2cc11203     	ldp	s3, s4, [x16], #0x8
     678: bc4046c2     	ldr	s2, [x22], #0x4
     67c: f100075a     	subs	x26, x26, #0x1
     680: 1f020461     	fmadd	s1, s3, s2, s1
     684: 1f020080     	fmadd	s0, s4, s2, s0
     688: 54ffff61     	b.ne	0x674 <sgemm_micro_2x2+0x674>
     68c: 17fffe87     	b	0xa8 <sgemm_micro_2x2+0xa8>
     690: f9400be8     	ldr	x8, [sp, #0x10]
     694: 36001308     	tbz	w8, #0x0, 0x8f4 <sgemm_micro_2x2+0x8f4>
     698: f100081f     	cmp	x0, #0x2
     69c: 540008eb     	b.lt	0x7b8 <sgemm_micro_2x2+0x7b8>
     6a0: 8b40fc08     	add	x8, x0, x0, lsr #63
     6a4: f100045f     	cmp	x2, #0x1
     6a8: 9341fd0c     	asr	x12, x8, #1
     6ac: 54000a8b     	b.lt	0x7fc <sgemm_micro_2x2+0x7fc>
     6b0: 927dec49     	and	x9, x2, #0x7ffffffffffffff8
     6b4: d37df04e     	lsl	x14, x2, #3
     6b8: aa1f03ed     	mov	x13, xzr
     6bc: d37ef52b     	lsl	x11, x9, #2
     6c0: d37df12f     	lsl	x15, x9, #3
     6c4: 91008070     	add	x16, x3, #0x20
     6c8: 8b0301ca     	add	x10, x14, x3
     6cc: 91004091     	add	x17, x4, #0x10
     6d0: 8b0b0088     	add	x8, x4, x11
     6d4: 91004152     	add	x18, x10, #0x10
     6d8: 1400000a     	b	0x700 <sgemm_micro_2x2+0x700>
     6dc: fd4000a1     	ldr	d1, [x5]
     6e0: 910005ad     	add	x13, x13, #0x1
     6e4: 8b0e0063     	add	x3, x3, x14
     6e8: eb0c01bf     	cmp	x13, x12
     6ec: 8b0e0152     	add	x18, x10, x14
     6f0: 8b0e0210     	add	x16, x16, x14
     6f4: 0f921001     	fmla	v1.2s, v0.2s, v18.s[0]
     6f8: fc0084a1     	str	d1, [x5], #0x8
     6fc: 54000720     	b.eq	0x7e0 <sgemm_micro_2x2+0x7e0>
     700: f100205f     	cmp	x2, #0x8
     704: aa1203ea     	mov	x10, x18
     708: 540000c2     	b.hs	0x720 <sgemm_micro_2x2+0x720>
     70c: aa1f03e6     	mov	x6, xzr
     710: 2f00e400     	movi	d0, #0000000000000000
     714: aa0403e1     	mov	x1, x4
     718: aa0303f2     	mov	x18, x3
     71c: 14000020     	b	0x79c <sgemm_micro_2x2+0x79c>
     720: 6f00e400     	movi	v0.2d, #0000000000000000
     724: 6f00e403     	movi	v3.2d, #0000000000000000
     728: 8b0f0072     	add	x18, x3, x15
     72c: 6f00e401     	movi	v1.2d, #0000000000000000
     730: 6f00e402     	movi	v2.2d, #0000000000000000
     734: aa0903e1     	mov	x1, x9
     738: aa1103e6     	mov	x6, x17
     73c: aa1003e7     	mov	x7, x16
     740: d10080f3     	sub	x19, x7, #0x20
     744: 4c4088e6     	ld2	{ v6.4s, v7.4s }, [x7]
     748: f1002021     	subs	x1, x1, #0x8
     74c: 910100e7     	add	x7, x7, #0x40
     750: ad7fc4d0     	ldp	q16, q17, [x6, #-0x10]
     754: 910080c6     	add	x6, x6, #0x20
     758: 4c408a64     	ld2	{ v4.4s, v5.4s }, [x19]
     75c: 4e26ce22     	fmla	v2.4s, v17.4s, v6.4s
     760: 4e31cce3     	fmla	v3.4s, v7.4s, v17.4s
     764: 4e24ce01     	fmla	v1.4s, v16.4s, v4.4s
     768: 4e30cca0     	fmla	v0.4s, v5.4s, v16.4s
     76c: 54fffea1     	b.ne	0x740 <sgemm_micro_2x2+0x740>
     770: 4e20d460     	fadd	v0.4s, v3.4s, v0.4s
     774: 4e21d441     	fadd	v1.4s, v2.4s, v1.4s
     778: eb02013f     	cmp	x9, x2
     77c: aa0803e1     	mov	x1, x8
     780: aa0903e6     	mov	x6, x9
     784: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     788: 6e21d421     	faddp	v1.4s, v1.4s, v1.4s
     78c: 7e30d802     	faddp	s2, v0.2s
     790: 7e30d820     	faddp	s0, v1.2s
     794: 6e0c0440     	mov	v0.s[1], v2.s[0]
     798: 54fffa20     	b.eq	0x6dc <sgemm_micro_2x2+0x6dc>
     79c: cb060046     	sub	x6, x2, x6
     7a0: bc404421     	ldr	s1, [x1], #0x4
     7a4: f10004c6     	subs	x6, x6, #0x1
     7a8: fc408642     	ldr	d2, [x18], #0x8
     7ac: 0f811040     	fmla	v0.2s, v2.2s, v1.s[0]
     7b0: 54ffff81     	b.ne	0x7a0 <sgemm_micro_2x2+0x7a0>
     7b4: 17ffffca     	b	0x6dc <sgemm_micro_2x2+0x6dc>
     7b8: 360009e0     	tbz	w0, #0x0, 0x8f4 <sgemm_micro_2x2+0x8f4>
     7bc: f100045f     	cmp	x2, #0x1
     7c0: 5400026b     	b.lt	0x80c <sgemm_micro_2x2+0x80c>
     7c4: f100205f     	cmp	x2, #0x8
     7c8: 54000262     	b.hs	0x814 <sgemm_micro_2x2+0x814>
     7cc: aa1f03e9     	mov	x9, xzr
     7d0: 2f00e400     	movi	d0, #0000000000000000
     7d4: aa0403e8     	mov	x8, x4
     7d8: aa0303ea     	mov	x10, x3
     7dc: 14000024     	b	0x86c <sgemm_micro_2x2+0x86c>
     7e0: 360008a0     	tbz	w0, #0x0, 0x8f4 <sgemm_micro_2x2+0x8f4>
     7e4: f1001c5f     	cmp	x2, #0x7
     7e8: 54000508     	b.hi	0x888 <sgemm_micro_2x2+0x888>
     7ec: 2f00e400     	movi	d0, #0000000000000000
     7f0: aa1f03e9     	mov	x9, xzr
     7f4: aa0403e8     	mov	x8, x4
     7f8: 14000036     	b	0x8d0 <sgemm_micro_2x2+0x8d0>
     7fc: 360007c0     	tbz	w0, #0x0, 0x8f4 <sgemm_micro_2x2+0x8f4>
     800: 2f00e400     	movi	d0, #0000000000000000
     804: 8b0c0ca5     	add	x5, x5, x12, lsl #3
     808: 14000038     	b	0x8e8 <sgemm_micro_2x2+0x8e8>
     80c: 2f00e400     	movi	d0, #0000000000000000
     810: 14000036     	b	0x8e8 <sgemm_micro_2x2+0x8e8>
     814: 927dec49     	and	x9, x2, #0x7ffffffffffffff8
     818: 6f00e400     	movi	v0.2d, #0000000000000000
     81c: 6f00e401     	movi	v1.2d, #0000000000000000
     820: d37ef52a     	lsl	x10, x9, #2
     824: 9100406b     	add	x11, x3, #0x10
     828: 9100408c     	add	x12, x4, #0x10
     82c: aa0903ed     	mov	x13, x9
     830: 8b0a0088     	add	x8, x4, x10
     834: 8b0a006a     	add	x10, x3, x10
     838: ad7f8d62     	ldp	q2, q3, [x11, #-0x10]
     83c: f10021ad     	subs	x13, x13, #0x8
     840: ad7f9584     	ldp	q4, q5, [x12, #-0x10]
     844: 9100816b     	add	x11, x11, #0x20
     848: 9100818c     	add	x12, x12, #0x20
     84c: 4e22cc80     	fmla	v0.4s, v4.4s, v2.4s
     850: 4e23cca1     	fmla	v1.4s, v5.4s, v3.4s
     854: 54ffff21     	b.ne	0x838 <sgemm_micro_2x2+0x838>
     858: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
     85c: eb02013f     	cmp	x9, x2
     860: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     864: 7e30d800     	faddp	s0, v0.2s
     868: 54000400     	b.eq	0x8e8 <sgemm_micro_2x2+0x8e8>
     86c: cb090049     	sub	x9, x2, x9
     870: bc404541     	ldr	s1, [x10], #0x4
     874: f1000529     	subs	x9, x9, #0x1
     878: bc404502     	ldr	s2, [x8], #0x4
     87c: 1f010040     	fmadd	s0, s2, s1, s0
     880: 54ffff81     	b.ne	0x870 <sgemm_micro_2x2+0x870>
     884: 14000019     	b	0x8e8 <sgemm_micro_2x2+0x8e8>
     888: 6f00e400     	movi	v0.2d, #0000000000000000
     88c: 6f00e401     	movi	v1.2d, #0000000000000000
     890: 8b0b0063     	add	x3, x3, x11
     894: 9100408b     	add	x11, x4, #0x10
     898: aa0903ec     	mov	x12, x9
     89c: ad7f8d42     	ldp	q2, q3, [x10, #-0x10]
     8a0: f100218c     	subs	x12, x12, #0x8
     8a4: ad7f9564     	ldp	q4, q5, [x11, #-0x10]
     8a8: 9100814a     	add	x10, x10, #0x20
     8ac: 9100816b     	add	x11, x11, #0x20
     8b0: 4e22cc80     	fmla	v0.4s, v4.4s, v2.4s
     8b4: 4e23cca1     	fmla	v1.4s, v5.4s, v3.4s
     8b8: 54ffff21     	b.ne	0x89c <sgemm_micro_2x2+0x89c>
     8bc: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
     8c0: eb02013f     	cmp	x9, x2
     8c4: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
     8c8: 7e30d800     	faddp	s0, v0.2s
     8cc: 540000e0     	b.eq	0x8e8 <sgemm_micro_2x2+0x8e8>
     8d0: cb090049     	sub	x9, x2, x9
     8d4: bc404461     	ldr	s1, [x3], #0x4
     8d8: f1000529     	subs	x9, x9, #0x1
     8dc: bc404502     	ldr	s2, [x8], #0x4
     8e0: 1f010040     	fmadd	s0, s2, s1, s0
     8e4: 54ffff81     	b.ne	0x8d4 <sgemm_micro_2x2+0x8d4>
     8e8: bd4000a1     	ldr	s1, [x5]
     8ec: 1f120400     	fmadd	s0, s0, s18, s1
     8f0: bd0000a0     	str	s0, [x5]
     8f4: 2a1f03e0     	mov	w0, wzr
     8f8: 910583ff     	add	sp, sp, #0x160
     8fc: a9494ff4     	ldp	x20, x19, [sp, #0x90]
     900: a94857f6     	ldp	x22, x21, [sp, #0x80]
     904: a9475ff8     	ldp	x24, x23, [sp, #0x70]
     908: a94667fa     	ldp	x26, x25, [sp, #0x60]
     90c: a9456ffc     	ldp	x28, x27, [sp, #0x50]
     910: a9447bfd     	ldp	x29, x30, [sp, #0x40]
     914: 6d4323e9     	ldp	d9, d8, [sp, #0x30]
     918: 6d422beb     	ldp	d11, d10, [sp, #0x20]
     91c: 6d4133ed     	ldp	d13, d12, [sp, #0x10]
     920: 6cca3bef     	ldp	d15, d14, [sp], #0xa0
     924: d65f03c0     	ret
