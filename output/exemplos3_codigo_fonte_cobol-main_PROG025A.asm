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
_RT_DECPT: .byte ','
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
K0: .double 0
K1: .double 1
K2: .double 10000
K3: .double 100
K4: .double 1000
K5: .double 2
K6: .double 3
K7: .double 4
K8: .double 5
K9: .double 6
K10: .double 7
K11: .double 8
K12: .double 9
K13: .double 10
K14: .double 11
K15: .double 12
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
W20: .word 0
W21: .word 0
W22: .word 0
W23: .word 0
W24: .word 0
W25: .word 0
W26: .word 0
W27: .word 0
W28: .word 0
W29: .word 0
W30: .word 0
W31: .word 0
W32: .word 0
_FB0: .space 1024
_FB1: .space 1024
_FB2: .space 1024
_FB3: .space 1024
_FB4: .space 1024
_FB5: .space 1024
_FB6: .space 1024
_FB7: .space 1024
.align 2
_UD0: .word 1, 0, 1, 1
_UD1: .word 1, 0, 1, 0
R0:    # RETURN-CODE
    .byte 48:9
R1:    # FD-LIN-TITULOS
    .byte 32:256
R2:    # FD-LIN-PARAM
    .byte 32:64
R3:    # FD-LIN-BOLETOS
    .byte 32:80
R4:    # SEP
    .ascii "|"
R5:    # WRK-HOJE-AAAAMMDD
    .byte 48:8
R6:    # WRK-HOJE-INT
    .byte 48:9
R7:    # WRK-FIM-ARQ
    .ascii "N"
R8:    # WRK-RETURN-CODE
    .byte 48:4
R9:    # WRK-IND1
    .ascii "00"
R10:    # WRK-IND2
    .ascii "00"
R11:    # WRK-IND3
    .ascii "00"
R12:    # WRK-MULTA-PCT
    .byte 48:5
R13:    # WRK-JUROS-DIA-PCT
    .byte 48:6
R14:    # TITULOS
    .byte 32:140
    .byte 48:26
R21:    # VALOR-VALOR
    .byte 48:9
R22:    # VALOR-MULTA
    .byte 48:9
R23:    # VALOR-JUROS
    .byte 48:9
R24:    # VALOR-TOTAL
    .byte 48:9
R25:    # VALOR-DIAS-ATRASO
    .byte 48:5
R26:    # VENC-INT
    .byte 48:9
R27:    # BASE-INT
    .byte 48:9
R28:    # WRK-MASC-DATA
    .ascii "00/00/"
    .byte 48:4
R34:    # WRK-BOLETO-LINHA
    .ascii "*"
    .byte 45:78
    .ascii "*"
R36:    # WRK-BOLETO-LINHA-BRANCO
    .byte 32:80
R37:    # WRK-BOLETO-CAB1
    .ascii "*"
    .byte 32:17
    .ascii "BOLETO FICTICIO - NAO UTILIZAR PARA PAGAMENTO"
    .byte 32:16
    .ascii "*"
R43:    # WRK-BOLETO-DET1
    .ascii "* Cedente:"
    .byte 32:44
    .ascii "| Vencimento: 00/00/"
    .byte 48:4
    .ascii " *"
R55:    # WRK-BOLETO-DET2
    .ascii "* Nosso Numero:"
    .byte 32:39
    .ascii "|"
    .byte 45:24
    .ascii "*"
R62:    # WRK-BOLETO-DET3
    .ascii "* Base de calculo (hoje):"
    .byte 32:29
    .ascii "| Valor:"
    .byte 32:17
    .ascii "*"
R70:    # WRK-BOLETO-DET4
    .ascii "*"
    .byte 32:42
    .ascii "| Multa ("
    .byte 32:6
    .ascii "%):"
    .byte 32:18
    .ascii "*"
R78:    # WRK-BOLETO-DET5
    .ascii "* Dias de atraso: "
    .byte 48:6
    .byte 32:19
    .ascii "| Juros ("
    .byte 32:7
    .ascii "%/dia):"
    .byte 32:13
    .ascii "*"
R88:    # WRK-BOLETO-DET6
    .ascii "*"
    .byte 32:42
    .ascii "|"
    .byte 45:35
    .ascii "*"
R93:    # WRK-BOLETO-DET7
    .ascii "*"
    .byte 32:42
    .ascii "| Total a pagar:"
    .byte 32:20
    .ascii "*"
R99:    # WRK-BOLETO-DET8
    .ascii "* Sacado :"
    .byte 32:69
    .ascii "*"
R105:    # WRK-BOLETO-DET9
    .ascii "* Linha digitavel:"
    .byte 32:61
    .ascii "*"
R110:    # COD001A-REGISTRO
    .byte 48:10
    .byte 32:40
    .byte 48:11
    .byte 32:20
