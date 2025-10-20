org 100h

.model small

.data

.code

mov cx, 9 ; we will now use cx as our register for the numbers.


print_number:

mov al, cl ; in this case, cl appears out of nowhere. we have that cl is the lower part of the cx register, which is- 
           ; composed by: CX = [CH][CL]. we can use cl here to move it to al, otherwise if we want to move the whole cx 
           ; (cx is a 16 bits register, while al is an 8 bits one). so, we have that both ch and cl are both 8 bits registers, together they form cx, a 16 bits register.
add al, '0'; we also add '0' to the al register. this is to turn the value in al to its ASCII value (we convert the value to character)
           ; so then we can print it with the teletype mode.

mov ah, 0eh
int 10h

dec cx ; we decrement the cx value here. as we remember, cl is part of cx, so if we decrement the whole cx, then we also decrement cl, and ch respectively.
cmp cx, -1 ; we compare cx with the -1 value. this is so the zero is printed too in the iterations.

jnz print_number ; in this case, jnz checks the ZF flag, as same as je. but in this case, if the flag is zero, then continues jumping or, in this case, iterating.
                 ; if the flag is set to 1, then doesn't jump, or stops iterating. it's something like je, but je actually jumps when the value of the flag is 1, and this one when it's one stops jumping.

; something to say about both jnz and je is that both check the ZF flag set by the previous flag. in this case jnz checks the flag set by cmp cx, -1. we could also use another instructions before jnz-
; like if instead we put dec cx just before jnz, then jnz would check the flag for that instruction in specific. this happens too for je.  


stop:
ret