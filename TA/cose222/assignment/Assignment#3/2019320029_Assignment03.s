#
#  Author: Yoon Jin
#          Computer Science & Engineering
#          Korea University
#  Date:   Oct 08, 2023
#  Description: All 32 input numbers should be sorted in the descending order.
#

.globl __start

.text
.align 4

__start:
        la   t0, Input_data           # before copy, save initial address
        addi t6, t0, 0
	la   t1, Output_data
        addi s5, t1, 0                
        sub  t2, t1, t0               # calculate number of elements (t2)
        srai t2, t2, 2
      
copy:                                 # copy data to Output_data addr
        beq  t2, zero, copyEnd
        lw s0, 0(t0)
        sw s0, 0(t1)
        addi t2, t2, -1
        addi t0, t0, 4
        addi t1, t1, 4
        j    copy 
        
copyEnd:
        addi t0, t6, 0                # after copy, load initial addr 
        addi t1, s5, 0
      
        sub  t2, t1, t0               # calculate number of elements (t2)
        srai t2, t2, 2
        addi t2, t2, -1
        
        


        # i = s0
        # j = s1
        # i limit = t2
        # j limit = t3
        
        addi s0, zero, 0              # initialize i
loop1:                                # loop1 : outer for loop
        addi  s1, zero, 0             # initialize j = 0
        sub   t3, t2, s0              # calculate t2(32) - i
        
loop2:                                # loop2 : inner for loop
        # arr[j] - addr   = t4
        # arr[j+1] - addr = t5
        # arr[j]          = s2
        # arr[j+1]        = s3
        # tmp             = s4
        
        addi t4, s1, 0                # calculate address of arr[j]
        slli t4, t4, 2
        add t4, t4, t1
        
        addi t5, s1, 1                # calculate address of arr[j+1]
        slli t5, t5, 2
        add t5, t5, t1
        
        lw s2, 0(t4)                  # load arr[j] & arr[j+1]
        lw s3, 0(t5)
        
        
        bge s2, s3 temp               # if arr[j] >= arr[j+1]  ->  skip
        sw s2, 0(t5)                  # swap j/j+1
        sw s3, 0(t4)
temp:        
        
        addi  s1, s1, 1               # j++
        bge   s1, t3, loop2End        # if j >= 31 - i -> escape( loop2End )
        
        j     loop2
        
loop2End:
        
        
        addi   s0, s0, 1              # i++
        bge    s0, t2, loop1End       # if i >= 31 -> escape( loop1End )
        
        
        j   loop1

loop1End: 
        
        
        
        
myself:                               # meaningless loop (avoid program ending)
        nop
        j myself

.data
.align 4
Input_data:  .word 2, 0, -7, -1, 3, 8, -4, 10
             .word -9, -16, 15, 13, 1, 4, -3, 14
             .word -8, -10, -15, 6, -13, -5, 9, 12
             .word -11, -14, -6, 11, 5, 7, -2, -12
 
Output_data: .word 0, 0, 0, 0, 0, 0, 0, 0
             .word 0, 0, 0, 0, 0, 0, 0, 0
             .word 0, 0, 0, 0, 0, 0, 0, 0
             .word 0, 0, 0, 0, 0, 0, 0, 0