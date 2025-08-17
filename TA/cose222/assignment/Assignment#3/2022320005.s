.globl __start
.text
.align 4
__start:
 
la 
t0, Input_data #load address of Input data
 
la 
t1, Output_data #load address of Output data
 
addi t2, x0, 31 #number of cycle
 
mv t3, t2 #number of compare of each cycle
 
compare:
 
addi t3, t3, -1 #subtract 1 from number of compare
 
beq t3, zero, loop #if t3 is 0 then go to next cycle
lw 
s0, 0(t0) #load word of t0
lw 
s1, 4(t0) #load next word
 
addi t0, t0, 4 #add 4 to t0 for next compare
 
ble s0, s1, compare #if s0 is not bigger than s1 then go back to compare
 
sw 
s0, 0(t0) #if s0 is bigger than s1 swap each othr in Input data
 
sw 
s1, -4(t0) #swap
 
j compare #jump to compare after swap
loop:
 
lw 
s2, 0(t0) #max value
 
la 
t0, Input_data #initialize t0
 
sw 
s2, 0(t1) #store the biggest value
 
addi t1, t1, 4 #next word od Output data
 
addi t2, t2, -1 #subtract 1 from the number of cycle
 
mv 
t3, t2 #number of left Input datas
 
bne t2, zero, compare #if cycle is left then go back to compare, else finish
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
