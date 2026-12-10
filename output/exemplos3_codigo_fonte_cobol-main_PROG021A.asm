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
W0: .word 0
W1: .word 0
W2: .word 0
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
R1:    # REG-USUARIO
    .byte 32:30
R4:    # FS-USUARIO
    .ascii "  "
R5:    # FIM-ARQUIVO
    .ascii "N"
R6:    # LOGIN-VALIDO
    .ascii "N"
R7:    # ENTRADA-USUARIO
    .byte 32:30
R10:    # MSG-LOGIN-OK
    .ascii "Login realizado com sucesso!"
    .byte 32:22
R11:    # MSG-LOGIN-ERRO
    .ascii "Usu"
    .byte -61
    .byte -95
    .ascii "rio ou senha inv"
    .byte -61
    .byte -95
    .ascii "lidos."
    .byte 32:21
FN0: .asciiz "ARQ-USUARIOS"
FP0: .asciiz "USUARIO.dat"
.align 2
FB0: .space 512
F0: .word -1, 0, 0, 0, 0, FB0, FP0, R1, 30
LT0:
    .ascii "DIGITE USUARIO: "
    .byte 0
LT1:
    .ascii "DIGITE SENHA: "
    .byte 0
LT2:
    .ascii "00"
    .byte 0
LT3:
    .ascii "Erro ao abrir o arquivo. STATUS: "
    .byte 0
LT4:
    .ascii "S"
    .byte 0

.text
.globl main
main:
P0:    # INICIO-PROGRAMA
    la $a0, LT0
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R7+0
    li $a1, 20
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, LT1
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R7+20
    li $a1, 10
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, F0
    li $a1, 1
    jal _fopen
    move $a0, $v0
    addiu $sp, $sp, -4
    sw $a0, 0($sp)
    la $a1, R4+0
    lw $a0, 0($sp)
    addiu $sp, $sp, 4
    sw $zero, W0
    la $a2, FN0
    jal _fstat
    la $a2, LT2
    li $a3, 2
    la $a0, R4+0
    li $a1, 2
    jal _acmp
    li $t0, 1
    bnez $v0, _L1
    li $t0, 0
_L1:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L2
    la $a0, LT3
    li $v0, 4
    syscall
    la $a0, R4+0
    li $a1, 2
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
_L2:
_L4:
    la $a2, LT4
    li $a3, 1
    la $a0, R5+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L6
    li $t0, 0
_L6:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a2, LT4
    li $a3, 1
    la $a0, R6+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L7
    li $t0, 0
_L7:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    or $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L5
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 1
    la $t1, _L8
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P1
_L8:
    j _L4
_L5:
    la $a2, LT4
    li $a3, 1
    la $a0, R6+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L9
    li $t0, 0
_L9:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L10
    la $a0, R10+0
    li $a1, 50
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    j _L11
_L10:
    la $a0, R11+0
    li $a1, 50
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
_L11:
    la $a0, F0
    jal _fclose
    move $a0, $v0
    addiu $sp, $sp, -4
    sw $a0, 0($sp)
    la $a1, R4+0
    lw $a0, 0($sp)
    addiu $sp, $sp, 4
    sw $zero, W1
    la $a2, FN0
    jal _fstat
    li $v0, 10
    syscall
_PE0:
    li $a0, 0
    jal _pend
P1:    # ACHAR-USUARIO
    la $a0, F0
    jal _fread
    move $a0, $v0
    addiu $sp, $sp, -4
    sw $a0, 0($sp)
    la $a1, R4+0
    lw $a0, 0($sp)
    addiu $sp, $sp, 4
    la $a2, FN0
    jal _fstat
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    li $t0, 1
    beq $v0, 10, _L12
    li $t0, 0
    blt $v0, 20, _L13
    bge $v0, 30, _L13
    li $t0, 1
_L12:
_L13:
    sw $t0, W2
    lw $v0, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, W2
    beqz $t0, _L14
    la $a0, R5+0
    li $a1, 1
    la $a2, LT4
    li $a3, 1
    jal _amove
