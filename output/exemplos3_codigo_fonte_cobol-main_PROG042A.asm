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
K0: .double 1
K1: .double 0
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
R1:    # FD-ARQ-ENT1
    .byte 48:5
    .byte 32:30
    .ascii "000"
R5:    # FD-ARQ-ENT2
    .byte 48:5
    .byte 32:30
    .byte 48:7
R9:    # FD-ARQ-ENT3
    .byte 48:18
R14:    # FD-ARQ-SAI
    .byte 48:10
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:17
R23:    # WRK-FIM-ARQUIVO1
    .ascii "N"
R24:    # WRK-FIM-ARQUIVO2
    .ascii "N"
R25:    # WRK-FIM-ARQUIVO3
    .ascii "N"
R26:    # WRK-IND1
    .byte 48:5
R27:    # WRK-IND2
    .byte 48:5
R28:    # WRK-IND3
    .byte 48:5
R29:    # INDICE-LEITURA1
    .ascii "01"
R30:    # INDICE-LEITURA2
    .ascii "01"
R31:    # WRK-ACHOU-CLIENTE
    .ascii "N"
R32:    # WRK-ACHOU-PRODUTO
    .ascii "N"
R33:    # WRK-ID-PEDIDO
    .byte 48:5
R34:    # WRK-ID-CLIENTE
    .byte 48:5
R35:    # WRK-NOME-CLIENTE
    .byte 32:30
R36:    # WRK-QTDE-CLIENTE
    .byte 48:5
R37:    # WRK-ID-PRODUTO
    .byte 48:5
R38:    # WRK-NOME-PRODUTO
    .byte 32:30
R39:    # WRK-QTDE-PRODUTO
    .ascii "000"
R40:    # WRK-VALOR-UNIT
    .byte 48:7
R41:    # WRK-VALOR-TOTAL
    .byte 48:7
R42:    # WRK-QUANTIDADE
    .byte 48:5
R43:    # WRK-RETURN-CODE
    .byte 48:4
R44:    # TABELA-CLIENTES
    .byte 48:5
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .byte 48:8
    .byte 32:30
    .ascii "000"
R49:    # TABELA-PRODUTOS
    .byte 48:5
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:12
    .byte 32:30
    .byte 48:7
R55:    # FD-ARQ-ENT
    .byte 48:10
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:17
R64:    # WRK-FIM-ARQUIVO
    .ascii "N"
R65:    # WRK-QTDE-REG
    .byte 48:5
R66:    # WRK-IND1
    .byte 48:5
R67:    # WRK-IND2
    .byte 48:5
R68:    # WRK-ID-PEDIDO-AUX
    .byte 48:5
R69:    # TABELA-PEDIDOS
    .byte 48:10
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:27
    .byte 32:30
    .byte 48:5
    .byte 32:30
    .byte 48:17
R79:    # INDICE-LEITURA
    .ascii "01"
.align 2
LP80: .word 0    # LINKAGE WRK-ID-PEDIDO
FN0: .asciiz "ARQUIVO-ENT1"
FP0: .asciiz "CADASTRO1.dat"
.align 2
FB0: .space 512
F0: .word -1, 0, 0, 0, 0, FB0, FP0, R1, 38
FN1: .asciiz "ARQUIVO-ENT2"
FP1: .asciiz "CADASTRO2.dat"
.align 2
FB1: .space 512
F1: .word -1, 0, 0, 0, 0, FB1, FP1, R5, 42
FN2: .asciiz "ARQUIVO-ENT3"
FP2: .asciiz "PEDENT01.dat"
.align 2
FB2: .space 512
F2: .word -1, 0, 0, 0, 0, FB2, FP2, R9, 18
FN3: .asciiz "ARQUIVO-SAI"
FP3: .asciiz "CADASTRO3.dat"
.align 2
FB3: .space 512
F3: .word -1, 0, 0, 0, 0, FB3, FP3, R14, 92
FN4: .asciiz "ARQUIVO-ENT"
FP4: .asciiz "CADASTRO3.dat"
.align 2
FB4: .space 512
F4: .word -1, 0, 0, 0, 0, FB4, FP4, R55, 92
LT0:
    .ascii "S"
    .byte 0
LT1:
    .ascii "NAO FOI POSSIVEL INCLUIR O PEDIDO."
    .byte 0