E68: .byte 9, 0, 0, 0, 12, 2, 90, 6, 46, 2, 90, 2, 90, 2, 90, 6, 46, 2, 90, 2, 90, 2, 90, 7, 44, 2, 90, 2, 90
E74: .byte 5, 0, 0, 0, 6, 2, 90, 2, 90, 2, 90, 7, 44, 2, 90, 2, 90
E76: .byte 9, 0, 0, 0, 12, 2, 90, 6, 46, 2, 90, 2, 90, 2, 90, 6, 46, 2, 90, 2, 90, 2, 90, 7, 44, 2, 90, 2, 90
E84: .byte 6, 0, 0, 0, 7, 2, 90, 2, 90, 2, 90, 7, 44, 2, 90, 2, 90, 2, 90
E86: .byte 9, 0, 0, 0, 12, 2, 90, 6, 46, 2, 90, 2, 90, 2, 90, 6, 46, 2, 90, 2, 90, 2, 90, 7, 44, 2, 90, 2, 90
E97: .byte 9, 0, 0, 0, 12, 2, 90, 6, 46, 2, 90, 2, 90, 2, 90, 6, 46, 2, 90, 2, 90, 2, 90, 7, 44, 2, 90, 2, 90
R126:    # WRK-DIAS-ANO-YYYYDDD
    .byte 48:7
.align 2
LP129: .word 0    # LINKAGE COD001A-REGISTRO
FN0: .asciiz "ARQUIVO-ENT"
FP0: .asciiz "TITULOS.dat"
.align 2
FB0: .space 512
F0: .word -1, 0, 0, 0, 0, FB0, FP0, R1, 256
FN1: .asciiz "ARQUIVO-PARM"
FP1: .asciiz "PARAMETROS.dat"
.align 2
FB1: .space 512
F1: .word -1, 0, 0, 0, 0, FB1, FP1, R2, 64
FN2: .asciiz "ARQUIVO-SAI"
FP2: .asciiz "BOLETOS.dat"
.align 2
FB2: .space 512
F2: .word -1, 0, 0, 0, 0, FB2, FP2, R3, 80
LT0:
    .ascii "ERRO NA CHAMADA PROGDATA. RETURN-CODE: "
    .byte 0
LT1:
    .ascii "S"
    .byte 0
LT2:
    .ascii " "
    .byte 0
LT3:
    .ascii "00190."
    .byte 48:4
    .ascii "9 01234.5678900 "
    .byte 48:5
    .ascii "."
    .byte 48:6
    .ascii " 0 "
    .byte 48:14
    .byte 0
LT4:
    .byte 42:32
    .byte 0
LT5:
    .ascii "*"
    .byte 32:8
    .ascii "FIM DE PROGRAMA"
    .byte 32:7
    .ascii "*"
    .byte 0
LT6:
    .ascii "*"
    .byte 45:30
    .ascii "*"
    .byte 0
LT7:
    .ascii "* TITULOS PROCESSADOS:"
    .byte 32:6
    .byte 0
LT8:
    .ascii " *"
    .byte 0
LT9:
    .ascii "* REGISTROS GRAVADOS :"
    .byte 32:6
    .byte 0
LT10:
    .ascii "JANEIRO"
    .byte 0
LT11:
    .ascii "FEVEREIRO"
    .byte 0
LT12:
    .ascii "MARCO"
    .byte 0
LT13:
    .ascii "ABRIL"
    .byte 0
LT14:
    .ascii "MAIO"
    .byte 0
LT15:
    .ascii "JUNHO"
    .byte 0
LT16:
    .ascii "JULHO"
    .byte 0
LT17:
    .ascii "AGOSTO"
    .byte 0
LT18:
    .ascii "SETEMBRO"
    .byte 0
LT19:
    .ascii "OUTUBRO"
    .byte 0
LT20:
    .ascii "NOVEMBRO"
    .byte 0
LT21:
    .ascii "DEZEMBRO"
    .byte 0
LT22:
    .ascii "INVALIDO"
    .byte 0
LT23:
    .ascii "SEGUNDA-FEIRA"
    .byte 0
LT24:
    .ascii "TERCA-FEIRA"
    .byte 0
LT25:
    .ascii "QUARTA-FEIRA"
    .byte 0
LT26:
    .ascii "QUINTA-FEIRA"
    .byte 0
LT27:
    .ascii "SEXTA-FEIRA"
    .byte 0
LT28:
    .ascii "SABADO"
    .byte 0
LT29:
    .ascii "DOMINGO"
    .byte 0

.text
.globl main
main:
P0:    # 0000-PROCESSAR
    la $a0, F0
    li $a1, 1
    jal _fopen
    sw $v0, W0
    la $a0, F1
    li $a1, 1
    jal _fopen
    sw $v0, W0
    la $a0, F2
    li $a1, 2
    jal _fopen
    sw $v0, W0
    lw $a0, W0
    li $a1, 0
    la $a2, FN2
    jal _fstat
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
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 4
    la $t1, _L4
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P4
_L4:
P5:    # 0000-END
_PE5:
    li $a0, 5
    jal _pend
_PE0:
    li $a0, 0
    jal _pend
P1:    # 0001-OBTER-DATA
    la $t0, R110+0
    sw $t0, _RT_ARGS+0
    li $a0, 1
    jal PG1    # CALL PROGDATA
    la $a0, R0+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R8+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 1
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R8+0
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
    bnez $v0, _L5
    li $t0, 0
