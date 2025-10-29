; Program: Add numbers from 25 down to 15 using a decrementing loop
; Assembler: MASM/TASM syntax

.MODEL SMALL
.STACK 100H
.DATA
    SUM DW 0
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV CX, 11        ; (25 - 15 + 1)
    MOV AX, 25        ; start from 25
    MOV BX, 0         ; accumulator

ADD_LOOP:
    ADD BX, AX        ; BX = BX + AX
    DEC AX            ; AX = AX - 1
    LOOP ADD_LOOP     ; repeat until CX = 0

    MOV SUM, BX

    ; Exit to DOS
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN
