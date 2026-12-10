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
K0: .double 1
.align 2
W0: .word 0
W1: .word 0
W2: .word 0
W3: .word 0
W4: .word 0
W5: .word 0
_FB0: .space 1024
_FB1: .space 1024
_FB2: .space 1024
_FB3: .space 1024
_FB4: .space 1024
_FB5: .space 1024
_FB6: .space 1024
_FB7: .space 1024
.align 2
_SK0: .word 1, 6, 15, 0, 0
R0:    # RETURN-CODE
    .byte 48:9
R1:    # WRK-SEQENT02-REGISTRO
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
R13:    # WRK-SEQSAI03-REGISTRO
    .byte 32:100
R14:    # WRK-SEQSAICLS-REGISTRO
    .byte 32:100
R15:    # WRK-IND1
    .ascii "00"
R16:    # WRK-FIM-ARQUIVO
    .ascii "N"
R17:    # WRK-TABELA-INTERNA
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
    .byte 48:5
    .byte 32:17
    .ascii "00"
    .byte 32:35
FN0: .asciiz "ARQUIVO-ENTRADA"
FP0: .asciiz "SEQENT02.dat"
.align 2
FB0: .space 512
F0: .word -1, 0, 0, 0, 0, FB0, FP0, R1, 59
FN1: .asciiz "ARQUIVO-SAIDA"
FP1: .asciiz "SEQSAI03.dat"
.align 2
FB1: .space 512
F1: .word -1, 0, 0, 0, 0, FB1, FP1, R13, 100
FN2: .asciiz "ARQ-SAIDA-CLASS"
FP2: .asciiz "SEQSAI05.dat"
.align 2
FB2: .space 512
F2: .word -1, 0, 0, 0, 1, FB2, FP2, R14, 100
LT0:
    .ascii "0001-ABERTURA-ARQUIVO"
    .byte 0
LT1:
    .ascii "0002-LEITURA-ARQUIVO"
    .byte 0
LT2:
    .ascii "S"
    .byte 0
LT3:
    .ascii "CODIGO: "
    .byte 0
LT4:
    .ascii ","
    .byte 0
LT5:
    .ascii "NOME  : "
    .byte 0
LT6:
    .ascii "IDADE : "
    .byte 0
LT7:
    .ascii "PROFISSAO: "
    .byte 0
LT8:
    .ascii "CIDADE: "
    .byte 0
LT9:
    .ascii "ESTADO: "
    .byte 0
LT10:
    .ascii "."
    .byte 0
LT11:
    .ascii "0004-GRAVAR-ARQUIVO"
    .byte 0
LT12:
    .ascii "0005-CLASSIFICAR-REG"
    .byte 0
LT13:
    .ascii "WRK-FIM-ARQUIVO: "
    .byte 0
LT14:
    .ascii "0099-FECHAMENTO-ARQUIVO"
    .byte 0
LT15:
    .ascii "FIM DO PROGRAMA"
    .byte 0

.text
.globl main
main:
P0:    # 0000-PROCESSAR
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 1
    la $t1, _L1
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P1
_L1:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 2
    la $t1, _L2
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P2
_L2:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 3
    la $t1, _L3
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P3
_L3:
P4:    # 0000-END
_PE4:
    li $a0, 4
    jal _pend
_PE0:
    li $a0, 0
    jal _pend
P1:    # 0001-ABERTURA-ARQUIVO
    la $a0, LT0
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, F0
    li $a1, 1
    jal _fopen
    sw $v0, W0
    la $a0, F1
    li $a1, 2
    jal _fopen
    sw $v0, W0
    lw $a0, W0
    li $a1, 0
    la $a2, FN1
    jal _fstat
P5:    # 0001-END
_PE5:
    li $a0, 5
    jal _pend
_PE1:
    li $a0, 1
    jal _pend
P6:    # 0002-LEITURA-ARQUIVO
    la $a0, LT1
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, F0
    jal _fread
    move $a0, $v0
    li $a1, 0
    la $a2, FN0
    jal _fstat
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    li $t0, 1
    beq $v0, 10, _L4
    li $t0, 0
    blt $v0, 20, _L5
    bge $v0, 30, _L5
    li $t0, 1
