
; =====================================================================
;  Задание 5. Стек, вызовы функций, взаимодействие с C++
;  ФИО: Иванов Мухаммад Димитри Иванов
;  Группа: 1-МД-7
;  Вариант: 1
; =====================================================================

%include "abi.inc"

extern hash_v
extern on_tamper

section .text
global fact_rec, apply_sum, check_integrity

; uint64_t fact_rec(uint64_t n)
fact_rec:
    push    rbp
    mov     rbp, rsp
    push    rbx
    sub     rsp, 8 + SHADOW

    mov     rbx, ARG1
    mov     eax, 1
    cmp     rbx, 1
    jbe     .done

    lea     ARG1, [rbx - 1]
    call    fact_rec
    imul    rax, rbx

.done:
    mov     rbx, [rbp - 8]
    mov     rsp, rbp
    pop     rbp
    ret


; int64_t apply_sum(const int32_t* a, size_t n, int64_t (*f)(int32_t))
; sum = f(a[0]) + f(a[1]) + ... + f(a[n-1])
apply_sum:
    push    rbp
    mov     rbp, rsp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     r12, ARG1        ; array pointer
    mov     r13, ARG2        ; length
    mov     r14, ARG3         ; function pointer
    xor     rbx, rbx         ; index
    xor     r15, r15         ; sum

.loop:
    cmp     rbx, r13
    jae     .done

    movsxd  rcx, dword [r12 + rbx*4]
    call    r14
    add     r15, rax

    inc     rbx
    jmp     .loop

.done:
    mov     rax, r15

    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret


; int check_integrity(const uint8_t* p, size_t n, uint32_t expected)
; if hash_v(p, n) == expected: return 1
; otherwise call on_tamper(hash, expected) and return 0
check_integrity:
    push    rbp
    mov     rbp, rsp
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 32

    mov     r13, ARG1        ; data pointer
    mov     r14, ARG2        ; length
    mov     r12d, ARG3d      ; expected hash

    mov     rcx, r13
    mov     rdx, r14
    call    hash_v

    mov     ebx, eax         ; actual hash
    cmp     eax, r12d
    jne     .tampered

    mov     eax, 1
    jmp     .done

.tampered:
    mov     ecx, ebx         ; actual hash
    mov     edx, r12d        ; expected hash
    call    on_tamper

    xor     eax, eax

.done:
    add     rsp, 32
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret
