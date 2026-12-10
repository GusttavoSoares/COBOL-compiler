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
K1: .double 3
K2: .double 2
.align 2
W0: .word 0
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
R1:    # TAB-TRABALHADOR
    .byte 32:5
    .byte 48:7
    .byte 32:9
    .byte 48:7
    .byte 32:9
    .byte 48:7
    .byte 32:4
R3:    # TID
    .byte 48:8
    .ascii "1"
R7:    # IDX
    .ascii "0"
LT0:
    .ascii "JOSEA"
    .byte 49:7
    .ascii "A1A4MARIA"
    .byte 50:7
    .ascii "A2  FABIO"
    .byte 51:7
    .ascii "A2A3"
    .byte 0
LT1:
    .ascii " "
    .byte 0
LT2:
    .byte 61:4
    .ascii "TAB-TRABALHADOR"
    .byte 61:4
    .byte 0
LT3:
    .ascii "INITIAL VALUE"
    .byte 0
LT4:
    .byte 61:4
    .byte 48:4
    .ascii "1-DISPLAY-TRABALHADOR"
    .byte 61:4
    .byte 0
LT5:
    .byte 61:4
    .byte 48:4
    .ascii "2-DISPLAY-BY-SEARCH"
    .byte 61:4
    .byte 0
LT6:
    .byte 61:4
    .byte 48:4
    .ascii "3-REMOVE-TRABALHADOR"
    .byte 61:4
    .byte 0
LT7:
    .ascii "IDX="
    .byte 0
LT8:
    .ascii "TRABALHADOR(IDX)="
    .byte 0
LT9:
    .ascii "NOME(IDX)="
    .byte 0
LT10:
    .ascii "SALARIO(IDX)="
    .byte 0
LT11:
    .ascii "DPTO(IDX,1)="
    .byte 0
LT12:
    .ascii "DPTO(IDX,2)="
    .byte 0
LT13:
    .ascii "TRABALHADOR NOT FOUND"
    .byte 0
LT14:
    .ascii "MARIA"
    .byte 0
LT15:
    .ascii "'WHEN NOME(TID) = MARIA'"
    .byte 0
LT16:
    .ascii "TID="
    .byte 0
LT17:
    .ascii "TRABALHADOR(TID)="
    .byte 0

.text
.globl main
main:
P0:    # MAIN-PROCEDURE
    la $a0, R1+0
    li $a1, 48
    la $a2, LT0
    li $a3, 48
    jal _amove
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
    la $a0, LT3
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R1+0
    li $a1, 48
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+0
    li $a1, 1
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 1
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, LT1
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT4
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L1:
    la $a0, R7+0
    li $a1, 1
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L3
    li $t0, 0
_L3:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L2
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 1
    la $t1, _L4
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P1
_L4:
    j _L1
_L2:
    la $a0, LT1
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT5
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 2
    la $t1, _L5
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P2
_L5:
    la $a0, LT1
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT6
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 3
    la $t1, _L6
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P3
_L6:
    li $v0, 10
    syscall
_PE0:
    li $a0, 0
    jal _pend
P1:    # 00001-DISPLAY-TRABALHADOR
    la $a0, LT1
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT7
    li $v0, 4
    syscall
    la $a0, R7+0
    li $a1, 1
    li $a2, 0
    li $a3, 0
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT8
    li $v0, 4
    syscall
    la $t0, R1+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R7+0
    li $a1, 1
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 16
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 16
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT9
    li $v0, 4
    syscall
    la $t0, R1+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R7+0
    li $a1, 1
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 16
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 5
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT10
    li $v0, 4
    syscall
    la $t0, R1+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R7+0
    li $a1, 1
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 16
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 7
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    li $a3, 2
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT11
    li $v0, 4
    syscall
    la $t0, R1+12
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R7+0
    li $a1, 1
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 16
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT12
    li $v0, 4
    syscall
    la $t0, R1+14
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R7+0
    li $a1, 1
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 16
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    sw $zero, _RT_DIVZ
    sw $zero, W0
    la $a0, R7+0
    li $a1, 1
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
    la $a0, R7+0
    li $a1, 1
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 1
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_PE1:
    li $a0, 1
    jal _pend
P2:    # 00002-DISPLAY-BY-SEARCH
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R3+0
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 1
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L7
_L8:
    la $a0, LT13
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j _L9
_L7:
    la $a0, R3+0
    li $a1, 9
    jal _nloadi
    li $t0, 3
    bgt $v0, $t0, _L8
    blez $v0, _L8
    la $t0, R1+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R3+0
    li $a1, 9
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 16
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 5
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a2, LT14
    li $a3, 5
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _acmp
    li $t0, 1
    beqz $v0, _L10
    li $t0, 0
_L10:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L11
    la $a0, LT15
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT16
    li $v0, 4
    syscall
    la $a0, R3+0
    li $a1, 9
    li $a2, 1
    li $a3, 0
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT17
    li $v0, 4
    syscall
    la $t0, R1+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R3+0
    li $a1, 9
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 16
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 16
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    j _L9
_L11:
    la $a0, R3+0
    li $a1, 9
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
    la $a0, R3+0
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 1
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L7
_L9:
_PE2:
    li $a0, 2
    jal _pend
P3:    # 00003-REMOVE-TRABALHADOR
    l.d $f0, K2
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R3+0
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 1
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R1+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R3+0
    li $a1, 9
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 16
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 16
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    jal _afill
    la $a0, R1+0
    li $a1, 48
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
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
_nloadi:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _nload
    cvt.w.d $f0, $f0
    mfc1 $v0, $f0
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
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
_afill:
    blez $a1, _afill_end
    sb $a2, 0($a0)
    addiu $a0, $a0, 1
    addiu $a1, $a1, -1
    j _afill
_afill_end:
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
