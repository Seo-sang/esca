.globl __start

.text
.align 4

__start:
        la   t0, Input_data          # load address of first word in Input_data
        la   t1, Output_data         # load address of first word in Output_data
        addi t6, t0, 0               # copy t0 value to t6 for copying result to Output_data
        li   s7, 1                   # load 1 to s7 for copying result to Output_data
        sub  t3, t1, t0              # substract address of t0 from address of t1 and assign result to t3
	srai t3, t3, 2               # t3 = length of input data. calculate the number of words by shifting t2 to right 2
        addi t3, t3, 1               # t3 = length of input data + 1. add 1 to t3
        addi t0, t0, 4               # add 4 to t0 to start second word in Input_data
        li   s0, 2                   # s0 = i(outer loop counter variable). set 2 to start second word in Input_data
        
outer_loop_1:
        beq  t3, s0, copy_loop       # go to copy_loop when s0(i) equals the length of input data + 1
        lw   s2, 0(t0)               # s2 = arr[i]. load value stored in memory address in t0 resgister to set target number s2
        addi s1, s0, -1              # s1 = j(inner loop counter variable). add -1 to s0 and assign result to s1 to set s1 to i-1 
        addi s6, s1, 0               # s6 = target number's index. 
        
inner_loop: 
        beq  s1, zero, outer_loop_2  # go to outer_loop_2 when s1 equals 0
        
        sub  s4, s0, s1              # substract s1 from s0 (i - j) and assign reslut to s4
        li   a0, 4                   # load 4 to a0
        mul  s4, s4, a0              # calculate offset between arr[i](target number) and arr[j] by multiplying s4 and s0
        sub  t5, t0, s4              # t5 = address of arr[j]. substract s4 from t0 to get address of arr[j]
        lw   t4, 0(t5)               # t4 = value of arr[j]. load value strored in memory address which is loaded to t5 register
            
        bge  s2, t4, switch          # go to switch when s2(target number, arr[i]) >= arr[j]
        addi s1, s1, -1              # add -1 to s1. j--
        j    inner_loop              # jump to inner loop

switch: 
        sw   t4, 4(t5)               # write the value of t4(arr[j]) to where register t5 points at(arr[j+1]) 
        addi s1, s1, -1              # add -1 to s1. j-- 
        addi s6, s6, -1              # add -1 to s6. target number's index--
        j    inner_loop


outer_loop_2:
        mul  s5, s6, a0              # multiply s6(target number's index) to 4 and assign the result to s5
        add  t5, t5, s5              # add t5 to s5 to get the address in which target number should be inserted
        sw   s2, 0(t5)               # write target number(s2) to where register t5 points at
        addi s0, s0, 1               # i++
        addi t0, t0, 4               # move next word
        j    outer_loop_1            # jump to outer_loop_1

copy_loop:
        beq  s7, t3, done            # go to done when s7 equals t3(length of Input_data)
        lw   s8, 0(t6)               # load the value t6 register points at to s8
        sw   s8, 0(t1)               # write the value of s8 to where register t1 points at
        addi s7, s7, 1               # add 1 to s7 immediatly for counting
        addi t6, t6, 4               # move next word in Output_data
        addi t1, t1, 4               # move next word in sorted Input_data
        j    copy_loop               # jump to to copy_loop
          
done:
        nop                          # no operation
        j    done                    # go to done
        
.data
.align 4
Input_data:  
    .word 2, 3, -7, -1, 3, 8, -4, 10
    .word -9, -16, 15, 13, 1, 4, -3, 14
    .word -8, -10, -15, 6, -13, -5, 9, 12
    .word -11, -14, -6, 11, 5, 7, -2, -12
Output_data:  
    .word 0, 0, 0, 0, 0, 0, 0, 0
    .word 0, 0, 0, 0, 0, 0, 0, 0
    .word 0, 0, 0, 0, 0, 0, 0, 0
    .word 0, 0, 0, 0, 0, 0, 0, 0