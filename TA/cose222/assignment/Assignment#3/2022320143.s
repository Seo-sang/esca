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
.text
.globl _start
_start:
 
li t0, 0 
# 바깥 반복문 반복 횟수 – 0부터 시작 
 
li t1, 1 
# 안쪽 반복문 반복 횟수 – 1부터 시작 
 
li t2, 32 
# 집합 요소의 개수 
 
la t3, Input_data # Input_data 주소 
 
la t4, Output_data # Output_data 주소 
outer_loop:
 
lw t5, 0(t3) 
# a[i] (Input_data[i])
 
li t0, 1 
# I는 1부터 
inner_loop:
 
lw t6, 0(t4) 
# a[j] (Output_data[j])
 
bge t5, t6, no_swap 
# a[i]와 a[j] 비교 
 
sw t5, 4(t4) 
 
sw t6, 0(t3) 
# a[i]와a[j]를 바꿔줌 
no_swap:
 
addi t3, t3, 4 # Input_data의 다음 요소로 이동
 
addi t4, t4, 4 # Output_data의 다음 요소로 이동 
 
addi t0, t0, 1 # I = I+1
 
blt t0, t2, inner_loop # if i < n : 안쪽 loop를 계속 진행 
 
addi t1, t1, 1 # 
j=j+1
 
blt t1, t2, outer_loop # if j < n : 바깥 loop를 계속 진행 
 
li a7, 10
 
ecall
