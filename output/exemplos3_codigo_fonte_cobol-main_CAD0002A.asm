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
K0: .double 50
K1: .double 1
K2: .double 30
K3: .double 0
K4: .double 18
K5: .double 31
K6: .double 12
K7: .double 2
K8: .double 28
K9: .double 20
.align 2
W0: .word 0
W1: .word 0
W2: .word P14
W3: .word 0
W4: .word P7
W5: .word P8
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
R1:    # WRK-MAX-TAB-INT
    .ascii "50"
R2:    # WRK-IND1
    .ascii "00"
R3:    # WRK-IND2
    .ascii "00"
R4:    # WRK-CONTEM-REG
    .ascii "N"
R5:    # WRK-FIM-CAD
    .ascii "N"
R6:    # WRK-CHAR-ATUAL
    .ascii " "
R7:    # WRK-NOME-VALIDO
    .ascii "N"
R8:    # WRK-IDADE-VALIDA
    .ascii "N"
R9:    # WRK-DATA-NASC-VALIDA
    .ascii "N"
R10:    # WRK-CONTADOR
    .ascii "000"
R11:    # WRK-TAMANHO
    .ascii "00"
R12:    # WRK-DATA-NASC-AUX
    .ascii "00 00 "
    .byte 48:4
R18:    # WRK-AUXILIAR
    .ascii "00"
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:8
.align 2
LP30: .word 0    # LINKAGE COPY002A-HEADER
.align 2
LP33: .word 0    # LINKAGE COPY002A-REGISTRO
LT0:
    .ascii "S"
    .byte 0
LT1:
    .ascii "QUANTIDADE DE LIDOS REGISTROS MAIOR QUE 50"
    .byte 0
LT2:
    .ascii "N"
    .byte 0
LT3:
    .byte 61:45
    .byte 0
LT4:
    .byte 32:9
    .ascii "CADASTRO DE USU"
    .byte -61
    .byte -127
    .ascii "RIO"
    .byte 32:17
    .byte 0
LT5:
    .ascii "Digite 'FIM' no campo Nome para sair."
    .byte 0
LT6:
    .ascii "Deseja inserir mais registros?"
    .byte 0
LT7:
    .ascii "Digite o Nome ou digite 'FIM' para sair"
    .byte 0
LT8:
    .ascii "Nome"
    .byte 46:11
    .ascii ": "
    .byte 0
LT9:
    .ascii " "
    .byte 0
LT10:
    .ascii "FIM"
    .byte 0
LT11:
    .ascii "Idade"
    .byte 46:10
    .ascii ": "
    .byte 0
LT12:
    .ascii "Data nasc"
    .byte 46:6
    .ascii ": "
    .byte 0
LT13:
    .ascii "Cargo"
    .byte 46:10
    .ascii ": "
    .byte 0
LT14:
    .ascii "E-mail"
    .byte 46:9
    .ascii ": "
    .byte 0
LT15:
    .ascii "Telefone"
    .byte 46:7
    .ascii ": "
    .byte 0
LT16:
    .ascii "Rua"
    .byte 46:12
    .ascii ": "
    .byte 0
LT17:
    .ascii "Cidade"
    .byte 46:9
    .ascii ": "
    .byte 0
LT18:
    .ascii "Estado"
    .byte 46:9
    .ascii ": "
    .byte 0
LT19:
    .ascii "CEP"
    .byte 46:12
    .ascii ": "
    .byte 0
LT20:
    .ascii "NOME INVALIDO"
    .byte 0
LT21:
    .ascii "FAVOR INFORMAR IDADE CORRETA"
    .byte 0
LT22:
    .ascii "CADASTRO NAO PERMITIDO PARA MENORES DE 18"
    .byte 0
LT23:
    .ascii "DIA NAO INFORMADO"
    .byte 0
LT24:
    .ascii "DIA INVALIDO"
    .byte 0
LT25:
    .ascii "MES NAO INFORMADO"
    .byte 0
