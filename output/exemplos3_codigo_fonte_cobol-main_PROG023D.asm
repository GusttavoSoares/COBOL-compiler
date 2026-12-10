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
K1: .double 50
K2: .double 2
K3: .double 3
K4: .double 4
K5: .double 5
K6: .double 9
K7: .double 0
K8: .double 100
K9: .double 6
K10: .double 7
K11: .double 8
K12: .double 10
K13: .double 11
K14: .double 12
K15: .double 13
K16: .double 18
K17: .double 19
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
R1:    # FD-ARQ-ENT
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
R7:    # FD-ARQ-SAI
    .byte 32:28
    .byte 48:5
    .byte 32:22
    .byte 48:5
    .ascii " "
    .byte 48:5
    .ascii " "
    .byte 48:17
    .ascii " "
    .byte 48:17
R25:    # WRK-FIM-ARQ
    .ascii "N"
R26:    # WRK-IND1
    .ascii "00"
R27:    # WRK-IND2
    .ascii "00"
R28:    # WRK-QTDE-REG
    .ascii "00"
R29:    # WRK-ENCONTROU
    .ascii "N"
R30:    # WRK-EXCLUIR
    .ascii "N"
R31:    # WRK-COD-PRODUTO
    .byte 48:5
R32:    # WRK-NOME-PRODUTO
    .byte 32:20
R33:    # WRK-QTDE-PRODUTO
    .byte 48:5
R34:    # WRK-VALOR-PRODUTO
    .byte 48:17
R35:    # WRK-PROD-STATUS
    .ascii " "
R36:    # WRK-RETURN-CODE
    .byte 48:4
R37:    # WRK-VAL-CODIGO
    .ascii "N"
R38:    # WRK-VAL-NOME
    .ascii "N"
R39:    # WRK-VAL-QTDE
    .ascii "N"
R40:    # WRK-VAL-VALOR
    .ascii "N"
R41:    # WRK-OPCAO
    .ascii "0"
R42:    # WRK-MASC-DATA
    .ascii "00/00/"
    .byte 48:4
R48:    # WRK-MASC-TIME
    .ascii "00:00"
R52:    # TAB-ENT-LINHA
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
    .byte 48:5
    .byte 32:20
    .byte 48:22
    .ascii " "
R59:    # COD001A-REGISTRO
    .byte 48:10
    .byte 32:40
    .byte 48:11
    .byte 32:20
R75:    # WRK-DIAS-ANO-YYYYDDD
    .byte 48:7
.align 2
LP78: .word 0    # LINKAGE COD001A-REGISTRO
.align 2
LP94: .word 0    # LINKAGE COD001A-REGISTRO
FN0: .asciiz "ARQUIVO-ENT"
FP0: .asciiz "ESTOQUE.dat"
.align 2
FB0: .space 512
F0: .word -1, 0, 0, 0, 0, FB0, FP0, R1, 48
FN1: .asciiz "ARQUIVO-SAI"
FP1: .asciiz "ARQLOG1.dat"
.align 2
FB1: .space 512
F1: .word -1, 0, 0, 0, 0, FB1, FP1, R7, 102
LT0:
    .ascii "S"
    .byte 0
LT1:
    .ascii "N"
    .byte 0
LT2:
    .ascii "TABELA CHEIA! - MAXIMO 50 REGISTROS"
    .byte 0
LT3:
    .ascii " FOI ATINGIDO A QUANTIDADE MAXIMA DE REGISTROS"
    .byte 0
LT4:
    .ascii "*"
    .byte 61:42
    .ascii "*"
    .byte 0
LT5:
    .ascii "*="
    .byte 32:10
    .ascii "CONTROLE DE ESTOQUE"
    .byte 32:11
    .ascii "=*"
    .byte 0
LT6:
    .ascii "* 1 - CADASTRAR PRODUTO"
    .byte 32:20
    .ascii "*"
    .byte 0
LT7:
    .ascii "* 2 - ENTRADA DE PRODUTO"
    .byte 32:19
    .ascii "*"
    .byte 0
LT8:
    .ascii "* 3 - SAIDA DE PRODUTO"
    .byte 32:21
    .ascii "*"
    .byte 0
LT9:
    .ascii "* 4 - LISTAR PRODUTO"
    .byte 32:23
    .ascii "*"
    .byte 0
LT10:
    .ascii "* 5 - EXCLUIR PRODUTO"
    .byte 32:22
    .ascii "*"
    .byte 0
LT11:
    .ascii "* 9 - SAIR"
    .byte 32:33
    .ascii "*"
    .byte 0
LT12:
    .ascii "FAVOR INFORMAR A OP"
    .byte -61
    .byte -121
    .byte -61
    .byte -125
    .ascii "O DESEJADA: "
    .byte 0
LT13:
    .ascii "OP"
    .byte -61
    .byte -121
    .byte -61
    .byte -125
    .ascii "O INV"
    .byte -61
    .byte -127
    .ascii "LIDA!"
    .byte 0
LT14:
    .ascii "*"
    .byte 61:10
    .ascii " CADASTRAR PRODUTO "
    .byte 61:13
    .ascii "*"
    .byte 0
LT15:
    .ascii "* CODIGO: "
    .byte 0
LT16:
    .ascii "CODIGO DO PRODUTO NAO PODE SER ZERADO"
    .byte 0
LT17:
    .ascii "CODIGO DO PRODUTO JA CADASTRADO"
    .byte 0
LT18:
    .ascii "* NOME:   "
    .byte 0
LT19:
    .ascii " "
    .byte 0
LT20:
    .ascii "NOME DO PRODUTO NAO PODE SER EM BRANCO"
    .byte 0
LT21:
    .ascii "* QTDE.:  "
    .byte 0
