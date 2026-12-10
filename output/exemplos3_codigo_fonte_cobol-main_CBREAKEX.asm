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
K0: .double 100
K1: .double 99
K2: .double 20
K3: .double 10
K4: .double 1
K5: .double 0
.align 2
W0: .word 0
W1: .word 0
W2: .word 0
W3: .word 0
W4: .word 0
W5: .word 0
W6: .word 0
W7: .word 0
W8: .word 0
W9: .word 0
W10: .word 0
W11: .word 0
W12: .word 0
W13: .word 0
W14: .word 0
W15: .word 0
W16: .word 0
W17: .word 0
W18: .word 0
W19: .word 0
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
R1:    # NEXT-RECORD
    .byte 32:52
    .byte 48:8
R6:    # REPORT-RECORD
    .byte 32:80
R7:    # CURRENT-RECORD
    .byte 32:52
    .byte 48:8
R12:    # LEVEL-CONTROL
    .byte 48:4
R13:    # WORKING-NUMERICS
    .byte 48:60
R23:    # STATE-HEADER
    .ascii " STATE   "
R26:    # CITY-HEADER
    .ascii " CITY"
    .byte 32:24
R29:    # CUSTOMER-DETAIL
    .byte 32:47
    .ascii "0.00"
R34:    # CITY-TRAILER
    .ascii " CITY"
    .byte 32:36
    .ascii "0.00"
    .byte 32:11
    .ascii "0 CUSTOMERS  "
R42:    # STATE-TRAILER
    .ascii " STATE"
    .byte 32:21
    .ascii "0.00"
    .byte 32:11
    .ascii "0 CITIES"
    .byte 32:8
    .ascii "0 CUSTOMERS  "
R52:    # FEDERAL-TRAILER
    .ascii " FEDERAL"
    .byte 32:11
    .ascii "0.00"
    .byte 32:11
    .ascii "0 CUSTOMERS"
    .byte 32:8
    .ascii "0 CITIES"
    .byte 32:8
    .ascii "0 STATES  "
E33: .byte 8, 1, 0, 45, 11, 5, 45, 4, 45, 4, 45, 4, 45, 6, 44, 4, 45, 4, 45, 1, 57, 7, 46, 1, 57, 1, 57
E38: .byte 10, 1, 0, 45, 14, 5, 45, 4, 45, 4, 45, 6, 44, 4, 45, 4, 45, 4, 45, 6, 44, 4, 45, 4, 45, 1, 57, 7, 46, 1, 57, 1, 57
E40: .byte 6, 1, 0, 0, 7, 2, 90, 2, 90, 2, 90, 6, 44, 2, 90, 2, 90, 1, 57
E46: .byte 10, 1, 0, 45, 14, 5, 45, 4, 45, 4, 45, 6, 44, 4, 45, 4, 45, 4, 45, 6, 44, 4, 45, 4, 45, 1, 57, 7, 46, 1, 57, 1, 57
E48: .byte 6, 1, 0, 0, 7, 2, 90, 2, 90, 2, 90, 6, 44, 2, 90, 2, 90, 1, 57
E50: .byte 6, 1, 0, 0, 7, 2, 90, 2, 90, 2, 90, 6, 44, 2, 90, 2, 90, 1, 57
E54: .byte 10, 1, 0, 45, 14, 5, 45, 4, 45, 4, 45, 6, 44, 4, 45, 4, 45, 4, 45, 6, 44, 4, 45, 4, 45, 1, 57, 7, 46, 1, 57, 1, 57
E56: .byte 6, 1, 0, 0, 7, 2, 90, 2, 90, 2, 90, 6, 44, 2, 90, 2, 90, 1, 57
E58: .byte 6, 1, 0, 0, 7, 2, 90, 2, 90, 2, 90, 6, 44, 2, 90, 2, 90, 1, 57
E60: .byte 6, 1, 0, 0, 7, 2, 90, 2, 90, 2, 90, 6, 44, 2, 90, 2, 90, 1, 57
FN0: .asciiz "SALES-FILE"
FP0: .asciiz "INFILE"
    .space 256
