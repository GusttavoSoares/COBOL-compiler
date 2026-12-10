.data
_NL: .asciiz "\n"
_SPACE: .asciiz " "
.align 2
_RETURN_CODE: .word 0
_READ_STATUS: .word 0
_IO_BUF: .space 256
_FPATH_ARQUIVO_ENT: .asciiz "BIBLIOTECA.dat"
.align 2
_FD_ARQUIVO_ENT: .word -1
_FPATH_ARQUIVO_SAI: .asciiz "BIBLIOTECA.txt"
.align 2
_FD_ARQUIVO_SAI: .word -1
.align 2
FD_ARQ_ENT: .space 128
.align 2
FDE_COD_LIVRO: .word 0
FDE_NOME_LIVRO: .space 41
FDE_AUTOR_LIVRO: .space 21
FDE_DISPONIVEL: .space 2
FDE_DATA_EMPRESTIMO: .space 11
.align 2
FD_ARQ_SAI: .space 128
FDS_TRANSACAO: .space 11
FDS_BARRA1: .space 2
FDS_DATA_TRANSACAO: .space 11
FDS_BARRA2: .space 2
.align 2
FDS_COD_LIVRO: .word 0
FDS_BARRA3: .space 2
FDS_NOME_LIVRO: .space 41
FDS_BARRA4: .space 2
FDS_AUTOR_LIVRO: .space 21
FDS_BARRA5: .space 2
FDS_DISPONIVEL: .space 2
FDS_BARRA6: .space 2
FDS_DATA_EMPRESTIMO: .space 11
FDS_BARRA7: .space 2
FDS_DATA_DEVOLUCAO: .space 11
.align 2
WRK_COD_LIVRO: .word 0
WRK_NOME_LIVRO: .space 41
WRK_AUTOR_LIVRO: .space 21
WRK_DISPONIVEL: .space 2
WRK_DATA_EMPRESTIMO: .space 11
WRK_FIM_ARQ: .asciiz "N"
.align 2
WRK_IND1: .word 0
.align 2
WRK_QTDE_REG: .word 0
WRK_ENCONTROU: .asciiz "N"
.align 2
WRK_OPCAO: .word 0
.align 2
WRK_RETURN_CODE: .word 0
WRK_VAL_CODIGO: .asciiz "N"
WRK_VAL_NOME: .asciiz "N"
WRK_VAL_AUTOR: .asciiz "N"
WRK_VAL_DATA: .asciiz "N"
.align 2
WRK_MASC_DATA: .space 128
.align 2
WRK_MASC_DATA_DIA: .word 0
.align 2
WRK_MASC_DATA_MES: .word 0
.align 2
WRK_MASC_DATA_ANO: .word 0
.align 2
TAB_ENT_LINHA: .space 128
.align 2
TAB_CODIGO: .space 200
TAB_NOME: .space 2050
TAB_AUTOR: .space 1050
TAB_DISPONIVEL: .space 100
TAB_DATA: .space 550
_STR_0: .asciiz "S"
_STR_1: .asciiz "S"
_STR_2: .asciiz "N"
_STR_3: .asciiz "TABELA CHEIA! - MAXIMO 50 REGISTROS"
_STR_4: .asciiz " FOI ATINGIDO A QUANTIDADE MAXIMA DE REGISTROS"
_STR_5: .asciiz "N"
_STR_6: .asciiz "N"
_STR_7: .asciiz "N"
_STR_8: .asciiz "N"
_STR_9: .asciiz "*==========================================*"
_STR_10: .asciiz "*=          SISTEMA DE BIBLIOTECA         =*"
_STR_11: .asciiz "*==========================================*"
_STR_12: .asciiz "* 1 - CADASTRAR LIVRO                      *"
_STR_13: .asciiz "* 2 - EMPRESTAR LIVRO                      *"
_STR_14: .asciiz "* 3 - DEVOLVER LIVRO                       *"
_STR_15: .asciiz "* 4 - LISTAR LIVRO                         *"
_STR_16: .asciiz "* 5 - BUSCAR POR CODIGO                    *"
_STR_17: .asciiz "* 9 - SAIR                                 *"
_STR_18: .asciiz "*==========================================*"
_STR_19: .asciiz "FAVOR INFORMAR A OPÇÃO DESEJADA: "
_STR_20: .asciiz "OPÇÃO INVÁLIDA!"
_STR_21: .asciiz "*========== CADASTRAR LIVRO =============*"
_STR_22: .asciiz "S"
_STR_23: .asciiz "S"
_STR_24: .asciiz "S"
_STR_25: .asciiz "S"
_STR_26: .asciiz "* CODIGO: "
_STR_27: .asciiz "CODIGO DO LIVRO NAO PODE SER ZERADO"
_STR_28: .asciiz "S"
_STR_29: .asciiz "CODIGO DO LIVRO JA CADASTRADO"
_STR_30: .asciiz "N"
_STR_31: .asciiz "S"
_STR_32: .asciiz "S"
_STR_33: .asciiz "* NOME:   "
_STR_34: .asciiz "NOME DO LIVRO NAO PODE SER EM BRANCO"
_STR_35: .asciiz "S"
_STR_36: .asciiz "* NOME:   "
_STR_37: .asciiz "NOME DO AUTOR NAO PODE SER EM BRANCO"
_STR_38: .asciiz "S"
_STR_39: .asciiz "*========== ENTRADA DE LIVRO =============*"
_STR_40: .asciiz "S"
_STR_41: .asciiz "S"
_STR_42: .asciiz "* "
_STR_43: .asciiz " | "
_STR_44: .asciiz " | "
_STR_45: .asciiz " | "
_STR_46: .asciiz " | "
_STR_47: .asciiz "     *"
_STR_48: .asciiz "N"
_STR_49: .asciiz "LIVRO NAO DISPONIVEL PARA EMPRESTIMO"
_STR_50: .asciiz "LIVRO NAO CADASTRADO"
_STR_51: .asciiz "N"
_STR_52: .asciiz "S"
_STR_53: .asciiz "S"
_STR_54: .asciiz "N"
_STR_55: .asciiz "*==========  DEVOLUCAO DE LIVRO  =============*"
_STR_56: .asciiz "S"
_STR_57: .asciiz "S"
_STR_58: .asciiz "* "
_STR_59: .asciiz " | "
_STR_60: .asciiz " | "
_STR_61: .asciiz " | "
_STR_62: .asciiz " | "
_STR_63: .asciiz "     *"
_STR_64: .asciiz "S"
_STR_65: .asciiz "FAVOR VERIFICAR O CODIGO CORRETO DO LIVRO"
_STR_66: .asciiz "S"
_STR_67: .asciiz "LIVRO NAO CADASTRADO"
_STR_68: .asciiz "*========== LISTA DE LIVROS =============*"
_STR_69: .asciiz "* CODIGO| NOME                 | AUTOR     *"
_STR_70: .asciiz "*------------------------------------------*"
_STR_71: .asciiz "* "
_STR_72: .asciiz " | "
_STR_73: .asciiz " | "
_STR_74: .asciiz " | "
_STR_75: .asciiz " | "
_STR_76: .asciiz "     *"
_STR_77: .asciiz "*==========================================*"
_STR_78: .asciiz "*=========== CONSULTAR CODIGO =============*"
_STR_79: .asciiz "* CODIGO| NOME                 | AUTOR     *"
_STR_80: .asciiz "*------------------------------------------*"
_STR_81: .asciiz "S"
_STR_82: .asciiz "S"
_STR_83: .asciiz "* "
_STR_84: .asciiz " | "
_STR_85: .asciiz " | "
_STR_86: .asciiz " | "
_STR_87: .asciiz " | "
_STR_88: .asciiz "     *"
_STR_89: .asciiz "LIVRO NAO CADASTRADO"
_STR_90: .asciiz "|"
_STR_91: .asciiz "|"
_STR_92: .asciiz "|"
_STR_93: .asciiz "|"
_STR_94: .asciiz "|"
_STR_95: .asciiz "|"
_STR_96: .asciiz "|"
_STR_97: .asciiz "CADASTRAR"
_STR_98: .asciiz "S"
_STR_99: .asciiz "EMPRESTAR"
_STR_100: .asciiz "DEVOLVER"
_STR_101: .asciiz "ERRO NA CHAMADA PROGDATA. RETURN-CODE: "
.align 2
COD001A_DATA_ANO: .word 0
.align 2
COD001A_DATA_MES: .word 0
.align 2
COD001A_DATA_DIA: .word 0
_STR_102: .asciiz "FIM DE PROGRAMA"

