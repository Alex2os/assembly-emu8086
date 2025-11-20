.model small
.stack 100h

.data

.code

main proc
    mov ax, @data
    mov ds, ax
    mov si, 0 
    
    ; this part is just to set the graphics mode.
    mov ah, 0
    mov al, 13h
    int 10h
    ;
    
    ; this part is to draw a test circle in the screen. this is why we get a dot when starting the program in the upper right part of the screen.
    mov ah, 0Ch ; we move this to ah to indicate we want to draw.
    mov al, 2 ; al is for the color of the points that we are drawing.
    mov cx, 100 ; x axis
    mov dx, 50 ; y axis
    mov bh, 0 ; we keep bh in zero.
    int 10h
    
    ; we assign some values to start drawing in our function or code block below (ciclo)
    mov ah, 0Ch
    mov al, 10
    mov dx, 150 
    mov bh, 0
    mov cx, 50 

ciclo:
    int 10h
    inc cx
    
    inc si
    

    cmp cx, 90 ; 130 is the limit, so half is 90
    je prep_ciclo_2
    
    cmp si, 2
    je dec_y_1
    
    jmp ciclo 
    
prep_ciclo_2:
mov si, 0
jmp ciclo_2
    
ciclo_2:
int 10h
inc cx

inc si

cmp cx, 130
je prep_ciclo_3

cmp si, 2
je inc_y_2

jmp ciclo_2


prep_ciclo_3:
mov si,0 
jmp ciclo_3

ciclo_3:
int 10h
dec dx

inc si

cmp cx, 110
je prep_ciclo_4

cmp si, 2
je dec_x_3

jmp ciclo_3


prep_ciclo_4:
mov si, 0
jmp ciclo_4

ciclo_4:
int 10h
inc cx

inc si

cmp cx, 150
je ciclo_5

cmp si, 2
je dec_y_4

jmp ciclo_4

ciclo_5:
int 10h
dec cx

cmp cx, 105
je prep_ciclo_6

jmp ciclo_5


prep_ciclo_6:
mov si,0
jmp ciclo_6

ciclo_6:
int 10h
dec dx

inc si

cmp cx, 90
je prep_ciclo_7

cmp si, 2
je dec_x_6

jmp ciclo_6

prep_ciclo_7:
mov si, 0
jmp ciclo_7

ciclo_7:
int 10h
inc dx

inc si

cmp cx, 75
je prep_ciclo_8

cmp si, 2
je dec_x_7
           
jmp ciclo_7

prep_ciclo_8:
mov si,0
jmp ciclo_8 

ciclo_8:
int 10h
dec cx

cmp cx, 30
je prep_ciclo_9

jmp ciclo_8    


prep_ciclo_9:
mov si,0
jmp ciclo_9

ciclo_9:
int 10h
inc cx

inc si

cmp cx, 70
je prep_ciclo_10

cmp si, 2
je inc_y_9

jmp ciclo_9

prep_ciclo_10:
mov si,0
jmp ciclo_10

ciclo_10:
int 10h
inc dx

inc si

cmp cx, 50
je salir_programa

cmp si, 2
je dec_x_10

jmp ciclo_10


salir_programa:
mov ax, 4C00h ; remember to use this register and value to return or leave the program correctly. otherwise it ends but doesn't return.
int 21h

dec_y_1:
dec dx
mov si, 0
jmp ciclo

inc_y_2:
inc dx
mov si, 0
jmp ciclo_2

dec_x_3:
dec cx
mov si, 0
jmp ciclo_3

dec_y_4:
dec dx
mov si, 0
jmp ciclo_4

dec_x_6:
dec cx
mov si, 0
jmp ciclo_6

dec_x_7:
dec cx
mov si, 0
jmp ciclo_7

inc_y_9:
inc dx
mov si, 0
jmp ciclo_9

dec_x_10:
dec cx
mov si,0
jmp ciclo_10
    
    
main endp

end