_L14:
    lw $t0, W2
    bnez $t0, _L15
    la $a2, R7+0
    li $a3, 20
    la $a0, R1+0
    li $a1, 20
    jal _acmp
    li $t0, 1
    beqz $v0, _L16
    li $t0, 0
_L16:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a2, R7+20
    li $a3, 10
    la $a0, R1+20
    li $a1, 10
    jal _acmp
    li $t0, 1
    beqz $v0, _L17
    li $t0, 0
_L17:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    and $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L18
    la $a0, R6+0
    li $a1, 1
    la $a2, LT4
    li $a3, 1
    jal _amove
_L18:
_L15:
_PE1:
    li $a0, 1
    jal _pend
    li $v0, 10
    syscall

# ===== runtime =====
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
_acmp:
    li $t0, 0
    move $t5, $a1
    bge $a1, $a3, _acmp_loop
    move $t5, $a3
_acmp_loop:
    bge $t0, $t5, _acmp_eq
    li $t1, 32
    bge $t0, $a1, _acmp_b
    addu $t3, $a0, $t0
    lbu $t1, 0($t3)
_acmp_b:
    li $t2, 32
    bge $t0, $a3, _acmp_cmp
    addu $t3, $a2, $t0
    lbu $t2, 0($t3)
_acmp_cmp:
    addiu $t0, $t0, 1
    beq $t1, $t2, _acmp_loop
    li $v0, -1
    bltu $t1, $t2, _acmp_ret
    li $v0, 1
    jr $ra
_acmp_eq:
    li $v0, 0
_acmp_ret:
    jr $ra
_accept:
# reads one line of stdin through fd 0 (syscall 14): at end of input MARS
# returns 0 there instead of failing like syscall 8. Returns $v0 = line,
# $v1 = length (CR/LF removed). _RT_SIPOS: pos, len, eof.
    addiu $sp, $sp, -4
    sw $s0, 0($sp)
    li $s0, 0
_acc_next:
    lw $t0, _RT_SIPOS
    lw $t1, _RT_SIPOS+4
    blt $t0, $t1, _acc_have
    lw $t2, _RT_SIPOS+8
    bnez $t2, _acc_done
    li $a0, 0
    la $a1, _RT_SIBUF
    li $a2, 1024
    li $v0, 14
    syscall
    sw $zero, _RT_SIPOS
    blez $v0, _acc_eof
    sw $v0, _RT_SIPOS+4
    j _acc_next
_acc_eof:
    sw $zero, _RT_SIPOS+4
    li $t2, 1
    sw $t2, _RT_SIPOS+8
    j _acc_done
_acc_have:
    lbu $t2, _RT_SIBUF($t0)
    addiu $t0, $t0, 1
    sw $t0, _RT_SIPOS
    beq $t2, 10, _acc_done
    beq $t2, 13, _acc_next
    bge $s0, 1024, _acc_next
    sb $t2, _RT_INBUF($s0)
    addiu $s0, $s0, 1
    j _acc_next
_acc_done:
    sb $zero, _RT_INBUF($s0)
    la $v0, _RT_INBUF
    move $v1, $s0
    lw $s0, 0($sp)
    addiu $sp, $sp, 4
    jr $ra
_fopen:
    move $t9, $a0
    lw $t0, 4($t9)
    li $v0, 41
    bnez $t0, _fo_ret
    sw $zero, 8($t9)
    sw $zero, 12($t9)
    li $t1, 0
    beq $a1, 1, _fo_flags
    beq $a1, 3, _fo_flags
    li $t1, 1
    beq $a1, 2, _fo_flags
    li $t1, 9
_fo_flags:
    move $t2, $a1
    bne $t2, 4, _fo_open
    lw $a0, 24($t9)
    li $a1, 0
    li $a2, 0
    li $v0, 13
    syscall
    bltz $v0, _fo_fail
    move $a0, $v0
    li $v0, 16
    syscall
    move $a1, $t2
_fo_open:
    lw $a0, 24($t9)
    sw $a1, 4($t9)
    move $a1, $t1
    li $a2, 0
    li $v0, 13
    syscall
    sw $v0, 0($t9)
    bgez $v0, _fo_ok
    sw $zero, 4($t9)
    li $v0, 37
    beq $t2, 2, _fo_ret
