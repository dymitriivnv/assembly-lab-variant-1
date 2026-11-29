
; =====================================================================
;  Задание 5. Хеш-функция варианта
;  ФИО: Иванов Мухаммад Димитри Иванов
;  Группа: 1-МД-7
;  Вариант: 1
; =====================================================================

%include "abi.inc"

section .text
global hash_v

%if VARIANT == 1

; uint32_t hash_v(const uint8_t* p, size_t n)
; DJB2: hash = hash * 33 + byte
hash_v:
    mov     r10, ARG1
    mov     r11, ARG2
    mov     eax, 5381

.loop:
    test    r11, r11
    jz      .done

    mov     r8d, eax
    shl     r8d, 5
    add     r8d, eax

    movzx   edx, byte [r10]
    add     r8d, edx

    mov     eax, r8d
    inc     r10
    dec     r11
    jmp     .loop

.done:
    ret

%elif VARIANT == 2

global hash_v
hash_v:
    xor     eax, eax
    ret

%elif VARIANT == 3

global hash_v
hash_v:
    xor     eax, eax
    ret

%elif VARIANT == 4

global hash_v
hash_v:
    xor     eax, eax
    ret

%elif VARIANT == 5

global hash_v
hash_v:
    xor     eax, eax
    ret

%elif VARIANT == 6

global hash_v
hash_v:
    xor     eax, eax
    ret

%elif VARIANT == 7

global hash_v
hash_v:
    xor     eax, eax
    ret

%elif VARIANT == 8

global hash_v
hash_v:
    xor     eax, eax
    ret

%elif VARIANT == 9

global hash_v
hash_v:
    xor     eax, eax
    ret

%elif VARIANT == 10

global hash_v
hash_v:
    xor     eax, eax
    ret

%endif