.text
.globl main
main:

L_0000_PROCESSAR:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0100_OBTER_DATA
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0011_CARREGAR_TABELA_INT
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0002_TELA_MENU
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0007_GRAVAR_ARQUIVO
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

L_0011_CARREGAR_TABELA_INT:
    la $a0, _FPATH_ARQUIVO_ENT
    li $a1, 0
    li $a2, 0
    li $v0, 13
    syscall
    sw $v0, _FD_ARQUIVO_ENT
    la $a0, _FPATH_ARQUIVO_SAI
    li $a1, 9
    li $a2, 0
    li $v0, 13
    syscall
    sw $v0, _FD_ARQUIVO_SAI
    li $t0, 1
    sw $t0, WRK_IND1
_LOOP_1:
    la $a0, WRK_FIM_ARQ
    la $a1, _STR_1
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
    bnez $t0, _END_LOOP_1
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0001_LER_ARQUIVO_ENT
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_FIM_ARQ
    la $a1, _STR_2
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
    beqz $t0, _ELSE_2
    lw $t0, FDE_COD_LIVRO
    la $t7, TAB_CODIGO
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)
    la $a0, TAB_NOME
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 41
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, FDE_NOME_LIVRO
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, TAB_AUTOR
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 21
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, FDE_AUTOR_LIVRO
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, TAB_DISPONIVEL
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 2
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, FDE_DISPONIVEL
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, TAB_DATA
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 11
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, FDE_DATA_EMPRESTIMO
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
_ELSE_2:
_ENDIF_2:
    lw $t0, WRK_IND1
    li $t1, 1
    add $t0, $t0, $t1
    sw $t0, WRK_IND1
    j _LOOP_1
