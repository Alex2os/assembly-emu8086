org 100h

.model small

.data

.code
     
    mov al, '0' ; in this case we start the al from the '0'. we will be printing character by character.
    mov si, 0   ; the si register will help us to count the numbers from 0 through 9.
    
    
    print_number:
     cmp si, 10 ; we first compare if the si register is equal to 10, as if it's equal to that then we stop printing.
     je stop    ; if si == 10, then stop the program. 
     
     mov ah, 0eh ; this is to print the current character in al, as seen in the hello world example.
     int 10h
     
     inc al ; we can increment al, so the value in the register from '0' with inc would be now '1'. this is how we increment the numbers.
     inc si ; we also increment the value in si.
     
     jmp print_number ; loop again through the print_number block.

stop:
ret