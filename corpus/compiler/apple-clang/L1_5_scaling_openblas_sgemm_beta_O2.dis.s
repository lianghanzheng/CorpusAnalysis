
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_beta>:
       0: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
       4: a90167fa     	stp	x26, x25, [sp, #0x10]
       8: a9025ff8     	stp	x24, x23, [sp, #0x20]
       c: a90357f6     	stp	x22, x21, [sp, #0x30]
      10: a9044ff4     	stp	x20, x19, [sp, #0x40]
      14: 910003fd     	mov	x29, sp
      18: 1e202008     	fcmp	s0, #0.0
      1c: f9402ba8     	ldr	x8, [x29, #0x50]
      20: 9343fc17     	asr	x23, x0, #3
      24: aa0703f3     	mov	x19, x7
      28: 92400818     	and	x24, x0, #0x7
      2c: 54000341     	b.ne	0x94 <sgemm_beta+0x94>
      30: f100043f     	cmp	x1, #0x1
      34: 540009ab     	b.lt	0x168 <sgemm_beta+0x168>
      38: d37beaf4     	lsl	x20, x23, #5
      3c: d37ef519     	lsl	x25, x8, #2
      40: d37ef715     	lsl	x21, x24, #2
      44: 9100043a     	add	x26, x1, #0x1
      48: 14000005     	b	0x5c <sgemm_beta+0x5c>
      4c: d100075a     	sub	x26, x26, #0x1
      50: 8b190273     	add	x19, x19, x25
      54: f100075f     	cmp	x26, #0x1
      58: 5400088d     	b.le	0x168 <sgemm_beta+0x168>
      5c: f10006ff     	cmp	x23, #0x1
      60: aa1303f6     	mov	x22, x19
      64: 540000cb     	b.lt	0x7c <sgemm_beta+0x7c>
      68: aa1303e0     	mov	x0, x19
      6c: 2a1f03e1     	mov	w1, wzr
      70: aa1403e2     	mov	x2, x20
      74: 8b140276     	add	x22, x19, x20
      78: 94000000     	bl	0x78 <sgemm_beta+0x78>
      7c: b4fffe98     	cbz	x24, 0x4c <sgemm_beta+0x4c>
      80: aa1603e0     	mov	x0, x22
      84: 2a1f03e1     	mov	w1, wzr
      88: aa1503e2     	mov	x2, x21
      8c: 94000000     	bl	0x8c <sgemm_beta+0x8c>
      90: 17ffffef     	b	0x4c <sgemm_beta+0x4c>
      94: f100043f     	cmp	x1, #0x1
      98: 5400068b     	b.lt	0x168 <sgemm_beta+0x168>
      9c: 910006e9     	add	x9, x23, #0x1
      a0: 14000004     	b	0xb0 <sgemm_beta+0xb0>
      a4: 8b080a73     	add	x19, x19, x8, lsl #2
      a8: f1000421     	subs	x1, x1, #0x1
      ac: 540005ed     	b.le	0x168 <sgemm_beta+0x168>
      b0: f10006ff     	cmp	x23, #0x1
      b4: aa1303ea     	mov	x10, x19
      b8: aa0903eb     	mov	x11, x9
      bc: 5400010b     	b.lt	0xdc <sgemm_beta+0xdc>
      c0: ad400941     	ldp	q1, q2, [x10]
      c4: d100056b     	sub	x11, x11, #0x1
      c8: f100057f     	cmp	x11, #0x1
      cc: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
      d0: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
      d4: ac810941     	stp	q1, q2, [x10], #0x20
      d8: 54ffff48     	b.hi	0xc0 <sgemm_beta+0xc0>
      dc: b4fffe58     	cbz	x24, 0xa4 <sgemm_beta+0xa4>
      e0: bd400141     	ldr	s1, [x10]
      e4: f100071f     	cmp	x24, #0x1
      e8: 1e200821     	fmul	s1, s1, s0
      ec: bd000141     	str	s1, [x10]
      f0: 54fffda0     	b.eq	0xa4 <sgemm_beta+0xa4>
      f4: bd400541     	ldr	s1, [x10, #0x4]
      f8: f1000f1f     	cmp	x24, #0x3
      fc: 1e200821     	fmul	s1, s1, s0
     100: bd000541     	str	s1, [x10, #0x4]
     104: 54fffd03     	b.lo	0xa4 <sgemm_beta+0xa4>
     108: bd400941     	ldr	s1, [x10, #0x8]
     10c: f1000f1f     	cmp	x24, #0x3
     110: 1e200821     	fmul	s1, s1, s0
     114: bd000941     	str	s1, [x10, #0x8]
     118: 54fffc60     	b.eq	0xa4 <sgemm_beta+0xa4>
     11c: bd400d41     	ldr	s1, [x10, #0xc]
     120: f100171f     	cmp	x24, #0x5
     124: 1e200821     	fmul	s1, s1, s0
     128: bd000d41     	str	s1, [x10, #0xc]
     12c: 54fffbc3     	b.lo	0xa4 <sgemm_beta+0xa4>
     130: bd401141     	ldr	s1, [x10, #0x10]
     134: f100171f     	cmp	x24, #0x5
     138: 1e200821     	fmul	s1, s1, s0
     13c: bd001141     	str	s1, [x10, #0x10]
     140: 54fffb20     	b.eq	0xa4 <sgemm_beta+0xa4>
     144: bd401541     	ldr	s1, [x10, #0x14]
     148: f1001f1f     	cmp	x24, #0x7
     14c: 1e200821     	fmul	s1, s1, s0
     150: bd001541     	str	s1, [x10, #0x14]
     154: 54fffa81     	b.ne	0xa4 <sgemm_beta+0xa4>
     158: bd401941     	ldr	s1, [x10, #0x18]
     15c: 1e200821     	fmul	s1, s1, s0
     160: bd001941     	str	s1, [x10, #0x18]
     164: 17ffffd0     	b	0xa4 <sgemm_beta+0xa4>
     168: 2a1f03e0     	mov	w0, wzr
     16c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
     170: a94357f6     	ldp	x22, x21, [sp, #0x30]
     174: a9425ff8     	ldp	x24, x23, [sp, #0x20]
     178: a94167fa     	ldp	x26, x25, [sp, #0x10]
     17c: a8c57bfd     	ldp	x29, x30, [sp], #0x50
     180: d65f03c0     	ret
