.386
.model flat, stdcall
.stack 4096
ExitProcess PROTO, dwExitCode:DWORD

printf PROTO C :PTR BYTE, :VARARG
scanf PROTO C :PTR BYTE, :VARARG

includelib ucrt.lib
includelib legacy_stdio_definitions.lib

.data

vectorInicial DW 10, 200, 300, -1, -20, 1	; Vector inicial en memoria
vectorFinal DD 6 DUP (0)					; Vector final en memoria
negativos DD 0
fmt DB "%d, ", 0
fmt1 DB "Numeros negativos: %d", 0

.code; Inicio de la sección de código.

main PROC

	mov eax, OFFSET vectorInicial
	mov ebx, OFFSET vectorFinal
	mov ecx, OFFSET negativos

	push ecx
	push ebx
	push eax
	call copiar_vectores
	add esp, 12

	xor eax, eax

	bucle_dos:
		cmp eax, 24
		jge fin_dos

		mov ebx, [vectorFinal+eax]

		push eax
		push ebx
		push OFFSET fmt
		call printf
		add esp, 8
		pop eax

		add eax, 4
		jmp bucle_dos
	fin_dos:

	push [negativos]
	push OFFSET fmt1
	call printf
	add esp, 8

push 0
call ExitProcess; Llamamos a la función para terminar el programa.
main ENDP; Fin del procedimiento 'main'.


copiar_vectores: 
		push ebx

		mov esi, [esp+8] ; Dirección base vector inicial
		mov edi, [esp+12] ; Dirección base vector final
		mov edx, [esp+16] ; Dirección variable contador negativos

		xor eax, eax
		xor ebx, ebx

		mov DWORD PTR [edx], 0

		bucle: 
			cmp eax, 12
			jge fin_bucle

		xor ecx, ecx ; ecx = 0

		mov cx, WORD PTR [esi+eax]  ; ecx = vectorInicial[i]

		condicional:
			cmp cx, 0
			jge fin_condicional

			or ecx, 0FFFF0000h ; Extender el signo de la parte alta en caso de ser negativo

			inc DWORD PTR [edx]  ; numNegativos++


		fin_condicional:

		mov DWORD PTR [edi+ebx], ecx ; vectorFinal[j] = ecx

		add eax, 2  ; i+=2
		add ebx, 4  ; j+=4

		jmp bucle
	fin_bucle:	

	pop ebx
	ret

	fin_copiar_vectores: 

END main; Fin del fichero fuente, especifica 'main' como punto de entrada.