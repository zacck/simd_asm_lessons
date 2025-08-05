%include "x86inc.asm"		;header to make things simpler

SECTION .text			; denotes the executabler code as opposed to .data for constants

		
INIT_XMM sse2			;static void add_values(uint8_t *src, const uint_8 *src2)
				;use XMM registers and the sse22 instruction set
cglobal add_values, 2, 2, 2, src, src2 	; defines a C function add_values 
				    	; with 2 params, using 2 GPRs, we need 2 XMM registers, using these param labels
	movu m0, [srcq]		; move 128(q suffix) bits from srcq to a GPR such as R0 also known as load
	movu m1, [src2q] 	; move 128 bits from srcq2 to a GPR

	paddb m0, m1		; p-add-b p for packed add i.e vectors,  b for bytewise 

	movu [srcq], m0		; write the data back to the srcq poinrter i.e store

	RET			; denotes that the function returns