LT2:
    .ascii "CLIENTE NAO ENCONTRADO."
    .byte 0
LT3:
    .ascii "PRODUTO NAO ENCONTRADO."
    .byte 0
LT4:
    .ascii "QUANTIDADE INVALIDA."
    .byte 0
LT5:
    .ascii "ERRO NA CHAMADA PROG042B. RETURN-CODE: "
    .byte 0
LT6:
    .ascii "FIM DE PROGRAMA"
    .byte 0
LT7:
    .ascii "N"
    .byte 0

.text
.globl main
main:
P0:    # 0000-PROCESSAR
    la $a0, F0
    li $a1, 1
    jal _fopen
    sw $v0, W0
    lw $a0, W0
    li $a1, 0
    la $a2, FN0
    jal _fstat
_L1:
    la $a2, LT0
    li $a3, 1
    la $a0, R23+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L3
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
    la $a0, F0
    jal _fclose
    sw $v0, W1
    lw $a0, W1
    li $a1, 0
    la $a2, FN0
    jal _fstat
    la $a0, F1
    li $a1, 1
    jal _fopen
    sw $v0, W2
    lw $a0, W2
    li $a1, 0
    la $a2, FN1
    jal _fstat
_L5:
    la $a2, LT0
    li $a3, 1
    la $a0, R24+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L7
    li $t0, 0
_L7:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L6
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 2
    la $t1, _L8
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P2
_L8:
    j _L5
_L6:
    la $a0, F1
    jal _fclose
    sw $v0, W3
    lw $a0, W3
    li $a1, 0
    la $a2, FN1
    jal _fstat
    la $a0, F2
    li $a1, 1
    jal _fopen
    sw $v0, W4
    lw $a0, W4
    li $a1, 0
    la $a2, FN2
    jal _fstat
_L9:
    la $a2, LT0
    li $a3, 1
    la $a0, R25+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L11
    li $t0, 0
_L11:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L10
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 3
    la $t1, _L12
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P3
_L12:
    j _L9
_L10:
    la $a0, F2
    jal _fclose
    sw $v0, W5
    lw $a0, W5
    li $a1, 0
    la $a2, FN2
    jal _fstat
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 4
    la $t1, _L13
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P4
_L13:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 5
    la $t1, _L14
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P5
_L14:
P6:    # 0000-END
_PE6:
    li $a0, 6
    jal _pend
_PE0:
    li $a0, 0
    jal _pend
P1:    # 0001-LER-ARQSEQ-ENT1
    la $a0, F0
    jal _fread
    move $a0, $v0
    li $a1, 0
    la $a2, FN0
    jal _fstat
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    li $t0, 1
    beq $v0, 10, _L15
    li $t0, 0
    blt $v0, 20, _L16
    bge $v0, 30, _L16
    li $t0, 1
_L15:
_L16:
    sw $t0, W6
    lw $v0, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, W6
    beqz $t0, _L17
    la $a0, R23+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
_L17:
    lw $t0, W6
    bnez $t0, _L18
    la $a0, R1+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R44+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R29+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 38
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
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R44+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R29+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 38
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
    la $a2, R1+5
    li $a3, 30
    jal _amove
    la $a0, R1+35
    li $a1, 3
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R44+35
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R29+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 38
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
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
    sw $zero, _RT_DIVZ
    sw $zero, W7
    la $a0, R29+0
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
    la $a0, R29+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W8
    la $a0, R36+0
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
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R36+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L18:
P7:    # 0001-END
_PE7:
    li $a0, 7
    jal _pend
_PE1:
    li $a0, 1
    jal _pend
P2:    # 0002-LER-ARQSEQ-ENT2
    la $a0, F1
    jal _fread
    move $a0, $v0
    li $a1, 0
    la $a2, FN1
    jal _fstat
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    li $t0, 1
    beq $v0, 10, _L19
    li $t0, 0
    blt $v0, 20, _L20
    bge $v0, 30, _L20
    li $t0, 1
_L19:
_L20:
    sw $t0, W9
    lw $v0, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, W9
    beqz $t0, _L21
    la $a0, R24+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
