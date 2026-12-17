
tu2_avx2.o: formato do arquivo elf64-x86-64


Desmontagem da seção .text:

0000000000000000 <sad_u8_avx2_tu2>:
   0:	f3 0f 1e fa          	endbr64
   4:	49 89 f8             	mov    r8,rdi
   7:	49 89 f1             	mov    r9,rsi
   a:	48 89 d7             	mov    rdi,rdx
   d:	48 83 fa 1f          	cmp    rdx,0x1f
  11:	0f 86 91 01 00 00    	jbe    1a8 <sad_u8_avx2_tu2+0x1a8>
  17:	b8 20 00 00 00       	mov    eax,0x20
  1c:	c5 f1 ef c9          	vpxor  xmm1,xmm1,xmm1
  20:	c4 c1 7e 6f 44 01 e0 	vmovdqu ymm0,YMMWORD PTR [r9+rax*1-0x20]
  27:	c4 c1 7d f6 44 00 e0 	vpsadbw ymm0,ymm0,YMMWORD PTR [r8+rax*1-0x20]
  2e:	48 89 c2             	mov    rdx,rax
  31:	48 8d 40 20          	lea    rax,[rax+0x20]
  35:	c5 fd d4 c9          	vpaddq ymm1,ymm0,ymm1
  39:	48 39 c7             	cmp    rdi,rax
  3c:	73 e2                	jae    20 <sad_u8_avx2_tu2+0x20>
  3e:	c4 e3 7d 39 c8 01    	vextracti128 xmm0,ymm1,0x1
  44:	c5 f9 d4 c1          	vpaddq xmm0,xmm0,xmm1
  48:	c5 f1 73 d8 08       	vpsrldq xmm1,xmm0,0x8
  4d:	c5 f9 d4 c1          	vpaddq xmm0,xmm0,xmm1
  51:	c4 e1 f9 7e c1       	vmovq  rcx,xmm0
  56:	c5 f8 77             	vzeroupper
  59:	48 39 fa             	cmp    rdx,rdi
  5c:	0f 83 3f 01 00 00    	jae    1a1 <sad_u8_avx2_tu2+0x1a1>
  62:	48 89 fe             	mov    rsi,rdi
  65:	48 29 d6             	sub    rsi,rdx
  68:	48 8d 46 ff          	lea    rax,[rsi-0x1]
  6c:	48 83 f8 0e          	cmp    rax,0xe
  70:	0f 86 0a 01 00 00    	jbe    180 <sad_u8_avx2_tu2+0x180>
  76:	c4 c1 7a 6f 04 10    	vmovdqu xmm0,XMMWORD PTR [r8+rdx*1]
  7c:	c4 c1 7a 6f 14 11    	vmovdqu xmm2,XMMWORD PTR [r9+rdx*1]
  82:	c4 e2 79 30 c8       	vpmovzxbw xmm1,xmm0
  87:	c5 f9 73 d8 08       	vpsrldq xmm0,xmm0,0x8
  8c:	c4 e2 79 30 da       	vpmovzxbw xmm3,xmm2
  91:	c5 e9 73 da 08       	vpsrldq xmm2,xmm2,0x8
  96:	c5 f1 f9 cb          	vpsubw xmm1,xmm1,xmm3
  9a:	c4 e2 79 30 c0       	vpmovzxbw xmm0,xmm0
  9f:	c4 e2 79 30 d2       	vpmovzxbw xmm2,xmm2
  a4:	c5 f9 f9 c2          	vpsubw xmm0,xmm0,xmm2
  a8:	c4 e2 79 23 d1       	vpmovsxwd xmm2,xmm1
  ad:	c5 f1 73 d9 08       	vpsrldq xmm1,xmm1,0x8
  b2:	c5 c1 72 e2 1f       	vpsrad xmm7,xmm2,0x1f
  b7:	c4 e2 79 23 e8       	vpmovsxwd xmm5,xmm0
  bc:	c4 e2 79 23 c9       	vpmovsxwd xmm1,xmm1
  c1:	c5 f9 73 d8 08       	vpsrldq xmm0,xmm0,0x8
  c6:	c5 c1 ef d2          	vpxor  xmm2,xmm7,xmm2
  ca:	c5 e1 72 e1 1f       	vpsrad xmm3,xmm1,0x1f
  cf:	c4 e2 79 23 c0       	vpmovsxwd xmm0,xmm0
  d4:	c5 e9 fa d7          	vpsubd xmm2,xmm2,xmm7
  d8:	c5 c9 72 e5 1f       	vpsrad xmm6,xmm5,0x1f
  dd:	c5 d9 72 e0 1f       	vpsrad xmm4,xmm0,0x1f
  e2:	c5 e1 ef c9          	vpxor  xmm1,xmm3,xmm1
  e6:	c5 f1 fa db          	vpsubd xmm3,xmm1,xmm3
  ea:	c5 c9 ef ed          	vpxor  xmm5,xmm6,xmm5
  ee:	c4 e2 79 35 ca       	vpmovzxdq xmm1,xmm2
  f3:	c5 e9 73 da 08       	vpsrldq xmm2,xmm2,0x8
  f8:	c5 d1 fa ee          	vpsubd xmm5,xmm5,xmm6
  fc:	c5 d9 ef c0          	vpxor  xmm0,xmm4,xmm0
 100:	c4 e2 79 35 d2       	vpmovzxdq xmm2,xmm2
 105:	c5 f9 fa c4          	vpsubd xmm0,xmm0,xmm4
 109:	c5 f1 d4 ca          	vpaddq xmm1,xmm1,xmm2
 10d:	c5 d9 73 db 08       	vpsrldq xmm4,xmm3,0x8
 112:	c4 e2 79 35 d5       	vpmovzxdq xmm2,xmm5
 117:	c5 f1 d4 ca          	vpaddq xmm1,xmm1,xmm2
 11b:	c4 e2 79 35 d0       	vpmovzxdq xmm2,xmm0
 120:	c4 e2 79 35 e4       	vpmovzxdq xmm4,xmm4
 125:	c5 f1 d4 ca          	vpaddq xmm1,xmm1,xmm2
 129:	c5 f9 73 d8 08       	vpsrldq xmm0,xmm0,0x8
 12e:	c4 e2 79 35 d3       	vpmovzxdq xmm2,xmm3
 133:	c5 e1 73 dd 08       	vpsrldq xmm3,xmm5,0x8
 138:	c5 e9 d4 d4          	vpaddq xmm2,xmm2,xmm4
 13c:	c4 e2 79 35 c0       	vpmovzxdq xmm0,xmm0
 141:	c4 e2 79 35 db       	vpmovzxdq xmm3,xmm3
 146:	c5 e9 d4 d3          	vpaddq xmm2,xmm2,xmm3
 14a:	c5 e9 d4 c0          	vpaddq xmm0,xmm2,xmm0
 14e:	c5 f1 d4 c0          	vpaddq xmm0,xmm1,xmm0
 152:	c5 f1 73 d8 08       	vpsrldq xmm1,xmm0,0x8
 157:	c5 f9 d4 c1          	vpaddq xmm0,xmm0,xmm1
 15b:	c4 e1 f9 7e c0       	vmovq  rax,xmm0
 160:	48 01 c1             	add    rcx,rax
 163:	40 f6 c6 0f          	test   sil,0xf
 167:	74 38                	je     1a1 <sad_u8_avx2_tu2+0x1a1>
 169:	48 83 e6 f0          	and    rsi,0xfffffffffffffff0
 16d:	48 01 f2             	add    rdx,rsi
 170:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
 175:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
 17c:	00 00 00 00 
 180:	41 0f b6 34 11       	movzx  esi,BYTE PTR [r9+rdx*1]
 185:	41 0f b6 04 10       	movzx  eax,BYTE PTR [r8+rdx*1]
 18a:	48 83 c2 01          	add    rdx,0x1
 18e:	29 f0                	sub    eax,esi
 190:	89 c6                	mov    esi,eax
 192:	c1 fe 1f             	sar    esi,0x1f
 195:	31 f0                	xor    eax,esi
 197:	29 f0                	sub    eax,esi
 199:	48 01 c1             	add    rcx,rax
 19c:	48 39 fa             	cmp    rdx,rdi
 19f:	72 df                	jb     180 <sad_u8_avx2_tu2+0x180>
 1a1:	48 89 c8             	mov    rax,rcx
 1a4:	c3                   	ret
 1a5:	0f 1f 00             	nop    DWORD PTR [rax]
 1a8:	31 c9                	xor    ecx,ecx
 1aa:	31 d2                	xor    edx,edx
 1ac:	e9 a8 fe ff ff       	jmp    59 <sad_u8_avx2_tu2+0x59>
 1b1:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
 1b5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
 1bc:	00 00 00 00 

