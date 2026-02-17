	;PRESERVE8
    ;THUMB
					
	;AREA input_data, READONLY, ALIGN=4
    ;LTORG       ; Inserisce il literal pool qui
;DATA_IN  	DCB  0x0A,	0x01, 0x13, 0x02, 0x04, 0x06, 0x0F, 0x0A ; Dati definiti nel literal pool
	;ALIGN 4
;N 		 	DCD 8
	;ALIGN 4

	;AREA output_data, READWRITE, ALIGN=4
;BEST_3 		DCB 0x0, 0x0, 0x0
	;ALIGN 4
	
	;EXPORT DATA_IN
	;EXPORT N
	;EXPORT BEST_3	
	;NOTA BENE, LA AREA READONLY NON � ASSOLUTAMENTE MODIFICALE E RISCRIVIBILE
	AREA asm_functions, CODE, READONLY	

;-------------------------------------------------------------------------------
; Nome funzione: asm_funct
;
; Descrizione:
;   template for functions
;
; Input:
;   R0: address of memory (AREA)
;   R1: PARAM1
;   R2: PARAM2
;
; Output:
;   R0: OUT1
;-------------------------------------------------------------------------------

	EXPORT  asm_funct
asm_funct FUNCTION
	
	;RO = address of memory (AREA)
	;R1 = VAL1
	;R2 = VAL2
	
	; save current SP for a faster access 
	; to parameters in the stack
	MOV    R12, sp	;fifth input of the function
	; save volatile registers
	STMFD sp!,{R4-R8,R10-R11,lr}
	;LDR R4, [SP, #32]	;fifth input of the function

	;LDR R4, [R0]    ; Load the VALUE stored at the memory address pointed to by R0
	;MOV R4, R1      ; Copy the address/value directly from R1 to R4 (no memory access)

	;STMFD sp!,{R0-R3}
	;MOV R0,R4 ;PARAM1
	;MOV R1,R5 ;PARAM2
	;BL funct
	;MOV R4,R0 ;RETURN VALUE
	;LDMFD sp!,{R0-R3}
	
	; extract argument 4 and 5 into R4 and R5
	;STR R4, [R9, R8, LSL #2]    ; Store R4 at address: R9 + (R8 << 2) = R9 + (R8 * 4) -> ARRAY[R8] = R4
				
	; setup R0 for the output
	; MOV R0, R1
	; restore volatile registers
	LDMFD sp!,{R4-R8,R10-R11,pc}				
	ENDFUNC
	

	
	END	