LT22:
    .ascii "QUANTIDADE DE PRODUTO NAO PODE SER ZERADO"
    .byte 0
LT23:
    .ascii "ESTOQUE INSUFICIENTE"
    .byte 0
LT24:
    .ascii "* VALOR:   "
    .byte 0
LT25:
    .ascii "VALOR DO PRODUTO NAO PODE SER ZERADO"
    .byte 0
LT26:
    .ascii "*"
    .byte 61:10
    .ascii " ENTRADA DE PRODUTO "
    .byte 61:13
    .ascii "*"
    .byte 0
LT27:
    .ascii "* "
    .byte 0
LT28:
    .ascii " | "
    .byte 0
LT29:
    .byte 32:5
    .ascii "*"
    .byte 0
LT30:
    .ascii "DESEJA ATIVAR O PRODUTO? (S/N)"
    .byte 0
LT31:
    .ascii "NAO E PERMITIDO ENTRADA DE PRODUTO INATIVO"
    .byte 0
LT32:
    .ascii "PRODUTO NAO CADASTRADO"
    .byte 0
LT33:
    .ascii "*"
    .byte 61:10
    .ascii "  SAIDA DE PRODUTO  "
    .byte 61:13
    .ascii "*"
    .byte 0
LT34:
    .ascii "PRODUTO INATIVO"
    .byte 0
LT35:
    .ascii "*"
    .byte 61:10
    .ascii " LISTA DE PRODUTOS "
    .byte 61:13
    .ascii "*"
    .byte 0
LT36:
    .ascii "* CODIGO| NOME"
    .byte 32:17
    .ascii "| QTDE."
    .byte 32:5
    .ascii "*"
    .byte 0
LT37:
    .ascii "*"
    .byte 45:42
    .ascii "*"
    .byte 0
LT38:
    .ascii "*"
    .byte 61:11
    .ascii " EXCLUIR PRODUTOS "
    .byte 61:13
    .ascii "*"
    .byte 0
LT39:
    .ascii "PRODUTO JA ESTA INATIVO"
    .byte 0
LT40:
    .ascii "DESEJA EXCLUIR O CADASTRO DO PRODUTO? (S/N)"
    .byte 0
LT41:
    .ascii "CONFIRMA EXCLUSAO DO PRODUTO? (S/N)"
    .byte 0
LT42:
    .ascii "|"
    .byte 0
LT43:
    .ascii "CADASTRAR"
    .byte 0
LT44:
    .ascii "ENTRADA"
    .byte 0
LT45:
    .ascii "SAIDA"
    .byte 0
LT46:
    .ascii "EXCLUIR"
    .byte 0
LT47:
    .ascii "ERRO NA CHAMADA PROGDATA. RETURN-CODE: "
    .byte 0
LT48:
    .ascii "FIM DE PROGRAMA"
    .byte 0
LT49:
    .ascii "JANEIRO"
    .byte 0
LT50:
    .ascii "FEVEREIRO"
    .byte 0
LT51:
    .ascii "MARCO"
    .byte 0
LT52:
    .ascii "ABRIL"
    .byte 0
LT53:
    .ascii "MAIO"
    .byte 0
LT54:
    .ascii "JUNHO"
    .byte 0
LT55:
    .ascii "JULHO"
    .byte 0
LT56:
    .ascii "AGOSTO"
    .byte 0
LT57:
    .ascii "SETEMBRO"
    .byte 0
LT58:
    .ascii "OUTUBRO"
    .byte 0
LT59:
    .ascii "NOVEMBRO"
    .byte 0
LT60:
    .ascii "DEZEMBRO"
    .byte 0
LT61:
    .ascii "INVALIDO"
    .byte 0
LT62:
    .ascii "SEGUNDA-FEIRA"
    .byte 0
LT63:
    .ascii "TERCA-FEIRA"
    .byte 0
LT64:
    .ascii "QUARTA-FEIRA"
    .byte 0
LT65:
    .ascii "QUINTA-FEIRA"
    .byte 0
LT66:
    .ascii "SEXTA-FEIRA"
    .byte 0
LT67:
    .ascii "SABADO"
    .byte 0
LT68:
    .ascii "DOMINGO"
    .byte 0
LT69:
    .ascii "BOM DIA! "
    .byte 0
LT70:
    .ascii "BOA TARDE! "
    .byte 0
LT71:
    .ascii "BOA NOITE! "
    .byte 0
LT72:
    .ascii "MADRUGADA! "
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
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 5
    la $t1, _L5
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P5
_L5:
P6:    # 0000-END
_PE6:
    li $a0, 6
    jal _pend
_PE0:
    li $a0, 0
    jal _pend
P7:    # 0001-LER-ARQUIVO-ENT
    la $a0, F0
    jal _fread
    move $a0, $v0
    li $a1, 0
    la $a2, FN0
    jal _fstat
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    li $t0, 1
    beq $v0, 10, _L6
    li $t0, 0
    blt $v0, 20, _L7
    bge $v0, 30, _L7
    li $t0, 1
_L6:
_L7:
    sw $t0, W0
    lw $v0, 0($sp)
    addiu $sp, $sp, 4
    bnez $v0, _L8
    la $a0, R1+0
    li $a1, 48
    la $a2, R1+0
    li $a3, 48
    jal _amove
_L8:
    lw $t0, W0
    beqz $t0, _L9
    la $a0, R25+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
_L9:
P8:    # 0001-END
_PE8:
    li $a0, 8
    jal _pend
_PE7:
    li $a0, 7
    jal _pend
