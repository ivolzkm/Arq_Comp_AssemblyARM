.equ READ_INT, 1
.equ PRINT_INT, 4
.equ ARRAY_SIZE, 5
.equ ESCALAR, 3 	; O fator N
.data
VETOR_A: .word 10, 20, 30, 40, 50
VETOR_B: .word 0, 0, 0, 0, 0 	; Vetor para armazenar o resultado
.text
.global _start

_start:
	ldr r1, =VETOR_A
	ldr r2, =VETOR_B
	mov r3, #ARRAY_SIZE
	mov r4, #ESCALAR 	; r4 = N (Escalar)
	mov r5, #0 		; r5 = Deslocamento (offset)
	
LOOP_START:
	cmp r3, #0
	ble LOOP_END
	
	; 1. Lê A[i]
	ldr r6, [r1, r5] ; r6 = VETOR_A[i]
	
	; 2. Calcula A[i] * N
	mul r7, r6, r4 	 ; r7 = VETOR_A[i] * ESCALAR
	
	; 3. Armazena no B[i]
	str r7, [r2, r5] ; VETOR_B[i] = r7
	
	; 4. Imprime o resultado para visualização (opcional)
	mov r0, r7
	mov r7, #PRINT_INT
	swi 4 		 
	
	add r5, r5, #4 	 ; Próxima posição no vetor (4 bytes)
	sub r3, r3, #1 	 ; Decrementa contador
	b LOOP_START
	
LOOP_END:
	b halt
halt:
	b halt