LT26:
    .ascii "MES INVALIDO"
    .byte 0
LT27:
    .ascii "ANO INVALIDO"
    .byte 0
LT28:
    .ascii "TAMANHO DO CAMPO CARGO EXCEDENTE"
    .byte 0
LT29:
    .ascii "@"
    .byte 0
LT30:
    .ascii "EMAIL INVALIDO"
    .byte 0
LT31:
    .ascii " @"
    .byte 0
LT32:
    .ascii "@ "
    .byte 0
LT33:
    .ascii "DADOS CADASTRADOS COM SUCESSO!"
    .byte 0
_IM0:
    .ascii "00"
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:8
_IK0:
    .byte 1:211
_IM1:
    .byte 32:20
_IK1:
    .byte 1:20
_IM2:
    .ascii "00"
_IK2:
    .byte 1
    .byte 1
_IM3:
    .byte 32:50
_IK3:
    .byte 1:50
_IM4:
    .ascii "00"
_IK4:
    .byte 1
    .byte 1
_IM5:
    .ascii "00"
_IK5:
    .byte 1
    .byte 1
_IM6:
    .ascii "00"
_IK6:
    .byte 1
    .byte 1
_IM7:
    .ascii "00"
_IK7:
    .byte 1
    .byte 1

.text
.globl main
main:
P0:    # 0000-PROCESSAR
    lw $t0, LP33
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
    li $t0, 1
    bltz $v0, _L1
    li $t0, 0
_L1:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L2
    lw $t0, LP33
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
_L4:
    la $a2, LT0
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
    bnez $t0, _L5
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 1
    la $t1, _L7
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P1
_L7:
    j _L4
_L5:
    j _L3
_L2:
    la $a0, LT1
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L3:
    la $a0, R2+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP33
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
P3:    # 0000-END
_PE3:
    li $a0, 3
    jal _pend
_PE0:
    li $a0, 0
    jal _pend
P1:    # 0001-OBTER-DADOS-TELA
    la $a0, R18+0
    li $a1, 211
    la $a2, _IM0
    la $a3, _IK0
    jal _imgcopy
    la $a0, R7+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
    la $a2, LT2
    li $a3, 1
    la $a0, R4+0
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
    li $a0, 32
    li $v0, 11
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
    la $a0, LT4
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
    li $a0, 32
    li $v0, 11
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
    j _L11
_L10:
    li $a0, 32
    li $v0, 11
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
_L11:
    la $a0, LT8
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L12:
    la $a2, LT0
    li $a3, 1
    la $a0, R7+0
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
    bnez $t0, _L13
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 4
    la $t1, _L15
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P4
_L15:
    j _L12
_L13:
    la $a0, R18+2
    li $a1, 30
    la $a2, LT9
    li $a3, 1
    jal _acmpp
    li $t0, 1
    bnez $v0, _L16
    li $t0, 0
_L16:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a2, LT10
    li $a3, 3
    la $a0, R18+2
    li $a1, 30
    jal _acmp
    li $t0, 1
    bnez $v0, _L17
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
    sw $zero, _RT_DIVZ
    sw $zero, W0
    la $a0, R2+0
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
    la $a0, LT11
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L20:
    la $a2, LT0
    li $a3, 1
    la $a0, R8+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L22
    li $t0, 0
_L22:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L21
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 5
    la $t1, _L23
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P5
_L23:
    j _L20
_L21:
    la $a0, LT12
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L24:
    la $a2, LT0
    li $a3, 1
    la $a0, R9+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L26
    li $t0, 0
_L26:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L25
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 6
    la $t1, _L27
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P6
_L27:
    j _L24
_L25:
    la $a0, LT13
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 7
    la $t1, _L28
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P7
_L28:
    la $a0, LT14
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 8
    la $t1, _L29
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P8
_L29:
    la $a0, LT15
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    li $t0, 9
    ble $v1, $t0, _L30
    move $v1, $t0
