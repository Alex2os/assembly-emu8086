

org 100h

.model small

.data

line_space db 0dh, 0ah, 24h ; just a variable to print a line space whenever we want.

coincidence_counter db 0 ; a variable to count the coincidences of the text that is inside the file.
      
character_from_file db ? ; variable to save the characters that we obtain from the file created, one by one in this case.
      
msg_to_write db "Hello, world!", 0 ; this is the text to write into our file that we will create. in this case it's not necessary to specify an end, but we put zero anyways.

file_to_create db "example.txt", 0 ; we have to put a zero as the ending, so it works with the instructions in the code.

error_msg db "The file couldn't be created.", 24h ; error msg in case if the file couldn't be created.
created_msg db "The file was created correctly.", 24h ; this is just a message in case the file has been created correctly.
coincidences_msg db "Coincidences for the letter 'l': ", 24h ; this is a msg for the coincidences, when we are printing them almost at the end of the program.
not_erased_file_msg db "The file couldn't be erased.", 24h ; this is an error message if the file couldn't be erased at the end of the program.
erased_file_msg db "The file has been erased.", 24h ; a msg if the file has been erased correctly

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

mov dx, offset line_space
mov ah, 09h
int 21h


jmp exit_program ; we exit the program in case the file was not created correctly.

; in case the file was created correctly, then show a msg and also start the writing code block from this part.
file_created:
mov dx, offset created_msg
mov ah, 09h
int 21h

mov dx, offset line_space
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

jmp open_file ; we have to open the file before reading it. it seems like we can write to file without opening it, but if we want to read we first need to open it.

open_file:
mov al, 0 ; in the al register we specify the access mode, in this case it's read, so the value is zero.
mov dx, offset file_to_create ; we specify the address or name of the file. in this case we just put the file_to_create variable here, to specify we want to read this file that already exists.
mov ah, 3dh ; instruction to open file, in this case 3dh
int 21h ; we call the interruption to open the file.
mov handler_file, ax ; we also save the file handler in our handler variable, which the handler is stored in the ax register.

jmp read_file_loop ; after opening the file correctly, then we go for the read_file_loop, where we will be iterating through the file to check for the coincidences.

read_file_loop:

mov bx, handler_file ; in the bx we specify our file handler
mov cx, 1 ; we specify in the cx register the amount of bytes that we will read at once. in this case it's one per iteration, so one here.
mov dx, offset character_from_file ; we specify in the dx register where to save the character read from the file. in this case we save it in the character_from_file variable. there will be the characters saved when read the file.
mov ah, 3fh ; we then assign the instruction to read a file, in this case is 3fh.
int 21h ; then we just do the interruption to get the character.

; something to mention here is that whenever we extract characters from the file, the "index" of where we left the file will be saved automatically, so no need to have an index variable. the system does it automatically so it's easier for us.

cmp ax, 0 ; in this case we compare ax, as after calling the interruption in ax are the total bytes read. in case the amount is zero, then means zero bytes read, so too means that the text of the file has ended, so we can call the next function and end this loop.
je print_coincidences ; in case we are in the last character, then print the coincidences found.

; this part is just to print the current character that we are extracting from the file, to check if it's ok or not. just a debugging part. 
mov al, character_from_file
mov ah, 0eh
int 10h

cmp character_from_file, 'l' ; we compare the word for a specific character, and if it is equal to that character then we add to the coincidence counter. 
je add_coincidence

jmp read_file_loop ; at the end of checking everything and comparing values, we call another time the loop, until the text in the file ends.


add_coincidence: ; every time we find a coincidence, we add one to the variable that counts the coincidences so at the end we have the value.

inc coincidence_counter ; increase the variable that counts the coincidences

jmp read_file_loop ; go again in the loop to find more coincidences or end the program.


print_coincidences: ; in here we just print the number of coincidences found in the word of the file that we read.

; we print a line space before printing the coincidences.
mov dx, offset line_space
mov ah, 09h
int 21h

; and then we print some extra messages for the coincidences.
mov dx, offset coincidences_msg
mov ah, 09h
int 21h

; print coincidences. in the counter we have the number of coincidences.
mov al, coincidence_counter
add al, '0'

mov ah, 0eh
int 10h

; line space
mov dx, offset line_space
mov ah, 09h
int 21h

jmp erase_created_file ; after printing the coincidences, now we erase the file.

; in this part we erase the file that we created
erase_created_file:

mov dx, offset file_to_create ; we specify the name of the file, in this case our variable has it.
mov ah, 41h ; we use 41h to tell the program we want to erase the file
int 21h ; then we do the interruption

jc delete_file_error ; if everything went correct, CF (carry flag) will be zero, so this will not activate if so. if not, then CF will be 1, so this will activate, telling the program that the file couldn't be erased and we put a message to show this.

; if there was no error, then show the erased_file_msg and finally end the program.
mov dx, offset erased_file_msg
mov ah, 09h
int 21h

jmp exit_program


delete_file_error:

mov dx, offset not_erased_file_msg
mov ah, 09h
int 21h

; we exit the program after doing all of the process and writing to the file.
exit_program:
ret 
