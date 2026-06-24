
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <sgemm_beta>:
       0: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
       4: f9000bf7     	str	x23, [sp, #0x10]
       8: a90257f6     	stp	x22, x21, [sp, #0x20]
       c: a9034ff4     	stp	x20, x19, [sp, #0x30]
      10: 910003fd     	mov	x29, sp
      14: 1e202008     	fcmp	s0, #0.0
      18: f94023a9     	ldr	x9, [x29, #0x40]
      1c: 9343fc0a     	asr	x10, x0, #3
      20: aa0703f3     	mov	x19, x7
      24: 92400808     	and	x8, x0, #0x7
      28: 540002e1     	b.ne	0x84 <sgemm_beta+0x84>
      2c: f100043f     	cmp	x1, #0x1
      30: 540011ab     	b.lt	0x264 <sgemm_beta+0x264>
      34: f100055f     	cmp	x10, #0x1
      38: 5400090b     	b.lt	0x158 <sgemm_beta+0x158>
      3c: d37be954     	lsl	x20, x10, #5
      40: b4000a68     	cbz	x8, 0x18c <sgemm_beta+0x18c>
      44: d37ef536     	lsl	x22, x9, #2
      48: d37ef515     	lsl	x21, x8, #2
      4c: 91000437     	add	x23, x1, #0x1
      50: aa1303e0     	mov	x0, x19
      54: 2a1f03e1     	mov	w1, wzr
      58: aa1403e2     	mov	x2, x20
      5c: 94000000     	bl	0x5c <sgemm_beta+0x5c>
      60: 8b140260     	add	x0, x19, x20
      64: 2a1f03e1     	mov	w1, wzr
      68: aa1503e2     	mov	x2, x21
      6c: 94000000     	bl	0x6c <sgemm_beta+0x6c>
      70: d10006f7     	sub	x23, x23, #0x1
      74: 8b160273     	add	x19, x19, x22
      78: f10006ff     	cmp	x23, #0x1
      7c: 54fffea8     	b.hi	0x50 <sgemm_beta+0x50>
      80: 14000079     	b	0x264 <sgemm_beta+0x264>
      84: f100043f     	cmp	x1, #0x1
      88: 54000eeb     	b.lt	0x264 <sgemm_beta+0x264>
      8c: f100055f     	cmp	x10, #0x1
      90: 5400094b     	b.lt	0x1b8 <sgemm_beta+0x1b8>
      94: 9100054a     	add	x10, x10, #0x1
      98: 14000004     	b	0xa8 <sgemm_beta+0xa8>
      9c: 8b090a73     	add	x19, x19, x9, lsl #2
      a0: f1000421     	subs	x1, x1, #0x1
      a4: 54000e0d     	b.le	0x264 <sgemm_beta+0x264>
      a8: aa0a03ec     	mov	x12, x10
      ac: aa1303eb     	mov	x11, x19
      b0: ad400961     	ldp	q1, q2, [x11]
      b4: d100058c     	sub	x12, x12, #0x1
      b8: f100059f     	cmp	x12, #0x1
      bc: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
      c0: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
      c4: ac810961     	stp	q1, q2, [x11], #0x20
      c8: 54ffff4c     	b.gt	0xb0 <sgemm_beta+0xb0>
      cc: b4fffe88     	cbz	x8, 0x9c <sgemm_beta+0x9c>
      d0: bd400161     	ldr	s1, [x11]
      d4: f100051f     	cmp	x8, #0x1
      d8: 1e200821     	fmul	s1, s1, s0
      dc: bd000161     	str	s1, [x11]
      e0: 54fffde0     	b.eq	0x9c <sgemm_beta+0x9c>
      e4: bd400561     	ldr	s1, [x11, #0x4]
      e8: f1000d1f     	cmp	x8, #0x3
      ec: 1e200821     	fmul	s1, s1, s0
      f0: bd000561     	str	s1, [x11, #0x4]
      f4: 54fffd43     	b.lo	0x9c <sgemm_beta+0x9c>
      f8: bd400961     	ldr	s1, [x11, #0x8]
      fc: f1000d1f     	cmp	x8, #0x3
     100: 1e200821     	fmul	s1, s1, s0
     104: bd000961     	str	s1, [x11, #0x8]
     108: 54fffca0     	b.eq	0x9c <sgemm_beta+0x9c>
     10c: bd400d61     	ldr	s1, [x11, #0xc]
     110: f100151f     	cmp	x8, #0x5
     114: 1e200821     	fmul	s1, s1, s0
     118: bd000d61     	str	s1, [x11, #0xc]
     11c: 54fffc03     	b.lo	0x9c <sgemm_beta+0x9c>
     120: bd401161     	ldr	s1, [x11, #0x10]
     124: f100151f     	cmp	x8, #0x5
     128: 1e200821     	fmul	s1, s1, s0
     12c: bd001161     	str	s1, [x11, #0x10]
     130: 54fffb60     	b.eq	0x9c <sgemm_beta+0x9c>
     134: bd401561     	ldr	s1, [x11, #0x14]
     138: f1001d1f     	cmp	x8, #0x7
     13c: 1e200821     	fmul	s1, s1, s0
     140: bd001561     	str	s1, [x11, #0x14]
     144: 54fffac1     	b.ne	0x9c <sgemm_beta+0x9c>
     148: bd401961     	ldr	s1, [x11, #0x18]
     14c: 1e200821     	fmul	s1, s1, s0
     150: bd001961     	str	s1, [x11, #0x18]
     154: 17ffffd2     	b	0x9c <sgemm_beta+0x9c>
     158: b4000868     	cbz	x8, 0x264 <sgemm_beta+0x264>
     15c: d37ef514     	lsl	x20, x8, #2
     160: d37ef535     	lsl	x21, x9, #2
     164: 91000436     	add	x22, x1, #0x1
     168: aa1303e0     	mov	x0, x19
     16c: 2a1f03e1     	mov	w1, wzr
     170: aa1403e2     	mov	x2, x20
     174: 94000000     	bl	0x174 <sgemm_beta+0x174>
     178: d10006d6     	sub	x22, x22, #0x1
     17c: 8b150273     	add	x19, x19, x21
     180: f10006df     	cmp	x22, #0x1
     184: 54ffff28     	b.hi	0x168 <sgemm_beta+0x168>
     188: 14000037     	b	0x264 <sgemm_beta+0x264>
     18c: d37ef535     	lsl	x21, x9, #2
     190: 91000436     	add	x22, x1, #0x1
     194: aa1303e0     	mov	x0, x19
     198: 2a1f03e1     	mov	w1, wzr
     19c: aa1403e2     	mov	x2, x20
     1a0: 94000000     	bl	0x1a0 <sgemm_beta+0x1a0>
     1a4: d10006d6     	sub	x22, x22, #0x1
     1a8: 8b150273     	add	x19, x19, x21
     1ac: f10006df     	cmp	x22, #0x1
     1b0: 54ffff28     	b.hi	0x194 <sgemm_beta+0x194>
     1b4: 1400002c     	b	0x264 <sgemm_beta+0x264>
     1b8: b4000568     	cbz	x8, 0x264 <sgemm_beta+0x264>
     1bc: d37ef529     	lsl	x9, x9, #2
     1c0: 9100042a     	add	x10, x1, #0x1
     1c4: 9100326b     	add	x11, x19, #0xc
     1c8: 14000005     	b	0x1dc <sgemm_beta+0x1dc>
     1cc: d100054a     	sub	x10, x10, #0x1
     1d0: 8b09016b     	add	x11, x11, x9
     1d4: f100055f     	cmp	x10, #0x1
     1d8: 5400046d     	b.le	0x264 <sgemm_beta+0x264>
     1dc: bc5f4161     	ldur	s1, [x11, #-0xc]
     1e0: f100051f     	cmp	x8, #0x1
     1e4: 1e200821     	fmul	s1, s1, s0
     1e8: bc1f4161     	stur	s1, [x11, #-0xc]
     1ec: 54ffff00     	b.eq	0x1cc <sgemm_beta+0x1cc>
     1f0: bc5f8161     	ldur	s1, [x11, #-0x8]
     1f4: f1000d1f     	cmp	x8, #0x3
     1f8: 1e200821     	fmul	s1, s1, s0
     1fc: bc1f8161     	stur	s1, [x11, #-0x8]
     200: 54fffe63     	b.lo	0x1cc <sgemm_beta+0x1cc>
     204: bc5fc161     	ldur	s1, [x11, #-0x4]
     208: f1000d1f     	cmp	x8, #0x3
     20c: 1e200821     	fmul	s1, s1, s0
     210: bc1fc161     	stur	s1, [x11, #-0x4]
     214: 54fffdc0     	b.eq	0x1cc <sgemm_beta+0x1cc>
     218: bd400161     	ldr	s1, [x11]
     21c: f100151f     	cmp	x8, #0x5
     220: 1e200821     	fmul	s1, s1, s0
     224: bd000161     	str	s1, [x11]
     228: 54fffd23     	b.lo	0x1cc <sgemm_beta+0x1cc>
     22c: bd400561     	ldr	s1, [x11, #0x4]
     230: f100151f     	cmp	x8, #0x5
     234: 1e200821     	fmul	s1, s1, s0
     238: bd000561     	str	s1, [x11, #0x4]
     23c: 54fffc80     	b.eq	0x1cc <sgemm_beta+0x1cc>
     240: bd400961     	ldr	s1, [x11, #0x8]
     244: f1001d1f     	cmp	x8, #0x7
     248: 1e200821     	fmul	s1, s1, s0
     24c: bd000961     	str	s1, [x11, #0x8]
     250: 54fffbe1     	b.ne	0x1cc <sgemm_beta+0x1cc>
     254: bd400d61     	ldr	s1, [x11, #0xc]
     258: 1e200821     	fmul	s1, s1, s0
     25c: bd000d61     	str	s1, [x11, #0xc]
     260: 17ffffdb     	b	0x1cc <sgemm_beta+0x1cc>
     264: 2a1f03e0     	mov	w0, wzr
     268: a9434ff4     	ldp	x20, x19, [sp, #0x30]
     26c: f9400bf7     	ldr	x23, [sp, #0x10]
     270: a94257f6     	ldp	x22, x21, [sp, #0x20]
     274: a8c47bfd     	ldp	x29, x30, [sp], #0x40
     278: d65f03c0     	ret
