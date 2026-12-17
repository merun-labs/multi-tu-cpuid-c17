
tu1_portable.o: formato do arquivo elf64-x86-64


Desmontagem da seção .text:

0000000000000000 <cpu_has_avx2_safe>:
   0:	f3 0f 1e fa          	endbr64
   4:	53                   	push   rbx
   5:	31 c0                	xor    eax,eax
   7:	0f a2                	cpuid
   9:	45 31 c0             	xor    r8d,r8d
   c:	85 c0                	test   eax,eax
   e:	74 2f                	je     3f <cpu_has_avx2_safe+0x3f>
  10:	31 c0                	xor    eax,eax
  12:	0f a2                	cpuid
  14:	41 89 d9             	mov    r9d,ebx
  17:	89 cf                	mov    edi,ecx
  19:	83 f8 06             	cmp    eax,0x6
  1c:	76 21                	jbe    3f <cpu_has_avx2_safe+0x3f>
  1e:	31 c0                	xor    eax,eax
  20:	0f a2                	cpuid
  22:	85 c0                	test   eax,eax
  24:	74 0c                	je     32 <cpu_has_avx2_safe+0x32>
  26:	b8 01 00 00 00       	mov    eax,0x1
  2b:	0f a2                	cpuid
  2d:	41 89 d9             	mov    r9d,ebx
  30:	89 cf                	mov    edi,ecx
  32:	f7 d7                	not    edi
  34:	45 31 c0             	xor    r8d,r8d
  37:	81 e7 00 00 00 18    	and    edi,0x18000000
  3d:	74 09                	je     48 <cpu_has_avx2_safe+0x48>
  3f:	44 89 c0             	mov    eax,r8d
  42:	5b                   	pop    rbx
  43:	c3                   	ret
  44:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  48:	44 89 c1             	mov    ecx,r8d
  4b:	0f 01 d0             	xgetbv
  4e:	f7 d0                	not    eax
  50:	a8 06                	test   al,0x6
  52:	75 eb                	jne    3f <cpu_has_avx2_safe+0x3f>
  54:	44 89 c0             	mov    eax,r8d
  57:	0f a2                	cpuid
  59:	83 f8 06             	cmp    eax,0x6
  5c:	76 0d                	jbe    6b <cpu_has_avx2_safe+0x6b>
  5e:	b8 07 00 00 00       	mov    eax,0x7
  63:	44 89 c1             	mov    ecx,r8d
  66:	0f a2                	cpuid
  68:	41 89 d9             	mov    r9d,ebx
  6b:	44 89 cf             	mov    edi,r9d
  6e:	c1 ef 05             	shr    edi,0x5
  71:	83 e7 01             	and    edi,0x1
  74:	41 89 f8             	mov    r8d,edi
  77:	eb c6                	jmp    3f <cpu_has_avx2_safe+0x3f>
  79:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000000080 <sad_u8_scalar_tu1>:
  80:	f3 0f 1e fa          	endbr64
  84:	49 89 f0             	mov    r8,rsi
  87:	49 89 d1             	mov    r9,rdx
  8a:	48 85 d2             	test   rdx,rdx
  8d:	0f 84 75 01 00 00    	je     208 <sad_u8_scalar_tu1+0x188>
  93:	48 8d 42 ff          	lea    rax,[rdx-0x1]
  97:	48 83 f8 0e          	cmp    rax,0xe
  9b:	0f 86 6d 01 00 00    	jbe    20e <sad_u8_scalar_tu1+0x18e>
  a1:	48 83 e2 f0          	and    rdx,0xfffffffffffffff0
  a5:	66 0f ef e4          	pxor   xmm4,xmm4
  a9:	66 0f ef ed          	pxor   xmm5,xmm5
  ad:	31 c0                	xor    eax,eax
  af:	66 0f ef db          	pxor   xmm3,xmm3
  b3:	66 90                	xchg   ax,ax
  b5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  bc:	00 00 00 00 
  c0:	f3 0f 6f 34 07       	movdqu xmm6,XMMWORD PTR [rdi+rax*1]
  c5:	f3 41 0f 6f 04 00    	movdqu xmm0,XMMWORD PTR [r8+rax*1]
  cb:	48 83 c0 10          	add    rax,0x10
  cf:	66 0f 6f ce          	movdqa xmm1,xmm6
  d3:	66 0f 6f d0          	movdqa xmm2,xmm0
  d7:	66 0f 68 f5          	punpckhbw xmm6,xmm5
  db:	66 0f 60 d5          	punpcklbw xmm2,xmm5
  df:	66 0f 60 cd          	punpcklbw xmm1,xmm5
  e3:	66 0f 68 c5          	punpckhbw xmm0,xmm5
  e7:	66 0f f9 ca          	psubw  xmm1,xmm2
  eb:	66 0f f9 f0          	psubw  xmm6,xmm0
  ef:	66 0f 6f f9          	movdqa xmm7,xmm1
  f3:	66 0f 6f c1          	movdqa xmm0,xmm1
  f7:	66 0f 6f d1          	movdqa xmm2,xmm1
  fb:	66 0f 71 e7 0f       	psraw  xmm7,0xf
 100:	66 0f 6f ce          	movdqa xmm1,xmm6
 104:	66 0f 61 c7          	punpcklwd xmm0,xmm7
 108:	66 0f 69 d7          	punpckhwd xmm2,xmm7
 10c:	66 0f 6f fe          	movdqa xmm7,xmm6
 110:	66 0f 71 e7 0f       	psraw  xmm7,0xf
 115:	66 44 0f 6f d0       	movdqa xmm10,xmm0
 11a:	66 44 0f 6f ca       	movdqa xmm9,xmm2
 11f:	66 0f 69 f7          	punpckhwd xmm6,xmm7
 123:	66 41 0f 72 e2 1f    	psrad  xmm10,0x1f
 129:	66 0f 61 cf          	punpcklwd xmm1,xmm7
 12d:	66 0f 6f fe          	movdqa xmm7,xmm6
 131:	66 41 0f ef c2       	pxor   xmm0,xmm10
 136:	66 44 0f 6f c1       	movdqa xmm8,xmm1
 13b:	66 0f 72 e7 1f       	psrad  xmm7,0x1f
 140:	66 41 0f fa c2       	psubd  xmm0,xmm10
 145:	66 41 0f 72 e0 1f    	psrad  xmm8,0x1f
 14b:	66 41 0f 72 e1 1f    	psrad  xmm9,0x1f
 151:	66 0f ef f7          	pxor   xmm6,xmm7
 155:	66 0f fa f7          	psubd  xmm6,xmm7
 159:	66 0f 6f f8          	movdqa xmm7,xmm0
 15d:	66 0f 6a c3          	punpckhdq xmm0,xmm3
 161:	66 0f 62 fb          	punpckldq xmm7,xmm3
 165:	66 41 0f ef c8       	pxor   xmm1,xmm8
 16a:	66 41 0f ef d1       	pxor   xmm2,xmm9
 16f:	66 0f d4 c7          	paddq  xmm0,xmm7
 173:	66 0f 6f fe          	movdqa xmm7,xmm6
 177:	66 41 0f fa c8       	psubd  xmm1,xmm8
 17c:	66 0f 62 fb          	punpckldq xmm7,xmm3
 180:	66 41 0f fa d1       	psubd  xmm2,xmm9
 185:	66 0f 6a f3          	punpckhdq xmm6,xmm3
 189:	66 0f d4 c7          	paddq  xmm0,xmm7
 18d:	66 0f 6f f9          	movdqa xmm7,xmm1
 191:	66 0f 6a cb          	punpckhdq xmm1,xmm3
 195:	66 0f 62 fb          	punpckldq xmm7,xmm3
 199:	66 0f d4 cf          	paddq  xmm1,xmm7
 19d:	66 0f d4 c1          	paddq  xmm0,xmm1
 1a1:	66 0f 6f ca          	movdqa xmm1,xmm2
 1a5:	66 0f 6a d3          	punpckhdq xmm2,xmm3
 1a9:	66 0f 62 cb          	punpckldq xmm1,xmm3
 1ad:	66 0f d4 d1          	paddq  xmm2,xmm1
 1b1:	66 0f d4 d6          	paddq  xmm2,xmm6
 1b5:	66 0f d4 c2          	paddq  xmm0,xmm2
 1b9:	66 0f d4 e0          	paddq  xmm4,xmm0
 1bd:	48 39 c2             	cmp    rdx,rax
 1c0:	0f 85 fa fe ff ff    	jne    c0 <sad_u8_scalar_tu1+0x40>
 1c6:	66 0f 6f c4          	movdqa xmm0,xmm4
 1ca:	66 0f 73 d8 08       	psrldq xmm0,0x8
 1cf:	66 0f d4 e0          	paddq  xmm4,xmm0
 1d3:	66 48 0f 7e e1       	movq   rcx,xmm4
 1d8:	49 39 d1             	cmp    r9,rdx
 1db:	74 23                	je     200 <sad_u8_scalar_tu1+0x180>
 1dd:	0f 1f 00             	nop    DWORD PTR [rax]
 1e0:	41 0f b6 34 10       	movzx  esi,BYTE PTR [r8+rdx*1]
 1e5:	0f b6 04 17          	movzx  eax,BYTE PTR [rdi+rdx*1]
 1e9:	48 83 c2 01          	add    rdx,0x1
 1ed:	29 f0                	sub    eax,esi
 1ef:	89 c6                	mov    esi,eax
 1f1:	c1 fe 1f             	sar    esi,0x1f
 1f4:	31 f0                	xor    eax,esi
 1f6:	29 f0                	sub    eax,esi
 1f8:	48 01 c1             	add    rcx,rax
 1fb:	4c 39 ca             	cmp    rdx,r9
 1fe:	72 e0                	jb     1e0 <sad_u8_scalar_tu1+0x160>
 200:	48 89 c8             	mov    rax,rcx
 203:	c3                   	ret
 204:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
 208:	31 c9                	xor    ecx,ecx
 20a:	48 89 c8             	mov    rax,rcx
 20d:	c3                   	ret
 20e:	31 d2                	xor    edx,edx
 210:	31 c9                	xor    ecx,ecx
 212:	eb cc                	jmp    1e0 <sad_u8_scalar_tu1+0x160>
 214:	90                   	nop
 215:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
 21c:	00 00 00 00 

