org 100h

.model small

.data
   
   msg db "Javier Ledesma", 0 ; there's no need to put a "$" simbol here with 24h, as we are using another way to print the characters.
   
.code

     mov si, 0 ; in this case we can use si as our index register. this will help us iterate through our array, which in this case is our msg db.
     
     
     get_char:
        mov al, msg[si]
        
        cmp al, 0 ; basically, with the cmp function we compare two values. in this case we compare al (the register which contains our character)-
                  ; to zero. if it's zero, then we end the printing.
        ; if then we get that al == 0, then the ZF flag will get activated. this will mean that its value will be 1. here comes the second part:
        
        je stop_program ; the je is a comparison with the ZF flag. if ZF is equal to zero, then this will not activate. but if the flag is set to 1, then this will activate. this will happen when we have reached the end of our string.
        
        mov ah, 0eh ; the 0eh function means that we will print a character in teletype mode. we print a character and move the cursor forward (to print more characters)
                    ; this function is very useful when printing individual characters.
        
        int 10h     ; as we have selected the 0eh function, we just call the interruption with 10h, and with this we can print the character.
        
        inc si      ; with the inc function (increment) we can increment the value of our index register, si. in this case this would be like doing si++, so we increase its value by one
        
        jmp get_char ; the jmp function allows us to get to a piece or block of code again. this can function like an iteration, just as we do here.
                     ; when a character has printed correctly, then iterate again, until hit the condition of the je, that is when we stop the program and this iteration.
     
     
     
     stop_program:
     ret ; we return and end the program.
           

