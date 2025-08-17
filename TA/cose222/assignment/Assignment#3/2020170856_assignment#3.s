.globl __start

.text
.align 4
# 버블 정렬 알고리즘 사용 (인접한 두 원소를 검사)
__start:
        la   t0, Input_data    # t0에 Input_data address load
	la   t1, Output_data   # t1에 Output_data adress load
        sub  t2, t1, t0   # t2 = t1 - t0
        srai t2, t2, 2    # 총 word수
        mv   t3, t2       # 총 word수, t3는 input_data를 output_data에 copy하기 위해 필요한 값
        mv   x2, t2       # t2는 남아있는 비교 횟수로, 비교를 할 때마다 값이 감소하는데 한회차가 끝날 때 새로운 횟수를 넣기 위해 복사.
        mv   x3, t1       # 정렬 한회차가 끝나면 다시 처음 data부터 비교해야 하고, 따라서 t1값을 초기값으로 돌려놓기 하기 위해 복사
        
datacopy:        # input_data를 output_data에 copy
        lw   s0, 0(t0)    # load Input_data word
	sw   s0, 0(t1)    # Output_data에 Input_data word를 store
	addi t3, t3, -1   # decrement by 1
	beq  t3, zero, restart  # t3값이 0이 되면 data copy가 끝, restart로 넘어가서 t1값(output_data address) 초기화와 비교횟수를 정함.
	addi t0, t0, 4    # to 에 4 더하기
	addi t1, t1, 4    # t1 에 4 더하기
	j    datacopy     # datacopy로 돌아감

myloop:  # 버블정렬 (인접한 두 원소를 비교)
	lw   s0, 0(t1)    # load Output_data word
	lw   s1, 4(t1)    # load 바로 다음의 Output_data word
	blt  s0, s1, changedata   # s0와 s1값을 비교했을 때, s0값이 s1 값보다 더 작으면 changedata로 이동 (내림차순으로 만들어야함.)

 	addi t1, t1, 4            # 다음 2개의 값 비교를 위해 주소를 4 더함.
        addi t2, t2, -1           # t2값이 남은 비교 횟수
        beq  t2, zero, restart    # t2 값(남은 비교 횟수)이 0이 되면 restart로 이동
 	j    myloop               # myloop로 돌아감.

changedata: # 두 값의 위치를 서로 바꾸기
        sw   s1, 0(t1)    # t1+0 주소에 s1 word store
        sw   s0, 4(t1)    # t1+4 주소에 s0 word store
        j    myloop       # myloop로 돌아감.
        
restart:
        addi x2, x2, -1       # x2는 비교횟수를 복사한 값인데 비교 횟수는 word개수-1인 31번이므로 -1 해야 한다.
                              # 회차가 끝날 때마다 가장 오른쪽에 있는 값은 위치가 확정되므로 정렬에서 제외. 비교횟수가 1씩 줄어듬.
        mv   t2, x2           # 비교 횟수 복사(초기화)
        mv   t1, x3           # 처음 두개의 데이터부터 다시 비교해야 하므로 주소도 처음으로 초기화
        beq  t2, zero, endsort  # 초기화된 비교횟수가 0이면 끝, (모든 값이 정렬됨.)
        j    myloop           # 그게 아니라면 myloop에서 계속 두 값을 비교하며 정렬

endsort:
        j    endsort
        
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