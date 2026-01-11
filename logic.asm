; LOGIC MODULE, version 0.3
; Here I tried to make some primitive collision detection between the Dino and Cactus
; Key word I tried, I still don't think raw assembly is made for this :))

CHECK_COLLISION proc
    ; Dino Right < Cactus Left
    mov ax, dino_x
    add ax, dino_w
    cmp ax, cactus_x
    jl NO_HIT
    
    ; Dino Left > Cactus Right
    mov ax, cactus_x
    add ax, cactus_w
    cmp dino_x, ax
    jg NO_HIT
    
    ; Dino Bottom < Cactus Top
    mov ax, dino_y
    add ax, dino_h
    cmp ax, cactus_y
    jl NO_HIT
    
    ; HIT! Kill that dino >:)
    mov ax, 1
    ret

NO_HIT:
    mov ax, 0
    ret
CHECK_COLLISION endp