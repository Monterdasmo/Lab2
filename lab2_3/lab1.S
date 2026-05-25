.global lab1
.syntax unified

#define A #2
#define B #6
#define C #2

lab1:
    push {lr}
    mov r0, A
    mov r1, B
    mov r2, C
    bl calc_var3
    pop {pc}

calc_var3:
    push {lr}
    subs r3, r0, r1
    bge ab_positive

    sdiv r0, r3, r2
    b end

ab_positive:
    add r3, r0, r1
    sdiv r0, r3, r2

end:
    pop {pc}