_L5:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L6
    la $a0, LT0
    li $v0, 4
    syscall
    la $a0, R8+0
    li $a1, 4
    li $a2, 1
    li $a3, 0
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
_L6:
    la $a0, R110+0
    li $a1, 4
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R28+6
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R110+4
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R28+3
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R110+6
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R28+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R5+0
    li $a1, 4
    la $a2, R110+0
    li $a3, 4
    jal _amoven
    la $a0, R5+4
    li $a1, 2
    la $a2, R110+4
    li $a3, 2
    jal _amoven
    la $a0, R5+6
    li $a1, 2
    la $a2, R110+6
    li $a3, 2
    jal _amoven
    sw $zero, _RT_DIVZ
    sw $zero, W1
    la $a0, R5+0
    li $a1, 8
    jal _nloadi
    move $a0, $v0
    jal _iod
    mtc1 $v0, $f0
    cvt.d.w $f0, $f0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R6+0
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
P6:    # 0001-END
_PE6:
    li $a0, 6
    jal _pend
_PE1:
    li $a0, 1
    jal _pend
P2:    # 0002-LER-ARQUIVO-PARM
    la $a0, F1
    jal _fread
    move $a0, $v0
    li $a1, 0
    la $a2, FN1
    jal _fstat
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    li $t0, 1
    beq $v0, 10, _L8
    li $t0, 0
    blt $v0, 20, _L9
    bge $v0, 30, _L9
    li $t0, 1
_L8:
_L9:
    sw $t0, W2
    lw $v0, 0($sp)
    addiu $sp, $sp, 4
    bnez $v0, _L10
    la $a0, R2+0
    li $a1, 64
    la $a2, R2+0
    li $a3, 64
    jal _amove
_L10:
    lw $t0, W2
    beqz $t0, _L11
    la $a0, R7+0
    li $a1, 1
    la $a2, LT1
    li $a3, 1
    jal _amove
_L11:
    la $a0, R2+0
    li $a1, 64
    sw $a0, _RT_USRC
    sw $a1, _RT_ULEN
    sw $zero, _RT_UPTR
    la $t0, R4+0
    sw $t0, _UD0+4
    lw $a0, _RT_USRC
    lw $a1, _RT_ULEN
    la $a2, _UD0
    jal _unstr_next
    bltz $v1, _L12
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 2
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R12+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $a0, _RT_USRC
    lw $a1, _RT_ULEN
    la $a2, _UD0
    jal _unstr_next
    bltz $v1, _L12
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 3
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+0
    li $a1, 6
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 6
    li $a2, 0
    li $a3, 772
    jal _nmove
    sw $zero, _RT_DIVZ
_L12:
P7:    # 0002-END
_PE7:
    li $a0, 7
    jal _pend
_PE2:
    li $a0, 2
    jal _pend
P3:    # 0003-PROCESSAR-TITULOS
    l.d $f0, K1
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R9+0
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
    la $a2, LT1
    li $a3, 1
    la $a0, R7+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L15
    li $t0, 0
_L15:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L14
    la $a0, F0
    jal _fread
    move $a0, $v0
    li $a1, 0
    la $a2, FN0
    jal _fstat
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    li $t0, 1
    beq $v0, 10, _L16
    li $t0, 0
    blt $v0, 20, _L17
    bge $v0, 30, _L17
    li $t0, 1
_L16:
_L17:
    sw $t0, W3
    lw $v0, 0($sp)
    addiu $sp, $sp, 4
    bnez $v0, _L18
    la $a0, R1+0
    li $a1, 256
    la $a2, R1+0
    li $a3, 256
    jal _amove
_L18:
    lw $t0, W3
    beqz $t0, _L19
    la $a0, R7+0
    li $a1, 1
    la $a2, LT1
    li $a3, 1
    jal _amove
_L19:
    lw $t0, W3
    bnez $t0, _L20
    la $a0, R1+0
    li $a1, 1
    li $a2, 0
    jal _isnum
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L21
    sw $zero, _RT_DIVZ
    sw $zero, W4
    la $a0, R10+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R10+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 8
    la $t1, _L23
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P8
_L23:
_L21:
_L20:
    la $a0, R9+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R9+0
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
P9:    # 0003-END
_PE9:
    li $a0, 9
    jal _pend
_PE3:
    li $a0, 3
    jal _pend
