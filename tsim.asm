includelib	kernel32.lib
includelib  advapi32.lib

;simulation of 3 players getting t

extern	GetStdHandle:PROC
extern	WriteConsoleA:PROC
extern	SystemFunction036:PROC

.CODE
MAIN	PROC

mov		rax, [rsp]
mov		QWORD PTR[rsp + 10h], rax
add		rsp, 8
sub		rsp, 500h


mov		rcx, 'ninnigeB'
mov		rdx, 'alumis g'
mov		eax, 'noit'

mov		QWORD PTR[rsp + 150h], rcx
mov		QWORD PTR[rsp + 158h], rdx
mov		DWORD PTR[rsp + 160h], eax
mov		 BYTE PTR[rsp + 164h], 10

mov		rcx, -11
call	GetStdHandle

mov		QWORD PTR[rsp + 100h], rax


mov		rcx, [rsp + 100h]
lea		rdx, [rsp + 150h]
mov		r8,  15h
mov		r9,  0
mov		QWORD PTR[rsp + 32], 0
call	WriteConsoleA

pxor	xmm0, xmm0
movdqa	XMMWORD PTR[rsp + 200h], xmm0
movdqa	XMMWORD PTR[rsp + 210h], xmm0
movdqa	XMMWORD PTR[rsp + 220h], xmm0

;no modulo bias correction needed, 64 bit unsigned int evenly divisible by 3 (mod 3 = 0)
	
	


