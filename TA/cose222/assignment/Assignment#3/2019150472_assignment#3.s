.globl __start

.text
.align 4

__start:
  la   t0, Input_data         # load the address of the symbol(Input_data) into the register t0
  la   t1, Output_data        # load the address of the symbol(Output_data) into the register t1
  sub t2, t1, t0              # t2 = t1 - t0
  srai t2, t2, 2              # how many words? shift right by 2(t2 is the length)
  li t3, 0                    # initialize t3 to 0
        
move_data:                    # this function is used to move the values from Input_data to Output_data
  lw s0, 0(t0)                # load the value from the memory pointed by t0(Input_data)
  sw s0, 0(t1)                # store the value to the memory pointed by t1(Output_data)
  beq t3, t2, sort            # if t3 is t2(length), goto the sort function
  addi t0, t0, 4              # add 4 to move to the next memory location
  addi t1, t1, 4
  addi t3, t3, 1
  j move_data                 # loop to the move_data function
  
sort:
  li t3, 0                    # initialize t3 to 0(i = 0)
  j loop1                     # goto the first loop
  
loop1:
  li t4, 0                    # initialize t4 to 0(j = 0)
  blt t3, t2, loop2           # if(t3 < t2), goto the second loop(i < length)
  j end                       # otherwise, goto the end function
  
loop2:
  sub a1, t2, t3              # a1 = t2 - t3
  addi a1, a1, -1             # a1 = t2 - t3 - 1(length - i - 1)
  blt t4, a1, comp            # if (t4 < a1), goto the compare function(if(j < length - i - 1))
  j post_loop1                # otherwise, goto the post_loop1 function
  
comp:
  la t0, Output_data          # load the address of the symbol(Input_data) into the register t0
  li t5, 4                    # initialize t5 as 4
  mul t5, t4, t5              # multiply t4 by t5 which is 4
  add t0, t0, t5              # add t5 to the t0 so that we have to find the memory location(j * 4)
  lw s0, 0(t0)                # load the value from the memory pointed by t0(arr[j])
  addi t0, t0, 4              # increment t0 by 4 to find the next memory location(arr[j+1])
  lw s1, 0(t0)                # load the value from the memory pointed by t1(arr[j+1])

  blt s0, s1, swap            # if(s0 < s1), goto the swap function(if(arr[j] < arr[j+1])
  j post_loop2                # otherwise, goto the second loop
  
swap:
  sw s0, 0(t0)                # save the swapped values to the Output_result
  sw s1, -4(t0)
  j post_loop2                # goto the second loop
  
post_loop1:
  addi t3, t3, 1              # increment t3 by 1(i++)
  j loop1                     # goto the first loop

post_loop2:
  addi t4, t4, 1              # increment t4 by 1(j++)
  j loop2                     # goto the second loop
  
end:                          # end loop
  nop
  j end

#################################################
# Bubble sort algorithm used in this assignment
#################################################

#for (i = 0; i < length; i++) {                    
#	for (j = 0; j < (length - 1) - i; j++) {   
#		if (arr[j] < arr[j + 1]) { 
#			temp = data[j];
#			arr[j] = arr[j + 1];
#			arr[j + 1] = temp;
#		}
#	}
#}

#################################################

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