_END_LOOP_1:
    lw $t0, WRK_QTDE_REG
    li $t1, 50
    sge $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_3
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
    lw $a0, _FD_ARQUIVO_ENT
    li $v0, 16
    syscall
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_9999_FINALIZAR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_3
_ELSE_3:
    lw $a0, _FD_ARQUIVO_ENT
    li $v0, 16
    syscall
_ENDIF_3:
    li $t0, 0
    sw $t0, WRK_IND1

L_0011_END:
    jr $ra

L_0002_TELA_MENU:
    la $a0, WRK_VAL_CODIGO
    la $a1, _STR_5
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_VAL_NOME
    la $a1, _STR_6
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_VAL_AUTOR
    la $a1, _STR_7
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_VAL_DATA
    la $a1, _STR_8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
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
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_12
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_13
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_14
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_15
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_16
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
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
    la $a0, _STR_19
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
    bne $t0, $t1, _EVAL_4_W0
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0003_CADASTRAR_LIVRO
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _EVAL_4_END
_EVAL_4_W0:
    lw $t0, 0($sp)
    li $t1, 2
    bne $t0, $t1, _EVAL_4_W1
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0004_EMPRESTAR_LIVRO
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _EVAL_4_END
_EVAL_4_W1:
    lw $t0, 0($sp)
    li $t1, 3
    bne $t0, $t1, _EVAL_4_W2
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0005_DEVOLVER_LIVRO
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _EVAL_4_END
_EVAL_4_W2:
    lw $t0, 0($sp)
    li $t1, 4
    bne $t0, $t1, _EVAL_4_W3
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0006_LISTAR_LIVRO
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _EVAL_4_END
_EVAL_4_W3:
    lw $t0, 0($sp)
    li $t1, 5
    bne $t0, $t1, _EVAL_4_W4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0008_BUSCAR_CODIGO
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _EVAL_4_END
_EVAL_4_W4:
    lw $t0, 0($sp)
    li $t1, 9
    bne $t0, $t1, _EVAL_4_W5
    j _EVAL_4_END
