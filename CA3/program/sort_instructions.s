.data
array: .word 50, -5, 18, 0, -12, 85, -1, 33, 7, -20

.text
.globl main
main:
    li s0, 0 
    li s1, 10     
    li t0, 0      

outer_loop:
    sub t1, s1, t0
    addi t1, t1, -1
    li t2, 0      

inner_loop:
    bge t2, t1, outer_tail
    add t3, t2, t2
    add t3, t3, t3

    
    add t4, s0, t3     
    lw a0, 0(t4)
    lw a1, 4(t4)
    bge a1, a0, no_swap
    sw a1, 0(t4) 
    sw a0, 4(t4)

no_swap:
    addi t2, t2, 1
    j inner_loop

outer_tail:
    addi t0, t0, 1
    addi t5, s1, -1
    blt t0, t5, outer_loop

end_program:
    j end_program