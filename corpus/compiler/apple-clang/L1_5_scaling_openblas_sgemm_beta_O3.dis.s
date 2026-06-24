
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
      30: 5400124b     	b.lt	0x278 <sgemm_beta+0x278>
      34: f100055f     	cmp	x10, #0x1
      38: 540009ab     	b.lt	0x16c <sgemm_beta+0x16c>
      3c: d37be954     	lsl	x20, x10, #5
      40: b4000b08     	cbz	x8, 0x1a0 <sgemm_beta+0x1a0>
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
      80: 1400007e     	b	0x278 <sgemm_beta+0x278>
      84: f100043f     	cmp	x1, #0x1
      88: 54000f8b     	b.lt	0x278 <sgemm_beta+0x278>
      8c: f100055f     	cmp	x10, #0x1
      90: 540009eb     	b.lt	0x1cc <sgemm_beta+0x1cc>
      94: d37ef529     	lsl	x9, x9, #2
      98: 9100054a     	add	x10, x10, #0x1
      9c: 9100326b     	add	x11, x19, #0xc
      a0: 14000004     	b	0xb0 <sgemm_beta+0xb0>
      a4: f1000421     	subs	x1, x1, #0x1
      a8: 8b09016b     	add	x11, x11, x9
      ac: 54000e6d     	b.le	0x278 <sgemm_beta+0x278>
      b0: aa0b03ec     	mov	x12, x11
      b4: aa0a03ed     	mov	x13, x10
      b8: 3cdf4181     	ldur	q1, [x12, #-0xc]
      bc: 3cc04182     	ldur	q2, [x12, #0x4]
      c0: d10005ad     	sub	x13, x13, #0x1
      c4: f10005bf     	cmp	x13, #0x1
      c8: 4f809021     	fmul	v1.4s, v1.4s, v0.s[0]
      cc: 4f809042     	fmul	v2.4s, v2.4s, v0.s[0]
      d0: 3c9f4181     	stur	q1, [x12, #-0xc]
      d4: 3c804182     	stur	q2, [x12, #0x4]
      d8: 9100818c     	add	x12, x12, #0x20
      dc: 54fffeec     	b.gt	0xb8 <sgemm_beta+0xb8>
      e0: b4fffe28     	cbz	x8, 0xa4 <sgemm_beta+0xa4>
      e4: bc5f4181     	ldur	s1, [x12, #-0xc]
      e8: f100051f     	cmp	x8, #0x1
      ec: 1e200821     	fmul	s1, s1, s0
      f0: bc1f4181     	stur	s1, [x12, #-0xc]
      f4: 54fffd80     	b.eq	0xa4 <sgemm_beta+0xa4>
      f8: bc5f8181     	ldur	s1, [x12, #-0x8]
      fc: f1000d1f     	cmp	x8, #0x3
     100: 1e200821     	fmul	s1, s1, s0
     104: bc1f8181     	stur	s1, [x12, #-0x8]
     108: 54fffce3     	b.lo	0xa4 <sgemm_beta+0xa4>
     10c: bc5fc181     	ldur	s1, [x12, #-0x4]
     110: f1000d1f     	cmp	x8, #0x3
     114: 1e200821     	fmul	s1, s1, s0
     118: bc1fc181     	stur	s1, [x12, #-0x4]
     11c: 54fffc40     	b.eq	0xa4 <sgemm_beta+0xa4>
     120: bd400181     	ldr	s1, [x12]
     124: f100151f     	cmp	x8, #0x5
     128: 1e200821     	fmul	s1, s1, s0
     12c: bd000181     	str	s1, [x12]
     130: 54fffba3     	b.lo	0xa4 <sgemm_beta+0xa4>
     134: bd400581     	ldr	s1, [x12, #0x4]
     138: f100151f     	cmp	x8, #0x5
     13c: 1e200821     	fmul	s1, s1, s0
     140: bd000581     	str	s1, [x12, #0x4]
     144: 54fffb00     	b.eq	0xa4 <sgemm_beta+0xa4>
     148: bd400981     	ldr	s1, [x12, #0x8]
     14c: f1001d1f     	cmp	x8, #0x7
     150: 1e200821     	fmul	s1, s1, s0
     154: bd000981     	str	s1, [x12, #0x8]
     158: 54fffa61     	b.ne	0xa4 <sgemm_beta+0xa4>
     15c: bd400d81     	ldr	s1, [x12, #0xc]
     160: 1e200821     	fmul	s1, s1, s0
     164: bd000d81     	str	s1, [x12, #0xc]
     168: 17ffffcf     	b	0xa4 <sgemm_beta+0xa4>
     16c: b4000868     	cbz	x8, 0x278 <sgemm_beta+0x278>
     170: d37ef514     	lsl	x20, x8, #2
     174: d37ef535     	lsl	x21, x9, #2
     178: 91000436     	add	x22, x1, #0x1
     17c: aa1303e0     	mov	x0, x19
     180: 2a1f03e1     	mov	w1, wzr
     184: aa1403e2     	mov	x2, x20
     188: 94000000     	bl	0x188 <sgemm_beta+0x188>
     18c: d10006d6     	sub	x22, x22, #0x1
     190: 8b150273     	add	x19, x19, x21
     194: f10006df     	cmp	x22, #0x1
     198: 54ffff28     	b.hi	0x17c <sgemm_beta+0x17c>
     19c: 14000037     	b	0x278 <sgemm_beta+0x278>
     1a0: d37ef535     	lsl	x21, x9, #2
     1a4: 91000436     	add	x22, x1, #0x1
     1a8: aa1303e0     	mov	x0, x19
     1ac: 2a1f03e1     	mov	w1, wzr
     1b0: aa1403e2     	mov	x2, x20
     1b4: 94000000     	bl	0x1b4 <sgemm_beta+0x1b4>
     1b8: d10006d6     	sub	x22, x22, #0x1
     1bc: 8b150273     	add	x19, x19, x21
     1c0: f10006df     	cmp	x22, #0x1
     1c4: 54ffff28     	b.hi	0x1a8 <sgemm_beta+0x1a8>
     1c8: 1400002c     	b	0x278 <sgemm_beta+0x278>
     1cc: b4000568     	cbz	x8, 0x278 <sgemm_beta+0x278>
     1d0: d37ef529     	lsl	x9, x9, #2
     1d4: 9100042a     	add	x10, x1, #0x1
     1d8: 9100326b     	add	x11, x19, #0xc
     1dc: 14000005     	b	0x1f0 <sgemm_beta+0x1f0>
     1e0: d100054a     	sub	x10, x10, #0x1
     1e4: 8b09016b     	add	x11, x11, x9
     1e8: f100055f     	cmp	x10, #0x1
     1ec: 5400046d     	b.le	0x278 <sgemm_beta+0x278>
     1f0: bc5f4161     	ldur	s1, [x11, #-0xc]
     1f4: f100051f     	cmp	x8, #0x1
     1f8: 1e200821     	fmul	s1, s1, s0
     1fc: bc1f4161     	stur	s1, [x11, #-0xc]
     200: 54ffff00     	b.eq	0x1e0 <sgemm_beta+0x1e0>
     204: bc5f8161     	ldur	s1, [x11, #-0x8]
     208: f1000d1f     	cmp	x8, #0x3
     20c: 1e200821     	fmul	s1, s1, s0
     210: bc1f8161     	stur	s1, [x11, #-0x8]
     214: 54fffe63     	b.lo	0x1e0 <sgemm_beta+0x1e0>
     218: bc5fc161     	ldur	s1, [x11, #-0x4]
     21c: f1000d1f     	cmp	x8, #0x3
     220: 1e200821     	fmul	s1, s1, s0
     224: bc1fc161     	stur	s1, [x11, #-0x4]
     228: 54fffdc0     	b.eq	0x1e0 <sgemm_beta+0x1e0>
     22c: bd400161     	ldr	s1, [x11]
     230: f100151f     	cmp	x8, #0x5
     234: 1e200821     	fmul	s1, s1, s0
     238: bd000161     	str	s1, [x11]
     23c: 54fffd23     	b.lo	0x1e0 <sgemm_beta+0x1e0>
     240: bd400561     	ldr	s1, [x11, #0x4]
     244: f100151f     	cmp	x8, #0x5
     248: 1e200821     	fmul	s1, s1, s0
     24c: bd000561     	str	s1, [x11, #0x4]
     250: 54fffc80     	b.eq	0x1e0 <sgemm_beta+0x1e0>
     254: bd400961     	ldr	s1, [x11, #0x8]
     258: f1001d1f     	cmp	x8, #0x7
     25c: 1e200821     	fmul	s1, s1, s0
     260: bd000961     	str	s1, [x11, #0x8]
     264: 54fffbe1     	b.ne	0x1e0 <sgemm_beta+0x1e0>
     268: bd400d61     	ldr	s1, [x11, #0xc]
     26c: 1e200821     	fmul	s1, s1, s0
     270: bd000d61     	str	s1, [x11, #0xc]
     274: 17ffffdb     	b	0x1e0 <sgemm_beta+0x1e0>
     278: 2a1f03e0     	mov	w0, wzr
     27c: a9434ff4     	ldp	x20, x19, [sp, #0x30]
     280: f9400bf7     	ldr	x23, [sp, #0x10]
     284: a94257f6     	ldp	x22, x21, [sp, #0x20]
     288: a8c47bfd     	ldp	x29, x30, [sp], #0x40
     28c: d65f03c0     	ret
