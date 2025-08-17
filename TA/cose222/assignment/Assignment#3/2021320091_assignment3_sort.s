#
#  Author: Cham Lee
#          Computer Science & Engineering
#          Korea University
#  Date:   October 10, 2023
#  Description: Sorts data in the descending order. (sorting algorithm : Selection sort)
#

.globl __start

.text
.align 4

__start:

        la   t0, Input_data
	la   t1, Input_data
        la   t2, Output_data
        
	sub t3, t2, t0 
	srai  t3, t3, 2   # how many words? shift right by 2 (32)
        
        mv   s4, t3  
        addi s4, s4, -1  #arrayLen = len(array)-1 (for currentVal repetation)

selection_sort1:

        beq s4, zero, initialize_to_store  # for all words, sort END!
	lw   s0, 0(t0)  #currentVal = array[i] (i range : 0 ~ arrayLen-1)

        lw   s6, 0(t0)  #offsetVal = array[i]
        mv  s3, t0  #offset address 
        
        addi t1, t0, 4  #j = i+1 (compare idx) 
        lw   s1, 0(t1)  #compVal = array[j] (j range : i+1 ~ arrayLen)
        
        sub  s5, t2, t0 
        srai  s5, s5, 2  #compLen = i+1 ~ arrayLen (for compVal repetation)
        
        jal value_compare

selection_sort2:    
    
        mv  a0, s0  #temp = currentVal
        sw  s6, 0(t0)  #&currentVal = *biggerLoc
        sw  a0, 0(s3)  #biggerLoc = temp
        
        addi s4, s4, -1  #number of currentVal repetation -1
        addi t0, t0, 4  #goto next idx, (currentVal idx +1)
        
        
        j selection_sort1

value_compare:

      addi s5, s5, -1  #number of compVal repetation -1
      beq s5, zero, selection_sort2  #comparision done for all remain compVal.
      
      bge  s1, s6, location_save # if(compVal >= offsetVal) then save compVal's location and value
      
      addi t1, t1, 4  # else, do next comparison
      lw  s1,  0(t1)  
      
      j value_compare
      
location_save:

      mv  s3, t1  #biggerLoc = compLoc
      mv  s6, s1  #offsetVal = compVal
      
      addi t1, t1, 4  #do next comparison
      lw  s1,  0(t1)
      
      j value_compare
      
initialize_to_store: 
      
      la  t0, Input_data
      la  t1, Output_data
      
      j store_output

store_output:
      
      lw  s0, 0(t0)
      sw  s0, 0(t1)
      
      addi t3, t3, -1
      beq t3, zero, end
      addi t0, t0, 4
      addi t1, t1, 4
      
      j  store_output
      
end:

        li   t0, 0x12345678   # just an example pseudo code
        nop	              # just an example pseudo code
       
        

.data
.align 4
Input_data:  .word   2, 0, -7, -1, 3, 8, -4, 10
             .word   -9, -16, 15, 13, 1, 4, -3, 14
             .word   -8, -10, -15, 6, -13, -5, 9, 12
             .word   -11, -14, -6, 11, 5, 7, -2, -12
              
Output_data: .word 0, 0, 0, 0, 0, 0, 0, 0 
             .word 0, 0, 0, 0, 0, 0, 0, 0 
             .word 0, 0, 0, 0, 0, 0, 0, 0 
             .word 0, 0, 0, 0, 0, 0, 0, 0 