_L30:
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
    la $a0, R18+112
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, LT16
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R18+121
    li $a1, 50
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, LT17
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R18+171
    li $a1, 30
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, LT18
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R18+201
    li $a1, 2
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, LT19
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    li $t0, 8
    ble $v1, $t0, _L31
    move $v1, $t0
_L31:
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
    la $a0, R18+203
    li $a1, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R4+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
    j _L19
_L18:
    la $a0, R5+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
    la $a0, R4+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
_L19:
    la $a2, LT0
    li $a3, 1
    la $a0, R4+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L32
    li $t0, 0
_L32:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L33
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 9
    la $t1, _L35
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P9
_L35:
_L33:
P10:    # 0001-END
_PE10:
    li $a0, 10
    jal _pend
_PE1:
    li $a0, 1
    jal _pend
P9:    # 0002-MOVER-DADOS
    la $a0, R2+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP33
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
    lw $t0, LP33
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
    la $a2, R18+2
    li $a3, 30
    jal _amove
    la $a0, R18+32
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP33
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
    la $a0, R18+34
    li $a1, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP33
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
    lw $t0, LP33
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
    la $a2, R18+42
    li $a3, 20
    jal _amove
    lw $t0, LP33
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
    la $a2, R18+62
    li $a3, 50
    jal _amove
    la $a0, R18+112
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP33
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
    lw $t0, LP33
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
    la $a2, R18+121
    li $a3, 50
    jal _amove
    lw $t0, LP33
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
    la $a2, R18+171
    li $a3, 30
    jal _amove
    lw $t0, LP33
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
    la $a2, R18+201
    li $a3, 2
    jal _amove
    la $a0, R18+203
    li $a1, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP33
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
P11:    # 0002-END
_PE11:
    li $a0, 11
    jal _pend
_PE9:
    li $a0, 9
    jal _pend
P4:    # 0011-VALIDAR-NOME
    la $a0, R10+0
    li $a1, 3
    li $a2, 48
    jal _afill
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R18+2
    li $a1, 30
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    l.d $f0, K1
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
_L36:
    la $a0, R3+0
    li $a1, 2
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
    bgtz $v0, _L38
    li $t0, 0
_L38:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L37
    la $t0, R18+2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R3+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $v0, 1
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    la $a0, R6+0
    li $a1, 1
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R6+0
    li $a1, 1
    li $a2, 0
    jal _isnum
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L39
    sw $zero, _RT_DIVZ
    sw $zero, W1
    la $a0, R10+0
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
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R10+0
    li $a1, 3
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 3
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L39:
    la $a0, R3+0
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
    j _L36
_L37:
    la $a0, R10+0
    li $a1, 3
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
    beqz $v0, _L41
    li $t0, 0
_L41:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L42
    la $a0, R7+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
    j _L43
_L42:
    la $a0, R7+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
    la $a0, LT20
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L43:
P12:    # 0011-END
_PE12:
    li $a0, 12
    jal _pend
_PE4:
    li $a0, 4
    jal _pend
P5:    # 0012-VALIDAR-IDADE
    jal _accept
    li $t0, 2
    ble $v1, $t0, _L44
    move $v1, $t0
_L44:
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
    la $a0, R18+32
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R18+32
    li $a1, 2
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
    beqz $v0, _L46
    j _L47
_L46:
    la $a0, LT21
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R8+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
    j _L45
_L47:
    la $a0, R18+32
    li $a1, 2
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
    bltz $v0, _L48
    j _L49
_L48:
    la $a0, LT22
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R8+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
    j _L45
_L49:
    j _L50
    j _L51
_L50:
    la $a0, R8+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
    j _L45
_L51:
_L45:
P13:    # 0012-END
_PE13:
    li $a0, 13
    jal _pend
_PE5:
    li $a0, 5
    jal _pend
P6:    # 0014-VALIDAR-DATA-NASC
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R12+0
    li $a1, 10
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R12+0
    li $a1, 2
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
    beqz $v0, _L53
    j _L54