P8:    # 0004-TRATAR-LINHA
    la $a0, R14+0
    li $a1, 166
    li $a2, 32
    jal _afill
    la $a0, R1+0
    li $a1, 256
    sw $a0, _RT_USRC
    sw $a1, _RT_ULEN
    sw $zero, _RT_UPTR
    la $t0, R4+0
    sw $t0, _UD1+4
    lw $a0, _RT_USRC
    lw $a1, _RT_ULEN
    la $a2, _UD1
    jal _unstr_next
    bltz $v1, _L24
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R14+0
    li $a1, 20
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $a0, _RT_USRC
    lw $a1, _RT_ULEN
    la $a2, _UD1
    jal _unstr_next
    bltz $v1, _L24
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R14+20
    li $a1, 60
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $a0, _RT_USRC
    lw $a1, _RT_ULEN
    la $a2, _UD1
    jal _unstr_next
    bltz $v1, _L24
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R14+80
    li $a1, 60
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $a0, _RT_USRC
    lw $a1, _RT_ULEN
    la $a2, _UD1
    jal _unstr_next
    bltz $v1, _L24
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R14+140
    li $a1, 10
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 10
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $a0, _RT_USRC
    lw $a1, _RT_ULEN
    la $a2, _UD1
    jal _unstr_next
    bltz $v1, _L24
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R14+150
    li $a1, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $a0, _RT_USRC
    lw $a1, _RT_ULEN
    la $a2, _UD1
    jal _unstr_next
    bltz $v1, _L24
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R14+158
    li $a1, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L24:
    sw $zero, _RT_DIVZ
    sw $zero, W5
    la $a0, R14+140
    li $a1, 10
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K2
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    l.d $f16, K3
    div.d $f14, $f14, $f16
    l.d $f16, K0
    c.eq.d $f14, $f16
    bc1f _L25
    li $t0, 1
    sw $t0, _RT_DIVZ
    mov.d $f0, $f16
    j _L26
_L25:
    div.d $f0, $f12, $f14
_L26:
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R21+0
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 512
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W6
    la $a0, R14+150
    li $a1, 8
    jal _nloadi
    move $a0, $v0
    jal _iod
    mtc1 $v0, $f0
    cvt.d.w $f0, $f0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R26+0
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R14+158
    li $a1, 8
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
    beqz $v0, _L27
    li $t0, 0
_L27:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a2, LT2
    li $a3, 1
    la $a0, R14+158
    li $a1, 8
    jal _acmp
    li $t0, 1
    beqz $v0, _L28
    li $t0, 0
_L28:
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
    beqz $t0, _L29
    la $a0, R6+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R27+0
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L30
_L29:
    sw $zero, _RT_DIVZ
    sw $zero, W7
    la $a0, R14+158
    li $a1, 8
    jal _nloadi
    move $a0, $v0
    jal _iod
    mtc1 $v0, $f0
    cvt.d.w $f0, $f0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R27+0
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L30:
    sw $zero, _RT_DIVZ
    sw $zero, W8
    la $a0, R27+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R26+0
    li $a1, 9
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    sub.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R25+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R25+0
    li $a1, 5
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
    bltz $v0, _L31
    li $t0, 0
_L31:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L32
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R25+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L33
_L32:
    la $a0, R25+0
    li $a1, 5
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
    bgtz $v0, _L34
    li $t0, 0
_L34:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L35
    sw $zero, _RT_DIVZ
    sw $zero, W9
    la $a0, R21+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R12+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K3
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    l.d $f16, K3
    div.d $f12, $f12, $f16
    l.d $f16, K0
    c.eq.d $f14, $f16
    bc1f _L37
    li $t0, 1
    sw $t0, _RT_DIVZ
    mov.d $f0, $f16
    j _L38
_L37:
    div.d $f0, $f12, $f14
_L38:
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    l.d $f16, K3
    div.d $f12, $f12, $f16
    mul.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R22+0
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 512
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W10
    la $a0, R21+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R13+0
    li $a1, 6
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K3
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    l.d $f16, K4
    div.d $f12, $f12, $f16
    l.d $f16, K0
    c.eq.d $f14, $f16
    bc1f _L39
    li $t0, 1
    sw $t0, _RT_DIVZ
    mov.d $f0, $f16
    j _L40
_L39:
    div.d $f0, $f12, $f14
_L40:
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    l.d $f16, K3
    div.d $f12, $f12, $f16
    mul.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R25+0
    li $a1, 5
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    mul.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R23+0
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 512
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L36
_L35:
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R22+0
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 513
    jal _nmove
    sw $zero, _RT_DIVZ
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R23+0
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 513
    jal _nmove
    sw $zero, _RT_DIVZ
_L36:
_L33:
    sw $zero, _RT_DIVZ
    sw $zero, W11
    la $a0, R21+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R22+0
    li $a1, 9
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R23+0
    li $a1, 9
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R24+0
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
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
P11:    # 0004-END
_PE11:
    li $a0, 11
    jal _pend
_PE8:
    li $a0, 8
    jal _pend
P10:    # 0005-GRAVAR-ARQUIVO
    la $a0, R3+0
    li $a1, 80
    la $a2, R34+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L42
    li $t0, 0
    blt $v0, 20, _L43
    bge $v0, 30, _L43
    li $t0, 1
_L42:
_L43:
    sw $t0, W12
    la $a0, R3+0
    li $a1, 80
    la $a2, R37+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L44
    li $t0, 0
    blt $v0, 20, _L45
    bge $v0, 30, _L45
    li $t0, 1