_EVAL_4_W5:
    la $a0, _STR_20
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j _EVAL_4_END
_EVAL_4_W6:
_EVAL_4_END:
    addiu $sp, $sp, 4

L_0002_END:
    jr $ra

L_0003_CADASTRAR_LIVRO:
    la $a0, _STR_21
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_LOOP_5:
    la $a0, WRK_VAL_CODIGO
    la $a1, _STR_22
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
    bnez $t0, _END_LOOP_5
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0031_VALIDAR_COD
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_5
_END_LOOP_5:
_LOOP_6:
    la $a0, WRK_VAL_NOME
    la $a1, _STR_23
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
    bnez $t0, _END_LOOP_6
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0032_VALIDAR_NOME
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_6
_END_LOOP_6:
_LOOP_7:
    la $a0, WRK_VAL_AUTOR
    la $a1, _STR_24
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
    bnez $t0, _END_LOOP_7
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0033_VALIDAR_AUTOR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_7
_END_LOOP_7:
    li $t0, 0
    li $t2, 1
    add $t0, $t0, $t2
    lw $t1, WRK_QTDE_REG
    add $t1, $t1, $t0
    sw $t1, WRK_QTDE_REG
    lw $t0, WRK_COD_LIVRO
    la $t7, TAB_CODIGO
    lw $t8, WRK_QTDE_REG
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)
    la $a0, TAB_NOME
    lw $t8, WRK_QTDE_REG
    addi $t8, $t8, -1
    li $t9, 41
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, WRK_NOME_LIVRO
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, TAB_AUTOR
    lw $t8, WRK_QTDE_REG
    addi $t8, $t8, -1
    li $t9, 21
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, WRK_AUTOR_LIVRO
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, TAB_DISPONIVEL
    lw $t8, WRK_QTDE_REG
    addi $t8, $t8, -1
    li $t9, 2
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, _STR_25
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, TAB_DATA
    lw $t8, WRK_QTDE_REG
    addi $t8, $t8, -1
    li $t9, 11
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, _SPACE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0009_GRAVAR_LOG
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0002_TELA_MENU
    lw $ra, 0($sp)
    addiu $sp, $sp, 4

L_0003_END:
    jr $ra

L_0031_VALIDAR_COD:
    la $a0, _STR_26
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    sw $v0, WRK_COD_LIVRO
    lw $t0, WRK_COD_LIVRO
    li $t1, 0
    seq $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_8
    la $a0, _STR_27
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j _ENDIF_8
_ELSE_8:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0041_CONSULTAR_LIVRO
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_ENCONTROU
    la $a1, _STR_28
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
    beqz $t0, _ELSE_9
    lw $t0, WRK_OPCAO
    li $t1, 1
    seq $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_10
    la $a0, _STR_29
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_VAL_CODIGO
    la $a1, _STR_30
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_10
_ELSE_10:
    la $a0, WRK_VAL_CODIGO
    la $a1, _STR_31
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_10:
    j _ENDIF_9
_ELSE_9:
    la $a0, WRK_VAL_CODIGO
    la $a1, _STR_32
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_9:
_ENDIF_8:

L_0031_END:
    jr $ra

L_0032_VALIDAR_NOME:
    la $a0, _STR_33
    li $v0, 4
    syscall
    la $a0, WRK_NOME_LIVRO
    li $a1, 41
    li $v0, 8
    syscall
    la $a0, WRK_NOME_LIVRO
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strip_nl
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_NOME_LIVRO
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
    beqz $t0, _ELSE_11
    la $a0, _STR_34
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j _ENDIF_11
_ELSE_11:
    la $a0, WRK_VAL_NOME
    la $a1, _STR_35
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_11:

L_0032_END:
    jr $ra

L_0033_VALIDAR_AUTOR:
    la $a0, _STR_36
    li $v0, 4
    syscall
    la $a0, WRK_AUTOR_LIVRO
    li $a1, 21
    li $v0, 8
    syscall
    la $a0, WRK_AUTOR_LIVRO
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strip_nl
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_AUTOR_LIVRO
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
    beqz $t0, _ELSE_12
    la $a0, _STR_37
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j _ENDIF_12
_ELSE_12:
    la $a0, WRK_VAL_AUTOR
    la $a1, _STR_38
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_12:

L_0033_END:
    jr $ra

L_0004_EMPRESTAR_LIVRO:
    la $a0, _STR_39
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_LOOP_13:
    la $a0, WRK_VAL_CODIGO
    la $a1, _STR_40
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
    bnez $t0, _END_LOOP_13
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0031_VALIDAR_COD
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_13
_END_LOOP_13:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0041_CONSULTAR_LIVRO
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_ENCONTROU
    la $a1, _STR_41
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
    beqz $t0, _ELSE_14
    la $a0, _STR_42
    li $v0, 4
    syscall
    la $t7, TAB_CODIGO
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    lw $a0, 0($t7)
    li $v0, 1
    syscall
    la $a0, _STR_43
    li $v0, 4
    syscall
    la $a0, TAB_NOME
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 41
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_44
    li $v0, 4
    syscall
    la $a0, TAB_AUTOR
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 21
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_45
    li $v0, 4
    syscall
    la $a0, TAB_DISPONIVEL
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 2
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_46
    li $v0, 4
    syscall
    la $a0, TAB_DATA
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 11
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_47
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, TAB_DISPONIVEL
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 2
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, _STR_48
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
    beqz $t0, _ELSE_15
    la $a0, _STR_49
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j _ENDIF_15
_ELSE_15:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0042_EFETIVAR_EMPR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_15:
    j _ENDIF_14
_ELSE_14:
    la $a0, _STR_50
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_ENDIF_14:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0002_TELA_MENU
    lw $ra, 0($sp)
    addiu $sp, $sp, 4

L_0004_END:
    jr $ra

L_0041_CONSULTAR_LIVRO:
    la $a0, WRK_ENCONTROU
    la $a1, _STR_51
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    li $t0, 0
    sw $t0, WRK_IND1
    li $t0, 1
    sw $t0, WRK_IND1
_LOOP_16:
    lw $t0, WRK_IND1
    lw $t1, WRK_QTDE_REG
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, WRK_ENCONTROU
    la $a1, _STR_52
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
    bnez $t0, _END_LOOP_16
    lw $t0, WRK_COD_LIVRO
    la $t7, TAB_CODIGO
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    lw $t1, 0($t7)
    seq $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_17
    la $a0, WRK_ENCONTROU
    la $a1, _STR_53
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    li $t0, 0
    li $t2, 1
    add $t0, $t0, $t2
    lw $t1, WRK_IND1
    sub $t1, $t1, $t0
    sw $t1, WRK_IND1
    j _ENDIF_17
_ELSE_17:
_ENDIF_17:
    lw $t0, WRK_IND1
    li $t1, 1
    add $t0, $t0, $t1
    sw $t0, WRK_IND1
    j _LOOP_16
_END_LOOP_16:

L_0041_END:
    jr $ra

L_0042_EFETIVAR_EMPR:
    la $a0, TAB_DISPONIVEL
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 2
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, _STR_54
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, TAB_DATA
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 11
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, WRK_MASC_DATA
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0009_GRAVAR_LOG
    lw $ra, 0($sp)
    addiu $sp, $sp, 4

L_0042_END:
    jr $ra

L_0005_DEVOLVER_LIVRO:
    la $a0, _STR_55
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_LOOP_18:
    la $a0, WRK_VAL_CODIGO
    la $a1, _STR_56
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
    bnez $t0, _END_LOOP_18
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0031_VALIDAR_COD
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_18
_END_LOOP_18:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0041_CONSULTAR_LIVRO
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_ENCONTROU
    la $a1, _STR_57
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
    beqz $t0, _ELSE_19
    la $a0, _STR_58
    li $v0, 4
    syscall
    la $t7, TAB_CODIGO
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    lw $a0, 0($t7)
    li $v0, 1
    syscall
    la $a0, _STR_59
    li $v0, 4
    syscall
    la $a0, TAB_NOME
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 41
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_60
    li $v0, 4
    syscall
    la $a0, TAB_AUTOR
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 21
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_61
    li $v0, 4
    syscall
    la $a0, TAB_DISPONIVEL
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 2
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_62
    li $v0, 4
    syscall
    la $a0, TAB_DATA
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 11
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_63
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, TAB_DISPONIVEL
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 2
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, _STR_64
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
    beqz $t0, _ELSE_20
    la $a0, _STR_65
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j _ENDIF_20
_ELSE_20:
    la $a0, TAB_DISPONIVEL
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 2
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, _STR_66
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, TAB_DATA
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 11
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    la $a1, WRK_MASC_DATA
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0009_GRAVAR_LOG
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_20:
    j _ENDIF_19
