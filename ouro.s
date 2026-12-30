.globl _main
.p2align 2
_main:
    b "main/0"
    .data
    .p2align 3
"src":
    .quad 0
    .text
    .data
    .p2align 3
"pos":
    .quad 0
    .text
    .data
    .p2align 3
"out":
    .quad 1
    .text
    .data
    .p2align 3
"label-count":
    .quad 0
    .text
    .data
    .p2align 3
"locals":
    .quad 0
    .text
    .data
    .p2align 3
"globals":
    .quad 0
    .text
"not/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    ldp x29, x30, [sp], #496
    ret
"length/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    ldr x0, =0
    str x0, [x29, #24]
L0:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    cbz x0, L1
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [x29, #24]
    b L0
L1:
    ldr x0, [x29, #24]
    ldp x29, x30, [sp], #496
    ret
"same?/2":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    str x1, [x29, #24]
    ldr x0, =0
    str x0, [x29, #32]
L2:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    cbz x0, L4
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
L4:
    cbz x0, L3
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [x29, #32]
    b L2
L3:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    ldp x29, x30, [sp], #496
    ret
"slice/3":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    str x1, [x29, #24]
    str x2, [x29, #32]
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    sub x0, x0, x1
    str x0, [x29, #40]
    ldr x0, [x29, #40]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl _malloc
    str x0, [x29, #48]
    ldr x0, =0
    str x0, [x29, #56]
L5:
    ldr x0, [x29, #56]
    str x0, [sp, #-16]!
    ldr x0, [x29, #40]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, lt
    cbz x0, L6
    ldr x0, [x29, #48]
    str x0, [sp, #-16]!
    ldr x0, [x29, #56]
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, [x29, #56]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    strb w2, [x0, x1]
    ldr x0, [x29, #56]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [x29, #56]
    b L5
L6:
    ldr x0, [x29, #48]
    str x0, [sp, #-16]!
    ldr x0, [x29, #40]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    strb w2, [x0, x1]
    ldr x0, [x29, #48]
    ldp x29, x30, [sp], #496
    ret
"read-all/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    ldr x0, =4096
    str x0, [x29, #16]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl _malloc
    str x0, [x29, #24]
    ldr x0, =0
    str x0, [x29, #32]
    ldr x0, =0
    str x0, [x29, #40]
L7:
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    sub x0, x0, x1
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl _read
    str x0, [x29, #40]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, gt
    cbz x0, L8
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, [x29, #40]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [x29, #32]
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L10
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =2
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    mul x0, x0, x1
    str x0, [x29, #16]
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl _realloc
    str x0, [x29, #24]
    b L9
L10:
L9:
    b L7
L8:
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    strb w2, [x0, x1]
    ldr x0, [x29, #24]
    ldp x29, x30, [sp], #496
    ret
"print-number/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =10
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, ge
    cbz x0, L12
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =10
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    sdiv x0, x0, x1
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "print-number/1"
    b L11
L12:
L11:
    adrp x1, "out"@PAGE
    ldr x0, [x1, "out"@PAGEOFF]
    str x0, [sp, #-16]!
    .cstring
L13:
    .asciz "0123456789"
    .text
    adrp x0, L13@PAGE
    add x0, x0, L13@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =10
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    sdiv x2, x0, x1
    msub x0, x2, x1, x0
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl _write
    ldp x29, x30, [sp], #496
    ret
"print/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    adrp x1, "out"@PAGE
    ldr x0, [x1, "out"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "length/1"
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl _write
    ldp x29, x30, [sp], #496
    ret
"print/2":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    str x1, [x29, #24]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "print/3"
    ldp x29, x30, [sp], #496
    ret
"print/3":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    str x1, [x29, #24]
    str x2, [x29, #32]
    ldr x0, =0
    str x0, [x29, #40]
L14:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #40]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    cbz x0, L16
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #40]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    str x0, [sp, #-16]!
    ldr x0, =37
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, ne
L16:
    cbz x0, L15
    ldr x0, [x29, #40]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [x29, #40]
    b L14
L15:
    adrp x1, "out"@PAGE
    ldr x0, [x1, "out"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #40]
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl _write
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #40]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    cbz x0, L18
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #40]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    str x0, [sp, #-16]!
    ldr x0, =100
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L20
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "print-number/1"
    b L19
L20:
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "print/1"
L19:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #40]
    str x0, [sp, #-16]!
    ldr x0, =2
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "print/3"
    b L17
L18:
L17:
    ldp x29, x30, [sp], #496
    ret
"fail/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "fail/2"
    ldp x29, x30, [sp], #496
    ret
"fail/2":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    str x1, [x29, #24]
    ldr x0, =1
    str x0, [x29, #32]
    ldr x0, =0
    str x0, [x29, #40]
L21:
    ldr x0, [x29, #40]
    str x0, [sp, #-16]!
    adrp x1, "pos"@PAGE
    ldr x0, [x1, "pos"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, lt
    cbz x0, L22
    adrp x1, "src"@PAGE
    ldr x0, [x1, "src"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x0, [x29, #40]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    str x0, [sp, #-16]!
    ldr x0, =10
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L24
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [x29, #32]
    b L23
L24:
L23:
    ldr x0, [x29, #40]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [x29, #40]
    b L21
L22:
    ldr x0, =2
    adrp x1, "out"@PAGE
    str x0, [x1, "out"@PAGEOFF]
    .cstring
L25:
    .asciz "line %d: "
    .text
    adrp x0, L25@PAGE
    add x0, x0, L25@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "print/2"
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "print/2"
    .cstring
L26:
    .asciz "\n"
    .text
    adrp x0, L26@PAGE
    add x0, x0, L26@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "print/1"
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl _exit
    ldp x29, x30, [sp], #496
    ret
"peek/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    adrp x1, "src"@PAGE
    ldr x0, [x1, "src"@PAGEOFF]
    str x0, [sp, #-16]!
    adrp x1, "pos"@PAGE
    ldr x0, [x1, "pos"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    ldp x29, x30, [sp], #496
    ret
"step/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    adrp x1, "pos"@PAGE
    ldr x0, [x1, "pos"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    adrp x1, "pos"@PAGE
    str x0, [x1, "pos"@PAGEOFF]
    adrp x1, "src"@PAGE
    ldr x0, [x1, "src"@PAGEOFF]
    str x0, [sp, #-16]!
    adrp x1, "pos"@PAGE
    ldr x0, [x1, "pos"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    sub x0, x0, x1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    ldp x29, x30, [sp], #496
    ret
"space?/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =32
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbnz x0, L27
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =10
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbnz x0, L27
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =9
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
L27:
    ldp x29, x30, [sp], #496
    ret
"digit?/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    ldr x0, =48
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, le
    cbz x0, L28
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =57
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, le
L28:
    ldp x29, x30, [sp], #496
    ret
"delimiter?/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "space?/1"
    cbnz x0, L29
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =40
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbnz x0, L29
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =41
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbnz x0, L29
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =34
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbnz x0, L29
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =59
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbnz x0, L29
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
L29:
    ldp x29, x30, [sp], #496
    ret
"skip-space/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
L30:
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "space?/1"
    cbnz x0, L32
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, =59
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
L32:
    cbz x0, L31
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, =59
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L34
    bl "skip-comment/0"
    b L33
L34:
    bl "step/0"
L33:
    b L30
L31:
    ldp x29, x30, [sp], #496
    ret
"skip-comment/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
L35:
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, =10
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, ne
    cbz x0, L37
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, ne
L37:
    cbz x0, L36
    bl "step/0"
    b L35
L36:
    ldp x29, x30, [sp], #496
    ret
"expect/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    bl "skip-space/0"
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, ne
    cbz x0, L39
    .cstring
L40:
    .asciz "expected %s"
    .text
    adrp x0, L40@PAGE
    add x0, x0, L40@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "fail/2"
    b L38
L39:
L38:
    bl "step/0"
    ldp x29, x30, [sp], #496
    ret
"more?/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    bl "skip-space/0"
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L42
    .cstring
L43:
    .asciz "missing )"
    .text
    adrp x0, L43@PAGE
    add x0, x0, L43@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "fail/1"
    b L41
L42:
L41:
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, =41
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, ne
    ldp x29, x30, [sp], #496
    ret
"read-word/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    bl "skip-space/0"
    adrp x1, "pos"@PAGE
    ldr x0, [x1, "pos"@PAGEOFF]
    str x0, [x29, #16]
L44:
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "delimiter?/1"
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "not/1"
    cbz x0, L45
    bl "step/0"
    b L44
L45:
    adrp x1, "pos"@PAGE
    ldr x0, [x1, "pos"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L47
    .cstring
L48:
    .asciz "expected a word"
    .text
    adrp x0, L48@PAGE
    add x0, x0, L48@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "fail/1"
    b L46
L47:
L46:
    adrp x1, "src"@PAGE
    ldr x0, [x1, "src"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    adrp x1, "pos"@PAGE
    ldr x0, [x1, "pos"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "slice/3"
    ldp x29, x30, [sp], #496
    ret
"add/2":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    str x1, [x29, #24]
    ldr x0, =16
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl _malloc
    str x0, [x29, #32]
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    str x2, [x0, x1, lsl #3]
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    str x2, [x0, x1, lsl #3]
    ldr x0, [x29, #32]
    ldp x29, x30, [sp], #496
    ret
"find/2":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    str x1, [x29, #24]
L49:
    ldr x0, [x29, #16]
    cbz x0, L51
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldr x0, [x0, x1, lsl #3]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "not/1"
L51:
    cbz x0, L50
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldr x0, [x0, x1, lsl #3]
    str x0, [x29, #16]
    b L49
L50:
    ldr x0, [x29, #16]
    ldp x29, x30, [sp], #496
    ret
"count/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    ldr x0, [x29, #16]
    cbz x0, L53
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldr x0, [x0, x1, lsl #3]
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "count/1"
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    b L52
L53:
    ldr x0, =0
L52:
    ldp x29, x30, [sp], #496
    ret
"emit/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/3"
    ldp x29, x30, [sp], #496
    ret
"emit/2":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    str x1, [x29, #24]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/3"
    ldp x29, x30, [sp], #496
    ret
"emit/3":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    str x1, [x29, #24]
    str x2, [x29, #32]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "print/3"
    .cstring
L54:
    .asciz "\n"
    .text
    adrp x0, L54@PAGE
    add x0, x0, L54@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "print/1"
    ldp x29, x30, [sp], #496
    ret
"new-label/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    adrp x1, "label-count"@PAGE
    ldr x0, [x1, "label-count"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    adrp x1, "label-count"@PAGE
    str x0, [x1, "label-count"@PAGEOFF]
    adrp x1, "label-count"@PAGE
    ldr x0, [x1, "label-count"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    sub x0, x0, x1
    ldp x29, x30, [sp], #496
    ret
"compile/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    bl "skip-space/0"
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, =40
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L56
    bl "compile-list/0"
    b L55
L56:
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, =34
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L57
    bl "compile-string/0"
    b L55
L57:
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, =39
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L58
    bl "compile-char/0"
    b L55
L58:
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "digit?/1"
    cbz x0, L59
    .cstring
L60:
    .asciz "    ldr x0, =%s"
    .text
    adrp x0, L60@PAGE
    add x0, x0, L60@PAGEOFF
    str x0, [sp, #-16]!
    bl "read-word/0"
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    b L55
L59:
    .cstring
L61:
    .asciz "ldr"
    .text
    adrp x0, L61@PAGE
    add x0, x0, L61@PAGEOFF
    str x0, [sp, #-16]!
    bl "read-word/0"
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "access/2"
L55:
    ldp x29, x30, [sp], #496
    ret
"compile-body/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    bl "compile/0"
L62:
    bl "more?/0"
    cbz x0, L63
    bl "compile/0"
    b L62
L63:
    ldp x29, x30, [sp], #496
    ret
"compile-list/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    .cstring
L64:
    .asciz "("
    .text
    adrp x0, L64@PAGE
    add x0, x0, L64@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "expect/1"
    bl "read-word/0"
    str x0, [x29, #16]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L66:
    .asciz "+"
    .text
    adrp x0, L66@PAGE
    add x0, x0, L66@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L67
    ldr x0, =2
    str x0, [sp, #-16]!
    .cstring
L68:
    .asciz "    add x0, x0, x1"
    .text
    adrp x0, L68@PAGE
    add x0, x0, L68@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "operate/2"
    b L65
L67:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L69:
    .asciz "-"
    .text
    adrp x0, L69@PAGE
    add x0, x0, L69@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L70
    ldr x0, =2
    str x0, [sp, #-16]!
    .cstring
L71:
    .asciz "    sub x0, x0, x1"
    .text
    adrp x0, L71@PAGE
    add x0, x0, L71@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "operate/2"
    b L65
L70:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L72:
    .asciz "*"
    .text
    adrp x0, L72@PAGE
    add x0, x0, L72@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L73
    ldr x0, =2
    str x0, [sp, #-16]!
    .cstring
L74:
    .asciz "    mul x0, x0, x1"
    .text
    adrp x0, L74@PAGE
    add x0, x0, L74@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "operate/2"
    b L65
L73:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L75:
    .asciz "/"
    .text
    adrp x0, L75@PAGE
    add x0, x0, L75@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L76
    ldr x0, =2
    str x0, [sp, #-16]!
    .cstring
L77:
    .asciz "    sdiv x0, x0, x1"
    .text
    adrp x0, L77@PAGE
    add x0, x0, L77@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "operate/2"
    b L65
L76:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L78:
    .asciz "%"
    .text
    adrp x0, L78@PAGE
    add x0, x0, L78@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L79
    bl "compile-remainder/0"
    b L65
L79:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L80:
    .asciz "<"
    .text
    adrp x0, L80@PAGE
    add x0, x0, L80@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L81
    .cstring
L82:
    .asciz "lt"
    .text
    adrp x0, L82@PAGE
    add x0, x0, L82@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "compare/1"
    b L65
L81:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L83:
    .asciz "<="
    .text
    adrp x0, L83@PAGE
    add x0, x0, L83@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L84
    .cstring
L85:
    .asciz "le"
    .text
    adrp x0, L85@PAGE
    add x0, x0, L85@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "compare/1"
    b L65
L84:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L86:
    .asciz ">"
    .text
    adrp x0, L86@PAGE
    add x0, x0, L86@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L87
    .cstring
L88:
    .asciz "gt"
    .text
    adrp x0, L88@PAGE
    add x0, x0, L88@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "compare/1"
    b L65
L87:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L89:
    .asciz ">="
    .text
    adrp x0, L89@PAGE
    add x0, x0, L89@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L90
    .cstring
L91:
    .asciz "ge"
    .text
    adrp x0, L91@PAGE
    add x0, x0, L91@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "compare/1"
    b L65
L90:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L92:
    .asciz "=="
    .text
    adrp x0, L92@PAGE
    add x0, x0, L92@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L93
    .cstring
L94:
    .asciz "eq"
    .text
    adrp x0, L94@PAGE
    add x0, x0, L94@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "compare/1"
    b L65
L93:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L95:
    .asciz "!="
    .text
    adrp x0, L95@PAGE
    add x0, x0, L95@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L96
    .cstring
L97:
    .asciz "ne"
    .text
    adrp x0, L97@PAGE
    add x0, x0, L97@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "compare/1"
    b L65
L96:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L98:
    .asciz "do"
    .text
    adrp x0, L98@PAGE
    add x0, x0, L98@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L99
    bl "compile-body/0"
    b L65
L99:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L100:
    .asciz "var"
    .text
    adrp x0, L100@PAGE
    add x0, x0, L100@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L101
    bl "compile-var/0"
    b L65
L101:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L102:
    .asciz "set"
    .text
    adrp x0, L102@PAGE
    add x0, x0, L102@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L103
    bl "compile-set/0"
    b L65
L103:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L104:
    .asciz "if"
    .text
    adrp x0, L104@PAGE
    add x0, x0, L104@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L105
    bl "compile-if/0"
    b L65
L105:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L106:
    .asciz "while"
    .text
    adrp x0, L106@PAGE
    add x0, x0, L106@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L107
    bl "compile-while/0"
    b L65
L107:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L108:
    .asciz "load"
    .text
    adrp x0, L108@PAGE
    add x0, x0, L108@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L109
    ldr x0, =2
    str x0, [sp, #-16]!
    .cstring
L110:
    .asciz "    ldr x0, [x0, x1, lsl #3]"
    .text
    adrp x0, L110@PAGE
    add x0, x0, L110@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "operate/2"
    b L65
L109:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L111:
    .asciz "load8"
    .text
    adrp x0, L111@PAGE
    add x0, x0, L111@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L112
    ldr x0, =2
    str x0, [sp, #-16]!
    .cstring
L113:
    .asciz "    ldrb w0, [x0, x1]"
    .text
    adrp x0, L113@PAGE
    add x0, x0, L113@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "operate/2"
    b L65
L112:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L114:
    .asciz "store"
    .text
    adrp x0, L114@PAGE
    add x0, x0, L114@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L115
    ldr x0, =3
    str x0, [sp, #-16]!
    .cstring
L116:
    .asciz "    str x2, [x0, x1, lsl #3]"
    .text
    adrp x0, L116@PAGE
    add x0, x0, L116@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "operate/2"
    b L65
L115:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L117:
    .asciz "store8"
    .text
    adrp x0, L117@PAGE
    add x0, x0, L117@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L118
    ldr x0, =3
    str x0, [sp, #-16]!
    .cstring
L119:
    .asciz "    strb w2, [x0, x1]"
    .text
    adrp x0, L119@PAGE
    add x0, x0, L119@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "operate/2"
    b L65
L118:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L120:
    .asciz "and"
    .text
    adrp x0, L120@PAGE
    add x0, x0, L120@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L121
    .cstring
L122:
    .asciz "cbz"
    .text
    adrp x0, L122@PAGE
    add x0, x0, L122@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "compile-logic/1"
    b L65
L121:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L123:
    .asciz "or"
    .text
    adrp x0, L123@PAGE
    add x0, x0, L123@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L124
    .cstring
L125:
    .asciz "cbnz"
    .text
    adrp x0, L125@PAGE
    add x0, x0, L125@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "compile-logic/1"
    b L65
L124:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L126:
    .asciz "def"
    .text
    adrp x0, L126@PAGE
    add x0, x0, L126@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L127
    .cstring
L128:
    .asciz "missing ) before this def"
    .text
    adrp x0, L128@PAGE
    add x0, x0, L128@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "fail/1"
    b L65
L127:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "compile-call/1"
L65:
    .cstring
L129:
    .asciz ")"
    .text
    adrp x0, L129@PAGE
    add x0, x0, L129@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "expect/1"
    ldp x29, x30, [sp], #496
    ret
"compile-args/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    ldr x0, =0
    str x0, [x29, #16]
L130:
    bl "more?/0"
    cbz x0, L131
    bl "compile/0"
    .cstring
L132:
    .asciz "    str x0, [sp, #-16]!"
    .text
    adrp x0, L132@PAGE
    add x0, x0, L132@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [x29, #16]
    b L130
L131:
    ldr x0, [x29, #16]
    str x0, [x29, #24]
L133:
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, gt
    cbz x0, L134
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    sub x0, x0, x1
    str x0, [x29, #24]
    .cstring
L135:
    .asciz "    ldr x%d, [sp], #16"
    .text
    adrp x0, L135@PAGE
    add x0, x0, L135@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    b L133
L134:
    ldr x0, [x29, #16]
    ldp x29, x30, [sp], #496
    ret
"operate/2":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    str x1, [x29, #24]
    bl "compile-args/0"
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, ne
    cbz x0, L137
    .cstring
L138:
    .asciz "expected %d arguments"
    .text
    adrp x0, L138@PAGE
    add x0, x0, L138@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "fail/2"
    b L136
L137:
L136:
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    ldp x29, x30, [sp], #496
    ret
"compare/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    ldr x0, =2
    str x0, [sp, #-16]!
    .cstring
L139:
    .asciz "    cmp x0, x1"
    .text
    adrp x0, L139@PAGE
    add x0, x0, L139@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "operate/2"
    .cstring
L140:
    .asciz "    cset x0, %s"
    .text
    adrp x0, L140@PAGE
    add x0, x0, L140@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    ldp x29, x30, [sp], #496
    ret
"compile-remainder/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    ldr x0, =2
    str x0, [sp, #-16]!
    .cstring
L141:
    .asciz "    sdiv x2, x0, x1"
    .text
    adrp x0, L141@PAGE
    add x0, x0, L141@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "operate/2"
    .cstring
L142:
    .asciz "    msub x0, x2, x1, x0"
    .text
    adrp x0, L142@PAGE
    add x0, x0, L142@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    ldp x29, x30, [sp], #496
    ret
"compile-call/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    bl "compile-args/0"
    str x0, [x29, #24]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldrb w0, [x0, x1]
    str x0, [sp, #-16]!
    ldr x0, =95
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L144
    .cstring
L145:
    .asciz "    bl %s"
    .text
    adrp x0, L145@PAGE
    add x0, x0, L145@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    b L143
L144:
    .cstring
L146:
    .asciz "    bl \"%s/%d\""
    .text
    adrp x0, L146@PAGE
    add x0, x0, L146@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/3"
L143:
    ldp x29, x30, [sp], #496
    ret
"access/2":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    str x1, [x29, #24]
    adrp x1, "locals"@PAGE
    ldr x0, [x1, "locals"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "find/2"
    str x0, [x29, #32]
    ldr x0, [x29, #32]
    cbz x0, L148
    .cstring
L149:
    .asciz "    %s x0, [x29, #%d]"
    .text
    adrp x0, L149@PAGE
    add x0, x0, L149@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =16
    str x0, [sp, #-16]!
    ldr x0, =8
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    ldr x0, [x0, x1, lsl #3]
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "count/1"
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    mul x0, x0, x1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/3"
    b L147
L148:
    adrp x1, "globals"@PAGE
    ldr x0, [x1, "globals"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "find/2"
    cbz x0, L150
    .cstring
L151:
    .asciz "    adrp x1, \"%s\"@PAGE"
    .text
    adrp x0, L151@PAGE
    add x0, x0, L151@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    .cstring
L152:
    .asciz "    %s x0, [x1, \"%s\"@PAGEOFF]"
    .text
    adrp x0, L152@PAGE
    add x0, x0, L152@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/3"
    b L147
L150:
    .cstring
L153:
    .asciz "undefined variable: %s"
    .text
    adrp x0, L153@PAGE
    add x0, x0, L153@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "fail/2"
L147:
    ldp x29, x30, [sp], #496
    ret
"compile-set/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    bl "read-word/0"
    str x0, [x29, #16]
    bl "compile/0"
    .cstring
L154:
    .asciz "str"
    .text
    adrp x0, L154@PAGE
    add x0, x0, L154@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "access/2"
    ldp x29, x30, [sp], #496
    ret
"compile-var/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    bl "read-word/0"
    str x0, [x29, #16]
    bl "compile/0"
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    adrp x1, "locals"@PAGE
    ldr x0, [x1, "locals"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "add/2"
    adrp x1, "locals"@PAGE
    str x0, [x1, "locals"@PAGEOFF]
    adrp x1, "locals"@PAGE
    ldr x0, [x1, "locals"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "count/1"
    str x0, [sp, #-16]!
    ldr x0, =60
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, gt
    cbz x0, L156
    .cstring
L157:
    .asciz "too many variables"
    .text
    adrp x0, L157@PAGE
    add x0, x0, L157@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "fail/1"
    b L155
L156:
L155:
    .cstring
L158:
    .asciz "str"
    .text
    adrp x0, L158@PAGE
    add x0, x0, L158@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "access/2"
    ldp x29, x30, [sp], #496
    ret
"compile-if/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    bl "new-label/0"
    str x0, [x29, #16]
    bl "compile/0"
L159:
    bl "more?/0"
    cbz x0, L160
    bl "new-label/0"
    str x0, [x29, #24]
    .cstring
L161:
    .asciz "    cbz x0, L%d"
    .text
    adrp x0, L161@PAGE
    add x0, x0, L161@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    bl "compile/0"
    .cstring
L162:
    .asciz "    b L%d"
    .text
    adrp x0, L162@PAGE
    add x0, x0, L162@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    .cstring
L163:
    .asciz "L%d:"
    .text
    adrp x0, L163@PAGE
    add x0, x0, L163@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    bl "more?/0"
    cbz x0, L165
    bl "compile/0"
    b L164
L165:
L164:
    b L159
L160:
    .cstring
L166:
    .asciz "L%d:"
    .text
    adrp x0, L166@PAGE
    add x0, x0, L166@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    ldp x29, x30, [sp], #496
    ret
"compile-while/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    bl "new-label/0"
    str x0, [x29, #16]
    bl "new-label/0"
    str x0, [x29, #24]
    .cstring
L167:
    .asciz "L%d:"
    .text
    adrp x0, L167@PAGE
    add x0, x0, L167@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    bl "compile/0"
    .cstring
L168:
    .asciz "    cbz x0, L%d"
    .text
    adrp x0, L168@PAGE
    add x0, x0, L168@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    bl "compile-body/0"
    .cstring
L169:
    .asciz "    b L%d"
    .text
    adrp x0, L169@PAGE
    add x0, x0, L169@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    .cstring
L170:
    .asciz "L%d:"
    .text
    adrp x0, L170@PAGE
    add x0, x0, L170@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    ldp x29, x30, [sp], #496
    ret
"compile-logic/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    bl "new-label/0"
    str x0, [x29, #24]
    bl "compile/0"
L171:
    bl "more?/0"
    cbz x0, L172
    .cstring
L173:
    .asciz "    %s x0, L%d"
    .text
    adrp x0, L173@PAGE
    add x0, x0, L173@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/3"
    bl "compile/0"
    b L171
L172:
    .cstring
L174:
    .asciz "L%d:"
    .text
    adrp x0, L174@PAGE
    add x0, x0, L174@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    ldp x29, x30, [sp], #496
    ret
"compile-string/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    adrp x1, "pos"@PAGE
    ldr x0, [x1, "pos"@PAGEOFF]
    str x0, [x29, #16]
    bl "step/0"
L175:
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, =34
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, ne
    cbz x0, L176
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, =92
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L178
    bl "step/0"
    b L177
L178:
L177:
    bl "peek/0"
    str x0, [sp, #-16]!
    ldr x0, =0
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L180
    .cstring
L181:
    .asciz "missing \""
    .text
    adrp x0, L181@PAGE
    add x0, x0, L181@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "fail/1"
    b L179
L180:
L179:
    bl "step/0"
    b L175
L176:
    bl "step/0"
    bl "new-label/0"
    str x0, [x29, #24]
    .cstring
L182:
    .asciz "    .cstring"
    .text
    adrp x0, L182@PAGE
    add x0, x0, L182@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    .cstring
L183:
    .asciz "L%d:"
    .text
    adrp x0, L183@PAGE
    add x0, x0, L183@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    .cstring
L184:
    .asciz "    .asciz %s"
    .text
    adrp x0, L184@PAGE
    add x0, x0, L184@PAGEOFF
    str x0, [sp, #-16]!
    adrp x1, "src"@PAGE
    ldr x0, [x1, "src"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    adrp x1, "pos"@PAGE
    ldr x0, [x1, "pos"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "slice/3"
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    .cstring
L185:
    .asciz "    .text"
    .text
    adrp x0, L185@PAGE
    add x0, x0, L185@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    .cstring
L186:
    .asciz "    adrp x0, L%d@PAGE"
    .text
    adrp x0, L186@PAGE
    add x0, x0, L186@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    .cstring
L187:
    .asciz "    add x0, x0, L%d@PAGEOFF"
    .text
    adrp x0, L187@PAGE
    add x0, x0, L187@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    ldp x29, x30, [sp], #496
    ret
"compile-char/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    bl "step/0"
    bl "step/0"
    str x0, [x29, #16]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =92
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L189
    bl "step/0"
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "decode-escape/1"
    str x0, [x29, #16]
    b L188
L189:
L188:
    bl "step/0"
    str x0, [sp, #-16]!
    ldr x0, =39
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, ne
    cbz x0, L191
    .cstring
L192:
    .asciz "missing '"
    .text
    adrp x0, L192@PAGE
    add x0, x0, L192@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "fail/1"
    b L190
L191:
L190:
    .cstring
L193:
    .asciz "    ldr x0, =%d"
    .text
    adrp x0, L193@PAGE
    add x0, x0, L193@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    ldp x29, x30, [sp], #496
    ret
"decode-escape/1":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    str x0, [x29, #16]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =110
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L195
    ldr x0, =10
    b L194
L195:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, =116
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, eq
    cbz x0, L196
    ldr x0, =9
    b L194
L196:
    ldr x0, [x29, #16]
L194:
    ldp x29, x30, [sp], #496
    ret
"compile-def/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    bl "read-word/0"
    str x0, [x29, #16]
    ldr x0, =0
    adrp x1, "locals"@PAGE
    str x0, [x1, "locals"@PAGEOFF]
    .cstring
L197:
    .asciz "("
    .text
    adrp x0, L197@PAGE
    add x0, x0, L197@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "expect/1"
L198:
    bl "more?/0"
    cbz x0, L199
    bl "read-word/0"
    str x0, [sp, #-16]!
    adrp x1, "locals"@PAGE
    ldr x0, [x1, "locals"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "add/2"
    adrp x1, "locals"@PAGE
    str x0, [x1, "locals"@PAGEOFF]
    b L198
L199:
    .cstring
L200:
    .asciz ")"
    .text
    adrp x0, L200@PAGE
    add x0, x0, L200@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "expect/1"
    adrp x1, "locals"@PAGE
    ldr x0, [x1, "locals"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "count/1"
    str x0, [x29, #24]
    .cstring
L201:
    .asciz "\"%s/%d\":"
    .text
    adrp x0, L201@PAGE
    add x0, x0, L201@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/3"
    .cstring
L202:
    .asciz "    stp x29, x30, [sp, #-496]!"
    .text
    adrp x0, L202@PAGE
    add x0, x0, L202@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    .cstring
L203:
    .asciz "    mov x29, sp"
    .text
    adrp x0, L203@PAGE
    add x0, x0, L203@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    ldr x0, =0
    str x0, [x29, #32]
L204:
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, [x29, #24]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    cmp x0, x1
    cset x0, lt
    cbz x0, L205
    .cstring
L206:
    .asciz "    str x%d, [x29, #%d]"
    .text
    adrp x0, L206@PAGE
    add x0, x0, L206@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, =16
    str x0, [sp, #-16]!
    ldr x0, =8
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    mul x0, x0, x1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [sp, #-16]!
    ldr x2, [sp], #16
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/3"
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, =1
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    add x0, x0, x1
    str x0, [x29, #32]
    b L204
L205:
    bl "compile-body/0"
    .cstring
L207:
    .asciz "    ldp x29, x30, [sp], #496"
    .text
    adrp x0, L207@PAGE
    add x0, x0, L207@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    .cstring
L208:
    .asciz "    ret"
    .text
    adrp x0, L208@PAGE
    add x0, x0, L208@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    ldp x29, x30, [sp], #496
    ret
"compile-global/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    bl "read-word/0"
    str x0, [x29, #16]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    adrp x1, "globals"@PAGE
    ldr x0, [x1, "globals"@PAGEOFF]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "add/2"
    adrp x1, "globals"@PAGE
    str x0, [x1, "globals"@PAGEOFF]
    .cstring
L209:
    .asciz "    .data"
    .text
    adrp x0, L209@PAGE
    add x0, x0, L209@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    .cstring
L210:
    .asciz "    .p2align 3"
    .text
    adrp x0, L210@PAGE
    add x0, x0, L210@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    .cstring
L211:
    .asciz "\"%s\":"
    .text
    adrp x0, L211@PAGE
    add x0, x0, L211@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    .cstring
L212:
    .asciz "    .quad %s"
    .text
    adrp x0, L212@PAGE
    add x0, x0, L212@PAGEOFF
    str x0, [sp, #-16]!
    bl "read-word/0"
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "emit/2"
    .cstring
L213:
    .asciz "    .text"
    .text
    adrp x0, L213@PAGE
    add x0, x0, L213@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    ldp x29, x30, [sp], #496
    ret
"compile-decl/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    .cstring
L214:
    .asciz "("
    .text
    adrp x0, L214@PAGE
    add x0, x0, L214@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "expect/1"
    bl "read-word/0"
    str x0, [x29, #16]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L216:
    .asciz "def"
    .text
    adrp x0, L216@PAGE
    add x0, x0, L216@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L217
    bl "compile-def/0"
    b L215
L217:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    .cstring
L218:
    .asciz "global"
    .text
    adrp x0, L218@PAGE
    add x0, x0, L218@PAGEOFF
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "same?/2"
    cbz x0, L219
    bl "compile-global/0"
    b L215
L219:
    .cstring
L220:
    .asciz "expected def or global, got %s"
    .text
    adrp x0, L220@PAGE
    add x0, x0, L220@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x1, [sp], #16
    ldr x0, [sp], #16
    bl "fail/2"
L215:
    .cstring
L221:
    .asciz ")"
    .text
    adrp x0, L221@PAGE
    add x0, x0, L221@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "expect/1"
    ldp x29, x30, [sp], #496
    ret
"main/0":
    stp x29, x30, [sp, #-496]!
    mov x29, sp
    bl "read-all/0"
    adrp x1, "src"@PAGE
    str x0, [x1, "src"@PAGEOFF]
    .cstring
L222:
    .asciz ".globl _main"
    .text
    adrp x0, L222@PAGE
    add x0, x0, L222@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    .cstring
L223:
    .asciz ".p2align 2"
    .text
    adrp x0, L223@PAGE
    add x0, x0, L223@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    .cstring
L224:
    .asciz "_main:"
    .text
    adrp x0, L224@PAGE
    add x0, x0, L224@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    .cstring
L225:
    .asciz "    b \"main/0\""
    .text
    adrp x0, L225@PAGE
    add x0, x0, L225@PAGEOFF
    str x0, [sp, #-16]!
    ldr x0, [sp], #16
    bl "emit/1"
    bl "skip-space/0"
L226:
    bl "peek/0"
    cbz x0, L227
    bl "compile-decl/0"
    bl "skip-space/0"
    b L226
L227:
    ldr x0, =0
    ldp x29, x30, [sp], #496
    ret