_L44:
_L45:
    sw $t0, W13
    la $a0, R3+0
    li $a1, 80
    la $a2, R34+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L46
    li $t0, 0
    blt $v0, 20, _L47
    bge $v0, 30, _L47
    li $t0, 1
_L46:
_L47:
    sw $t0, W14
    la $a0, R43+11
    li $a1, 43
    la $a2, R14+80
    li $a3, 60
    jal _amove
    la $a0, R14+156
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R43+68
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R14+154
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R43+71
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R14+150
    li $a1, 4
    li $a2, 0
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R43+74
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R3+0
    li $a1, 80
    la $a2, R43+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L48
    li $t0, 0
    blt $v0, 20, _L49
    bge $v0, 30, _L49
    li $t0, 1
_L48:
_L49:
    sw $t0, W15
    la $a0, R55+16
    li $a1, 20
    la $a2, R14+0
    li $a3, 20
    jal _amove
    la $a0, R3+0
    li $a1, 80
    la $a2, R55+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L50
    li $t0, 0
    blt $v0, 20, _L51
    bge $v0, 30, _L51
    li $t0, 1
_L50:
_L51:
    sw $t0, W16
    la $a0, R62+26
    li $a1, 10
    la $a2, R28+0
    li $a3, 10
    jal _amove
    la $a0, R21+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R62+66
    li $a1, 12
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E68
    li $a2, 0
    li $a3, 515
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R3+0
    li $a1, 80
    la $a2, R62+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L52
    li $t0, 0
    blt $v0, 20, _L53
    bge $v0, 30, _L53
    li $t0, 1
_L52:
_L53:
    sw $t0, W17
    la $a0, R3+0
    li $a1, 80
    la $a2, R34+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L54
    li $t0, 0
    blt $v0, 20, _L55
    bge $v0, 30, _L55
    li $t0, 1
_L54:
_L55:
    sw $t0, W18
    la $a0, R12+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R70+52
    li $a1, 6
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E74
    li $a2, 0
    li $a3, 515
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R22+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R70+66
    li $a1, 12
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E76
    li $a2, 0
    li $a3, 515
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R3+0
    li $a1, 80
    la $a2, R70+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L56
    li $t0, 0
    blt $v0, 20, _L57
    bge $v0, 30, _L57
    li $t0, 1
_L56:
_L57:
    sw $t0, W19
    la $a0, R78+18
    li $a1, 6
    la $a2, R25+0
    li $a3, 5
    jal _amoven
    la $a0, R13+0
    li $a1, 6
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R78+52
    li $a1, 7
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E84
    li $a2, 0
    li $a3, 772
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R23+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R78+66
    li $a1, 12
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E86
    li $a2, 0
    li $a3, 515
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R3+0
    li $a1, 80
    la $a2, R78+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L58
    li $t0, 0
    blt $v0, 20, _L59
    bge $v0, 30, _L59
    li $t0, 1
_L58:
_L59:
    sw $t0, W20
    la $a0, R3+0
    li $a1, 80
    la $a2, R88+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L60
    li $t0, 0
    blt $v0, 20, _L61
    bge $v0, 30, _L61
    li $t0, 1
_L60:
_L61:
    sw $t0, W21
    la $a0, R24+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R93+66
    li $a1, 12
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    la $a1, E97
    li $a2, 0
    li $a3, 515
    jal _nedmove
    sw $zero, _RT_DIVZ
    la $a0, R3+0
    li $a1, 80
    la $a2, R93+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L62
    li $t0, 0
    blt $v0, 20, _L63
    bge $v0, 30, _L63
    li $t0, 1
_L62:
_L63:
    sw $t0, W22
    la $a0, R3+0
    li $a1, 80
    la $a2, R34+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L64
    li $t0, 0
    blt $v0, 20, _L65
    bge $v0, 30, _L65
    li $t0, 1
_L64:
_L65:
    sw $t0, W23
    la $a0, R99+11
    li $a1, 60
    la $a2, R14+20
    li $a3, 60
    jal _amove
    la $a0, R3+0
    li $a1, 80
    la $a2, R99+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L66
    li $t0, 0
    blt $v0, 20, _L67
    bge $v0, 30, _L67
    li $t0, 1
_L66:
_L67:
    sw $t0, W24
    la $a0, R3+0
    li $a1, 80
    la $a2, R34+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L68
    li $t0, 0
    blt $v0, 20, _L69
    bge $v0, 30, _L69
    li $t0, 1
_L68:
_L69:
    sw $t0, W25
    la $a0, R105+26
    li $a1, 52
    la $a2, LT3
    li $a3, 55
    jal _amove
    la $a0, R3+0
    li $a1, 80
    la $a2, R105+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L70
    li $t0, 0
    blt $v0, 20, _L71
    bge $v0, 30, _L71
    li $t0, 1
_L70:
_L71:
    sw $t0, W26
    la $a0, R3+0
    li $a1, 80
    la $a2, R34+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L72
    li $t0, 0
    blt $v0, 20, _L73
    bge $v0, 30, _L73
    li $t0, 1
_L72:
_L73:
    sw $t0, W27
    la $a0, R3+0
    li $a1, 80
    la $a2, R36+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 80
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L74
    li $t0, 0
    blt $v0, 20, _L75
    bge $v0, 30, _L75
    li $t0, 1
_L74:
_L75:
    sw $t0, W28
    sw $zero, _RT_DIVZ
    sw $zero, W29
    la $a0, R11+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R11+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
P12:    # 0005-END
_PE12:
    li $a0, 12
    jal _pend
_PE10:
    li $a0, 10
    jal _pend
P4:    # 9999-FINALIZAR
    la $a0, F0
    jal _fclose
    sw $v0, W30
    la $a0, F1
    jal _fclose
    sw $v0, W30
    la $a0, F2
    jal _fclose
    sw $v0, W30
    lw $a0, W30
    li $a1, 0
    la $a2, FN2
    jal _fstat
    la $a0, LT4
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
    la $a0, LT6
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT7
    li $v0, 4
    syscall
    la $a0, R10+0
    li $a1, 2
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT8
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT9
    li $v0, 4
    syscall
    la $a0, R11+0
    li $a1, 2
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT8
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
    li $v0, 10
    syscall
P13:    # 9999-END
_PE13:
    li $a0, 13
    jal _pend
_PE4:
    li $a0, 4
    jal _pend
    li $v0, 10
    syscall

# ===== subprogram PROGDATA =====
PG1:
    sw $ra, W31
    lw $t0, _RT_PSP
    sw $t0, W32
    lw $t0, _RT_ARGS+0
    sw $t0, LP129
P14:    # 0000-PROCESSAR
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 15
    la $t1, _L76
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P15
_L76:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 16
    la $t1, _L77
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P16
_L77:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 17
    la $t1, _L78
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P17
_L78:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 18
    la $t1, _L79
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P18
_L79:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 19
    la $t1, _L80
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P19
_L80:
P20:    # 0000-END
_PE20:
    li $a0, 20
    jal _pend
_PE14:
    li $a0, 14
    jal _pend
P15:    # 0001-OBTER-DATA
    li $a0, 2
    jal _dtfmt
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $t0, LP129
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    li $a0, 6
    jal _dtfmt
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP129
    addiu $t0, $t0, 8
    addiu $sp, $sp, -4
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
P21:    # 0001-END
_PE21:
    li $a0, 21
    jal _pend
_PE15:
    li $a0, 15
    jal _pend
P16:    # 0002-OBTER-DESC-MES
    lw $t0, LP129
    addiu $t0, $t0, 4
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
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L82
    j _L83
_L82:
    lw $t0, LP129
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT10
    li $a3, 7
    jal _amove
    j _L81
_L83:
    lw $t0, LP129
    addiu $t0, $t0, 4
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
    l.d $f0, K5
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L84
    j _L85
_L84:
    lw $t0, LP129
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT11
    li $a3, 9
    jal _amove
    j _L81
_L85:
    lw $t0, LP129
    addiu $t0, $t0, 4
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
    l.d $f0, K6
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L86
    j _L87
_L86:
    lw $t0, LP129
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT12
    li $a3, 5
    jal _amove
    j _L81
_L87:
    lw $t0, LP129
    addiu $t0, $t0, 4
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
    l.d $f0, K7
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L88
    j _L89
_L88:
    lw $t0, LP129
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT13
    li $a3, 5
    jal _amove
    j _L81
_L89:
    lw $t0, LP129
    addiu $t0, $t0, 4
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
    l.d $f0, K8
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L90
    j _L91
_L90:
    lw $t0, LP129
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT14
    li $a3, 4
    jal _amove
    j _L81
_L91:
    lw $t0, LP129
    addiu $t0, $t0, 4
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
    l.d $f0, K9
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L92
    j _L93
_L92:
    lw $t0, LP129
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT15
    li $a3, 5
    jal _amove
    j _L81
_L93:
    lw $t0, LP129
    addiu $t0, $t0, 4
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
    l.d $f0, K10
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L94
    j _L95
_L94:
    lw $t0, LP129
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT16
    li $a3, 5
    jal _amove
    j _L81
_L95:
    lw $t0, LP129
    addiu $t0, $t0, 4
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
    l.d $f0, K11
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L96
    j _L97
_L96:
    lw $t0, LP129
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT17
    li $a3, 6
    jal _amove
    j _L81
_L97:
    lw $t0, LP129
    addiu $t0, $t0, 4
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
    l.d $f0, K12
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L98
    j _L99
_L98:
    lw $t0, LP129
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT18
    li $a3, 8
    jal _amove
    j _L81
_L99:
    lw $t0, LP129
    addiu $t0, $t0, 4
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
    l.d $f0, K13
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L100
    j _L101
_L100:
    lw $t0, LP129
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT19
    li $a3, 7
    jal _amove
    j _L81
_L101:
    lw $t0, LP129
    addiu $t0, $t0, 4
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
    l.d $f0, K14
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L102
    j _L103
_L102:
    lw $t0, LP129
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT20
    li $a3, 8
    jal _amove
    j _L81