P2:    # 0011-CARREGAR-TABELA-INT
    la $a0, F0
    li $a1, 1
    jal _fopen
    sw $v0, W1
    la $a0, F1
    li $a1, 4
    jal _fopen
    sw $v0, W1
    lw $a0, W1
    li $a1, 0
    la $a2, FN1
    jal _fstat
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R26+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L10:
    la $a2, LT0
    li $a3, 1
    la $a0, R25+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L12
    li $t0, 0
_L12:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L11
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 7
    la $t1, _L13
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P7
_L13:
    la $a2, LT1
    li $a3, 1
    la $a0, R25+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L14
    li $t0, 0
_L14:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L15
    la $a0, R1+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R52+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $t0, R52+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $a2, R1+5
    li $a3, 20
    jal _amove
    la $a0, R1+25
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $a0, R1+30
    li $a1, 17
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 17
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, R1+47
    li $a3, 1
    jal _amove
    sw $zero, _RT_DIVZ
    sw $zero, W2
    la $a0, R28+0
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
_L15:
    la $a0, R26+0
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
    la $a0, R26+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L10
_L11:
    la $a0, R28+0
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
    la $a0, F0
    jal _fclose
    sw $v0, W3
    lw $a0, W3
    li $a1, 0
    la $a2, FN0
    jal _fstat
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
    j _L19
_L18:
    la $a0, F0
    jal _fclose
    sw $v0, W4
    lw $a0, W4
    li $a1, 0
    la $a2, FN0
    jal _fstat
_L19:
    la $a0, R26+0
    li $a1, 2
    li $a2, 48
    jal _afill
P9:    # 0011-END
_PE9:
    li $a0, 9
    jal _pend
_PE2:
    li $a0, 2
    jal _pend
P3:    # 0002-TELA-MENU
    la $a0, R37+0
    li $a1, 1
    la $a2, LT1
    li $a3, 1
    jal _amove
    la $a0, R38+0
    li $a1, 1
    la $a2, LT1
    li $a3, 1
    jal _amove
    la $a0, R39+0
    li $a1, 1
    la $a2, LT1
    li $a3, 1
    jal _amove
    la $a0, R40+0
    li $a1, 1
    la $a2, LT1
    li $a3, 1
    jal _amove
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
    la $a0, LT4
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
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT8
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT9
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT10
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT11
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
    la $a0, LT12
    li $v0, 4
    syscall
    jal _accept
    li $t0, 1
    ble $v1, $t0, _L21
    move $v1, $t0
_L21:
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
    la $a0, R41+0
    li $a1, 1
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 1
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R41+0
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
    li $a0, 0
    jal _dcmp
    beqz $v0, _L23
    j _L24
_L23:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 10
    la $t1, _L25
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P10
_L25:
    j _L22
_L24:
    la $a0, R41+0
    li $a1, 1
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
    beqz $v0, _L26
    j _L27
_L26:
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
    j _L22
_L27:
    la $a0, R41+0
    li $a1, 1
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
    beqz $v0, _L29
    j _L30
_L29:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 12
    la $t1, _L31
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P12
_L31:
    j _L22
_L30:
    la $a0, R41+0
    li $a1, 1
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K4
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L32
    j _L33
_L32:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 13
    la $t1, _L34
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P13
_L34:
    j _L22
_L33:
    la $a0, R41+0
    li $a1, 1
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
    beqz $v0, _L35
    j _L36
_L35:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 14
    la $t1, _L37
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P14
_L37:
    j _L22
_L36:
    la $a0, R41+0
    li $a1, 1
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
    beqz $v0, _L38
    j _L39
_L38:
    j _L22
_L39:
    j _L40
    j _L41
_L40:
    la $a0, LT13
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j _L22
_L41:
_L22:
P15:    # 0002-END
_PE15:
    li $a0, 15
    jal _pend
_PE3:
    li $a0, 3
    jal _pend
P10:    # 0003-CADASTRAR-PROD
    la $a0, LT14
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L42:
    la $a2, LT0
    li $a3, 1
    la $a0, R37+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L44
    li $t0, 0
_L44:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L43
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 16
    la $t1, _L45
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P16
_L45:
    j _L42
_L43:
_L46:
    la $a2, LT0
    li $a3, 1
    la $a0, R38+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L48
    li $t0, 0
_L48:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L47
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 17
    la $t1, _L49
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P17
_L49:
    j _L46
_L47:
_L50:
    la $a2, LT0
    li $a3, 1
    la $a0, R39+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L52
    li $t0, 0
_L52:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L51
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 18
    la $t1, _L53
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P18
_L53:
    j _L50
_L51:
_L54:
    la $a2, LT0
    li $a3, 1
    la $a0, R40+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L56
    li $t0, 0
_L56:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L55
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 19
    la $t1, _L57
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P19
_L57:
    j _L54
_L55:
    sw $zero, _RT_DIVZ
    sw $zero, W5
    la $a0, R28+0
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
    la $a0, R31+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R52+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R28+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $t0, R52+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R28+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $a2, R32+0
    li $a3, 20
    jal _amove
    la $a0, R33+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R28+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $a0, R34+0
    li $a1, 17
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R28+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 17
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R28+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT0
    li $a3, 1
    jal _amove
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 20
    la $t1, _L58
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P20
_L58:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 3
    la $t1, _L59
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P3
_L59:
P21:    # 0003-END
_PE21:
    li $a0, 21
    jal _pend
_PE10:
    li $a0, 10
    jal _pend
P16:    # 0031-VALIDAR-PROD
    la $a0, LT15
    li $v0, 4
    syscall
    jal _accept
    li $t0, 5
    ble $v1, $t0, _L60
    move $v1, $t0
_L60:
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
    la $a0, R31+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R31+0
    li $a1, 5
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
    li $t0, 1
    beqz $v0, _L61
    li $t0, 0
