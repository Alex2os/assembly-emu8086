org 100h

.model small
.data

word_selected db "Visualstudiocode", 24h ; we got our word selected, in this case is a combination of words, "Visualstudiocode"

word_selected_msg db "Word selected: ",24h ; we also have two messages below for when the program ends.
total_coincidences_msg db "Total coincidences of letter u: ", 24h

line_space db 0dh, 0ah, 24h ; we can print a line space with this. we use both 0dh and 0ah to specify a line break. the 24h is just to specify the end of the string with the function we are using to print this line space.    

.code

mov si, 0 ; we use si as our index register.
mov cx, 0 ; cx is used to count the coincidences of the word itself.


check_character:

mov al, word_selected[si] ; we move firstly the position of the string to the al register to make comparisons and everything else.

cmp al, 24h ; we compare if it's 24h, meaning we have finilized the string. if so, stop the program.
je stop_program

inc si ; each time we increase the si variable to update the index by one.

cmp al, 'u' ; here we check if we found a coincidence. if so, then we go to the block of code "add_coincidence"
je add_coincidence 

jmp check_character ; we iterate through again to continue checking the string, until hit the stop_program condition in the je.

add_coincidence: ; in the add_coincidence block we simply add one to the cx register, and also jump back to check_character, so we keep iterating through the program.
inc cx ; add one to cx

jmp check_character ; iterate and go again to the block of code "check_character"


stop_program: ; here we print all of the messages and stuff. first we print the selected word msg, then the word itself, then a line space, and-
mov dx, offset word_selected_msg ; - finally we print the total coincidences msg, followed up by printing the cl register, which as we said before, is the lower byte of cx. since we are using small numbers, we can use cl in this case.

mov ah, 09h
int 21h

mov dx, offset word_selected

mov ah, 09h
int 21h

mov dx, offset line_space

mov ah,09h
int 21h

mov dx, offset total_coincidences_msg

mov ah, 09h
int 21h

mov al, cl ; we pass the cl value to al, and also add '0' to al to turn the numeric value into its ascii value.
add al, '0'

mov ah, 0eh ; then we print in teletype mode.
int 10h


ret
