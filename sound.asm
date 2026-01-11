; SOUND MODULE, version 0.2
; This just plays simple sound effects using PC speaker
; I TRIED to replicate the Chrome Dino Game sounds, but it's not perfect, close though.

; Jump Sound (~340Hz)

SND_JUMP proc
    push ax
    push bx
    push cx
    push dx

    ; set freq, higher Divisor = lower pitch... apparently
    mov bx, 3500
    call SND_ON

    ; duration
    mov cx, 0
    mov dx, 0EA60h
    mov ah, 86h
    int 15h

    call SND_OFF

    pop dx
    pop cx
    pop bx
    pop ax
    ret
SND_JUMP endp

; Point Sound (~800Hz for one point, ~1200Hz for 5)

SND_POINT proc
    push ax
    push bx
    push cx
    push dx

    ; 1 point
    mov bx, 1491
    call SND_ON

    ; duration
    mov cx, 1
    mov dx, 86A0h
    mov ah, 86h
    int 15h

    ; 5 points
    mov bx, 994
    call SND_ON

    ; duration
    mov cx, 2
    mov dx, 49F0h
    mov ah, 86h
    int 15h

    call SND_OFF

    pop dx
    pop cx
    pop bx
    pop ax
    ret
SND_POINT endp

; sound on / off

SND_ON proc
    mov al, 10110110b
    out 43h, al
    mov ax, bx
    out 42h, al
    mov al, ah
    out 42h, al
    in al, 61h
    or al, 00000011b
    out 61h, al
    ret
SND_ON endp

SND_OFF proc
    in al, 61h
    and al, 11111100b
    out 61h, al
    ret
SND_OFF endp