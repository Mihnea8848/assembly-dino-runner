; >>> CHROME DINO RUNNER GAME, BUILT IN ASSEMBLY <<< 
; Author: Mihnea8848 @ Department of Development, MSINC
; Version: 0.1 and probably final
; This project is supposed to be a spin-off of the Chrome
; offline Dino game, but built entirely in x86 Assembly.
; Was it hard to do? Oh yes. Will I ever attempt something
; like this again in raw assembly? Absolutely not.

; I added A LOT of comments because I have ADHD and can't
; remember what I did 5 minutes ago.

.model small ; debug fix, apparently we need a lot of resources
.stack 1000h ; also debug fix, make the stack big, I don't care about efficiency
.data
    dino_x   dw 20
    dino_y   dw 140    
    cactus_x dw 280
    cactus_y dw 142
    
    ; anim vars
    anim_counter  dw 0    
    anim_frame    db 0            
    current_dino_ptr dw 0 
    
    is_jumping db 0
    jump_velocity dw 0
    
    ; score vars
    score         dw 0    
    score_buf     db '00000$'
    
    include 'sprites.asm'

.code
main proc
    mov ax, @data
    mov ds, ax
    
START_GAME:
    ; init/reset vars
    mov score, 0
    mov dino_y, 140
    mov cactus_x, 300
    mov is_jumping, 0
    
    call SET_VIDEO_MODE

GAME_LOOP:
    call CLEAR_SCREEN_VGA
    
    ; input
    mov ah, 01h
    int 16h
    jz UPDATE_PHYSICS
    mov ah, 00h
    int 16h
    cmp al, 'x'
    je EXIT_GAME
    cmp al, ' '
    jne UPDATE_PHYSICS
    
    cmp is_jumping, 0
    jne UPDATE_PHYSICS
    
    ; jump
    mov is_jumping, 1
    mov jump_velocity, -12
    
    ; jump has sound, duh
    call SND_JUMP

UPDATE_PHYSICS:
    cmp is_jumping, 1
    jne MOVE_OBSTACLE
    mov ax, jump_velocity
    add dino_y, ax
    inc jump_velocity ; "gravity", if you can even call it that
    
    cmp dino_y, 140
    jle MOVE_OBSTACLE
    mov dino_y, 140
    mov is_jumping, 0

MOVE_OBSTACLE:
    sub cactus_x, 6
    cmp cactus_x, 0
    jg UPDATE_ANIMATION
    
    ; score
    inc score

    ; check if milestone (5 or multiple of)
    push ax
    push bx
    push dx
    
    mov dx, 0      
    mov ax, score
    mov bx, 5
    div bx         
    
    cmp dx, 0
    jne SKIP_POINT_SOUND
    
    ; point sound call
    call SND_POINT

SKIP_POINT_SOUND:
    pop dx
    pop bx
    pop ax

    mov cactus_x, 300 ; cactus reset, yes only one cactus, yes it just goes back to start, yes I am lazy

UPDATE_ANIMATION:
    cmp is_jumping, 0
    jne RESET_ANIM_PTR

    inc anim_counter
    cmp anim_counter, 3
    jl SET_PTR_FROM_FRAME

    mov anim_counter, 0
    xor anim_frame, 1
    jmp SET_PTR_FROM_FRAME

RESET_ANIM_PTR:
    mov anim_frame, 0

SET_PTR_FROM_FRAME:
    cmp anim_frame, 0
    je SET_FRAME_1
    mov current_dino_ptr, offset dino_run2
    jmp DO_COLLISION_CHECK

SET_FRAME_1:
    mov current_dino_ptr, offset dino_run1

DO_COLLISION_CHECK:
    call CHECK_COLLISION
    cmp ax, 1
    je GAME_OVER

    ; drawing
    mov si, current_dino_ptr
    mov bx, dino_x
    mov dx, dino_y
    mov cx, dino_w
    mov ax, dino_h
    call DRAW_SPRITE_VGA
    
    lea si, cactus
    mov bx, cactus_x
    mov dx, cactus_y
    mov cx, cactus_w
    mov ax, cactus_h
    call DRAW_SPRITE_VGA
    
    call DRAW_SCORE

    ; delay
    mov cx, 0
    mov dx, 9000h
    mov ah, 86h
    int 15h

    jmp GAME_LOOP

GAME_OVER:
    mov ah, 00h
    int 16h
    jmp START_GAME 

EXIT_GAME:
    mov ax, 0003h
    int 10h
    mov ax, 4c00h
    int 21h
main endp

include 'graphics.asm'
include 'logic.asm'
include 'score.asm'
include 'sound.asm'

end main