_L53:
    la $a0, LT23
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R9+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
    lw $t0, W2
    jr $t0
    j _L52
_L54:
    la $a0, R12+0
    li $a1, 2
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
    bgtz $v0, _L55
    j _L56
_L55:
    la $a0, LT24
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R9+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
    j P14
    j _L52
_L56:
    la $a0, R12+0
    li $a1, 2
    li $a2, 0
    jal _isnum
    beqz $v0, _L57
    j _L58
_L57:
    la $a0, LT24
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R9+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
    j P14
    j _L52
_L58:
    j _L59
    j _L60
_L59:
    la $a0, R9+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
    j _L52
_L60:
_L52:
    la $a0, R12+3
    li $a1, 2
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
    beqz $v0, _L62
    j _L63
_L62:
    la $a0, LT25
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R9+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
    j P14
    j _L61
_L63:
    la $a0, R12+3
    li $a1, 2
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
    bgtz $v0, _L64
    j _L65
_L64:
    la $a0, LT26
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R9+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
    j P14
    j _L61
_L65:
    la $a0, R12+3
    li $a1, 2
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
    beqz $v0, _L66
    j _L67
_L66:
    la $a0, R12+0
    li $a1, 2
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
    li $t0, 1
    bgtz $v0, _L68
    li $t0, 0
_L68:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L69
    la $a0, LT24
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R9+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
    j P14
    j _L70
_L69:
    la $a0, R9+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
_L70:
    j _L61
_L67:
    la $a0, R12+3
    li $a1, 2
    li $a2, 0
    jal _isnum
    beqz $v0, _L71
    j _L72
_L71:
    la $a0, LT26
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R9+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
    j P14
    j _L61
_L72:
    j _L73
    j _L74
_L73:
    la $a0, R9+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
    j _L61
_L74:
_L61:
    la $a0, R12+6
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
    beqz $v0, _L76
    j _L77
_L76:
    la $a0, LT27
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R9+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
    j P14
    j _L75
_L77:
    la $a0, R12+6
    li $a1, 4
    li $a2, 0
    jal _isnum
    beqz $v0, _L78
    j _L79
_L78:
    la $a0, LT27
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R9+0
    li $a1, 1
    la $a2, LT2
    li $a3, 1
    jal _amove
    j P14
    j _L75
_L79:
    j _L80
    j _L81
_L80:
    la $a0, R9+0
    li $a1, 1
    la $a2, LT0
    li $a3, 1
    jal _amove
    j _L75
_L81:
_L75:
    la $a0, R18+34
    li $a1, 2
    la $a2, R12+0
    li $a3, 2
    jal _amoven
    la $a0, R18+36
    li $a1, 2
    la $a2, R12+3
    li $a3, 2
    jal _amoven
    la $a0, R18+38
    li $a1, 4
    la $a2, R12+6
    li $a3, 4
    jal _amoven
P14:    # 0014-END
_PE14:
    li $a0, 14
    jal _pend
_PE6:
    li $a0, 6
    jal _pend
P7:    # 0015-VALIDAR-CARGO
    la $a0, R18+42
    li $a1, 20
    la $a2, _IM1
    la $a3, _IK1
    jal _imgcopy
    la $a0, R11+0
    li $a1, 2
    la $a2, _IM2
    la $a3, _IK2
    jal _imgcopy
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R18+42
    li $a1, 20
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a2, R18+42
    li $a3, 20
    ble $a3, 1024, _L82
    li $a3, 1024
_L82:
    la $a0, _FB0
    move $a1, $a3
    addiu $sp, $sp, -4
    sw $a3, 0($sp)
    jal _amove
    la $a0, _FB0
    lw $a1, 0($sp)
    jal _fn_reverse
    la $t0, _FB0
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -8
    sw $t0, 4($sp)
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 2
    sw $t0, _RT_IP+8
    la $a0, LT9
    li $a1, 1
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R11+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, _RT_TMPI
    mtc1 $t0, $f0
    cvt.d.w $f0, $f0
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
    sw $zero, _RT_DIVZ
    sw $zero, W3
    la $a0, R11+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K9
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    sub.d $f0, $f12, $f14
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
    la $a0, R11+0
    li $a1, 2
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
    bgtz $v0, _L83
    li $t0, 0
