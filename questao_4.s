.equ READ_INT, 1
.equ PRINT_INT, 4
.equ ARRAY_SIZE, 5
.data
VETOR_DATA: .word 5, -2, 10, 1, 8 ; Exemplo de vetor (5 elementos)
RESULT_MAX: .word 0
RESULT_MIN: .word 0
.text
.global _start

_start:
	ldr r1, =VETOR_DATA
	mov r2, #ARRAY_SIZE
	mov r3, #0 ; r3 = Deslocamento (offset)
	
	; Carrega o primeiro elemento como Max e Min inicial
	ldr r4, [r1, r3] ; r4 = VETOR_DATA[0] (MAX)
	mov r5, r4 	 ; r5 = VETOR_DATA[0] (MIN)
	add r3, r3, #4 	 ; Incrementa offset (4 bytes)
	sub r2, r2, #1 	 ; Decrementa contador (4 elementos restantes)
	
LOOP_START:
	cmp r2, #0
	ble LOOP_END
	
	ldr r6, [r1, r3] ; r6 = Elemento atual
	
	; Verifica MAX
	cmp r6, r4
	movgt r4, r6 	 ; Se r6 > r4, r4 = r6
	
	; Verifica MIN
	cmp r6, r5
	movlt r5, r6 	 ; Se r6 < r5, r5 = r6
	
	add r3, r3, #4
	sub r2, r2, #1
	b LOOP_START
	
LOOP_END:
	; Imprime o MÁXIMO (r4)
	mov r0, r4 	
	mov r7, #PRINT_INT
	swi 4
	
	; Imprime o MÍNIMO (r5)
	mov r0, r5
	mov r7, #PRINT_INT
	swi 4
	
	b halt
halt:
	b halt