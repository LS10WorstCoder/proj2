.section .data
prompt:
    .ascii "Enter a number: "
    prompt_len = . - prompt

output:
    .ascii "The double is: "
    output_len = . - output

newline:
    .ascii "\n"

.section .bss
    .lcomm buffer, 32
    .lcomm result, 32

.section .text
.globl _start

_start:
    movq $1, %rax
    movq $1, %rdi
    leaq prompt(%rip), %rsi
    movq $prompt_len, %rdx
    syscall

    movq $0, %rax
    movq $0, %rdi
    leaq buffer(%rip), %rsi
    movq $32, %rdx
    syscall

    leaq buffer(%rip), %rsi
    call atoi

    shlq $1, %rax

    leaq result(%rip), %rdi
    call itoa
    movq %rax, %r12

    movq $1, %rax
    movq $1, %rdi
    leaq output(%rip), %rsi
    movq $output_len, %rdx
    syscall

    movq $1, %rax
    movq $1, %rdi
    leaq result(%rip), %rsi
    movq %r12, %rdx
    syscall

    movq $1, %rax
    movq $1, %rdi
    leaq newline(%rip), %rsi
    movq $1, %rdx
    syscall

    movq $60, %rax
    movq $0, %rdi
    syscall

atoi:
    xorq %rax, %rax
    xorq %rcx, %rcx
    xorq %r10, %r10

    movb (%rsi), %cl
    cmpb $'-', %cl
    jne atoi_loop
    movq $1, %r10
    incq %rsi

atoi_loop:
    movb (%rsi), %cl
    cmpb $'0', %cl
    jl atoi_done
    cmpb $'9', %cl
    jg atoi_done
    subb $'0', %cl
    imulq $10, %rax
    movzbq %cl, %rcx
    addq %rcx, %rax
    incq %rsi
    jmp atoi_loop

atoi_done:
    cmpq $1, %r10
    jne atoi_end
    negq %rax
atoi_end:
    ret

itoa:
    movq %rdi, %r8
    movq %rdi, %r9
    xorq %r10, %r10

    cmpq $0, %rax
    jge itoa_check_zero
    movq $1, %r10
    negq %rax

itoa_check_zero:
    cmpq $0, %rax
    jne itoa_convert
    movb $'0', (%r9)
    incq %r9
    jmp itoa_finalize

itoa_convert:
    movq $10, %rcx

itoa_loop:
    cmpq $0, %rax
    je itoa_check_neg
    xorq %rdx, %rdx
    divq %rcx
    addb $'0', %dl
    movb %dl, (%r9)
    incq %r9
    jmp itoa_loop

itoa_check_neg:
    cmpq $1, %r10
    jne itoa_finalize
    movb $'-', (%r9)
    incq %r9

itoa_finalize:
    movq %r9, %rax
    subq %r8, %rax

    movq %r8, %rdi
    movq %r9, %rsi
    decq %rsi

itoa_reverse:
    cmpq %rdi, %rsi
    jle itoa_done2
    movb (%rdi), %cl
    movb (%rsi), %dl
    movb %dl, (%rdi)
    movb %cl, (%rsi)
    incq %rdi
    decq %rsi
    jmp itoa_reverse

itoa_done2:
    ret