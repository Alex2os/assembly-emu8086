org 100h

.model small

.data

temp db 0 ; this is just a temporary variable. this is used later in the code. 

.code

   mov al, 41h ; 41h in this case is the letter A in uppercase.
   
   print_letter:
   
   ; print each character in teletype mode 
   mov ah, 0eh
   int 10h
   
   cmp al, 5Ah ; when we have reached the 5Ah it means that we have printed the "Z" uppercase letter, so we finish the program.
   je stop     ; stop if reached the 5Ah value
   
   ; in this part we use the previously declared temp variable to print a "-" between the words. we have to do this, as when printing-
   ; the al register is the one that has to contain what we want to print.
   
   mov temp, al ; we assign the current value of al to temp
   mov al, '-'  ; then we put the '-' inside the al register to print it.
   
   mov ah, 0eh ; we print the '-'
   int 10h
   
   mov al, temp ; then after that we reassign the temp value to the al register, so nothing changes.
   
   inc al ; we increase al after all the instructions done.
   
   jmp print_letter

stop:
ret