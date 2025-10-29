; factorial function in assembly
; Input: integer n (from C)
; Output: factorial (returned in AX)

.MODEL SMALL
.STACK 100H
.CODE
PUBLIC FACTORIAL    ; make label visible to C

FACTORIAL PROC NEAR
    PUSH BP
    MOV BP, SP
    MOV AX, [BP+4]  ; get argument n

    CMP AX, 1
    JBE BASE_CASE   ; if n <= 1, return 1

    DEC AX
    PUSH AX
    CALL FACTORIAL  ; recursive call factorial(n-1)
    POP CX          ; clean stack

    MOV BX, [BP+4]  ; BX = n
    MUL BX          ; AX = AX * BX
    JMP END_FUNC

BASE_CASE:
    MOV AX, 1

END_FUNC:
    POP BP
    RET
FACTORIAL ENDP
END
