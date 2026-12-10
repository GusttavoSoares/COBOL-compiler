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
R4:    # WS-IDADE-STR
    .ascii "   "
LT0:
    .ascii "COME"
    .byte -61
    .byte -121
    .ascii "A"
    .byte 0
LT1:
    .ascii "libcob: error: module 'INITSCR' not found"
    .byte 10
    .byte 0
LT2:
    .ascii "libcob: error: module 'CLEAR' not found"
    .byte 10
    .byte 0
LT3:
    .ascii "=== CADASTRO ==="
    .byte 0
LT4:
    .ascii "libcob: error: module 'MVPRINTW' not found"
    .byte 10
    .byte 0
LT5:
    .ascii "Nome: "
    .byte 0
LT6:
    .ascii "libcob: error: module 'REFRESH' not found"
    .byte 10
    .byte 0
LT7:
    .ascii "libcob: error: module 'SCANW' not found"
    .byte 10
    .byte 0
LT8:
    .ascii "Idade: "
    .byte 0
LT9:
    .ascii "WS-IDADE "
    .byte 0
LT10:
    .ascii "WS-IDADE-STR"
    .byte 0
LT11:
    .ascii "NOME"
    .byte 0
LT12:
    .ascii "Cadastro conclu"
    .byte -61
    .byte -83
    .ascii "do!"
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
P0:    # main-section
    la $a0, LT0
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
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
    la $t0, LT3
    sw $t0, _RT_ARGS+8
    la $a0, LT4
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, LT5
    sw $t0, _RT_ARGS+8
    la $a0, LT4
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $a0, LT6
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, R1+0
    sw $t0, _RT_ARGS+0
    la $a0, LT7
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, LT8
    sw $t0, _RT_ARGS+8
    la $a0, LT4
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $a0, LT6
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, R2+0
    sw $t0, _RT_ARGS+0
    la $a0, LT7
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $a0, LT9
    li $v0, 4
    syscall
    la $a0, R2+0
    li $a1, 2
    li $a2, 0
    li $a3, 0
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT10
    li $v0, 4
    syscall
    la $a0, R4+0
    li $a1, 3
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT11
    li $v0, 4
    syscall
    la $a0, R1+0
    li $a1, 30
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R4+0
    li $a1, 3
    la $a2, R2+0
    li $a3, 2
    jal _amoven
    la $a0, LT2
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, LT12
    sw $t0, _RT_ARGS+8
    la $a0, LT4
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, LT5
    sw $t0, _RT_ARGS+8
    la $a0, LT4
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, R1+0
    sw $t0, _RT_ARGS+8
    la $a0, LT4
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, LT8
    sw $t0, _RT_ARGS+8
    la $a0, LT4
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $t0, R4+0
    sw $t0, _RT_ARGS+8
    la $a0, LT4
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $a0, LT9
    li $v0, 4
    syscall
    la $a0, R2+0
    li $a1, 2
    li $a2, 0
    li $a3, 0
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT10
    li $v0, 4
    syscall
    la $a0, R4+0
    li $a1, 3
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT11
    li $v0, 4
    syscall
    la $a0, R1+0
    li $a1, 30
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT6
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
    la $a0, LT9
    li $v0, 4
    syscall
    la $a0, R2+0
    li $a1, 2
    li $a2, 0
    li $a3, 0
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT10
    li $v0, 4
    syscall
    la $a0, R4+0
    li $a1, 3
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT11
    li $v0, 4
    syscall
    la $a0, R1+0
    li $a1, 30
    jal _aprint
    li $a0, 10
    li $v0, 11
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
_ndisp:
    move $t0, $a0
    move $t1, $a1
    beqz $a2, _ndisp_digits
    addu $t2, $t0, $t1
    lbu $t3, -1($t2)
    li $a0, 43
    blt $t3, 112, _ndisp_sign
    bgt $t3, 121, _ndisp_sign
    li $a0, 45
_ndisp_sign:
    li $v0, 11
    syscall
_ndisp_digits:
    sub $t4, $t1, $a3
    li $t5, 0
_ndisp_loop:
    beq $t5, $t1, _ndisp_end
    bne $t5, $t4, _ndisp_char
    lbu $a0, _RT_DECPT
    li $v0, 11
    syscall
_ndisp_char:
    addu $t2, $t0, $t5
    lbu $a0, 0($t2)
    blt $a0, 112, _ndisp_put
    bgt $a0, 121, _ndisp_put
    addiu $a0, $a0, -64
_ndisp_put:
    li $v0, 11
    syscall
    addiu $t5, $t5, 1
    j _ndisp_loop
_ndisp_end:
    jr $ra
_aprint:
    move $t0, $a0
    move $t1, $a1
_aprint_loop:
    blez $t1, _aprint_end
    lbu $a0, 0($t0)
    li $v0, 11
    syscall
    addiu $t0, $t0, 1
    addiu $t1, $t1, -1
    j _aprint_loop
_aprint_end:
    jr $ra
_amove:
    li $t0, 0
    bgeu $a2, $a0, _amove_fwd
    addu $t1, $a2, $a3
    bleu $t1, $a0, _amove_fwd
    move $t0, $a3
    ble $t0, $a1, _amove_bk
    move $t0, $a1
_amove_bk:
    move $t3, $t0
_amove_bk_loop:
    blez $t3, _amove_pad_init
    addiu $t3, $t3, -1
    addu $t1, $a2, $t3
    lbu $t2, 0($t1)
    addu $t1, $a0, $t3
    sb $t2, 0($t1)
    j _amove_bk_loop
_amove_fwd:
    bge $t0, $a1, _amove_end
    bge $t0, $a3, _amove_pad
    addu $t1, $a2, $t0
    lbu $t2, 0($t1)
    addu $t1, $a0, $t0
    sb $t2, 0($t1)
    addiu $t0, $t0, 1
    j _amove_fwd
_amove_pad_init:
    move $t0, $a3
_amove_pad:
    bge $t0, $a1, _amove_end
    li $t2, 32
    addu $t1, $a0, $t0
    sb $t2, 0($t1)
    addiu $t0, $t0, 1
    j _amove_pad
_amove_end:
    jr $ra
_amoven:
    addiu $sp, $sp, -12
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    sw $a1, 8($sp)
    jal _amove
    lw $a0, 4($sp)
    lw $a1, 8($sp)
    ble $a3, $a1, _amoven_last
    move $a3, $a1
_amoven_last:
    blez $a3, _amoven_ret
    addu $t0, $a0, $a3
    lbu $t1, -1($t0)
    blt $t1, 112, _amoven_ret
    bgt $t1, 121, _amoven_ret
    addiu $t1, $t1, -64
    sb $t1, -1($t0)
_amoven_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 12
    jr $ra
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