_L103:
    lw $t0, LP129
    addiu $t0, $t0, 4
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
    l.d $f0, K15
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L104
    j _L105
_L104:
    lw $t0, LP129
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT21
    li $a3, 8
    jal _amove
    j _L81
_L105:
    j _L106
    j _L107
_L106:
    lw $t0, LP129
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT22
    li $a3, 8
    jal _amove
    j _L81
_L107:
_L81:
P22:    # 0002-END
_PE22:
    li $a0, 22
    jal _pend
_PE16:
    li $a0, 16
    jal _pend
P17:    # 0003-OBTER-DESC-SEM
    lw $t0, LP129
    addiu $t0, $t0, 8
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
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L109
    j _L110
_L109:
    lw $t0, LP129
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT23
    li $a3, 13
    jal _amove
    j _L108
_L110:
    lw $t0, LP129
    addiu $t0, $t0, 8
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
    l.d $f0, K5
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L111
    j _L112
_L111:
    lw $t0, LP129
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT24
    li $a3, 11
    jal _amove
    j _L108
_L112:
    lw $t0, LP129
    addiu $t0, $t0, 8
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
    l.d $f0, K6
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L113
    j _L114
_L113:
    lw $t0, LP129
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT25
    li $a3, 12
    jal _amove
    j _L108
_L114:
    lw $t0, LP129
    addiu $t0, $t0, 8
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
    l.d $f0, K7
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L115
    j _L116
_L115:
    lw $t0, LP129
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT26
    li $a3, 12
    jal _amove
    j _L108
_L116:
    lw $t0, LP129
    addiu $t0, $t0, 8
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
    l.d $f0, K8
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L117
    j _L118
_L117:
    lw $t0, LP129
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT27
    li $a3, 11
    jal _amove
    j _L108
_L118:
    lw $t0, LP129
    addiu $t0, $t0, 8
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
    l.d $f0, K9
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L119
    j _L120
_L119:
    lw $t0, LP129
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT28
    li $a3, 6
    jal _amove
    j _L108
_L120:
    lw $t0, LP129
    addiu $t0, $t0, 8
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
    l.d $f0, K10
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L121
    j _L122
_L121:
    lw $t0, LP129
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT29
    li $a3, 7
    jal _amove
    j _L108
_L122:
    j _L123
    j _L124
_L123:
    lw $t0, LP129
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT22
    li $a3, 8
    jal _amove
    j _L108
_L124:
_L108:
P23:    # 0003-END
_PE23:
    li $a0, 23
    jal _pend
_PE17:
    li $a0, 17
    jal _pend
P18:    # 0004-OBTER-DIAS-ANO
    li $a0, 5
    jal _dtfmt
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R126+0
    li $a1, 7
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R126+4
    li $a1, 3
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP129
    addiu $t0, $t0, 50
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 3
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 3
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
P24:    # 0004-END
_PE24:
    li $a0, 24
    jal _pend
_PE18:
    li $a0, 18
    jal _pend
P19:    # 9999-FINALIZAR
    lw $t0, W32
    sw $t0, _RT_PSP
    lw $ra, W31
    jr $ra
P25:    # 9999-END
_PE25:
    li $a0, 25
    jal _pend
_PE19:
    li $a0, 19
    jal _pend
    lw $t0, W32
    sw $t0, _RT_PSP
    lw $ra, W31
    jr $ra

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
_aparse:
# $a3 = 1: strict (MOVE/ACCEPT alphanumeric -> numeric): spaces anywhere,
# one leading sign, digits, separators, one decimal point, else value 0.
# $a3 = 0: lenient de-editing (digits, '-' anywhere, first decimal point).
    l.d $f0, _RT_ZERO
    l.d $f2, _RT_TEN
    li $v0, 0
    li $t2, 0
    li $t3, 0
    li $t5, 0
    lbu $t4, _RT_DECPT
    li $t6, 44
    bne $t4, 44, _aparse_loop
    li $t6, 46
_aparse_loop:
    beqz $a1, _aparse_end
    lbu $t1, 0($a0)
    addiu $a0, $a0, 1
    addiu $a1, $a1, -1
    beqz $a3, _aparse_len
    beq $t1, 32, _aparse_loop
    beq $t1, 43, _aparse_sign
    beq $t1, 45, _aparse_sign
    li $t5, 2
    beq $t1, $t6, _aparse_loop
    beq $t1, $t4, _aparse_dp
    blt $t1, 48, _aparse_bad
    bgt $t1, 57, _aparse_bad
    j _aparse_digit
_aparse_sign:
    bnez $t5, _aparse_bad
    li $t5, 1
    bne $t1, 45, _aparse_loop
    li $t2, 1
    j _aparse_loop
_aparse_dp:
    bnez $t3, _aparse_bad
    li $t3, 1
    j _aparse_loop
_aparse_bad:
    l.d $f0, _RT_ZERO
    li $v0, 0
    jr $ra
_aparse_len:
    bne $t1, $t4, _aparse_notdp
    bnez $t3, _aparse_end
    li $t3, 1
    j _aparse_loop