_L4:
_L5:
    sw $t0, W1
    lw $v0, 0($sp)
    addiu $sp, $sp, 4
    bnez $v0, _L6
    la $a0, R1+0
    li $a1, 59
    la $a2, R1+0
    li $a3, 59
    jal _amove
_L6:
    lw $t0, W1
    beqz $t0, _L7
    la $a0, R16+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
_L7:
P7:    # 0002-END
_PE7:
    li $a0, 7
    jal _pend
_PE6:
    li $a0, 6
    jal _pend
P8:    # 0003-LEITURA-REGISTRO
    sw $zero, _RT_DIVZ
    sw $zero, W2
    la $a0, R15+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K0
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R15+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, LT3
    li $v0, 4
    syscall
    la $a0, R1+0
    li $a1, 5
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT4
    li $v0, 4
    syscall
    la $a0, LT5
    li $v0, 4
    syscall
    la $a0, R1+6
    li $a1, 15
    jal _aprint
    la $a0, LT4
    li $v0, 4
    syscall
    la $a0, LT6
    li $v0, 4
    syscall
    la $a0, R1+22
    li $a1, 2
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT4
    li $v0, 4
    syscall
    la $a0, LT7
    li $v0, 4
    syscall
    la $a0, R1+25
    li $a1, 15
    jal _aprint
    la $a0, LT4
    li $v0, 4
    syscall
    la $a0, LT8
    li $v0, 4
    syscall
    la $a0, R1+41
    li $a1, 15
    jal _aprint
    la $a0, LT4
    li $v0, 4
    syscall
    la $a0, LT9
    li $v0, 4
    syscall
    la $a0, R1+57
    li $a1, 2
    jal _aprint
    la $a0, LT10
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 9
    la $t1, _L8
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P9
_L8:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 6
    la $t1, _L9
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P6
_L9:
P10:    # 0003-END
_PE10:
    li $a0, 10
    jal _pend
_PE8:
    li $a0, 8
    jal _pend
P9:    # 0004-GRAVAR-ARQUIVO
    la $a0, LT11
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R13+0
    li $a1, 100
    la $a2, R1+0
    li $a3, 59
    jal _amove
    la $a0, F1
    li $a1, 100
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN1
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L10
    li $t0, 0
    blt $v0, 20, _L11
    bge $v0, 30, _L11
    li $t0, 1
_L10:
_L11:
    sw $t0, W3
P11:    # 0004-END
_PE11:
    li $a0, 11
    jal _pend
_PE9:
    li $a0, 9
    jal _pend
P2:    # 0005-CLASSIFICAR-REG
    la $a0, LT12
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT13
    li $v0, 4
    syscall
    la $a0, R16+0
    li $a1, 1
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, F0
    la $a1, F1
    la $a2, _SK0
    li $a3, 100
    jal _fsort
P12:    # 0005-END
_PE12:
    li $a0, 12
    jal _pend
_PE2:
    li $a0, 2
    jal _pend
P13:    # 0099-FECHAMENTO-ARQUIVO
    la $a0, LT14
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, F0
    jal _fclose
    sw $v0, W4
    lw $a0, W4
    li $a1, 0
    la $a2, FN0
    jal _fstat
    la $a0, F1
    jal _fclose
    sw $v0, W5
    lw $a0, W5
    li $a1, 0
    la $a2, FN1
    jal _fstat
P14:    # 0099-END
_PE14:
    li $a0, 14
    jal _pend
_PE13:
    li $a0, 13
    jal _pend
P3:    # 9999-FINALIZAR
    la $a0, LT15
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
P15:    # 9999-END
_PE15:
    li $a0, 15
    jal _pend
_PE3:
    li $a0, 3
    jal _pend
    li $v0, 10
    syscall

# ===== runtime =====
_dtrunc:
    abs.d $f0, $f12
    l.d $f2, _RT_MAGIC
    c.lt.d $f0, $f2
    bc1f _dtrunc_sign
    add.d $f4, $f0, $f2
    sub.d $f4, $f4, $f2
    c.le.d $f4, $f0
    bc1t _dtrunc_ok
    l.d $f6, _RT_ONE
    sub.d $f4, $f4, $f6
_dtrunc_ok:
    mov.d $f0, $f4
_dtrunc_sign:
    l.d $f2, _RT_ZERO
    c.lt.d $f12, $f2
    bc1f _dtrunc_ret
    neg.d $f0, $f0
_dtrunc_ret:
    jr $ra
_pow10:
    bgez $a0, _pow10_pos
    li $a0, 0
_pow10_pos:
    ble $a0, 22, _pow10_ok
    li $a0, 22
_pow10_ok:
    la $t9, _RT_POW10
    sll $t8, $a0, 3
    addu $t9, $t9, $t8
    l.d $f0, 0($t9)
    jr $ra
_nscale:
    addiu $sp, $sp, -24
    sw $ra, 0($sp)
    sw $a2, 4($sp)
    swc1 $f12, 8($sp)
    swc1 $f13, 12($sp)
    andi $t0, $a3, 255
    addiu $t0, $t0, -1
    srl $t1, $a3, 8
    sw $t1, 16($sp)
    bltz $t0, _nscale_real
    sub $t2, $t1, $t0
    bltz $t2, _nscale_down
    move $a0, $t2
    jal _pow10
    lwc1 $f12, 8($sp)
    lwc1 $f13, 12($sp)
    mul.d $f0, $f12, $f0
    j _nscale_ret
_nscale_down:
    sub $a0, $zero, $t2
    jal _pow10
    lwc1 $f12, 8($sp)
    lwc1 $f13, 12($sp)
    div.d $f12, $f12, $f0
    j _nscale_round
_nscale_real:
    move $a0, $t1
    jal _pow10
    lwc1 $f12, 8($sp)
    lwc1 $f13, 12($sp)
    mul.d $f12, $f12, $f0
    abs.d $f2, $f12
    l.d $f4, _RT_EPSR
    mul.d $f2, $f2, $f4
    l.d $f4, _RT_EPSA
    add.d $f2, $f2, $f4
    l.d $f4, _RT_ZERO
    c.lt.d $f12, $f4
    bc1f _nscale_nudge
    neg.d $f2, $f2
_nscale_nudge:
    add.d $f12, $f12, $f2
_nscale_round:
    lw $a2, 4($sp)
    andi $t0, $a2, 4
    beqz $t0, _nscale_trunc
    l.d $f2, _RT_HALF
    l.d $f4, _RT_ZERO
    c.lt.d $f12, $f4
    bc1f _nscale_addhalf
    neg.d $f2, $f2
_nscale_addhalf:
    add.d $f12, $f12, $f2
_nscale_trunc:
    jal _dtrunc
_nscale_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 24
    jr $ra
_nstore:
    addiu $sp, $sp, -40
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    sw $a1, 8($sp)
    sw $a2, 12($sp)
    li $t0, 0
    l.d $f2, _RT_ZERO
    c.lt.d $f12, $f2
    bc1f _nst_pos
    li $t0, 1
_nst_pos:
    sw $t0, 16($sp)
    abs.d $f8, $f12
    move $a0, $a1
    jal _pow10
    li $t0, 0
    c.lt.d $f8, $f0
    bc1t _nst_fits
    li $t0, 1
    lw $a2, 12($sp)
    andi $t1, $a2, 2
    bnez $t1, _nst_ret_ovf
    mov.d $f10, $f0
    div.d $f12, $f8, $f10
    jal _dtrunc
    mul.d $f0, $f0, $f10
    sub.d $f8, $f8, $f0
    li $t0, 1
_nst_fits:
    sw $t0, 20($sp)
    li $t6, 0
    lw $t3, 4($sp)
    lw $t4, 8($sp)
    addu $t3, $t3, $t4
    l.d $f10, _RT_TEN
_nst_loop:
    beqz $t4, _nst_sign
    addiu $t3, $t3, -1
    addiu $t4, $t4, -1
    div.d $f12, $f8, $f10
    jal _dtrunc
    mul.d $f2, $f0, $f10
    sub.d $f2, $f8, $f2
    cvt.w.d $f2, $f2
    mfc1 $t5, $f2
    or $t6, $t6, $t5
    addiu $t5, $t5, 48
    sb $t5, 0($t3)
    mov.d $f8, $f0
    j _nst_loop
