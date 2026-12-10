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
R1:    # WRK-DATA
    .byte 32:8
R2:    # WRK-DATA2
    .byte 32:10
R9:    # WRK-TIME
    .byte 32:12
R10:    # WRK-TIME2
    .byte 32:10
R15:    # WRK-NOME
    .byte 32:20
LT0:
    .ascii "INICIO DO PROGRAMA"
    .byte 0
LT1:
    .ascii "0002-MENSAGEM"
    .byte 0
LT2:
    .ascii "BOA NOITE! SEJAM BEM VINDOS! "
    .byte 42:35
    .byte 0
LT3:
    .ascii "/"
    .byte 0
LT4:
    .ascii "DATA: "
    .byte 0
LT5:
    .ascii ":"
    .byte 0
LT6:
    .ascii "HORA: "
    .byte 0
LT7:
    .ascii "0003-NOME"
    .byte 0
LT8:
    .ascii "JOSE ROBERTO"
    .byte 0
LT9:
    .ascii "NOME: "
    .byte 0
LT10:
    .ascii "FIM DO PROGRAMA"
    .byte 0

.text
.globl main
main:
P0:    # 0001-PROCESSAR
    la $a0, LT0
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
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
_PE0:
    li $a0, 0
    jal _pend
P4:    # 0001-END
_PE4:
    li $a0, 4
    jal _pend
P1:    # 0002-MENSAGEM
    la $a0, LT1
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT2
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $a0, 2
    jal _dtfmt
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R1+0
    li $a1, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    li $a0, 3
    jal _dtfmt
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R9+0
    li $a1, 12
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R2+6
    li $a1, 4
    la $a2, R1+0
    li $a3, 4
    jal _amove
    la $a0, R2+3
    li $a1, 2
    la $a2, R1+4
    li $a3, 2
    jal _amove
    la $a0, R2+0
    li $a1, 2
    la $a2, R1+6
    li $a3, 2
    jal _amove
    la $a0, R2+2
    li $a1, 1
    la $a2, LT3
    li $a3, 1
    jal _amove
    la $a0, R2+5
    li $a1, 1
    la $a2, LT3
    li $a3, 1
    jal _amove
    la $a0, LT4
    li $v0, 4
    syscall
    la $a0, R2+0
    li $a1, 10
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R10+0
    li $a1, 2
    la $a2, R9+0
    li $a3, 2
    jal _amove
    la $a0, R10+3
    li $a1, 2
    la $a2, R9+2
    li $a3, 2
    jal _amove
    la $a0, R10+2
    li $a1, 1
    la $a2, LT5
    li $a3, 1
    jal _amove
    la $a0, LT6
    li $v0, 4
    syscall
    la $a0, R10+0
    li $a1, 5
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
_PE1:
    li $a0, 1
    jal _pend
P5:    # 0002-END
_PE5:
    li $a0, 5
    jal _pend
P2:    # 0003-NOME
    la $a0, LT7
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R15+0
    li $a1, 20
    la $a2, LT8
    li $a3, 12
    jal _amove
    la $a0, LT9
    li $v0, 4
    syscall
    la $a0, R15+0
    li $a1, 20
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
_PE2:
    li $a0, 2
    jal _pend
P6:    # 0003-END
_PE6:
    li $a0, 6
    jal _pend
P3:    # 9999-FINALIZAR
    la $a0, LT10
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
_PE3:
    li $a0, 3
    jal _pend
P7:    # 9999-END
_PE7:
    li $a0, 7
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
_dfloor:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _dtrunc
    c.le.d $f0, $f12
    bc1t _dfloor_ret
    l.d $f2, _RT_ONE
    sub.d $f0, $f0, $f2
_dfloor_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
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
_curdate:
    addiu $sp, $sp, -8
    sw $ra, 0($sp)
    lw $t0, _RT_FIXDT
    beqz $t0, _cd_clock
    la $t0, _RT_FIXDT
    la $t1, _RT_DT
    li $t2, 0
_cd_copy:
    bge $t2, 36, _cd_ret
    addu $t3, $t0, $t2
    lw $t4, 0($t3)
    addu $t3, $t1, $t2
    sw $t4, 0($t3)
    addiu $t2, $t2, 4
    j _cd_copy
_cd_clock:
    li $v0, 30
    syscall
    mtc1 $a1, $f2
    cvt.d.w $f2, $f2
    l.d $f4, _RT_TWO32
    mul.d $f2, $f2, $f4
    srl $t0, $a0, 1
    mtc1 $t0, $f6
    cvt.d.w $f6, $f6
    add.d $f6, $f6, $f6
    andi $t0, $a0, 1
    mtc1 $t0, $f8
    cvt.d.w $f8, $f8
    add.d $f6, $f6, $f8
    add.d $f2, $f2, $f6
    lw $t0, _RT_TZOFF
    mtc1 $t0, $f4
    cvt.d.w $f4, $f4
    l.d $f6, _RT_THOUSAND
    mul.d $f4, $f4, $f6
    add.d $f20, $f2, $f4
    div.d $f12, $f20, $f6
    jal _dfloor
    mov.d $f22, $f0
    l.d $f6, _RT_THOUSAND
    mul.d $f4, $f0, $f6
    sub.d $f4, $f20, $f4
    cvt.w.d $f4, $f4
    mfc1 $t0, $f4
    li $t1, 10
    div $t0, $t1
    mflo $t0
    sw $t0, _RT_DT+24
    l.d $f12, _RT_DAY
    div.d $f12, $f22, $f12
    jal _dfloor
    cvt.w.d $f2, $f0
    mfc1 $t0, $f2
    l.d $f4, _RT_DAY
    mul.d $f4, $f0, $f4
    sub.d $f4, $f22, $f4
    cvt.w.d $f4, $f4
    mfc1 $t1, $f4
    la $t9, _RT_DT
    li $t2, 3600
    div $t1, $t2
    mflo $t3
    sw $t3, 12($t9)
    mfhi $t1
    li $t2, 60
    div $t1, $t2
    mflo $t3
    sw $t3, 16($t9)
    mfhi $t3
    sw $t3, 20($t9)
    addiu $t2, $t0, 3
    li $t3, 7
    div $t2, $t3
    mfhi $t2
    addiu $t2, $t2, 1
    sw $t2, 28($t9)
    li $t2, 719468
    addu $t2, $t0, $t2
    li $t3, 146097
    div $t2, $t3
    mflo $t4
    mfhi $t5
    li $t3, 1460
    div $t5, $t3
    mflo $t6
    subu $t6, $t5, $t6
    li $t3, 36524
    div $t5, $t3
    mflo $t7
    addu $t6, $t6, $t7
    li $t3, 146096
    div $t5, $t3
    mflo $t7
    subu $t6, $t6, $t7
    li $t3, 365
    div $t6, $t3
    mflo $t6
    li $t3, 400
    mul $t7, $t4, $t3
    addu $t7, $t7, $t6
    li $t3, 365
    mul $t8, $t6, $t3
    srl $t3, $t6, 2
    addu $t8, $t8, $t3
    li $t3, 100
    div $t6, $t3
    mflo $t3
    subu $t8, $t8, $t3
    subu $t8, $t5, $t8
    li $t3, 5
    mul $t4, $t8, $t3
    addiu $t4, $t4, 2
    li $t3, 153
    div $t4, $t3
    mflo $t4
    li $t3, 153
    mul $t5, $t4, $t3
    addiu $t5, $t5, 2
    li $t3, 5
    div $t5, $t3
    mflo $t5
    subu $t5, $t8, $t5
    addiu $t5, $t5, 1
    sw $t5, 8($t9)
    addiu $t6, $t4, 3
    blt $t4, 10, _cd_month
    addiu $t6, $t4, -9
_cd_month:
    sw $t6, 4($t9)
    bgt $t6, 2, _cd_year
    addiu $t7, $t7, 1