_L61:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L62
    la $a0, LT16
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j _L63
_L62:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 22
    la $t1, _L64
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P22
_L64:
    la $a2, LT0
    li $a3, 1
    la $a0, R29+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L65
    li $t0, 0
_L65:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L66
    la $a0, R41+0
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
    li $a0, 0
    jal _dcmp
    li $t0, 1
    beqz $v0, _L68
    li $t0, 0
_L68:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L69
    la $a0, LT17
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R37+0
    li $a1, 1
    la $a2, LT1
    li $a3, 1
    jal _amove
    j _L70
_L69:
    la $a0, R37+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
_L70:
    j _L67
_L66:
    la $a0, R37+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
_L67:
_L63:
P23:    # 0031-END
_PE23:
    li $a0, 23
    jal _pend
_PE16:
    li $a0, 16
    jal _pend
P17:    # 0032-VALIDAR-NOME
    la $a0, LT18
    li $v0, 4
    syscall
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R32+0
    li $a1, 20
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R32+0
    li $a1, 20
    la $a2, LT19
    li $a3, 1
    jal _acmpp
    li $t0, 1
    beqz $v0, _L71
    li $t0, 0
_L71:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L72
    la $a0, LT20
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j _L73
_L72:
    la $a0, R38+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
_L73:
P24:    # 0032-END
_PE24:
    li $a0, 24
    jal _pend
_PE17:
    li $a0, 17
    jal _pend
P18:    # 0033-VALIDAR-QTDE
    la $a0, LT21
    li $v0, 4
    syscall
    jal _accept
    li $t0, 5
    ble $v1, $t0, _L74
    move $v1, $t0
_L74:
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
    la $a0, R33+0
    li $a1, 5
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
    li $t0, 1
    beqz $v0, _L75
    li $t0, 0
_L75:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L76
    la $a0, LT22
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j _L77
_L76:
    la $a0, R41+0
    li $a1, 1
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
    beqz $v0, _L78
    li $t0, 0
_L78:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L79
    la $a0, R33+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    bgtz $v0, _L81
    li $t0, 0
_L81:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L82
    la $a0, LT23
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R39+0
    li $a1, 1
    la $a2, LT1
    li $a3, 1
    jal _amove
    j _L83
_L82:
    la $a0, R39+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
_L83:
    j _L80
_L79:
    la $a0, R39+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
_L80:
_L77:
P25:    # 0033-END
_PE25:
    li $a0, 25
    jal _pend
_PE18:
    li $a0, 18
    jal _pend
P19:    # 0034-VALIDAR-VALOR
    la $a0, LT24
    li $v0, 4
    syscall
    jal _accept
    li $t0, 17
    ble $v1, $t0, _L84
    move $v1, $t0
_L84:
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
    la $a0, R34+0
    li $a1, 17
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 17
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R34+0
    li $a1, 17
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K7
    l.d $f16, K8
    mul.d $f0, $f0, $f16
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    beqz $v0, _L85
    li $t0, 0
_L85:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L86
    la $a0, LT25
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j _L87
_L86:
    la $a0, R40+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
_L87:
P26:    # 0034-END
_PE26:
    li $a0, 26
    jal _pend
_PE19:
    li $a0, 19
    jal _pend
P11:    # 0004-ENTRADA-PROD
    la $a0, LT26
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L88:
    la $a2, LT0
    li $a3, 1
    la $a0, R37+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L90
    li $t0, 0
_L90:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L89
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 16
    la $t1, _L91
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P16
_L91:
    j _L88
_L89:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 22
    la $t1, _L92
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P22
_L92:
    la $a2, LT0
    li $a3, 1
    la $a0, R29+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L93
    li $t0, 0
_L93:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L94
    la $a0, LT27
    li $v0, 4
    syscall
    la $t0, R52+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    jal _aprint
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    li $a3, 2
    jal _ndisp
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _aprint
    la $a0, LT29
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a2, LT1
    li $a3, 1
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _acmp
    li $t0, 1
    beqz $v0, _L96
    li $t0, 0
_L96:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L97
    la $a0, LT30
    li $v0, 4
    syscall
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R35+0
    li $a1, 1
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a2, LT0
    li $a3, 1
    la $a0, R35+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L99
    li $t0, 0
_L99:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L100
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 27
    la $t1, _L102
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P27
_L102:
    j _L101
_L100:
    la $a0, LT31
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L101:
    j _L98
_L97:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 27
    la $t1, _L103
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P27
_L103:
_L98:
    j _L95
_L94:
    la $a0, LT32
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L95:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 3
    la $t1, _L104
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P3
_L104:
P28:    # 0004-END
_PE28:
    li $a0, 28
    jal _pend
_PE11:
    li $a0, 11
    jal _pend
P22:    # 0041-CONSULTAR-PROD
    la $a0, R29+0
    li $a1, 1
    la $a2, LT1
    li $a3, 1
    jal _amove
    la $a0, R26+0
    li $a1, 2
    li $a2, 48
    jal _afill
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R26+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L105:
    la $a0, R26+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R28+0
    li $a1, 2
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L107
    li $t0, 0
_L107:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a2, LT0
    li $a3, 1
    la $a0, R29+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L108
    li $t0, 0
_L108:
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
    bnez $t0, _L106
    la $a0, R31+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R52+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    beqz $v0, _L109
    li $t0, 0
_L109:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L110
    la $a0, R29+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
    sw $zero, _RT_DIVZ
    sw $zero, W6
    la $a0, R26+0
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
    sub.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R26+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L111
_L110:
_L111:
    la $a0, R26+0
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
    la $a0, R26+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L105
_L106:
P29:    # 0041-END
_PE29:
    li $a0, 29
    jal _pend