_L21:
    lw $t0, W9
    bnez $t0, _L22
    la $a0, R5+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R49+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R30+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 42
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
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R49+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R30+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 42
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
    la $a2, R5+5
    li $a3, 30
    jal _amove
    la $a0, R5+35
    li $a1, 7
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R49+35
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R30+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 42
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
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 7
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W10
    la $a0, R30+0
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
    la $a0, R30+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W11
    la $a0, R39+0
    li $a1, 3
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
    la $a0, R39+0
    li $a1, 3
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 3
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L22:
P8:    # 0002-END
_PE8:
    li $a0, 8
    jal _pend
_PE2:
    li $a0, 2
    jal _pend
P3:    # 0003-LER-ARQSEQ-ENT3
    la $a0, F2
    jal _fread
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    li $t0, 1
    beq $v0, 10, _L23
    li $t0, 0
    blt $v0, 20, _L24
    bge $v0, 30, _L24
    li $t0, 1
_L23:
_L24:
    sw $t0, W12
    lw $v0, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, W12
    beqz $t0, _L25
    la $a0, R25+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
_L25:
    lw $t0, W12
    bnez $t0, _L26
    la $a0, R9+5
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R34+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R9+10
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R37+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R9+15
    li $a1, 3
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R42+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L26:
P9:    # 0003-END
_PE9:
    li $a0, 9
    jal _pend
_PE3:
    li $a0, 3
    jal _pend
P4:    # 0004-CADASTRAR-PEDIDOS
    la $a0, R9+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R33+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 10
    la $t1, _L27
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P10
_L27:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 11
    la $t1, _L28
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P11
_L28:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 12
    la $t1, _L29
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P12
_L29:
    la $a2, LT0
    li $a3, 1
    la $a0, R31+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L30
    li $t0, 0
_L30:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a2, LT0
    li $a3, 1
    la $a0, R32+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L31
    li $t0, 0
_L31:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    and $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R39+0
    li $a1, 3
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
    bgtz $v0, _L32
    li $t0, 0
_L32:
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
    beqz $t0, _L33
    sw $zero, _RT_DIVZ
    sw $zero, W13
    la $a0, R39+0
    li $a1, 3
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R40+0
    li $a1, 7
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    mul.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R41+0
    li $a1, 7
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 7
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 13
    la $t1, _L35
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P13
_L35:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 14
    la $t1, _L36
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P14
_L36:
    j _L34
_L33:
    la $a0, LT1
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L34:
P15:    # 0004-END
_PE15:
    li $a0, 15
    jal _pend
_PE4:
    li $a0, 4
    jal _pend
P10:    # 0005-INCLUIR-ID-CLIENTE
    la $a0, R9+5
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R34+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 16
    la $t1, _L37
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P16
_L37:
    la $a2, LT0
    li $a3, 1
    la $a0, R31+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L38
    li $t0, 0
_L38:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L39
    j _L40
_L39:
    la $a0, LT2
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 5
    la $t1, _L41
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P5
_L41:
_L40:
P17:    # 0005-END
_PE17:
    li $a0, 17
    jal _pend
_PE10:
    li $a0, 10
    jal _pend
P11:    # 0006-INCLUIR-ID-PRODUTO
    la $a0, R9+10
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R37+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 18
    la $t1, _L42
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P18
_L42:
    la $a2, LT0
    li $a3, 1
    la $a0, R32+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L43
    li $t0, 0
_L43:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L44
    j _L45
_L44:
    la $a0, LT3
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 5
    la $t1, _L46
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P5
_L46:
_L45:
P19:    # 0006-END
_PE19:
    li $a0, 19
    jal _pend
_PE11:
    li $a0, 11
    jal _pend
P12:    # 0007-INCLUIR-QUANTIDADE-PRODUTO
    la $a0, R9+15
    li $a1, 3
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R39+0
    li $a1, 3
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 3
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R39+0
    li $a1, 3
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
    beqz $v0, _L47
    li $t0, 0
_L47:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L48
    la $a0, LT4
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 5
    la $t1, _L50
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P5
_L50:
    j _L49
_L48:
_L49:
P20:    # 0007-END
_PE20:
    li $a0, 20
    jal _pend
_PE12:
    li $a0, 12
    jal _pend
P16:    # 0008-CONSULTAR-CLIENTE
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R26+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L51:
    la $a0, R26+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R36+0
    li $a1, 5
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L53
    li $t0, 0
_L53:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a2, LT0
    li $a3, 1
    la $a0, R31+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L54
    li $t0, 0
