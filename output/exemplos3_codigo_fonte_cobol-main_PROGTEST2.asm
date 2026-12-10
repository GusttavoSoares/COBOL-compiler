.data
.align 3
_RT_POW10: .double 1.0, 10.0, 100.0, 1000.0, 10000.0, 100000.0, 1000000.0, 10000000.0, 100000000.0, 1000000000.0, 10000000000.0, 100000000000.0, 1000000000000.0, 10000000000000.0, 100000000000000.0, 1000000000000000.0, 10000000000000000.0, 100000000000000000.0, 1000000000000000000.0, 10000000000000000000.0, 100000000000000000000.0, 1000000000000000000000.0, 10000000000000000000000.0
_RT_ZERO: .double 0.0
_RT_ONE: .double 1.0
_RT_TEN: .double 10.0
_RT_HALF: .double 0.5
_RT_MAGIC: .double 4503599627370496.0
_RT_TWO32: .double 4294967296.0
_RT_EPSA: .double 0.000000001
_RT_EPSR: .double 0.000000000000002
_RT_EPSC: .double 0.000000000001
_RT_THOUSAND: .double 1000.0
_RT_DAY: .double 86400.0
.align 2
_RT_EXC: .word 0
_RT_DIVZ: .word 0
_RT_UPTR: .word 0
_RT_PSTK_GUARD: .word -1, 0
_RT_PSTK: .space 8192
_RT_PSP: .word _RT_PSTK
_RT_OVFMSG: .asciiz "libcob: error: stack overflow, possible PERFORM depth exceeded\n"
_RT_INBUF: .space 1028
_RT_SIBUF: .space 1024
_RT_SIPOS: .word 0, 0, 0
_RT_EDBUF: .space 64
_RT_NUMBUF: .space 64
_RT_IP: .space 64
_RT_DT: .space 40
_RT_DECPT: .byte '.'
_NL: .asciiz "\n"
_RT_ERRMSG1: .asciiz "libcob: error: file status "
_RT_ERRMSG2: .asciiz " for file "
.align 2
_RT_TZOFF: .word -10800
_RT_FIXDT: .word 0, 0, 0, 0, 0, 0, 0, 0, 0
_RT_ARGS: .space 128
_RT_TMPI: .word 0
_RT_USRC: .word 0
_RT_ULEN: .word 0
.align 3
.align 2
_FB0: .space 1024
_FB1: .space 1024
_FB2: .space 1024
_FB3: .space 1024
_FB4: .space 1024
_FB5: .space 1024
_FB6: .space 1024
_FB7: .space 1024
.align 2
R0:    # RETURN-CODE
    .byte 48:9
R1:    # WS-NOME
    .byte 32:30
R2:    # WS-IDADE
    .ascii "00"
R3:    # WS-KEY
    .ascii "00"
LT0:
    .ascii "libcob: error: module 'INITSCR' not found"
    .byte 10
    .byte 0
LT1:
    .ascii "libcob: error: module 'KEYPAD' not found"
    .byte 10
    .byte 0
LT2:
    .ascii "libcob: error: module 'NOECHO' not found"
    .byte 10
    .byte 0
LT3:
    .ascii "libcob: error: module 'CLEAR' not found"
    .byte 10
    .byte 0
LT4:
    .ascii "=== CADASTRO DE USU"
    .byte -61
    .byte -127
    .ascii "RIO ==="
    .byte 0
LT5:
    .ascii "libcob: error: module 'MVPRINTW' not found"
    .byte 10
    .byte 0
LT6:
    .ascii "Nome: "
    .byte 0
LT7:
    .ascii "Idade: "
    .byte 0
LT8:
    .ascii "libcob: error: module 'REFRESH' not found"
    .byte 10
    .byte 0
LT9:
    .ascii "libcob: error: module 'MVSCANW' not found"
    .byte 10
    .byte 0
LT10:
    .ascii "Cadastro conclu"
    .byte -61
    .byte -83
    .ascii "do!"
    .byte 0
LT11:
    .ascii "Nome digitado: "
    .byte 0
LT12:
    .ascii "Idade digitada: "
    .byte 0
LT13:
    .ascii "libcob: error: module 'GETCH' not found"
    .byte 10
    .byte 0
LT14:
    .ascii "libcob: error: module 'ENDWIN' not found"
    .byte 10
    .byte 0

.text
.globl main
main:
P0:    # MAIN-PROCESS
    la $a0, LT0
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $a0, LT1
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $a0, LT2
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $a0, LT3
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, LT4
    sw $t0, _RT_ARGS+8
    la $a0, LT5
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, LT6
    sw $t0, _RT_ARGS+8
    la $a0, LT5
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, LT7
    sw $t0, _RT_ARGS+8
    la $a0, LT5
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $a0, LT8
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, R1+0
    sw $t0, _RT_ARGS+8
    la $a0, LT9
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, R2+0
    sw $t0, _RT_ARGS+8
    la $a0, LT9
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $a0, LT3
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, LT10
    sw $t0, _RT_ARGS+8
    la $a0, LT5
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, LT11
    sw $t0, _RT_ARGS+8
    la $a0, LT5
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, R1+0
    sw $t0, _RT_ARGS+8
    la $a0, LT5
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, LT12
    sw $t0, _RT_ARGS+8
    la $a0, LT5
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, R2+0
    sw $t0, _RT_ARGS+8
    la $a0, LT5
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $a0, LT8
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, R3+0
    sw $t0, _RT_ARGS+0
    la $a0, LT13
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $a0, LT14
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    li $v0, 10
    syscall
_PE0:
    li $a0, 0
    jal _pend
    li $v0, 10
    syscall

# ===== runtime =====
_pend:
    lw $t0, _RT_PSP
    lw $t1, -8($t0)
    bne $t1, $a0, _pend_ret
    addiu $t0, $t0, -8
    sw $t0, _RT_PSP
    lw $t1, 4($t0)
    jr $t1
_pend_ret:
    jr $ra