_nst_sign:
    lw $t0, 16($sp)
    lw $a2, 12($sp)
    andi $t1, $a2, 1
    and $t0, $t0, $t1
    beqz $t0, _nst_done
    beqz $t6, _nst_done
    lw $t3, 4($sp)
    lw $t4, 8($sp)
    addu $t3, $t3, $t4
    lbu $t5, -1($t3)
    addiu $t5, $t5, 64
    sb $t5, -1($t3)
_nst_done:
    lw $v0, 20($sp)
    j _nst_ret
_nst_ret_ovf:
    li $v0, 1
_nst_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 40
    jr $ra
_nmove:
    addiu $sp, $sp, -16
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    sw $a1, 8($sp)
    sw $a2, 12($sp)
    lw $t0, _RT_DIVZ
    beqz $t0, _nmove_go
    li $v0, 1
    j _nmove_ret
_nmove_go:
    jal _nscale
    mov.d $f12, $f0
    lw $a0, 4($sp)
    lw $a1, 8($sp)
    lw $a2, 12($sp)
    jal _nstore
_nmove_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 16
    jr $ra
_nload:
    l.d $f0, _RT_ZERO
    l.d $f2, _RT_TEN
    li $t2, 0
    move $t0, $a1
_nload_loop:
    beqz $t0, _nload_end
    lbu $t1, 0($a0)
    addiu $a0, $a0, 1
    addiu $t0, $t0, -1
    bnez $t0, _nload_dig
    blt $t1, 112, _nload_dig
    bgt $t1, 121, _nload_dig
    addiu $t1, $t1, -64
    li $t2, 1
_nload_dig:
    blt $t1, 48, _nload_nib
    bgt $t1, 57, _nload_nib
    addiu $t1, $t1, -48
    j _nload_acc
_nload_nib:
    andi $t1, $t1, 15
    ble $t1, 9, _nload_acc
    li $t1, 0
_nload_acc:
    mul.d $f0, $f0, $f2
    mtc1 $t1, $f4
    cvt.d.w $f4, $f4
    add.d $f0, $f0, $f4
    j _nload_loop
_nload_end:
    beqz $t2, _nload_ret
    neg.d $f0, $f0
_nload_ret:
    jr $ra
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
_dcmp:
    beqz $a0, _dcmp_exact
    sub.d $f0, $f12, $f14
    abs.d $f0, $f0
    abs.d $f2, $f12
    abs.d $f4, $f14
    c.lt.d $f2, $f4
    bc1f _dcmp_big
    mov.d $f2, $f4
_dcmp_big:
    l.d $f4, _RT_EPSC
    mul.d $f2, $f2, $f4
    add.d $f2, $f2, $f4
    c.le.d $f0, $f2
    bc1t _dcmp_eq
_dcmp_exact:
    c.eq.d $f12, $f14
    bc1t _dcmp_eq
    li $v0, -1
    c.lt.d $f12, $f14
    bc1t _dcmp_ret
    li $v0, 1
    jr $ra
_dcmp_eq:
    li $v0, 0
_dcmp_ret:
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
_fwrite:
    lw $t0, 4($a0)
    li $v0, 48
    beq $t0, 2, _fw_go
    beq $t0, 4, _fw_go
    bne $t0, 3, _fw_ret
_fw_go:
    move $t9, $a0
    lw $t1, 16($t9)
    lw $t2, 28($t9)
    bnez $t1, _fw_write
_fw_trim:
    blez $a1, _fw_write
    addu $t3, $t2, $a1
    lbu $t4, -1($t3)
    bne $t4, 32, _fw_write
    addiu $a1, $a1, -1
    j _fw_trim
_fw_write:
    move $a2, $a1
    move $a1, $t2
    lw $a0, 0($t9)
    li $v0, 15
    syscall
    lw $t1, 16($t9)
    bnez $t1, _fw_ok
    lw $a0, 0($t9)
    la $a1, _NL
    li $a2, 1
    li $v0, 15
    syscall
_fw_ok:
    li $v0, 0
_fw_ret:
    jr $ra