_L54:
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
    bnez $t0, _L52
    la $a0, R34+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R44+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 5
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 38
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
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    beqz $v0, _L55
    li $t0, 0
_L55:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L56
    la $t0, R44+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 5
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 38
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R35+0
    li $a1, 30
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R31+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
_L56:
    la $a0, R26+0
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
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R26+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L51
_L52:
P21:    # 0008-END
_PE21:
    li $a0, 21
    jal _pend
_PE16:
    li $a0, 16
    jal _pend
P18:    # 0009-CONSULTAR-PRODUTO
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R27+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L58:
    la $a0, R27+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R39+0
    li $a1, 3
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L60
    li $t0, 0
_L60:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a2, LT0
    li $a3, 1
    la $a0, R32+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L61
    li $t0, 0
_L61:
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
    bnez $t0, _L59
    la $a0, R37+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R49+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R27+0
    li $a1, 5
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 42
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
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    beqz $v0, _L62
    li $t0, 0
_L62:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L63
    la $t0, R49+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R27+0
    li $a1, 5
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 42
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R38+0
    li $a1, 30
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R49+35
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R27+0
    li $a1, 5
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 42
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
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R40+0
    li $a1, 7
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 7
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R32+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
_L63:
    la $a0, R27+0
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
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R27+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L58
_L59:
P22:    # 0009-END
_PE22:
    li $a0, 22
    jal _pend
_PE18:
    li $a0, 18
    jal _pend
P13:    # 0010-OBTER-ULTIMO-CODIGO
    la $t0, R33+0
    sw $t0, _RT_ARGS+0
    li $a0, 1
    jal PG1    # CALL PROG042B
    la $a0, R0+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R43+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 1
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R43+0
    li $a1, 4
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
    bnez $v0, _L65
    li $t0, 0
_L65:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L66
    la $a0, LT5
    li $v0, 4
    syscall
    la $a0, R43+0
    li $a1, 4
    li $a2, 1
    li $a3, 0
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
_L66:
P23:    # 0010-END
_PE23:
    li $a0, 23
    jal _pend
_PE13:
    li $a0, 13
    jal _pend
P14:    # 0011-GRAVAR-ARQUIVO
    la $a0, F3
    li $a1, 4
    jal _fopen
    sw $v0, W14
    lw $a0, W14
    li $a1, 0
    la $a2, FN3
    jal _fstat
    la $a0, R34+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R14+5
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R14+10
    li $a1, 30
    la $a2, R35+0
    li $a3, 30
    jal _amove
    la $a0, R33+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R14+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R37+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R14+40
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R14+45
    li $a1, 30
    la $a2, R38+0
    li $a3, 30
    jal _amove
    la $a0, R39+0
    li $a1, 3
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R14+75
    li $a1, 3
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 3
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R40+0
    li $a1, 7
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R14+78
    li $a1, 7
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 7
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R41+0
    li $a1, 7
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R14+85
    li $a1, 7
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 7
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W15
    la $a0, R28+0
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
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R28+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, F3
    li $a1, 92
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN3
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L68
    li $t0, 0
    blt $v0, 20, _L69
    bge $v0, 30, _L69
    li $t0, 1
_L68:
_L69:
    sw $t0, W16
    la $a0, F3
    jal _fclose
    sw $v0, W17
    lw $a0, W17
    li $a1, 0
    la $a2, FN3
    jal _fstat
P24:    # 0011-END
_PE24:
    li $a0, 24
    jal _pend
_PE14:
    li $a0, 14
    jal _pend
P5:    # 9999-FINALIZAR
    la $a0, LT6
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
P25:    # 9999-END
_PE25:
    li $a0, 25
    jal _pend
_PE5:
    li $a0, 5
    jal _pend
    li $v0, 10
    syscall

# ===== subprogram PROG042B =====
PG1:
    sw $ra, W18
    lw $t0, _RT_PSP
    sw $t0, W19
    lw $t0, _RT_ARGS+0
    sw $t0, LP80
P26:    # 0000-PROCESSAR
    la $a0, F4
    li $a1, 1
    jal _fopen
    sw $v0, W20
    lw $a0, W20
    li $a1, 0
    la $a2, FN4
    jal _fstat
_L70:
    la $a2, LT0
    li $a3, 1
    la $a0, R64+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L72
    li $t0, 0
