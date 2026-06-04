
/tmp/sgemm_ncopy_4.o:	file format elf64-littleaarch64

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
      34: 9342fc2a     	asr	x10, x1, #2
      38: f100015f     	cmp	x10, #0x0
      3c: 5400062d     	b.le	0x100 <ASMNAME+0x100>
      40: aa0203e5     	mov	x5, x2
      44: 8b0300a6     	add	x6, x5, x3
      48: 8b0300c7     	add	x7, x6, x3
      4c: 8b0300e8     	add	x8, x7, x3
      50: 8b030102     	add	x2, x8, x3
      54: 9342fc09     	asr	x9, x0, #2
      58: f100013f     	cmp	x9, #0x0
      5c: 540002ad     	b.le	0xb0 <ASMNAME+0xb0>
      60: f98500a0     	prfm	pldl1keep, [x5, #0xa00]
      64: f98500c0     	prfm	pldl1keep, [x6, #0xa00]
      68: f98500e0     	prfm	pldl1keep, [x7, #0xa00]
      6c: f9850100     	prfm	pldl1keep, [x8, #0xa00]
      70: 3cc104a0     	ldr	q0, [x5], #0x10
      74: 3cc104c1     	ldr	q1, [x6], #0x10
      78: 3cc104e2     	ldr	q2, [x7], #0x10
      7c: 3cc10503     	ldr	q3, [x8], #0x10
      80: 4e81380c     	zip1	v12.4s, v0.4s, v1.4s
      84: 4e83384d     	zip1	v13.4s, v2.4s, v3.4s
      88: 4e81780e     	zip2	v14.4s, v0.4s, v1.4s
      8c: 4e83784f     	zip2	v15.4s, v2.4s, v3.4s
      90: 4ecd3988     	zip1	v8.2d, v12.2d, v13.2d
      94: 4ecd7989     	zip2	v9.2d, v12.2d, v13.2d
      98: 4ecf39ca     	zip1	v10.2d, v14.2d, v15.2d
      9c: 4ecf79cb     	zip2	v11.2d, v14.2d, v15.2d
      a0: 4c002888     	st1	{ v8.4s, v9.4s, v10.4s, v11.4s }, [x4]
      a4: 91010084     	add	x4, x4, #0x40
      a8: f1000529     	subs	x9, x9, #0x1
      ac: 54fffda1     	b.ne	0x60 <ASMNAME+0x60>
      b0: 92400409     	and	x9, x0, #0x3
      b4: f100013f     	cmp	x9, #0x0
      b8: 5400020d     	b.le	0xf8 <ASMNAME+0xf8>
      bc: d503201f     	nop
      c0: f98500a0     	prfm	pldl1keep, [x5, #0xa00]
      c4: f98500c0     	prfm	pldl1keep, [x6, #0xa00]
      c8: f98500e0     	prfm	pldl1keep, [x7, #0xa00]
      cc: f9850100     	prfm	pldl1keep, [x8, #0xa00]
      d0: bc4044a0     	ldr	s0, [x5], #0x4
      d4: bc4044c1     	ldr	s1, [x6], #0x4
      d8: bc4044e2     	ldr	s2, [x7], #0x4
      dc: bc404503     	ldr	s3, [x8], #0x4
      e0: 2d000480     	stp	s0, s1, [x4]
      e4: 91002084     	add	x4, x4, #0x8
      e8: 2d000c82     	stp	s2, s3, [x4]
      ec: 91002084     	add	x4, x4, #0x8
      f0: f1000529     	subs	x9, x9, #0x1
      f4: 54fffe61     	b.ne	0xc0 <ASMNAME+0xc0>
      f8: f100054a     	subs	x10, x10, #0x1
      fc: 54fffa21     	b.ne	0x40 <ASMNAME+0x40>
     100: f240043f     	tst	x1, #0x3
     104: 5400088d     	b.le	0x214 <ASMNAME+0x214>
     108: f27f003f     	tst	x1, #0x2
     10c: 540005ad     	b.le	0x1c0 <ASMNAME+0x1c0>
     110: aa0203e5     	mov	x5, x2
     114: 8b0300a6     	add	x6, x5, x3
     118: 8b0300c2     	add	x2, x6, x3
     11c: 9342fc09     	asr	x9, x0, #2
     120: f100013f     	cmp	x9, #0x0
     124: 540002ad     	b.le	0x178 <ASMNAME+0x178>
     128: d503201f     	nop
     12c: d503201f     	nop
     130: d503201f     	nop
     134: d503201f     	nop
     138: d503201f     	nop
     13c: d503201f     	nop
     140: f98500a0     	prfm	pldl1keep, [x5, #0xa00]
     144: f98500c0     	prfm	pldl1keep, [x6, #0xa00]
     148: 3cc104a0     	ldr	q0, [x5], #0x10
     14c: 3cc104c1     	ldr	q1, [x6], #0x10
     150: 4e81380c     	zip1	v12.4s, v0.4s, v1.4s
     154: 4e81780d     	zip2	v13.4s, v0.4s, v1.4s
     158: 4e080588     	dup	v8.2d, v12.d[0]
     15c: 4e180589     	dup	v9.2d, v12.d[1]
     160: 4e0805aa     	dup	v10.2d, v13.d[0]
     164: 4e1805ab     	dup	v11.2d, v13.d[1]
     168: 0c002888     	st1	{ v8.2s, v9.2s, v10.2s, v11.2s }, [x4]
     16c: 91008084     	add	x4, x4, #0x20
     170: f1000529     	subs	x9, x9, #0x1
     174: 54fffe61     	b.ne	0x140 <ASMNAME+0x140>
     178: 92400409     	and	x9, x0, #0x3
     17c: f100013f     	cmp	x9, #0x0
     180: 5400020d     	b.le	0x1c0 <ASMNAME+0x1c0>
     184: d503201f     	nop
     188: d503201f     	nop
     18c: d503201f     	nop
     190: d503201f     	nop
     194: d503201f     	nop
     198: d503201f     	nop
     19c: d503201f     	nop
     1a0: f98500a0     	prfm	pldl1keep, [x5, #0xa00]
     1a4: f98500c0     	prfm	pldl1keep, [x6, #0xa00]
     1a8: bc4044a0     	ldr	s0, [x5], #0x4
     1ac: bc4044c1     	ldr	s1, [x6], #0x4
     1b0: 2d000480     	stp	s0, s1, [x4]
     1b4: 91002084     	add	x4, x4, #0x8
     1b8: f1000529     	subs	x9, x9, #0x1
     1bc: 54ffff21     	b.ne	0x1a0 <ASMNAME+0x1a0>
     1c0: f240003f     	tst	x1, #0x1
     1c4: 5400028d     	b.le	0x214 <ASMNAME+0x214>
     1c8: aa0203e5     	mov	x5, x2
     1cc: 9342fc09     	asr	x9, x0, #2
     1d0: f100013f     	cmp	x9, #0x0
     1d4: 5400010d     	b.le	0x1f4 <ASMNAME+0x1f4>
     1d8: d503201f     	nop
     1dc: d503201f     	nop
     1e0: f98500a0     	prfm	pldl1keep, [x5, #0xa00]
     1e4: 3cc104a0     	ldr	q0, [x5], #0x10
     1e8: 3c810480     	str	q0, [x4], #0x10
     1ec: f1000529     	subs	x9, x9, #0x1
     1f0: 54ffff81     	b.ne	0x1e0 <ASMNAME+0x1e0>
     1f4: 92400409     	and	x9, x0, #0x3
     1f8: f100013f     	cmp	x9, #0x0
     1fc: 540000cd     	b.le	0x214 <ASMNAME+0x214>
     200: f98500a0     	prfm	pldl1keep, [x5, #0xa00]
     204: bc4044a0     	ldr	s0, [x5], #0x4
     208: bc004480     	str	s0, [x4], #0x4
     20c: f1000529     	subs	x9, x9, #0x1
     210: 54ffff81     	b.ne	0x200 <ASMNAME+0x200>
     214: d2800000     	mov	x0, #0x0                // =0
     218: 6d4027e8     	ldp	d8, d9, [sp]
     21c: 6d412fea     	ldp	d10, d11, [sp, #0x10]
     220: 6d4237ec     	ldp	d12, d13, [sp, #0x20]
     224: 6d433fee     	ldp	d14, d15, [sp, #0x30]
     228: 6d4447f0     	ldp	d16, d17, [sp, #0x40]
     22c: a9454ff2     	ldp	x18, x19, [sp, #0x50]
     230: a94657f4     	ldp	x20, x21, [sp, #0x60]
     234: a9475ff6     	ldp	x22, x23, [sp, #0x70]
     238: a94867f8     	ldp	x24, x25, [sp, #0x80]
     23c: a9496ffa     	ldp	x26, x27, [sp, #0x90]
     240: f94053fc     	ldr	x28, [sp, #0xa0]
     244: 9102c3ff     	add	sp, sp, #0xb0
     248: d65f03c0     	ret
