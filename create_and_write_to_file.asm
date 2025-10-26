

org 100h

.model small

.data

msg_to_write db "Hello, world!", 0 ; this is the text to write into our file that we will create. in this case it's not necessary to specify an end, but we put zero anyways.

file_to_create db "example.txt", 0 ; we have to put a zero as the ending, so it works with the instructions in the code.

error_msg db "The file couldn't be created.", 24h ; error msg in case if the file couldn't be created.
created_msg db "The file was created correctly.", 24h ; this is just a message in case the file has been created correctly.

handler_file dw ? ; the handle in this case is to use this as reference to our file. when we call the function to create the file, we don't have access to it normally, so we use a handler for that file instead, which will be saved in this variable.
; in this case we use dw (define word), as in this case with dw we can save up to 16 bits in this variable. this is just good for the value of our handler.
; in the case for the "?" at the end of the declaration, means that the variable is not initialized, but there will be space in memory for it.


.code

mov ah, 3Ch ; this is the function to create a file.
mov cx, 0 ; with this we specify that we want a normal attribute (0). this means that there will not be any special attributes for the file itself, like read-only, hidden, etc.  

mov dx, offset file_to_create ; we move the variable of the file to the dx register, to then call the instruction to create the file with int 21h.
int 21h ; we call the instruction so we create the file.

jc file_not_created ; with jc we check if the CF flag (carry flag) is set to one, as if it's one then means an error has ocurred, so we show the error_msg.

mov handler_file, ax ; now the direction or the way in which we will access the file will be saved in the ax register. we move it to our handler, so we can use our file later to write to it or other stuff.

jmp file_created ; we have to use jmp here to jump to the file_created in case everything went correctly. in case we don't do this, then the code will fall on the file_not_created code block, even if the file has been created correctly.


; the code blocks following are just to output if the file has created correctly or not.
file_not_created:
mov dx, offset error_msg
mov ah, 09h
int 21h

jmp exit_program ; we exit the program in case the file was not created correctly.

; in case the file was created correctly, then show a msg and also start the writing code block from this part.
file_created:
mov dx, offset created_msg
mov ah, 09h
int 21h

jmp write_to_file

write_to_file:
               
mov cx, 13 ; first of all, we need to specify the amount of bytes that will be written in the file. in this case we want 13, as the string or variable has 13 characters (remember our vsriable contains "Hello, World!", if we count we obtain 13 characters)             
mov dx, offset msg_to_write ; in the dx register we specify what we want to write. in this case, our msg or whatever we want to write. remember to use offset to select our variable from the start of it correctly.
mov bx, handler_file ; in the bx we move our handler_file, so that is our file we will be using to write in.
mov ah, 40h ; we use the 40h instruction in the ah register to specify we want to write to file or device, in this case it's a file.
int 21h ; we make the interruption or instruction, and we write to the file.

; after doing the writing, we can check our file in the route: "C:/emu8086/MyBuild", there will be the files we create from here in the code.

jmp exit_program ; we exit the program after doing all of the process and writing to the file.



exit_program:
ret 
