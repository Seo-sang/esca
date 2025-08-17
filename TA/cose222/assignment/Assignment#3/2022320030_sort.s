.globl __start

.text
.align 4

__start:
       addi  t1, zero, 31    #t1에 31을 할당
       addi  t2, t1, 1       #t2에 32(t1+1)을 할당
       la  t0, Input_data    #t0에 Input_data 주소를 할당
       
       la t3, Output_data    #t3에 Output_data 주소를 할당
       
bubblesort:
       lw s0, 0(t0)          #s0에 t0에 저장된 값을 할당  
       lw s1, 4(t0)          #s1에 t0 다음 word에 저장된 값을 할당  
       blt s0, s1, swap      #s0가 s1보다 작다면 값을 바꿔준다
       
       sw s0, 0(t3)          #t3 주소에 s0 값을 저장
       sw s1, 4(t3)          #t3 다음 word 주소에 s1 값을 저장
       
       addi t1, t1, -1       #t1에 -1을 하여, 남은 bubblesort 실행횟수를 알아낸다
       addi t0, t0, 4        #t0와 t4에 4을 더해주어, 다음 word 주소값을 가르키게 한다
       addi t3, t3, 4
       beq t1, zero, restart #t1이 0이 되었다면, restart 실행
       j bubblesort          #t1이 0이 될 때까지 다시 반복
       
swap:
       addi  s2, s0, 0       #s2(temp)에 s0 값을 넣는다
       addi  s0, s1, 0       #s0에 s1 값을 넣는다
       addi  s1, s2, 0       #s1에 s2 값을 넣는다 -> s0와 s1 값 바꾸기 성공
       sw  s0, 0(t0)         #바꾼 s0와 s1값을 각각 t0와 t0+4가 가리키는 주소에 넣는다
       sw  s1, 4(t0)
       
       sw  s0, 0(t3)         #s0와 s1을 t3와 t3+4가 가리키는 주소에 넣는다
       sw  s1, 4(t3)
       
       addi t3, t3, 4        #t3가 다음 word 주소값을 가르키게 한다
       addi t1, t1, -1       #t1에 -1을 하여, 남은 bubblesort 실행횟수를 알아낸다
       addi t0, t0, 4        #t0에 4를 더해주어, 다음 word 주소값을 가르키게 한다
       beq t1, zero, restart #t1이 0이 되었다면, restart 실행
       j bubblesort          #bubblesort 다시 반복

restart:
       beq  t2, zero, end    #t2가 0이 되었다면, end 한다
       addi t1, t2, -1       #t1을 t2-1로, 실행횟수를 업데이트해준다
       addi  t2, t2, -1      #t2에 -1을 하여, 남은 bubblesort 실행횟수를 알아낸다
       la  t0, Input_data    #t0와 t3에 각각 Input_data와 Output_data 주소를 넣어준다
       la  t3, Output_data
       j bubblesort          #다시 bubblesort 실행
       
end:


       j end
       

       
        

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