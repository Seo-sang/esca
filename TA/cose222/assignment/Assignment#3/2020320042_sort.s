.globl __start

.text
.align 4

__start:

        la   t0, Input_data     #find location of Input_data
        la   t4, Output_data    #find location of Output_data
	la   t1, Input_data     #find location of Input_data
	sub  t2, t4, t0         #find the size of Input_data 
	srai t2, t2, 2          #find how many words stored in Input_data
        mv   t3, t2             #store number of words
        addi t3, t3,-1          #store number of comparing
        mv   s3, t2             #store number of words

myloop1:                        #bubble sort
        mv   t2, t3             #number of comparing
        mv   t0, t1             #number of words
        beq  t3, zero, copy     #sorted finished
myloop2:                        #bubble sort
	lw   s0, 0(t0)          #word stored left
	addi t0, t0, 4          #find word stored right
	lw   s1, 0(t0)          #word stored right
	bge  s0, s1, skip1      #compare two words if sorted skip
        lw   t5,-4(t0)          #swap
	lw   t6, 0(t0)          #swap        
        sw   t5, 0(t0)          #swap
        sw   t6,-4(t0)          #swap
        skip1:                  #skip swap part
	addi t2, t2, -1         #number of comparing loop -1
	beq  t2, zero, skip2    #loop2 done -> skip2
        j    myloop2            #loop2
        skip2:                  
        addi t3, t3, -1         #loop2 done number of comparing -1
        j    myloop1            #exit loop2
copy:
        lw   s1, 0(t0)          #copy sorted input to output
        sw   s1, 0(t4)          #copy sorted input to output
        addi t0, t0, 4          #copy sorted input to output
        addi t4, t4, 4          #copy sorted input to output
        addi s3, s3,-1          #copy sorted input to output
        beq  s3,zero,exit       #copy finished -> exit
        j    copy               #copy not finished
exit:       
        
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
