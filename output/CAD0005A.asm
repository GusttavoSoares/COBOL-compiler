.data
_NL: .asciiz "\n"
_SPACE: .asciiz " "
.align 2
_RETURN_CODE: .word 0
_READ_STATUS: .word 0
_IO_BUF: .space 256
_FPATH_ARQUIVO_ENT: .asciiz "CADAGENDA.dat"
.align 2
_FD_ARQUIVO_ENT: .word -1
.align 2
FD_ARQ_ENT: .space 128
FDE_REG_NOME: .space 31
FDE_REG_TELEFONE: .space 16
.align 2
WRK_OPCAO: .word 0
WRK_FS_ARQENT: .space 3
WRK_REG_NOME: .space 31
WRK_REG_TELEFONE: .space 16
WRK_FIM_ARQ: .asciiz "N"
.align 2
WRK_IND1: .word 0
WRK_ENCONTROU: .asciiz "N"
.align 2
WRK_QTDE_REG: .word 0
.align 2
TAB_ENT_LINHA: .space 128
TAB_NOME: .space 310
TAB_TELEFONE: .space 160
_STR_0: .asciiz "S"
_STR_1: .asciiz "*========== AGENDA TELEFONICA =============*"
_STR_2: .asciiz "* 1 - CADASTRAR                            *"
_STR_3: .asciiz "* 2 - LISTAR                               *"
_STR_4: .asciiz "* 0 - SAIR                                 *"
_STR_5: .asciiz "*==========================================*"
_STR_6: .asciiz "FAVOR INFORMAR A OPÇÃO DESEJADA: "
_STR_7: .asciiz "OPÇÃO INVÁLIDA!"
_STR_8: .asciiz "*========== AGENDA TELEFONICA =============*"
_STR_9: .asciiz "*               CADASTRAR                  *"
_STR_10: .asciiz "*==========================================*"
_STR_11: .asciiz "* NOME: "
_STR_12: .asciiz "FIM"
_STR_13: .asciiz "* TELEFONE: "
_STR_14: .asciiz "* NUMERO DO TELEFONE NAO INFORMADO"
_STR_15: .asciiz "S"
_STR_16: .asciiz "N"
_STR_17: .asciiz "AGENDA CHEIA! - MAXIMO 10 REGISTROS"
_STR_18: .asciiz " FOI ATINGIDO A QUANTIDADE MAXIMA DE REGISTROS"
_STR_19: .asciiz "N"
_STR_20: .asciiz "S"
_STR_21: .asciiz "S"
_STR_22: .asciiz "NUMERO DO TELEFONE JA ESTA CADASTRADO"
_STR_23: .asciiz "*========== AGENDA TELEFONICA =============*"
_STR_24: .asciiz "*               LISTAR                     *"
_STR_25: .asciiz "S"
_STR_26: .asciiz "N"
_STR_27: .asciiz "*  NOME: "
_STR_28: .asciiz "      -  TELEFONE: "
_STR_29: .asciiz "NÃO FORAM ENCONTRADOS REGISTROS"
_STR_30: .asciiz "-------------------------------"
_STR_31: .asciiz "QTDE. REGISTROS: "
_STR_32: .asciiz "*==========================================*"
_STR_33: .asciiz "FIM DE PROGRAMA"

.text
.globl main
main:

L_0000_PROCESSAR:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0002_TELA_MENU
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_9999_FINALIZAR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4

L_0000_END:
    jr $ra

L_0001_LER_ARQUIVO_ENT:
    lw $a0, _FD_ARQUIVO_ENT
    la $a1, FD_ARQ_ENT
    li $a2, 128
    li $v0, 14
    syscall
    sw $v0, _READ_STATUS
    lw $t0, _READ_STATUS
    bgtz $t0, _ATEND_SKIP_0
    la $a0, WRK_FIM_ARQ
    la $a1, _STR_0
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ATEND_SKIP_0:

L_0001_END:
    jr $ra

L_0002_TELA_MENU:
    la $a0, _STR_1
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_2
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_3
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_4
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_5
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_6
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    sw $v0, WRK_OPCAO
    lw $t0, WRK_OPCAO
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    li $t1, 1
    bne $t0, $t1, _EVAL_1_W0
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0003_CADASTRAR_TEL
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _EVAL_1_END
_EVAL_1_W0:
    lw $t0, 0($sp)
    li $t1, 2
    bne $t0, $t1, _EVAL_1_W1
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0007_LISTAR_AGENDA
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _EVAL_1_END
_EVAL_1_W1:
    lw $t0, 0($sp)
    li $t1, 0
    bne $t0, $t1, _EVAL_1_W2
    j _EVAL_1_END
