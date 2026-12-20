
.MODEL SMALL
.STACK 100H

.DATA

titleMsg DB 13,10,'===== SUPERMARKET BILLING SYSTEM =====',13,10,'$'

menuMsg DB 13,10,'----- PRODUCT LIST -----',13,10
        DB '1. Milk       - Rs. 50',13,10
        DB '2. Bread      - Rs. 30',13,10
        DB '3. Eggs       - Rs. 20',13,10
        DB '4. Rice       - Rs. 100',13,10
        DB '5. Sugar      - Rs. 80',13,10
        DB '0. Finish Billing',13,10,'$'

choiceMsg DB 13,10,'Enter product ID: $'

quantityMsg DB 13,10,'Enter quantity (1-9): $'

invalidMsg DB 13,10,'Invalid input! Try again.',13,10,'$'

costMsg DB 13,10,'Product cost: Rs. $'

totalMsg DB 13,10,13,10,'===== FINAL BILL =====',13,10
         DB 'Total payable: Rs. $'

byeMsg DB 13,10,'Thank you for shopping!',13,10,'$'

total DW 0
itemCost DW 0

.CODE

MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    LEA DX, titleMsg
    MOV AH, 09H
    INT 21H

MENU:

    LEA DX, menuMsg
    MOV AH, 09H
    INT 21H

    LEA DX, choiceMsg
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H

    CMP AL, '0'
    JE BILL

    CMP AL, '1'
    JE MILK

    CMP AL, '2'
    JE BREAD

    CMP AL, '3'
    JE EGGS

    CMP AL, '4'
    JE RICE

    CMP AL, '5'
    JE SUGAR

    JMP INVALID

MILK:
    MOV BX, 50
    JMP GET_QUANTITY

BREAD:
    MOV BX, 30
    JMP GET_QUANTITY

EGGS:
    MOV BX, 20
    JMP GET_QUANTITY

RICE:
    MOV BX, 100
    JMP GET_QUANTITY

SUGAR:
    MOV BX, 80

GET_QUANTITY:

    LEA DX, quantityMsg
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H

    CMP AL, '1'
    JB INVALID

    CMP AL, '9'
    JA INVALID

    SUB AL, '0'

    MOV CL, AL
    MOV CH, 0

    MOV AX, BX
    MUL CX

    MOV itemCost, AX
    ADD total, AX

    LEA DX, costMsg
    MOV AH, 09H
    INT 21H

    MOV AX, itemCost
    CALL PRINT_NUMBER

    JMP MENU

INVALID:

    LEA DX, invalidMsg
    MOV AH, 09H
    INT 21H

    JMP MENU

BILL:

    LEA DX, totalMsg
    MOV AH, 09H
    INT 21H

    MOV AX, total
    CALL PRINT_NUMBER

    LEA DX, byeMsg
    MOV AH, 09H
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP

PRINT_NUMBER PROC

    MOV BX, 10
    MOV CX, 0

    CMP AX, 0
    JNE CONVERT

    MOV DL, '0'
    MOV AH, 02H
    INT 21H
    RET

CONVERT:

    MOV DX, 0
    DIV BX

    PUSH DX
    INC CX

    CMP AX, 0
    JNE CONVERT

DISPLAY:

    POP DX

    ADD DL, '0'

    MOV AH, 02H
    INT 21H

    LOOP DISPLAY

    RET

PRINT_NUMBER ENDP

END MAIN
