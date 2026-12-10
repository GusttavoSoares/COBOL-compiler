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
W0: .word P0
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
R1:    # WRK-QTD-REG
    .ascii "00"
R2:    # WRK-IND1
    .ascii "01"
R3:    # WRK-IND2
    .ascii "01"
R4:    # WRK-TEMP
    .byte 32:220
R5:    # WRK-FLAG-CLASS
    .ascii " "
R6:    # WRK-TABELA
    .ascii "00"
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:8
.align 2
LP21: .word 0    # LINKAGE COPY002A-HEADER
.align 2
LP24: .word 0    # LINKAGE COPY002A-REGISTRO
LT0:
    .ascii "DESEJA CLASSICAR OS REGISTROS POR NOME?"
    .byte 0
LT1:
    .byte 32:7
    .ascii "DIGITE [S]SIM  OU  [N]NAO"
    .byte 32:7
    .byte 0
LT2:
    .ascii "S"
    .byte 0
LT3:
    .ascii "N"
    .byte 0
LT4:
    .ascii " "
    .byte 0
LT5:
    .ascii "FAVOR DIGITAR 'S' OU 'N'"
    .byte 0
LT6:
    .ascii "DADOS CLASSIFICADOS COM SUCESSO!"
    .byte 0

.text
.globl main
main:
P0:    # 0000-PROCESSAR
    la $a0, LT0
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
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
    la $a0, R5+0
    li $a1, 1
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a2, LT2
    li $a3, 1
    la $a0, R5+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    bnez $v0, _L1
    li $t0, 0
_L1:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a2, LT3
    li $a3, 1
    la $a0, R5+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    bnez $v0, _L2
    li $t0, 0
_L2:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    and $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R5+0
    li $a1, 1
    la $a2, LT4
    li $a3, 1
    jal _acmpp
    li $t0, 1
    bnez $v0, _L3
    li $t0, 0
_L3:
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
    beqz $t0, _L4
    la $a0, LT5
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t0, W0
    jr $t0
    j _L5
_L4:
    la $a2, LT2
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
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L7
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 1
    la $t1, _L9
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P1
_L9:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 2
    la $t1, _L10
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P2
_L10:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 3
    la $t1, _L11
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P3
_L11:
    la $a0, LT6
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L7:
_L5:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 4
    la $t1, _L12
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P4
_L12:
P5:    # 0000-END
_PE5:
    li $a0, 5
    jal _pend
_PE0:
    li $a0, 0
    jal _pend
P1:    # 0001-CARREGAR-TAB-INT
    lw $t0, LP24
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R1+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R2+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L13:
    la $a0, R2+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R1+0
    li $a1, 2
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L15
    li $t0, 0
_L15:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L14
    lw $t0, LP24
    addiu $t0, $t0, 2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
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
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R6+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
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
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t0, LP24
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R6+2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP24
    addiu $t0, $t0, 34
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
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
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R6+32
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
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
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t0, LP24
    addiu $t0, $t0, 36
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R6+34
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t0, LP24
    addiu $t0, $t0, 44
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R6+42
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP24
    addiu $t0, $t0, 64
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R6+62
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP24
    addiu $t0, $t0, 114
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 9
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R6+112
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 9
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t0, LP24
    addiu $t0, $t0, 123
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R6+121
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP24
    addiu $t0, $t0, 173
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R6+171
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP24
    addiu $t0, $t0, 203
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R6+201
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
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
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP24
    addiu $t0, $t0, 205
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R6+203
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R2+0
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
    la $a0, R2+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L13
_L14:
P6:    # 0001-END
_PE6:
    li $a0, 6
    jal _pend
_PE1:
    li $a0, 1
    jal _pend
P2:    # 0002-CLASSIFICAR-REG
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R2+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L16:
    la $a0, R2+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R1+0
    li $a1, 2
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgez $v0, _L18
    li $t0, 0
_L18:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L17
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R3+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L19:
    la $a0, R3+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R1+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    sub.d $f0, $f12, $f14
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L21
    li $t0, 0
_L21:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L20
    la $t0, R6+2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R3+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R6+2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R3+0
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
    mov.d $f12, $f0
    jal _dtrunc
    cvt.w.d $f0, $f0
    mfc1 $v0, $f0
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _acmp
    li $t0, 1
    bgtz $v0, _L22
    li $t0, 0
_L22:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L23
    la $t0, R6+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R3+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 211
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R4+0
    li $a1, 220
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R6+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R3+0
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
    mov.d $f12, $f0
    jal _dtrunc
    cvt.w.d $f0, $f0
    mfc1 $v0, $f0
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 211
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R6+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R3+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 211
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R6+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R3+0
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
    mov.d $f12, $f0
    jal _dtrunc
    cvt.w.d $f0, $f0
    mfc1 $v0, $f0
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 211
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, R4+0
    li $a3, 220
    jal _amove
_L23:
    la $a0, R3+0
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
    la $a0, R3+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L19
_L20:
    la $a0, R2+0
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
    la $a0, R2+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L16
_L17:
P7:    # 0002-END
_PE7:
    li $a0, 7
    jal _pend
_PE2:
    li $a0, 2
    jal _pend
P3:    # 0003-DESCARREGAR-TAB-INT
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R2+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L25:
    la $a0, R2+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R1+0
    li $a1, 2
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L27
    li $t0, 0
_L27:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L26
    la $t0, R6+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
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
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP24
    addiu $t0, $t0, 2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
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
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R6+2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $t0, LP24
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R6+32
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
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
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP24
    addiu $t0, $t0, 34
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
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
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R6+34
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP24
    addiu $t0, $t0, 36
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R6+42
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $t0, LP24
    addiu $t0, $t0, 44
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R6+62
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $t0, LP24
    addiu $t0, $t0, 64
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R6+112
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 9
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP24
    addiu $t0, $t0, 114
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 9
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R6+121
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $t0, LP24
    addiu $t0, $t0, 123
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R6+171
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $t0, LP24
    addiu $t0, $t0, 173
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R6+201
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $t0, LP24
    addiu $t0, $t0, 203
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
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
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R6+203
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP24
    addiu $t0, $t0, 205
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R2+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R2+0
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
    la $a0, R2+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L25
_L26:
P8:    # 0003-END
_PE8:
    li $a0, 8
    jal _pend
_PE3:
    li $a0, 3
    jal _pend
P4:    # 9999-FINALIZAR
    li $v0, 10
    syscall
P9:    # 9999-END
_PE9:
    li $a0, 9
    jal _pend
_PE4:
    li $a0, 4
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
_acmpp:
    li $t0, 0
    li $t4, 0
_acmpp_loop:
    bge $t0, $a1, _acmpp_eq
    blt $t4, $a3, _acmpp_get
    li $t4, 0
_acmpp_get:
    addu $t3, $a0, $t0
    lbu $t1, 0($t3)
    addu $t3, $a2, $t4
    lbu $t2, 0($t3)
    addiu $t0, $t0, 1
    addiu $t4, $t4, 1
    beq $t1, $t2, _acmpp_loop
    li $v0, -1
    bltu $t1, $t2, _acmpp_ret
    li $v0, 1
    jr $ra
_acmpp_eq:
    li $v0, 0
_acmpp_ret:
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
