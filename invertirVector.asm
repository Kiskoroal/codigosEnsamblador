.386
.model flat, stdcall
.stack 4096
ExitProcess PROTO, dwExitCode:DWORD

printf PROTO C :PTR BYTE, :VARARG
scanf PROTO C :PTR BYTE, :VARARG

includelib ucrt.lib
includelib legacy_stdio_definitions.lib

.data
v1 DD 3, 5, 4, 10, 20
v2 DD 5 DUP(0)
umbral DD 1 DUP(0)
nMayores DD 1 DUP(0)
fmt  DB "Cumplen %d. ", 0
fmt1 DB "%d", 0
fmt2 DB "Introduzca el umbral: "

.code
main PROC

push OFFSET fmt2
call printf
add esp, 4

push OFFSET umbral
push OFFSET fmt1
call scanf
add esp, 8

push [umbral]
push OFFSET v2
push OFFSET v1
call invertirVector

mov DWORD PTR[nMayores], eax

push DWORD PTR [nMayores]
push OFFSET fmt
call printf
add esp, 8
	
push 0;
call ExitProcess; Llamamos a la función para terminar el programa.
main ENDP; Fin del procedimiento 'main'.

invertirVector:
	push ebp
	mov ebp, esp

	mov esi, [ebp+8] ; Recuperamos v1
	mov edi, [ebp+12] ; Recuperamos v2
	
	xor eax, eax
	xor ebx, ebx

	mov ecx, 4

	bucle:
		cmp ebx, 5
		jge fin_bucle
		
		mov edx, [esi+ecx*4]; leemos por el final v1
		mov [edi+ebx*4], edx

		condicional:
			cmp edx, [ebp+16]
			jle fin_condicional

			inc eax
		fin_condicional:

		inc ebx 
		dec ecx

		jmp bucle
	fin_bucle:

	pop ebp
	ret 3*4

 fin_invertirVector: 

END main; Fin del fichero fuente, especifica 'main' como punto de entrada.