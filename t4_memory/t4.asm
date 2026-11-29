; =====================================================================
;  Задание 4. Память, массивы, строки
;  ФИО: Иванов Мухаммад Димитри Иванов
;  Группа: 1-МД-7
;  Вариант: 1
; =====================================================================

%include "abi.inc"

section .rodata
hex_digits db "0123456789abcdef"

section .text
global arr_sum, my_strlen, xor_buf, to_hex

; int64_t arr_sum(const int32_t* a, size_t n)
arr_sum:
    xor     eax, eax
    xor     r10d, r10d

.loop:
    cmp     r10, ARG2
    jae     .done

    movsxd  r11, dword [ARG1 + r10*4]
    add     rax, r11
    inc     r10
    jmp     .loop

.done:
    ret


; size_t my_strlen(const char* s)
my_strlen:
    mov     r10, ARG1
    xor     eax, eax

.loop:
    cmp     byte [r10 + rax], 0
    je      .done

    inc     rax
    jmp     .loop

.done:
    ret


; void xor_buf(uint8_t* buf, size_t n, uint8_t key)
xor_buf:
    mov     r10, ARG1
    xor     r11d, r11d
    mov     r9b, ARG3b

.loop:
    cmp     r11, ARG2
    jae     .done

    xor     byte [r10], r9b
    inc     r10
    inc     r11
    jmp     .loop

.done:
    ret


; void to_hex(const uint8_t* src, size_t n, char* dst)
to_hex:
    mov     r10, ARG1
    mov     r11, ARG2
    mov     r9, ARG3
    lea     r8, [rel hex_digits]

.loop:
    test    r11, r11
    jz      .done

    movzx   eax, byte [r10]

    ; High nibble
    mov     edx, eax
    shr     edx, 4
    mov     dl, [r8 + rdx]
    mov     [r9], dl

    ; Low nibble
    and     eax, 0x0f
    mov     al, [r8 + rax]
    mov     [r9 + 1], al

    inc     r10
    add     r9, 2
    dec     r11
    jmp     .loop

.done:
    mov     byte [r9], 0
    ret