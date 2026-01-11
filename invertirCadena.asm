.386
.model flat, stdcall
.stack 4096
ExitProcess PROTO, dwExitCode:DWORD

printf PROTO C :PTR BYTE, :VARARG
includelib ucrt.lib
includelib legacy_stdio_definitions.lib

.data 
cadenaOriginal DB "Hola Mundo", 0
cadenaInvertida DB 11 DUP(0)
fmt DB "%s", 0

.code
main PROC

push 10
push OFFSET cadenaInvertida
push OFFSET cadenaOriginal

call invertirCadena

push OFFSET cadenaInvertida
push OFFSET fmt

call printf

add esp, 8

push 0;
call ExitProcess; 

main ENDP; Fin del procedimiento 'main'.

invertirCadena PROC
	push ebp	;Prologo 
	mov ebp, esp

	mov eax, [ebp+8]  ; Puntero cadena original
	mov ebx, [ebp+12] ; Puntero cadena invertida
	mov ecx, [ebp+16] ; Tamaño cadena


	mov BYTE PTR [ebx+ecx], 0  ; Añade caracter terminador en cadenaInvertida[longitud] = '\0'

	dec ecx ; tam-1 ya que lo vectores son de 0 a n-1
	xor esi, esi ; i = 0,  indice para recorrer original

	bucle:
		cmp ecx, 0	; j >= 0
		jl fin_bucle
		
		mov dl, BYTE PTR [eax+ecx] ; dl = cadenaOriginal[i]
		mov BYTE PTR[ebx+esi], dl
		
		inc esi ; i++
		dec ecx ; j--

		jmp bucle
	fin_bucle:

	pop ebp ; Epílogo, restablecemos la base de la pila
	ret	3*4	; Saltamos a la dirección de retorno

invertirCadena ENDP

END main; Fin del fichero fuente, especifica 'main' como punto de entrada.