.text
.align 4

.global __start

__start:
        la t0, Input_data
        la t1, Output_data
        sub t3, t1, t0
        srai t3, t3, 2 #개수
        addi t3, t3, -1 #loop (N-1) times
        
sort:
        addi t2, t0, 4 #t2 is next
        mv s3, t3 #loop for select
        mv a0, t0 #copy start data
        mv a1, t2 #copy next data
        jal select #select data to store
        addi t3, t3, -1
        addi t0, t0, 4
        addi t1, t1, 4
        beq t3, zero, end #if sort complete, loop forever
        j sort
        
select:
        lw s0, 0(a0) #load pivot
        lw s1, 0(a1) #load next
        
        slt a3, s0, s1
        beq a3, zero, skip #if s0 >= s1, skip
        mv a0 a1 #pivot change
        
skip:   
        addi a1, a1, 4
        addi s3, s3, -1
        beq s3, zero, return
        j select
       
return: 
        lw s0, 0(a0)
        sw s0, 0(t1) #store data
        lw s1, 0(t0)
        sw s1, 0(a0)
        ret

end: 
        lw s0, 0(t0)
        sw s0, 0(t1)
        j loop
loop:
        j loop

.data
.align 4
Input_data:  #.word 1, 2, 3 #, 4, 5, 6, 7, 8
             .word  2, 0, -7, -1, 3, 8, -4, 10
             .word  -9, -16, 15, 13, 1, 4, -3, 14
             .word  -8, -10, -15, 6, -13, -5, 9, 12
             .word  -11, -14, -6, 11, 5, 7, -2, -12

Output_data: .word  0, 0, 0, 0, 0, 0, 0, 0
             .word  0, 0, 0, 0, 0, 0, 0, 0
             .word  0, 0, 0, 0, 0, 0, 0, 0
             .word  0, 0, 0, 0, 0, 0, 0, 0