.globl __start

.text
.align 4


__start:

    li t0, 32 #load 32 number of elements into t0  
   addi t3, zero, 0
   
start_sort:    
    la t1, Input_data #load address in Input_data into t0
    la t2, Output_data 
    sub s1, t0, t3
 

# sorting through loop   
sort_loop:
    
        lw t4, 0(t1) #load word Input_data[i] into t4
        lw t5, 4(t1) # load next word Input_data[i+1] into t5
        bge t4, t5, no_sort # if t4 is greater than or equal than t5, then jump to no_sort  
	sw t4, 4(t1)
        sw t5, 0(t1) #swap t4 and t5
        j copy_sort
        
   
        
      
no_sort:
        sw t4, 0(t2)
        sw t5, 4(t2) # store word into Output_data
        
 copy_sort:
   	
      sw t5, 0(t2)
      sw t4, 4(t2) # copy sorted data into Output_data#	addi t1, t1, 4 # move to the next elements in array
      addi t1, t1, 4	
      addi t2, t2, 4 # move to the next space in array to copy sorted data.
      addi s1, s1, -1
      bnez s1, sort_loop
                      
    
end_sort: 
     addi t3, t3, 1
     blt t3, t0, start_sort # to determine wether all input numbers have been sorted or not

exit:   li a0, 10
        ecall #exit program
        


.data
.align 4
Input_data: 
.word 2, 0, -7, -1, 3, 8, -4, 10
 .word -9, -16, 15, 13, 1, 4, -3, 14
 .word -8, -10, -15, 6, -13, -5, 9, 12
 .word -11, -14, -6, 11, 5, 7, -2, -12
Output_data: 
.word 0, 0, 0, 0, 0, 0, 0, 0
 .word 0, 0, 0, 0, 0, 0, 0, 0
 .word 0, 0, 0, 0, 0, 0, 0, 0
 .word 0, 0, 0, 0, 0, 0, 0, 0

   

