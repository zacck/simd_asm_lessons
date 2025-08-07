; an example loop
mov r0q, 3 
.loop
	dec r0q 
	jmp .loop


; a loop with a flag
mov roq, 3
.loop
	; do something 
	dec r0q
	jg  .loop ; jump if greater than zero
		  ; dec sets the FLAGs based on the value of r0q 
		  ; after the instruction
		  ; imitates a while loop 



; for loop imitation 
xor r0q, r0q 		; sets a register to 0
.loop			; labels the loop
	; do something 
	inc  r0q	; increments the register 
	comp r0q, 3	; compares register value to 3 effectively by subtracting, does not store the result
			; and sets Flags
	jl   .loop ; jump if (r0q - 3) < 0 i.e (r0q < 3)


; CONSTANTS

SECTION_RODATA 				; specifies this is read only

constants_1: db 1,2,3,4              	;declare an array of bytes {1,2,3,4}
constants_2: times 2 dw  4,3,2,1	;uses times 2 macro to repeat the declared words {4,3,2,1,4,3,2,1}
					; these labels can be used in loads but not stores

; offsets which are the distance in bytes between elements in memory
; in c the compiler will find  these for us but in asm we have to calculate it ourself 


; below is how we calculate memory addresses 

[base + scale * index + disp]

; base usually a GPR holding a pointer 
; scale can be 1,2,3,4 1 is default 
; index usually a GPR holding a loop counter 
; disp is a displacement into the offsert
