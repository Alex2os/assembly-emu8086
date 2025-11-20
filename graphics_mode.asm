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
    mov dx, 100 
    mov bh, 0
    mov cx, 50 

ciclo:
    int 10h ; instruction to draw
    inc cx ; each time we increment the cx register so the x-axis goes incrementing
    inc si ; this is just a control variable to know when to increment y axis. every time si is equal to 2 we increment y.

    cmp si, 2
    je incrementar_y

    cmp cx, 150
    jbe ciclo ; in this case we can use jbe to prevent the program to jump to salir_programa, so if cx != 100 it returns to ciclo.  

    jmp salir_programa

incrementar_y:
    inc dx
    mov si, 0
    jmp ciclo


salir_programa:
mov ax, 4C00h ; remember to use this register and value to return or leave the program correctly. otherwise it ends but doesn't return.
int 21h
ret
    
    
main endp

end