00000000000001c0 <sad_u8_tainted_single_tu_fallback>:
 1c0:	f3 0f 1e fa          	endbr64
 1c4:	49 89 f0             	mov    r8,rsi
 1c7:	49 89 d1             	mov    r9,rdx
 1ca:	85 c9                	test   ecx,ecx
 1cc:	0f 85 76 01 00 00    	jne    348 <sad_u8_tainted_single_tu_fallback+0x188>
 1d2:	31 f6                	xor    esi,esi
 1d4:	48 85 d2             	test   rdx,rdx
 1d7:	0f 84 63 01 00 00    	je     340 <sad_u8_tainted_single_tu_fallback+0x180>
 1dd:	48 8d 42 ff          	lea    rax,[rdx-0x1]
 1e1:	48 83 f8 1e          	cmp    rax,0x1e
 1e5:	0f 86 62 01 00 00    	jbe    34d <sad_u8_tainted_single_tu_fallback+0x18d>
 1eb:	48 83 e2 e0          	and    rdx,0xffffffffffffffe0
 1ef:	31 c0                	xor    eax,eax
 1f1:	c5 d9 ef e4          	vpxor  xmm4,xmm4,xmm4
 1f5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
 1fc:	00 00 00 00 
 200:	c5 fe 6f 04 07       	vmovdqu ymm0,YMMWORD PTR [rdi+rax*1]
 205:	c4 c1 7e 6f 14 00    	vmovdqu ymm2,YMMWORD PTR [r8+rax*1]
 20b:	48 83 c0 20          	add    rax,0x20
 20f:	c4 e2 7d 30 da       	vpmovzxbw ymm3,xmm2
 214:	c4 e2 7d 30 c8       	vpmovzxbw ymm1,xmm0
 219:	c4 e3 7d 39 d2 01    	vextracti128 xmm2,ymm2,0x1
 21f:	c4 e3 7d 39 c0 01    	vextracti128 xmm0,ymm0,0x1
 225:	c4 e2 7d 30 d2       	vpmovzxbw ymm2,xmm2
 22a:	c5 f5 f9 cb          	vpsubw ymm1,ymm1,ymm3
 22e:	c4 e2 7d 30 c0       	vpmovzxbw ymm0,xmm0
 233:	c4 e2 7d 23 d9       	vpmovsxwd ymm3,xmm1
 238:	c4 e3 7d 39 c9 01    	vextracti128 xmm1,ymm1,0x1
 23e:	c5 fd f9 c2          	vpsubw ymm0,ymm0,ymm2
 242:	c5 bd 72 e3 1f       	vpsrad ymm8,ymm3,0x1f
 247:	c4 e2 7d 23 c9       	vpmovsxwd ymm1,xmm1
 24c:	c4 e2 7d 23 d0       	vpmovsxwd ymm2,xmm0
 251:	c4 e3 7d 39 c0 01    	vextracti128 xmm0,ymm0,0x1
 257:	c4 c1 65 ef d8       	vpxor  ymm3,ymm3,ymm8
 25c:	c4 e2 7d 23 c0       	vpmovsxwd ymm0,xmm0
 261:	c5 cd 72 e2 1f       	vpsrad ymm6,ymm2,0x1f
 266:	c4 c1 65 fa d8       	vpsubd ymm3,ymm3,ymm8
 26b:	c5 d5 72 e0 1f       	vpsrad ymm5,ymm0,0x1f
 270:	c5 c5 72 e1 1f       	vpsrad ymm7,ymm1,0x1f
 275:	c5 ed ef d6          	vpxor  ymm2,ymm2,ymm6
 279:	c5 fd ef c5          	vpxor  ymm0,ymm0,ymm5
 27d:	c5 ed fa d6          	vpsubd ymm2,ymm2,ymm6
 281:	c5 f5 ef cf          	vpxor  ymm1,ymm1,ymm7
 285:	c5 fd fa c5          	vpsubd ymm0,ymm0,ymm5
 289:	c4 e2 7d 35 eb       	vpmovzxdq ymm5,xmm3
 28e:	c4 e3 7d 39 db 01    	vextracti128 xmm3,ymm3,0x1
 294:	c4 e2 7d 35 db       	vpmovzxdq ymm3,xmm3
 299:	c5 f5 fa cf          	vpsubd ymm1,ymm1,ymm7
 29d:	c5 d5 d4 db          	vpaddq ymm3,ymm5,ymm3
 2a1:	c4 e2 7d 35 e8       	vpmovzxdq ymm5,xmm0
 2a6:	c4 e3 7d 39 c0 01    	vextracti128 xmm0,ymm0,0x1
 2ac:	c5 e5 d4 dd          	vpaddq ymm3,ymm3,ymm5
 2b0:	c4 e2 7d 35 ea       	vpmovzxdq ymm5,xmm2
 2b5:	c4 e3 7d 39 d2 01    	vextracti128 xmm2,ymm2,0x1
 2bb:	c4 e2 7d 35 d2       	vpmovzxdq ymm2,xmm2
 2c0:	c4 e2 7d 35 c0       	vpmovzxdq ymm0,xmm0
 2c5:	c5 d5 d4 d2          	vpaddq ymm2,ymm5,ymm2
 2c9:	c5 e5 d4 d2          	vpaddq ymm2,ymm3,ymm2
 2cd:	c4 e2 7d 35 d9       	vpmovzxdq ymm3,xmm1
 2d2:	c4 e3 7d 39 c9 01    	vextracti128 xmm1,ymm1,0x1
 2d8:	c4 e2 7d 35 c9       	vpmovzxdq ymm1,xmm1
 2dd:	c5 e5 d4 c9          	vpaddq ymm1,ymm3,ymm1
 2e1:	c5 f5 d4 c0          	vpaddq ymm0,ymm1,ymm0
 2e5:	c5 ed d4 c0          	vpaddq ymm0,ymm2,ymm0
 2e9:	c5 dd d4 e0          	vpaddq ymm4,ymm4,ymm0
 2ed:	48 39 c2             	cmp    rdx,rax
 2f0:	0f 85 0a ff ff ff    	jne    200 <sad_u8_tainted_single_tu_fallback+0x40>
 2f6:	c4 e3 7d 39 e0 01    	vextracti128 xmm0,ymm4,0x1
 2fc:	c5 f9 d4 c4          	vpaddq xmm0,xmm0,xmm4
 300:	c5 f1 73 d8 08       	vpsrldq xmm1,xmm0,0x8
 305:	c5 f9 d4 c1          	vpaddq xmm0,xmm0,xmm1
 309:	c4 e1 f9 7e c6       	vmovq  rsi,xmm0
 30e:	49 39 d1             	cmp    r9,rdx
 311:	74 40                	je     353 <sad_u8_tainted_single_tu_fallback+0x193>
 313:	c5 f8 77             	vzeroupper
 316:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
 31d:	00 00 00 
 320:	41 0f b6 0c 10       	movzx  ecx,BYTE PTR [r8+rdx*1]
 325:	0f b6 04 17          	movzx  eax,BYTE PTR [rdi+rdx*1]
 329:	48 83 c2 01          	add    rdx,0x1
 32d:	29 c8                	sub    eax,ecx
 32f:	89 c1                	mov    ecx,eax
 331:	c1 f9 1f             	sar    ecx,0x1f
 334:	31 c8                	xor    eax,ecx
 336:	29 c8                	sub    eax,ecx
 338:	48 01 c6             	add    rsi,rax
 33b:	4c 39 ca             	cmp    rdx,r9
 33e:	72 e0                	jb     320 <sad_u8_tainted_single_tu_fallback+0x160>
 340:	48 89 f0             	mov    rax,rsi
 343:	c3                   	ret
 344:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
 348:	e9 b3 fc ff ff       	jmp    0 <sad_u8_avx2_tu2>
 34d:	31 d2                	xor    edx,edx
 34f:	31 f6                	xor    esi,esi
 351:	eb cd                	jmp    320 <sad_u8_tainted_single_tu_fallback+0x160>
 353:	c5 f8 77             	vzeroupper
 356:	eb e8                	jmp    340 <sad_u8_tainted_single_tu_fallback+0x180>