_L83:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L84
    la $a0, LT28
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t0, W4
    jr $t0
_L84:
P15:    # 0015-END
_PE15:
    li $a0, 15
    jal _pend
_PE7:
    li $a0, 7
    jal _pend
P8:    # 0016-VALIDAR-EMAIL
    la $a0, R18+62
    li $a1, 50
    la $a2, _IM3
    la $a3, _IK3
    jal _imgcopy
    la $a0, R11+0
    li $a1, 2
    la $a2, _IM4
    la $a3, _IK4
    jal _imgcopy
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R18+62
    li $a1, 50
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R18+62
    li $a1, 50
    la $a2, LT9
    li $a3, 1
    jal _acmpp
    li $t0, 1
    bnez $v0, _L86
    li $t0, 0
_L86:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L87
    la $a0, R18+62
    li $a1, 50
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 1
    sw $t0, _RT_IP+8
    la $a0, LT29
    li $a1, 1
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R11+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, _RT_TMPI
    mtc1 $t0, $f0
    cvt.d.w $f0, $f0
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
    la $a0, R11+0
    li $a1, 2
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
    beqz $v0, _L89
    li $t0, 0
_L89:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L90
    la $a0, LT30
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t0, W5
    jr $t0
_L90:
    la $a0, R11+0
    li $a1, 2
    la $a2, _IM5
    la $a3, _IK5
    jal _imgcopy
    la $a0, R18+62
    li $a1, 50
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 1
    sw $t0, _RT_IP+8
    la $a0, LT31
    li $a1, 2
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R11+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, _RT_TMPI
    mtc1 $t0, $f0
    cvt.d.w $f0, $f0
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
    la $a0, R11+0
    li $a1, 2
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
    bgtz $v0, _L92
    li $t0, 0
_L92:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L93
    la $a0, LT30
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j P8
_L93:
    la $a0, R11+0
    li $a1, 2
    la $a2, _IM6
    la $a3, _IK6
    jal _imgcopy
    la $a0, R18+62
    li $a1, 50
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 1
    sw $t0, _RT_IP+8
    la $a0, LT32
    li $a1, 2
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R11+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, _RT_TMPI
    mtc1 $t0, $f0
    cvt.d.w $f0, $f0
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
    la $a0, R11+0
    li $a1, 2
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
    bgtz $v0, _L95
    li $t0, 0
_L95:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L96
    la $a0, LT30
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j P8
_L96:
    la $a0, R11+0
    li $a1, 2
    la $a2, _IM7
    la $a3, _IK7
    jal _imgcopy
    la $a0, R18+62
    li $a1, 50
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 2
    sw $t0, _RT_IP+8
    la $a0, LT9
    li $a1, 1
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R11+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, _RT_TMPI
    mtc1 $t0, $f0
    cvt.d.w $f0, $f0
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
    la $a0, R11+0
    li $a1, 2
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
    bgtz $v0, _L98
    li $t0, 0
_L98:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L99
    la $a0, LT30
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j P8
_L99:
_L87:
P16:    # 0016-END
_PE16:
    li $a0, 16
    jal _pend
_PE8:
    li $a0, 8
    jal _pend
P2:    # 9999-FINALIZAR
    lw $t0, LP33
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
    li $t0, 1
    bnez $v0, _L101
    li $t0, 0
_L101:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L102
    la $a0, LT33
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L102:
    li $v0, 10
    syscall
P17:    # 9999-END
_PE17:
    li $a0, 17
    jal _pend
