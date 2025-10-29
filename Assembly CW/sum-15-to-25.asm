; Program: Add numbers from 15 to 25 using a loop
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
    MOV AX, 15        ; start from 15
    MOV BX, 0         ; accumulator

ADD_LOOP:
    ADD BX, AX        ; BX = BX + AX
    INC AX            ; AX = AX + 1
    LOOP ADD_LOOP     ; repeat until CX = 0

    MOV SUM, BX

    ; Exit to DOS
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN
