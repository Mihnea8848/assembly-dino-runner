; GRAPHICS MODULE, version 0.8
; This module has caused me great pain and suffering...
; but at last, I have managed to get basic graphics working... somewhat, it's still buggy.
; Uses VGA 320x200, 256 colors mode (Mode 13h)


SET_VIDEO_MODE proc
    mov ax, 0013h    ; VGA 320x200, 256
    int 10h
    mov ax, 0A000h
    mov es, ax
    ret
SET_VIDEO_MODE endp

; draw sprite in SI at X=BX, Y=DX
DRAW_SPRITE_VGA proc
    push ds
    
    ; dimensions storage
    mov cs:[curr_x], bx
    mov cs:[curr_y], dx
    mov cs:[spr_w], cx
    mov cs:[spr_h], ax
    
    xor ch, ch
    mov cx, cs:[spr_h]
    
ROW_LOOP:
    push cx
    mov cx, cs:[spr_w] ; loop Cols
    mov bx, cs:[curr_x]
    
COL_LOOP:
    lodsb            ; load pixel from data into AL, 0 / 1
    
    ; transparency Check
    cmp al, 0        
    je SKIP_PIXEL
    
    ; memory address calculation
    push ax
    push dx
    mov ax, 320
    mul word ptr cs:[curr_y]
    add ax, bx
    mov di, ax
    pop dx
    pop ax
    
    ; pixel drawing
    mov al, 0        ; force color black, I was stupid :))
    stosb            ; draw on screen
    
SKIP_PIXEL:
    inc bx
    loop COL_LOOP
    
    inc word ptr cs:[curr_y]
    pop cx
    loop ROW_LOOP
    
    pop ds
    ret
    
    ; local vars
    curr_x dw 0
    curr_y dw 0
    spr_w  dw 0
    spr_h  dw 0
DRAW_SPRITE_VGA endp

CLEAR_SCREEN_VGA proc
    xor di, di       ; start at beginning of video memory
    mov cx, 64000    ; 320 x 200 pixels
    mov al, 15       ; white 15
    rep stosb        ; fill all screen
    ret
CLEAR_SCREEN_VGA endp

FILL_RECT_VGA proc
    push ds
    push es
    push si
    push di
    push cx
    push ax
    push bx
    push dx
    
    ; save dimensions (stack / registers)
    mov cs:[rect_x], bx
    mov cs:[rect_y], dx
    mov cs:[rect_w], cx
    mov cs:[rect_h], ax
    
    ; video mem. setup
    mov ax, 0A000h
    mov es, ax
    
    mov cx, cs:[rect_h]
    
RECT_ROW_LOOP:
    push cx
    
    ; starting mem. address for current row (offset = (CurrentY * 320) + StartX)
    mov ax, 320
    mul word ptr cs:[rect_y]
    add ax, cs:[rect_x]
    mov di, ax
    
    ; draw row
    mov cx, cs:[rect_w]
    mov al, 15        ; white 15
    rep stosb
    
    ; next row
    inc word ptr cs:[rect_y]
    pop cx
    loop RECT_ROW_LOOP
    
    pop dx
    pop bx
    pop ax
    pop cx
    pop di
    pop si
    pop es
    pop ds
    ret
    
    ; vars
    rect_x dw 0
    rect_y dw 0
    rect_w dw 0
    rect_h dw 0
FILL_RECT_VGA endp