_PE2:
    li $a0, 2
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
_insp_region:
    la $t9, _RT_IP
    lw $t0, 0($t9)
    lw $t1, 4($t9)
    li $v0, 0
    move $v1, $t1
    lw $t2, 32($t9)
    beqz $t2, _ir_before
    lw $t3, 28($t9)
    li $t4, 0
_ir_after_scan:
    addu $t5, $t4, $t2
    bgt $t5, $t1, _ir_none
    li $t6, 0
_ir_after_cmp:
    bge $t6, $t2, _ir_after_found
    addu $t7, $t0, $t4
    addu $t7, $t7, $t6
    lbu $t7, 0($t7)
    addu $t8, $t3, $t6
    lbu $t8, 0($t8)
    bne $t7, $t8, _ir_after_next
    addiu $t6, $t6, 1
    j _ir_after_cmp
_ir_after_next:
    addiu $t4, $t4, 1
    j _ir_after_scan
_ir_after_found:
    addu $v0, $t4, $t2
_ir_before:
    lw $t2, 24($t9)
    beqz $t2, _ir_ret
    lw $t3, 20($t9)
    move $t4, $v0
_ir_bef_scan:
    addu $t5, $t4, $t2
    bgt $t5, $t1, _ir_ret
    li $t6, 0
_ir_bef_cmp:
    bge $t6, $t2, _ir_bef_found
    addu $t7, $t0, $t4
    addu $t7, $t7, $t6
    lbu $t7, 0($t7)
    addu $t8, $t3, $t6
    lbu $t8, 0($t8)
    bne $t7, $t8, _ir_bef_next
    addiu $t6, $t6, 1
    j _ir_bef_cmp
_ir_bef_next:
    addiu $t4, $t4, 1
    j _ir_bef_scan
_ir_bef_found:
    move $v1, $t4
    jr $ra
_ir_none:
    move $v0, $t1
_ir_ret:
    jr $ra
_insp_tally:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _insp_region
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $t9, _RT_IP
    lw $t8, 8($t9)
    bnez $t8, _it_pat
    sub $v0, $v1, $v0
    bgez $v0, _it_ret
    li $v0, 0
_it_ret:
    jr $ra
_it_pat:
    lw $t0, 0($t9)
    lw $t2, 16($t9)
    lw $t3, 12($t9)
    move $t4, $v0
    li $v0, 0
    blez $t2, _it_ret
_it_scan:
    addu $t5, $t4, $t2
    bgt $t5, $v1, _it_ret
    li $t6, 0
_it_cmp:
    bge $t6, $t2, _it_match
    addu $t7, $t0, $t4
    addu $t7, $t7, $t6
    lbu $t7, 0($t7)
    addu $a0, $t3, $t6
    lbu $a0, 0($a0)
    bne $t7, $a0, _it_nomatch
    addiu $t6, $t6, 1
    j _it_cmp
_it_match:
    addiu $v0, $v0, 1
    addu $t4, $t4, $t2
    j _it_scan
_it_nomatch:
    beq $t8, 2, _it_ret
    addiu $t4, $t4, 1
    j _it_scan
_imgcopy:
    blez $a1, _imgcopy_end
    lbu $t0, 0($a3)
    beqz $t0, _imgcopy_skip
    lbu $t1, 0($a2)
    sb $t1, 0($a0)
_imgcopy_skip:
    addiu $a0, $a0, 1
    addiu $a1, $a1, -1
    addiu $a2, $a2, 1
    addiu $a3, $a3, 1
    j _imgcopy
_imgcopy_end:
    jr $ra
_fn_reverse:
    addu $t1, $a0, $a1
    addiu $t1, $t1, -1
_fn_reverse_loop:
    bge $a0, $t1, _fn_reverse_end
    lbu $t2, 0($a0)
    lbu $t3, 0($t1)
    sb $t3, 0($a0)
    sb $t2, 0($t1)
    addiu $a0, $a0, 1
    addiu $t1, $t1, -1
    j _fn_reverse_loop
_fn_reverse_end:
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
