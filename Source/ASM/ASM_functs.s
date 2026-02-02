	;PRESERVE8
    ;THUMB
					
	;AREA input_data, READONLY, ALIGN=4
    ;LTORG       ; Inserisce il literal pool qui
	;ALIGN 2
;DATA_IN  	DCB  0x0A,	0x01, 0x13, 0x02, 0x04, 0x06, 0x0F, 0x0A ; Dati definiti nel literal pool
	;ALIGN 2
;N 		 	DCD 8
	;ALIGN 2

	;AREA output_data, READWRITE, ALIGN=4
;BEST_3 		DCB 0x0, 0x0, 0x0
	;ALIGN 2
	
	;EXPORT DATA_IN
	;EXPORT N
	;EXPORT BEST_3	
	;NOTA BENE, LA AREA READONLY NON � ASSOLUTAMENTE MODIFICALE E RISCRIVIBILE
	AREA asm_functions, CODE, READONLY	
	
;-------------------------------------------------------------------------------
; Nome funzione: my_division
;
; Descrizione:
;   Esegue la divisione in virgola mobile (float) tra due numeri passati per
;   riferimento (tramite puntatori).
;   Utilizza la funzione di libreria run-time __aeabi_fdiv per l'operazione.
;   Nota: I valori in memoria devono essere float (IEEE 754 single-precision).
;
; Input:
;   R0: Indirizzo del dividendo (float*) - (es. &area)
;   R1: Indirizzo del divisore (float*)  - (es. &radiusPowerOf2)
;
; Output:
;   R0: Il risultato della divisione (float)
;-------------------------------------------------------------------------------

;	IMPORT __aeabi_fdiv   ;Importa la funzione di divisione in virgola mobile
;	EXPORT my_division     ;Esporta la funzione
;my_division      FUNCTION
;	; Salva i registri che saranno usati
;	MOV    r12, sp
;	STMFD sp!,{r4-r8,r10-r11,lr}	
;
;	; Carica i valori dai puntatori
;	LDR R4, [R0]           ; Carica il valore puntato da R0 in R4 (Dividendo)
;	LDR R5, [R1]           ; Carica il valore puntato da R1 in R5 (Divisore)
;	
;	; Prepara gli argomenti per __aeabi_fdiv (R0 = a, R1 = b)
;	MOV R0, R4             ; Sposta il dividendo in R0
;	MOV R1, R5             ; Sposta il divisore in R1
;
;	; Chiama la funzione __aeabi_fdiv
;	; Prototipo: float __aeabi_fdiv(float n, float d)
;	; Restituisce il risultato in R0
;	BL __aeabi_fdiv        
;
;	; Il risultato è già in R0, pronto per il return
;
;	; Ripristina i registri e ritorna al chiamante
;	LDMFD sp!,{r4-r8,r10-r11,pc}				
;	ENDFUNC