0000000000000220 <sad_u8_dispatch_safe>:
 220:	f3 0f 1e fa          	endbr64
 224:	85 c9                	test   ecx,ecx
 226:	74 08                	je     230 <sad_u8_dispatch_safe+0x10>
 228:	e9 53 fe ff ff       	jmp    80 <sad_u8_scalar_tu1>
 22d:	0f 1f 00             	nop    DWORD PTR [rax]
 230:	48 83 ec 18          	sub    rsp,0x18
 234:	48 89 54 24 08       	mov    QWORD PTR [rsp+0x8],rdx
 239:	48 89 3c 24          	mov    QWORD PTR [rsp],rdi
 23d:	e8 00 00 00 00       	call   242 <sad_u8_dispatch_safe+0x22>
 242:	48 8b 3c 24          	mov    rdi,QWORD PTR [rsp]
 246:	48 8b 54 24 08       	mov    rdx,QWORD PTR [rsp+0x8]
 24b:	85 c0                	test   eax,eax
 24d:	75 11                	jne    260 <sad_u8_dispatch_safe+0x40>
 24f:	48 83 c4 18          	add    rsp,0x18
 253:	e9 28 fe ff ff       	jmp    80 <sad_u8_scalar_tu1>
 258:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
 25f:	00 
 260:	48 83 c4 18          	add    rsp,0x18
 264:	e9 00 00 00 00       	jmp    269 <sad_u8_dispatch_safe+0x49>
 269:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000000270 <sad_u8_dispatch_cached>:
 270:	f3 0f 1e fa          	endbr64
 274:	8b 05 00 00 00 00    	mov    eax,DWORD PTR [rip+0x0]        # 27a <sad_u8_dispatch_cached+0xa>
 27a:	85 c0                	test   eax,eax
 27c:	78 1a                	js     298 <sad_u8_dispatch_cached+0x28>
 27e:	85 c0                	test   eax,eax
 280:	75 0e                	jne    290 <sad_u8_dispatch_cached+0x20>
 282:	e9 f9 fd ff ff       	jmp    80 <sad_u8_scalar_tu1>
 287:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
 28e:	00 00 
 290:	e9 00 00 00 00       	jmp    295 <sad_u8_dispatch_cached+0x25>
 295:	0f 1f 00             	nop    DWORD PTR [rax]
 298:	48 83 ec 18          	sub    rsp,0x18
 29c:	48 89 54 24 08       	mov    QWORD PTR [rsp+0x8],rdx
 2a1:	48 89 3c 24          	mov    QWORD PTR [rsp],rdi
 2a5:	e8 00 00 00 00       	call   2aa <sad_u8_dispatch_cached+0x3a>
 2aa:	48 8b 54 24 08       	mov    rdx,QWORD PTR [rsp+0x8]
 2af:	48 8b 3c 24          	mov    rdi,QWORD PTR [rsp]
 2b3:	89 05 00 00 00 00    	mov    DWORD PTR [rip+0x0],eax        # 2b9 <sad_u8_dispatch_cached+0x49>
 2b9:	85 c0                	test   eax,eax
 2bb:	75 13                	jne    2d0 <sad_u8_dispatch_cached+0x60>
 2bd:	48 83 c4 18          	add    rsp,0x18
 2c1:	e9 ba fd ff ff       	jmp    80 <sad_u8_scalar_tu1>
 2c6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
 2cd:	00 00 00 
 2d0:	48 83 c4 18          	add    rsp,0x18
 2d4:	e9 00 00 00 00       	jmp    2d9 <sad_u8_dispatch_cached+0x69>