mov		r13, 50000 ;running simulation 50k times
	
	;simulation
		
		simulation:
			
			test	r13, r13
			jz		pexitsim
			
			lea		rcx, [rsp + 200h]
			mov		rdx, 8
			call	SystemFunction036
			
			;divide random number by 3, rdx has remainder (mod 3)
			mov		rax, QWORD PTR[rsp + 200h]
			xor		rdx, rdx
			mov		rcx, 3
			div		rcx
			
			test	rdx, rdx
			jz		p0
			
			cmp		rdx, 1
			je		p1
			
			cmp		rdx, 2
			je		p2
				
				;increment player 0
				p0:
					
					mov		r14, QWORD PTR[rsp + 208h]
					add		r14, 1
					mov		QWORD PTR[rsp + 208h], r14
					sub		r13, 1
					jmp		simulation
				
				;increment player 1
				p1:
					
					mov		r14, QWORD PTR[rsp + 210h]
					add		r14, 1
					mov		QWORD PTR[rsp + 210h], r14
					sub		r13, 1
					jmp		simulation
				
				;increment player 2
				p2:
					
					mov		r14, QWORD PTR[rsp + 218h]
					add		r14, 1
					mov		QWORD PTR[rsp + 218h], r14
					sub		r13, 1
					jmp		simulation
			
			
			;pre convert raw numbers to hex
			pexitSim:
				lea		rdx, [rsp + 208h]
				lea		rsi, [rsp + 250h]
				mov		rcx, 6
						
						mov		r11, 0f0f0f0fh ;low nibble
						mov		r12, 0f0f0f0f0h ;high nibble
						mov		r13, 30303030h ;'0'
						mov		r14, 09090909h ;9
						mov		r15, 0f8f8f8f8h ;saturated sub value
						mov		r10, 3
							_swapAround:
								test	r10, r10
								jz		fixRdx
								
								mov		r9, QWORD PTR[rdx]
								bswap	r9
								mov		QWORD PTR[rdx], r9
								
								add		rdx, 8
								sub		r10, 1
								jmp		_swapAround
									
									fixRdx:
										sub		rdx, 24
										
								
						
						restoreRegs:
							movd	xmm1, r11 ;low nibble ln
							movd    xmm2, r12 ;high nibble hn
							movd	xmm3, r13 ;ascii 0
							movd    xmm4, r14 ;9 for comparisons
							movd    xmm5, r15 ;sat sub value
					
					convertLoop:
						
						
						
						
						test	rcx, rcx
						jz		finishedconv
						
							movd		xmm0, DWORD PTR[rdx] ;move 4 bytes into xmm0
							
							pand		xmm1, xmm0 ;ln
							pand		xmm2, xmm0 ;hn
							
							psrlw		xmm2, 4 ;normalzie
							
							movq		xmm6, xmm1
							movq		xmm7, xmm2
							
							pcmpgtb		xmm6, xmm4
							pcmpgtb		xmm7, xmm4
							
							psubusb		xmm6, xmm5
							psubusb		xmm7, xmm5
							
							paddb		xmm1, xmm6
							paddb		xmm2, xmm7
							
							paddb		xmm1, xmm3
							paddb		xmm2, xmm3
							
							punpcklbw	xmm2, xmm1
							
							movq		QWORD PTR[rsi], xmm2
							
							add			rdx, 4
							add			rsi, 8
							sub			rcx, 1
							jmp			restoreRegs
							 
							
							
							
							
					
							
								
							
						
						
						finishedconv:
							
							mov		rcx, ':stluseR'
							mov		QWORD PTR[rsp + 300h], rcx
							mov		 BYTE PTR[rsp + 308h], 10
							
							mov		rcx, [rsp + 100h]
							lea		rdx, [rsp + 300h]
							mov		r8,  9
							mov		r9,  0
							mov		QWORD PTR[rsp + 32], 0
							call	WriteConsoleA
							
							mov		rcx, ':1reyalP'
							mov		QWORD PTR[rsp + 300h], rcx
							
							mov		rcx, [rsp + 100h]
							lea		rdx, [rsp + 300h]
							mov		r8,  8
							mov		r9,  0
							mov		QWORD PTR[rsp + 20h], 0
							call	WriteConsoleA
							
							mov		rcx, [rsp + 100h]
							lea		rdx, [rsp + 250h]
							mov		r8,  16
							mov		r9,  0
							mov		QWORD PTR[rsp + 32], 0
							call	WriteConsoleA
							
							mov		BYTE PTR[rsp + 150h], 10
							
							mov		rcx, [rsp + 100h]
							lea		rdx, [rsp + 150h]
							mov		r8,  1
							mov		r9,  0
							mov		QWORD PTR[rsp + 32], 0
							call	WriteConsoleA
							
							mov		rcx, ':2reyalP'
							mov		QWORD PTR[rsp + 300h], rcx
							
							mov		rcx, [rsp + 100h]
							lea		rdx, [rsp + 300h]
							mov		r8,  8
							mov		r9,  0
							mov		QWORD PTR[rsp + 20h], 0
							call	WriteConsoleA
							
							mov		rcx, [rsp + 100h]
							lea		rdx, [rsp + 260h]
							mov		r8,  16
							mov		r9,  0
							mov		QWORD PTR[rsp + 32], 0
							call	WriteConsoleA
							
							mov		rcx, [rsp + 100h]
							lea		rdx, [rsp + 150h]
							mov		r8,  1
							mov		r9,  0
							mov		QWORD PTR[rsp + 32], 0
							call	WriteConsoleA
							
							mov		rcx, ':3reyalP'
							mov		QWORD PTR[rsp + 300h], rcx
							
							mov		rcx, [rsp + 100h]
							lea		rdx, [rsp + 300h]
							mov		r8,  8
							mov		r9,  0
							mov		QWORD PTR[rsp + 20h], 0
							call	WriteConsoleA
							
							mov		rcx, [rsp + 100h]
							lea		rdx, [rsp + 270h]
							mov		r8,  16
							mov		r9,  0
							mov		QWORD PTR[rsp + 32], 0
							call	WriteConsoleA
							
							add		rsp, 500h
							sub		rsp, 8
							mov		rax, QWORD PTR[rsp + 10h]
							mov		QWORD PTR[rsp], rax
							
							ret
							MAIN	ENDP
							END
							
							
