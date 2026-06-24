
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_tcopy_16>:
       0: 9344fc29     	asr	x9, x1, #4
       4: 9341fc08     	asr	x8, x0, #1
       8: f100053f     	cmp	x9, #0x1
       c: 5400044b     	b.lt	0x94 <sgemm_tcopy_16+0x94>
      10: d37ef46c     	lsl	x12, x3, #2
      14: d37df06a     	lsl	x10, x3, #3
      18: 9100050b     	add	x11, x8, #0x1
      1c: 9100818c     	add	x12, x12, #0x20
      20: 14000004     	b	0x30 <sgemm_tcopy_16+0x30>
      24: f1000529     	subs	x9, x9, #0x1
      28: 91010042     	add	x2, x2, #0x40
      2c: 5400034d     	b.le	0x94 <sgemm_tcopy_16+0x94>
      30: aa0203ed     	mov	x13, x2
      34: f100051f     	cmp	x8, #0x1
      38: 5400020b     	b.lt	0x78 <sgemm_tcopy_16+0x78>
      3c: aa0b03ee     	mov	x14, x11
      40: 8b0c01af     	add	x15, x13, x12
      44: ad4005a0     	ldp	q0, q1, [x13]
      48: ad410da2     	ldp	q2, q3, [x13, #0x20]
      4c: d10005ce     	sub	x14, x14, #0x1
      50: ad7f15e4     	ldp	q4, q5, [x15, #-0x20]
      54: f10005df     	cmp	x14, #0x1
      58: ad401de6     	ldp	q6, q7, [x15]
      5c: 8b0a01ad     	add	x13, x13, x10
      60: ad000480     	stp	q0, q1, [x4]
      64: ad010c82     	stp	q2, q3, [x4, #0x20]
      68: ad021484     	stp	q4, q5, [x4, #0x40]
      6c: ad031c86     	stp	q6, q7, [x4, #0x60]
      70: 91020084     	add	x4, x4, #0x80
      74: 54fffe68     	b.hi	0x40 <sgemm_tcopy_16+0x40>
      78: 3607fd60     	tbz	w0, #0x0, 0x24 <sgemm_tcopy_16+0x24>
      7c: ad4005a0     	ldp	q0, q1, [x13]
      80: ad410da2     	ldp	q2, q3, [x13, #0x20]
      84: ad000480     	stp	q0, q1, [x4]
      88: ad010c82     	stp	q2, q3, [x4, #0x20]
      8c: 91010084     	add	x4, x4, #0x40
      90: 17ffffe5     	b	0x24 <sgemm_tcopy_16+0x24>
      94: 37180061     	tbnz	w1, #0x3, 0xa0 <sgemm_tcopy_16+0xa0>
      98: aa0203e9     	mov	x9, x2
      9c: 14000014     	b	0xec <sgemm_tcopy_16+0xec>
      a0: f100051f     	cmp	x8, #0x1
      a4: 91008049     	add	x9, x2, #0x20
      a8: 540001cb     	b.lt	0xe0 <sgemm_tcopy_16+0xe0>
      ac: d37ef46a     	lsl	x10, x3, #2
      b0: d37df06b     	lsl	x11, x3, #3
      b4: 9100050c     	add	x12, x8, #0x1
      b8: 8b0a004d     	add	x13, x2, x10
      bc: ad400440     	ldp	q0, q1, [x2]
      c0: ad400da2     	ldp	q2, q3, [x13]
      c4: d100058c     	sub	x12, x12, #0x1
      c8: f100059f     	cmp	x12, #0x1
      cc: 8b0b0042     	add	x2, x2, x11
      d0: ad000480     	stp	q0, q1, [x4]
      d4: ad010c82     	stp	q2, q3, [x4, #0x20]
      d8: 91010084     	add	x4, x4, #0x40
      dc: 54fffee8     	b.hi	0xb8 <sgemm_tcopy_16+0xb8>
      e0: 36000060     	tbz	w0, #0x0, 0xec <sgemm_tcopy_16+0xec>
      e4: ad400440     	ldp	q0, q1, [x2]
      e8: ac810480     	stp	q0, q1, [x4], #0x20
      ec: 37100061     	tbnz	w1, #0x2, 0xf8 <sgemm_tcopy_16+0xf8>
      f0: aa0903ea     	mov	x10, x9
      f4: 14000011     	b	0x138 <sgemm_tcopy_16+0x138>
      f8: f100051f     	cmp	x8, #0x1
      fc: 9100412a     	add	x10, x9, #0x10
     100: 5400016b     	b.lt	0x12c <sgemm_tcopy_16+0x12c>
     104: d37ef46b     	lsl	x11, x3, #2
     108: d37df06c     	lsl	x12, x3, #3
     10c: 9100050d     	add	x13, x8, #0x1
     110: 3dc00120     	ldr	q0, [x9]
     114: 3ceb6921     	ldr	q1, [x9, x11]
     118: d10005ad     	sub	x13, x13, #0x1
     11c: f10005bf     	cmp	x13, #0x1
     120: 8b0c0129     	add	x9, x9, x12
     124: ac810480     	stp	q0, q1, [x4], #0x20
     128: 54ffff48     	b.hi	0x110 <sgemm_tcopy_16+0x110>
     12c: 36000060     	tbz	w0, #0x0, 0x138 <sgemm_tcopy_16+0x138>
     130: 3dc00120     	ldr	q0, [x9]
     134: 3c810480     	str	q0, [x4], #0x10
     138: 37080061     	tbnz	w1, #0x1, 0x144 <sgemm_tcopy_16+0x144>
     13c: aa0a03e9     	mov	x9, x10
     140: 14000012     	b	0x188 <sgemm_tcopy_16+0x188>
     144: f100051f     	cmp	x8, #0x1
     148: 91002149     	add	x9, x10, #0x8
     14c: 5400018b     	b.lt	0x17c <sgemm_tcopy_16+0x17c>
     150: d37ef46b     	lsl	x11, x3, #2
     154: d37df06c     	lsl	x12, x3, #3
     158: 9100050d     	add	x13, x8, #0x1
     15c: fd400140     	ldr	d0, [x10]
     160: fc6b6941     	ldr	d1, [x10, x11]
     164: d10005ad     	sub	x13, x13, #0x1
     168: f10005bf     	cmp	x13, #0x1
     16c: 8b0c014a     	add	x10, x10, x12
     170: 6e180420     	mov	v0.d[1], v1.d[0]
     174: 3c810480     	str	q0, [x4], #0x10
     178: 54ffff28     	b.hi	0x15c <sgemm_tcopy_16+0x15c>
     17c: 36000060     	tbz	w0, #0x0, 0x188 <sgemm_tcopy_16+0x188>
     180: fd400140     	ldr	d0, [x10]
     184: fc008480     	str	d0, [x4], #0x8
     188: 360001e1     	tbz	w1, #0x0, 0x1c4 <sgemm_tcopy_16+0x1c4>
     18c: f100051f     	cmp	x8, #0x1
     190: 5400014b     	b.lt	0x1b8 <sgemm_tcopy_16+0x1b8>
     194: d37df06a     	lsl	x10, x3, #3
     198: 91000508     	add	x8, x8, #0x1
     19c: bd400120     	ldr	s0, [x9]
     1a0: bc637921     	ldr	s1, [x9, x3, lsl #2]
     1a4: d1000508     	sub	x8, x8, #0x1
     1a8: f100051f     	cmp	x8, #0x1
     1ac: 8b0a0129     	add	x9, x9, x10
     1b0: 2c810480     	stp	s0, s1, [x4], #0x8
     1b4: 54ffff48     	b.hi	0x19c <sgemm_tcopy_16+0x19c>
     1b8: 36000060     	tbz	w0, #0x0, 0x1c4 <sgemm_tcopy_16+0x1c4>
     1bc: bd400120     	ldr	s0, [x9]
     1c0: bd000080     	str	s0, [x4]
     1c4: 2a1f03e0     	mov	w0, wzr
     1c8: d65f03c0     	ret