.align 2
FB0: .space 512
F0: .word -1, 0, 0, 0, 0, FB0, FP0, R1, 60
FN1: .asciiz "REPORT-FILE"
FP1: .asciiz "PRNTFILE"
    .space 256
.align 2
FB1: .space 512
F1: .word -1, 0, 0, 0, 0, FB1, FP1, R6, 80

.text
.globl main
main:
P0:    # PROCEDURE-MAIN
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
_L2:
    la $a0, R12+0
    li $a1, 4
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K0
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    beqz $v0, _L4
    li $t0, 0
_L4:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L3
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
    j _L2
_L3:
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
P1:    # PROGRAM-INITIAL
    la $a0, R13+0
    li $a1, 10
    li $a2, 48
    jal _afill
    la $a0, R13+55
    li $a1, 5
    li $a2, 48
    jal _afill
    la $a0, R13+45
    li $a1, 5
    li $a2, 48
    jal _afill
    la $a0, R13+30
    li $a1, 5
    li $a2, 48
    jal _afill
    la $a0, F0
    li $a1, 1
    jal _fopen
    sw $v0, W0
    lw $a0, W0
    li $a1, 0
    la $a2, FN0
    jal _fstat
    la $a0, F1
    li $a1, 2
    jal _fopen
    sw $v0, W1
    lw $a0, W1
    li $a1, 0
    la $a2, FN1
    jal _fstat
    la $a0, F0
    jal _fread
    move $a0, $v0
    li $a1, 0
    la $a2, FN0
    jal _fstat
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    li $t0, 1
    beq $v0, 10, _L7
    li $t0, 0
    blt $v0, 20, _L8
    bge $v0, 30, _L8
    li $t0, 1
_L7:
_L8:
    sw $t0, W2
    lw $v0, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, W2
    beqz $t0, _L9
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R12+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L9:
    lw $t0, W2
    bnez $t0, _L10
    l.d $f0, K1
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R12+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L10:
_PE1:
    li $a0, 1
    jal _pend
P3:    # PROGRAM-SUMMARY
    la $a0, R13+0
    li $a1, 10
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R52+9
    li $a1, 14
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E54
    li $a2, 0
    li $a3, 515
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R13+30
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R52+28
    li $a1, 7
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E56
    li $a2, 0
    li $a3, 1
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R13+45
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R52+47
    li $a1, 7
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E58
    li $a2, 0
    li $a3, 1
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R13+55
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R52+63
    li $a1, 7
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E60
    li $a2, 0
    li $a3, 1
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R6+0
    li $a1, 80
    la $a2, R52+0
    li $a3, 79
    jal _amove
    la $a0, F1
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN1
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L11
    li $t0, 0
    blt $v0, 20, _L12
    bge $v0, 30, _L12
    li $t0, 1
_L11:
_L12:
    sw $t0, W3
    la $a0, F0
    jal _fclose
    sw $v0, W4
    la $a0, F1
    jal _fclose
    sw $v0, W4
    lw $a0, W4
    li $a1, 0
    la $a2, FN1
    jal _fstat
_PE3:
    li $a0, 3
    jal _pend
P2:    # MAIN-LINE
    la $a0, R7+0
    li $a1, 60
    la $a2, R1+0
    li $a3, 60
    jal _amove
    la $a0, R12+0
    li $a1, 4
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K2
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgez $v0, _L13
    li $t0, 0
_L13:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L14
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 4
    la $t1, _L16
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P4
_L16:
_L14:
    la $a0, R12+0
    li $a1, 4
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K3
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgez $v0, _L17
    li $t0, 0
_L17:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L18
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 5
    la $t1, _L20
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P5
_L20:
_L18:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 6
    la $t1, _L21
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P6
_L21:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 7
    la $t1, _L22
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P7
_L22:
    la $a0, R12+0
    li $a1, 4
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K3
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgez $v0, _L23
    li $t0, 0
_L23:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L24
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 8
    la $t1, _L26
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P8
_L26:
_L24:
    la $a0, R12+0
    li $a1, 4
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K2
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgez $v0, _L27
    li $t0, 0