_cd_year:
    sw $t7, 0($t9)
    addiu $t2, $t7, -1
    li $t3, 400
    div $t2, $t3
    mflo $t4
    mfhi $t5
    li $t3, 365
    mul $t6, $t5, $t3
    srl $t3, $t5, 2
    addu $t6, $t6, $t3
    li $t3, 100
    div $t5, $t3
    mflo $t3
    subu $t6, $t6, $t3
    addiu $t6, $t6, 306
    li $t3, 146097
    mul $t4, $t4, $t3
    addu $t6, $t6, $t4
    li $t3, 719468
    subu $t6, $t6, $t3
    subu $t6, $t0, $t6
    addiu $t6, $t6, 1
    sw $t6, 32($t9)
_cd_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 8
    jr $ra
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
_putdig:
    addu $t0, $a0, $a2
    move $t1, $a1
    li $t3, 10
_pd_loop:
    beq $t0, $a0, _pd_end
    addiu $t0, $t0, -1
    div $t1, $t3
    mfhi $t2
    mflo $t1
    addiu $t2, $t2, 48
    sb $t2, 0($t0)
    j _pd_loop
_pd_end:
    addu $a0, $a0, $a2
    jr $ra
_dtfmt:
    addiu $sp, $sp, -8
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    jal _curdate
    lw $t9, 4($sp)
    la $a0, _RT_NUMBUF
    la $t8, _RT_DT
    beq $t9, 1, _dtf_yymmdd
    beq $t9, 2, _dtf_yyyymmdd
    beq $t9, 3, _dtf_time
    beq $t9, 4, _dtf_yyddd
    beq $t9, 5, _dtf_yyyyddd
    beq $t9, 6, _dtf_dow
    lw $a1, 0($t8)
    li $a2, 4
    jal _putdig
    li $t7, 4
_dtf_cd:
    addu $t6, $t8, $t7
    lw $a1, 0($t6)
    li $a2, 2
    jal _putdig
    addiu $t7, $t7, 4
    ble $t7, 24, _dtf_cd
    lw $t0, _RT_TZOFF
    li $t1, 43
    bgez $t0, _dtf_tzs
    li $t1, 45
    sub $t0, $zero, $t0
_dtf_tzs:
    sb $t1, 0($a0)
    addiu $a0, $a0, 1
    li $t1, 60
    div $t0, $t1
    mflo $t0
    div $t0, $t1
    mflo $a1
    mfhi $t7
    li $a2, 2
    jal _putdig
    move $a1, $t7
    li $a2, 2
    jal _putdig
    li $v1, 21
    j _dtf_ret
_dtf_yymmdd:
    lw $a1, 0($t8)
    li $t0, 100
    div $a1, $t0
    mfhi $a1
    li $a2, 2
    jal _putdig
    lw $a1, 4($t8)
    li $a2, 2
    jal _putdig
    lw $a1, 8($t8)
    li $a2, 2
    jal _putdig
    li $v1, 6
    j _dtf_ret
_dtf_yyyymmdd:
    lw $a1, 0($t8)
    li $a2, 4
    jal _putdig
    lw $a1, 4($t8)
    li $a2, 2
    jal _putdig
    lw $a1, 8($t8)
    li $a2, 2
    jal _putdig
    li $v1, 8
    j _dtf_ret
_dtf_time:
    lw $a1, 12($t8)
    li $a2, 2
    jal _putdig
    lw $a1, 16($t8)
    li $a2, 2
    jal _putdig
    lw $a1, 20($t8)
    li $a2, 2
    jal _putdig
    lw $a1, 24($t8)
    li $a2, 2
    jal _putdig
    li $v1, 8
    j _dtf_ret
_dtf_yyddd:
    lw $a1, 0($t8)
    li $t0, 100
    div $a1, $t0
    mfhi $a1
    li $a2, 2
    jal _putdig
    lw $a1, 32($t8)
    li $a2, 3
    jal _putdig
    li $v1, 5
    j _dtf_ret
_dtf_yyyyddd:
    lw $a1, 0($t8)
    li $a2, 4
    jal _putdig
    lw $a1, 32($t8)
    li $a2, 3
    jal _putdig
    li $v1, 7
    j _dtf_ret
_dtf_dow:
    lw $a1, 28($t8)
    li $a2, 1
    jal _putdig
    li $v1, 1
_dtf_ret:
    la $v0, _RT_NUMBUF
    lw $ra, 0($sp)
    addiu $sp, $sp, 8
    jr $ra