_ELSE_19:
    la $a0, _STR_67
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_ENDIF_19:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0002_TELA_MENU
    lw $ra, 0($sp)
    addiu $sp, $sp, 4

L_0005_END:
    jr $ra

L_0006_LISTAR_LIVRO:
    la $a0, _STR_68
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_69
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_70
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $t0, 1
    sw $t0, WRK_IND1
_LOOP_21:
    lw $t0, WRK_IND1
    lw $t1, WRK_QTDE_REG
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _END_LOOP_21
    la $a0, _STR_71
    li $v0, 4
    syscall
    la $t7, TAB_CODIGO
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    lw $a0, 0($t7)
    li $v0, 1
    syscall
    la $a0, _STR_72
    li $v0, 4
    syscall
    la $a0, TAB_NOME
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 41
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_73
    li $v0, 4
    syscall
    la $a0, TAB_AUTOR
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 21
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_74
    li $v0, 4
    syscall
    la $a0, TAB_DISPONIVEL
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 2
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_75
    li $v0, 4
    syscall
    la $a0, TAB_DATA
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 11
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_76
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    lw $t0, WRK_IND1
    li $t1, 1
    add $t0, $t0, $t1
    sw $t0, WRK_IND1
    j _LOOP_21
_END_LOOP_21:
    la $a0, _STR_77
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0002_TELA_MENU
    lw $ra, 0($sp)
    addiu $sp, $sp, 4

L_0006_END:
    jr $ra

L_0007_GRAVAR_ARQUIVO:
    la $a0, _FPATH_ARQUIVO_ENT
    li $a1, 1
    li $a2, 0
    li $v0, 13
    syscall
    sw $v0, _FD_ARQUIVO_ENT
    li $t0, 1
    sw $t0, WRK_IND1
_LOOP_22:
    lw $t0, WRK_IND1
    lw $t1, WRK_QTDE_REG
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _END_LOOP_22
    la $t7, TAB_CODIGO
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    lw $t0, 0($t7)
    sw $t0, FDE_COD_LIVRO
    la $a0, FDE_NOME_LIVRO
    la $a1, TAB_NOME
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 41
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDE_AUTOR_LIVRO
    la $a1, TAB_AUTOR
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 21
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDE_DISPONIVEL
    la $a1, TAB_DISPONIVEL
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 2
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDE_DATA_EMPRESTIMO
    la $a1, TAB_DATA
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 11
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
    j _LOOP_22
_END_LOOP_22:
    lw $a0, _FD_ARQUIVO_ENT
    li $v0, 16
    syscall

L_0007_END:
    jr $ra

L_0008_BUSCAR_CODIGO:
    la $a0, _STR_78
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_79
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_80
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_LOOP_23:
    la $a0, WRK_VAL_CODIGO
    la $a1, _STR_81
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
    bnez $t0, _END_LOOP_23
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0031_VALIDAR_COD
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_23
_END_LOOP_23:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0041_CONSULTAR_LIVRO
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_ENCONTROU
    la $a1, _STR_82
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
    beqz $t0, _ELSE_24
    la $a0, _STR_83
    li $v0, 4
    syscall
    la $t7, TAB_CODIGO
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    lw $a0, 0($t7)
    li $v0, 1
    syscall
    la $a0, _STR_84
    li $v0, 4
    syscall
    la $a0, TAB_NOME
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 41
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_85
    li $v0, 4
    syscall
    la $a0, TAB_AUTOR
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 21
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_86
    li $v0, 4
    syscall
    la $a0, TAB_DISPONIVEL
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 2
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_87
    li $v0, 4
    syscall
    la $a0, TAB_DATA
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 11
    mul $t8, $t8, $t9
    addu $a0, $a0, $t8
    li $v0, 4
    syscall
    la $a0, _STR_88
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j _ENDIF_24
_ELSE_24:
    la $a0, _STR_89
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_ENDIF_24:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0002_TELA_MENU
    lw $ra, 0($sp)
    addiu $sp, $sp, 4

