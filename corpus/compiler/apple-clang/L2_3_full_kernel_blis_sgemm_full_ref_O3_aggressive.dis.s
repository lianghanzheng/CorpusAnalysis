
/tmp/c.o:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <bli_sgemm_8x12_simd_ref>:
       0: 6dbb3bef     	stp	d15, d14, [sp, #-0x50]!
       4: 6d0133ed     	stp	d13, d12, [sp, #0x10]
       8: 6d022beb     	stp	d11, d10, [sp, #0x20]
       c: 6d0323e9     	stp	d9, d8, [sp, #0x30]
      10: f90023fd     	str	x29, [sp, #0x40]
      14: d13603ff     	sub	sp, sp, #0xd80
      18: 6f00e403     	movi	v3.2d, #0000000000000000
      1c: f946ebe8     	ldr	x8, [sp, #0xdd0]
      20: f100045f     	cmp	x2, #0x1
      24: 3d835fe3     	str	q3, [sp, #0xd70]
      28: 3d835be3     	str	q3, [sp, #0xd60]
      2c: 3d8357e3     	str	q3, [sp, #0xd50]
      30: 3d8353e3     	str	q3, [sp, #0xd40]
      34: 3d834fe3     	str	q3, [sp, #0xd30]
      38: 3d834be3     	str	q3, [sp, #0xd20]
      3c: 3d8347e3     	str	q3, [sp, #0xd10]
      40: 3d8343e3     	str	q3, [sp, #0xd00]
      44: 3d833fe3     	str	q3, [sp, #0xcf0]
      48: 3d833be3     	str	q3, [sp, #0xce0]
      4c: 3d8337e3     	str	q3, [sp, #0xcd0]
      50: 3d8333e3     	str	q3, [sp, #0xcc0]
      54: 3d832fe3     	str	q3, [sp, #0xcb0]
      58: 3d832be3     	str	q3, [sp, #0xca0]
      5c: 3d8327e3     	str	q3, [sp, #0xc90]
      60: 3d8323e3     	str	q3, [sp, #0xc80]
      64: 3d831fe3     	str	q3, [sp, #0xc70]
      68: 3d831be3     	str	q3, [sp, #0xc60]
      6c: 3d8317e3     	str	q3, [sp, #0xc50]
      70: 3d8313e3     	str	q3, [sp, #0xc40]
      74: 3d830fe3     	str	q3, [sp, #0xc30]
      78: 3d830be3     	str	q3, [sp, #0xc20]
      7c: 3d8307e3     	str	q3, [sp, #0xc10]
      80: 3d8303e3     	str	q3, [sp, #0xc00]
      84: 540003eb     	b.lt	0x100 <bli_sgemm_8x12_simd_ref+0x100>
      88: 3dc303e1     	ldr	q1, [sp, #0xc00]
      8c: 3dc307e2     	ldr	q2, [sp, #0xc10]
      90: f100205f     	cmp	x2, #0x8
      94: 3dc30be3     	ldr	q3, [sp, #0xc20]
      98: 3dc30fe4     	ldr	q4, [sp, #0xc30]
      9c: 3dc313e5     	ldr	q5, [sp, #0xc40]
      a0: 3dc317e0     	ldr	q0, [sp, #0xc50]
      a4: 3dc31be6     	ldr	q6, [sp, #0xc60]
      a8: 3dc31fe7     	ldr	q7, [sp, #0xc70]
      ac: 3dc323f0     	ldr	q16, [sp, #0xc80]
      b0: 3dc327f1     	ldr	q17, [sp, #0xc90]
      b4: 3dc32bf2     	ldr	q18, [sp, #0xca0]
      b8: 3dc32ff3     	ldr	q19, [sp, #0xcb0]
      bc: 3dc333f8     	ldr	q24, [sp, #0xcc0]
      c0: 3dc337f9     	ldr	q25, [sp, #0xcd0]
      c4: 3dc33bfa     	ldr	q26, [sp, #0xce0]
      c8: 3dc33ff4     	ldr	q20, [sp, #0xcf0]
      cc: 3dc343f6     	ldr	q22, [sp, #0xd00]
      d0: 3dc347f5     	ldr	q21, [sp, #0xd10]
      d4: 3dc34bf7     	ldr	q23, [sp, #0xd20]
      d8: 3dc34ffd     	ldr	q29, [sp, #0xd30]
      dc: 3dc353fb     	ldr	q27, [sp, #0xd40]
      e0: 3dc357fe     	ldr	q30, [sp, #0xd50]
      e4: 3dc35bff     	ldr	q31, [sp, #0xd60]
      e8: 3dc35ffc     	ldr	q28, [sp, #0xd70]
      ec: 54000182     	b.hs	0x11c <bli_sgemm_8x12_simd_ref+0x11c>
      f0: aa1f03eb     	mov	x11, xzr
      f4: aa0403ea     	mov	x10, x4
      f8: aa0503e9     	mov	x9, x5
      fc: 14000740     	b	0x1dfc <bli_sgemm_8x12_simd_ref+0x1dfc>
     100: 2f00e402     	movi	d2, #0000000000000000
     104: 6f00e406     	movi	v6.2d, #0000000000000000
     108: 6f00e407     	movi	v7.2d, #0000000000000000
     10c: 6f00e404     	movi	v4.2d, #0000000000000000
     110: 6f00e405     	movi	v5.2d, #0000000000000000
     114: 6f00e400     	movi	v0.2d, #0000000000000000
     118: 1400077c     	b	0x1f08 <bli_sgemm_8x12_simd_ref+0x1f08>
     11c: 6f00e40a     	movi	v10.2d, #0000000000000000
     120: 6f00e40c     	movi	v12.2d, #0000000000000000
     124: 927dec4b     	and	x11, x2, #0x7ffffffffffffff8
     128: 6f00e40d     	movi	v13.2d, #0000000000000000
     12c: 6f00e40e     	movi	v14.2d, #0000000000000000
     130: 52800609     	mov	w9, #0x30               // =48
     134: 6f00e409     	movi	v9.2d, #0000000000000000
     138: 6f00e408     	movi	v8.2d, #0000000000000000
     13c: 9b091569     	madd	x9, x11, x9, x5
     140: 6f00e40f     	movi	v15.2d, #0000000000000000
     144: 6f00e40b     	movi	v11.2d, #0000000000000000
     148: 8b0b148a     	add	x10, x4, x11, lsl #5
     14c: 6e04278a     	mov	v10.s[0], v28.s[1]
     150: 6e0467ec     	mov	v12.s[0], v31.s[3]
     154: 9102008c     	add	x12, x4, #0x80
     158: 6e0447ed     	mov	v13.s[0], v31.s[2]
     15c: 6e0427ee     	mov	v14.s[0], v31.s[1]
     160: 910300ad     	add	x13, x5, #0xc0
     164: 6e0407e9     	mov	v9.s[0], v31.s[0]
     168: 6f00e41f     	movi	v31.2d, #0000000000000000
     16c: aa0b03ee     	mov	x14, x11
     170: 6e046788     	mov	v8.s[0], v28.s[3]
     174: 6e04478f     	mov	v15.s[0], v28.s[2]
     178: 6e04078b     	mov	v11.s[0], v28.s[0]
     17c: ad0b2bec     	stp	q12, q10, [sp, #0x160]
     180: 6f00e40a     	movi	v10.2d, #0000000000000000
     184: 6f00e41c     	movi	v28.2d, #0000000000000000
     188: 6f00e40c     	movi	v12.2d, #0000000000000000
     18c: 6e0467df     	mov	v31.s[0], v30.s[3]
     190: 3d8063ed     	str	q13, [sp, #0x180]
     194: 6f00e40d     	movi	v13.2d, #0000000000000000
     198: 6e0407ca     	mov	v10.s[0], v30.s[0]
     19c: 6e04677c     	mov	v28.s[0], v27.s[3]
     1a0: 6e0427cc     	mov	v12.s[0], v30.s[1]
     1a4: 3d82fbff     	str	q31, [sp, #0xbe0]
     1a8: 6f00e41f     	movi	v31.2d, #0000000000000000
     1ac: 6e0447ad     	mov	v13.s[0], v29.s[2]
     1b0: 3d82effc     	str	q28, [sp, #0xbb0]
     1b4: 6f00e41c     	movi	v28.2d, #0000000000000000
     1b8: 3d82f3ec     	str	q12, [sp, #0xbc0]
     1bc: 6f00e40c     	movi	v12.2d, #0000000000000000
     1c0: 6e0447df     	mov	v31.s[0], v30.s[2]
     1c4: 4eaa1d5e     	mov	v30.16b, v10.16b
     1c8: 6f00e40a     	movi	v10.2d, #0000000000000000
     1cc: 3d82dfed     	str	q13, [sp, #0xb70]
     1d0: 6f00e40d     	movi	v13.2d, #0000000000000000
     1d4: 6e04277c     	mov	v28.s[0], v27.s[1]
     1d8: 6e0467ac     	mov	v12.s[0], v29.s[3]
     1dc: 3d82f7ff     	str	q31, [sp, #0xbd0]
     1e0: 6f00e41f     	movi	v31.2d, #0000000000000000
     1e4: 6e04076a     	mov	v10.s[0], v27.s[0]
     1e8: 6e0446cd     	mov	v13.s[0], v22.s[2]
     1ec: 3d82e7fc     	str	q28, [sp, #0xb90]
     1f0: 6f00e41c     	movi	v28.2d, #0000000000000000
     1f4: 3d82e3ec     	str	q12, [sp, #0xb80]
     1f8: 6f00e40c     	movi	v12.2d, #0000000000000000
     1fc: 6e04477f     	mov	v31.s[0], v27.s[2]
     200: 4eaa1d5b     	mov	v27.16b, v10.16b
     204: 6f00e40a     	movi	v10.2d, #0000000000000000
     208: 3d82b3ed     	str	q13, [sp, #0xac0]
     20c: 6f00e40d     	movi	v13.2d, #0000000000000000
     210: 6e0406fc     	mov	v28.s[0], v23.s[0]
     214: 6e0466cc     	mov	v12.s[0], v22.s[3]
     218: 6e0427aa     	mov	v10.s[0], v29.s[1]
     21c: 3d82ebff     	str	q31, [sp, #0xba0]
     220: 6f00e41f     	movi	v31.2d, #0000000000000000
     224: 6e04472d     	mov	v13.s[0], v25.s[2]
     228: 3d82cbfc     	str	q28, [sp, #0xb20]
     22c: 6f00e41c     	movi	v28.2d, #0000000000000000
     230: 3d82b7ec     	str	q12, [sp, #0xad0]
     234: 6f00e40c     	movi	v12.2d, #0000000000000000
     238: 3d82dbea     	str	q10, [sp, #0xb60]
     23c: 6f00e40a     	movi	v10.2d, #0000000000000000
     240: 6e0426ff     	mov	v31.s[0], v23.s[1]
     244: 3d8283ed     	str	q13, [sp, #0xa00]
     248: 6e0466bc     	mov	v28.s[0], v21.s[3]
     24c: 6e04672c     	mov	v12.s[0], v25.s[3]
     250: 6e0407aa     	mov	v10.s[0], v29.s[0]
     254: 3d82cfff     	str	q31, [sp, #0xb30]
     258: 6f00e41f     	movi	v31.2d, #0000000000000000
     25c: 3d82c7fc     	str	q28, [sp, #0xb10]
     260: 6f00e41c     	movi	v28.2d, #0000000000000000
     264: 3d8287ec     	str	q12, [sp, #0xa10]
     268: 4eaa1d5d     	mov	v29.16b, v10.16b
     26c: 6f00e40a     	movi	v10.2d, #0000000000000000
     270: 6e04469f     	mov	v31.s[0], v20.s[2]
     274: 6e0446bc     	mov	v28.s[0], v21.s[2]
     278: 6e0466ea     	mov	v10.s[0], v23.s[3]
     27c: 3d82a3ff     	str	q31, [sp, #0xa80]
     280: 6f00e41f     	movi	v31.2d, #0000000000000000
     284: 3d82c3fc     	str	q28, [sp, #0xb00]
     288: 6f00e41c     	movi	v28.2d, #0000000000000000
     28c: 3d82d7ea     	str	q10, [sp, #0xb50]
     290: 6f00e40a     	movi	v10.2d, #0000000000000000
     294: 6e04273f     	mov	v31.s[0], v25.s[1]
     298: 6e04269c     	mov	v28.s[0], v20.s[1]
     29c: 6e0446ea     	mov	v10.s[0], v23.s[2]
     2a0: 6f00e417     	movi	v23.2d, #0000000000000000
     2a4: 3d827fff     	str	q31, [sp, #0x9f0]
     2a8: 6f00e41f     	movi	v31.2d, #0000000000000000
     2ac: 3d829ffc     	str	q28, [sp, #0xa70]
     2b0: 6f00e41c     	movi	v28.2d, #0000000000000000
     2b4: 3d82d3ea     	str	q10, [sp, #0xb40]
     2b8: 6f00e40a     	movi	v10.2d, #0000000000000000
     2bc: 6e0426b7     	mov	v23.s[0], v21.s[1]
     2c0: 6e04063f     	mov	v31.s[0], v17.s[0]
     2c4: 6e04275c     	mov	v28.s[0], v26.s[1]
     2c8: 6e0406aa     	mov	v10.s[0], v21.s[0]
     2cc: 6f00e415     	movi	v21.2d, #0000000000000000
     2d0: 3d82bff7     	str	q23, [sp, #0xaf0]
     2d4: 6f00e417     	movi	v23.2d, #0000000000000000
     2d8: 3d828ffc     	str	q28, [sp, #0xa30]
     2dc: 6f00e41c     	movi	v28.2d, #0000000000000000
     2e0: 6e0426d5     	mov	v21.s[0], v22.s[1]
     2e4: 3d82bbea     	str	q10, [sp, #0xae0]
     2e8: 6f00e40a     	movi	v10.2d, #0000000000000000
     2ec: 6e040697     	mov	v23.s[0], v20.s[0]
     2f0: 6e04271c     	mov	v28.s[0], v24.s[1]
     2f4: 3d82aff5     	str	q21, [sp, #0xab0]
     2f8: 6f00e415     	movi	v21.2d, #0000000000000000
     2fc: 6e04074a     	mov	v10.s[0], v26.s[0]
     300: 3d829bf7     	str	q23, [sp, #0xa60]
     304: 6f00e417     	movi	v23.2d, #0000000000000000
     308: 3d826ffc     	str	q28, [sp, #0x9b0]
     30c: 6f00e41c     	movi	v28.2d, #0000000000000000
     310: 6e0406d5     	mov	v21.s[0], v22.s[0]
     314: 6f00e416     	movi	v22.2d, #0000000000000000
     318: 3d828bea     	str	q10, [sp, #0xa20]
     31c: 6e040737     	mov	v23.s[0], v25.s[0]
     320: 6f00e419     	movi	v25.2d, #0000000000000000
     324: 6e04463c     	mov	v28.s[0], v17.s[2]
     328: 3d82abf5     	str	q21, [sp, #0xaa0]
     32c: 6f00e415     	movi	v21.2d, #0000000000000000
     330: 6e046696     	mov	v22.s[0], v20.s[3]
     334: 6f00e414     	movi	v20.2d, #0000000000000000
     338: 3d827bf7     	str	q23, [sp, #0x9e0]
     33c: 6f00e417     	movi	v23.2d, #0000000000000000
     340: 6e044659     	mov	v25.s[0], v18.s[2]
     344: 3d8243fc     	str	q28, [sp, #0x900]
     348: 6f00e41c     	movi	v28.2d, #0000000000000000
     34c: 3d82a7f6     	str	q22, [sp, #0xa90]
     350: 6f00e416     	movi	v22.2d, #0000000000000000
     354: 6e046755     	mov	v21.s[0], v26.s[3]
     358: 6e040714     	mov	v20.s[0], v24.s[0]
     35c: 6e046677     	mov	v23.s[0], v19.s[3]
     360: 3d8253f9     	str	q25, [sp, #0x940]
     364: 6f00e419     	movi	v25.2d, #0000000000000000
     368: 3d8297f5     	str	q21, [sp, #0xa50]
     36c: 6e044756     	mov	v22.s[0], v26.s[2]
     370: 6f00e415     	movi	v21.2d, #0000000000000000
     374: 3d826bf4     	str	q20, [sp, #0x9a0]
     378: 6f00e414     	movi	v20.2d, #0000000000000000
     37c: 6f00e41a     	movi	v26.2d, #0000000000000000
     380: 3d8267f7     	str	q23, [sp, #0x990]
     384: 6f00e417     	movi	v23.2d, #0000000000000000
     388: 6e0444d9     	mov	v25.s[0], v6.s[2]
     38c: 3d8293f6     	str	q22, [sp, #0xa40]
     390: 6f00e416     	movi	v22.2d, #0000000000000000
     394: 6e044715     	mov	v21.s[0], v24.s[2]
     398: 6e042674     	mov	v20.s[0], v19.s[1]
     39c: 6e04065a     	mov	v26.s[0], v18.s[0]
     3a0: 6e042657     	mov	v23.s[0], v18.s[1]
     3a4: 3d8217f9     	str	q25, [sp, #0x850]
     3a8: 6f00e419     	movi	v25.2d, #0000000000000000
     3ac: 6e046716     	mov	v22.s[0], v24.s[3]
     3b0: 3d8273f5     	str	q21, [sp, #0x9c0]
     3b4: 6f00e415     	movi	v21.2d, #0000000000000000
     3b8: 3d825ff4     	str	q20, [sp, #0x970]
     3bc: 6f00e414     	movi	v20.2d, #0000000000000000
     3c0: 6f00e418     	movi	v24.2d, #0000000000000000
     3c4: 3d824bfa     	str	q26, [sp, #0x920]
     3c8: 6f00e41a     	movi	v26.2d, #0000000000000000
     3cc: 3d824ff7     	str	q23, [sp, #0x930]
     3d0: 6f00e417     	movi	v23.2d, #0000000000000000
     3d4: 3d8277f6     	str	q22, [sp, #0x9d0]
     3d8: 6f00e416     	movi	v22.2d, #0000000000000000
     3dc: 6e044675     	mov	v21.s[0], v19.s[2]
     3e0: 6e042634     	mov	v20.s[0], v17.s[1]
     3e4: 6e046658     	mov	v24.s[0], v18.s[3]
     3e8: 6f00e412     	movi	v18.2d, #0000000000000000
     3ec: 6e0404da     	mov	v26.s[0], v6.s[0]
     3f0: 6e0444f7     	mov	v23.s[0], v7.s[2]
     3f4: 3d8263f5     	str	q21, [sp, #0x980]
     3f8: 6f00e415     	movi	v21.2d, #0000000000000000
     3fc: 6e040676     	mov	v22.s[0], v19.s[0]
     400: 6f00e413     	movi	v19.2d, #0000000000000000
     404: 3d823ff4     	str	q20, [sp, #0x8f0]
     408: 6f00e414     	movi	v20.2d, #0000000000000000
     40c: 6e046612     	mov	v18.s[0], v16.s[3]
     410: 3d8257f8     	str	q24, [sp, #0x950]
     414: 6f00e418     	movi	v24.2d, #0000000000000000
     418: 3d8227f7     	str	q23, [sp, #0x890]
     41c: 6f00e417     	movi	v23.2d, #0000000000000000
     420: 6e046635     	mov	v21.s[0], v17.s[3]
     424: 3d825bf6     	str	q22, [sp, #0x960]
     428: 6f00e416     	movi	v22.2d, #0000000000000000
     42c: 6e044613     	mov	v19.s[0], v16.s[2]
     430: 6e042614     	mov	v20.s[0], v16.s[1]
     434: 3d820ffa     	str	q26, [sp, #0x830]
     438: 3d823bf2     	str	q18, [sp, #0x8e0]
     43c: 6f00e412     	movi	v18.2d, #0000000000000000
     440: 6e0404f8     	mov	v24.s[0], v7.s[0]
     444: 6e040497     	mov	v23.s[0], v4.s[0]
     448: 6f00e41a     	movi	v26.2d, #0000000000000000
     44c: 4ebf1ff1     	mov	v17.16b, v31.16b
     450: 3d8247f5     	str	q21, [sp, #0x910]
     454: 6f00e415     	movi	v21.2d, #0000000000000000
     458: 6e0464f6     	mov	v22.s[0], v7.s[3]
     45c: 3d8237f3     	str	q19, [sp, #0x8d0]
     460: 6f00e413     	movi	v19.2d, #0000000000000000
     464: 3d8233f4     	str	q20, [sp, #0x8c0]
     468: 6f00e414     	movi	v20.2d, #0000000000000000
     46c: 6e0424f2     	mov	v18.s[0], v7.s[1]
     470: 6f00e407     	movi	v7.2d, #0000000000000000
     474: 3d821ff8     	str	q24, [sp, #0x870]
     478: 6f00e418     	movi	v24.2d, #0000000000000000
     47c: 6e040615     	mov	v21.s[0], v16.s[0]
     480: 6f00e410     	movi	v16.2d, #0000000000000000
     484: 3d822bf6     	str	q22, [sp, #0x8a0]
     488: 6e0464d3     	mov	v19.s[0], v6.s[3]
     48c: 6f00e416     	movi	v22.2d, #0000000000000000
     490: 3d81dff7     	str	q23, [sp, #0x770]
     494: 6e0424d4     	mov	v20.s[0], v6.s[1]
     498: 6f00e406     	movi	v6.2d, #0000000000000000
     49c: 3d8223f2     	str	q18, [sp, #0x880]
     4a0: 6f00e412     	movi	v18.2d, #0000000000000000
     4a4: 6e046407     	mov	v7.s[0], v0.s[3]
     4a8: 6f00e417     	movi	v23.2d, #0000000000000000
     4ac: 6e044410     	mov	v16.s[0], v0.s[2]
     4b0: 3d822ff5     	str	q21, [sp, #0x8b0]
     4b4: 6f00e415     	movi	v21.2d, #0000000000000000
     4b8: 3d821bf3     	str	q19, [sp, #0x860]
     4bc: 6f00e413     	movi	v19.2d, #0000000000000000
     4c0: 6e044496     	mov	v22.s[0], v4.s[2]
     4c4: 6e042406     	mov	v6.s[0], v0.s[1]
     4c8: 3d8213f4     	str	q20, [sp, #0x840]
     4cc: 6f00e414     	movi	v20.2d, #0000000000000000
     4d0: 3d820be7     	str	q7, [sp, #0x820]
     4d4: 6f00e407     	movi	v7.2d, #0000000000000000
     4d8: 6e040412     	mov	v18.s[0], v0.s[0]
     4dc: 3d8207f0     	str	q16, [sp, #0x810]
     4e0: 6f00e410     	movi	v16.2d, #0000000000000000
     4e4: 6f00e400     	movi	v0.2d, #0000000000000000
     4e8: 6e0464b3     	mov	v19.s[0], v5.s[3]
     4ec: 6e0404b5     	mov	v21.s[0], v5.s[0]
     4f0: 3d81e7f6     	str	q22, [sp, #0x790]
     4f4: 3d8203e6     	str	q6, [sp, #0x800]
     4f8: 6f00e406     	movi	v6.2d, #0000000000000000
     4fc: 6e0444b4     	mov	v20.s[0], v5.s[2]
     500: 6e0424a7     	mov	v7.s[0], v5.s[1]
     504: 6f00e405     	movi	v5.2d, #0000000000000000
     508: 3d81fff2     	str	q18, [sp, #0x7f0]
     50c: 6e046490     	mov	v16.s[0], v4.s[3]
     510: 6e046460     	mov	v0.s[0], v3.s[3]
     514: 6f00e412     	movi	v18.2d, #0000000000000000
     518: 3d81fbf3     	str	q19, [sp, #0x7e0]
     51c: 6f00e413     	movi	v19.2d, #0000000000000000
     520: 6f00e416     	movi	v22.2d, #0000000000000000
     524: 6e042486     	mov	v6.s[0], v4.s[1]
     528: 6f00e404     	movi	v4.2d, #0000000000000000
     52c: 3d81f7f4     	str	q20, [sp, #0x7d0]
     530: 6e044465     	mov	v5.s[0], v3.s[2]
     534: 6f00e414     	movi	v20.2d, #0000000000000000
     538: 3d81f3e7     	str	q7, [sp, #0x7c0]
     53c: 3d81dbe0     	str	q0, [sp, #0x760]
     540: 6f00e400     	movi	v0.2d, #0000000000000000
     544: 6f00e407     	movi	v7.2d, #0000000000000000
     548: 3d81ebf0     	str	q16, [sp, #0x7a0]
     54c: 6f00e410     	movi	v16.2d, #0000000000000000
     550: 6e040452     	mov	v18.s[0], v2.s[0]
     554: 6e042464     	mov	v4.s[0], v3.s[1]
     558: 3d81e3e6     	str	q6, [sp, #0x780]
     55c: 6f00e406     	movi	v6.2d, #0000000000000000
     560: 3d81d7e5     	str	q5, [sp, #0x750]
     564: 6f00e405     	movi	v5.2d, #0000000000000000
     568: 6e044433     	mov	v19.s[0], v1.s[2]
     56c: 6e042440     	mov	v0.s[0], v2.s[1]
     570: 6e040434     	mov	v20.s[0], v1.s[0]
     574: 3d81eff5     	str	q21, [sp, #0x7b0]
     578: 6e046447     	mov	v7.s[0], v2.s[3]
     57c: 6e044450     	mov	v16.s[0], v2.s[2]
     580: 3d81bff2     	str	q18, [sp, #0x6f0]
     584: 3d81d3e4     	str	q4, [sp, #0x740]
     588: 6f00e404     	movi	v4.2d, #0000000000000000
     58c: 6e040466     	mov	v6.s[0], v3.s[0]
     590: 6e046425     	mov	v5.s[0], v1.s[3]
     594: 3d81b7f3     	str	q19, [sp, #0x6d0]
     598: 6f00e402     	movi	v2.2d, #0000000000000000
     59c: 3d81c3e0     	str	q0, [sp, #0x700]
     5a0: 6f00e400     	movi	v0.2d, #0000000000000000
     5a4: 6f00e412     	movi	v18.2d, #0000000000000000
     5a8: 3d81aff4     	str	q20, [sp, #0x6b0]
     5ac: 6f00e413     	movi	v19.2d, #0000000000000000
     5b0: 6f00e414     	movi	v20.2d, #0000000000000000
     5b4: 6e042424     	mov	v4.s[0], v1.s[1]
     5b8: 6f00e401     	movi	v1.2d, #0000000000000000
     5bc: 6f00e415     	movi	v21.2d, #0000000000000000
     5c0: 6f00e403     	movi	v3.2d, #0000000000000000
     5c4: 3d81cfe6     	str	q6, [sp, #0x730]
     5c8: 3d81cbe7     	str	q7, [sp, #0x720]
     5cc: 3d81c7f0     	str	q16, [sp, #0x710]
     5d0: 3d81b3e4     	str	q4, [sp, #0x6c0]
     5d4: 6f00e404     	movi	v4.2d, #0000000000000000
     5d8: 3d81bbe5     	str	q5, [sp, #0x6e0]
     5dc: 3d81abe3     	str	q3, [sp, #0x6a0]
     5e0: 3d81a7e3     	str	q3, [sp, #0x690]
     5e4: 3d81a3e3     	str	q3, [sp, #0x680]
     5e8: 3d819fe3     	str	q3, [sp, #0x670]
     5ec: 3d819be3     	str	q3, [sp, #0x660]
     5f0: 3d8197e3     	str	q3, [sp, #0x650]
     5f4: 3d8193e3     	str	q3, [sp, #0x640]
     5f8: 3d818fe3     	str	q3, [sp, #0x630]
     5fc: 3d818be3     	str	q3, [sp, #0x620]
     600: 3d8187e3     	str	q3, [sp, #0x610]
     604: 3d8183e3     	str	q3, [sp, #0x600]
     608: 3d817fe3     	str	q3, [sp, #0x5f0]
     60c: 3d817be3     	str	q3, [sp, #0x5e0]
     610: 3d8177e3     	str	q3, [sp, #0x5d0]
     614: 3d8173e3     	str	q3, [sp, #0x5c0]
     618: 3d816fe3     	str	q3, [sp, #0x5b0]
     61c: 3d816be3     	str	q3, [sp, #0x5a0]
     620: 3d8167e3     	str	q3, [sp, #0x590]
     624: 3d8163e3     	str	q3, [sp, #0x580]
     628: 3d815fe3     	str	q3, [sp, #0x570]
     62c: 3d815be3     	str	q3, [sp, #0x560]
     630: 3d8157e3     	str	q3, [sp, #0x550]
     634: 3d8153e3     	str	q3, [sp, #0x540]
     638: 3d814fe3     	str	q3, [sp, #0x530]
     63c: 3d814be3     	str	q3, [sp, #0x520]
     640: 3d8147e3     	str	q3, [sp, #0x510]
     644: 3d8143e3     	str	q3, [sp, #0x500]
     648: 3d813fe3     	str	q3, [sp, #0x4f0]
     64c: 3d813be3     	str	q3, [sp, #0x4e0]
     650: 3d8137e3     	str	q3, [sp, #0x4d0]
     654: 3d8133e3     	str	q3, [sp, #0x4c0]
     658: 3d812fe3     	str	q3, [sp, #0x4b0]
     65c: 3d812be3     	str	q3, [sp, #0x4a0]
     660: 3d8127e3     	str	q3, [sp, #0x490]
     664: 3d8123e3     	str	q3, [sp, #0x480]
     668: 3d811fe3     	str	q3, [sp, #0x470]
     66c: 3d811be3     	str	q3, [sp, #0x460]
     670: 3d8117e3     	str	q3, [sp, #0x450]
     674: 3d8113e3     	str	q3, [sp, #0x440]
     678: 3d810fe3     	str	q3, [sp, #0x430]
     67c: 3d810be3     	str	q3, [sp, #0x420]
     680: 3d8107e3     	str	q3, [sp, #0x410]
     684: ad0c8fe3     	stp	q3, q3, [sp, #0x190]
     688: ad0d8fe3     	stp	q3, q3, [sp, #0x1b0]
     68c: ad0e8fe3     	stp	q3, q3, [sp, #0x1d0]
     690: ad0f8fe3     	stp	q3, q3, [sp, #0x1f0]
     694: ad108fe3     	stp	q3, q3, [sp, #0x210]
     698: ad118fe3     	stp	q3, q3, [sp, #0x230]
     69c: ad128fe3     	stp	q3, q3, [sp, #0x250]
     6a0: ad138fe3     	stp	q3, q3, [sp, #0x270]
     6a4: ad148fe3     	stp	q3, q3, [sp, #0x290]
     6a8: ad158fe3     	stp	q3, q3, [sp, #0x2b0]
     6ac: ad168fe3     	stp	q3, q3, [sp, #0x2d0]
     6b0: ad178fe3     	stp	q3, q3, [sp, #0x2f0]
     6b4: ad188fe3     	stp	q3, q3, [sp, #0x310]
     6b8: ad198fe3     	stp	q3, q3, [sp, #0x330]
     6bc: ad1a8fe3     	stp	q3, q3, [sp, #0x350]
     6c0: ad1b8fe3     	stp	q3, q3, [sp, #0x370]
     6c4: ad1c8fe3     	stp	q3, q3, [sp, #0x390]
     6c8: ad1d8fe3     	stp	q3, q3, [sp, #0x3b0]
     6cc: ad1e8fe3     	stp	q3, q3, [sp, #0x3d0]
     6d0: ad1f8fe3     	stp	q3, q3, [sp, #0x3f0]
     6d4: ad7e1983     	ldp	q3, q6, [x12, #-0x40]
     6d8: d10241b1     	sub	x17, x13, #0x90
     6dc: ad0777f1     	stp	q17, q29, [sp, #0xe0]
     6e0: d10181af     	sub	x15, x13, #0x60
     6e4: 9100c1b0     	add	x16, x13, #0x30
     6e8: ad016bfc     	stp	q28, q26, [sp, #0x20]
     6ec: 910181b2     	add	x18, x13, #0x60
     6f0: f10021ce     	subs	x14, x14, #0x8
     6f4: ad0263f9     	stp	q25, q24, [sp, #0x40]
     6f8: 2d6861ba     	ldp	s26, s24, [x13, #-0xc0]
     6fc: ad035bf7     	stp	q23, q22, [sp, #0x60]
     700: ad0453f5     	stp	q21, q20, [sp, #0x80]
     704: ad7c4195     	ldp	q21, q16, [x12, #-0x80]
     708: ad000bef     	stp	q15, q2, [sp]
     70c: 0d40923a     	ld1	{ v26.s }[1], [x17]
     710: 910121b1     	add	x17, x13, #0x48
     714: ad054bf3     	stp	q19, q18, [sp, #0xa0]
     718: ad7d7593     	ldp	q19, q29, [x12, #-0x60]
     71c: ad0603e1     	stp	q1, q0, [sp, #0xc0]
     720: 3d82ffe4     	str	q4, [sp, #0xbf0]
     724: ad435d84     	ldp	q4, q23, [x12, #0x60]
     728: ad087bfb     	stp	q27, q30, [sp, #0x100]
     72c: ad426d91     	ldp	q17, q27, [x12, #0x40]
     730: ad093be9     	stp	q9, q14, [sp, #0x120]
     734: 4e933aaf     	zip1	v15.4s, v21.4s, v19.4s
     738: 4e936ab2     	trn2	v18.4s, v21.4s, v19.4s
     73c: ad7f1d8e     	ldp	q14, q7, [x12, #-0x20]
     740: 4d4081fa     	ld1	{ v26.s }[2], [x15]
     744: 4e843a34     	zip1	v20.4s, v17.4s, v4.4s
     748: 2d4065a9     	ldp	s9, s25, [x13]
     74c: ad0a23eb     	stp	q11, q8, [sp, #0x140]
     750: d100c1af     	sub	x15, x13, #0x30
     754: 4e935aab     	uzp2	v11.4s, v21.4s, v19.4s
     758: 4e8e3876     	zip1	v22.4s, v3.4s, v14.4s
     75c: ad41799f     	ldp	q31, q30, [x12, #0x20]
     760: acc87188     	ldp	q8, q28, [x12], #0x100
     764: 4e8e786d     	zip2	v13.4s, v3.4s, v14.4s
     768: 0d409209     	ld1	{ v9.s }[1], [x16]
     76c: 4d4091fa     	ld1	{ v26.s }[3], [x15]
     770: 6e14422a     	ext	v10.16b, v17.16b, v20.16b, #0x8
     774: 910241b0     	add	x16, x13, #0x90
     778: 4e937ab3     	zip2	v19.4s, v21.4s, v19.4s
     77c: 4e95596b     	uzp2	v11.4s, v11.4s, v21.4s
     780: 6e164060     	ext	v0.16b, v3.16b, v22.16b, #0x8
     784: 4e9f3901     	zip1	v1.4s, v8.4s, v31.4s
     788: 6e1846d2     	mov	v18.d[1], v22.d[1]
     78c: 4d408249     	ld1	{ v9.s }[2], [x18]
     790: 6e1c45c3     	mov	v3.s[3], v14.s[2]
     794: 4e847a2e     	zip2	v14.4s, v17.4s, v4.4s
     798: 6e1c4491     	mov	v17.s[3], v4.s[2]
     79c: 4e9f6904     	trn2	v4.4s, v8.4s, v31.4s
     7a0: 4e9f7902     	zip2	v2.4s, v8.4s, v31.4s
     7a4: 4e9f590c     	uzp2	v12.4s, v8.4s, v31.4s
     7a8: 6e1845ab     	mov	v11.d[1], v13.d[1]
     7ac: 4e9e3b9f     	zip1	v31.4s, v28.4s, v30.4s
     7b0: 6e18440f     	mov	v15.d[1], v0.d[1]
     7b4: 3dc1afe0     	ldr	q0, [sp, #0x6b0]
     7b8: 6e184541     	mov	v1.d[1], v10.d[1]
     7bc: 4d409209     	ld1	{ v9.s }[3], [x16]
     7c0: 6e184473     	mov	v19.d[1], v3.d[1]
     7c4: 4e973b6a     	zip1	v10.4s, v27.4s, v23.4s
     7c8: 6e184684     	mov	v4.d[1], v20.d[1]
     7cc: 6e184622     	mov	v2.d[1], v17.d[1]
     7d0: 4e9d3a14     	zip1	v20.4s, v16.4s, v29.4s
     7d4: 4e885985     	uzp2	v5.4s, v12.4s, v8.4s
     7d8: 4e8738c8     	zip1	v8.4s, v6.4s, v7.4s
     7dc: 4e9d6a16     	trn2	v22.4s, v16.4s, v29.4s
     7e0: 4e3acde0     	fmla	v0.4s, v15.4s, v26.4s
     7e4: 4e8778cc     	zip2	v12.4s, v6.4s, v7.4s
     7e8: 4ea61ccd     	mov	v13.16b, v6.16b
     7ec: 6e0a4371     	ext	v17.16b, v27.16b, v10.16b, #0x8
     7f0: 4e9d7a15     	zip2	v21.4s, v16.4s, v29.4s
     7f4: d10231af     	sub	x15, x13, #0x8c
     7f8: 0d4091f8     	ld1	{ v24.s }[1], [x15]
     7fc: d10171af     	sub	x15, x13, #0x5c
     800: 9100d1b0     	add	x16, x13, #0x34
     804: 6e1845c5     	mov	v5.d[1], v14.d[1]
     808: 6e0840c3     	ext	v3.16b, v6.16b, v8.16b, #0x8
     80c: 6e184516     	mov	v22.d[1], v8.d[1]
     810: 3d81afe0     	str	q0, [sp, #0x6b0]
     814: 3dc067e0     	ldr	q0, [sp, #0x190]
     818: 4e9e6b86     	trn2	v6.4s, v28.4s, v30.4s
     81c: 6e18463f     	mov	v31.d[1], v17.d[1]
     820: 6e1c44ed     	mov	v13.s[3], v7.s[2]
     824: 4e977b6e     	zip2	v14.4s, v27.4s, v23.4s
     828: 4e29cc20     	fmla	v0.4s, v1.4s, v9.4s
     82c: 6e1c46fb     	mov	v27.s[3], v23.s[2]
     830: 4e9e7b87     	zip2	v7.4s, v28.4s, v30.4s
     834: 6e184474     	mov	v20.d[1], v3.d[1]
     838: 4e9d5a17     	uzp2	v23.4s, v16.4s, v29.4s
     83c: 4e9e5b9d     	uzp2	v29.4s, v28.4s, v30.4s
     840: 6e184546     	mov	v6.d[1], v10.d[1]
     844: 4d4081f8     	ld1	{ v24.s }[2], [x15]
     848: d100b1af     	sub	x15, x13, #0x2c
     84c: 6e1845b5     	mov	v21.d[1], v13.d[1]
     850: 0d409219     	ld1	{ v25.s }[1], [x16]
     854: 910191b0     	add	x16, x13, #0x64
     858: 3d8067e0     	str	q0, [sp, #0x190]
     85c: 3dc1b3e0     	ldr	q0, [sp, #0x6c0]
     860: 6e184767     	mov	v7.d[1], v27.d[1]
     864: 4e905af7     	uzp2	v23.4s, v23.4s, v16.4s
     868: 4e9c5bb0     	uzp2	v16.4s, v29.4s, v28.4s
     86c: 4d4091f8     	ld1	{ v24.s }[3], [x15]
     870: 4e3ace40     	fmla	v0.4s, v18.4s, v26.4s
     874: 4d408219     	ld1	{ v25.s }[2], [x16]
     878: 910251b0     	add	x16, x13, #0x94
     87c: d10221af     	sub	x15, x13, #0x88
     880: 2d416dbd     	ldp	s29, s27, [x13, #0x8]
     884: 3dc03bf1     	ldr	q17, [sp, #0xe0]
     888: 4ea11c2d     	mov	v13.16b, v1.16b
     88c: 3dc167e3     	ldr	q3, [sp, #0x590]
     890: 6e184597     	mov	v23.d[1], v12.d[1]
     894: 6e1845d0     	mov	v16.d[1], v14.d[1]
     898: 4d409219     	ld1	{ v25.s }[3], [x16]
     89c: 3d81b3e0     	str	q0, [sp, #0x6c0]
     8a0: 3dc06be0     	ldr	q0, [sp, #0x1a0]
     8a4: 9100e1b0     	add	x16, x13, #0x38
     8a8: 0d40921d     	ld1	{ v29.s }[1], [x16]
     8ac: 9101a1b0     	add	x16, x13, #0x68
     8b0: 4ea51cac     	mov	v12.16b, v5.16b
     8b4: 4e29cc80     	fmla	v0.4s, v4.4s, v9.4s
     8b8: 3dc057e8     	ldr	q8, [sp, #0x150]
     8bc: 3dc047fe     	ldr	q30, [sp, #0x110]
     8c0: 3dc04fee     	ldr	q14, [sp, #0x130]
     8c4: 4d40821d     	ld1	{ v29.s }[2], [x16]
     8c8: 910261b0     	add	x16, x13, #0x98
     8cc: 3d806be0     	str	q0, [sp, #0x1a0]
     8d0: 3dc1b7e0     	ldr	q0, [sp, #0x6d0]
     8d4: 4d40921d     	ld1	{ v29.s }[3], [x16]
     8d8: 9100f1b0     	add	x16, x13, #0x3c
     8dc: 4e3ace60     	fmla	v0.4s, v19.4s, v26.4s
     8e0: 0d40921b     	ld1	{ v27.s }[1], [x16]
     8e4: 9101b1b0     	add	x16, x13, #0x6c
     8e8: 4d40821b     	ld1	{ v27.s }[2], [x16]
     8ec: 910271b0     	add	x16, x13, #0x9c
     8f0: 3d81b7e0     	str	q0, [sp, #0x6d0]
     8f4: 3dc06fe0     	ldr	q0, [sp, #0x1b0]
     8f8: 4e29cc40     	fmla	v0.4s, v2.4s, v9.4s
     8fc: 4d40921b     	ld1	{ v27.s }[3], [x16]
     900: 910101b0     	add	x16, x13, #0x40
     904: 3d806fe0     	str	q0, [sp, #0x1b0]
     908: 3dc1bbe0     	ldr	q0, [sp, #0x6e0]
     90c: 4e3acd60     	fmla	v0.4s, v11.4s, v26.4s
     910: 3d81bbe0     	str	q0, [sp, #0x6e0]
     914: 3dc073e0     	ldr	q0, [sp, #0x1c0]
     918: 4e29cca0     	fmla	v0.4s, v5.4s, v9.4s
     91c: 3d8073e0     	str	q0, [sp, #0x1c0]
     920: 3dc1bfe0     	ldr	q0, [sp, #0x6f0]
     924: 4e3ace80     	fmla	v0.4s, v20.4s, v26.4s
     928: 3d81bfe0     	str	q0, [sp, #0x6f0]
     92c: 3dc077e0     	ldr	q0, [sp, #0x1d0]
     930: 4e29cfe0     	fmla	v0.4s, v31.4s, v9.4s
     934: 3d8077e0     	str	q0, [sp, #0x1d0]
     938: 3dc1c3e0     	ldr	q0, [sp, #0x700]
     93c: 4e3acec0     	fmla	v0.4s, v22.4s, v26.4s
     940: 3d81c3e0     	str	q0, [sp, #0x700]
     944: 3dc07be0     	ldr	q0, [sp, #0x1e0]
     948: 4e29ccc0     	fmla	v0.4s, v6.4s, v9.4s
     94c: 3d807be0     	str	q0, [sp, #0x1e0]
     950: 3dc1c7e0     	ldr	q0, [sp, #0x710]
     954: 4e3acea0     	fmla	v0.4s, v21.4s, v26.4s
     958: 3d81c7e0     	str	q0, [sp, #0x710]
     95c: 3dc07fe0     	ldr	q0, [sp, #0x1f0]
     960: 4e29cce0     	fmla	v0.4s, v7.4s, v9.4s
     964: 3d807fe0     	str	q0, [sp, #0x1f0]
     968: 3dc1cbe0     	ldr	q0, [sp, #0x720]
     96c: 4e3acee0     	fmla	v0.4s, v23.4s, v26.4s
     970: 2d6969bc     	ldp	s28, s26, [x13, #-0xb8]
     974: 0d4091fc     	ld1	{ v28.s }[1], [x15]
     978: d10161af     	sub	x15, x13, #0x58
     97c: 3d81cbe0     	str	q0, [sp, #0x720]
     980: 3dc083e0     	ldr	q0, [sp, #0x200]
     984: 4e29ce00     	fmla	v0.4s, v16.4s, v9.4s
     988: 4d4081fc     	ld1	{ v28.s }[2], [x15]
     98c: d100a1af     	sub	x15, x13, #0x28
     990: 3dc04be9     	ldr	q9, [sp, #0x120]
     994: 4d4091fc     	ld1	{ v28.s }[3], [x15]
     998: d10211af     	sub	x15, x13, #0x84
     99c: 3d8083e0     	str	q0, [sp, #0x200]
     9a0: 3dc1cfe0     	ldr	q0, [sp, #0x730]
     9a4: 0d4091fa     	ld1	{ v26.s }[1], [x15]
     9a8: d10151af     	sub	x15, x13, #0x54
     9ac: 4e38cde0     	fmla	v0.4s, v15.4s, v24.4s
     9b0: 4d4081fa     	ld1	{ v26.s }[2], [x15]
     9b4: d10091af     	sub	x15, x13, #0x24
     9b8: 3d81cfe0     	str	q0, [sp, #0x730]
     9bc: 3dc087e0     	ldr	q0, [sp, #0x210]
     9c0: 4d4091fa     	ld1	{ v26.s }[3], [x15]
     9c4: d10201af     	sub	x15, x13, #0x80
     9c8: 4e39cc20     	fmla	v0.4s, v1.4s, v25.4s
     9cc: 3d8087e0     	str	q0, [sp, #0x210]
     9d0: 3dc1d3e0     	ldr	q0, [sp, #0x740]
     9d4: 4e38ce40     	fmla	v0.4s, v18.4s, v24.4s
     9d8: 3d81d3e0     	str	q0, [sp, #0x740]
     9dc: 3dc08be0     	ldr	q0, [sp, #0x220]
     9e0: 4e39cc80     	fmla	v0.4s, v4.4s, v25.4s
     9e4: 3d808be0     	str	q0, [sp, #0x220]
     9e8: 3dc1d7e0     	ldr	q0, [sp, #0x750]
     9ec: 4e38ce60     	fmla	v0.4s, v19.4s, v24.4s
     9f0: 3d81d7e0     	str	q0, [sp, #0x750]
     9f4: 3dc08fe0     	ldr	q0, [sp, #0x230]
     9f8: 4e39cc40     	fmla	v0.4s, v2.4s, v25.4s
     9fc: 3d808fe0     	str	q0, [sp, #0x230]
     a00: 3dc1dbe0     	ldr	q0, [sp, #0x760]
     a04: 4e38cd60     	fmla	v0.4s, v11.4s, v24.4s
     a08: 3d81dbe0     	str	q0, [sp, #0x760]
     a0c: 3dc093e0     	ldr	q0, [sp, #0x240]
     a10: 4e39cca0     	fmla	v0.4s, v5.4s, v25.4s
     a14: 3d8093e0     	str	q0, [sp, #0x240]
     a18: 3dc1dfe0     	ldr	q0, [sp, #0x770]
     a1c: 4e38ce80     	fmla	v0.4s, v20.4s, v24.4s
     a20: 3d81dfe0     	str	q0, [sp, #0x770]
     a24: 3dc097e0     	ldr	q0, [sp, #0x250]
     a28: 4e39cfe0     	fmla	v0.4s, v31.4s, v25.4s
     a2c: 3d8097e0     	str	q0, [sp, #0x250]
     a30: 3dc1e3e0     	ldr	q0, [sp, #0x780]
     a34: 4e38cec0     	fmla	v0.4s, v22.4s, v24.4s
     a38: 3d81e3e0     	str	q0, [sp, #0x780]
     a3c: 3dc09be0     	ldr	q0, [sp, #0x260]
     a40: 4e39ccc0     	fmla	v0.4s, v6.4s, v25.4s
     a44: 3d809be0     	str	q0, [sp, #0x260]
     a48: 3dc1e7e0     	ldr	q0, [sp, #0x790]
     a4c: 4e38cea0     	fmla	v0.4s, v21.4s, v24.4s
     a50: 3d81e7e0     	str	q0, [sp, #0x790]
     a54: 3dc09fe0     	ldr	q0, [sp, #0x270]
     a58: 4e39cce0     	fmla	v0.4s, v7.4s, v25.4s
     a5c: 3d809fe0     	str	q0, [sp, #0x270]
     a60: 3dc1ebe0     	ldr	q0, [sp, #0x7a0]
     a64: 4e38cee0     	fmla	v0.4s, v23.4s, v24.4s
     a68: 3d81ebe0     	str	q0, [sp, #0x7a0]
     a6c: 3dc0a3e0     	ldr	q0, [sp, #0x280]
     a70: 4e39ce00     	fmla	v0.4s, v16.4s, v25.4s
     a74: 3d80a3e0     	str	q0, [sp, #0x280]
     a78: 3dc1efe0     	ldr	q0, [sp, #0x7b0]
     a7c: 4e3ccde0     	fmla	v0.4s, v15.4s, v28.4s
     a80: 3d81efe0     	str	q0, [sp, #0x7b0]
     a84: 3dc0a7e0     	ldr	q0, [sp, #0x290]
     a88: 4e3dcc20     	fmla	v0.4s, v1.4s, v29.4s
     a8c: 3d80a7e0     	str	q0, [sp, #0x290]
     a90: 3dc1f3e0     	ldr	q0, [sp, #0x7c0]
     a94: 4e3cce40     	fmla	v0.4s, v18.4s, v28.4s
     a98: 3d81f3e0     	str	q0, [sp, #0x7c0]
     a9c: 3dc0abe0     	ldr	q0, [sp, #0x2a0]
     aa0: 4e3dcc80     	fmla	v0.4s, v4.4s, v29.4s
     aa4: 3d80abe0     	str	q0, [sp, #0x2a0]
     aa8: 3dc1f7e0     	ldr	q0, [sp, #0x7d0]
     aac: 4e3cce60     	fmla	v0.4s, v19.4s, v28.4s
     ab0: 3d81f7e0     	str	q0, [sp, #0x7d0]
     ab4: 3dc0afe0     	ldr	q0, [sp, #0x2b0]
     ab8: 4e3dcc40     	fmla	v0.4s, v2.4s, v29.4s
     abc: 3d80afe0     	str	q0, [sp, #0x2b0]
     ac0: 3dc1fbe0     	ldr	q0, [sp, #0x7e0]
     ac4: 4e3ccd60     	fmla	v0.4s, v11.4s, v28.4s
     ac8: 3d81fbe0     	str	q0, [sp, #0x7e0]
     acc: 3dc0b3e0     	ldr	q0, [sp, #0x2c0]
     ad0: 4e3dcca0     	fmla	v0.4s, v5.4s, v29.4s
     ad4: 3d80b3e0     	str	q0, [sp, #0x2c0]
     ad8: 3dc1ffe0     	ldr	q0, [sp, #0x7f0]
     adc: 4e3cce80     	fmla	v0.4s, v20.4s, v28.4s
     ae0: 3d81ffe0     	str	q0, [sp, #0x7f0]
     ae4: 3dc0b7e0     	ldr	q0, [sp, #0x2d0]
     ae8: 4e3dcfe0     	fmla	v0.4s, v31.4s, v29.4s
     aec: 3d80b7e0     	str	q0, [sp, #0x2d0]
     af0: 3dc203e0     	ldr	q0, [sp, #0x800]
     af4: 4e3ccec0     	fmla	v0.4s, v22.4s, v28.4s
     af8: 3d8203e0     	str	q0, [sp, #0x800]
     afc: 3dc0bbe0     	ldr	q0, [sp, #0x2e0]
     b00: 4e3dccc0     	fmla	v0.4s, v6.4s, v29.4s
     b04: 3d80bbe0     	str	q0, [sp, #0x2e0]
     b08: 3dc207e0     	ldr	q0, [sp, #0x810]
     b0c: 4e3ccea0     	fmla	v0.4s, v21.4s, v28.4s
     b10: 3d8207e0     	str	q0, [sp, #0x810]
     b14: 3dc0bfe0     	ldr	q0, [sp, #0x2f0]
     b18: 4e3dcce0     	fmla	v0.4s, v7.4s, v29.4s
     b1c: 3d80bfe0     	str	q0, [sp, #0x2f0]
     b20: 3dc20be0     	ldr	q0, [sp, #0x820]
     b24: 4e3ccee0     	fmla	v0.4s, v23.4s, v28.4s
     b28: 2d6a71b9     	ldp	s25, s28, [x13, #-0xb0]
     b2c: 0d4091f9     	ld1	{ v25.s }[1], [x15]
     b30: d10141af     	sub	x15, x13, #0x50
     b34: 3d820be0     	str	q0, [sp, #0x820]
     b38: 3dc0c3e0     	ldr	q0, [sp, #0x300]
     b3c: 4e3dce00     	fmla	v0.4s, v16.4s, v29.4s
     b40: 2d4261bd     	ldp	s29, s24, [x13, #0x10]
     b44: 4d4081f9     	ld1	{ v25.s }[2], [x15]
     b48: d10081af     	sub	x15, x13, #0x20
     b4c: 0d40921d     	ld1	{ v29.s }[1], [x16]
     b50: 9101c1b0     	add	x16, x13, #0x70
     b54: 3d80c3e0     	str	q0, [sp, #0x300]
     b58: 3dc20fe0     	ldr	q0, [sp, #0x830]
     b5c: 4d4091f9     	ld1	{ v25.s }[3], [x15]
     b60: d101f1af     	sub	x15, x13, #0x7c
     b64: 4e3acde0     	fmla	v0.4s, v15.4s, v26.4s
     b68: 4d40821d     	ld1	{ v29.s }[2], [x16]
     b6c: 910281b0     	add	x16, x13, #0xa0
     b70: 0d4091fc     	ld1	{ v28.s }[1], [x15]
     b74: d10131af     	sub	x15, x13, #0x4c
     b78: 4e39ce91     	fmla	v17.4s, v20.4s, v25.4s
     b7c: 4d40921d     	ld1	{ v29.s }[3], [x16]
     b80: 910111b0     	add	x16, x13, #0x44
     b84: 3d820fe0     	str	q0, [sp, #0x830]
     b88: 3dc0c7e0     	ldr	q0, [sp, #0x310]
     b8c: 4d4081fc     	ld1	{ v28.s }[2], [x15]
     b90: d10071af     	sub	x15, x13, #0x1c
     b94: 0d409218     	ld1	{ v24.s }[1], [x16]
     b98: 9101d1b0     	add	x16, x13, #0x74
     b9c: 4e3bcc20     	fmla	v0.4s, v1.4s, v27.4s
     ba0: 4d4091fc     	ld1	{ v28.s }[3], [x15]
     ba4: 910291af     	add	x15, x13, #0xa4
     ba8: 4d408218     	ld1	{ v24.s }[2], [x16]
     bac: d101e1b0     	sub	x16, x13, #0x78
     bb0: 3d80c7e0     	str	q0, [sp, #0x310]
     bb4: 3dc213e0     	ldr	q0, [sp, #0x840]
     bb8: 4d4091f8     	ld1	{ v24.s }[3], [x15]
     bbc: d10121af     	sub	x15, x13, #0x48
     bc0: 4e3ace40     	fmla	v0.4s, v18.4s, v26.4s
     bc4: 3d8213e0     	str	q0, [sp, #0x840]
     bc8: 3dc0cbe0     	ldr	q0, [sp, #0x320]
     bcc: 4e3bcc80     	fmla	v0.4s, v4.4s, v27.4s
     bd0: 3d80cbe0     	str	q0, [sp, #0x320]
     bd4: 3dc217e0     	ldr	q0, [sp, #0x850]
     bd8: 4e3ace60     	fmla	v0.4s, v19.4s, v26.4s
     bdc: 3d8217e0     	str	q0, [sp, #0x850]
     be0: 3dc0cfe0     	ldr	q0, [sp, #0x330]
     be4: 4e3bcc40     	fmla	v0.4s, v2.4s, v27.4s
     be8: 3d80cfe0     	str	q0, [sp, #0x330]
     bec: 3dc21be0     	ldr	q0, [sp, #0x860]
     bf0: 4e3acd60     	fmla	v0.4s, v11.4s, v26.4s
     bf4: 3d821be0     	str	q0, [sp, #0x860]
     bf8: 3dc0d3e0     	ldr	q0, [sp, #0x340]
     bfc: 4e3bcca0     	fmla	v0.4s, v5.4s, v27.4s
     c00: 3d80d3e0     	str	q0, [sp, #0x340]
     c04: 3dc21fe0     	ldr	q0, [sp, #0x870]
     c08: 4e3ace80     	fmla	v0.4s, v20.4s, v26.4s
     c0c: 3d821fe0     	str	q0, [sp, #0x870]
     c10: 3dc0d7e0     	ldr	q0, [sp, #0x350]
     c14: 4e3bcfe0     	fmla	v0.4s, v31.4s, v27.4s
     c18: 3d80d7e0     	str	q0, [sp, #0x350]
     c1c: 3dc223e0     	ldr	q0, [sp, #0x880]
     c20: 4e3acec0     	fmla	v0.4s, v22.4s, v26.4s
     c24: 3d8223e0     	str	q0, [sp, #0x880]
     c28: 3dc0dbe0     	ldr	q0, [sp, #0x360]
     c2c: 4e3bccc0     	fmla	v0.4s, v6.4s, v27.4s
     c30: 3d80dbe0     	str	q0, [sp, #0x360]
     c34: 3dc227e0     	ldr	q0, [sp, #0x890]
     c38: 4e3acea0     	fmla	v0.4s, v21.4s, v26.4s
     c3c: 3d8227e0     	str	q0, [sp, #0x890]
     c40: 3dc0dfe0     	ldr	q0, [sp, #0x370]
     c44: 4e3bcce0     	fmla	v0.4s, v7.4s, v27.4s
     c48: 3d80dfe0     	str	q0, [sp, #0x370]
     c4c: 3dc22be0     	ldr	q0, [sp, #0x8a0]
     c50: 4e3acee0     	fmla	v0.4s, v23.4s, v26.4s
     c54: 3d822be0     	str	q0, [sp, #0x8a0]
     c58: 3dc0e3e0     	ldr	q0, [sp, #0x380]
     c5c: 4e3bce00     	fmla	v0.4s, v16.4s, v27.4s
     c60: 2d4369bb     	ldp	s27, s26, [x13, #0x18]
     c64: 0d40923b     	ld1	{ v27.s }[1], [x17]
     c68: 3d80e3e0     	str	q0, [sp, #0x380]
     c6c: 3dc22fe0     	ldr	q0, [sp, #0x8b0]
     c70: 4e39cde0     	fmla	v0.4s, v15.4s, v25.4s
     c74: 3d822fe0     	str	q0, [sp, #0x8b0]
     c78: 3dc0e7e0     	ldr	q0, [sp, #0x390]
     c7c: 4e3dcc20     	fmla	v0.4s, v1.4s, v29.4s
     c80: 3d80e7e0     	str	q0, [sp, #0x390]
     c84: 3dc233e0     	ldr	q0, [sp, #0x8c0]
     c88: 4e39ce40     	fmla	v0.4s, v18.4s, v25.4s
     c8c: 3d8233e0     	str	q0, [sp, #0x8c0]
     c90: 3dc0ebe0     	ldr	q0, [sp, #0x3a0]
     c94: 4e3dcc80     	fmla	v0.4s, v4.4s, v29.4s
     c98: 3d80ebe0     	str	q0, [sp, #0x3a0]
     c9c: 3dc237e0     	ldr	q0, [sp, #0x8d0]
     ca0: 4e39ce60     	fmla	v0.4s, v19.4s, v25.4s
     ca4: 3d8237e0     	str	q0, [sp, #0x8d0]
     ca8: 3dc0efe0     	ldr	q0, [sp, #0x3b0]
     cac: 4e3dcc40     	fmla	v0.4s, v2.4s, v29.4s
     cb0: 3d80efe0     	str	q0, [sp, #0x3b0]
     cb4: 3dc23be0     	ldr	q0, [sp, #0x8e0]
     cb8: 4e39cd60     	fmla	v0.4s, v11.4s, v25.4s
     cbc: 3d823be0     	str	q0, [sp, #0x8e0]
     cc0: 3dc0f3e0     	ldr	q0, [sp, #0x3c0]
     cc4: 4e3dcca0     	fmla	v0.4s, v5.4s, v29.4s
     cc8: 3d80f3e0     	str	q0, [sp, #0x3c0]
     ccc: 3dc0f7e0     	ldr	q0, [sp, #0x3d0]
     cd0: 4e3dcfe0     	fmla	v0.4s, v31.4s, v29.4s
     cd4: 3d80f7e0     	str	q0, [sp, #0x3d0]
     cd8: 3dc23fe0     	ldr	q0, [sp, #0x8f0]
     cdc: 4e39cec0     	fmla	v0.4s, v22.4s, v25.4s
     ce0: 3d823fe0     	str	q0, [sp, #0x8f0]
     ce4: 3dc0fbe0     	ldr	q0, [sp, #0x3e0]
     ce8: 4e3dccc0     	fmla	v0.4s, v6.4s, v29.4s
     cec: 3d80fbe0     	str	q0, [sp, #0x3e0]
     cf0: 3dc243e0     	ldr	q0, [sp, #0x900]
     cf4: 4e39cea0     	fmla	v0.4s, v21.4s, v25.4s
     cf8: 3d8243e0     	str	q0, [sp, #0x900]
     cfc: 3dc0ffe0     	ldr	q0, [sp, #0x3f0]
     d00: 4e3dcce0     	fmla	v0.4s, v7.4s, v29.4s
     d04: 3d80ffe0     	str	q0, [sp, #0x3f0]
     d08: 3dc247e0     	ldr	q0, [sp, #0x910]
     d0c: 4e39cee0     	fmla	v0.4s, v23.4s, v25.4s
     d10: 3d8247e0     	str	q0, [sp, #0x910]
     d14: 3dc103e0     	ldr	q0, [sp, #0x400]
     d18: 4e3dce00     	fmla	v0.4s, v16.4s, v29.4s
     d1c: 2d6b65bd     	ldp	s29, s25, [x13, #-0xa8]
     d20: 0d40921d     	ld1	{ v29.s }[1], [x16]
     d24: 9101e1b0     	add	x16, x13, #0x78
     d28: 3d8103e0     	str	q0, [sp, #0x400]
     d2c: 3dc24be0     	ldr	q0, [sp, #0x920]
     d30: 4d40821b     	ld1	{ v27.s }[2], [x16]
     d34: 9102a1b0     	add	x16, x13, #0xa8
     d38: 4e3ccde0     	fmla	v0.4s, v15.4s, v28.4s
     d3c: 4d4081fd     	ld1	{ v29.s }[2], [x15]
     d40: d10061af     	sub	x15, x13, #0x18
     d44: 4d40921b     	ld1	{ v27.s }[3], [x16]
     d48: 910131b0     	add	x16, x13, #0x4c
     d4c: 0d40921a     	ld1	{ v26.s }[1], [x16]
     d50: 9101f1b0     	add	x16, x13, #0x7c
     d54: 4d4091fd     	ld1	{ v29.s }[3], [x15]
     d58: d101d1af     	sub	x15, x13, #0x74
     d5c: 3d824be0     	str	q0, [sp, #0x920]
     d60: 3dc24fe0     	ldr	q0, [sp, #0x930]
     d64: 0d4091f9     	ld1	{ v25.s }[1], [x15]
     d68: d10111af     	sub	x15, x13, #0x44
     d6c: 4d40821a     	ld1	{ v26.s }[2], [x16]
     d70: 9102b1b0     	add	x16, x13, #0xac
     d74: 4e3cce40     	fmla	v0.4s, v18.4s, v28.4s
     d78: 4d4081f9     	ld1	{ v25.s }[2], [x15]
     d7c: d10051af     	sub	x15, x13, #0x14
     d80: 4d40921a     	ld1	{ v26.s }[3], [x16]
     d84: d101b1b0     	sub	x16, x13, #0x6c
     d88: 3d824fe0     	str	q0, [sp, #0x930]
     d8c: 3dc253e0     	ldr	q0, [sp, #0x940]
     d90: 4d4091f9     	ld1	{ v25.s }[3], [x15]
     d94: d101c1af     	sub	x15, x13, #0x70
     d98: 4e3cce60     	fmla	v0.4s, v19.4s, v28.4s
     d9c: 3d8253e0     	str	q0, [sp, #0x940]
     da0: 3dc257e0     	ldr	q0, [sp, #0x950]
     da4: 4e3ccd60     	fmla	v0.4s, v11.4s, v28.4s
     da8: 3d8257e0     	str	q0, [sp, #0x950]
     dac: 3dc25be0     	ldr	q0, [sp, #0x960]
     db0: 4e3cce80     	fmla	v0.4s, v20.4s, v28.4s
     db4: 3d825be0     	str	q0, [sp, #0x960]
     db8: 3dc25fe0     	ldr	q0, [sp, #0x970]
     dbc: 4e3ccec0     	fmla	v0.4s, v22.4s, v28.4s
     dc0: 3d825fe0     	str	q0, [sp, #0x970]
     dc4: 3dc263e0     	ldr	q0, [sp, #0x980]
     dc8: 4e3ccea0     	fmla	v0.4s, v21.4s, v28.4s
     dcc: 3d8263e0     	str	q0, [sp, #0x980]
     dd0: 3dc267e0     	ldr	q0, [sp, #0x990]
     dd4: 4e3ccee0     	fmla	v0.4s, v23.4s, v28.4s
     dd8: 3d8267e0     	str	q0, [sp, #0x990]
     ddc: 3dc107e0     	ldr	q0, [sp, #0x410]
     de0: 4e38cc20     	fmla	v0.4s, v1.4s, v24.4s
     de4: 3d8107e0     	str	q0, [sp, #0x410]
     de8: 3dc10be0     	ldr	q0, [sp, #0x420]
     dec: 4e38cc80     	fmla	v0.4s, v4.4s, v24.4s
     df0: 3d810be0     	str	q0, [sp, #0x420]
     df4: 3dc10fe0     	ldr	q0, [sp, #0x430]
     df8: 4e38cc40     	fmla	v0.4s, v2.4s, v24.4s
     dfc: 3d810fe0     	str	q0, [sp, #0x430]
     e00: 3dc113e0     	ldr	q0, [sp, #0x440]
     e04: 4e38cca0     	fmla	v0.4s, v5.4s, v24.4s
     e08: 3d8113e0     	str	q0, [sp, #0x440]
     e0c: 3dc117e0     	ldr	q0, [sp, #0x450]
     e10: 4e38cfe0     	fmla	v0.4s, v31.4s, v24.4s
     e14: 3d8117e0     	str	q0, [sp, #0x450]
     e18: 3dc11be0     	ldr	q0, [sp, #0x460]
     e1c: 4e38ccc0     	fmla	v0.4s, v6.4s, v24.4s
     e20: 3d811be0     	str	q0, [sp, #0x460]
     e24: 3dc11fe0     	ldr	q0, [sp, #0x470]
     e28: 4e38cce0     	fmla	v0.4s, v7.4s, v24.4s
     e2c: 3d811fe0     	str	q0, [sp, #0x470]
     e30: 3dc123e0     	ldr	q0, [sp, #0x480]
     e34: 4e38ce00     	fmla	v0.4s, v16.4s, v24.4s
     e38: 3d8123e0     	str	q0, [sp, #0x480]
     e3c: 3dc26be0     	ldr	q0, [sp, #0x9a0]
     e40: 4e3dcde0     	fmla	v0.4s, v15.4s, v29.4s
     e44: 3d826be0     	str	q0, [sp, #0x9a0]
     e48: 3dc127e0     	ldr	q0, [sp, #0x490]
     e4c: 4e3bcc20     	fmla	v0.4s, v1.4s, v27.4s
     e50: 3d8127e0     	str	q0, [sp, #0x490]
     e54: 3dc26fe0     	ldr	q0, [sp, #0x9b0]
     e58: 4e3dce40     	fmla	v0.4s, v18.4s, v29.4s
     e5c: 3d826fe0     	str	q0, [sp, #0x9b0]
     e60: 3dc12be0     	ldr	q0, [sp, #0x4a0]
     e64: 4e3bcc80     	fmla	v0.4s, v4.4s, v27.4s
     e68: 3d812be0     	str	q0, [sp, #0x4a0]
     e6c: 3dc273e0     	ldr	q0, [sp, #0x9c0]
     e70: 4e3dce60     	fmla	v0.4s, v19.4s, v29.4s
     e74: 3d8273e0     	str	q0, [sp, #0x9c0]
     e78: 3dc12fe0     	ldr	q0, [sp, #0x4b0]
     e7c: 4e3bcc40     	fmla	v0.4s, v2.4s, v27.4s
     e80: 3d812fe0     	str	q0, [sp, #0x4b0]
     e84: 3dc277e0     	ldr	q0, [sp, #0x9d0]
     e88: 4e3dcd60     	fmla	v0.4s, v11.4s, v29.4s
     e8c: 3d8277e0     	str	q0, [sp, #0x9d0]
     e90: 3dc133e0     	ldr	q0, [sp, #0x4c0]
     e94: 4e3bcca0     	fmla	v0.4s, v5.4s, v27.4s
     e98: 3d8133e0     	str	q0, [sp, #0x4c0]
     e9c: 3dc27be0     	ldr	q0, [sp, #0x9e0]
     ea0: 4e3dce80     	fmla	v0.4s, v20.4s, v29.4s
     ea4: 3d827be0     	str	q0, [sp, #0x9e0]
     ea8: 3dc137e0     	ldr	q0, [sp, #0x4d0]
     eac: 4e3bcfe0     	fmla	v0.4s, v31.4s, v27.4s
     eb0: 3d8137e0     	str	q0, [sp, #0x4d0]
     eb4: 3dc27fe0     	ldr	q0, [sp, #0x9f0]
     eb8: 4e3dcec0     	fmla	v0.4s, v22.4s, v29.4s
     ebc: 3d827fe0     	str	q0, [sp, #0x9f0]
     ec0: 3dc13be0     	ldr	q0, [sp, #0x4e0]
     ec4: 4e3bccc0     	fmla	v0.4s, v6.4s, v27.4s
     ec8: 3d813be0     	str	q0, [sp, #0x4e0]
     ecc: 3dc283e0     	ldr	q0, [sp, #0xa00]
     ed0: 4e3dcea0     	fmla	v0.4s, v21.4s, v29.4s
     ed4: 3d8283e0     	str	q0, [sp, #0xa00]
     ed8: 3dc287e0     	ldr	q0, [sp, #0xa10]
     edc: 4e3dcee0     	fmla	v0.4s, v23.4s, v29.4s
     ee0: 3dc03ffd     	ldr	q29, [sp, #0xf0]
     ee4: 3d8287e0     	str	q0, [sp, #0xa10]
     ee8: 3dc13fe0     	ldr	q0, [sp, #0x4f0]
     eec: 4e3bcce0     	fmla	v0.4s, v7.4s, v27.4s
     ef0: 3d813fe0     	str	q0, [sp, #0x4f0]
     ef4: 3dc143e0     	ldr	q0, [sp, #0x500]
     ef8: 4e3bce00     	fmla	v0.4s, v16.4s, v27.4s
     efc: 2d6c6db8     	ldp	s24, s27, [x13, #-0xa0]
     f00: 0d4091f8     	ld1	{ v24.s }[1], [x15]
     f04: d10101af     	sub	x15, x13, #0x40
     f08: 0d40921b     	ld1	{ v27.s }[1], [x16]
     f0c: 3d8143e0     	str	q0, [sp, #0x500]
     f10: 3dc28be0     	ldr	q0, [sp, #0xa20]
     f14: d101a1b0     	sub	x16, x13, #0x68
     f18: 4e39cde0     	fmla	v0.4s, v15.4s, v25.4s
     f1c: 4d4081f8     	ld1	{ v24.s }[2], [x15]
     f20: d10041af     	sub	x15, x13, #0x10
     f24: 4d4091f8     	ld1	{ v24.s }[3], [x15]
     f28: d100f1af     	sub	x15, x13, #0x3c
     f2c: 3d828be0     	str	q0, [sp, #0xa20]
     f30: 3dc147e0     	ldr	q0, [sp, #0x510]
     f34: 4d4081fb     	ld1	{ v27.s }[2], [x15]
     f38: d10031af     	sub	x15, x13, #0xc
     f3c: 4e3acc20     	fmla	v0.4s, v1.4s, v26.4s
     f40: 3dc063e1     	ldr	q1, [sp, #0x180]
     f44: 4d4091fb     	ld1	{ v27.s }[3], [x15]
     f48: 910141af     	add	x15, x13, #0x50
     f4c: 3d8147e0     	str	q0, [sp, #0x510]
     f50: 3dc28fe0     	ldr	q0, [sp, #0xa30]
     f54: 4e3bce9d     	fmla	v29.4s, v20.4s, v27.4s
     f58: 4e39ce40     	fmla	v0.4s, v18.4s, v25.4s
     f5c: 3d828fe0     	str	q0, [sp, #0xa30]
     f60: 3dc14be0     	ldr	q0, [sp, #0x520]
     f64: 4e3acc80     	fmla	v0.4s, v4.4s, v26.4s
     f68: 3d814be0     	str	q0, [sp, #0x520]
     f6c: 3dc293e0     	ldr	q0, [sp, #0xa40]
     f70: 4e39ce60     	fmla	v0.4s, v19.4s, v25.4s
     f74: 3d8293e0     	str	q0, [sp, #0xa40]
     f78: 3dc14fe0     	ldr	q0, [sp, #0x530]
     f7c: 4e3acc40     	fmla	v0.4s, v2.4s, v26.4s
     f80: 3d814fe0     	str	q0, [sp, #0x530]
     f84: 3dc297e0     	ldr	q0, [sp, #0xa50]
     f88: 4e39cd60     	fmla	v0.4s, v11.4s, v25.4s
     f8c: 3d8297e0     	str	q0, [sp, #0xa50]
     f90: 3dc153e0     	ldr	q0, [sp, #0x540]
     f94: 4e3acca0     	fmla	v0.4s, v5.4s, v26.4s
     f98: 3dc16fe5     	ldr	q5, [sp, #0x5b0]
     f9c: 3d8153e0     	str	q0, [sp, #0x540]
     fa0: 3dc29be0     	ldr	q0, [sp, #0xa60]
     fa4: 4e39ce80     	fmla	v0.4s, v20.4s, v25.4s
     fa8: 3d829be0     	str	q0, [sp, #0xa60]
     fac: 3dc157e0     	ldr	q0, [sp, #0x550]
     fb0: 4e3acfe0     	fmla	v0.4s, v31.4s, v26.4s
     fb4: 3d8157e0     	str	q0, [sp, #0x550]
     fb8: 3dc29fe0     	ldr	q0, [sp, #0xa70]
     fbc: 4e39cec0     	fmla	v0.4s, v22.4s, v25.4s
     fc0: 3d829fe0     	str	q0, [sp, #0xa70]
     fc4: 3dc15be0     	ldr	q0, [sp, #0x560]
     fc8: 4e3accc0     	fmla	v0.4s, v6.4s, v26.4s
     fcc: 3d815be0     	str	q0, [sp, #0x560]
     fd0: 3dc2a3e0     	ldr	q0, [sp, #0xa80]
     fd4: 4e39cea0     	fmla	v0.4s, v21.4s, v25.4s
     fd8: 3d82a3e0     	str	q0, [sp, #0xa80]
     fdc: 3dc15fe0     	ldr	q0, [sp, #0x570]
     fe0: 4e3acce0     	fmla	v0.4s, v7.4s, v26.4s
     fe4: 3d815fe0     	str	q0, [sp, #0x570]
     fe8: 3dc2a7e0     	ldr	q0, [sp, #0xa90]
     fec: 4e39cee0     	fmla	v0.4s, v23.4s, v25.4s
     ff0: 3d82a7e0     	str	q0, [sp, #0xa90]
     ff4: 3dc163e0     	ldr	q0, [sp, #0x580]
     ff8: 4e3ace00     	fmla	v0.4s, v16.4s, v26.4s
     ffc: 2d6d69b9     	ldp	s25, s26, [x13, #-0x98]
    1000: 0d409219     	ld1	{ v25.s }[1], [x16]
    1004: d100e1b0     	sub	x16, x13, #0x38
    1008: 3d8163e0     	str	q0, [sp, #0x580]
    100c: 3dc2abe0     	ldr	q0, [sp, #0xaa0]
    1010: 4e38cde0     	fmla	v0.4s, v15.4s, v24.4s
    1014: 4d408219     	ld1	{ v25.s }[2], [x16]
    1018: d10191b0     	sub	x16, x13, #0x64
    101c: 0d40921a     	ld1	{ v26.s }[1], [x16]
    1020: d10021b0     	sub	x16, x13, #0x8
    1024: 4d409219     	ld1	{ v25.s }[3], [x16]
    1028: d100d1b0     	sub	x16, x13, #0x34
    102c: 3d82abe0     	str	q0, [sp, #0xaa0]
    1030: 3dc2afe0     	ldr	q0, [sp, #0xab0]
    1034: 4d40821a     	ld1	{ v26.s }[2], [x16]
    1038: 9102c1b0     	add	x16, x13, #0xb0
    103c: 4e38ce40     	fmla	v0.4s, v18.4s, v24.4s
    1040: 4e39ce9e     	fmla	v30.4s, v20.4s, v25.4s
    1044: 3d82afe0     	str	q0, [sp, #0xab0]
    1048: 3dc2b3e0     	ldr	q0, [sp, #0xac0]
    104c: 4e38ce60     	fmla	v0.4s, v19.4s, v24.4s
    1050: 3d82b3e0     	str	q0, [sp, #0xac0]
    1054: 3dc2b7e0     	ldr	q0, [sp, #0xad0]
    1058: 4e38cd60     	fmla	v0.4s, v11.4s, v24.4s
    105c: 3d82b7e0     	str	q0, [sp, #0xad0]
    1060: 3dc2bbe0     	ldr	q0, [sp, #0xae0]
    1064: 4e38ce80     	fmla	v0.4s, v20.4s, v24.4s
    1068: 3d82bbe0     	str	q0, [sp, #0xae0]
    106c: 3dc2bfe0     	ldr	q0, [sp, #0xaf0]
    1070: 4e38cec0     	fmla	v0.4s, v22.4s, v24.4s
    1074: 3d82bfe0     	str	q0, [sp, #0xaf0]
    1078: 3dc2c3e0     	ldr	q0, [sp, #0xb00]
    107c: 4e38cea0     	fmla	v0.4s, v21.4s, v24.4s
    1080: 3d82c3e0     	str	q0, [sp, #0xb00]
    1084: 3dc2c7e0     	ldr	q0, [sp, #0xb10]
    1088: 4e38cee0     	fmla	v0.4s, v23.4s, v24.4s
    108c: 2d4461bc     	ldp	s28, s24, [x13, #0x20]
    1090: 0d4091fc     	ld1	{ v28.s }[1], [x15]
    1094: d10011af     	sub	x15, x13, #0x4
    1098: 4d4091fa     	ld1	{ v26.s }[3], [x15]
    109c: 910201af     	add	x15, x13, #0x80
    10a0: 3d82c7e0     	str	q0, [sp, #0xb10]
    10a4: 3dc2cbe0     	ldr	q0, [sp, #0xb20]
    10a8: 4d4081fc     	ld1	{ v28.s }[2], [x15]
    10ac: 910151af     	add	x15, x13, #0x54
    10b0: 4e3bcde0     	fmla	v0.4s, v15.4s, v27.4s
    10b4: 0d4091f8     	ld1	{ v24.s }[1], [x15]
    10b8: 910211af     	add	x15, x13, #0x84
    10bc: 4e3ace61     	fmla	v1.4s, v19.4s, v26.4s
    10c0: 4e3acde9     	fmla	v9.4s, v15.4s, v26.4s
    10c4: 4d40921c     	ld1	{ v28.s }[3], [x16]
    10c8: 9102d1b0     	add	x16, x13, #0xb4
    10cc: 4e3acee8     	fmla	v8.4s, v23.4s, v26.4s
    10d0: 4d4081f8     	ld1	{ v24.s }[2], [x15]
    10d4: 910161af     	add	x15, x13, #0x58
    10d8: 4e3ace4e     	fmla	v14.4s, v18.4s, v26.4s
    10dc: 3d82cbe0     	str	q0, [sp, #0xb20]
    10e0: 3dc2cfe0     	ldr	q0, [sp, #0xb30]
    10e4: 4e3ccc45     	fmla	v5.4s, v2.4s, v28.4s
    10e8: 3d8063e1     	str	q1, [sp, #0x180]
    10ec: 3dc05be1     	ldr	q1, [sp, #0x160]
    10f0: 4e3bce40     	fmla	v0.4s, v18.4s, v27.4s
    10f4: 4d409218     	ld1	{ v24.s }[3], [x16]
    10f8: 4e3ccda3     	fmla	v3.4s, v13.4s, v28.4s
    10fc: 4e3acd61     	fmla	v1.4s, v11.4s, v26.4s
    1100: 3d816fe5     	str	q5, [sp, #0x5b0]
    1104: 3dc173e5     	ldr	q5, [sp, #0x5c0]
    1108: 3d82cfe0     	str	q0, [sp, #0xb30]
    110c: 3dc2d3e0     	ldr	q0, [sp, #0xb40]
    1110: 4e3ccd85     	fmla	v5.4s, v12.4s, v28.4s
    1114: 3d805be1     	str	q1, [sp, #0x160]
    1118: 3dc05fe1     	ldr	q1, [sp, #0x170]
    111c: 4e3bce60     	fmla	v0.4s, v19.4s, v27.4s
    1120: 3d8167e3     	str	q3, [sp, #0x590]
    1124: 3dc16be3     	ldr	q3, [sp, #0x5a0]
    1128: 4e3acec1     	fmla	v1.4s, v22.4s, v26.4s
    112c: 4e3ccc83     	fmla	v3.4s, v4.4s, v28.4s
    1130: 3d8173e5     	str	q5, [sp, #0x5c0]
    1134: 3dc177e5     	ldr	q5, [sp, #0x5d0]
    1138: 3d82d3e0     	str	q0, [sp, #0xb40]
    113c: 3dc2d7e0     	ldr	q0, [sp, #0xb50]
    1140: 4e3ccfe5     	fmla	v5.4s, v31.4s, v28.4s
    1144: 3d805fe1     	str	q1, [sp, #0x170]
    1148: 4e3bcd60     	fmla	v0.4s, v11.4s, v27.4s
    114c: 3d816be3     	str	q3, [sp, #0x5a0]
    1150: 2d450da1     	ldp	s1, s3, [x13, #0x28]
    1154: 3d8177e5     	str	q5, [sp, #0x5d0]
    1158: 3dc17be5     	ldr	q5, [sp, #0x5e0]
    115c: 3d82d7e0     	str	q0, [sp, #0xb50]
    1160: 3dc2dbe0     	ldr	q0, [sp, #0xb60]
    1164: 0d4091e1     	ld1	{ v1.s }[1], [x15]
    1168: 4e3cccc5     	fmla	v5.4s, v6.4s, v28.4s
    116c: 910221af     	add	x15, x13, #0x88
    1170: 4e3bcec0     	fmla	v0.4s, v22.4s, v27.4s
    1174: 4d4081e1     	ld1	{ v1.s }[2], [x15]
    1178: 910171af     	add	x15, x13, #0x5c
    117c: 0d4091e3     	ld1	{ v3.s }[1], [x15]
    1180: 9102e1af     	add	x15, x13, #0xb8
    1184: 3d817be5     	str	q5, [sp, #0x5e0]
    1188: 3dc17fe5     	ldr	q5, [sp, #0x5f0]
    118c: 3d82dbe0     	str	q0, [sp, #0xb60]
    1190: 3dc2dfe0     	ldr	q0, [sp, #0xb70]
    1194: 4d4091e1     	ld1	{ v1.s }[3], [x15]
    1198: 4e3ccce5     	fmla	v5.4s, v7.4s, v28.4s
    119c: 910231af     	add	x15, x13, #0x8c
    11a0: 4e3bcea0     	fmla	v0.4s, v21.4s, v27.4s
    11a4: 4d4081e3     	ld1	{ v3.s }[2], [x15]
    11a8: 9102f1af     	add	x15, x13, #0xbc
    11ac: 910601ad     	add	x13, x13, #0x180
    11b0: 3d817fe5     	str	q5, [sp, #0x5f0]
    11b4: 3dc183e5     	ldr	q5, [sp, #0x600]
    11b8: 4d4091e3     	ld1	{ v3.s }[3], [x15]
    11bc: 3d82dfe0     	str	q0, [sp, #0xb70]
    11c0: 3dc2e3e0     	ldr	q0, [sp, #0xb80]
    11c4: 4e3cce05     	fmla	v5.4s, v16.4s, v28.4s
    11c8: 3dc00bfc     	ldr	q28, [sp, #0x20]
    11cc: 4e3bcee0     	fmla	v0.4s, v23.4s, v27.4s
    11d0: 3dc043fb     	ldr	q27, [sp, #0x100]
    11d4: 4e21cc5c     	fmla	v28.4s, v2.4s, v1.4s
    11d8: 4e39cdfb     	fmla	v27.4s, v15.4s, v25.4s
    11dc: 3dc003ef     	ldr	q15, [sp]
    11e0: 3d8183e5     	str	q5, [sp, #0x600]
    11e4: 3dc187e5     	ldr	q5, [sp, #0x610]
    11e8: 3d82e3e0     	str	q0, [sp, #0xb80]
    11ec: 3dc2e7e0     	ldr	q0, [sp, #0xb90]
    11f0: 4e3aceaf     	fmla	v15.4s, v21.4s, v26.4s
    11f4: 4e38cda5     	fmla	v5.4s, v13.4s, v24.4s
    11f8: 4e39ce40     	fmla	v0.4s, v18.4s, v25.4s
    11fc: 3d8187e5     	str	q5, [sp, #0x610]
    1200: 3dc18be5     	ldr	q5, [sp, #0x620]
    1204: 3d82e7e0     	str	q0, [sp, #0xb90]
    1208: 3dc2ebe0     	ldr	q0, [sp, #0xba0]
    120c: 4e38cc85     	fmla	v5.4s, v4.4s, v24.4s
    1210: 4e39ce60     	fmla	v0.4s, v19.4s, v25.4s
    1214: ad454bf3     	ldp	q19, q18, [sp, #0xa0]
    1218: 3d818be5     	str	q5, [sp, #0x620]
    121c: 3dc18fe5     	ldr	q5, [sp, #0x630]
    1220: 4e23cc53     	fmla	v19.4s, v2.4s, v3.4s
    1224: 3d82ebe0     	str	q0, [sp, #0xba0]
    1228: 3dc2efe0     	ldr	q0, [sp, #0xbb0]
    122c: 4e23cd92     	fmla	v18.4s, v12.4s, v3.4s
    1230: 4e38cc45     	fmla	v5.4s, v2.4s, v24.4s
    1234: 4e39cd60     	fmla	v0.4s, v11.4s, v25.4s
    1238: 3dc053eb     	ldr	q11, [sp, #0x140]
    123c: 4e3ace8b     	fmla	v11.4s, v20.4s, v26.4s
    1240: 3dc00ffa     	ldr	q26, [sp, #0x30]
    1244: 3d818fe5     	str	q5, [sp, #0x630]
    1248: 3dc193e5     	ldr	q5, [sp, #0x640]
    124c: 3d82efe0     	str	q0, [sp, #0xbb0]
    1250: 3dc2f3e0     	ldr	q0, [sp, #0xbc0]
    1254: 4e21cd9a     	fmla	v26.4s, v12.4s, v1.4s
    1258: 4e38cd85     	fmla	v5.4s, v12.4s, v24.4s
    125c: 4e39cec0     	fmla	v0.4s, v22.4s, v25.4s
    1260: 3d8193e5     	str	q5, [sp, #0x640]
    1264: 3dc197e5     	ldr	q5, [sp, #0x650]
    1268: 3d82f3e0     	str	q0, [sp, #0xbc0]
    126c: 3dc2f7e0     	ldr	q0, [sp, #0xbd0]
    1270: 4e38cfe5     	fmla	v5.4s, v31.4s, v24.4s
    1274: 4e39cea0     	fmla	v0.4s, v21.4s, v25.4s
    1278: ad4453f5     	ldp	q21, q20, [sp, #0x80]
    127c: 3d8197e5     	str	q5, [sp, #0x650]
    1280: 3dc19be5     	ldr	q5, [sp, #0x660]
    1284: 4e23cdb5     	fmla	v21.4s, v13.4s, v3.4s
    1288: 3d82f7e0     	str	q0, [sp, #0xbd0]
    128c: 3dc2fbe0     	ldr	q0, [sp, #0xbe0]
    1290: 4e23cc94     	fmla	v20.4s, v4.4s, v3.4s
    1294: 4e38ccc5     	fmla	v5.4s, v6.4s, v24.4s
    1298: 4e39cee0     	fmla	v0.4s, v23.4s, v25.4s
    129c: ad435bf7     	ldp	q23, q22, [sp, #0x60]
    12a0: 3dc013f9     	ldr	q25, [sp, #0x40]
    12a4: 3d819be5     	str	q5, [sp, #0x660]
    12a8: 3dc19fe5     	ldr	q5, [sp, #0x670]
    12ac: 4e21cff9     	fmla	v25.4s, v31.4s, v1.4s
    12b0: 3d82fbe0     	str	q0, [sp, #0xbe0]
    12b4: 3dc037e0     	ldr	q0, [sp, #0xd0]
    12b8: 4e21ccf7     	fmla	v23.4s, v7.4s, v1.4s
    12bc: 4e38cce5     	fmla	v5.4s, v7.4s, v24.4s
    12c0: 4e21ce16     	fmla	v22.4s, v16.4s, v1.4s
    12c4: 4e23ce00     	fmla	v0.4s, v16.4s, v3.4s
    12c8: 3d819fe5     	str	q5, [sp, #0x670]
    12cc: 3dc1a3e5     	ldr	q5, [sp, #0x680]
    12d0: 4e38ce05     	fmla	v5.4s, v16.4s, v24.4s
    12d4: 3dc017f8     	ldr	q24, [sp, #0x50]
    12d8: 4e21ccd8     	fmla	v24.4s, v6.4s, v1.4s
    12dc: 3d81a3e5     	str	q5, [sp, #0x680]
    12e0: 3dc1a7e5     	ldr	q5, [sp, #0x690]
    12e4: 4e21cda5     	fmla	v5.4s, v13.4s, v1.4s
    12e8: 3d81a7e5     	str	q5, [sp, #0x690]
    12ec: 3dc1abe5     	ldr	q5, [sp, #0x6a0]
    12f0: 4e21cc85     	fmla	v5.4s, v4.4s, v1.4s
    12f4: 3dc033e1     	ldr	q1, [sp, #0xc0]
    12f8: 4e23cce1     	fmla	v1.4s, v7.4s, v3.4s
    12fc: 3d81abe5     	str	q5, [sp, #0x6a0]
    1300: 3dc2ffe5     	ldr	q5, [sp, #0xbf0]
    1304: 4e23cfe5     	fmla	v5.4s, v31.4s, v3.4s
    1308: 3d82ffe5     	str	q5, [sp, #0xbf0]
    130c: 3dc007e5     	ldr	q5, [sp, #0x10]
    1310: 3dc2ffe4     	ldr	q4, [sp, #0xbf0]
    1314: 4e23ccc5     	fmla	v5.4s, v6.4s, v3.4s
    1318: 4ea51ca2     	mov	v2.16b, v5.16b
    131c: 54ff9dc1     	b.ne	0x6d4 <bli_sgemm_8x12_simd_ref+0x6d4>
    1320: 4e28d403     	fadd	v3.4s, v0.4s, v8.4s
    1324: 4e2fd420     	fadd	v0.4s, v1.4s, v15.4s
    1328: 3dc07bff     	ldr	q31, [sp, #0x1e0]
    132c: eb02017f     	cmp	x11, x2
    1330: ad0a0fe0     	stp	q0, q3, [sp, #0x140]
    1334: 3dc05fe0     	ldr	q0, [sp, #0x170]
    1338: 4e20d441     	fadd	v1.4s, v2.4s, v0.4s
    133c: 4e2bd480     	fadd	v0.4s, v4.4s, v11.4s
    1340: 4e29d6a2     	fadd	v2.4s, v21.4s, v9.4s
    1344: ad4d2beb     	ldp	q11, q10, [sp, #0x1a0]
    1348: ad0787e0     	stp	q0, q1, [sp, #0xf0]
    134c: 3dc05be0     	ldr	q0, [sp, #0x160]
    1350: 4e20d640     	fadd	v0.4s, v18.4s, v0.4s
    1354: 3d82ffe0     	str	q0, [sp, #0xbf0]
    1358: ad4c33e0     	ldp	q0, q12, [sp, #0x180]
    135c: 4e20d661     	fadd	v1.4s, v19.4s, v0.4s
    1360: 4e2ed680     	fadd	v0.4s, v20.4s, v14.4s
    1364: 3d803be0     	str	q0, [sp, #0xe0]
    1368: 3dc2fbe0     	ldr	q0, [sp, #0xbe0]
    136c: 4e20d6c0     	fadd	v0.4s, v22.4s, v0.4s
    1370: 3d82fbe0     	str	q0, [sp, #0xbe0]
    1374: 3dc2f7e0     	ldr	q0, [sp, #0xbd0]
    1378: 4e20d6e0     	fadd	v0.4s, v23.4s, v0.4s
    137c: ad0b87e0     	stp	q0, q1, [sp, #0x170]
    1380: 3dc2f3e0     	ldr	q0, [sp, #0xbc0]
    1384: 3dc1abe1     	ldr	q1, [sp, #0x6a0]
    1388: 4e20d700     	fadd	v0.4s, v24.4s, v0.4s
    138c: ad090be0     	stp	q0, q2, [sp, #0x120]
    1390: 4e3ed720     	fadd	v0.4s, v25.4s, v30.4s
    1394: 3d8047e0     	str	q0, [sp, #0x110]
    1398: 3dc2efe0     	ldr	q0, [sp, #0xbb0]
    139c: 4e20d740     	fadd	v0.4s, v26.4s, v0.4s
    13a0: 3d82f7e0     	str	q0, [sp, #0xbd0]
    13a4: 3dc2ebe0     	ldr	q0, [sp, #0xba0]
    13a8: 4e20d780     	fadd	v0.4s, v28.4s, v0.4s
    13ac: 3d805be0     	str	q0, [sp, #0x160]
    13b0: 3dc2e7e0     	ldr	q0, [sp, #0xb90]
    13b4: 4e20d422     	fadd	v2.4s, v1.4s, v0.4s
    13b8: 3dc1a7e0     	ldr	q0, [sp, #0x690]
    13bc: 3dc1a3e1     	ldr	q1, [sp, #0x680]
    13c0: 4e3bd400     	fadd	v0.4s, v0.4s, v27.4s
    13c4: ad060be0     	stp	q0, q2, [sp, #0xc0]
    13c8: 3dc2e3e0     	ldr	q0, [sp, #0xb80]
    13cc: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    13d0: 3dc19fe1     	ldr	q1, [sp, #0x670]
    13d4: 3d82f3e0     	str	q0, [sp, #0xbc0]
    13d8: 3dc2dfe0     	ldr	q0, [sp, #0xb70]
    13dc: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    13e0: 3dc19be1     	ldr	q1, [sp, #0x660]
    13e4: 3d81abe0     	str	q0, [sp, #0x6a0]
    13e8: 3dc2dbe0     	ldr	q0, [sp, #0xb60]
    13ec: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    13f0: 3dc193e1     	ldr	q1, [sp, #0x640]
    13f4: 3d802fe0     	str	q0, [sp, #0xb0]
    13f8: 3dc197e0     	ldr	q0, [sp, #0x650]
    13fc: 4e3dd400     	fadd	v0.4s, v0.4s, v29.4s
    1400: 3d81a7e0     	str	q0, [sp, #0x690]
    1404: 3dc2d7e0     	ldr	q0, [sp, #0xb50]
    1408: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    140c: 3dc18fe1     	ldr	q1, [sp, #0x630]
    1410: 3d82efe0     	str	q0, [sp, #0xbb0]
    1414: 3dc2d3e0     	ldr	q0, [sp, #0xb40]
    1418: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    141c: 3dc18be1     	ldr	q1, [sp, #0x620]
    1420: 3d82d3e0     	str	q0, [sp, #0xb40]
    1424: 3dc2cfe0     	ldr	q0, [sp, #0xb30]
    1428: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    142c: 3dc187e1     	ldr	q1, [sp, #0x610]
    1430: 3d81a3e0     	str	q0, [sp, #0x680]
    1434: 3dc2cbe0     	ldr	q0, [sp, #0xb20]
    1438: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    143c: 3dc183e1     	ldr	q1, [sp, #0x600]
    1440: 3d819fe0     	str	q0, [sp, #0x670]
    1444: 3dc2c7e0     	ldr	q0, [sp, #0xb10]
    1448: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    144c: 3dc17fe1     	ldr	q1, [sp, #0x5f0]
    1450: 3d82ebe0     	str	q0, [sp, #0xba0]
    1454: 3dc2c3e0     	ldr	q0, [sp, #0xb00]
    1458: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    145c: 3dc17be1     	ldr	q1, [sp, #0x5e0]
    1460: 3d82cfe0     	str	q0, [sp, #0xb30]
    1464: 3dc2bfe0     	ldr	q0, [sp, #0xaf0]
    1468: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    146c: 3dc177e1     	ldr	q1, [sp, #0x5d0]
    1470: 3d819be0     	str	q0, [sp, #0x660]
    1474: 3dc2bbe0     	ldr	q0, [sp, #0xae0]
    1478: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    147c: 3dc173e1     	ldr	q1, [sp, #0x5c0]
    1480: 3d8197e0     	str	q0, [sp, #0x650]
    1484: 3dc2b7e0     	ldr	q0, [sp, #0xad0]
    1488: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    148c: 3dc16fe1     	ldr	q1, [sp, #0x5b0]
    1490: 3d82e7e0     	str	q0, [sp, #0xb90]
    1494: 3dc2b3e0     	ldr	q0, [sp, #0xac0]
    1498: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    149c: 3dc16be1     	ldr	q1, [sp, #0x5a0]
    14a0: 3d82cbe0     	str	q0, [sp, #0xb20]
    14a4: 3dc2afe0     	ldr	q0, [sp, #0xab0]
    14a8: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    14ac: 3dc167e1     	ldr	q1, [sp, #0x590]
    14b0: 3d8193e0     	str	q0, [sp, #0x640]
    14b4: 3dc2abe0     	ldr	q0, [sp, #0xaa0]
    14b8: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    14bc: 3dc163e1     	ldr	q1, [sp, #0x580]
    14c0: 3d82b7e0     	str	q0, [sp, #0xad0]
    14c4: 3dc2a7e0     	ldr	q0, [sp, #0xa90]
    14c8: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    14cc: 3dc15fe1     	ldr	q1, [sp, #0x570]
    14d0: 3d82e3e0     	str	q0, [sp, #0xb80]
    14d4: 3dc2a3e0     	ldr	q0, [sp, #0xa80]
    14d8: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    14dc: 3dc15be1     	ldr	q1, [sp, #0x560]
    14e0: 3d82c7e0     	str	q0, [sp, #0xb10]
    14e4: 3dc29fe0     	ldr	q0, [sp, #0xa70]
    14e8: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    14ec: 3dc157e1     	ldr	q1, [sp, #0x550]
    14f0: 3d82b3e0     	str	q0, [sp, #0xac0]
    14f4: 3dc29be0     	ldr	q0, [sp, #0xa60]
    14f8: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    14fc: 3dc153e1     	ldr	q1, [sp, #0x540]
    1500: 3d82afe0     	str	q0, [sp, #0xab0]
    1504: 3dc297e0     	ldr	q0, [sp, #0xa50]
    1508: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    150c: 3dc14fe1     	ldr	q1, [sp, #0x530]
    1510: 3d82dfe0     	str	q0, [sp, #0xb70]
    1514: 3dc293e0     	ldr	q0, [sp, #0xa40]
    1518: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    151c: 3dc14be1     	ldr	q1, [sp, #0x520]
    1520: 3d82c3e0     	str	q0, [sp, #0xb00]
    1524: 3dc28fe0     	ldr	q0, [sp, #0xa30]
    1528: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    152c: 3dc147e1     	ldr	q1, [sp, #0x510]
    1530: 3d82abe0     	str	q0, [sp, #0xaa0]
    1534: 3dc28be0     	ldr	q0, [sp, #0xa20]
    1538: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    153c: 3dc143e1     	ldr	q1, [sp, #0x500]
    1540: 3d82a7e0     	str	q0, [sp, #0xa90]
    1544: 3dc287e0     	ldr	q0, [sp, #0xa10]
    1548: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    154c: 3dc13fe1     	ldr	q1, [sp, #0x4f0]
    1550: 3d82dbe0     	str	q0, [sp, #0xb60]
    1554: 3dc283e0     	ldr	q0, [sp, #0xa00]
    1558: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    155c: 3dc13be1     	ldr	q1, [sp, #0x4e0]
    1560: 3d82bfe0     	str	q0, [sp, #0xaf0]
    1564: 3dc27fe0     	ldr	q0, [sp, #0x9f0]
    1568: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    156c: 3dc137e1     	ldr	q1, [sp, #0x4d0]
    1570: 3d82a3e0     	str	q0, [sp, #0xa80]
    1574: 3dc27be0     	ldr	q0, [sp, #0x9e0]
    1578: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    157c: 3dc133e1     	ldr	q1, [sp, #0x4c0]
    1580: 3d829fe0     	str	q0, [sp, #0xa70]
    1584: 3dc277e0     	ldr	q0, [sp, #0x9d0]
    1588: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    158c: 3dc12fe1     	ldr	q1, [sp, #0x4b0]
    1590: 3d82d7e0     	str	q0, [sp, #0xb50]
    1594: 3dc273e0     	ldr	q0, [sp, #0x9c0]
    1598: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    159c: 3dc12be1     	ldr	q1, [sp, #0x4a0]
    15a0: 3d82bbe0     	str	q0, [sp, #0xae0]
    15a4: 3dc26fe0     	ldr	q0, [sp, #0x9b0]
    15a8: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    15ac: 3dc127e1     	ldr	q1, [sp, #0x490]
    15b0: 3d829be0     	str	q0, [sp, #0xa60]
    15b4: 3dc26be0     	ldr	q0, [sp, #0x9a0]
    15b8: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    15bc: 3dc123e1     	ldr	q1, [sp, #0x480]
    15c0: 3d8297e0     	str	q0, [sp, #0xa50]
    15c4: 3dc267e0     	ldr	q0, [sp, #0x990]
    15c8: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    15cc: 3dc11fe1     	ldr	q1, [sp, #0x470]
    15d0: 3d8293e0     	str	q0, [sp, #0xa40]
    15d4: 3dc263e0     	ldr	q0, [sp, #0x980]
    15d8: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    15dc: 3dc11be1     	ldr	q1, [sp, #0x460]
    15e0: 3d827be0     	str	q0, [sp, #0x9e0]
    15e4: 3dc25fe0     	ldr	q0, [sp, #0x970]
    15e8: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    15ec: 3dc117e1     	ldr	q1, [sp, #0x450]
    15f0: 3d8263e0     	str	q0, [sp, #0x980]
    15f4: 3dc25be0     	ldr	q0, [sp, #0x960]
    15f8: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    15fc: 3dc113e1     	ldr	q1, [sp, #0x440]
    1600: 3d825fe0     	str	q0, [sp, #0x970]
    1604: 3dc257e0     	ldr	q0, [sp, #0x950]
    1608: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    160c: 3dc10fe1     	ldr	q1, [sp, #0x430]
    1610: 3d828fe0     	str	q0, [sp, #0xa30]
    1614: 3dc253e0     	ldr	q0, [sp, #0x940]
    1618: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    161c: 3dc10be1     	ldr	q1, [sp, #0x420]
    1620: 3d8277e0     	str	q0, [sp, #0x9d0]
    1624: 3dc24fe0     	ldr	q0, [sp, #0x930]
    1628: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    162c: 3dc107e1     	ldr	q1, [sp, #0x410]
    1630: 3d825be0     	str	q0, [sp, #0x960]
    1634: 3dc24be0     	ldr	q0, [sp, #0x920]
    1638: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    163c: ad5f8be1     	ldp	q1, q2, [sp, #0x3f0]
    1640: 3d8257e0     	str	q0, [sp, #0x950]
    1644: 3dc247e0     	ldr	q0, [sp, #0x910]
    1648: 4e20d440     	fadd	v0.4s, v2.4s, v0.4s
    164c: 3d828be0     	str	q0, [sp, #0xa20]
    1650: 3dc243e0     	ldr	q0, [sp, #0x900]
    1654: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    1658: 3dc0fbe1     	ldr	q1, [sp, #0x3e0]
    165c: 3d8273e0     	str	q0, [sp, #0x9c0]
    1660: 3dc23fe0     	ldr	q0, [sp, #0x8f0]
    1664: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    1668: 3d8253e0     	str	q0, [sp, #0x940]
    166c: ad5e03e1     	ldp	q1, q0, [sp, #0x3c0]
    1670: 4e31d400     	fadd	v0.4s, v0.4s, v17.4s
    1674: 3d824fe0     	str	q0, [sp, #0x930]
    1678: 3dc23be0     	ldr	q0, [sp, #0x8e0]
    167c: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    1680: ad5d0be1     	ldp	q1, q2, [sp, #0x3a0]
    1684: 3d8287e0     	str	q0, [sp, #0xa10]
    1688: 3dc237e0     	ldr	q0, [sp, #0x8d0]
    168c: 4e20d440     	fadd	v0.4s, v2.4s, v0.4s
    1690: 3d826fe0     	str	q0, [sp, #0x9b0]
    1694: 3dc233e0     	ldr	q0, [sp, #0x8c0]
    1698: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    169c: ad5c0be1     	ldp	q1, q2, [sp, #0x380]
    16a0: 3d824be0     	str	q0, [sp, #0x920]
    16a4: 3dc22fe0     	ldr	q0, [sp, #0x8b0]
    16a8: 4e20d440     	fadd	v0.4s, v2.4s, v0.4s
    16ac: 3d8247e0     	str	q0, [sp, #0x910]
    16b0: 3dc22be0     	ldr	q0, [sp, #0x8a0]
    16b4: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    16b8: ad5b0be1     	ldp	q1, q2, [sp, #0x360]
    16bc: 3d8283e0     	str	q0, [sp, #0xa00]
    16c0: 3dc227e0     	ldr	q0, [sp, #0x890]
    16c4: 4e20d440     	fadd	v0.4s, v2.4s, v0.4s
    16c8: 3d826be0     	str	q0, [sp, #0x9a0]
    16cc: 3dc223e0     	ldr	q0, [sp, #0x880]
    16d0: 4e20d436     	fadd	v22.4s, v1.4s, v0.4s
    16d4: ad5a0be1     	ldp	q1, q2, [sp, #0x340]
    16d8: 3dc21fe0     	ldr	q0, [sp, #0x870]
    16dc: 4e20d457     	fadd	v23.4s, v2.4s, v0.4s
    16e0: 3dc21be0     	ldr	q0, [sp, #0x860]
    16e4: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    16e8: ad590be1     	ldp	q1, q2, [sp, #0x320]
    16ec: 3d827fe0     	str	q0, [sp, #0x9f0]
    16f0: 3dc217e0     	ldr	q0, [sp, #0x850]
    16f4: 4e20d440     	fadd	v0.4s, v2.4s, v0.4s
    16f8: 3d8267e0     	str	q0, [sp, #0x990]
    16fc: 3dc213e0     	ldr	q0, [sp, #0x840]
    1700: 4e20d434     	fadd	v20.4s, v1.4s, v0.4s
    1704: ad580be1     	ldp	q1, q2, [sp, #0x300]
    1708: 3dc20fe0     	ldr	q0, [sp, #0x830]
    170c: 4e20d455     	fadd	v21.4s, v2.4s, v0.4s
    1710: 3dc20be0     	ldr	q0, [sp, #0x820]
    1714: 4e20d433     	fadd	v19.4s, v1.4s, v0.4s
    1718: ad570be1     	ldp	q1, q2, [sp, #0x2e0]
    171c: 3dc207e0     	ldr	q0, [sp, #0x810]
    1720: 4e20d451     	fadd	v17.4s, v2.4s, v0.4s
    1724: 3dc203e0     	ldr	q0, [sp, #0x800]
    1728: ad560fe2     	ldp	q2, q3, [sp, #0x2c0]
    172c: 6e33d673     	faddp	v19.4s, v19.4s, v19.4s
    1730: 4e20d420     	fadd	v0.4s, v1.4s, v0.4s
    1734: 3dc1ffe1     	ldr	q1, [sp, #0x7f0]
    1738: 4e21d464     	fadd	v4.4s, v3.4s, v1.4s
    173c: 3dc1fbe1     	ldr	q1, [sp, #0x7e0]
    1740: 6e31d631     	faddp	v17.4s, v17.4s, v17.4s
    1744: 4e21d452     	fadd	v18.4s, v2.4s, v1.4s
    1748: ad550fe2     	ldp	q2, q3, [sp, #0x2a0]
    174c: 3dc1f7e1     	ldr	q1, [sp, #0x7d0]
    1750: 6e20d400     	faddp	v0.4s, v0.4s, v0.4s
    1754: 6e24d484     	faddp	v4.4s, v4.4s, v4.4s
    1758: 7e30da31     	faddp	s17, v17.2s
    175c: 4e21d470     	fadd	v16.4s, v3.4s, v1.4s
    1760: 3dc1f3e1     	ldr	q1, [sp, #0x7c0]
    1764: 6e32d652     	faddp	v18.4s, v18.4s, v18.4s
    1768: 4e21d443     	fadd	v3.4s, v2.4s, v1.4s
    176c: ad5417e2     	ldp	q2, q5, [sp, #0x280]
    1770: 3dc1efe1     	ldr	q1, [sp, #0x7b0]
    1774: 6e30d610     	faddp	v16.4s, v16.4s, v16.4s
    1778: 4e21d4a7     	fadd	v7.4s, v5.4s, v1.4s
    177c: 3dc1ebe1     	ldr	q1, [sp, #0x7a0]
    1780: 7e30da52     	faddp	s18, v18.2s
    1784: 6e23d463     	faddp	v3.4s, v3.4s, v3.4s
    1788: 4e21d458     	fadd	v24.4s, v2.4s, v1.4s
    178c: ad5317e2     	ldp	q2, q5, [sp, #0x260]
    1790: 3dc1e7e1     	ldr	q1, [sp, #0x790]
    1794: 7e30da10     	faddp	s16, v16.2s
    1798: 6e27d4e7     	faddp	v7.4s, v7.4s, v7.4s
    179c: 4e21d4b9     	fadd	v25.4s, v5.4s, v1.4s
    17a0: 3dc1e3e1     	ldr	q1, [sp, #0x780]
    17a4: 7e30d86e     	faddp	s14, v3.2s
    17a8: 6e38d718     	faddp	v24.4s, v24.4s, v24.4s
    17ac: 4e21d446     	fadd	v6.4s, v2.4s, v1.4s
    17b0: ad520be5     	ldp	q5, q2, [sp, #0x240]
    17b4: 3dc1dfe1     	ldr	q1, [sp, #0x770]
    17b8: 6e39d739     	faddp	v25.4s, v25.4s, v25.4s
    17bc: 4e21d442     	fadd	v2.4s, v2.4s, v1.4s
    17c0: 3dc1dbe1     	ldr	q1, [sp, #0x760]
    17c4: 4e21d4bc     	fadd	v28.4s, v5.4s, v1.4s
    17c8: 3dc1d7e1     	ldr	q1, [sp, #0x750]
    17cc: 3dc08fe5     	ldr	q5, [sp, #0x230]
    17d0: 7e30db39     	faddp	s25, v25.2s
    17d4: 4e21d4bd     	fadd	v29.4s, v5.4s, v1.4s
    17d8: ad5097fa     	ldp	q26, q5, [sp, #0x210]
    17dc: 3dc1d3e1     	ldr	q1, [sp, #0x740]
    17e0: 6e22d44d     	faddp	v13.4s, v2.4s, v2.4s
    17e4: 6e3cd79c     	faddp	v28.4s, v28.4s, v28.4s
    17e8: 4e21d4a1     	fadd	v1.4s, v5.4s, v1.4s
    17ec: 3dc1cfe5     	ldr	q5, [sp, #0x730]
    17f0: 6e3dd7bd     	faddp	v29.4s, v29.4s, v29.4s
    17f4: 4e25d75b     	fadd	v27.4s, v26.4s, v5.4s
    17f8: ad4febfe     	ldp	q30, q26, [sp, #0x1f0]
    17fc: 3dc1cbe5     	ldr	q5, [sp, #0x720]
    1800: 6e21d421     	faddp	v1.4s, v1.4s, v1.4s
    1804: 4e25d75a     	fadd	v26.4s, v26.4s, v5.4s
    1808: 3dc1c7e5     	ldr	q5, [sp, #0x710]
    180c: 6e3bd77b     	faddp	v27.4s, v27.4s, v27.4s
    1810: 4e25d7de     	fadd	v30.4s, v30.4s, v5.4s
    1814: 3dc1c3e5     	ldr	q5, [sp, #0x700]
    1818: 7e30d82f     	faddp	s15, v1.2s
    181c: 4e25d7e8     	fadd	v8.4s, v31.4s, v5.4s
    1820: ad4e7fe9     	ldp	q9, q31, [sp, #0x1c0]
    1824: 3dc1bfe5     	ldr	q5, [sp, #0x6f0]
    1828: 7e30db63     	faddp	s3, v27.2s
    182c: 6e3ad75a     	faddp	v26.4s, v26.4s, v26.4s
    1830: 6e3ed7de     	faddp	v30.4s, v30.4s, v30.4s
    1834: 4e25d7e5     	fadd	v5.4s, v31.4s, v5.4s
    1838: 3dc1bbff     	ldr	q31, [sp, #0x6e0]
    183c: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
    1840: 4e3fd529     	fadd	v9.4s, v9.4s, v31.4s
    1844: 3dc1b7ff     	ldr	q31, [sp, #0x6d0]
    1848: 6e0c05e3     	mov	v3.s[1], v15.s[0]
    184c: 4e3fd55f     	fadd	v31.4s, v10.4s, v31.4s
    1850: 3dc1b3ea     	ldr	q10, [sp, #0x6c0]
    1854: 6e25d4a5     	faddp	v5.4s, v5.4s, v5.4s
    1858: 7e30d91b     	faddp	s27, v8.2s
    185c: 4e2ad56b     	fadd	v11.4s, v11.4s, v10.4s
    1860: 3dc1afea     	ldr	q10, [sp, #0x6b0]
    1864: 4e2ad58a     	fadd	v10.4s, v12.4s, v10.4s
    1868: 6e26d4cc     	faddp	v12.4s, v6.4s, v6.4s
    186c: 7e30d806     	faddp	s6, v0.2s
    1870: 7e30d880     	faddp	s0, v4.2s
    1874: 7e30d8a2     	faddp	s2, v5.2s
    1878: 7e30d8e5     	faddp	s5, v7.2s
    187c: 6e2bd56b     	faddp	v11.4s, v11.4s, v11.4s
    1880: 6e3fd7ff     	faddp	v31.4s, v31.4s, v31.4s
    1884: 7e30d9a4     	faddp	s4, v13.2s
    1888: 6e2ad54a     	faddp	v10.4s, v10.4s, v10.4s
    188c: 7e30d987     	faddp	s7, v12.2s
    1890: 6e0c0762     	mov	v2.s[1], v27.s[0]
    1894: 6e0c05c5     	mov	v5.s[1], v14.s[0]
    1898: 6e0c04c0     	mov	v0.s[1], v6.s[0]
    189c: 7e30d968     	faddp	s8, v11.2s
    18a0: 7e30dba6     	faddp	s6, v29.2s
    18a4: 7e30dbfb     	faddp	s27, v31.2s
    18a8: 6e29d53d     	faddp	v29.4s, v9.4s, v9.4s
    18ac: 3dc28bff     	ldr	q31, [sp, #0xa20]
    18b0: 7e30d941     	faddp	s1, v10.2s
    18b4: 6e0c04e4     	mov	v4.s[1], v7.s[0]
    18b8: 7e30dbc7     	faddp	s7, v30.2s
    18bc: 6e140605     	mov	v5.s[2], v16.s[0]
    18c0: 6e140620     	mov	v0.s[2], v17.s[0]
    18c4: 7e30da71     	faddp	s17, v19.2s
    18c8: 7e30db13     	faddp	s19, v24.2s
    18cc: 6e1404c3     	mov	v3.s[2], v6.s[0]
    18d0: 7e30db86     	faddp	s6, v28.2s
    18d4: 7e30dbb0     	faddp	s16, v29.2s
    18d8: 3dc28ffe     	ldr	q30, [sp, #0xa30]
    18dc: 6e3fd7ff     	faddp	v31.4s, v31.4s, v31.4s
    18e0: 6e0c0501     	mov	v1.s[1], v8.s[0]
    18e4: 6e140724     	mov	v4.s[2], v25.s[0]
    18e8: 6e1404e2     	mov	v2.s[2], v7.s[0]
    18ec: 7e30db47     	faddp	s7, v26.2s
    18f0: 6e1c0620     	mov	v0.s[3], v17.s[0]
    18f4: 6e36d6d1     	faddp	v17.4s, v22.4s, v22.4s
    18f8: 6e1c04c3     	mov	v3.s[3], v6.s[0]
    18fc: 6e1c0645     	mov	v5.s[3], v18.s[0]
    1900: 3dc24be6     	ldr	q6, [sp, #0x920]
    1904: 6e37d6f2     	faddp	v18.4s, v23.4s, v23.4s
    1908: 6e3ed7de     	faddp	v30.4s, v30.4s, v30.4s
    190c: 6e140761     	mov	v1.s[2], v27.s[0]
    1910: 6e1c0664     	mov	v4.s[3], v19.s[0]
    1914: 6e34d693     	faddp	v19.4s, v20.4s, v20.4s
    1918: 6e35d6b4     	faddp	v20.4s, v21.4s, v21.4s
    191c: 6e1c04e2     	mov	v2.s[3], v7.s[0]
    1920: 3dc247e7     	ldr	q7, [sp, #0x910]
    1924: 6e26d4c6     	faddp	v6.4s, v6.4s, v6.4s
    1928: 7e30da3c     	faddp	s28, v17.2s
    192c: 6e27d4e7     	faddp	v7.4s, v7.4s, v7.4s
    1930: 6e1c0601     	mov	v1.s[3], v16.s[0]
    1934: 3dc263f0     	ldr	q16, [sp, #0x980]
    1938: 7e30da7d     	faddp	s29, v19.2s
    193c: 6e30d615     	faddp	v21.4s, v16.4s, v16.4s
    1940: 3dc25ff0     	ldr	q16, [sp, #0x970]
    1944: 7e30d8db     	faddp	s27, v6.2s
    1948: 7e30da86     	faddp	s6, v20.2s
    194c: 6e30d616     	faddp	v22.4s, v16.4s, v16.4s
    1950: 3dc25bf0     	ldr	q16, [sp, #0x960]
    1954: 6e30d617     	faddp	v23.4s, v16.4s, v16.4s
    1958: 3dc257f0     	ldr	q16, [sp, #0x950]
    195c: 7e30dab4     	faddp	s20, v21.2s
    1960: 6e0c07a6     	mov	v6.s[1], v29.s[0]
    1964: 3dc293fd     	ldr	q29, [sp, #0xa40]
    1968: 6e30d618     	faddp	v24.4s, v16.4s, v16.4s
    196c: 3dc253f0     	ldr	q16, [sp, #0x940]
    1970: 7e30dad3     	faddp	s19, v22.2s
    1974: 6e3dd7bd     	faddp	v29.4s, v29.4s, v29.4s
    1978: 6e30d619     	faddp	v25.4s, v16.4s, v16.4s
    197c: 3dc24ff0     	ldr	q16, [sp, #0x930]
    1980: 7e30daf5     	faddp	s21, v23.2s
    1984: 3dc26ff7     	ldr	q23, [sp, #0x9b0]
    1988: 6e30d61a     	faddp	v26.4s, v16.4s, v16.4s
    198c: 7e30d8f0     	faddp	s16, v7.2s
    1990: 7e30da47     	faddp	s7, v18.2s
    1994: 7e30db12     	faddp	s18, v24.2s
    1998: 3dc26bf8     	ldr	q24, [sp, #0x9a0]
    199c: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
    19a0: 7e30db36     	faddp	s22, v25.2s
    19a4: 3dc267f9     	ldr	q25, [sp, #0x990]
    19a8: 6e0c0693     	mov	v19.s[1], v20.s[0]
    19ac: 6e38d718     	faddp	v24.4s, v24.4s, v24.4s
    19b0: 7e30db51     	faddp	s17, v26.2s
    19b4: 6e0c0770     	mov	v16.s[1], v27.s[0]
    19b8: 3dc27bfa     	ldr	q26, [sp, #0x9e0]
    19bc: 3dc277fb     	ldr	q27, [sp, #0x9d0]
    19c0: 6e0c06b2     	mov	v18.s[1], v21.s[0]
    19c4: 7e30daf4     	faddp	s20, v23.2s
    19c8: 3dc287f7     	ldr	q23, [sp, #0xa10]
    19cc: 6e39d739     	faddp	v25.4s, v25.4s, v25.4s
    19d0: 6e0c0787     	mov	v7.s[1], v28.s[0]
    19d4: 7e30db15     	faddp	s21, v24.2s
    19d8: 3dc283f8     	ldr	q24, [sp, #0xa00]
    19dc: 6e3ad75a     	faddp	v26.4s, v26.4s, v26.4s
    19e0: 6e3bd77b     	faddp	v27.4s, v27.4s, v27.4s
    19e4: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
    19e8: 3dc273fc     	ldr	q28, [sp, #0x9c0]
    19ec: 6e38d718     	faddp	v24.4s, v24.4s, v24.4s
    19f0: 6e0c06d1     	mov	v17.s[1], v22.s[0]
    19f4: 6e140690     	mov	v16.s[2], v20.s[0]
    19f8: 7e30db36     	faddp	s22, v25.2s
    19fc: 3dc27ff9     	ldr	q25, [sp, #0x9f0]
    1a00: 6e3cd79c     	faddp	v28.4s, v28.4s, v28.4s
    1a04: 7e30db5a     	faddp	s26, v26.2s
    1a08: 6e1406a7     	mov	v7.s[2], v21.s[0]
    1a0c: 7e30db7b     	faddp	s27, v27.2s
    1a10: 7e30daf4     	faddp	s20, v23.2s
    1a14: 6e39d739     	faddp	v25.4s, v25.4s, v25.4s
    1a18: 7e30db15     	faddp	s21, v24.2s
    1a1c: 7e30dbb7     	faddp	s23, v29.2s
    1a20: 7e30dbd8     	faddp	s24, v30.2s
    1a24: 7e30db9c     	faddp	s28, v28.2s
    1a28: 6e1406c6     	mov	v6.s[2], v22.s[0]
    1a2c: 6e140753     	mov	v19.s[2], v26.s[0]
    1a30: 6e140772     	mov	v18.s[2], v27.s[0]
    1a34: ad47ebfb     	ldp	q27, q26, [sp, #0xf0]
    1a38: 6e1c06a7     	mov	v7.s[3], v21.s[0]
    1a3c: 6e1c0690     	mov	v16.s[3], v20.s[0]
    1a40: 7e30db36     	faddp	s22, v25.2s
    1a44: ad4653f5     	ldp	q21, q20, [sp, #0xc0]
    1a48: 6e140791     	mov	v17.s[2], v28.s[0]
    1a4c: 6e3ad75a     	faddp	v26.4s, v26.4s, v26.4s
    1a50: 3dc03bfc     	ldr	q28, [sp, #0xe0]
    1a54: 6e1c06f3     	mov	v19.s[3], v23.s[0]
    1a58: 7e30dbf9     	faddp	s25, v31.2s
    1a5c: 6e1c0712     	mov	v18.s[3], v24.s[0]
    1a60: 6e3bd77b     	faddp	v27.4s, v27.4s, v27.4s
    1a64: 6e34d694     	faddp	v20.4s, v20.4s, v20.4s
    1a68: 6e1c06c6     	mov	v6.s[3], v22.s[0]
    1a6c: 3dc02ff6     	ldr	q22, [sp, #0xb0]
    1a70: 6e3cd79d     	faddp	v29.4s, v28.4s, v28.4s
    1a74: 6e35d6b5     	faddp	v21.4s, v21.4s, v21.4s
    1a78: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
    1a7c: 7e30db57     	faddp	s23, v26.2s
    1a80: 3dc297fa     	ldr	q26, [sp, #0xa50]
    1a84: 7e30db7c     	faddp	s28, v27.2s
    1a88: 6e1c0731     	mov	v17.s[3], v25.s[0]
    1a8c: 7e30da94     	faddp	s20, v20.2s
    1a90: 6e3ad75e     	faddp	v30.4s, v26.4s, v26.4s
    1a94: 3dc2b7fa     	ldr	q26, [sp, #0xad0]
    1a98: 7e30dabb     	faddp	s27, v21.2s
    1a9c: 3dc197f5     	ldr	q21, [sp, #0x650]
    1aa0: 3d8293f7     	str	q23, [sp, #0xa40]
    1aa4: 7e30dbb7     	faddp	s23, v29.2s
    1aa8: 6e3ad75f     	faddp	v31.4s, v26.4s, v26.4s
    1aac: 3dc2b3fa     	ldr	q26, [sp, #0xac0]
    1ab0: 6e35d6b5     	faddp	v21.4s, v21.4s, v21.4s
    1ab4: 3d828bf4     	str	q20, [sp, #0xa20]
    1ab8: 7e30dad4     	faddp	s20, v22.2s
    1abc: 3dc193f6     	ldr	q22, [sp, #0x640]
    1ac0: 6e3ad748     	faddp	v8.4s, v26.4s, v26.4s
    1ac4: 3dc2affa     	ldr	q26, [sp, #0xab0]
    1ac8: 3d828ff7     	str	q23, [sp, #0xa30]
    1acc: 3dc04ff7     	ldr	q23, [sp, #0x130]
    1ad0: 6e36d6d6     	faddp	v22.4s, v22.4s, v22.4s
    1ad4: 6e3ad749     	faddp	v9.4s, v26.4s, v26.4s
    1ad8: 7e30dab5     	faddp	s21, v21.2s
    1adc: 3d8287f4     	str	q20, [sp, #0xa10]
    1ae0: 3dc1a7f4     	ldr	q20, [sp, #0x690]
    1ae4: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
    1ae8: 7e30d908     	faddp	s8, v8.2s
    1aec: 6e34d68b     	faddp	v11.4s, v20.4s, v20.4s
    1af0: 3dc1a3f4     	ldr	q20, [sp, #0x680]
    1af4: 6e34d68d     	faddp	v13.4s, v20.4s, v20.4s
    1af8: 3dc19ff4     	ldr	q20, [sp, #0x670]
    1afc: 3d8283f7     	str	q23, [sp, #0xa00]
    1b00: 3dc04bf7     	ldr	q23, [sp, #0x120]
    1b04: 6e34d68c     	faddp	v12.4s, v20.4s, v20.4s
    1b08: 3dc19bf4     	ldr	q20, [sp, #0x660]
    1b0c: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
    1b10: 6e34d694     	faddp	v20.4s, v20.4s, v20.4s
    1b14: 3d827ff7     	str	q23, [sp, #0x9f0]
    1b18: 3dc047f7     	ldr	q23, [sp, #0x110]
    1b1c: 7e30da94     	faddp	s20, v20.2s
    1b20: 6e37d6ef     	faddp	v15.4s, v23.4s, v23.4s
    1b24: 3dc2abf7     	ldr	q23, [sp, #0xaa0]
    1b28: 6e37d6f8     	faddp	v24.4s, v23.4s, v23.4s
    1b2c: 3dc2a7f7     	ldr	q23, [sp, #0xa90]
    1b30: 3d82b7f4     	str	q20, [sp, #0xad0]
    1b34: 7e30dad4     	faddp	s20, v22.2s
    1b38: 7e30dbf6     	faddp	s22, v31.2s
    1b3c: 6e37d6f9     	faddp	v25.4s, v23.4s, v23.4s
    1b40: 3dc2a3f7     	ldr	q23, [sp, #0xa80]
    1b44: 6e37d6fd     	faddp	v29.4s, v23.4s, v23.4s
    1b48: 3dc29ff7     	ldr	q23, [sp, #0xa70]
    1b4c: 3d82b3f4     	str	q20, [sp, #0xac0]
    1b50: 7e30db14     	faddp	s20, v24.2s
    1b54: 7e30dbd8     	faddp	s24, v30.2s
    1b58: 3dc283fe     	ldr	q30, [sp, #0xa00]
    1b5c: 6e37d6ee     	faddp	v14.4s, v23.4s, v23.4s
    1b60: 3dc29bf7     	ldr	q23, [sp, #0xa60]
    1b64: 7e30db3a     	faddp	s26, v25.2s
    1b68: 7e30dbaa     	faddp	s10, v29.2s
    1b6c: 7e30d97d     	faddp	s29, v11.2s
    1b70: 7e30dbdf     	faddp	s31, v30.2s
    1b74: 3d82aff4     	str	q20, [sp, #0xab0]
    1b78: 7e30d934     	faddp	s20, v9.2s
    1b7c: 6e37d6f7     	faddp	v23.4s, v23.4s, v23.4s
    1b80: 7e30d9d9     	faddp	s25, v14.2s
    1b84: 7e30d9a9     	faddp	s9, v13.2s
    1b88: 3dc27ffe     	ldr	q30, [sp, #0x9f0]
    1b8c: 6e0c0514     	mov	v20.s[1], v8.s[0]
    1b90: 3dc2b3e8     	ldr	q8, [sp, #0xac0]
    1b94: 7e30daee     	faddp	s14, v23.2s
    1b98: 7e30d997     	faddp	s23, v12.2s
    1b9c: 6e0c0559     	mov	v25.s[1], v10.s[0]
    1ba0: 3dc2afea     	ldr	q10, [sp, #0xab0]
    1ba4: 6e0c0516     	mov	v22.s[1], v8.s[0]
    1ba8: 3dc2b7e8     	ldr	q8, [sp, #0xad0]
    1bac: 7e30dbcc     	faddp	s12, v30.2s
    1bb0: 7e30d9fe     	faddp	s30, v15.2s
    1bb4: 6e0c055a     	mov	v26.s[1], v10.s[0]
    1bb8: 6e0c0515     	mov	v21.s[1], v8.s[0]
    1bbc: 3dc287e8     	ldr	q8, [sp, #0xa10]
    1bc0: 6e0c05d8     	mov	v24.s[1], v14.s[0]
    1bc4: 6e0c0537     	mov	v23.s[1], v9.s[0]
    1bc8: 6e0c051d     	mov	v29.s[1], v8.s[0]
    1bcc: 3dc28be8     	ldr	q8, [sp, #0xa20]
    1bd0: 6e0c059e     	mov	v30.s[1], v12.s[0]
    1bd4: 6e0c051b     	mov	v27.s[1], v8.s[0]
    1bd8: 3dc28fe8     	ldr	q8, [sp, #0xa30]
    1bdc: 6e0c051f     	mov	v31.s[1], v8.s[0]
    1be0: 3dc293e8     	ldr	q8, [sp, #0xa40]
    1be4: 6e0c051c     	mov	v28.s[1], v8.s[0]
    1be8: 3dc2c3e8     	ldr	q8, [sp, #0xb00]
    1bec: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
    1bf0: 3d82b7e8     	str	q8, [sp, #0xad0]
    1bf4: 3dc2bfe8     	ldr	q8, [sp, #0xaf0]
    1bf8: 6e28d509     	faddp	v9.4s, v8.4s, v8.4s
    1bfc: 3dc2bbe8     	ldr	q8, [sp, #0xae0]
    1c00: 6e28d50a     	faddp	v10.4s, v8.4s, v8.4s
    1c04: 3dc2cfe8     	ldr	q8, [sp, #0xb30]
    1c08: 6e28d50b     	faddp	v11.4s, v8.4s, v8.4s
    1c0c: 3dc2cbe8     	ldr	q8, [sp, #0xb20]
    1c10: 6e28d50c     	faddp	v12.4s, v8.4s, v8.4s
    1c14: 3dc2c7e8     	ldr	q8, [sp, #0xb10]
    1c18: 7e30d94a     	faddp	s10, v10.2s
    1c1c: 6e28d50d     	faddp	v13.4s, v8.4s, v8.4s
    1c20: 3dc05be8     	ldr	q8, [sp, #0x160]
    1c24: 6e28d50e     	faddp	v14.4s, v8.4s, v8.4s
    1c28: 3dc1abe8     	ldr	q8, [sp, #0x6a0]
    1c2c: 6e140558     	mov	v24.s[2], v10.s[0]
    1c30: 7e30d98c     	faddp	s12, v12.2s
    1c34: 6e28d50f     	faddp	v15.4s, v8.4s, v8.4s
    1c38: 3dc2d3e8     	ldr	q8, [sp, #0xb40]
    1c3c: 7e30d9ad     	faddp	s13, v13.2s
    1c40: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
    1c44: 7e30d9ce     	faddp	s14, v14.2s
    1c48: 6e140596     	mov	v22.s[2], v12.s[0]
    1c4c: 7e30d9ef     	faddp	s15, v15.2s
    1c50: 6e1405b4     	mov	v20.s[2], v13.s[0]
    1c54: 3d82bfe8     	str	q8, [sp, #0xaf0]
    1c58: 3dc053e8     	ldr	q8, [sp, #0x140]
    1c5c: 6e1405db     	mov	v27.s[2], v14.s[0]
    1c60: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
    1c64: 6e1405fd     	mov	v29.s[2], v15.s[0]
    1c68: 3d82d3e8     	str	q8, [sp, #0xb40]
    1c6c: 3dc063e8     	ldr	q8, [sp, #0x180]
    1c70: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
    1c74: 3d82c7e8     	str	q8, [sp, #0xb10]
    1c78: 3dc05fe8     	ldr	q8, [sp, #0x170]
    1c7c: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
    1c80: 3d82c3e8     	str	q8, [sp, #0xb00]
    1c84: 3dc2b7e8     	ldr	q8, [sp, #0xad0]
    1c88: 7e30d908     	faddp	s8, v8.2s
    1c8c: 3d82cfe8     	str	q8, [sp, #0xb30]
    1c90: 7e30d928     	faddp	s8, v9.2s
    1c94: 3dc2d3e9     	ldr	q9, [sp, #0xb40]
    1c98: 7e30d929     	faddp	s9, v9.2s
    1c9c: 3d82bbe8     	str	q8, [sp, #0xae0]
    1ca0: 7e30d968     	faddp	s8, v11.2s
    1ca4: 3dc2bbea     	ldr	q10, [sp, #0xae0]
    1ca8: 3d82d3e9     	str	q9, [sp, #0xb40]
    1cac: 3dc2c7e9     	ldr	q9, [sp, #0xb10]
    1cb0: 6e140559     	mov	v25.s[2], v10.s[0]
    1cb4: 3dc2cfea     	ldr	q10, [sp, #0xb30]
    1cb8: 3d82cbe8     	str	q8, [sp, #0xb20]
    1cbc: 3dc2bfe8     	ldr	q8, [sp, #0xaf0]
    1cc0: 7e30d92b     	faddp	s11, v9.2s
    1cc4: 3dc2c3e9     	ldr	q9, [sp, #0xb00]
    1cc8: 6e14055a     	mov	v26.s[2], v10.s[0]
    1ccc: 3dc2cbea     	ldr	q10, [sp, #0xb20]
    1cd0: 7e30d908     	faddp	s8, v8.2s
    1cd4: 7e30d929     	faddp	s9, v9.2s
    1cd8: 6e140555     	mov	v21.s[2], v10.s[0]
    1cdc: 6e14057f     	mov	v31.s[2], v11.s[0]
    1ce0: 6e140517     	mov	v23.s[2], v8.s[0]
    1ce4: 3dc2d3e8     	ldr	q8, [sp, #0xb40]
    1ce8: 6e14053e     	mov	v30.s[2], v9.s[0]
    1cec: 6e14051c     	mov	v28.s[2], v8.s[0]
    1cf0: 3dc2dfe8     	ldr	q8, [sp, #0xb70]
    1cf4: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
    1cf8: 3d82dfe8     	str	q8, [sp, #0xb70]
    1cfc: 3dc2dbe8     	ldr	q8, [sp, #0xb60]
    1d00: 6e28d509     	faddp	v9.4s, v8.4s, v8.4s
    1d04: 3dc2d7e8     	ldr	q8, [sp, #0xb50]
    1d08: 6e28d50a     	faddp	v10.4s, v8.4s, v8.4s
    1d0c: 3dc2ebe8     	ldr	q8, [sp, #0xba0]
    1d10: 6e28d50b     	faddp	v11.4s, v8.4s, v8.4s
    1d14: 3dc2e7e8     	ldr	q8, [sp, #0xb90]
    1d18: 6e28d50c     	faddp	v12.4s, v8.4s, v8.4s
    1d1c: 3dc2e3e8     	ldr	q8, [sp, #0xb80]
    1d20: 7e30d94a     	faddp	s10, v10.2s
    1d24: 6e28d50d     	faddp	v13.4s, v8.4s, v8.4s
    1d28: 3dc2f7e8     	ldr	q8, [sp, #0xbd0]
    1d2c: 6e28d50e     	faddp	v14.4s, v8.4s, v8.4s
    1d30: 3dc2f3e8     	ldr	q8, [sp, #0xbc0]
    1d34: 6e1c0558     	mov	v24.s[3], v10.s[0]
    1d38: 7e30d98c     	faddp	s12, v12.2s
    1d3c: 6e28d50f     	faddp	v15.4s, v8.4s, v8.4s
    1d40: 3dc2efe8     	ldr	q8, [sp, #0xbb0]
    1d44: 7e30d9ad     	faddp	s13, v13.2s
    1d48: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
    1d4c: 7e30d9ce     	faddp	s14, v14.2s
    1d50: 6e1c0596     	mov	v22.s[3], v12.s[0]
    1d54: 7e30d9ef     	faddp	s15, v15.2s
    1d58: 6e1c05b4     	mov	v20.s[3], v13.s[0]
    1d5c: 3d82e7e8     	str	q8, [sp, #0xb90]
    1d60: 3dc057e8     	ldr	q8, [sp, #0x150]
    1d64: 6e1c05db     	mov	v27.s[3], v14.s[0]
    1d68: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
    1d6c: 6e1c05fd     	mov	v29.s[3], v15.s[0]
    1d70: 3d82f3e8     	str	q8, [sp, #0xbc0]
    1d74: 3dc2ffe8     	ldr	q8, [sp, #0xbf0]
    1d78: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
    1d7c: 3d82efe8     	str	q8, [sp, #0xbb0]
    1d80: 3dc2fbe8     	ldr	q8, [sp, #0xbe0]
    1d84: 6e28d508     	faddp	v8.4s, v8.4s, v8.4s
    1d88: 3d82ebe8     	str	q8, [sp, #0xba0]
    1d8c: 3dc2dfe8     	ldr	q8, [sp, #0xb70]
    1d90: 7e30d908     	faddp	s8, v8.2s
    1d94: 3d82fbe8     	str	q8, [sp, #0xbe0]
    1d98: 7e30d928     	faddp	s8, v9.2s
    1d9c: 3dc2f3e9     	ldr	q9, [sp, #0xbc0]
    1da0: 7e30d929     	faddp	s9, v9.2s
    1da4: 3d82e3e8     	str	q8, [sp, #0xb80]
    1da8: 7e30d968     	faddp	s8, v11.2s
    1dac: 3dc2e3ea     	ldr	q10, [sp, #0xb80]
    1db0: 3d82ffe9     	str	q9, [sp, #0xbf0]
    1db4: 3dc2efe9     	ldr	q9, [sp, #0xbb0]
    1db8: 6e1c0559     	mov	v25.s[3], v10.s[0]
    1dbc: 3dc2fbea     	ldr	q10, [sp, #0xbe0]
    1dc0: 3d82f7e8     	str	q8, [sp, #0xbd0]
    1dc4: 3dc2e7e8     	ldr	q8, [sp, #0xb90]
    1dc8: 7e30d92b     	faddp	s11, v9.2s
    1dcc: 3dc2ebe9     	ldr	q9, [sp, #0xba0]
    1dd0: 6e1c055a     	mov	v26.s[3], v10.s[0]
    1dd4: 3dc2f7ea     	ldr	q10, [sp, #0xbd0]
    1dd8: 7e30d908     	faddp	s8, v8.2s
    1ddc: 7e30d929     	faddp	s9, v9.2s
    1de0: 6e1c0555     	mov	v21.s[3], v10.s[0]
    1de4: 6e1c057f     	mov	v31.s[3], v11.s[0]
    1de8: 6e1c0517     	mov	v23.s[3], v8.s[0]
    1dec: 3dc2ffe8     	ldr	q8, [sp, #0xbf0]
    1df0: 6e1c053e     	mov	v30.s[3], v9.s[0]
    1df4: 6e1c051c     	mov	v28.s[3], v8.s[0]
    1df8: 540004c0     	b.eq	0x1e90 <bli_sgemm_8x12_simd_ref+0x1e90>
    1dfc: cb0b004b     	sub	x11, x2, x11
    1e00: aa0903ec     	mov	x12, x9
    1e04: f100056b     	subs	x11, x11, #0x1
    1e08: acc12548     	ldp	q8, q9, [x10], #0x20
    1e0c: 4ddfc98a     	ld1r	{ v10.4s }, [x12], #4
    1e10: bd40018b     	ldr	s11, [x12]
    1e14: 4f8b1103     	fmla	v3.4s, v8.4s, v11.s[0]
    1e18: 4f8b1124     	fmla	v4.4s, v9.4s, v11.s[0]
    1e1c: 2d412d2c     	ldp	s12, s11, [x9, #0x8]
    1e20: 4e2acd01     	fmla	v1.4s, v8.4s, v10.4s
    1e24: 4e2acd22     	fmla	v2.4s, v9.4s, v10.4s
    1e28: 4f8b1106     	fmla	v6.4s, v8.4s, v11.s[0]
    1e2c: 4f8b1127     	fmla	v7.4s, v9.4s, v11.s[0]
    1e30: 2d422d2a     	ldp	s10, s11, [x9, #0x10]
    1e34: 4f8c1105     	fmla	v5.4s, v8.4s, v12.s[0]
    1e38: 4f8c1120     	fmla	v0.4s, v9.4s, v12.s[0]
    1e3c: 4f8a1110     	fmla	v16.4s, v8.4s, v10.s[0]
    1e40: 4f8a1131     	fmla	v17.4s, v9.4s, v10.s[0]
    1e44: 4f8b1112     	fmla	v18.4s, v8.4s, v11.s[0]
    1e48: 4f8b1133     	fmla	v19.4s, v9.4s, v11.s[0]
    1e4c: 2d432d2a     	ldp	s10, s11, [x9, #0x18]
    1e50: 4f8a1118     	fmla	v24.4s, v8.4s, v10.s[0]
    1e54: 4f8a1139     	fmla	v25.4s, v9.4s, v10.s[0]
    1e58: 4f8b111a     	fmla	v26.4s, v8.4s, v11.s[0]
    1e5c: 4f8b1134     	fmla	v20.4s, v9.4s, v11.s[0]
    1e60: 2d442d2a     	ldp	s10, s11, [x9, #0x20]
    1e64: 4f8a1116     	fmla	v22.4s, v8.4s, v10.s[0]
    1e68: 4f8a1135     	fmla	v21.4s, v9.4s, v10.s[0]
    1e6c: 4f8b1117     	fmla	v23.4s, v8.4s, v11.s[0]
    1e70: 4f8b113d     	fmla	v29.4s, v9.4s, v11.s[0]
    1e74: 2d452d2a     	ldp	s10, s11, [x9, #0x28]
    1e78: 9100c129     	add	x9, x9, #0x30
    1e7c: 4f8a111b     	fmla	v27.4s, v8.4s, v10.s[0]
    1e80: 4f8a113e     	fmla	v30.4s, v9.4s, v10.s[0]
    1e84: 4f8b111f     	fmla	v31.4s, v8.4s, v11.s[0]
    1e88: 4f8b113c     	fmla	v28.4s, v9.4s, v11.s[0]
    1e8c: 54fffba1     	b.ne	0x1e00 <bli_sgemm_8x12_simd_ref+0x1e00>
    1e90: 3d8303e1     	str	q1, [sp, #0xc00]
    1e94: 3d8307e2     	str	q2, [sp, #0xc10]
    1e98: 3d830be3     	str	q3, [sp, #0xc20]
    1e9c: 3dc303e3     	ldr	q3, [sp, #0xc00]
    1ea0: 3d830fe4     	str	q4, [sp, #0xc30]
    1ea4: 3d8313e5     	str	q5, [sp, #0xc40]
    1ea8: 3dc30fe4     	ldr	q4, [sp, #0xc30]
    1eac: 3d831be6     	str	q6, [sp, #0xc60]
    1eb0: 3dc307e6     	ldr	q6, [sp, #0xc10]
    1eb4: 3dc313e5     	ldr	q5, [sp, #0xc40]
    1eb8: 3d831fe7     	str	q7, [sp, #0xc70]
    1ebc: 3dc30be7     	ldr	q7, [sp, #0xc20]
    1ec0: bd4c63e2     	ldr	s2, [sp, #0xc60]
    1ec4: 3d8317e0     	str	q0, [sp, #0xc50]
    1ec8: 3d8323f0     	str	q16, [sp, #0xc80]
    1ecc: 3d8327f1     	str	q17, [sp, #0xc90]
    1ed0: 3d832bf2     	str	q18, [sp, #0xca0]
    1ed4: 3d832ff3     	str	q19, [sp, #0xcb0]
    1ed8: 3d8333f8     	str	q24, [sp, #0xcc0]
    1edc: 3d8337f9     	str	q25, [sp, #0xcd0]
    1ee0: 3d833bfa     	str	q26, [sp, #0xce0]
    1ee4: 3d833ff4     	str	q20, [sp, #0xcf0]
    1ee8: 3d8343f6     	str	q22, [sp, #0xd00]
    1eec: 3d8347f5     	str	q21, [sp, #0xd10]
    1ef0: 3d834bf7     	str	q23, [sp, #0xd20]
    1ef4: 3d834ffd     	str	q29, [sp, #0xd30]
    1ef8: 3d8353fb     	str	q27, [sp, #0xd40]
    1efc: 3d8357fe     	str	q30, [sp, #0xd50]
    1f00: 3d835bff     	str	q31, [sp, #0xd60]
    1f04: 3d835ffc     	str	q28, [sp, #0xd70]
    1f08: bd400061     	ldr	s1, [x3]
    1f0c: 913003e9     	add	x9, sp, #0xc00
    1f10: 3dc323f1     	ldr	q17, [sp, #0xc80]
    1f14: 91019129     	add	x9, x9, #0x64
    1f18: f100003f     	cmp	x1, #0x0
    1f1c: f946efef     	ldr	x15, [sp, #0xdd8]
    1f20: 4f819063     	fmul	v3.4s, v3.4s, v1.s[0]
    1f24: 4f8190c6     	fmul	v6.4s, v6.4s, v1.s[0]
    1f28: 4f8190e7     	fmul	v7.4s, v7.4s, v1.s[0]
    1f2c: 0d409122     	ld1	{ v2.s }[1], [x9]
    1f30: 912da7e9     	add	x9, sp, #0xb69
    1f34: 4f819084     	fmul	v4.4s, v4.4s, v1.s[0]
    1f38: 3ccff130     	ldur	q16, [x9, #0xff]
    1f3c: 4f8190a5     	fmul	v5.4s, v5.4s, v1.s[0]
    1f40: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
    1f44: fa40c804     	ccmp	x0, #0x0, #0x4, gt
    1f48: 3d8303e3     	str	q3, [sp, #0xc00]
    1f4c: 3dc327e3     	ldr	q3, [sp, #0xc90]
    1f50: 6e180602     	mov	v2.d[1], v16.d[0]
    1f54: 3d8307e6     	str	q6, [sp, #0xc10]
    1f58: 3dc32be6     	ldr	q6, [sp, #0xca0]
    1f5c: 4f819230     	fmul	v16.4s, v17.4s, v1.s[0]
    1f60: 4f819063     	fmul	v3.4s, v3.4s, v1.s[0]
    1f64: 3d830be7     	str	q7, [sp, #0xc20]
    1f68: 3dc31fe7     	ldr	q7, [sp, #0xc70]
    1f6c: 4f8190c6     	fmul	v6.4s, v6.4s, v1.s[0]
    1f70: 3d830fe4     	str	q4, [sp, #0xc30]
    1f74: 3dc32fe4     	ldr	q4, [sp, #0xcb0]
    1f78: 3d8313e5     	str	q5, [sp, #0xc40]
    1f7c: 4f8190e5     	fmul	v5.4s, v7.4s, v1.s[0]
    1f80: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
    1f84: 3d8317e0     	str	q0, [sp, #0xc50]
    1f88: 3dc333e0     	ldr	q0, [sp, #0xcc0]
    1f8c: 4f819084     	fmul	v4.4s, v4.4s, v1.s[0]
    1f90: 3d8327e3     	str	q3, [sp, #0xc90]
    1f94: 3dc337e3     	ldr	q3, [sp, #0xcd0]
    1f98: 3dc33be7     	ldr	q7, [sp, #0xce0]
    1f9c: 3d832be6     	str	q6, [sp, #0xca0]
    1fa0: 3dc33fe6     	ldr	q6, [sp, #0xcf0]
    1fa4: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
    1fa8: 4f819063     	fmul	v3.4s, v3.4s, v1.s[0]
    1fac: 3d831fe5     	str	q5, [sp, #0xc70]
    1fb0: 1a9fd7e9     	cset	w9, gt
    1fb4: 4f8190c5     	fmul	v5.4s, v6.4s, v1.s[0]
    1fb8: 3dc347e6     	ldr	q6, [sp, #0xd10]
    1fbc: 3d832fe4     	str	q4, [sp, #0xcb0]
    1fc0: 4f8190e4     	fmul	v4.4s, v7.4s, v1.s[0]
    1fc4: 3d831be2     	str	q2, [sp, #0xc60]
    1fc8: 3dc343e2     	ldr	q2, [sp, #0xd00]
    1fcc: 3d8333e0     	str	q0, [sp, #0xcc0]
    1fd0: 3dc35be7     	ldr	q7, [sp, #0xd60]
    1fd4: 3d8337e3     	str	q3, [sp, #0xcd0]
    1fd8: 4f8190c3     	fmul	v3.4s, v6.4s, v1.s[0]
    1fdc: 3dc34fe6     	ldr	q6, [sp, #0xd30]
    1fe0: 4f819040     	fmul	v0.4s, v2.4s, v1.s[0]
    1fe4: 3d833fe5     	str	q5, [sp, #0xcf0]
    1fe8: 3dc34be2     	ldr	q2, [sp, #0xd20]
    1fec: 4f8190c5     	fmul	v5.4s, v6.4s, v1.s[0]
    1ff0: 3dc357e6     	ldr	q6, [sp, #0xd50]
    1ff4: 3d833be4     	str	q4, [sp, #0xce0]
    1ff8: 3dc353e4     	ldr	q4, [sp, #0xd40]
    1ffc: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
    2000: 3d8323f0     	str	q16, [sp, #0xc80]
    2004: 3d8347e3     	str	q3, [sp, #0xd10]
    2008: 4f8190c3     	fmul	v3.4s, v6.4s, v1.s[0]
    200c: 3dc35fe6     	ldr	q6, [sp, #0xd70]
    2010: 3d8343e0     	str	q0, [sp, #0xd00]
    2014: 4f819080     	fmul	v0.4s, v4.4s, v1.s[0]
    2018: 4f8190e4     	fmul	v4.4s, v7.4s, v1.s[0]
    201c: bd4000c7     	ldr	s7, [x6]
    2020: 4f8190c1     	fmul	v1.4s, v6.4s, v1.s[0]
    2024: 3d834fe5     	str	q5, [sp, #0xd30]
    2028: 3d834be2     	str	q2, [sp, #0xd20]
    202c: 1e2020e8     	fcmp	s7, #0.0
    2030: 3d8357e3     	str	q3, [sp, #0xd50]
    2034: 3d8353e0     	str	q0, [sp, #0xd40]
    2038: 3d835be4     	str	q4, [sp, #0xd60]
    203c: 3d835fe1     	str	q1, [sp, #0xd70]
    2040: 54000701     	b.ne	0x2120 <bli_sgemm_8x12_simd_ref+0x2120>
    2044: 340010c9     	cbz	w9, 0x225c <bli_sgemm_8x12_simd_ref+0x225c>
    2048: d100042b     	sub	x11, x1, #0x1
    204c: d37ef50e     	lsl	x14, x8, #2
    2050: 5280016c     	mov	w12, #0xb               // =11
    2054: 8b08050d     	add	x13, x8, x8, lsl #1
    2058: f1002d7f     	cmp	x11, #0xb
    205c: d37be910     	lsl	x16, x8, #5
    2060: 9a8c3171     	csel	x17, x11, x12, lo
    2064: 8b0801cc     	add	x12, x14, x8
    2068: d37df109     	lsl	x9, x8, #3
    206c: d37ced0a     	lsl	x10, x8, #4
    2070: d37ef5ab     	lsl	x11, x13, #2
    2074: d37ef58c     	lsl	x12, x12, #2
    2078: d37df1ad     	lsl	x13, x13, #3
    207c: d37ef5ef     	lsl	x15, x15, #2
    2080: 913003f2     	add	x18, sp, #0xc00
    2084: cb0e020e     	sub	x14, x16, x14
    2088: d1000410     	sub	x16, x0, #0x1
    208c: 91000631     	add	x17, x17, #0x1
    2090: 91004252     	add	x18, x18, #0x10
    2094: 14000005     	b	0x20a8 <bli_sgemm_8x12_simd_ref+0x20a8>
    2098: f1000631     	subs	x17, x17, #0x1
    209c: 8b0f00e7     	add	x7, x7, x15
    20a0: 91008252     	add	x18, x18, #0x20
    20a4: 54000dc0     	b.eq	0x225c <bli_sgemm_8x12_simd_ref+0x225c>
    20a8: bc5f0240     	ldur	s0, [x18, #-0x10]
    20ac: bd0000e0     	str	s0, [x7]
    20b0: b4ffff50     	cbz	x16, 0x2098 <bli_sgemm_8x12_simd_ref+0x2098>
    20b4: bc5f4240     	ldur	s0, [x18, #-0xc]
    20b8: f100061f     	cmp	x16, #0x1
    20bc: bc2878e0     	str	s0, [x7, x8, lsl #2]
    20c0: 54fffec0     	b.eq	0x2098 <bli_sgemm_8x12_simd_ref+0x2098>
    20c4: bc5f8240     	ldur	s0, [x18, #-0x8]
    20c8: f1000a1f     	cmp	x16, #0x2
    20cc: bc2968e0     	str	s0, [x7, x9]
    20d0: 54fffe40     	b.eq	0x2098 <bli_sgemm_8x12_simd_ref+0x2098>
    20d4: bc5fc240     	ldur	s0, [x18, #-0x4]
    20d8: f1000e1f     	cmp	x16, #0x3
    20dc: bc2b68e0     	str	s0, [x7, x11]
    20e0: 54fffdc0     	b.eq	0x2098 <bli_sgemm_8x12_simd_ref+0x2098>
    20e4: bd400240     	ldr	s0, [x18]
    20e8: f100121f     	cmp	x16, #0x4
    20ec: bc2a68e0     	str	s0, [x7, x10]
    20f0: 54fffd40     	b.eq	0x2098 <bli_sgemm_8x12_simd_ref+0x2098>
    20f4: bd400640     	ldr	s0, [x18, #0x4]
    20f8: f100161f     	cmp	x16, #0x5
    20fc: bc2c68e0     	str	s0, [x7, x12]
    2100: 54fffcc0     	b.eq	0x2098 <bli_sgemm_8x12_simd_ref+0x2098>
    2104: bd400a40     	ldr	s0, [x18, #0x8]
    2108: f1001a1f     	cmp	x16, #0x6
    210c: bc2d68e0     	str	s0, [x7, x13]
    2110: 54fffc40     	b.eq	0x2098 <bli_sgemm_8x12_simd_ref+0x2098>
    2114: bd400e40     	ldr	s0, [x18, #0xc]
    2118: bc2e68e0     	str	s0, [x7, x14]
    211c: 17ffffdf     	b	0x2098 <bli_sgemm_8x12_simd_ref+0x2098>
    2120: 340009e9     	cbz	w9, 0x225c <bli_sgemm_8x12_simd_ref+0x225c>
    2124: d100042b     	sub	x11, x1, #0x1
    2128: d37ef50e     	lsl	x14, x8, #2
    212c: 5280016c     	mov	w12, #0xb               // =11
    2130: 8b08050d     	add	x13, x8, x8, lsl #1
    2134: f1002d7f     	cmp	x11, #0xb
    2138: d37be910     	lsl	x16, x8, #5
    213c: 9a8c3171     	csel	x17, x11, x12, lo
    2140: 8b0801cc     	add	x12, x14, x8
    2144: d37df109     	lsl	x9, x8, #3
    2148: d37ced0a     	lsl	x10, x8, #4
    214c: d37ef5ab     	lsl	x11, x13, #2
    2150: d37ef58c     	lsl	x12, x12, #2
    2154: d37df1ad     	lsl	x13, x13, #3
    2158: d37ef5ef     	lsl	x15, x15, #2
    215c: 913003f2     	add	x18, sp, #0xc00
    2160: cb0e020e     	sub	x14, x16, x14
    2164: d1000410     	sub	x16, x0, #0x1
    2168: 91000631     	add	x17, x17, #0x1
    216c: 91004252     	add	x18, x18, #0x10
    2170: 14000005     	b	0x2184 <bli_sgemm_8x12_simd_ref+0x2184>
    2174: f1000631     	subs	x17, x17, #0x1
    2178: 8b0f00e7     	add	x7, x7, x15
    217c: 91008252     	add	x18, x18, #0x20
    2180: 540006e0     	b.eq	0x225c <bli_sgemm_8x12_simd_ref+0x225c>
    2184: bd4000e0     	ldr	s0, [x7]
    2188: bd4000c1     	ldr	s1, [x6]
    218c: bc5f0242     	ldur	s2, [x18, #-0x10]
    2190: 1f000820     	fmadd	s0, s1, s0, s2
    2194: bd0000e0     	str	s0, [x7]
    2198: b4fffef0     	cbz	x16, 0x2174 <bli_sgemm_8x12_simd_ref+0x2174>
    219c: bc6878e0     	ldr	s0, [x7, x8, lsl #2]
    21a0: bd4000c1     	ldr	s1, [x6]
    21a4: f100061f     	cmp	x16, #0x1
    21a8: bc5f4242     	ldur	s2, [x18, #-0xc]
    21ac: 1f000820     	fmadd	s0, s1, s0, s2
    21b0: bc2878e0     	str	s0, [x7, x8, lsl #2]
    21b4: 54fffe00     	b.eq	0x2174 <bli_sgemm_8x12_simd_ref+0x2174>
    21b8: bc6968e0     	ldr	s0, [x7, x9]
    21bc: bd4000c1     	ldr	s1, [x6]
    21c0: f1000a1f     	cmp	x16, #0x2
    21c4: bc5f8242     	ldur	s2, [x18, #-0x8]
    21c8: 1f000820     	fmadd	s0, s1, s0, s2
    21cc: bc2968e0     	str	s0, [x7, x9]
    21d0: 54fffd20     	b.eq	0x2174 <bli_sgemm_8x12_simd_ref+0x2174>
    21d4: bc6b68e0     	ldr	s0, [x7, x11]
    21d8: bd4000c1     	ldr	s1, [x6]
    21dc: f1000e1f     	cmp	x16, #0x3
    21e0: bc5fc242     	ldur	s2, [x18, #-0x4]
    21e4: 1f000820     	fmadd	s0, s1, s0, s2
    21e8: bc2b68e0     	str	s0, [x7, x11]
    21ec: 54fffc40     	b.eq	0x2174 <bli_sgemm_8x12_simd_ref+0x2174>
    21f0: bc6a68e0     	ldr	s0, [x7, x10]
    21f4: bd4000c1     	ldr	s1, [x6]
    21f8: f100121f     	cmp	x16, #0x4
    21fc: bd400242     	ldr	s2, [x18]
    2200: 1f000820     	fmadd	s0, s1, s0, s2
    2204: bc2a68e0     	str	s0, [x7, x10]
    2208: 54fffb60     	b.eq	0x2174 <bli_sgemm_8x12_simd_ref+0x2174>
    220c: bc6c68e0     	ldr	s0, [x7, x12]
    2210: bd4000c1     	ldr	s1, [x6]
    2214: f100161f     	cmp	x16, #0x5
    2218: bd400642     	ldr	s2, [x18, #0x4]
    221c: 1f000820     	fmadd	s0, s1, s0, s2
    2220: bc2c68e0     	str	s0, [x7, x12]
    2224: 54fffa80     	b.eq	0x2174 <bli_sgemm_8x12_simd_ref+0x2174>
    2228: bc6d68e0     	ldr	s0, [x7, x13]
    222c: bd4000c1     	ldr	s1, [x6]
    2230: f1001a1f     	cmp	x16, #0x6
    2234: bd400a42     	ldr	s2, [x18, #0x8]
    2238: 1f000820     	fmadd	s0, s1, s0, s2
    223c: bc2d68e0     	str	s0, [x7, x13]
    2240: 54fff9a0     	b.eq	0x2174 <bli_sgemm_8x12_simd_ref+0x2174>
    2244: bc6e68e0     	ldr	s0, [x7, x14]
    2248: bd4000c1     	ldr	s1, [x6]
    224c: bd400e42     	ldr	s2, [x18, #0xc]
    2250: 1f000820     	fmadd	s0, s1, s0, s2
    2254: bc2e68e0     	str	s0, [x7, x14]
    2258: 17ffffc7     	b	0x2174 <bli_sgemm_8x12_simd_ref+0x2174>
    225c: 913603ff     	add	sp, sp, #0xd80
    2260: 6d4323e9     	ldp	d9, d8, [sp, #0x30]
    2264: f94023fd     	ldr	x29, [sp, #0x40]
    2268: 6d422beb     	ldp	d11, d10, [sp, #0x20]
    226c: 6d4133ed     	ldp	d13, d12, [sp, #0x10]
    2270: 6cc53bef     	ldp	d15, d14, [sp], #0x50
    2274: d65f03c0     	ret

0000000000002278 <bli_sgemm_full_ref>:
    2278: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    227c: a9016ffc     	stp	x28, x27, [sp, #0x10]
    2280: a90267fa     	stp	x26, x25, [sp, #0x20]
    2284: a9035ff8     	stp	x24, x23, [sp, #0x30]
    2288: a90457f6     	stp	x22, x21, [sp, #0x40]
    228c: a9054ff4     	stp	x20, x19, [sp, #0x50]
    2290: 910003fd     	mov	x29, sp
    2294: d14017ff     	sub	sp, sp, #0x5, lsl #12   // =0x5000
    2298: d10c43ff     	sub	sp, sp, #0x310
    229c: f100001f     	cmp	x0, #0x0
    22a0: f90047e5     	str	x5, [sp, #0x88]
    22a4: fa40c824     	ccmp	x1, #0x0, #0x4, gt
    22a8: f9001fe3     	str	x3, [sp, #0x38]
    22ac: 1a9fd7e8     	cset	w8, gt
    22b0: bc1f43a0     	stur	s0, [x29, #-0xc]
    22b4: 7100051f     	cmp	w8, #0x1
    22b8: 54000b81     	b.ne	0x2428 <bli_sgemm_full_ref+0x1b0>
    22bc: f1001c3f     	cmp	x1, #0x7
    22c0: 54000568     	b.hi	0x236c <bli_sgemm_full_ref+0xf4>
    22c4: f9401fea     	ldr	x10, [sp, #0x38]
    22c8: d37ef489     	lsl	x9, x4, #2
    22cc: aa0003eb     	mov	x11, x0
    22d0: 9100314a     	add	x10, x10, #0xc
    22d4: 14000004     	b	0x22e4 <bli_sgemm_full_ref+0x6c>
    22d8: f100056b     	subs	x11, x11, #0x1
    22dc: 8b09014a     	add	x10, x10, x9
    22e0: 54000a40     	b.eq	0x2428 <bli_sgemm_full_ref+0x1b0>
    22e4: bc5f4140     	ldur	s0, [x10, #-0xc]
    22e8: f100043f     	cmp	x1, #0x1
    22ec: 1e210800     	fmul	s0, s0, s1
    22f0: bc1f4140     	stur	s0, [x10, #-0xc]
    22f4: 54ffff20     	b.eq	0x22d8 <bli_sgemm_full_ref+0x60>
    22f8: bc5f8140     	ldur	s0, [x10, #-0x8]
    22fc: f100083f     	cmp	x1, #0x2
    2300: 1e210800     	fmul	s0, s0, s1
    2304: bc1f8140     	stur	s0, [x10, #-0x8]
    2308: 54fffe80     	b.eq	0x22d8 <bli_sgemm_full_ref+0x60>
    230c: bc5fc140     	ldur	s0, [x10, #-0x4]
    2310: f1000c3f     	cmp	x1, #0x3
    2314: 1e210800     	fmul	s0, s0, s1
    2318: bc1fc140     	stur	s0, [x10, #-0x4]
    231c: 54fffde0     	b.eq	0x22d8 <bli_sgemm_full_ref+0x60>
    2320: bd400140     	ldr	s0, [x10]
    2324: f100103f     	cmp	x1, #0x4
    2328: 1e210800     	fmul	s0, s0, s1
    232c: bd000140     	str	s0, [x10]
    2330: 54fffd40     	b.eq	0x22d8 <bli_sgemm_full_ref+0x60>
    2334: bd400540     	ldr	s0, [x10, #0x4]
    2338: f100143f     	cmp	x1, #0x5
    233c: 1e210800     	fmul	s0, s0, s1
    2340: bd000540     	str	s0, [x10, #0x4]
    2344: 54fffca0     	b.eq	0x22d8 <bli_sgemm_full_ref+0x60>
    2348: bd400940     	ldr	s0, [x10, #0x8]
    234c: f100183f     	cmp	x1, #0x6
    2350: 1e210800     	fmul	s0, s0, s1
    2354: bd000940     	str	s0, [x10, #0x8]
    2358: 54fffc00     	b.eq	0x22d8 <bli_sgemm_full_ref+0x60>
    235c: bd400d40     	ldr	s0, [x10, #0xc]
    2360: 1e210800     	fmul	s0, s0, s1
    2364: bd000d40     	str	s0, [x10, #0xc]
    2368: 17ffffdc     	b	0x22d8 <bli_sgemm_full_ref+0x60>
    236c: 927dec29     	and	x9, x1, #0x7ffffffffffffff8
    2370: eb09002a     	subs	x10, x1, x9
    2374: 54000241     	b.ne	0x23bc <bli_sgemm_full_ref+0x144>
    2378: f9401fec     	ldr	x12, [sp, #0x38]
    237c: d37ef48b     	lsl	x11, x4, #2
    2380: 9100418c     	add	x12, x12, #0x10
    2384: aa0c03ed     	mov	x13, x12
    2388: aa0903ee     	mov	x14, x9
    238c: ad7f89a0     	ldp	q0, q2, [x13, #-0x10]
    2390: f10021ce     	subs	x14, x14, #0x8
    2394: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
    2398: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
    239c: ad3f89a0     	stp	q0, q2, [x13, #-0x10]
    23a0: 910081ad     	add	x13, x13, #0x20
    23a4: 54ffff41     	b.ne	0x238c <bli_sgemm_full_ref+0x114>
    23a8: 9100054a     	add	x10, x10, #0x1
    23ac: 8b0b018c     	add	x12, x12, x11
    23b0: eb00015f     	cmp	x10, x0
    23b4: 54fffe81     	b.ne	0x2384 <bli_sgemm_full_ref+0x10c>
    23b8: 1400001c     	b	0x2428 <bli_sgemm_full_ref+0x1b0>
    23bc: d343fc2d     	lsr	x13, x1, #3
    23c0: f9401fee     	ldr	x14, [sp, #0x38]
    23c4: d37ef48c     	lsl	x12, x4, #2
    23c8: aa1f03eb     	mov	x11, xzr
    23cc: 8b0d15cd     	add	x13, x14, x13, lsl #5
    23d0: 910041ce     	add	x14, x14, #0x10
    23d4: aa0903ef     	mov	x15, x9
    23d8: aa0e03f0     	mov	x16, x14
    23dc: ad7f8a00     	ldp	q0, q2, [x16, #-0x10]
    23e0: f10021ef     	subs	x15, x15, #0x8
    23e4: 4f819000     	fmul	v0.4s, v0.4s, v1.s[0]
    23e8: 4f819042     	fmul	v2.4s, v2.4s, v1.s[0]
    23ec: ad3f8a00     	stp	q0, q2, [x16, #-0x10]
    23f0: 91008210     	add	x16, x16, #0x20
    23f4: 54ffff41     	b.ne	0x23dc <bli_sgemm_full_ref+0x164>
    23f8: aa0d03ef     	mov	x15, x13
    23fc: aa0a03f0     	mov	x16, x10
    2400: bd4001e0     	ldr	s0, [x15]
    2404: f1000610     	subs	x16, x16, #0x1
    2408: 1e210800     	fmul	s0, s0, s1
    240c: bc0045e0     	str	s0, [x15], #0x4
    2410: 54ffff81     	b.ne	0x2400 <bli_sgemm_full_ref+0x188>
    2414: 9100056b     	add	x11, x11, #0x1
    2418: 8b0c01ce     	add	x14, x14, x12
    241c: 8b0c01ad     	add	x13, x13, x12
    2420: eb00017f     	cmp	x11, x0
    2424: 54fffd81     	b.ne	0x23d4 <bli_sgemm_full_ref+0x15c>
    2428: f100045f     	cmp	x2, #0x1
    242c: b90183ff     	str	wzr, [sp, #0x180]
    2430: 54002b6b     	b.lt	0x299c <bli_sgemm_full_ref+0x724>
    2434: 34002b48     	cbz	w8, 0x299c <bli_sgemm_full_ref+0x724>
    2438: f94033a8     	ldr	x8, [x29, #0x60]
    243c: 910613e9     	add	x9, sp, #0x184
    2440: 91400fea     	add	x10, sp, #0x3, lsl #12  // =0x3000
    2444: 91020129     	add	x9, x9, #0x80
    2448: 910c114a     	add	x10, x10, #0x304
    244c: d37ef40b     	lsl	x11, x0, #2
    2450: f9006fe9     	str	x9, [sp, #0xd8]
    2454: d37ef509     	lsl	x9, x8, #2
    2458: d37ef4d4     	lsl	x20, x6, #2
    245c: d37ef495     	lsl	x21, x4, #2
    2460: aa1f03ec     	mov	x12, xzr
    2464: aa1f03ed     	mov	x13, xzr
    2468: f900b7e9     	str	x9, [sp, #0x168]
    246c: f94047e9     	ldr	x9, [sp, #0x88]
    2470: aa1f03ee     	mov	x14, xzr
    2474: 52800113     	mov	w19, #0x8               // =8
    2478: f9001be2     	str	x2, [sp, #0x30]
    247c: 91001129     	add	x9, x9, #0x4
    2480: f90043e9     	str	x9, [sp, #0x80]
    2484: d37be8c9     	lsl	x9, x6, #5
    2488: a90e83e9     	stp	x9, x0, [sp, #0xe8]
    248c: 91008149     	add	x9, x10, #0x20
    2490: f9006be9     	str	x9, [sp, #0xd0]
    2494: 8b0b0129     	add	x9, x9, x11
    2498: a90707e9     	stp	x9, x1, [sp, #0x70]
    249c: 8b0b0149     	add	x9, x10, x11
    24a0: f90037e9     	str	x9, [sp, #0x68]
    24a4: d376d509     	lsl	x9, x8, #10
    24a8: f9401fe8     	ldr	x8, [sp, #0x38]
    24ac: 91004108     	add	x8, x8, #0x10
    24b0: a90227e8     	stp	x8, x9, [sp, #0x20]
    24b4: d37be888     	lsl	x8, x4, #5
    24b8: 52802009     	mov	w9, #0x100              // =256
    24bc: f90073e8     	str	x8, [sp, #0xe0]
    24c0: 14000010     	b	0x2500 <bli_sgemm_full_ref+0x288>
    24c4: a94823eb     	ldp	x11, x8, [sp, #0x80]
    24c8: a944b7ee     	ldp	x14, x13, [sp, #0x48]
    24cc: a9459fec     	ldp	x12, x7, [sp, #0x58]
    24d0: f94023e9     	ldr	x9, [sp, #0x40]
    24d4: 9110016a     	add	x10, x11, #0x400
    24d8: f9401be2     	ldr	x2, [sp, #0x30]
    24dc: 910005ad     	add	x13, x13, #0x1
    24e0: 91040129     	add	x9, x9, #0x100
    24e4: 91100108     	add	x8, x8, #0x400
    24e8: eb0201df     	cmp	x14, x2
    24ec: d104018c     	sub	x12, x12, #0x100
    24f0: a90823ea     	stp	x10, x8, [sp, #0x80]
    24f4: f94017e8     	ldr	x8, [sp, #0x28]
    24f8: 8b0800e7     	add	x7, x7, x8
    24fc: 5400250a     	b.ge	0x299c <bli_sgemm_full_ref+0x724>
    2500: eb09005f     	cmp	x2, x9
    2504: 910401cb     	add	x11, x14, #0x100
    2508: cb0e0048     	sub	x8, x2, x14
    250c: a9042fe9     	stp	x9, x11, [sp, #0x40]
    2510: 9a89b049     	csel	x9, x2, x9, lt
    2514: eb0b005f     	cmp	x2, x11
    2518: 9a8bb04a     	csel	x10, x2, x11, lt
    251c: 8b0c013b     	add	x27, x9, x12
    2520: 92400129     	and	x9, x9, #0x1
    2524: cb0d2156     	sub	x22, x10, x13, lsl #8
    2528: f9401fee     	ldr	x14, [sp, #0x38]
    252c: eb02017f     	cmp	x11, x2
    2530: 92400152     	and	x18, x10, #0x1
    2534: cb090362     	sub	x2, x27, x9
    2538: 52802009     	mov	w9, #0x100              // =256
    253c: f94013e4     	ldr	x4, [sp, #0x20]
    2540: aa1f03ef     	mov	x15, xzr
    2544: aa1f03f0     	mov	x16, xzr
    2548: aa1f03f1     	mov	x17, xzr
    254c: 9a89c108     	csel	x8, x8, x9, gt
    2550: cb1202c3     	sub	x3, x22, x18
    2554: 5280018a     	mov	w10, #0xc               // =12
    2558: a90533ed     	stp	x13, x12, [sp, #0x50]
    255c: f900b3e8     	str	x8, [sp, #0x160]
    2560: f90033e7     	str	x7, [sp, #0x60]
    2564: f90067e7     	str	x7, [sp, #0xc8]
    2568: a9104be2     	stp	x2, x18, [sp, #0x100]
    256c: f9007fe3     	str	x3, [sp, #0xf8]
    2570: 14000010     	b	0x25b0 <bli_sgemm_full_ref+0x338>
    2574: a94ac3f1     	ldp	x17, x16, [sp, #0xa8]
    2578: f94067e8     	ldr	x8, [sp, #0xc8]
    257c: a94913ea     	ldp	x10, x4, [sp, #0x90]
    2580: f9403fe1     	ldr	x1, [sp, #0x78]
    2584: 9100c108     	add	x8, x8, #0x30
    2588: f9405fef     	ldr	x15, [sp, #0xb8]
    258c: f94053ee     	ldr	x14, [sp, #0xa0]
    2590: 91000610     	add	x16, x16, #0x1
    2594: eb01023f     	cmp	x17, x1
    2598: f90067e8     	str	x8, [sp, #0xc8]
    259c: 9100314a     	add	x10, x10, #0xc
    25a0: d10031ef     	sub	x15, x15, #0xc
    25a4: 9100c084     	add	x4, x4, #0x30
    25a8: 9100c1ce     	add	x14, x14, #0x30
    25ac: 54fff8ca     	b.ge	0x24c4 <bli_sgemm_full_ref+0x24c>
    25b0: eb0a003f     	cmp	x1, x10
    25b4: 9100322d     	add	x13, x17, #0xc
    25b8: a90913ea     	stp	x10, x4, [sp, #0x90]
    25bc: 9a8ab02a     	csel	x10, x1, x10, lt
    25c0: eb0d003f     	cmp	x1, x13
    25c4: 9280016c     	mov	x12, #-0xc              // =-12
    25c8: 9a8db02b     	csel	x11, x1, x13, lt
    25cc: 9b0c2e1c     	madd	x28, x16, x12, x11
    25d0: 8b0f014a     	add	x10, x10, x15
    25d4: cb110029     	sub	x9, x1, x17
    25d8: eb0101bf     	cmp	x13, x1
    25dc: d37ef54c     	lsl	x12, x10, #2
    25e0: 5280018b     	mov	w11, #0xc               // =12
    25e4: a90a37ee     	stp	x14, x13, [sp, #0xa0]
    25e8: aa1f03e8     	mov	x8, xzr
    25ec: 9a8bc13a     	csel	x26, x9, x11, gt
    25f0: 910c13eb     	add	x11, sp, #0x304
    25f4: aa0e03e1     	mov	x1, x14
    25f8: d37ef74d     	lsl	x13, x26, #2
    25fc: a946e3e5     	ldp	x5, x24, [sp, #0x68]
    2600: f2400b89     	ands	x9, x28, #0x7
    2604: 8b0c016b     	add	x11, x11, x12
    2608: a90b3ff0     	stp	x16, x15, [sp, #0xb0]
    260c: a94867fe     	ldp	x30, x25, [sp, #0x80]
    2610: f90063eb     	str	x11, [sp, #0xc0]
    2614: 9a890269     	csel	x9, x19, x9, eq
    2618: 5280060b     	mov	w11, #0x30              // =48
    261c: f900afec     	str	x12, [sp, #0x158]
    2620: cb0d016b     	sub	x11, x11, x13
    2624: cb090386     	sub	x6, x28, x9
    2628: cb090147     	sub	x7, x10, x9
    262c: a9172fed     	stp	x13, x11, [sp, #0x170]
    2630: a9111be7     	stp	x7, x6, [sp, #0x110]
    2634: 1400000c     	b	0x2664 <bli_sgemm_full_ref+0x3ec>
    2638: a94e2be8     	ldp	x8, x10, [sp, #0xe0]
    263c: d1008318     	sub	x24, x24, #0x20
    2640: f94093e9     	ldr	x9, [sp, #0x120]
    2644: d10080a5     	sub	x5, x5, #0x20
    2648: 8b0a03de     	add	x30, x30, x10
    264c: 8b0a0339     	add	x25, x25, x10
    2650: eb00013f     	cmp	x9, x0
    2654: 8b080084     	add	x4, x4, x8
    2658: 8b080021     	add	x1, x1, x8
    265c: aa0903e8     	mov	x8, x9
    2660: 54fff8aa     	b.ge	0x2574 <bli_sgemm_full_ref+0x2fc>
    2664: 9100210a     	add	x10, x8, #0x8
    2668: cb080009     	sub	x9, x0, x8
    266c: eb00015f     	cmp	x10, x0
    2670: f90093ea     	str	x10, [sp, #0x120]
    2674: 9a93c137     	csel	x23, x9, x19, gt
    2678: f10002ff     	cmp	x23, #0x0
    267c: 5400058d     	b.le	0x272c <bli_sgemm_full_ref+0x4b4>
    2680: f940b3ea     	ldr	x10, [sp, #0x160]
    2684: f100055f     	cmp	x10, #0x1
    2688: 540008cb     	b.lt	0x27a0 <bli_sgemm_full_ref+0x528>
    268c: 91400feb     	add	x11, sp, #0x3, lsl #12  // =0x3000
    2690: f9406bed     	ldr	x13, [sp, #0xd0]
    2694: aa1f03ea     	mov	x10, xzr
    2698: 910c116b     	add	x11, x11, #0x304
    269c: aa1903ec     	mov	x12, x25
    26a0: aa1e03ee     	mov	x14, x30
    26a4: 14000008     	b	0x26c4 <bli_sgemm_full_ref+0x44c>
    26a8: 9100054a     	add	x10, x10, #0x1
    26ac: 8b1401ce     	add	x14, x14, x20
    26b0: 910011ad     	add	x13, x13, #0x4
    26b4: eb17015f     	cmp	x10, x23
    26b8: 9100116b     	add	x11, x11, #0x4
    26bc: 8b14018c     	add	x12, x12, x20
    26c0: 54000300     	b.eq	0x2720 <bli_sgemm_full_ref+0x4a8>
    26c4: f1000adf     	cmp	x22, #0x2
    26c8: 54000062     	b.hs	0x26d4 <bli_sgemm_full_ref+0x45c>
    26cc: aa1f03f1     	mov	x17, xzr
    26d0: 1400000c     	b	0x2700 <bli_sgemm_full_ref+0x488>
    26d4: aa0203ef     	mov	x15, x2
    26d8: aa0d03f0     	mov	x16, x13
    26dc: aa0e03f1     	mov	x17, x14
    26e0: 2d7f8620     	ldp	s0, s1, [x17, #-0x4]
    26e4: f10009ef     	subs	x15, x15, #0x2
    26e8: 91002231     	add	x17, x17, #0x8
    26ec: bc1e0200     	stur	s0, [x16, #-0x20]
    26f0: bc040601     	str	s1, [x16], #0x40
    26f4: 54ffff61     	b.ne	0x26e0 <bli_sgemm_full_ref+0x468>
    26f8: aa0303f1     	mov	x17, x3
    26fc: b4fffd72     	cbz	x18, 0x26a8 <bli_sgemm_full_ref+0x430>
    2700: 8b11156f     	add	x15, x11, x17, lsl #5
    2704: 8b110990     	add	x16, x12, x17, lsl #2
    2708: cb110371     	sub	x17, x27, x17
    270c: bc404600     	ldr	s0, [x16], #0x4
    2710: f1000631     	subs	x17, x17, #0x1
    2714: bc0205e0     	str	s0, [x15], #0x20
    2718: 54ffffa1     	b.ne	0x270c <bli_sgemm_full_ref+0x494>
    271c: 17ffffe3     	b	0x26a8 <bli_sgemm_full_ref+0x430>
    2720: f1001eff     	cmp	x23, #0x7
    2724: 540000ad     	b.le	0x2738 <bli_sgemm_full_ref+0x4c0>
    2728: 1400001e     	b	0x27a0 <bli_sgemm_full_ref+0x528>
    272c: f940b3ea     	ldr	x10, [sp, #0x160]
    2730: f100015f     	cmp	x10, #0x0
    2734: 5400036d     	b.le	0x27a0 <bli_sgemm_full_ref+0x528>
    2738: aa0503ea     	mov	x10, x5
    273c: aa1803eb     	mov	x11, x24
    2740: 14000006     	b	0x2758 <bli_sgemm_full_ref+0x4e0>
    2744: 91000529     	add	x9, x9, #0x1
    2748: 9100116b     	add	x11, x11, #0x4
    274c: 9100114a     	add	x10, x10, #0x4
    2750: f100213f     	cmp	x9, #0x8
    2754: 54000260     	b.eq	0x27a0 <bli_sgemm_full_ref+0x528>
    2758: f1000adf     	cmp	x22, #0x2
    275c: 54000062     	b.hs	0x2768 <bli_sgemm_full_ref+0x4f0>
    2760: aa1f03ed     	mov	x13, xzr
    2764: 14000009     	b	0x2788 <bli_sgemm_full_ref+0x510>
    2768: aa0203ec     	mov	x12, x2
    276c: aa0b03ed     	mov	x13, x11
    2770: f100098c     	subs	x12, x12, #0x2
    2774: b81e01bf     	stur	wzr, [x13, #-0x20]
    2778: b80405bf     	str	wzr, [x13], #0x40
    277c: 54ffffa1     	b.ne	0x2770 <bli_sgemm_full_ref+0x4f8>
    2780: aa0303ed     	mov	x13, x3
    2784: b4fffe12     	cbz	x18, 0x2744 <bli_sgemm_full_ref+0x4cc>
    2788: 8b0d154c     	add	x12, x10, x13, lsl #5
    278c: cb0d036d     	sub	x13, x27, x13
    2790: f10005ad     	subs	x13, x13, #0x1
    2794: b802059f     	str	wzr, [x12], #0x20
    2798: 54ffffc1     	b.ne	0x2790 <bli_sgemm_full_ref+0x518>
    279c: 17ffffea     	b	0x2744 <bli_sgemm_full_ref+0x4cc>
    27a0: a912e7fe     	stp	x30, x25, [sp, #0x128]
    27a4: a91397f8     	stp	x24, x5, [sp, #0x138]
    27a8: a91487e4     	stp	x4, x1, [sp, #0x148]
    27ac: b40009a8     	cbz	x8, 0x28e0 <bli_sgemm_full_ref+0x668>
    27b0: 91400fe4     	add	x4, sp, #0x3, lsl #12   // =0x3000
    27b4: f940b3e2     	ldr	x2, [sp, #0x160]
    27b8: d10033a3     	sub	x3, x29, #0xc
    27bc: 910c1084     	add	x4, x4, #0x304
    27c0: 910c13e5     	add	x5, sp, #0x304
    27c4: 910603e6     	add	x6, sp, #0x180
    27c8: 910613e7     	add	x7, sp, #0x184
    27cc: 52800113     	mov	w19, #0x8               // =8
    27d0: aa1703e0     	mov	x0, x23
    27d4: aa1a03e1     	mov	x1, x26
    27d8: 52800028     	mov	w8, #0x1                // =1
    27dc: a9004fe8     	stp	x8, x19, [sp]
    27e0: 94000000     	bl	0x27e0 <bli_sgemm_full_ref+0x568>
    27e4: a94f0fe0     	ldp	x0, x3, [sp, #0xf0]
    27e8: f10006ff     	cmp	x23, #0x1
    27ec: a9504be2     	ldp	x2, x18, [sp, #0x100]
    27f0: a95487e4     	ldp	x4, x1, [sp, #0x148]
    27f4: a95397f8     	ldp	x24, x5, [sp, #0x138]
    27f8: a9511be7     	ldp	x7, x6, [sp, #0x110]
    27fc: a952e7fe     	ldp	x30, x25, [sp, #0x128]
    2800: 54fff1cb     	b.lt	0x2638 <bli_sgemm_full_ref+0x3c0>
    2804: f100075f     	cmp	x26, #0x1
    2808: 54fff18b     	b.lt	0x2638 <bli_sgemm_full_ref+0x3c0>
    280c: f9406fec     	ldr	x12, [sp, #0xd8]
    2810: aa1f03e8     	mov	x8, xzr
    2814: 910613e9     	add	x9, sp, #0x184
    2818: aa0103ea     	mov	x10, x1
    281c: aa0403eb     	mov	x11, x4
    2820: f100279f     	cmp	x28, #0x9
    2824: 54000062     	b.hs	0x2830 <bli_sgemm_full_ref+0x5b8>
    2828: aa1f03ed     	mov	x13, xzr
    282c: 1400001d     	b	0x28a0 <bli_sgemm_full_ref+0x628>
    2830: aa0703ed     	mov	x13, x7
    2834: aa0b03ee     	mov	x14, x11
    2838: aa0c03ef     	mov	x15, x12
    283c: 3cde01e0     	ldur	q0, [x15, #-0x20]
    2840: 3cdc01e1     	ldur	q1, [x15, #-0x40]
    2844: f10021ad     	subs	x13, x13, #0x8
    2848: 3dc019e2     	ldr	q2, [x15, #0x60]
    284c: 3dc011e3     	ldr	q3, [x15, #0x40]
    2850: 3cda01e4     	ldur	q4, [x15, #-0x60]
    2854: 4e803820     	zip1	v0.4s, v1.4s, v0.4s
    2858: 3cd801e5     	ldur	q5, [x15, #-0x80]
    285c: 3dc009e6     	ldr	q6, [x15, #0x20]
    2860: 4e823862     	zip1	v2.4s, v3.4s, v2.4s
    2864: 3dc001e7     	ldr	q7, [x15]
    2868: 910401ef     	add	x15, x15, #0x100
    286c: 4e8438a4     	zip1	v4.4s, v5.4s, v4.4s
    2870: 6e004020     	ext	v0.16b, v1.16b, v0.16b, #0x8
    2874: 4e8638e1     	zip1	v1.4s, v7.4s, v6.4s
    2878: 6e024062     	ext	v2.16b, v3.16b, v2.16b, #0x8
    287c: 6e184404     	mov	v4.d[1], v0.d[1]
    2880: 6e184441     	mov	v1.d[1], v2.d[1]
    2884: ad7f89c0     	ldp	q0, q2, [x14, #-0x10]
    2888: 4e24d400     	fadd	v0.4s, v0.4s, v4.4s
    288c: 4e21d441     	fadd	v1.4s, v2.4s, v1.4s
    2890: ad3f85c0     	stp	q0, q1, [x14, #-0x10]
    2894: 910081ce     	add	x14, x14, #0x20
    2898: 54fffd21     	b.ne	0x283c <bli_sgemm_full_ref+0x5c4>
    289c: aa0603ed     	mov	x13, x6
    28a0: 8b0d152e     	add	x14, x9, x13, lsl #5
    28a4: bc4205c0     	ldr	s0, [x14], #0x20
    28a8: bc6d7941     	ldr	s1, [x10, x13, lsl #2]
    28ac: 1e202820     	fadd	s0, s1, s0
    28b0: bc2d7940     	str	s0, [x10, x13, lsl #2]
    28b4: 910005ad     	add	x13, x13, #0x1
    28b8: eb1a01bf     	cmp	x13, x26
    28bc: 54ffff4b     	b.lt	0x28a4 <bli_sgemm_full_ref+0x62c>
    28c0: 91000508     	add	x8, x8, #0x1
    28c4: 9100118c     	add	x12, x12, #0x4
    28c8: 8b15016b     	add	x11, x11, x21
    28cc: eb17011f     	cmp	x8, x23
    28d0: 91001129     	add	x9, x9, #0x4
    28d4: 8b15014a     	add	x10, x10, x21
    28d8: 54fffa4b     	b.lt	0x2820 <bli_sgemm_full_ref+0x5a8>
    28dc: 17ffff57     	b	0x2638 <bli_sgemm_full_ref+0x3c0>
    28e0: f940b3e8     	ldr	x8, [sp, #0x160]
    28e4: f100051f     	cmp	x8, #0x1
    28e8: 54fff64b     	b.lt	0x27b0 <bli_sgemm_full_ref+0x538>
    28ec: f100035f     	cmp	x26, #0x0
    28f0: 540002ad     	b.le	0x2944 <bli_sgemm_full_ref+0x6cc>
    28f4: 910c13f3     	add	x19, sp, #0x304
    28f8: f100335f     	cmp	x26, #0xc
    28fc: 54000382     	b.hs	0x296c <bli_sgemm_full_ref+0x6f4>
    2900: f94067f8     	ldr	x24, [sp, #0xc8]
    2904: aa1b03f9     	mov	x25, x27
    2908: f940bbe2     	ldr	x2, [sp, #0x170]
    290c: aa1303e0     	mov	x0, x19
    2910: aa1803e1     	mov	x1, x24
    2914: 94000000     	bl	0x2914 <bli_sgemm_full_ref+0x69c>
    2918: f940afe8     	ldr	x8, [sp, #0x158]
    291c: f940bfe2     	ldr	x2, [sp, #0x178]
    2920: 2a1f03e1     	mov	w1, wzr
    2924: 8b080260     	add	x0, x19, x8
    2928: 94000000     	bl	0x2928 <bli_sgemm_full_ref+0x6b0>
    292c: f940b7e8     	ldr	x8, [sp, #0x168]
    2930: f1000739     	subs	x25, x25, #0x1
    2934: 9100c273     	add	x19, x19, #0x30
    2938: 8b080318     	add	x24, x24, x8
    293c: 54fffe61     	b.ne	0x2908 <bli_sgemm_full_ref+0x690>
    2940: 17ffff9c     	b	0x27b0 <bli_sgemm_full_ref+0x538>
    2944: f94063f3     	ldr	x19, [sp, #0xc0]
    2948: aa1b03f8     	mov	x24, x27
    294c: f940bfe2     	ldr	x2, [sp, #0x178]
    2950: aa1303e0     	mov	x0, x19
    2954: 2a1f03e1     	mov	w1, wzr
    2958: 94000000     	bl	0x2958 <bli_sgemm_full_ref+0x6e0>
    295c: f1000718     	subs	x24, x24, #0x1
    2960: 9100c273     	add	x19, x19, #0x30
    2964: 54ffff41     	b.ne	0x294c <bli_sgemm_full_ref+0x6d4>
    2968: 17ffff92     	b	0x27b0 <bli_sgemm_full_ref+0x538>
    296c: f94067f8     	ldr	x24, [sp, #0xc8]
    2970: aa1b03f9     	mov	x25, x27
    2974: f940bbe2     	ldr	x2, [sp, #0x170]
    2978: aa1303e0     	mov	x0, x19
    297c: aa1803e1     	mov	x1, x24
    2980: 94000000     	bl	0x2980 <bli_sgemm_full_ref+0x708>
    2984: f940b7e8     	ldr	x8, [sp, #0x168]
    2988: f1000739     	subs	x25, x25, #0x1
    298c: 9100c273     	add	x19, x19, #0x30
    2990: 8b080318     	add	x24, x24, x8
    2994: 54ffff01     	b.ne	0x2974 <bli_sgemm_full_ref+0x6fc>
    2998: 17ffff86     	b	0x27b0 <bli_sgemm_full_ref+0x538>
    299c: 914017ff     	add	sp, sp, #0x5, lsl #12   // =0x5000
    29a0: 910c43ff     	add	sp, sp, #0x310
    29a4: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    29a8: a94457f6     	ldp	x22, x21, [sp, #0x40]
    29ac: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    29b0: a94267fa     	ldp	x26, x25, [sp, #0x20]
    29b4: a9416ffc     	ldp	x28, x27, [sp, #0x10]
    29b8: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    29bc: d65f03c0     	ret
