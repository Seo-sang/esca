.globl __start

.text
.align 4

# array를 내림차순으로 정렬하는 알고리즘을 바탕으로 작성
#for(i = 0; i < SIZE - 1; i++) {
#		for(j = i + 1; j < SIZE; j++) {
#			if (stack[i] < stack[j]) {
#				temp = stack[i];
#				stack[i] = stack[j];
#				stack[j] = temp;
#			}
#		}
#}
# s3 = 바깥쪽 for문 i 역할(0부터 시작), s4 = 안쪽 for문 j 역할(i+1부터 시작), s2 = temp
# t0 = Input_data의 i번째 주소, t2 = Input_data의 j번째 주소

__start:
        la   t0, Input_data # Input_data의 주소를 t0에 load address
	la   t1, Output_data # Output_data의 주소를 t1에 load address
        sub  t3, t1, t0  # t3 means the number of words to process(처리해야할 word의 수)
        srai  t3, t3, 2  # t3을 2bit만큼 오른쪽으로 이동
        addi  s6, t3, -1  # s6는 number of words - 1, t0가 마지막 word 바로 그 전 word까지만 도달하게끔 하기 위해서 이렇게 작성 
        addi  s3, s3, 0  # s3은 대소 관계를 비교할 2개의 words 중 첫번째가 메모리에서 몇 번째인지 가리키는 역할, 처음에는 0으로 설정
        
        # 마지막에 done에서 최종적으로 Input_data를 Output_data에 옮길때 필요한 Input_data의 주소를 t5에 load address
        # t0의 값만 바뀌지 Output_data 주소를 가지고 있는 t1의 값은 변경되지 않으므로 한 번 더 load address 해 줄 필요 없음
        la  t5, Input_data  # Input_data의 주소를 t5에 load address
    

# 바깥쪽 for문 표현
outerLoop:
        bge  s3, s6, done  # s3와 s6(number of words -1) 비교 (greater than or equal)
        addi  s4, s3, 1  # s4은 대소 관계를 비교할 2개의 words 중 두번째가 메모리에서 몇 번째인지 가리키는 역할, 처음에는 s3 + 1
        addi  t2, t0, 4  # 대소 관계를 비교할 2개의 words 중 두번째가 첫번째의 바로 다음 word이도록 주소도 변경해줌, t2 = t0 + 4
        

# 안 쪽 for문 표현        
innerLoop:
        lw  s0, 0(t0)  # t0은 대소 관계를 비교할 2개의 words 중 첫번째의 주소, 해당 주소의 word를 register s0에 load 해줌
        lw  s1, 0(t2)  # t2는 대소 관계를 비교할 2개의 words 중 두번째의 주소, 해당 주소의 word를 register s1에 load 해줌
        
        bge  s0, s1, skip # s0과 s1의 대소관계를 비교해서 descending order로 정렬하기 위해 사용되는 if문 역할
        # s0 값과 s1 값을 바꿔줌, temp 사용
        mv  s2, s0  # s0 값을 temp인 s2에 옮김
        mv  s0, s1  # s1 값을 s2에 옮김
        mv  s1, s2  # temp에 옮겨두었던 s0의 값을 s1으로 옮김
        
        sw  s0, 0(t0)  # 바뀐 s0의 값을 메모리 t0에 store 해줌 
        sw  s1, 0(t2)  # 바뀐 s1의 값을 메모리 t2에 store 해줌

        addi  s4, s4, 1  # 다음 번째 word로 이동함을 표현
        bge  s4, t3, innerLoopDone  # 안쪽 for문을 빠져나가야 할지 확인하기 위해 s4, t3 비교 (greater than or equal)
        
        addi  t2, t2, 4  # 안쪽 for문을 빠져나가지 않는다면, 다음 word를 비교하기 위해 t2를 4만큼 증가해줌 
        j innerLoop  # innerLoop로 jump해 다시 반복


# innerLoop에서 두 words의 대소관계를 비교하고 sort할 필요 즉, 자리 바꿔줄 필요 없다면 skip으로 이동        
skip:  
       addi  s4, s4, 1  # 다음 번째 word로 이동함을 표현
       bge  s4, t3, innerLoopDone  # 안쪽 for문을 빠져나가야 할지 확인하기 위해 t3, s4 비교 (greater than or equal)
       
       addi  t2, t2, 4  # 안쪽 for문을 빠져나가지 않는다면, 다음 word를 비교하기 위해 t2(s4번째 word의 주소)를 4만큼 증가해줌
       j innerLoop  # innerLoop로 jump
       

# 안쪽 for문 조건에 맞지 않으면 innerLoopDone으로 빠져나옴
innerLoopDone:
        addi  s3, s3, 1  # outerLoop를 한 번 반복할때마다 s3 1만큼 증가, 다음 번째 word로 이동함을 표현
        addi  t0, t0, 4  # 다음 word를 비교하기 위해 t0(s3번째 word의 주소)을 4만큼 증가해줌
        j outerLoop  # outerLoop로 jump
        

# 바깥쪽 for문 조건에 맞지 않으면 빠져나와 done으로 이동
# 최종적으로 내림차순으로 정렬된 Input_data를 Output_data에 옮김         
done: 
      lw  s5, 0(t5)  # Output_data의 주소 값인 t5 위치의 word를 register s5에 load
      sw  s5, 0(t1)  # register s5에 옮겨진 Input_data의 word 값을 메모리 t1(Output_data의 주소 값, __start에서 확인 가능)에 store
      addi  t3, t3, -1  # 처리해야할 word의 수를 하나씩 뺌
      beq  t3, zero, finish  # 1씩 빼지고 있었던 t3가 0과 일치해지면 finish로 이동
      addi  t5, t5, 4  # 다음 word를 가리키기 위해 +4
      addi  t1, t1, 4  # 다음 word를 가리키기 위해 +4
      j  done  # done 반복      


# done을 마치면 빠져나올 곳으로 finish 작성      
finish:
      nop  # 아무 일도 하지 않음
      j finish  # finish 반복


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

