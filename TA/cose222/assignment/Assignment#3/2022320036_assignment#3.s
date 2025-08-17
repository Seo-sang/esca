.globl __start

.text
.align 4

__start:

        la   t0, Input_data #input 시작위치
	la   t1, Output_data #output 시작위치
	sub  t2, t1, t0  
	srai  t2, t2, 2 #단어의 개수
        addi t2,t2,-1   #bubble sort 실행횟수(단어개수의 -1)
        addi  t4, t1, -4 # input 끝 위치
myloop:
        addi t3, t0, 0  #t3은 input을 순회하며 t0이 가르키는 값과 비교
findbig:
        addi t3, t3, 4 #t3을 다음 주소로 옮김
        lw s0,0(t0) # t0 주소의 값 저장
        lw s1,0(t3) # t3 주소의 값 저장
        bge s0, s1 , swap #만약 s1이 s0보다 크다면 
        sw s0 ,0(t3)      #바꿔서 저장
        sw s1,0(t0)
swap:
        blt t3, t4, findbig  #만약 끝까지 갈때까지 하나씩 비교
        lw s0,0(t0) #t0은 가장 큰 값의 주소가 저장되어있으므로 그 값을 t1에 저장
        sw s0,0(t1)
        addi t2, t2, -1 #t2 -1
        addi t0,t0,4 # input 다음 값으로 옮김
        addi t1,t1,4 # output 다음 값으로 옮김
        blt x0,t2,myloop # t2가 0 될때까지 반복
        lw s0,0(t0) #마지막 남은 값 저장
        sw s0,0(t1)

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