_L27:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L28
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 9
    la $t1, _L30
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P9
_L30:
_L28:
_PE2:
    li $a0, 2
    jal _pend
P4:    # STATE-INITIAL
    la $a0, R13+10
    li $a1, 10
    li $a2, 48
    jal _afill
    la $a0, R13+50
    li $a1, 5
    li $a2, 48
    jal _afill
    la $a0, R13+35
    li $a1, 5
    li $a2, 48
    jal _afill
    la $a0, R23+7
    li $a1, 2
    la $a2, R7+0
    li $a3, 2
    jal _amove
    la $a0, R6+0
    li $a1, 80
    la $a2, R23+0
    li $a3, 9
    jal _amove
    la $a0, F1
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN1
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L31
    li $t0, 0
    blt $v0, 20, _L32
    bge $v0, 30, _L32
    li $t0, 1
_L31:
_L32:
    sw $t0, W5
_PE4:
    li $a0, 4
    jal _pend
P5:    # CITY-INITIAL
    la $a0, R13+20
    li $a1, 10
    li $a2, 48
    jal _afill
    la $a0, R13+40
    li $a1, 5
    li $a2, 48
    jal _afill
    la $a0, R26+9
    li $a1, 20
    la $a2, R7+2
    li $a3, 20
    jal _amove
    la $a0, R6+0
    li $a1, 80
    la $a2, R26+0
    li $a3, 29
    jal _amove
    la $a0, F1
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN1
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L33
    li $t0, 0
    blt $v0, 20, _L34
    bge $v0, 30, _L34
    li $t0, 1
_L33:
_L34:
    sw $t0, W6
_PE5:
    li $a0, 5
    jal _pend
P6:    # CUSTOMER-NORMAL-PROCESS
    la $a0, R29+5
    li $a1, 30
    la $a2, R7+22
    li $a3, 30
    jal _amove
    la $a0, R7+52
    li $a1, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R29+40
    li $a1, 11
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E33
    li $a2, 0
    li $a3, 515
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R6+0
    li $a1, 80
    la $a2, R29+0
    li $a3, 51
    jal _amove
    la $a0, F1
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN1
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L35
    li $t0, 0
    blt $v0, 20, _L36
    bge $v0, 30, _L36
    li $t0, 1
_L35:
_L36:
    sw $t0, W7
    sw $zero, _RT_DIVZ
    sw $zero, W8
    la $a0, R13+20
    li $a1, 10
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+52
    li $a1, 8
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+20
    li $a1, 10
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 10
    li $a2, 1
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W9
    la $a0, R13+40
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K4
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+40
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_PE6:
    li $a0, 6
    jal _pend
P7:    # GET-NEXT-RECORD
    la $a0, F0
    jal _fread
    move $a0, $v0
    li $a1, 0
    la $a2, FN0
    jal _fstat
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    li $t0, 1
    beq $v0, 10, _L37
    li $t0, 0
    blt $v0, 20, _L38
    bge $v0, 30, _L38
    li $t0, 1
_L37:
_L38:
    sw $t0, W10
    lw $v0, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, W10
    beqz $t0, _L39
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R12+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L39:
    lw $t0, W10
    bnez $t0, _L40
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 10
    la $t1, _L41
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P10
_L41:
_L40:
_PE7:
    li $a0, 7
    jal _pend
P10:    # SET-LEVEL-CONTROL
    la $a2, R7+0
    li $a3, 2
    la $a0, R1+0
    li $a1, 2
    jal _acmp
    li $t0, 1
    bnez $v0, _L42
    li $t0, 0
_L42:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L43
    l.d $f0, K2
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R12+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L44
_L43:
    la $a2, R7+2
    li $a3, 20
    la $a0, R1+2
    li $a1, 20
    jal _acmp
    li $t0, 1
    bnez $v0, _L45
    li $t0, 0
_L45:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L46
    l.d $f0, K3
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R12+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L47
_L46:
    l.d $f0, K5
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R12+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L47:
_L44:
_PE10:
    li $a0, 10
    jal _pend
