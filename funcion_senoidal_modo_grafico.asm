org 100h

.model small

.stack 100h

.data

; tabla de la funcion senoidal para poder dibujar la grafica (arreglo)
tabla_funcion db 0, 4, 9, 13, 17, 22, 26, 30, 34, 38, 41, 44, 47, 49, 50, 51, 52, 52, 51, 50, 49, 47, 44, 41, 38, 34, 30, 26, 22, 17, 13, 9, 4, 0, -4, -9, -13, -17, -22, -26, -30, -34, -38, -41, -44, -47, -49, -50, -51, -52, -52, -51, -50, -49, -47, -44, -41, -38, -34, -30, -26, -22, -17, -13, -9, -4, 0, 4

.code

main proc
    mov ax, @data
    mov ds, ax
    
    ; modo grafico
    mov ah, 0
    mov al, 13h
    int 10h

    mov cx, 0           
    mov bx, 0
             

dibujar_funcion:
    mov al, [tabla_funcion + bx]  ; obtener el valor del seno que sigue y guardarlo en el registro de al
    cbw ; extender a word, lo que hace que el numero en al se pase a ax
    add ax, 100 ; en esta parte ya tenemos el valor en ax, y le ponemos 100 (mitad de la pantalla). por lo que el valor final estara puesto en la mitad de la pantalla, mas el valor de la tabla de seno.
    mov dx, ax ; ahora asignamos el valor de ax a dx para la posicion en Y

    mov ah, 0Ch                
    mov al, 13 ; reasignamos al para el color del punto
    mov bh, 0
    int 10h ; dibujamos el pixel

    inc cx ; incrementamos x
    inc bx ; incrementamos bx (lo usamos para el arreglo de tabla_seno)
    cmp bx, 66 ; si el valor de bx = 66 (final de la tabla) reseteamos bx  seguimos con el ciclo. 
    je resetear_bx ; si bx ya llego a 66, reseteamos el registro                                           
    
    cmp cx, 320 ; comparamos cx con el tamaño de la pantalla (en este caso es 320). si ya llego, entonces terminamos el programa
    je salir_programa
    
    jmp dibujar_funcion ; seguimos con el ciclo mientras cx no llegue a 320

resetear_bx:
mov bx, 0
jmp dibujar_funcion

salir_programa:
    mov ax, 4C00h               
    int 21h
    
main endp
end mainmain
