; =====================================================================
;  Задание 4. Индивидуальная функция
;  ФИО: Иванов Мухаммад Димитри Иванов
;  Группа: 1-МД-7
;  Вариант: 1
; =====================================================================

%include "abi.inc"

section .text

%if VARIANT == 1

; size_t count_byte(const uint8_t* p, size_t n, uint8_t b)
global count_byte

count_byte:
    xor     eax, eax
    xor     r10d, r10d
    mov     r11b, ARG3b

.loop:
    cmp     r10, ARG2
    jae     .done

    cmp     byte [ARG1 + r10], r11b
    jne     .next

    inc     eax

.next:
    inc     r10
    jmp     .loop

.done:
    ret

%elif VARIANT == 2

; size_t argmax_i32(const int32_t* a, size_t n)
global argmax_i32
argmax_i32:
    xor     eax, eax
    ret

%elif VARIANT == 3

; void reverse_i32(int32_t* a, size_t n)
global reverse_i32
reverse_i32:
    xor     eax, eax
    ret

%elif VARIANT == 4

; void to_upper(char* s)
global to_upper
to_upper:
    xor     eax, eax
    ret

%elif VARIANT == 5

; size_t count_words(const char* s)
global count_words
count_words:
    xor     eax, eax
    ret

%elif VARIANT == 6

; int my_memcmp(const uint8_t* a, const uint8_t* b, size_t n)
global my_memcmp
my_memcmp:
    xor     eax, eax
    ret

%elif VARIANT == 7

; void caesar(char* s, uint8_t k)
global caesar
caesar:
    xor     eax, eax
    ret

%elif VARIANT == 8

; size_t count_digits_str(const char* s)
global count_digits_str
count_digits_str:
    xor     eax, eax
    ret

%elif VARIANT == 9

; size_t replace_byte(uint8_t* p, size_t n, uint8_t from, uint8_t to)
global replace_byte
replace_byte:
    xor     eax, eax
    ret

%elif VARIANT == 10

; int is_palindrome(const char* s)
global is_palindrome
is_palindrome:
    xor     eax, eax
    ret

%endif