P8:    # CITY-SUMMARY
    la $a0, R34+6
    li $a1, 20
    la $a2, R7+2
    li $a3, 20
    jal _amove
    la $a0, R13+20
    li $a1, 10
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R34+31
    li $a1, 14
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E38
    li $a2, 0
    li $a3, 515
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R13+40
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R34+50
    li $a1, 7
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E40
    li $a2, 0
    li $a3, 1
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R6+0
    li $a1, 80
    la $a2, R34+0
    li $a3, 69
    jal _amove
    la $a0, F1
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN1
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L48
    li $t0, 0
    blt $v0, 20, _L49
    bge $v0, 30, _L49
    li $t0, 1
_L48:
_L49:
    sw $t0, W11
    sw $zero, _RT_DIVZ
    sw $zero, W12
    la $a0, R13+10
    li $a1, 10
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+20
    li $a1, 10
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+10
    li $a1, 10
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 10
    li $a2, 1
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W13
    la $a0, R13+35
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+40
    li $a1, 5
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+35
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W14
    la $a0, R13+50
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K4
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+50
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_PE8:
    li $a0, 8
    jal _pend
P9:    # STATE-SUMMARY
    la $a0, R42+10
    li $a1, 2
    la $a2, R7+0
    li $a3, 2
    jal _amove
    la $a0, R13+10
    li $a1, 10
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R42+17
    li $a1, 14
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E46
    li $a2, 0
    li $a3, 515
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R13+50
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R42+36
    li $a1, 7
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E48
    li $a2, 0
    li $a3, 1
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R13+35
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R42+52
    li $a1, 7
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E50
    li $a2, 0
    li $a3, 1
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R6+0
    li $a1, 80
    la $a2, R42+0
    li $a3, 71
    jal _amove
    la $a0, F1
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN1
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L50
    li $t0, 0
    blt $v0, 20, _L51
    bge $v0, 30, _L51
    li $t0, 1
_L50:
_L51:
    sw $t0, W15
    sw $zero, _RT_DIVZ
    sw $zero, W16
    la $a0, R13+0
    li $a1, 10
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+10
    li $a1, 10
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+0
    li $a1, 10
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 10
    li $a2, 1
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W17
    la $a0, R13+30
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+35
    li $a1, 5
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+30
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W18
    la $a0, R13+45
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+50
    li $a1, 5
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+45
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W19
    la $a0, R13+55
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K4
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+55
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_PE9:
    li $a0, 9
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
_nedit:
    addiu $sp, $sp, -16
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    sw $a1, 8($sp)
    li $t0, 0
    l.d $f2, _RT_ZERO
    c.lt.d $f12, $f2
    bc1f _ned_pos
    li $t0, 1
_ned_pos:
    sw $t0, 12($sp)
    abs.d $f12, $f12
    la $a0, _RT_EDBUF
    lbu $a1, 0($a1)
    li $a2, 0
    jal _nstore
    lw $a0, 4($sp)
    lw $a1, 8($sp)
    lw $s7, 12($sp)
    lbu $t8, 0($a1)
    li $t9, 1
    li $t0, 0
_ned_zchk:
    bge $t0, $t8, _ned_zdone
    la $t1, _RT_EDBUF
    addu $t1, $t1, $t0
    lbu $t2, 0($t1)
    addiu $t0, $t0, 1
    beq $t2, 48, _ned_zchk
    li $t9, 0
_ned_zdone:
    bnez $t9, _ned_nz_ok
    j _ned_main
_ned_nz_ok:
    li $s7, 0
    lbu $t1, 1($a1)
    bnez $t1, _ned_main
    lbu $t3, 2($a1)
    lbu $t4, 4($a1)
    addiu $t5, $a1, 5
    li $t0, 0
_ned_blank:
    bge $t0, $t4, _ned_ret
    li $t2, 32
    beqz $t3, _ned_blank_put
    li $t2, 42
    lbu $t6, 0($t5)
    bne $t6, 7, _ned_blank_put
    lbu $t2, 1($t5)
_ned_blank_put:
    addu $t6, $a0, $t0
    sb $t2, 0($t6)
    addiu $t0, $t0, 1
    addiu $t5, $t5, 2
    j _ned_blank
