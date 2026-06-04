
/tmp/sgemm_beta.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <ASMNAME>:
       0: f94003e6     	ldr	x6, [sp]
       4: d102c3ff     	sub	sp, sp, #0xb0
       8: 6d0027e8     	stp	d8, d9, [sp]
       c: 6d012fea     	stp	d10, d11, [sp, #0x10]
      10: 6d0237ec     	stp	d12, d13, [sp, #0x20]
      14: 6d033fee     	stp	d14, d15, [sp, #0x30]
      18: 6d0447f0     	stp	d16, d17, [sp, #0x40]
      1c: a9054ff2     	stp	x18, x19, [sp, #0x50]
      20: a90657f4     	stp	x20, x21, [sp, #0x60]
      24: a9075ff6     	stp	x22, x23, [sp, #0x70]
      28: a90867f8     	stp	x24, x25, [sp, #0x80]
      2c: a9096ffa     	stp	x26, x27, [sp, #0x90]
      30: f90053fc     	str	x28, [sp, #0xa0]
      34: 1e20400b     	fmov	s11, s0
      38: f100003f     	cmp	x1, #0x0
      3c: 5400082d     	b.le	0x140 <ASMNAME+0x140>
      40: 1e202008     	fcmp	s0, #0.0
      44: 540009e0     	b.eq	0x180 <ASMNAME+0x180>
      48: d37ef4c6     	lsl	x6, x6, #2
      4c: d503201f     	nop
      50: d503201f     	nop
      54: d503201f     	nop
      58: d503201f     	nop
      5c: d503201f     	nop
      60: aa0703e8     	mov	x8, x7
      64: 8b0600e7     	add	x7, x7, x6
      68: 9345fc0c     	asr	x12, x0, #5
      6c: f100019f     	cmp	x12, #0x0
      70: 5400038d     	b.le	0xe0 <ASMNAME+0xe0>
      74: 91008109     	add	x9, x8, #0x20
      78: 9100812a     	add	x10, x9, #0x20
      7c: 9100814b     	add	x11, x10, #0x20
      80: f9814100     	prfm	pldl1keep, [x8, #0x280]
      84: ad400500     	ldp	q0, q1, [x8]
      88: ad400d22     	ldp	q2, q3, [x9]
      8c: ad401544     	ldp	q4, q5, [x10]
      90: ad401d66     	ldp	q6, q7, [x11]
      94: 4f8b9000     	fmul	v0.4s, v0.4s, v11.s[0]
      98: 4f8b9021     	fmul	v1.4s, v1.4s, v11.s[0]
      9c: 4f8b9042     	fmul	v2.4s, v2.4s, v11.s[0]
      a0: 4f8b9063     	fmul	v3.4s, v3.4s, v11.s[0]
      a4: 4f8b9084     	fmul	v4.4s, v4.4s, v11.s[0]
      a8: 4f8b90a5     	fmul	v5.4s, v5.4s, v11.s[0]
      ac: 4f8b90c6     	fmul	v6.4s, v6.4s, v11.s[0]
      b0: 4f8b90e7     	fmul	v7.4s, v7.4s, v11.s[0]
      b4: f9816100     	prfm	pldl1keep, [x8, #0x2c0]
      b8: 4c00a900     	st1	{ v0.4s, v1.4s }, [x8]
      bc: 91020108     	add	x8, x8, #0x80
      c0: 4c00a922     	st1	{ v2.4s, v3.4s }, [x9]
      c4: 91020129     	add	x9, x9, #0x80
      c8: 4c00a944     	st1	{ v4.4s, v5.4s }, [x10]
      cc: 9102014a     	add	x10, x10, #0x80
      d0: 4c00a966     	st1	{ v6.4s, v7.4s }, [x11]
      d4: 9102016b     	add	x11, x11, #0x80
      d8: f100058c     	subs	x12, x12, #0x1
      dc: 54fffd21     	b.ne	0x80 <ASMNAME+0x80>
      e0: 9240100c     	and	x12, x0, #0x1f
      e4: f100019f     	cmp	x12, #0x0
      e8: 540001cd     	b.le	0x120 <ASMNAME+0x120>
      ec: d503201f     	nop
      f0: d503201f     	nop
      f4: d503201f     	nop
      f8: d503201f     	nop
      fc: d503201f     	nop
     100: bd40010c     	ldr	s12, [x8]
     104: 1e2b098c     	fmul	s12, s12, s11
     108: bd00010c     	str	s12, [x8]
     10c: 91001108     	add	x8, x8, #0x4
     110: f100058c     	subs	x12, x12, #0x1
     114: 54ffff61     	b.ne	0x100 <ASMNAME+0x100>
     118: d503201f     	nop
     11c: d503201f     	nop
     120: f1000421     	subs	x1, x1, #0x1
     124: 54fff9e1     	b.ne	0x60 <ASMNAME+0x60>
     128: d503201f     	nop
     12c: d503201f     	nop
     130: d503201f     	nop
     134: d503201f     	nop
     138: d503201f     	nop
     13c: d503201f     	nop
     140: d2800000     	mov	x0, #0x0                // =0
     144: 6d4027e8     	ldp	d8, d9, [sp]
     148: 6d412fea     	ldp	d10, d11, [sp, #0x10]
     14c: 6d4237ec     	ldp	d12, d13, [sp, #0x20]
     150: 6d433fee     	ldp	d14, d15, [sp, #0x30]
     154: 6d4447f0     	ldp	d16, d17, [sp, #0x40]
     158: a9454ff2     	ldp	x18, x19, [sp, #0x50]
     15c: a94657f4     	ldp	x20, x21, [sp, #0x60]
     160: a9475ff6     	ldp	x22, x23, [sp, #0x70]
     164: a94867f8     	ldp	x24, x25, [sp, #0x80]
     168: a9496ffa     	ldp	x26, x27, [sp, #0x90]
     16c: f94053fc     	ldr	x28, [sp, #0xa0]
     170: 9102c3ff     	add	sp, sp, #0xb0
     174: d65f03c0     	ret
     178: d503201f     	nop
     17c: d503201f     	nop
     180: 4f000400     	movi	v0.4s, #0x0
     184: 4f000401     	movi	v1.4s, #0x0
     188: 4f000402     	movi	v2.4s, #0x0
     18c: 4f000403     	movi	v3.4s, #0x0
     190: 4f000404     	movi	v4.4s, #0x0
     194: 4f000405     	movi	v5.4s, #0x0
     198: 4f000406     	movi	v6.4s, #0x0
     19c: 4f000407     	movi	v7.4s, #0x0
     1a0: d37ef4c6     	lsl	x6, x6, #2
     1a4: d503201f     	nop
     1a8: d503201f     	nop
     1ac: d503201f     	nop
     1b0: d503201f     	nop
     1b4: d503201f     	nop
     1b8: d503201f     	nop
     1bc: d503201f     	nop
     1c0: aa0703e8     	mov	x8, x7
     1c4: 8b0600e7     	add	x7, x7, x6
     1c8: 9345fc0c     	asr	x12, x0, #5
     1cc: f100019f     	cmp	x12, #0x0
     1d0: 5400028d     	b.le	0x220 <ASMNAME+0x220>
     1d4: 91008109     	add	x9, x8, #0x20
     1d8: 9100812a     	add	x10, x9, #0x20
     1dc: 9100814b     	add	x11, x10, #0x20
     1e0: 4c00a900     	st1	{ v0.4s, v1.4s }, [x8]
     1e4: 91020108     	add	x8, x8, #0x80
     1e8: 4c00a922     	st1	{ v2.4s, v3.4s }, [x9]
     1ec: 91020129     	add	x9, x9, #0x80
     1f0: 4c00a944     	st1	{ v4.4s, v5.4s }, [x10]
     1f4: 9102014a     	add	x10, x10, #0x80
     1f8: 4c00a966     	st1	{ v6.4s, v7.4s }, [x11]
     1fc: 9102016b     	add	x11, x11, #0x80
     200: f100058c     	subs	x12, x12, #0x1
     204: 54fffee1     	b.ne	0x1e0 <ASMNAME+0x1e0>
     208: d503201f     	nop
     20c: d503201f     	nop
     210: d503201f     	nop
     214: d503201f     	nop
     218: d503201f     	nop
     21c: d503201f     	nop
     220: 9240100c     	and	x12, x0, #0x1f
     224: f100019f     	cmp	x12, #0x0
     228: 540001cd     	b.le	0x260 <ASMNAME+0x260>
     22c: d503201f     	nop
     230: d503201f     	nop
     234: d503201f     	nop
     238: d503201f     	nop
     23c: d503201f     	nop
     240: bd00010b     	str	s11, [x8]
     244: 91001108     	add	x8, x8, #0x4
     248: f100058c     	subs	x12, x12, #0x1
     24c: 54ffffa1     	b.ne	0x240 <ASMNAME+0x240>
     250: d503201f     	nop
     254: d503201f     	nop
     258: d503201f     	nop
     25c: d503201f     	nop
     260: f1000421     	subs	x1, x1, #0x1
     264: 54fffae1     	b.ne	0x1c0 <ASMNAME+0x1c0>
     268: d503201f     	nop
     26c: d503201f     	nop
     270: d503201f     	nop
     274: d503201f     	nop
     278: d503201f     	nop
     27c: d503201f     	nop
     280: d2800000     	mov	x0, #0x0                // =0
     284: 6d4027e8     	ldp	d8, d9, [sp]
     288: 6d412fea     	ldp	d10, d11, [sp, #0x10]
     28c: 6d4237ec     	ldp	d12, d13, [sp, #0x20]
     290: 6d433fee     	ldp	d14, d15, [sp, #0x30]
     294: 6d4447f0     	ldp	d16, d17, [sp, #0x40]
     298: a9454ff2     	ldp	x18, x19, [sp, #0x50]
     29c: a94657f4     	ldp	x20, x21, [sp, #0x60]
     2a0: a9475ff6     	ldp	x22, x23, [sp, #0x70]
     2a4: a94867f8     	ldp	x24, x25, [sp, #0x80]
     2a8: a9496ffa     	ldp	x26, x27, [sp, #0x90]
     2ac: f94053fc     	ldr	x28, [sp, #0xa0]
     2b0: 9102c3ff     	add	sp, sp, #0xb0
     2b4: d65f03c0     	ret