_PE22:
    li $a0, 22
    jal _pend
P27:    # 0042-ENTRADA-PROD
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $a0, R7+55
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+67
    li $a1, 17
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 17
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
_L112:
    la $a2, LT0
    li $a3, 1
    la $a0, R39+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L114
    li $t0, 0
_L114:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L113
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 18
    la $t1, _L115
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P18
_L115:
    j _L112
_L113:
    sw $zero, _RT_DIVZ
    sw $zero, W7
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $a0, R33+0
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
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $a0, R7+61
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L116:
    la $a2, LT0
    li $a3, 1
    la $a0, R40+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L118
    li $t0, 0
_L118:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L117
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 19
    la $t1, _L119
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P19
_L119:
    j _L116
_L117:
    la $a0, R34+0
    li $a1, 17
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 17
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R34+0
    li $a1, 17
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+85
    li $a1, 17
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 17
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT0
    li $a3, 1
    jal _amove
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 20
    la $t1, _L120
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P20
_L120:
P30:    # 0042-END
_PE30:
    li $a0, 30
    jal _pend
_PE27:
    li $a0, 27
    jal _pend
P12:    # 0005-SAIDA-PROD
    la $a0, LT33
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L121:
    la $a2, LT0
    li $a3, 1
    la $a0, R37+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L123
    li $t0, 0
_L123:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L122
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 16
    la $t1, _L124
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P16
_L124:
    j _L121
_L122:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 22
    la $t1, _L125
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P22
_L125:
    la $a2, LT0
    li $a3, 1
    la $a0, R29+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L126
    li $t0, 0
_L126:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L127
    la $a0, LT27
    li $v0, 4
    syscall
    la $t0, R52+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    jal _aprint
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    li $a3, 2
    jal _ndisp
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _aprint
    la $a0, LT29
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a2, LT0
    li $a3, 1
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _acmp
    li $t0, 1
    beqz $v0, _L129
    li $t0, 0
_L129:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L130
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $a0, R7+55
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+85
    li $a1, 17
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 17
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
_L132:
    la $a2, LT0
    li $a3, 1
    la $a0, R39+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L134
    li $t0, 0
_L134:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L133
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 18
    la $t1, _L135
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P18
_L135:
    j _L132
_L133:
    sw $zero, _RT_DIVZ
    sw $zero, W8
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $a0, R33+0
    li $a1, 5
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    sub.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $a0, R7+61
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
    li $t0, 20
    la $t1, _L136
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P20
_L136:
    j _L131
_L130:
    la $a0, LT34
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L131:
    j _L128
_L127:
    la $a0, LT32
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L128:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 3
    la $t1, _L137
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P3
_L137:
P31:    # 0005-END
_PE31:
    li $a0, 31
    jal _pend
_PE12:
    li $a0, 12
    jal _pend
P13:    # 0006-LISTAR-PROD
    la $a0, LT35
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT36
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT37
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R26+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L138:
    la $a0, R26+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R28+0
    li $a1, 2
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L140
    li $t0, 0
_L140:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L139
    la $a0, LT27
    li $v0, 4
    syscall
    la $t0, R52+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    jal _aprint
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    li $a3, 2
    jal _ndisp
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _aprint
    la $a0, LT29
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R26+0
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
    la $a0, R26+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L138
_L139:
    la $a0, LT4
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 3
    la $t1, _L141
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P3
_L141:
P32:    # 0006-END
_PE32:
    li $a0, 32
    jal _pend
_PE13:
    li $a0, 13
    jal _pend
P4:    # 0007-GRAVAR-ARQUIVO
    la $a0, F0
    li $a1, 2
    jal _fopen
    sw $v0, W9
    lw $a0, W9
    li $a1, 0
    la $a2, FN0
    jal _fstat
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R26+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L142:
    la $a0, R26+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R28+0
    li $a1, 2
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L144
    li $t0, 0
_L144:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L143
    la $t0, R52+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $a0, R1+0
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R52+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R1+5
    li $a1, 20
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $a0, R1+25
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R1+30
    li $a1, 17
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 17
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R1+47
    li $a1, 1
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, F0
    li $a1, 48
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN0
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L145
    li $t0, 0
    blt $v0, 20, _L146
    bge $v0, 30, _L146
    li $t0, 1
_L145:
_L146:
    sw $t0, W10
    la $a0, R26+0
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
    la $a0, R26+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L142
_L143:
    la $a0, F0
    jal _fclose
    sw $v0, W11
    lw $a0, W11
    li $a1, 0
    la $a2, FN0
    jal _fstat
P33:    # 0007-END
_PE33:
    li $a0, 33
    jal _pend
_PE4:
    li $a0, 4
    jal _pend
P14:    # 0008-EXCLUIR-PROD
    la $a0, LT38
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT36
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT37
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L147:
    la $a2, LT0
    li $a3, 1
    la $a0, R37+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L149
    li $t0, 0
_L149:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L148
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 16
    la $t1, _L150
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P16
_L150:
    j _L147
_L148:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 22
    la $t1, _L151
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P22
_L151:
    la $a2, LT0
    li $a3, 1
    la $a0, R29+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L152
    li $t0, 0
_L152:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L153
    la $a0, LT27
    li $v0, 4
    syscall
    la $t0, R52+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    jal _aprint
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    li $a3, 2
    jal _ndisp
    la $a0, LT28
    li $v0, 4
    syscall
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _aprint
    la $a0, LT29
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a2, LT1
    li $a3, 1
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _acmp
    li $t0, 1
    beqz $v0, _L155
    li $t0, 0
_L155:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L156
    la $a0, LT39
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT40
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R30+0
    li $a1, 1
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a2, LT0
    li $a3, 1
    la $a0, R30+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L158
    li $t0, 0