L_0008_END:
    jr $ra

L_0009_GRAVAR_LOG:
    la $a0, FDS_BARRA1
    la $a1, _STR_90
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_BARRA2
    la $a1, _STR_91
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_BARRA3
    la $a1, _STR_92
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_BARRA4
    la $a1, _STR_93
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_BARRA5
    la $a1, _STR_94
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_BARRA6
    la $a1, _STR_95
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_BARRA7
    la $a1, _STR_96
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_DATA_TRANSACAO
    la $a1, WRK_MASC_DATA
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, WRK_OPCAO
    li $t1, 1
    seq $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_25
    la $a0, FDS_TRANSACAO
    la $a1, _STR_97
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, WRK_COD_LIVRO
    sw $t0, FDS_COD_LIVRO
    la $a0, FDS_NOME_LIVRO
    la $a1, WRK_NOME_LIVRO
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_AUTOR_LIVRO
    la $a1, WRK_AUTOR_LIVRO
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_DISPONIVEL
    la $a1, _STR_98
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_DATA_EMPRESTIMO
    la $a1, _SPACE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_DATA_DEVOLUCAO
    la $a1, _SPACE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ELSE_25:
_ENDIF_25:
    lw $t0, WRK_OPCAO
    li $t1, 2
    seq $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_26
    la $a0, FDS_TRANSACAO
    la $a1, _STR_99
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $t7, TAB_CODIGO
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    lw $t0, 0($t7)
    sw $t0, FDS_COD_LIVRO
    la $a0, FDS_NOME_LIVRO
    la $a1, TAB_NOME
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 41
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_AUTOR_LIVRO
    la $a1, TAB_AUTOR
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 21
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_DISPONIVEL
    la $a1, TAB_DISPONIVEL
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 2
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_DATA_EMPRESTIMO
    la $a1, TAB_DATA
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 11
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_DATA_DEVOLUCAO
    la $a1, _SPACE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ELSE_26:
_ENDIF_26:
    lw $t0, WRK_OPCAO
    li $t1, 3
    seq $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_27
    la $a0, FDS_TRANSACAO
    la $a1, _STR_100
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $t7, TAB_CODIGO
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    lw $t0, 0($t7)
    sw $t0, FDS_COD_LIVRO
    la $a0, FDS_NOME_LIVRO
    la $a1, TAB_NOME
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 41
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_AUTOR_LIVRO
    la $a1, TAB_AUTOR
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 21
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_DISPONIVEL
    la $a1, TAB_DISPONIVEL
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 2
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_DATA_EMPRESTIMO
    la $a1, TAB_DATA
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 11
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, FDS_DATA_DEVOLUCAO
    la $a1, WRK_MASC_DATA
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ELSE_27:
_ENDIF_27:
    la $a1, FD_ARQ_SAI
    li $a0, 1
    li $a2, 128
    li $v0, 15
    syscall

L_0009_END:
    jr $ra

L_0100_OBTER_DATA:
    lw $t0, _RETURN_CODE
    sw $t0, WRK_RETURN_CODE
    lw $t0, WRK_RETURN_CODE
    li $t1, 0
    sne $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_28
    la $a0, _STR_101
    li $v0, 4
    syscall
    lw $a0, WRK_RETURN_CODE
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 10
    syscall
_ELSE_28:
_ENDIF_28:
    lw $t0, COD001A_DATA_ANO
    sw $t0, WRK_MASC_DATA_ANO
    lw $t0, COD001A_DATA_MES
    sw $t0, WRK_MASC_DATA_MES
    lw $t0, COD001A_DATA_DIA
    sw $t0, WRK_MASC_DATA_DIA

L_0100_END:
    jr $ra

L_9999_FINALIZAR:
    lw $a0, _FD_ARQUIVO_SAI
    li $v0, 16
    syscall
    la $a0, _STR_102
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