_EVAL_1_W2:
    la $a0, _STR_7
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j _EVAL_1_END
_EVAL_1_W3:
_EVAL_1_END:
    addiu $sp, $sp, 4

L_0002_END:
    jr $ra

L_0003_CADASTRAR_TEL:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0004_CARREGAR_TELEFONE
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, _STR_8
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_9
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_10
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_11
    li $v0, 4
    syscall
    la $a0, WRK_REG_NOME
    li $a1, 31
    li $v0, 8
    syscall
    la $a0, WRK_REG_NOME
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strip_nl
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_REG_NOME
    la $a1, _SPACE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, WRK_REG_NOME
    la $a1, _STR_12
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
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
    beqz $t0, _ELSE_2
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_9999_FINALIZAR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_2
_ELSE_2:
    la $a0, _STR_13
    li $v0, 4
    syscall
    la $a0, WRK_REG_TELEFONE
    li $a1, 16
    li $v0, 8
    syscall
    la $a0, WRK_REG_TELEFONE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strip_nl
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_REG_TELEFONE
    la $a1, _SPACE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_3
    la $a0, _STR_14
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_9999_FINALIZAR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_3
_ELSE_3:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0005_PESQUISAR_TEL
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0006_GRAVAR_AGENDA
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_3:
_ENDIF_2:

L_0003_END:
    jr $ra

L_0004_CARREGAR_TELEFONE:
    la $a0, _FPATH_ARQUIVO_ENT
    li $a1, 0
    li $a2, 0
    li $v0, 13
    syscall
    sw $v0, _FD_ARQUIVO_ENT
    li $t0, 1
    sw $t0, WRK_IND1
_LOOP_4:
    la $a0, WRK_FIM_ARQ
    la $a1, _STR_15
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _END_LOOP_4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0001_LER_ARQUIVO_ENT
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_FIM_ARQ
    la $a1, _STR_16
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_5
    la $a0, TAB_NOME
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 31
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, FDE_REG_NOME
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, TAB_TELEFONE
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 16
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, FDE_REG_TELEFONE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    li $t0, 0
    li $t2, 1
    add $t0, $t0, $t2
    lw $t1, WRK_QTDE_REG
    add $t1, $t1, $t0
    sw $t1, WRK_QTDE_REG
_ELSE_5:
_ENDIF_5:
    lw $t0, WRK_IND1
    li $t1, 1
    add $t0, $t0, $t1
    sw $t0, WRK_IND1
    j _LOOP_4
_END_LOOP_4:
    lw $t0, WRK_QTDE_REG
    li $t1, 10
    sge $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_6
    la $a0, _STR_17
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_18
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    lw $a0, _FD_ARQUIVO_ENT
    li $v0, 16
    syscall
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_9999_FINALIZAR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_6
_ELSE_6:
    lw $a0, _FD_ARQUIVO_ENT
    li $v0, 16
    syscall
_ENDIF_6:

L_0004_END:
    jr $ra

L_0005_PESQUISAR_TEL:
    la $a0, WRK_ENCONTROU
    la $a1, _STR_19
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    li $t0, 0
    sw $t0, WRK_IND1
    li $t0, 1
    sw $t0, WRK_IND1
_LOOP_7:
    lw $t0, WRK_IND1
    lw $t1, WRK_QTDE_REG
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, WRK_ENCONTROU
    la $a1, _STR_20
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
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
    bnez $t0, _END_LOOP_7
    la $a0, WRK_REG_TELEFONE
    la $a1, TAB_TELEFONE
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 16
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_8
    la $a0, WRK_ENCONTROU
    la $a1, _STR_21
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, _STR_22
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_9999_FINALIZAR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_8
_ELSE_8:
_ENDIF_8:
    lw $t0, WRK_IND1
    li $t1, 1
    add $t0, $t0, $t1
    sw $t0, WRK_IND1
    j _LOOP_7
_END_LOOP_7:

L_0005_END:
    jr $ra

L_0006_GRAVAR_AGENDA:
    la $a0, _FPATH_ARQUIVO_ENT
    li $a1, 1
    li $a2, 0
    li $v0, 13
    syscall
    sw $v0, _FD_ARQUIVO_ENT
    li $t0, 1
    sw $t0, WRK_IND1
