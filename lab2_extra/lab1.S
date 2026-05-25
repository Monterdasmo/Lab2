.global lab1
.syntax unified

#define A #5
#define B #2
#define C #3

lab1:
    push {lr}
    mov r0, A
    mov r1, B
    mov r2, C
    bl calc_extra
    pop {pc}

calc_extra:
    push {lr}
    tst r2, #1
    bne odd_c

    lsl r3, r0, r1
    add r0, r3, r2
    b end

odd_c:
    orr r3, r0, r1
    lsr r0, r3, #1

end:
    pop {pc}