;-------------------------------------------------------------------------------
; Nome funzione: asm_funct
;
; Descrizione:
;   Funzione scheletro (template) per operazioni su vettori.
;   Attualmente esegue solo il salvataggio e ripristino del contesto (registri).
;   Il codice interno è commentato ed è predisposto per manipolazioni di array
;   o ordinamenti (es. riferimento a 'bsort').
;
; Input:
;   R0: address of VETT (Indirizzo base del vettore)
;   R1: VAL (Valore generico)
;   R2: N (Dimensione o conteggio)
;
; Output:
;   R0: Invariato (restituisce l'indirizzo di VETT nel codice attuale)
;-------------------------------------------------------------------------------

;	EXPORT  asm_funct
;asm_funct FUNCTION
;	
;	;RO = address of VETT
;	;R1 = VAL
;	;R2 = N
;	
;	; save current SP for a faster access 
;	; to parameters in the stack
;	MOV    r12, sp
;	; save volatile registers
;	STMFD sp!,{r4-r8,r10-r11,lr}				
;	
;	;STMFD sp!,{R0-R3}
;	;MOV R1,R0 ; ho bisogno di VETT address in R1
;	;MOV R0,R2 ; bsort ha bisogno di N in R0
;	;BL bsort
;	;LDMFD sp!,{R0-R3}
;	;; extract argument 4 and 5 into R4 and R5
;	;LDR    r4, [r12]
;	;LDR    r5, [r12,#4]
;	;LDR    r6, [r12,#8]
;				
;	; setup a value for R0 to return
;	; MOV	  r0, r1
;	; MOV    r1, r8
;	; restore volatile registers
;	LDMFD sp!,{r4-r8,r10-r11,pc}				
;	ENDFUNC
	

			
;-------------------------------------------------------------------------------
; Nome funzione: bsort
;
; Descrizione:
;   Ordina un vettore utilizzando l'algoritmo Bubble Sort.
;   Il codice utilizza istruzioni LDRB/STRB, quindi opera su elementi 
;   di dimensione Byte (8 bit). La logica di confronto (CMP R8, R4 con swap 
;   su GT) realizza un ordinamento decrescente (i valori maggiori vengono
;   spostati verso l'inizio).
;
; Input:
;   R0: Numero di elementi nel vettore
;   R1: Indirizzo base del vettore da ordinare
;
; Output:
;   Il vettore puntato da R1 viene ordinato in-place.
;-------------------------------------------------------------------------------

;	EXPORT bsort				
;bsort PROC
;    ; Bubble sort an array of 32bit integers in place
;	; R0 Numero di elementi nel vettore
;	; R1 Vettore da ordinare
;	MOV    r12, sp
;	STMFD sp!,{r4-r8,r10-r11,lr}				
;	
;			
;	; ALGORITMO 
;	MOV R5, R0
;	MOV	R11, #1
;				
;	SUBS R0, R0, #1
;	BEQ exit
;					
;while	
;	CMP		R11, #1
;	BNE		exit
;				
;	MOV 	R5, R0
;	MOV 	R6, #0
;	MOV		R7, #1
;	MOV		R11, #0
;
;for				
;	LDRB	R4, [R1, R6] 
;	;LDR	R4, [R1, R6, LSL#2] ;se il vettore  in word
;	LDRB	R8, [R1, R7]
;	;LDR	R8, [R1, R7, LSL#2] ;se il vettore  in word
;	CMP		R8, R4
;	;CMP	R4, R8 ;ordine Cresente
;	MOVGT	R11, #1
;	STRBGT	R8, [R1, R6]
;	;STRGT	R8, [R1, R6, LSL#2]
;	STRBGT	R4, [R1, R7]
;	;STRGT	R4, [R1, R7, LSL#2]
;				
;	ADD 	R6, R6, #1
;	ADD		R7, R7, #1
;				
;	SUBS 	R5, R5, #1
;	BNE 	for
;	BEQ		while
;
;exit
;	; restore volatile registers
;	LDMFD sp!,{r4-r8,r10-r11,pc}		
;	ENDP					


				

;-------------------------------------------------------------------------------
; Nome funzione: call_svc
;
; Descrizione:
;   Esegue una chiamata a supervisore (System Call) utilizzando l'istruzione SVC 
;   con identificatore 0x15.
;   Prima della chiamata, copia il valore corrente dello Stack Pointer (R13) 
;   in R0, permettendo all'handler di accedere allo stack frame corrente.
;   Dopo l'esecuzione della SVC, la funzione entra in un ciclo infinito.
;
; Input:
;   Nessuno
;
; Output:
;   Nessuno (La funzione termina in un ciclo infinito)
;-------------------------------------------------------------------------------

;	EXPORT  call_svc
;call_svc FUNCTION
;; save current SP for a faster access 
;	; to parameters in the stack
;	;MOV    r12, sp
;	; save volatile registers
;	MOV    r12, sp
;	STMFD sp!,{r4-r8,r10-r11,lr}		
;	MOV R0,R13 ;PASS INTO THE SVC HANDLER ADDRESS OF PSP			
;	; your code
;	SVC 0x15
;	B .
;	LDMFD sp!,{r4-r8,r10-r11,pc}					
;	; restore volatile registers
;	;LDMFD sp!,{pc}
;	ENDFUNC
	
;-------------------------------------------------------------------------------
; Nome funzione: brianKernighan
;
; Descrizione:
;   Conta il numero di bit impostati a 1 in un intero a 32 bit utilizzando 
;   l'algoritmo di Brian Kernighan.
;   Questo metodo è più efficiente dello scorrimento lineare perché il ciclo 
;   viene eseguito tante volte quanti sono i bit a 1, invece di 32 volte.
;   Utilizza l'operazione n = n & (n-1) per azzerare il bit a 1 meno significativo 
;   ad ogni iterazione.
;
; Input:
;   R0: Il numero in cui contare i bit a 1
;
; Output:
;   R0: Il conteggio dei bit impostati a 1
;-------------------------------------------------------------------------------

;; COUNT BITS SET TO 1 (BRIAN KERNIGHAN)
;	EXPORT brianKernighan
;brianKernighan	FUNCTION
;				;r0: number 
;				stmfd sp!, {r4-r5, lr}
;				
;				mov r4, #0	;counter
;				
;ciclo			;check if the number is not zero
;				cmp r0, #0
;				beq endAlgo
;
;				;do n = n AND (n-1)
;				sub r5, r0, #1
;				and r0, r0, r5
;				;increment counter
;				add r4, r4, #1
;				b ciclo	
;	
;endAlgo			mov r0, r4	
;				ldmfd sp!, {r4-r5, pc}
;				ENDFUNC
		
		
;-------------------------------------------------------------------------------
; Nome funzione: isPrime
;
; Descrizione:
;   Verifica se un numero intero positivo è primo utilizzando un algoritmo 
;   lineare (divisioni successive).
;   Controlla la divisibilità del numero per tutti i valori da (N-1) a 2.
;   Nota: L'algoritmo attuale considera i numeri <= 3 come primi (incluso 1).
;   Richiede la funzione esterna 'calc_mod' (R1 % R2).
;
; Input:
;   R0: Il numero da verificare
;
; Output:
;   R0: 1 se il numero è Primo
;       0 se il numero NON è Primo
;-------------------------------------------------------------------------------

;; CHECK IF NUMBER IS PRIME (LINEAR ALGO)
;	EXPORT isPrime
;isPrime			FUNCTION
;				stmfd sp!, {r4-r8, r10-r11, lr}
;				
;				;r0: number to test wether it's prime or not
;				
;				cmp r0,#0
;				beq not_primep
;				cmp r0, #3
;				ble primep
;				
;				mov r1, r0		;original number
;				sub r2, r1, #1	;test number
;				;while test number > 1: perform original_number % test_number, it it's 0 -> prime
;				;if test_number reaches 1 -> not prime
;				;linear complexity
;				
;whilep			;check test_number > 1
;				cmp r2, #1
;				ble primep
;				
;				;perform r1 % r2
;				bl calc_mod
;				;result in r0
;				;if remainder == 0 -> not prime
;				cmp r0, #0
;				beq not_primep
;				
;				;test_number --
;				sub r2, r2, #1
;				;loop back
;				b whilep
;
;not_primep		mov r0, #0
;				ldmfd sp!, {r4-r8, r10-r11, pc}
;				
;primep			mov r0, #1
;				ldmfd sp!, {r4-r8, r10-r11, pc}
;				ENDFUNC
					
					
;-------------------------------------------------------------------------------
; Nome funzione: calc_mod
;
; Descrizione:
;   Calcola il resto della divisione intera (modulo) tra due numeri non segnati.
;   Implementa l'operazione: R0 = R1 % R2.
;   Utilizza l'istruzione ottimizzata MLS (Multiply and Subtract) per calcolare
;   il resto secondo la formula: R0 = R1 - ( (R1 / R2) * R2 ).
;
; Input:
;   R1: Dividendo
;   R2: Divisore
;
; Output:
;   R0: Il resto della divisione (R1 % R2)
;-------------------------------------------------------------------------------

;;MODULO OPERATRION WITH MLS
;	EXPORT calc_mod
;calc_mod		FUNCTION
;				STMFD sp!,{r4-r8,r10-r11,lr}
;				;calculate r1 % r2
;				udiv r3, r1, r2 ;r3 = r1/r2
;				mls r0, r3, r2, r1
;				;result in r0
;				
;				LDMFD sp!,{r4-r8,r10-r11,pc}
;
;				ENDFUNC
					
;-------------------------------------------------------------------------------
; Nome funzione: check_lowerCase
;
; Descrizione:
;   Verifica se un carattere ASCII contenuto in R0 è una lettera minuscola 
;   (compresa tra 'a' e 'z').
;
; Input:
;   R0: Il carattere ASCII da verificare
;
; Output:
;   R0: 1 se il carattere è minuscolo
;       0 altrimenti
;-------------------------------------------------------------------------------

;;CHECK IF LETTER IS LOWERCASE
;	EXPORT check_lowerCase
;check_lowerCase		FUNCTION
;				STMFD sp!,{r4-r8,r10-r11,lr}
;				
;				cmp r0, #'a'
;				blt nope
;				cmp r0, #'z'
;				bgt nope
;				
;				mov r0, #1
;				bx lr
;	
;
;nope			mov r0, #0
;				LDMFD sp!,{r4-r8,r10-r11,pc}
;				ENDFUNC					


;-------------------------------------------------------------------------------
; Nome funzione: check_upperCase
;
; Descrizione:
;   Verifica se un carattere ASCII contenuto in R0 è una lettera maiuscola 
;   (compresa tra 'A' e 'Z').
;
; Input:
;   R0: Il carattere ASCII da verificare
;
; Output:
;   R0: 1 se il carattere è maiuscolo
;       0 altrimenti
;-------------------------------------------------------------------------------

;;CHECK IF LETTER IS UPPERCASE
;	EXPORT check_upperCase
;check_upperCase		FUNCTION
;				STMFD sp!,{r4-r8,r10-r11,lr}
;				
;				cmp r0, #'A'
;				blt nope2
;				cmp r0, #'Z'
;				bgt nope2
;				
;				mov r0, #1
;				bx lr
;	
;
;nope2			mov r0, #0
;				LDMFD sp!,{r4-r8,r10-r11,pc}
;				ENDFUNC
					
;-------------------------------------------------------------------------------
; Nome funzione: do_2_complement
;
; Descrizione:
;   Calcola il complemento a 2 di un numero intero a 32 bit.
;   Esegue l'operazione di negazione aritmetica (R0 = -R0).
;   Utilizza l'inversione bit a bit (MVN) seguita dall'addizione di 1.
;
; Input:
;   R0: Il numero da negare
;
; Output:
;   R0: Il complemento a 2 del numero in input
;-------------------------------------------------------------------------------

;	EXPORT do_2_complement
;do_2_complement	FUNCTION
;				STMFD sp!,{r4-r8,r10-r11,lr}	
;				;number in r0
;				mvn r0, r0
;				add r0, r0, #1
;				LDMFD sp!,{r4-r8,r10-r11,pc}	
;				ENDFUNC
					
;-------------------------------------------------------------------------------
; Nome funzione: do_2_complement_64
;
; Descrizione:
;   Calcola il complemento a 2 di un numero a 64 bit memorizzato su due registri.
;   Esegue l'inversione logica (NOT) di entrambi i registri e aggiunge 1 alla 
;   parte meno significativa, gestendo l'eventuale riporto (overflow) sulla 
;   parte più significativa.
;
; Input:
;   R0: Parte alta (Upper 32 bits)
;   R1: Parte bassa (Lower 32 bits)
;
; Output:
;   R0: Parte alta del risultato (Complemento a 2)
;   R1: Parte bassa del risultato (Complemento a 2)
;-------------------------------------------------------------------------------

;	EXPORT do_2_complement_64
;do_2_complement_64	FUNCTION
;				STMFD sp!,{r4-r8,r10-r11,lr}
;				;r0 UPPER 32 BITS
;				;r1 LOWER 32 BITS
;
;				;two's complement of both upper and lower bits
;				mvn r0, r0
;				mvn r1, r1
;				;add 1 to the lower 32 bits
;				;if the lower 32 bits are all 1 -> overflow -> this means we're gonna add 1 to the ;upper 32 bits instead
;				adds r1, r1, #1
;				;check if overflow of lower 32 bits
;				bvc no_overflow	;no overflow
;				;overflow: propagate the sum of 1 to the upper 32 bits
;				add r0, r0, #1
;				
;				;RESULT IN R0 (UPPER BITS) AND R1 (LOWER BITS)
;no_overflow		LDMFD sp!,{r4-r8,r10-r11,pc}
;				ENDFUNC
				
					
;-------------------------------------------------------------------------------
; Nome funzione: count_leading_zero
;
; Descrizione:
;   Conta il numero di bit a zero consecutivi a partire dal bit più significativo 
;   (MSB) di una word a 32 bit. Utilizza l'istruzione hardware dedicata CLZ.
;
; Input:
;   R0: Il valore da analizzare
;
; Output:
;   R0: Il numero di zeri iniziali (valore compreso tra 0 e 32)
;-------------------------------------------------------------------------------

;	EXPORT count_leading_zero
;count_leading_zero FUNCTION
;	MOV    r12, sp
;	; ro is value to count leading zero 	
;	STMFD sp!,{r4-r8,r10-r11,lr}	
;	
;	CLZ R0,R0
;		
;	LDMFD sp!,{r4-r8,r10-r11,pc}	
;	ENDFUNC

	
;-------------------------------------------------------------------------------
; Nome funzione: count_bit1
;
; Descrizione:
;   Conta il numero di bit impostati a 1 in una word a 32 bit.
;   Utilizza uno scorrimento logico a sinistra (LSLS) per spostare ogni bit
;   nel flag di Carry e incrementa il contatore se il Carry è settato.
;
; Input:
;   R0: Il numero da analizzare
;
; Output:
;   R0: Il numero totale di bit a 1
;-------------------------------------------------------------------------------

;	EXPORT count_bit1
;count_bit1 FUNCTION
;	; in R0 dovr esserci il numero in cui bisogna contare gli 1
;	MOV    r12, sp
;	STMFD sp!,{r4-r8,r10-r11,lr}		
;			
;	MOV R1, #32  ; numero di cifre del numero (BINARIO)
;	MOV R2, #0   ; variabile che conterra il numero di 1
;				
;loopCountBit1	
;	LSLS R0, R0, #1   
;	ADDCS R2, R2, #1
;				
;	SUBS R1, R1, #1
;	BNE loopCountBit1
;				
;	MOV R0, R2
;	
;	LDMFD sp!,{r4-r8,r10-r11,pc}	
;	ENDFUNC
	
;-------------------------------------------------------------------------------
; Nome funzione: get_max
;
; Descrizione:
;   Trova il valore massimo all'interno di un array di interi.
;   Scorre l'array confrontando ogni elemento con il massimo corrente.
;
; Input:
;   R0: Vett - Puntatore all'inizio dell'array
;   R1: dim  - Numero di elementi nell'array
;
; Output:
;   R0: Il valore massimo trovato nell'array
;-------------------------------------------------------------------------------

;	EXPORT get_max
;get_max FUNCTION
;	;R0=Vett
;	;R1=dim
;	
;	MOV    r12, sp
;	STMFD sp!,{r4-r8,r10-r11,lr}	
;	
;	LDR R6, [R0], #4         ; Carica il primo elemento dell'array in R6 (massimo iniziale)
;	SUBS R1, R1, #1          ; Decrementa la dimensione (R1 = dim - 1)
;	BLE exitMax              ; Se R1 <= 0, salta direttamente all'uscita
;
;loopMax
;	LDR R4, [R0], #4         ; Carica l'elemento corrente in R4 e avanza il puntatore R0
;	CMP R4, R6               ; Confronta l'elemento corrente (R4) con il massimo attuale (R6)
;	MOVGT R6, R4             ; Se R4 > R6, aggiorna il massimo in R6
;	SUBS R1, R1, #1          ; Decrementa il contatore R1
;	BGT loopMax              ; Ripeti finch R1 > 0
;
;exitMax
;	MOV R0, R6               ; Salva il massimo trovato in R0 (registro di ritorno)
;	
;	LDMFD sp!,{r4-r8,r10-r11,pc}	
;	ENDFUNC

;-------------------------------------------------------------------------------
; Nome funzione: get_min
;
; Descrizione:
;   Trova il valore minimo all'interno di un array di interi.
;   Scorre l'array confrontando ogni elemento con il minimo corrente.
;
; Input:
;   R0: Vett - Puntatore all'inizio dell'array
;   R1: dim  - Numero di elementi nell'array
;
; Output:
;   R0: Il valore minimo trovato nell'array
;-------------------------------------------------------------------------------

;	EXPORT get_min
;get_min FUNCTION
;	;R0=Vett (puntatore all'array)
;	;R1=dim  (dimensione dell'array)
;	
;	MOV    r12, sp
;	STMFD sp!,{r4-r8,r10-r11,lr} ; Salva i registri callee-saved nello stack
;	
;	LDR R6, [R0], #4         ; Carica il primo elemento dell'array in R6 (minimo iniziale)
;	SUBS R1, R1, #1          ; Decrementa la dimensione (R1 = dim - 1)
;	BLE exitMin              ; Se R1 <= 0, salta direttamente all'uscita
;
;loopMin
;	LDR R4, [R0], #4         ; Carica l'elemento corrente in R4 e avanza il puntatore R0
;	CMP R4, R6               ; Confronta l'elemento corrente (R4) con il minimo attuale (R6)
;	MOVLT R6, R4             ; Se R4 < R6, aggiorna il minimo in R6
;	SUBS R1, R1, #1          ; Decrementa il contatore R1
;	BGT loopMin              ; Ripeti finch R1 > 0
;
;exitMin
;	MOV R0, R6               ; Salva il minimo trovato in R0 (registro di ritorno)
;	
;	LDMFD sp!,{r4-r8,r10-r11,pc} ; Ripristina i registri e ritorna
;	ENDFUNC

;-------------------------------------------------------------------------------
; Nome funzione: is_monotonic_increasing
;
; Descrizione:
;   Verifica se un array di interi è ordinato in modo monotono crescente
;   (ogni elemento è maggiore o uguale al precedente).
;   Restituisce 1 (True) se l'array è ordinato o ha dimensione <= 1.
;   Restituisce 0 (False) se trova un elemento minore del precedente.
;
; Input:
;   R0: Vett - Puntatore all'array di interi
;   R1: dim  - Numero di elementi nell'array
;
; Output:
;   R0: 1 se l'array è monotono crescente
;       0 altrimenti
;-------------------------------------------------------------------------------

;    EXPORT is_monotonic_increasing
;is_monotonic_increasing FUNCTION
;    ; R0 = Vett (puntatore all'array)
;    ; R1 = dim (dimensione dell'array)
;
;    MOV    r12, sp
;	STMFD sp!,{r4-r8,r10-r11,lr} ; Salva i registri callee-saved nello stack
;
;    CMP R1, #1                  ; Verifica se il vettore ha al massimo un elemento
;    BLE exitTrue                ; Un vettore con 0 o 1 elemento  monotono crescente
;
;    LDR R4, [R0], #4            ; Carica il primo elemento dell'array in R4
;    SUBS R1, R1, #1             ; Decrementa la dimensione (R1 = dim - 1)
;
;loopCheck
;    LDR R5, [R0], #4            ; Carica l'elemento successivo in R5
;    CMP R4, R5                  ; Confronta l'elemento precedente (R4) con l'elemento corrente (R5)
;    MOVGT R0, #0                ; Se R4 > R5, il vettore non  monotono crescente
;    BGT exitFalse               ; Esce con "false" (0) se non  monotono crescente
;    MOV R4, R5                  ; Aggiorna R4 con l'elemento corrente
;    SUBS R1, R1, #1             ; Decrementa il contatore R1
;    BGT loopCheck               ; Continua finch ci sono elementi da verificare
;
;exitTrue
;    MOV R0, #1                  ; Imposta il risultato a "true" (1)
;    B endFunction_is_monotonic_increasing                ; Salta alla fine
;
;exitFalse
;    MOV R0, #0                  ; Imposta il risultato a "false" (0)
;
;endFunction_is_monotonic_increasing
;	LDMFD sp!,{r4-r8,r10-r11,pc} ; Ripristina i registri e ritorna
;    ENDFUNC

;-------------------------------------------------------------------------------
; Nome funzione: module
;
; Descrizione:
;   Calcola il resto della divisione intera (modulo) tra due numeri non segnati.
;   Implementa l'operazione: R0 = R0 % R1.
;   Utilizza la formula: Resto = Dividendo - (Quoziente * Divisore).
;
; Input:
;   R0: e1 (Dividendo)
;   R1: e2 (Divisore)
;
; Output:
;   R0: Il resto della divisione (e1 % e2)
;-------------------------------------------------------------------------------

;	EXPORT  module
;module FUNCTION
;	
;	;RO = e1
;	;R1 = e2
;	
;	; save current SP for a faster access 
;	; to parameters in the stack
;	MOV    r12, sp
;	; save volatile registers
;	STMFD sp!,{r4-r8,r10-r11,lr}				
;	
;	;STMFD sp!,{R0-R3}
;	;MOV R1,R0 ; ho bisogno di VETT address in R1
;	;MOV R0,R2 ; bsort ha bisogno di N in R0
;	;BL bsort
;	;LDMFD sp!,{R0-R3}
;	;; extract argument 4 and 5 into R4 and R5
;	;LDR    r4, [r12]
;	;LDR    r5, [r12,#4]
;	;LDR    r6, [r12,#8]
;	; Calcolo del quoziente (divisione intera)
;    UDIV r3, r0, r1   ; r3 = a / b (divisione intera)
;
;    ; Calcolo di q * b
;    MUL r3, r3, r1    ; r3 = (a / b) * b
;
;    ; Calcolo del resto
;    SUB r0, r0, r3    ;r0 = a - (q * b)
;
;    ; Ora r0 contiene il risultato di a % b
;	
;	; setup a value for R0 to return
;	; MOV    r1, r8
;	; restore volatile registers
;	LDMFD sp!,{r4-r8,r10-r11,pc}				
;	ENDFUNC
	
;-------------------------------------------------------------------------------
; Nome funzione: abs_value
;
; Descrizione:
;   Calcola la differenza assoluta tra due valori interi (op1 e op2).
;   Esegue l'operazione |R0 - R1|.
;
; Input:
;   R0: op1
;   R1: op2
;
; Output:
;   R0: Il valore assoluto della differenza (|op1 - op2|)
;-------------------------------------------------------------------------------

;	EXPORT abs_value
;abs_value FUNCTION
;	
;	;RO = op1
;	;R1 = op22
;	
;	; save current SP for a faster access 
;	; to parameters in the stack
;	MOV    r12, sp
;	; save volatile registers
;	STMFD sp!,{r4-r8,r10-r11,lr}				
;	
;	;STMFD sp!,{R0-R3}
;	;MOV R1,R0 ; ho bisogno di VETT address in R1
;	;MOV R0,R2 ; bsort ha bisogno di N in R0
;	;BL bsort
;	;LDMFD sp!,{R0-R3}
;	;; extract argument 4 and 5 into R4 and R5
;	;LDR    r4, [r12]
;	;LDR    r5, [r12,#4]
;	;LDR    r6, [r12,#8]
;    
;	CMP R0,R1
;	;r0<=r1
;	RSBLT R0,R0,R1 ;r1-r0
;	;r0>r1
;	SUBGE R0,R0,R1 ;r0-r1
;	
;	; setup a value for R0 to return
;	; MOV    r1, r8
;	; restore volatile registers
;	LDMFD sp!,{r4-r8,r10-r11,pc}
;	
;	ENDFUNC
	
;-------------------------------------------------------------------------------
; Nome funzione: Prime_or_Not
;
; Descrizione:
;   Verifica se un numero è primo utilizzando il metodo delle divisioni
;   successive. Il codice attuale testa un valore hardcoded (15).
;   Richiede la subroutine esterna 'DIVISION' per calcolare il resto.
;
; Input:
;   Nessuno (il valore R0 è impostato internamente a 15 nel codice fornito).
;
; Output:
;   R3: 0xFFFFFFFF se il numero è Primo
;       0x11111111 se il numero NON è Primo
;-------------------------------------------------------------------------------

;	EXPORT Prime_or_Not
;Prime_or_Not FUNCTION
;	; save current SP for a faster access 
;	; to parameters in the stack
;	MOV    r12, sp
;	; save volatile registers
;	STMFD sp!,{r4-r8,r10-r11,lr}	
;	MOV R0,#15                ;Number which you want to test
;	CMP R0,#01                ;Comparing with 01
;	BEQ PRIME                 ;If equal declare directly as prime
;	CMP R0,#02                ;Compare with 02
;	BEQ PRIME                 ;If equal declare directly as prime
;	MOV R1,R0                 ;Copy test number in R1
;	MOV R2,#02                ;Initial divider
;UP                       
;	BL DIVISION               ;Call for division sub-function
;	CMP R8,#00                ;Compare remainder with 0
;	BEQ NOTPRIME              ;If equal then its not prime
;	ADD R2,R2,#01             ;If not increment divider and check
;	CMP R2,R1                 ;Compare divider with test number
;	BEQ PRIME                 ;All possible numbers are done means It's prime
;	B UP                      ;If not repeat until end
;NOTPRIME 
;	LDR R3,=0x11111111        ;Declaring test number is not prime
;	; B STOP                    ;Jumping to infinite looping
;	B exitPrime
;PRIME 
;	LDR R3,=0xFFFFFFFF        ;Declaring test number is prime number
;	; STOP B STOP                ;Infinite looping
;	B exitPrime
;exitPrime	
;	LDMFD sp!,{r4-r8,r10-r11,pc}
;	ENDFUNC

;-------------------------------------------------------------------------------
; Nome funzione: DIVISION
;
; Descrizione:
;   Esegue la divisione intera tra due numeri (Dividendo / Divisore) 
;   utilizzando il metodo delle sottrazioni successive.
;
; Input:
;   R0: Dividendo
;   R2: Divisore
;
; Output:
;   R10: Quoziente (risultato della divisione)
;   R8:  Resto della divisione
;-------------------------------------------------------------------------------

;	EXPORT DIVISION                   ;Function for division operation
;DIVISION FUNCTION 
;	; save current SP for a faster access 
;	; to parameters in the stack
;	MOV    r12, sp
;	; save volatile registers
;	STMFD sp!,{r4-r8,r10-r11,lr}
;	MOV R8,R0                ;Copy of data from main function
;	MOV R9,R2                ;Copy of divider from main function
;LOOP_DIVISION
;	SUB R8,R8,R9             ;Successive subtraction for division
;	ADD R10,R10,#01          ;Counter for holding the result of division
;	CMP R8,R9                ;Compares for non-zero result
;	BPL LOOP_DIVISION                 ;Repeats the loop if subtraction is still needed
;	
;	LDMFD sp!,{r4-r8,r10-r11,pc}
;	ENDFUNC
	
;-------------------------------------------------------------------------------
; Nome funzione: next_state
;
; Descrizione:
;   Calcola il prossimo stato di un registro a scorrimento a retroazione lineare 
;   (LFSR). Salva il bit meno significativo (LSB) come output_bit in memoria.
;   Calcola il nuovo bit di ingresso (input bit) effettuando lo XOR dei bit 
;   dello stato corrente selezionati dalla maschera dei taps, e lo inserisce 
;   nella posizione del bit più significativo (bit 7) dopo lo scorrimento.
;
; Input:
;   R0: current_state - Stato corrente del registro
;   R1: taps          - Maschera di configurazione dei taps (feedback)
;   R2: address       - Indirizzo di memoria in cui salvare l'output bit (0 o 1)
;
; Output:
;   R0: Il prossimo stato calcolato
;-------------------------------------------------------------------------------

	EXPORT  next_state
next_state FUNCTION
	; save current SP for a faster access 
	; to parameters in the stack
	MOV    r12, sp
	; save volatile registers
	STMFD sp!,{r4-r8,r10-r11,lr}				
			
	; your code
    ; r0 = current_state 
	; r1 = taps
	; r2 = address of output_bit variable
				
	;compute the output bit
	AND R4,R0,#1 ;and between current state and 1 to compute outputbit
	STR R4,[R2] ;store the result of and into the address of output_bit
				
	; prevRes is initialted to 0
	MOV R5, #0
				
	MOV R6,R0 ; current state in r6
	MOV R7,R1 ; taps in r7
				
	MOV R8,#0 ;N 
	MOV R11,#1
	;The input bit is computed using the current value of the taps.

loopNextState
	CMP R8,#8
	BHS exitLoopNextState
	TST R7,R11 ;vedo se il bit i esimo in taps è un 0 o un 1
				;if z==0 i am in taps bit
	ANDNE R10,R6,#1 
	EORNE R5,R5,R10
	LSR R7,R7,#1 
	LSR R6,R6,#1
	ADD R8,R8,#1
	B loopNextState
		
				
exitLoopNextState
				
	;R5 IS INPUT
				
	LSR R0,R0,#1 ;The state is shifted right by one position
				
	LSL R5,R5,#7 
	EOR R0,R0,R5
				
				
				
	; restore volatile registers
	LDMFD sp!,{r4-r8,r10-r11,pc}
	ENDFUNC
	
;-------------------------------------------------------------------------------
; Nome funzione: value_is_in_a_range
;
; Descrizione:
;   Verifica se un valore intero (VALUE) è compreso all'interno di un 
;   intervallo chiuso [MIN, MAX].
;
; Input:
;   R0: VALUE - Il valore da verificare
;   R1: MIN   - Il limite inferiore dell'intervallo
;   R2: MAX   - Il limite superiore dell'intervallo
;
; Output:
;   R0: 1 se MIN <= VALUE <= MAX
;       0 altrimenti
;-------------------------------------------------------------------------------

;	EXPORT value_is_in_a_range
;value_is_in_a_range FUNCTION
;
;	; R0 = VALUE
;	; R1 = MIN
;	; R2 = MAX
;	; R0 returns:
;	; 	- 1 if MIN <= VALUE <= MAX
;	; 	- 0 otherwise
;
;	; Save current SP for faster access to parameters in the stack
;	MOV 	r12, sp
;	; Save volatile registers
;	STMFD 	sp!, {r4-r8, r10-r11, lr}
;
;	; Compare VALUE with MIN
;	CMP 	R0, R1
;	BLO 	outOfRange 	; If VALUE < MIN, branch to outOfRange
;
;	; Compare VALUE with MAX
;	CMP 	R0, R2
;	BHI 	outOfRange 	; If VALUE > MAX, branch to outOfRange
;
;	; If VALUE is within the range
;	MOV 	R0, #1 		; Set R0 to 1 (true)
;	B 		exitFuncV 		; Branch to exit
;
;outOfRange
;	MOV 	R0, #0 		; Set R0 to 0 (false)
;
;exitFuncV
;	; Restore volatile registers
;	LDMFD 	sp!, {r4-r8, r10-r11, pc}
;
;	ENDFUNC
	
	;TODO: array sum
	
	;TODO: array average
	
	END	
