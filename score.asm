; SCORE DISPLAY MODULE, version 0.1
; Here I tried to make some sort of scoring system that displays the score at the top-right
; ... I tried to add more fancy things, like High Score, but I gave up :))
; RAW assembly is not made for this, or maybe I'm just not made for this

DRAW_SCORE proc
    mov ax, score
    mov bx, 10
    mov cx, 0 ; digit counter
    cmp ax, 0 ; edge case(if score 0, push 0 once)
    jne EXTRACT_DIGITS
    push 0
    inc cx
    jmp SETUP_PRINT_POS

EXTRACT_DIGITS:
    mov dx, 0
    div bx ; AX / 10, AX=quotient, DX=remainder
    push dx ; save the remainder
    inc cx
    cmp ax, 0
    jne EXTRACT_DIGITS

SETUP_PRINT_POS:
    mov bx, 280
    mov dx, 10

PRINT_LOOP:
    pop ax
    add al, '0'
    push cx
    push bx
    push dx

    call PRINT_CHAR_TRANSPARENT

    pop dx
    pop bx
    add bx, 8 ; forward 8 pixels for next
    pop cx
    loop PRINT_LOOP
    ret

DRAW_SCORE endp

PRINT_CHAR_TRANSPARENT proc
    push ds
    push es
    push si
    push di
    push cx
    push ax ; save char

    mov ax, 1130h  
    mov bh, 06h
    int 10h

    pop ax
    mov ah, 0
    sub al, 0
    mov si, 16
    mul si
    add bp, ax

    mov cx, 16
    mov si, dx

ROW_LOOP_CHAR:
    mov al, es:[bp] ; load bitmask
    inc bp
    push cx
    mov cx, 8
    mov di, bx

COL_LOOP_CHAR:
    test al, 10000000b ; check left-most bit
    jz SKIP_DRAW_DOT

    push ax
    push bx
    push dx
    push es

    mov ax, 0A000h
    mov es, ax

    mov ax, 320
    mul si ; AX = Y * 320 (SI is Y)
    add ax, di ; add X
    mov bx, ax
    mov al, 0 ; black
    mov es:[bx], al

    pop es
    pop dx
    pop bx
    pop ax

SKIP_DRAW_DOT:
    shl al, 1
    inc di
    loop COL_LOOP_CHAR
    pop cx
    inc si
    loop ROW_LOOP_CHAR

    pop di
    pop cx
    pop si
    pop es
    pop ds
    ret

PRINT_CHAR_TRANSPARENT endp