_LOOP_9:
    lw $t0, WRK_IND1
    lw $t1, WRK_QTDE_REG
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _END_LOOP_9
    la $a0, FDE_REG_NOME
    la $a1, TAB_NOME
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 31
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDE_REG_TELEFONE
    la $a1, TAB_TELEFONE
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 16
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a1, FD_ARQ_ENT
    li $a0, 1
    li $a2, 128
    li $v0, 15
    syscall
    lw $t0, WRK_IND1
    li $t1, 1
    add $t0, $t0, $t1
    sw $t0, WRK_IND1
    j _LOOP_9
_END_LOOP_9:
    la $a0, FDE_REG_NOME
    la $a1, WRK_REG_NOME
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDE_REG_TELEFONE
    la $a1, WRK_REG_TELEFONE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a1, FD_ARQ_ENT
    li $a0, 1
    li $a2, 128
    li $v0, 15
    syscall
    lw $a0, _FD_ARQUIVO_ENT
    li $v0, 16
    syscall

L_0006_END:
    jr $ra

L_0007_LISTAR_AGENDA:
    la $a0, _FPATH_ARQUIVO_ENT
    li $a1, 0
    li $a2, 0
    li $v0, 13
    syscall
    sw $v0, _FD_ARQUIVO_ENT
    la $a0, _STR_23
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_24
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $t0, 1
    sw $t0, WRK_IND1
_LOOP_10:
    la $a0, WRK_FIM_ARQ
    la $a1, _STR_25
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _END_LOOP_10
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0001_LER_ARQUIVO_ENT
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_FIM_ARQ
    la $a1, _STR_26
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_11
    la $a0, _STR_27
    li $v0, 4
    syscall
    la $a0, FDE_REG_NOME
    li $v0, 4
    syscall
    la $a0, _STR_28
    li $v0, 4
    syscall
    la $a0, FDE_REG_TELEFONE
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $t0, 0
    li $t2, 1
    add $t0, $t0, $t2
    lw $t1, WRK_QTDE_REG
    add $t1, $t1, $t0
    sw $t1, WRK_QTDE_REG
    j _ENDIF_11
_ELSE_11:
    lw $t0, WRK_QTDE_REG
    li $t1, 0
    seq $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_12
    la $a0, _STR_29
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j _ENDIF_12
_ELSE_12:
    la $a0, _STR_30
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_31
    li $v0, 4
    syscall
    lw $a0, WRK_QTDE_REG
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_ENDIF_12:
_ENDIF_11:
    lw $t0, WRK_IND1
    li $t1, 1
    add $t0, $t0, $t1
    sw $t0, WRK_IND1
    j _LOOP_10
_END_LOOP_10:
    la $a0, _STR_32
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    lw $a0, _FD_ARQUIVO_ENT
    li $v0, 16
    syscall

L_0007_END:
    jr $ra

L_9999_FINALIZAR:
    la $a0, _STR_33
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 10
    syscall

L_9999_END:
    jr $ra

_strcpy:
    lb $t9, 0($a1)
    sb $t9, 0($a0)
    beqz $t9, _strcpy_done
    addiu $a0, $a0, 1
    addiu $a1, $a1, 1
    j _strcpy
_strcpy_done:
    jr $ra

_strcmp:
    lb $t8, 0($a0)
    lb $t9, 0($a1)
    bne $t8, $t9, _strcmp_diff
    beqz $t8, _strcmp_eq
    addiu $a0, $a0, 1
    addiu $a1, $a1, 1
    j _strcmp
_strcmp_diff:
    subu $v0, $t8, $t9
    jr $ra
_strcmp_eq:
    li $v0, 0
    jr $ra

_strip_nl:
    lb $t9, 0($a0)
    beqz $t9, _strip_done
    li $t8, 10
    beq $t9, $t8, _strip_zero
    li $t8, 13
    beq $t9, $t8, _strip_zero
    addiu $a0, $a0, 1
    j _strip_nl
_strip_zero:
    sb $zero, 0($a0)
_strip_done:
    jr $ra

_pow:
    li $v0, 1
_pow_loop:
    blez $a1, _pow_done
    mul $v0, $v0, $a0
    addiu $a1, $a1, -1
    j _pow_loop
_pow_done:
    jr $ra
