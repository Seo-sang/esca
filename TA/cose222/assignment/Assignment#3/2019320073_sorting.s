.globl __start

.text
.align 4

__start:
    la   t0, Input_data # Input_data의 주소 불러오기
	la   t1, Output_data # Output_data 의 주소 불러오기
	sub t2, t1, t0  
	srai  t2, t2, 2   # 총 몇개의 수가 들어있는지 확인.
	addi t3, x0, 0 # 몇 개의 수가 sort 되었는지 count.
	jal	ra, loop_i


loop_i:
	bge t3, t2, myself	# i >= 32면 종료.
	slli s0, t3, 2		# i번째 수의 주소를 찾기 위해 word의 크기만큼 shift 시켜서 t4에 저장.
	add s0, s0, t0		# i번째 수의 위치는 t0 + s0(i * 4)
	lw s1, 0(s0)		# temp에다가 i번째 수 저장.
	addi t4, t3, -1		# j = i - 1 부터 시작.
	jal sp, loop_j			# loop_j 실행
	addi t3, t3, 1		# i++
	j loop_i			# loop_i 반복
	
loop_j:
	blt t4, zero, biggest	        # j < 0, 앞에 더이상 비교할 숫자가 없다는 뜻. key가 가장 큰 수임을 의미.
	slli s2, t4, 2			# output[j]의 위치 구하기.
	add s2, s2, t1			# output[j]의 주소값 구하기.
	lw s3, 0(s2)			# output[j]의 data load
	blt s3, s1, swap		# output[j] < key인 경우, output[j]를 j+1로 이동시켜야함.
	addi s2, s2, 4			# 그게 아니라면, output[j+1]에 key를 저장하고 loop_i로 복귀.
	sw s1, 0(s2)
	jr sp
	
biggest:				# j < 0 인 경우, temp는 가장 큰 수임을 의미. 따라서 t1의 시작 주소에 저장.
	sw s1, 0(t1)
	jr sp
	
swap:
	sw s3, 4(s2)		# j번째에 있던 수를 j+1자리로 이동.
	addi t4, t4, -1		# j를 1 줄임.
	j loop_j			# 다시 loop_j로.
		
myself:
	jr ra
        

.data
.align 4
Input_data: .word 2, 0, -7, -1, 3, 8, -4, 10
			.word -9, -16, 15, 13, 1, 4, -3, 14
			.word -8, -10, -15, 6, -13, -5, 9, 12
			.word -11, -14, -6, 11, 5, 7, -2, -12
Output_data:.word 0, 0, 0, 0, 0, 0, 0, 0
			.word 0, 0, 0, 0, 0, 0, 0, 0
			.word 0, 0, 0, 0, 0, 0, 0, 0
			.word 0, 0, 0, 0, 0, 0, 0, 0