_L72:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L71
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 27
    la $t1, _L73
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P27
_L73:
    j _L70
_L71:
    la $a0, F4
    jal _fclose
    sw $v0, W21
    lw $a0, W21
    li $a1, 0
    la $a2, FN4
    jal _fstat
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 28
    la $t1, _L74
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P28
_L74:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 29
    la $t1, _L75
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P29
_L75:
P30:    # 0000-END
_PE30:
    li $a0, 30
    jal _pend
_PE26:
    li $a0, 26
    jal _pend
P27:    # 0001-LER-ARQSEQ
    la $a0, F4
    jal _fread
    move $a0, $v0
    li $a1, 0
    la $a2, FN4
    jal _fstat
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    li $t0, 1
    beq $v0, 10, _L76
    li $t0, 0
    blt $v0, 20, _L77
    bge $v0, 30, _L77
    li $t0, 1
_L76:
_L77:
    sw $t0, W22
    lw $v0, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, W22
    beqz $t0, _L78
    la $a0, R64+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
_L78:
    la $a2, LT7
    li $a3, 1
    la $a0, R64+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L79
    li $t0, 0
_L79:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L80
    la $a0, R55+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R69+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R79+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 92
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
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R55+5
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R69+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R79+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 92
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
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R69+10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R79+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 92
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
    la $a2, R55+10
    li $a3, 30
    jal _amove
    la $a0, R55+40
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R69+40
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R79+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 92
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
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R69+45
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R79+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 92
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
    la $a2, R55+45
    li $a3, 30
    jal _amove
    la $a0, R55+78
    li $a1, 7
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R69+78
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R79+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 92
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
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 7
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R55+85
    li $a1, 7
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R69+85
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R79+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 92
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
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 7
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W23
    la $a0, R79+0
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
    la $a0, R79+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W24
    la $a0, R65+0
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
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R65+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L80:
P31:    # 0001-END
_PE31:
    li $a0, 31
    jal _pend
_PE27:
    li $a0, 27
    jal _pend
P28:    # 0002-CLASS-REG-CODIGO
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R66+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L82:
    la $a0, R66+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R65+0
    li $a1, 5
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L84
    li $t0, 0
_L84:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L83
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R67+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L85:
    la $a0, R67+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R65+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R66+0
    li $a1, 5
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
    bgtz $v0, _L87
    li $t0, 0
_L87:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L86
    la $t0, R69+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R67+0
    li $a1, 5
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 92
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
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R69+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R67+0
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
    add.d $f0, $f12, $f14
    mov.d $f12, $f0
    jal _dtrunc
    cvt.w.d $f0, $f0
    mfc1 $v0, $f0
    addiu $v0, $v0, -1
    li $t1, 92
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
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L88
    li $t0, 0
_L88:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L89
    la $t0, R69+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R67+0
    li $a1, 5
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 92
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
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R68+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R69+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R67+0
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
    add.d $f0, $f12, $f14
    mov.d $f12, $f0
    jal _dtrunc
    cvt.w.d $f0, $f0
    mfc1 $v0, $f0
    addiu $v0, $v0, -1
    li $t1, 92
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
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R69+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R67+0
    li $a1, 5
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 92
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
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R68+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R69+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R67+0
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
    add.d $f0, $f12, $f14
    mov.d $f12, $f0
    jal _dtrunc
    cvt.w.d $f0, $f0
    mfc1 $v0, $f0
    addiu $v0, $v0, -1
    li $t1, 92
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
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L89:
    la $a0, R67+0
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
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R67+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L85
_L86:
    la $t0, R69+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R66+0
    li $a1, 5
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 92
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
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP80
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 5
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W25
    lw $t0, LP80
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 5
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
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
    lw $t0, LP80
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 5
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R66+0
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
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R66+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L82
_L83:
P32:    # 0002-END
_PE32:
    li $a0, 32
    jal _pend
_PE28:
    li $a0, 28
    jal _pend
P29:    # 9999-FINALIZAR
    la $a0, LT6
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t0, W19
    sw $t0, _RT_PSP
    lw $ra, W18
    jr $ra
P33:    # 9999-END
_PE33:
    li $a0, 33
    jal _pend
_PE29:
    li $a0, 29
    jal _pend
    lw $t0, W19
    sw $t0, _RT_PSP
    lw $ra, W18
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