_L158:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L159
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 34
    la $t1, _L161
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P34
_L161:
    j _L160
_L159:
_L160:
    j _L157
_L156:
    la $a0, LT41
    li $v0, 4
    syscall
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R30+0
    li $a1, 1
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a2, LT0
    li $a3, 1
    la $a0, R30+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L162
    li $t0, 0
_L162:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L163
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $a0, R7+55
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+67
    li $a1, 17
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 17
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 20
    la $t1, _L165
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P20
_L165:
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT1
    li $a3, 1
    jal _amove
    j _L164
_L163:
_L164:
_L157:
    j _L154
_L153:
    la $a0, LT32
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L154:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 3
    la $t1, _L166
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P3
_L166:
P35:    # 0008-END
_PE35:
    li $a0, 35
    jal _pend
_PE14:
    li $a0, 14
    jal _pend
P34:    # 0081-EXCLUIR-PROD
    la $a0, R29+0
    li $a1, 1
    la $a2, LT1
    li $a3, 1
    jal _amove
    la $a0, R26+0
    li $a1, 2
    li $a2, 48
    jal _afill
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R26+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L167:
    la $a0, R26+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R28+0
    li $a1, 2
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L169
    li $t0, 0
_L169:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L168
    la $a0, R31+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R52+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    beqz $v0, _L170
    li $t0, 0
_L170:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L171
    la $a0, R29+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
    sw $zero, _RT_DIVZ
    sw $zero, W12
    la $a0, R28+0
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
    sub.d $f0, $f12, $f14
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
    la $t0, R52+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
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
    li $t1, 48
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
    la $t0, R52+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $t0, R52+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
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
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R52+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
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
    li $t1, 48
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
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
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
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 17
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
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
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    j _L172
_L171:
    la $a2, LT0
    li $a3, 1
    la $a0, R29+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L173
    li $t0, 0
_L173:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L174
    la $t0, R52+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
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
    li $t1, 48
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
    la $t0, R52+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $t0, R52+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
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
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R52+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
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
    li $t1, 48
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
    la $t0, R52+25
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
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
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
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
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R52+30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 17
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 17
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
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
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R52+47
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 1
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
_L174:
_L172:
    la $a0, R26+0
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
    la $a0, R26+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L167
_L168:
P36:    # 0081-END
_PE36:
    li $a0, 36
    jal _pend
_PE34:
    li $a0, 34
    jal _pend
P20:    # 0009-GRAVAR-LOG
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 37
    la $t1, _L176
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P37
_L176:
    la $a0, R7+10
    li $a1, 1
    la $a2, LT42
    li $a3, 1
    jal _amove
    la $a0, R7+16
    li $a1, 1
    la $a2, LT42
    li $a3, 1
    jal _amove
    la $a0, R7+27
    li $a1, 1
    la $a2, LT42
    li $a3, 1
    jal _amove
    la $a0, R7+33
    li $a1, 1
    la $a2, LT42
    li $a3, 1
    jal _amove
    la $a0, R7+54
    li $a1, 1
    la $a2, LT42
    li $a3, 1
    jal _amove
    la $a0, R7+60
    li $a1, 1
    la $a2, LT42
    li $a3, 1
    jal _amove
    la $a0, R7+66
    li $a1, 1
    la $a2, LT42
    li $a3, 1
    jal _amove
    la $a0, R7+84
    li $a1, 1
    la $a2, LT42
    li $a3, 1
    jal _amove
    la $a0, R7+0
    li $a1, 10
    la $a2, R42+0
    li $a3, 10
    jal _amove
    la $a0, R7+11
    li $a1, 5
    la $a2, R48+0
    li $a3, 5
    jal _amove
    la $a0, R41+0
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
    li $a0, 0
    jal _dcmp
    li $t0, 1
    beqz $v0, _L177
    li $t0, 0
_L177:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L178
    la $a0, R7+17
    li $a1, 10
    la $a2, LT43
    li $a3, 9
    jal _amove
    la $a0, R31+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+28
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R7+34
    li $a1, 20
    la $a2, R32+0
    li $a3, 20
    jal _amove
    la $a0, R7+55
    li $a1, 5
    li $a2, 48
    jal _afill
    la $a0, R33+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+61
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R7+67
    li $a1, 17
    li $a2, 48
    jal _afill
    la $a0, R34+0
    li $a1, 17
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+85
    li $a1, 17
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 17
    li $a2, 0
    li $a3, 515
    jal _nmove
    sw $zero, _RT_DIVZ
_L178:
    la $a0, R41+0
    li $a1, 1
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
    beqz $v0, _L180
    li $t0, 0
_L180:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L181
    la $a0, R7+17
    li $a1, 10
    la $a2, LT44
    li $a3, 7
    jal _amove
    la $a0, R31+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+28
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R52+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R7+34
    li $a1, 20
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
_L181:
    la $a0, R41+0
    li $a1, 1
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
    beqz $v0, _L183
    li $t0, 0
_L183:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L184
    la $a0, R7+17
    li $a1, 10
    la $a2, LT45
    li $a3, 5
    jal _amove
    la $a0, R31+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+28
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R52+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R7+34
    li $a1, 20
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R7+67
    li $a1, 17
    li $a2, 48
    jal _afill
_L184:
    la $a0, R41+0
    li $a1, 1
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
    li $t0, 1
    beqz $v0, _L186
    li $t0, 0
_L186:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L187
    la $a0, R7+17
    li $a1, 10
    la $a2, LT46
    li $a3, 7
    jal _amove
    la $a0, R31+0
    li $a1, 5
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+28
    li $a1, 5
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 5
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R52+5
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R26+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 48
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R7+34
    li $a1, 20
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R7+61
    li $a1, 5
    li $a2, 48
    jal _afill
    la $a0, R7+85
    li $a1, 17
    li $a2, 48
    jal _afill