_fo_fail:
    li $v0, 35
    jr $ra
_fo_ok:
    li $v0, 0
_fo_ret:
    jr $ra
_fclose:
    lw $t0, 4($a0)
    li $v0, 42
    beqz $t0, _fc_ret
    sw $zero, 4($a0)
    move $t9, $a0
    lw $a0, 0($t9)
    li $v0, 16
    syscall
    li $t0, -1
    sw $t0, 0($t9)
    li $v0, 0
_fc_ret:
    jr $ra
_fgetc:
    lw $t0, 8($a0)
    lw $t1, 12($a0)
    blt $t0, $t1, _fg_have
    move $t9, $a0
    lw $a0, 0($t9)
    lw $a1, 20($t9)
    li $a2, 512
    li $v0, 14
    syscall
    move $a0, $t9
    sw $zero, 8($a0)
    bgtz $v0, _fg_fill
    sw $zero, 12($a0)
    li $v0, -1
    jr $ra
_fg_fill:
    sw $v0, 12($a0)
    li $t0, 0
_fg_have:
    lw $t1, 20($a0)
    addu $t1, $t1, $t0
    lbu $v0, 0($t1)
    addiu $t0, $t0, 1
    sw $t0, 8($a0)
    jr $ra
_fread:
    addiu $sp, $sp, -16
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    lw $t0, 4($a0)
    li $v0, 47
    beq $t0, 1, _fr_go
    bne $t0, 3, _fr_ret
_fr_go:
    sw $zero, 8($sp)
    sw $zero, 12($sp)
_fr_loop:
    lw $a0, 4($sp)
    jal _fgetc
    bltz $v0, _fr_eof
    lw $t0, 12($sp)
    addiu $t0, $t0, 1
    sw $t0, 12($sp)
    lw $a0, 4($sp)
    lw $t1, 16($a0)
    bnez $t1, _fr_store
    beq $v0, 10, _fr_line
    beq $v0, 13, _fr_loop
_fr_store:
    lw $t0, 8($sp)
    lw $t2, 32($a0)
    bge $t0, $t2, _fr_skip
    lw $t3, 28($a0)
    addu $t3, $t3, $t0
    sb $v0, 0($t3)
    addiu $t0, $t0, 1
    sw $t0, 8($sp)
    bnez $t1, _fr_full
    j _fr_loop
_fr_skip:
    j _fr_loop
_fr_full:
    lw $t2, 32($a0)
    blt $t0, $t2, _fr_loop
    j _fr_line
_fr_eof:
    lw $t0, 12($sp)
    li $v0, 10
    beqz $t0, _fr_ret
_fr_line:
    lw $a0, 4($sp)
    lw $t0, 8($sp)
    lw $t2, 32($a0)
    lw $t3, 28($a0)
    li $t4, 32
_fr_pad:
    bge $t0, $t2, _fr_ok
    addu $t5, $t3, $t0
    sb $t4, 0($t5)
    addiu $t0, $t0, 1
    j _fr_pad
_fr_ok:
    li $v0, 0
_fr_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 16
    jr $ra
_ferror:
    move $t0, $a0
    move $t1, $a1
    la $a0, _RT_ERRMSG1
    li $v0, 4
    syscall
    move $a0, $t0
    li $v0, 1
    syscall
    la $a0, _RT_ERRMSG2
    li $v0, 4
    syscall
    move $a0, $t1
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
_pstkovf:
    la $a0, _RT_OVFMSG
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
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
_fstat:
    move $v0, $a0
    beqz $a1, _fst_nostat
    li $t0, 10
    div $a0, $t0
    mflo $t1
    mfhi $t2
    addiu $t1, $t1, 48
    addiu $t2, $t2, 48
    sb $t1, 0($a1)
    sb $t2, 1($a1)
    jr $ra
_fst_nostat:
    blt $a0, 30, _fst_ret
    move $a1, $a2
    j _ferror
_fst_ret:
    jr $ra
