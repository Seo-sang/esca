#t1은 i, a0는 j, s1,s2은 비교대상

.globl __start

.text
.align 4

__start:

        la   t0, Input_data       #t0는 input_data의 정적인 시작주소
        la   t1, Input_data       #t1은 input_data의 동적인 시작주소. C의 반복문의 i에 대응.
	la   t2, Output_data      #t2는 output_data의 시작 주소
        addi t2, t2, -4           #t2는 inpute_data의 마지막 인자 주소

outerloop:
        addi a0, t0, 0           #a0는 input_data의 동적인 시작주소. C의 반복문의 j에 대응.
        j innerloop              #inner loop로 점프.
        

innerloop:
        lw s1, 0(a0)             #s1과
        lw s2, 4(a0)             #s2는 비교대상임. 
        blt  s1, s2, swap        #앞에 있는 숫자가 더 작으면 swap으로 점프(s1,s2 위치 바꾸기.). 
        addi a0, a0, 4           #비교가 끝났으니 다음 요소 2개 비교하기 위해 a0+=4. c의 반복문의 j++에 대응
        beq a0, t2, innerout     #반복문 탈출해야하는지 조건 점검. c의 반복문 for문의 조건절에 대응
        j innerloop              #innerloop반복.(반복문)
        
innerout:
        addi t1, t1, 4           #반복문(innerloop) 탈출하기 전에 i++
        beq t1, t2, end          #outerloop도 탈출해야하는지 조건 점검.
        j outerloop              #위 조건 점검했을 때 괜찮다면 outerloop 반복
        

swap:
        lw s3, 0(a0)             #a0에 있는 값을 주소로하는 메모리공간에 저장된 값을 s3에 저장
        sw s2, 0(a0)             #s2에 있는 값을 a0에 저장된 값을 주소로하는 메모리공간에 저장
        sw s3, 4(a0)             #s3에 있는 값을 (a0에 저장된 값+4)를 주소로하는 메모리공간에 저장. 즉 swap
        addi a0, a0, 4           #swap끝났으니 다음 요소 2개 비교하기 위해 a0+=4. c의 반복문의 j++에 대응
        beq a0, t2, innerout     #반복문 탈출해야하는지 조건 점검. c의 반복문 for문의 조건절에 대응
        j innerloop              #위 조건 점검했을 때 괜찮다면 innerloop 반복
        
end:
        la t2, Output_data       #t2를 output_data의 시작주소로 재 설정
        addi t3, t2, 128         #t3를 output_data의 (마지막주소+4)로 설정 
end_loop:
        lw s1, 0(t0)             #t0에 있는 값을 주소로하는 메모리공간에 저장된 값을 s1에 저장
        sw s1, 0(t2)             #s1에 있는 값을 t2에 저장된 값을 주소로하는 메모리공간에 저장
        addi t2, t2, 4           #t2 += 4  다음요소로 이동
        addi t0, t0, 4           #t0 += 4  다음요소로 이동
        beq t2, t3, real_end     #output_data의 마지막 요소까지 수정하면 real_end로 점프
        j end_loop               #루프 반복(end와 end_loop는 input_data를 output_Data로 복사하는 코드임)
real_end:
        nop                      #정렬 프로그램 끝
        
         
.data
.align 4
Input_data:   .word 2, 0, -7, -1, 3, 8, -4, 10
              .word -9, -16, 15, 13, 1, 4, -3, 14
              .word -8, -10, -15, 6, -13, -5, 9, 12
              .word -11, -14, -6, 11, 5, 7, -2, -12
Output_data:  .word 0, 0, 0, 0, 0, 0, 0, 0
              .word 0, 0, 0, 0, 0, 0, 0, 0
              .word 0, 0, 0, 0, 0, 0, 0, 0
              .word 0, 0, 0, 0, 0, 0, 0, 0