_L187:
    la $a0, F1
    li $a1, 102
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN1
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L189
    li $t0, 0
    blt $v0, 20, _L190
    bge $v0, 30, _L190
    li $t0, 1
_L189:
_L190:
    sw $t0, W13
P38:    # 0009-END
_PE38:
    li $a0, 38
    jal _pend
_PE20:
    li $a0, 20
    jal _pend
P1:    # 0100-OBTER-DATA
    la $t0, R59+0
    sw $t0, _RT_ARGS+0
    li $a0, 1
    jal PG1    # CALL PROGDATA
    la $a0, R0+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R36+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 1
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R36+0
    li $a1, 4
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
    li $t0, 1
    bnez $v0, _L191
    li $t0, 0
_L191:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L192
    la $a0, LT47
    li $v0, 4
    syscall
    la $a0, R36+0
    li $a1, 4
    li $a2, 1
    li $a3, 0
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
_L192:
    la $a0, R59+0
    li $a1, 4
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R42+6
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R59+4
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R42+3
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R59+6
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R42+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
P39:    # 0100-END
_PE39:
    li $a0, 39
    jal _pend
_PE1:
    li $a0, 1
    jal _pend
P37:    # 0200-OBTER-TIME
    la $t0, R59+0
    sw $t0, _RT_ARGS+0
    li $a0, 1
    jal PG2    # CALL PROGTIME
    la $a0, R59+53
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R48+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R59+55
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R48+3
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
P40:    # 0200-END
_PE40:
    li $a0, 40
    jal _pend
_PE37:
    li $a0, 37
    jal _pend
P5:    # 9999-FINALIZAR
    la $a0, F1
    jal _fclose
    sw $v0, W14
    lw $a0, W14
    li $a1, 0
    la $a2, FN1
    jal _fstat
    la $a0, LT48
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
P41:    # 9999-END
_PE41:
    li $a0, 41
    jal _pend
_PE5:
    li $a0, 5
    jal _pend
    li $v0, 10
    syscall

# ===== subprogram PROGDATA =====
PG1:
    sw $ra, W15
    lw $t0, _RT_PSP
    sw $t0, W16
    lw $t0, _RT_ARGS+0
    sw $t0, LP78
P42:    # 0000-PROCESSAR
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 43
    la $t1, _L194
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P43
_L194:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 44
    la $t1, _L195
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P44
_L195:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 45
    la $t1, _L196
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P45
_L196:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 46
    la $t1, _L197
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P46
_L197:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 47
    la $t1, _L198
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P47
_L198:
P48:    # 0000-END
_PE48:
    li $a0, 48
    jal _pend
_PE42:
    li $a0, 42
    jal _pend
P43:    # 0001-OBTER-DATA
    li $a0, 2
    jal _dtfmt
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $t0, LP78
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
    lw $t0, LP78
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
P49:    # 0001-END
_PE49:
    li $a0, 49
    jal _pend
_PE43:
    li $a0, 43
    jal _pend
P44:    # 0002-OBTER-DESC-MES
    lw $t0, LP78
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
    l.d $f0, K0
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L200
    j _L201
_L200:
    lw $t0, LP78
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT49
    li $a3, 7
    jal _amove
    j _L199
_L201:
    lw $t0, LP78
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
    l.d $f0, K2
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L202
    j _L203
_L202:
    lw $t0, LP78
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT50
    li $a3, 9
    jal _amove
    j _L199
_L203:
    lw $t0, LP78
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
    l.d $f0, K3
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L204
    j _L205
_L204:
    lw $t0, LP78
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT51
    li $a3, 5
    jal _amove
    j _L199
_L205:
    lw $t0, LP78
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
    l.d $f0, K4
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L206
    j _L207
_L206:
    lw $t0, LP78
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT52
    li $a3, 5
    jal _amove
    j _L199
_L207:
    lw $t0, LP78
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
    beqz $v0, _L208
    j _L209
_L208:
    lw $t0, LP78
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT53
    li $a3, 4
    jal _amove
    j _L199
_L209:
    lw $t0, LP78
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
    beqz $v0, _L210
    j _L211
_L210:
    lw $t0, LP78
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT54
    li $a3, 5
    jal _amove
    j _L199
_L211:
    lw $t0, LP78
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
    beqz $v0, _L212
    j _L213
_L212:
    lw $t0, LP78
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT55
    li $a3, 5
    jal _amove
    j _L199
_L213:
    lw $t0, LP78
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
    beqz $v0, _L214
    j _L215
_L214:
    lw $t0, LP78
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT56
    li $a3, 6
    jal _amove
    j _L199
_L215:
    lw $t0, LP78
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
    beqz $v0, _L216
    j _L217
_L216:
    lw $t0, LP78
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT57
    li $a3, 8
    jal _amove
    j _L199
_L217:
    lw $t0, LP78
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
    beqz $v0, _L218
    j _L219
_L218:
    lw $t0, LP78
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT58
    li $a3, 7
    jal _amove
    j _L199
_L219:
    lw $t0, LP78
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
    beqz $v0, _L220
    j _L221
_L220:
    lw $t0, LP78
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT59
    li $a3, 8
    jal _amove
    j _L199
_L221:
    lw $t0, LP78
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
    beqz $v0, _L222
    j _L223
_L222:
    lw $t0, LP78
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT60
    li $a3, 8
    jal _amove
    j _L199
_L223:
    j _L224
    j _L225
_L224:
    lw $t0, LP78
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT61
    li $a3, 8
    jal _amove
    j _L199
