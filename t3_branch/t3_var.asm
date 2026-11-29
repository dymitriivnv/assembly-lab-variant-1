; =====================================================================
;  Задание 3. Вариантная функция
;  ФИО: Иванов Мухаммад Димитри Иванов
;  Группа: 1-МД-7
;  Вариант: 1
; =====================================================================

%include "abi.inc"

section .text
global t3_var

; uint64_t t3_var(uint64_t n)
; Variant 1: n! (факториал)
; При переполнении возвращает 0

t3_var:
    mov     rax, 1
    mov     r10, 2

.loop:
    cmp     r10, ARG1
    ja      .done

    mul     r10
    jc      .overflow

    inc     r10
    jmp     .loop

.overflow:
    xor     eax, eax
    ret

.done:
    ret
