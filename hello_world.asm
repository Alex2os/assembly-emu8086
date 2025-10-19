org 100h

.model small 

.data ; data is where we declare all our variables and stuff.
; first we declare our "variable" which will be msg.
; in this case, we first assign the name, then we put the prefix.
; the prefix is db, which is Define Byte. this allows us to specify a value, in this case an string, which is our hello world.
; then we put what we want our msg to contain. we want the "hello, world"
; at the end there's a , 24h. 24h = $, which is a symbol we need for when printing this string. later we will see this.

   msg db "Hello, World!", 24h ; practically, every string should have 24h.

.code ; in the code section of the program, we put all the code that we will be doing.
   mov dx, offset msg ; we need to move our msg, in this case using "offset msg". with this we specify that we want to move that variable to the-
                      ; dx register from the beggining of msg. 
                       
   mov ah, 09h        ; we now specify which function we want to execute to the ah register. in this case we want the 09h function, which-
                      ; would be for printing a string.
   int 21h            ; to execute the previous function we wanted, we use int 21h, just as we see here.
   
   ; we have to say that the 09h function expects the dx register to contain a string, and also this function will print each character-
   ; until hit the "$" symbol, just as we put above in our msg variable at the ned.
   
   mov ah, 0          ; to end, here's a little extra function, we select function zero, which is the read keyboard and input.
   int 16h            ; instead of int 21h, the zero is the function for the 16h. so the program will wait, just like a gecth() from c or c++.

ret ; ret is just to return, like in c and c++ where we use return 0; 