_L225:
_L199:
P50:    # 0002-END
_PE50:
    li $a0, 50
    jal _pend
_PE44:
    li $a0, 44
    jal _pend
P45:    # 0003-OBTER-DESC-SEM
    lw $t0, LP78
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
    l.d $f0, K0
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L227
    j _L228
_L227:
    lw $t0, LP78
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT62
    li $a3, 13
    jal _amove
    j _L226
_L228:
    lw $t0, LP78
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
    l.d $f0, K2
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L229
    j _L230
_L229:
    lw $t0, LP78
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT63
    li $a3, 11
    jal _amove
    j _L226
_L230:
    lw $t0, LP78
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
    l.d $f0, K3
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L231
    j _L232
_L231:
    lw $t0, LP78
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT64
    li $a3, 12
    jal _amove
    j _L226
_L232:
    lw $t0, LP78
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
    l.d $f0, K4
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L233
    j _L234
_L233:
    lw $t0, LP78
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT65
    li $a3, 12
    jal _amove
    j _L226
_L234:
    lw $t0, LP78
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
    beqz $v0, _L235
    j _L236
_L235:
    lw $t0, LP78
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT66
    li $a3, 11
    jal _amove
    j _L226
_L236:
    lw $t0, LP78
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
    beqz $v0, _L237
    j _L238
_L237:
    lw $t0, LP78
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT67
    li $a3, 6
    jal _amove
    j _L226
_L238:
    lw $t0, LP78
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
    beqz $v0, _L239
    j _L240
_L239:
    lw $t0, LP78
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT68
    li $a3, 7
    jal _amove
    j _L226
_L240:
    j _L241
    j _L242
_L241:
    lw $t0, LP78
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT61
    li $a3, 8
    jal _amove
    j _L226
_L242:
_L226:
P51:    # 0003-END
_PE51:
    li $a0, 51
    jal _pend
_PE45:
    li $a0, 45
    jal _pend
P46:    # 0004-OBTER-DIAS-ANO
    li $a0, 5
    jal _dtfmt
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R75+0
    li $a1, 7
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R75+4
    li $a1, 3
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP78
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
P52:    # 0004-END
_PE52:
    li $a0, 52
    jal _pend
_PE46:
    li $a0, 46
    jal _pend
P47:    # 9999-FINALIZAR
    lw $t0, W16
    sw $t0, _RT_PSP
    lw $ra, W15
    jr $ra
P53:    # 9999-END
_PE53:
    li $a0, 53
    jal _pend
_PE47:
    li $a0, 47
    jal _pend
    lw $t0, W16
    sw $t0, _RT_PSP
    lw $ra, W15
    jr $ra

# ===== subprogram PROGTIME =====
PG2:
    sw $ra, W17
    lw $t0, _RT_PSP
    sw $t0, W18
    lw $t0, _RT_ARGS+0
    sw $t0, LP94
P54:    # 0000-PROCESSAR
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 55
    la $t1, _L243
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P55
_L243:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 56
    la $t1, _L244
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P56
_L244:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 57
    la $t1, _L245
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P57
_L245:
P58:    # 0000-END
_PE58:
    li $a0, 58
    jal _pend
_PE54:
    li $a0, 54
    jal _pend
P55:    # 0001-OBTER-TIME
    li $a0, 3
    jal _dtfmt
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $t0, LP94
    addiu $t0, $t0, 53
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
P59:    # 0001-END
_PE59:
    li $a0, 59
    jal _pend
_PE55:
    li $a0, 55
    jal _pend
P56:    # 0002-OBTER-PERIODO
    lw $t0, LP94
    addiu $t0, $t0, 53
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
    li $t0, 1
    bgez $v0, _L246
    li $t0, 0
_L246:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, LP94
    addiu $t0, $t0, 53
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
    li $t0, 1
    blez $v0, _L247
    li $t0, 0
_L247:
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
    beqz $t0, _L248
    lw $t0, LP94
    addiu $t0, $t0, 61
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT69
    li $a3, 9
    jal _amove
    j _L249
_L248:
    lw $t0, LP94
    addiu $t0, $t0, 53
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
    li $t0, 1
    bgez $v0, _L250
    li $t0, 0
_L250:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, LP94
    addiu $t0, $t0, 53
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
    l.d $f0, K16
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    blez $v0, _L251
    li $t0, 0
_L251:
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
    beqz $t0, _L252
    lw $t0, LP94
    addiu $t0, $t0, 61
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT70
    li $a3, 11
    jal _amove
    j _L253
_L252:
    lw $t0, LP94
    addiu $t0, $t0, 53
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
    l.d $f0, K17
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgez $v0, _L254
    li $t0, 0
_L254:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, LP94
    addiu $t0, $t0, 53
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
    li $t0, 1
    blez $v0, _L255
    li $t0, 0
_L255:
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
    beqz $t0, _L256
    lw $t0, LP94
    addiu $t0, $t0, 61
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT71
    li $a3, 11
    jal _amove
    j _L257
_L256:
    lw $t0, LP94
    addiu $t0, $t0, 61
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT72
    li $a3, 11
    jal _amove
_L257:
_L253:
_L249:
P60:    # 0002-END
_PE60:
    li $a0, 60
    jal _pend
_PE56:
    li $a0, 56
    jal _pend
P57:    # 9999-FINALIZAR
    lw $t0, W18
    sw $t0, _RT_PSP
    lw $ra, W17
    jr $ra
P61:    # 9999-END
_PE61:
    li $a0, 61
    jal _pend
_PE57:
    li $a0, 57
    jal _pend
    lw $t0, W18
    sw $t0, _RT_PSP
    lw $ra, W17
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