_aparse_notdp:
    bne $t1, 45, _aparse_notneg
    li $t2, 1
    j _aparse_loop
_aparse_notneg:
    blt $t1, 48, _aparse_loop
    bgt $t1, 57, _aparse_loop
_aparse_digit:
    addiu $t1, $t1, -48
    mul.d $f0, $f0, $f2
    mtc1 $t1, $f4
    cvt.d.w $f4, $f4
    add.d $f0, $f0, $f4
    beqz $t3, _aparse_loop
    addiu $v0, $v0, 1
    j _aparse_loop
_aparse_end:
    beqz $t2, _aparse_ret
    neg.d $f0, $f0
_aparse_ret:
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
_isnum:
    li $v0, 0
    blez $a1, _isnum_ret
_isnum_loop:
    lbu $t1, 0($a0)
    addiu $a0, $a0, 1
    addiu $a1, $a1, -1
    bnez $a1, _isnum_dig
    beqz $a2, _isnum_dig
    blt $t1, 112, _isnum_dig
    ble $t1, 121, _isnum_ok
_isnum_dig:
    blt $t1, 48, _isnum_ret
    bgt $t1, 57, _isnum_ret
_isnum_ok:
    bnez $a1, _isnum_loop
    li $v0, 1
_isnum_ret:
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
_iod:
    li $t9, 10000
    div $a0, $t9
    mflo $t8
    mfhi $a0
    li $t9, 100
    div $a0, $t9
    mflo $a1
    mfhi $v0
    li $t9, 14
    subu $t9, $t9, $a1
    li $a0, 12
    div $t9, $a0
    mflo $t9
    addiu $t8, $t8, 4800
    subu $t8, $t8, $t9
    li $a0, 12
    mul $a0, $a0, $t9
    addu $a1, $a1, $a0
    addiu $a1, $a1, -3
    li $a0, 153
    mul $a0, $a0, $a1
    addiu $a0, $a0, 2
    li $t9, 5
    div $a0, $t9
    mflo $a0
    addu $v0, $v0, $a0
    li $a0, 365
    mul $a0, $a0, $t8
    addu $v0, $v0, $a0
    li $t9, 4
    div $t8, $t9
    mflo $a0
    addu $v0, $v0, $a0
    li $t9, 100
    div $t8, $t9
    mflo $a0
    subu $v0, $v0, $a0
    li $t9, 400
    div $t8, $t9
    mflo $a0
    addu $v0, $v0, $a0
    li $a0, 2337858
    subu $v0, $v0, $a0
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
_unstr_next:
    lw $t0, _RT_UPTR
    li $v1, -1
    bge $t0, $a1, _un_ret
    addu $v0, $a0, $t0
    move $t1, $t0
_un_scan:
    bge $t1, $a1, _un_nodelim
    lw $t2, 0($a2)
    addiu $t3, $a2, 4
_un_dl:
    blez $t2, _un_adv
    lw $t4, 0($t3)
    lw $t5, 4($t3)
    addu $t6, $t1, $t5
    bgt $t6, $a1, _un_dnext
    li $t6, 0
_un_dcmp:
    bge $t6, $t5, _un_found
    addu $t7, $a0, $t1
    addu $t7, $t7, $t6
    lbu $t7, 0($t7)
    addu $t8, $t4, $t6
    lbu $t8, 0($t8)
    bne $t7, $t8, _un_dnext
    addiu $t6, $t6, 1
    j _un_dcmp
_un_dnext:
    addiu $t2, $t2, -1
    addiu $t3, $t3, 12
    j _un_dl
_un_adv:
    addiu $t1, $t1, 1
    j _un_scan
_un_found:
    sub $v1, $t1, $t0
    addu $t1, $t1, $t5
    lw $t9, 8($t3)
    beqz $t9, _un_set
_un_rep:
    addu $t6, $t1, $t5
    bgt $t6, $a1, _un_set
    li $t6, 0
_un_rcmp:
    bge $t6, $t5, _un_rmatch
    addu $t7, $a0, $t1
    addu $t7, $t7, $t6
    lbu $t7, 0($t7)
    addu $t8, $t4, $t6
    lbu $t8, 0($t8)
    bne $t7, $t8, _un_set
    addiu $t6, $t6, 1
    j _un_rcmp
_un_rmatch:
    addu $t1, $t1, $t5
    j _un_rep
_un_set:
    sw $t1, _RT_UPTR
    jr $ra
_un_nodelim:
    sub $v1, $a1, $t0
    sw $a1, _RT_UPTR
_un_ret:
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
_aparses:
    addiu $sp, $sp, -8
    sw $ra, 0($sp)
    sw $a2, 4($sp)
    jal _aparse
    lw $a2, 4($sp)
    sub $t0, $a2, $v0
    mov.d $f12, $f0
    bltz $t0, _aps_down
    move $a0, $t0
    jal _pow10
    mul.d $f0, $f12, $f0
    j _aps_ret
_aps_down:
    sub $a0, $zero, $t0
    jal _pow10
    div.d $f12, $f12, $f0
    jal _dtrunc
_aps_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 8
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