_fsort:
    addiu $sp, $sp, -40
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    sw $a1, 8($sp)
    sw $a2, 12($sp)
    sw $a3, 16($sp)
    li $a1, 1
    jal _fopen
    bnez $v0, _fs_ret
    sw $zero, 20($sp)
    li $a0, 0
    li $v0, 9
    syscall
    sw $v0, 24($sp)
_fs_read:
    lw $a0, 4($sp)
    jal _fread
    bnez $v0, _fs_readend
    lw $a0, 16($sp)
    li $v0, 9
    syscall
    lw $t0, 4($sp)
    lw $a2, 28($t0)
    lw $a3, 32($t0)
    move $a0, $v0
    lw $a1, 16($sp)
    jal _amove
    lw $t0, 20($sp)
    addiu $t0, $t0, 1
    sw $t0, 20($sp)
    j _fs_read
_fs_readend:
    lw $a0, 4($sp)
    jal _fclose
    li $t0, 1
    sw $t0, 28($sp)
_fs_outer:
    lw $t0, 28($sp)
    lw $t1, 20($sp)
    bge $t0, $t1, _fs_write
    sw $t0, 32($sp)
_fs_inner:
    lw $t0, 32($sp)
    blez $t0, _fs_next
    lw $t2, 16($sp)
    lw $t3, 24($sp)
    mul $t4, $t0, $t2
    addu $s0, $t3, $t4
    sub $s1, $s0, $t2
    lw $s2, 12($sp)
    lw $s3, 0($s2)
    addiu $s2, $s2, 4
_fs_key:
    blez $s3, _fs_next
    lw $t5, 0($s2)
    lw $t6, 4($s2)
    lw $t7, 12($s2)
    bnez $t7, _fs_knum
    addu $a0, $s1, $t5
    move $a1, $t6
    addu $a2, $s0, $t5
    move $a3, $t6
    jal _acmp
    j _fs_kres
_fs_knum:
    addu $a0, $s0, $t5
    move $a1, $t6
    jal _nload
    mov.d $f14, $f0
    lw $t5, 0($s2)
    lw $t6, 4($s2)
    addu $a0, $s1, $t5
    move $a1, $t6
    jal _nload
    mov.d $f12, $f0
    li $a0, 0
    jal _dcmp
_fs_kres:
    lw $t7, 8($s2)
    beqz $t7, _fs_asc
    sub $v0, $zero, $v0
_fs_asc:
    bltz $v0, _fs_next
    bgtz $v0, _fs_swap
    addiu $s2, $s2, 16
    addiu $s3, $s3, -1
    j _fs_key
_fs_swap:
    lw $t2, 16($sp)
    li $t3, 0
_fs_swap_loop:
    bge $t3, $t2, _fs_swapped
    addu $t4, $s0, $t3
    addu $t5, $s1, $t3
    lbu $t6, 0($t4)
    lbu $t7, 0($t5)
    sb $t7, 0($t4)
    sb $t6, 0($t5)
    addiu $t3, $t3, 1
    j _fs_swap_loop
_fs_swapped:
    lw $t0, 32($sp)
    addiu $t0, $t0, -1
    sw $t0, 32($sp)
    j _fs_inner
_fs_next:
    lw $t0, 28($sp)
    addiu $t0, $t0, 1
    sw $t0, 28($sp)
    j _fs_outer
_fs_write:
    lw $a0, 8($sp)
    li $a1, 2
    jal _fopen
    bnez $v0, _fs_ret
    sw $zero, 28($sp)
_fs_wloop:
    lw $t0, 28($sp)
    lw $t1, 20($sp)
    bge $t0, $t1, _fs_wend
    lw $t2, 16($sp)
    lw $t3, 24($sp)
    mul $t4, $t0, $t2
    addu $a2, $t3, $t4
    lw $t5, 8($sp)
    lw $a0, 28($t5)
    lw $a1, 32($t5)
    move $a3, $t2
    jal _amove
    lw $a0, 8($sp)
    lw $a1, 32($a0)
    jal _fwrite
    lw $t0, 28($sp)
    addiu $t0, $t0, 1
    sw $t0, 28($sp)
    j _fs_wloop
_fs_wend:
    lw $a0, 8($sp)
    jal _fclose
_fs_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 40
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
