;
; ====================================================================
;                EXAMEN 25B Programacion Bajo Nivel
;                Codigo del alumno: 220419261
;                Fecha de generación: 2025-11-20 15:26:53
; ====================================================================

; Condiciones:
; ------------------------------------------------------------
; Figura a implementar:     Rectángulo
; Color (0-255):            2
; Tamaño base:              34
; Coordenada X inicial:     143
; Coordenada Y inicial:     83
; Grosor de línea:          3
; Estilo de línea:          Continuo
; Relleno:                  Tienes suerte esta condicion es OPCIONAL pero si la cumples PUNTO EXTRA
; Tecla del programa:       TERMINAR
; ------------------------------------------------------------

; Instrucciones:
; 1. Completar únicamente las partes indicadas.
; 2. Implementar la figura asignada usando INT 10h.
; 3. No borrar ninguna parte de esta plantilla.
; 4. El programa debe correr en emu8086.
; 5. Se permite declarar variables adicionales solo en .data.

.model small ;depende del que necesites
.stack 100h; agregar tamaño segun tu criterio ejemplo "200h"

.data
;anexar variables aqui

.code
main_code PROC

    mov ax, @data
    mov ds, ax
   
    mov bx, 0
    
    ; activar modo grafico
    mov ah, 0
    mov al, 13h
    int 10h
    
    mov ah, 0Ch ; dibujar pixel
    mov al, 2 ; color 2
    mov cx, 143 ; coordenada inicial X 143
    mov dx, 83 ; coordenada inicial Y 83
    mov bh, 0 ; dejamos bh en cero   

ciclo_rectangulo:
int 10h

cmp bx, 0
je incrementar_x

cmp bx, 1
je decrementar_x

comparar_x:

cmp cx, 176 ; limite de x o base es 34 (143 + 34 - 1. el 143 cuenta como pixel dibujado o inclusivo.)
je bx_dec

cmp cx, 143
je bx_inc

comparar_y: 

cmp dx, 71 ; limite de la altura seleccionado (opcional)
je salir_programa

jmp ciclo_rectangulo 







incrementar_x:
inc cx
jmp comparar_x

decrementar_x:
dec cx
jmp comparar_x



bx_dec:
mov bx, 1

int 10h
dec dx

jmp comparar_y

bx_inc:
mov bx, 0

int 10h 
dec dx

jmp comparar_y



salir_programa:
mov ah, 00h ; esperar (tecla de programa)
int 16h

mov ax, 4C00h
int 21h   


;------------------------------------------------------------
; MODO GRAFICO 13h
;------------------------------------------------------------
;------------------------------------------------------------
; IMPLEMENTACIÓN DE LA FIGURA ASIGNADA
; Parámetros disponibles:
;     Figura:        Rectángulo
;     Color:         2
;     Tamaño:        34
;     X inicial:     143
;     Y inicial:     83
;     Grosor:        3
;     Estilo:        Continuo
;     Relleno:       Tienes suerte esta condicion es OPCIONAL pero si la cumples PUNTO EXTRA
;------------------------------------------------------------


main_code ENDP
END