_ned_main:
    li $t0, 0
    li $t1, 0
    li $t2, 0
    li $t3, -1
    li $t7, 0
    lbu $t4, 4($a1)
    addiu $t5, $a1, 5
_ned_loop:
    bge $t0, $t4, _ned_float
    lbu $t6, 0($t5)
    lbu $s6, 1($t5)
    la $t9, _RT_EDBUF
    addu $t9, $t9, $t1
    lbu $s5, 0($t9)
    beq $t6, 1, _ned_9
    beq $t6, 2, _ned_z
    beq $t6, 3, _ned_star
    beq $t6, 4, _ned_fdig
    beq $t6, 5, _ned_ffirst
    beq $t6, 6, _ned_ins
    beq $t6, 7, _ned_dp
    beq $t6, 8, _ned_sign
    beq $t6, 10, _ned_lit
    j _ned_crdb
_ned_lit:
    move $s4, $s6
    j _ned_put
_ned_9:
    li $t7, 0
    li $t2, 1
    addiu $t1, $t1, 1
    move $s4, $s5
    j _ned_put
_ned_z:
    li $t7, 0
    addiu $t1, $t1, 1
    beq $s5, 48, _ned_z0
    li $t2, 1
_ned_z0:
    move $s4, $s5
    bnez $t2, _ned_put
    li $s4, 32
    j _ned_put
_ned_star:
    li $t7, 0
    addiu $t1, $t1, 1
    beq $s5, 48, _ned_s0
    li $t2, 1
_ned_s0:
    move $s4, $s5
    bnez $t2, _ned_put
    li $s4, 42
    j _ned_put
_ned_fdig:
    addiu $t1, $t1, 1
    beq $s5, 48, _ned_f0
    li $t2, 1
_ned_f0:
    move $s4, $s5
    bnez $t2, _ned_put
    li $s4, 32
    move $t3, $t0
    j _ned_put
_ned_ffirst:
    li $t7, 1
    li $s4, 32
    move $t3, $t0
    j _ned_put
_ned_ins:
    move $s4, $s6
    bnez $t2, _ned_put
    li $s4, 32
    lw $t9, 8($sp)
    lbu $t9, 2($t9)
    beqz $t9, _ned_ins_f
    li $s4, 42
_ned_ins_f:
    beqz $t7, _ned_put
    move $t3, $t0
    j _ned_put
_ned_dp:
    li $t7, 0
    li $t2, 1
    move $s4, $s6
    j _ned_put
_ned_sign:
    li $s4, 45
    bnez $s7, _ned_put
    li $s4, 32
    bne $s6, 43, _ned_put
    li $s4, 43
    j _ned_put
_ned_crdb:
    move $s4, $s6
    bnez $s7, _ned_put
    li $s4, 32
_ned_put:
    addu $t9, $a0, $t0
    sb $s4, 0($t9)
    addiu $t0, $t0, 1
    addiu $t5, $t5, 2
    j _ned_loop
_ned_float:
    bltz $t3, _ned_ret
    lw $t9, 8($sp)
    lbu $t9, 3($t9)
    move $s4, $t9
    beq $t9, 45, _ned_fminus
    bne $t9, 43, _ned_fput
    beqz $s7, _ned_fput
    li $s4, 45
    j _ned_fput
_ned_fminus:
    bnez $s7, _ned_fput
    li $s4, 32
_ned_fput:
    addu $t9, $a0, $t3
    sb $s4, 0($t9)
_ned_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 16
    jr $ra
_nedmove:
    lw $t0, _RT_DIVZ
    beqz $t0, _nedmove_go
    li $v0, 1
    jr $ra
_nedmove_go:
    addiu $sp, $sp, -12
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    sw $a1, 8($sp)
    li $a2, 0
    jal _nscale
    mov.d $f12, $f0
    lw $a0, 4($sp)
    lw $a1, 8($sp)
    jal _nedit
    li $v0, 0
    lw $ra, 0($sp)
    addiu $sp, $sp, 12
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
