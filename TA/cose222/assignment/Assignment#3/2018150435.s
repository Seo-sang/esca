
.globl __start 
#begin at the __start
#sorting strategy - load word from input, compare, 
re-position it, repeat until the Output_data is filled
.text 
#text form
.align 4 
#4-byte aligned
__start: 
#initialization
la t0, Input_data 
#set t0 as a pointer of Input_data
la t2, Output_data 
#set t2 as a pointer of Output_data 
add t3, t3, zero #t3 = insert_loop counter
addi s3, s3, 128#set 128 (s3 is used as const)
addi t1, t0, 124 #preset t1 as a pointer to point very end of the Input_data 
array
insert_loop: 
#insert Input_data
lw s0, 0(t0) 
#load a word
addi t3, t3, 4 #every time word is inserted, plus 4
beq t3, s3, compare_loop 
#if 
we 
inserted 
all 
words, 
go 
to 
compare_loop 
addi t0, t0, 4 #move t0 to point the next word
j insert_loop 
#loop this until t3 = s3
compare_loop: 
#start of the comparing process
beq t3, zero, done 
#if all comparisons and output is done, go to done 
loop to end the program
lw s2, 0(t0) 
#load a word from t0 to s2, in our first iteration, 
t0 is pointing the last element of Input_data
addi t3, t3, -4 
#decrease t3 everytime after we finish each word's 
comparison
 
addi t4, t4, 128 #t4 is used as word counter in arrange_word section, it 
represents the number of words compared
j arrange_word 
#go to arrange_word
arrange_word: 
#word-by-word comparisons
ble t4, zero, return_to_compare_loop #if all the comparisons are done, 
go to return_to_compare_loop to position the word
lw s4, 0(t1) 
#load a word from t1 to s4, t1 
functions as a pointer.
sub s5, s2, s4 
#subtract s2 and s4
blt s5, zero, index_add 
#if 
s2<s4, 
go 
to 
index_add 
to 
increment the word's index
addi t1, t1, -4 
#move on to next word
addi t4, t4, -4 
#decrease the word counter
j arrange_word 
#repeat until t4 == 0
index_add: 
#count when s2 > s4
addi t5, t5, 4 
#t5 is used as index. We'll add 4 when s2>s4, and 
at the return_to_compare_loop, we'll add this to t2
addi t4, t4, -4 
#same as arrange_word
addi t1, t1, -4 
#same as arrange_word
j arrange_word 
#same as arrange_word
return_to_compare_loop: 
#positioning word in Output_data array
add t2, t2, t5 
#add t5 to t2, we'll place s2 in here unless the tie 
situation.
add t1, t1, t5 
#to check the tie, we'll also add t5 to t1
lw s4, 0(t1) 
#load a word from t1 to s4
sub s5, s4, s2 
#do the same thing of arrange_word
beq s5, zero, tie_break #if s5 is zero, t2 is same as s4, so we need a 
tie-break mechanism.
sw s2, 0(t2) 
#if there is no problem, write s2 to t2 (*)
sub t1, t1, t5 
#make t1 to point the first element of Input_data
sub t2, t2, t5 
#make t2 to go to the first element of Output_data
addi t1, t1, 128 #set t1 back to point the last element of Input_data
addi t0, t0, -4 
#decrement -4 to make t0 points the previous word
sub s5, s5, s5 
#reset s5 to 0
 
sub t5, t5, t5 
#reset t5 to 0
sub s4, s4, s4 
#reset s4 to 0, we initialized all of our countin 
register && s4
j compare_loop 
#go back to compare_loop to complete process (**)
tie_break: 
#break_tie
addi t6, t6, 4 
#counting numbers of ties
addi t1, t1, 4 
#move t1 to point next word
addi t2, t2, 4 
#move t2 to point next word
sub s4, s4, s4 
#set s4 as 0
sub s5, s5, s5 
#set s5 as 0
 
lw s4, 0(t1) 
#load a word from t1 to s4
 
sub s5, s4, s2 
#s5 = s4 - s2
bne s5, zero, return_again 
#if we broke the tie, go to return_again and 
do the remaining process of return_to_compare_loop
j tie_break 
#else? repeat!
return_again: 
#basically, this loop is all about repeating (*)~(**) 
part of return_to_compare_loop
sw s2, 0(t2) 
#if there is no problem, write s2 to t2 (*)
sub t1, t1, t5 
#make t1 to point the first element of Input_data
sub t2, t2, t5 
#make t2 to go to the first element of Output_data
 
sub t1, t1, t6 
#since we didn't use t5, we actually have to sub t6 
to go back to the first element
 
sub t2, t2, t6 
#since we didn't use t5, we actually have to sub t6 
to go back to the first element
addi t1, t1, 128 #set t1 back to point the last element of Input_data
addi t0, t0, -4 
#decrement -4 to make t0 points the previous word
sub s5, s5, s5 
#reset s5 to 0
 
sub t5, t5, t5 
#reset t5 to 0
sub s4, s4, s4 
#reset s4 to 0, we initialized all of our countin 
register && s4
j compare_loop 
#go back to compare_loop to complete process (**)
done: 
#after we end everything...
li t0, 0x12345678 
#load some dummy data in t0 to make sure we end 
it all
 
nop 
#finish. no more operation
mv t1, t0 
#move t0's data to t1
j done 
#repeat this (I did wanted to delete the loop but 
Jupiter brings up with an error all the time, so...)
#and we got our final product at t2!
.data
.align 4
Input_data: .word 2, 0, -7, -1, 3, 8, -4, 10
 
.word -9, -16, 15, 13, 1, 4, -3, 14
 
.word -8, -10, -15, 6, -13, -5, 9, 12
 
.word -11, -14, -6, 11, 5, 7, -2, -12
Output_data: .word 0, 0, 0, 0, 0, 0, 0, 0
 
.word 0, 0, 0, 0, 0, 0, 0, 0
 
.word 0, 0, 0, 0, 0, 0, 0, 0
 
.word 0, 0, 0, 0, 0, 0, 0, 0