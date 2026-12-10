.data
_NL: .asciiz "\n"
_SPACE: .asciiz " "
.align 2
_RETURN_CODE: .word 0
_READ_STATUS: .word 0
_IO_BUF: .space 256
.align 2
WRK_MAX_TAB_INT: .word 50
.align 2
WRK_IND1: .word 0
.align 2
WRK_IND2: .word 0
WRK_CONTEM_REG: .asciiz "N"
WRK_FIM_CAD: .asciiz "N"
WRK_CHAR_ATUAL: .space 2
WRK_NOME_VALIDO: .asciiz "N"
WRK_IDADE_VALIDA: .asciiz "N"
WRK_DATA_NASC_VALIDA: .asciiz "N"
.align 2
WRK_CONTADOR: .word 0
.align 2
WRK_TAMANHO: .word 0
.align 2
WRK_DATA_NASC_AUX: .space 128
.align 2
WRK_DATA_NASC_DD: .word 0
.align 2
WRK_DATA_NASC_MM: .word 0
.align 2
WRK_DATA_NASC_AAAA: .word 0
.align 2
WRK_AUXILIAR: .space 128
.align 2
WRK_COD: .word 0
WRK_NOME: .space 31
.align 2
WRK_IDADE: .word 0
.align 2
WRK_DATA_NASC: .word 0
WRK_CARGO: .space 21
WRK_EMAIL: .space 51
.align 2
WRK_TELEFONE: .word 0
WRK_RUA: .space 51
WRK_CIDADE: .space 31
WRK_ESTADO: .space 3
.align 2
WRK_CEP: .word 0
.align 2
COPY002A_QUANT_REG: .word 0
_STR_0: .asciiz "S"
_STR_1: .asciiz "QUANTIDADE DE LIDOS REGISTROS MAIOR QUE 50"
_STR_2: .asciiz "N"
_STR_3: .asciiz "N"
_STR_4: .asciiz "============================================="
_STR_5: .asciiz "         CADASTRO DE USUÁRIO                 "
_STR_6: .asciiz "============================================="
_STR_7: .asciiz "Digite 'FIM' no campo Nome para sair."
_STR_8: .asciiz "Deseja inserir mais registros?"
_STR_9: .asciiz "Digite o Nome ou digite 'FIM' para sair"
_STR_10: .asciiz "Nome...........: "
_STR_11: .asciiz "S"
_STR_12: .asciiz "FIM"
_STR_13: .asciiz "Idade..........: "
_STR_14: .asciiz "S"
_STR_15: .asciiz "Data nasc......: "
_STR_16: .asciiz "S"
_STR_17: .asciiz "Cargo..........: "
_STR_18: .asciiz "E-mail.........: "
_STR_19: .asciiz "Telefone.......: "
_STR_20: .asciiz "Rua............: "
_STR_21: .asciiz "Cidade.........: "
_STR_22: .asciiz "Estado.........: "
_STR_23: .asciiz "CEP............: "
_STR_24: .asciiz "S"
_STR_25: .asciiz "S"
_STR_26: .asciiz "N"
_STR_27: .asciiz "S"
.align 2
COPY002A_COD: .word 0
.align 2
COPY002A_NOME: .word 0
.align 2
COPY002A_IDADE: .word 0
.align 2
COPY002A_DATA_NASC: .word 0
.align 2
COPY002A_CARGO: .word 0
.align 2
COPY002A_EMAIL: .word 0
.align 2
COPY002A_TELEFONE: .word 0
.align 2
COPY002A_RUA: .word 0
.align 2
COPY002A_CIDADE: .word 0
.align 2
COPY002A_ESTADO: .word 0
.align 2
COPY002A_CEP: .word 0
_STR_28: .asciiz "S"
_STR_29: .asciiz "N"
_STR_30: .asciiz "NOME INVALIDO"
_STR_31: .asciiz "FAVOR INFORMAR IDADE CORRETA"
_STR_32: .asciiz "N"
_STR_33: .asciiz "CADASTRO NAO PERMITIDO PARA MENORES DE 18"
_STR_34: .asciiz "N"
_STR_35: .asciiz "S"
_STR_36: .asciiz "DIA NAO INFORMADO"
_STR_37: .asciiz "N"
_STR_38: .asciiz "DIA INVALIDO"
_STR_39: .asciiz "N"
_STR_40: .asciiz "DIA INVALIDO"
_STR_41: .asciiz "N"
_STR_42: .asciiz "S"
_STR_43: .asciiz "MES NAO INFORMADO"
_STR_44: .asciiz "N"
_STR_45: .asciiz "MES INVALIDO"
_STR_46: .asciiz "N"
_STR_47: .asciiz "DIA INVALIDO"
_STR_48: .asciiz "N"
_STR_49: .asciiz "S"
_STR_50: .asciiz "MES INVALIDO"
_STR_51: .asciiz "N"
_STR_52: .asciiz "S"
_STR_53: .asciiz "ANO INVALIDO"
_STR_54: .asciiz "N"
_STR_55: .asciiz "ANO INVALIDO"
_STR_56: .asciiz "N"
_STR_57: .asciiz "S"
_STR_58: .asciiz "TAMANHO DO CAMPO CARGO EXCEDENTE"
_STR_59: .asciiz "EMAIL INVALIDO"
_STR_60: .asciiz "EMAIL INVALIDO"
_STR_61: .asciiz "EMAIL INVALIDO"
_STR_62: .asciiz "EMAIL INVALIDO"
_STR_63: .asciiz "DADOS CADASTRADOS COM SUCESSO!"

.text
.globl main
main:

L_0000_PROCESSAR:
    lw $t0, COPY002A_QUANT_REG
    li $t1, 50
    slt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_0
    lw $t0, COPY002A_QUANT_REG
    sw $t0, WRK_IND1
_LOOP_1:
    la $a0, WRK_FIM_CAD
    la $a1, _STR_0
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
    jal L_0001_OBTER_DADOS_TELA
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_1
_END_LOOP_1:
    j _ENDIF_0
_ELSE_0:
    la $a0, _STR_1
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_ENDIF_0:
    lw $t0, WRK_IND1
    sw $t0, COPY002A_QUANT_REG
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_9999_FINALIZAR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4

L_0000_END:
    jr $ra

L_0001_OBTER_DADOS_TELA:
    la $a0, WRK_AUXILIAR
    la $a1, _SPACE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_NOME_VALIDO
    la $a1, _STR_2
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_CONTEM_REG
    la $a1, _STR_3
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
    la $a0, _SPACE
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
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _SPACE
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_7
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j _ENDIF_2
_ELSE_2:
    la $a0, _SPACE
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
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
_ENDIF_2:
    la $a0, _STR_10
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_LOOP_3:
    la $a0, WRK_NOME_VALIDO
    la $a1, _STR_11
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
    bnez $t0, _END_LOOP_3
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0011_VALIDAR_NOME
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_3
_END_LOOP_3:
    la $a0, WRK_NOME
    la $a1, _SPACE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    sne $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, WRK_NOME
    la $a1, _STR_12
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    sne $t0, $v0, $zero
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
    beqz $t0, _ELSE_4
    li $t0, 0
    li $t2, 1
    add $t0, $t0, $t2
    lw $t1, WRK_IND1
    add $t1, $t1, $t0
    sw $t1, WRK_IND1
    la $a0, _STR_13
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_LOOP_5:
    la $a0, WRK_IDADE_VALIDA
    la $a1, _STR_14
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
    jal L_0012_VALIDAR_IDADE
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_5
_END_LOOP_5:
    la $a0, _STR_15
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_LOOP_6:
    la $a0, WRK_DATA_NASC_VALIDA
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
    bnez $t0, _END_LOOP_6
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0014_VALIDAR_DATA_NASC
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_6
_END_LOOP_6:
    la $a0, _STR_17
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0015_VALIDAR_CARGO
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, _STR_18
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0016_VALIDAR_EMAIL
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, _STR_19
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    sw $v0, WRK_TELEFONE
    la $a0, _STR_20
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_RUA
    li $a1, 51
    li $v0, 8
    syscall
    la $a0, WRK_RUA
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strip_nl
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, _STR_21
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_CIDADE
    li $a1, 31
    li $v0, 8
    syscall
    la $a0, WRK_CIDADE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strip_nl
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, _STR_22
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_ESTADO
    li $a1, 3
    li $v0, 8
    syscall
    la $a0, WRK_ESTADO
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strip_nl
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, _STR_23
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    sw $v0, WRK_CEP
    la $a0, WRK_CONTEM_REG
    la $a1, _STR_24
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_4
_ELSE_4:
    la $a0, WRK_FIM_CAD
    la $a1, _STR_25
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_CONTEM_REG
    la $a1, _STR_26
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_4:
    la $a0, WRK_CONTEM_REG
    la $a1, _STR_27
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
    beqz $t0, _ELSE_7
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0002_MOVER_DADOS
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ELSE_7:
_ENDIF_7:

L_0001_END:
    jr $ra

L_0002_MOVER_DADOS:
    lw $t0, WRK_IND1
    la $t7, COPY002A_COD
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)
    lw $t0, WRK_NOME
    la $t7, COPY002A_NOME
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)
    lw $t0, WRK_IDADE
    la $t7, COPY002A_IDADE
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)
    lw $t0, WRK_DATA_NASC
    la $t7, COPY002A_DATA_NASC
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)
    lw $t0, WRK_CARGO
    la $t7, COPY002A_CARGO
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)
    lw $t0, WRK_EMAIL
    la $t7, COPY002A_EMAIL
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)
    lw $t0, WRK_TELEFONE
    la $t7, COPY002A_TELEFONE
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)
    lw $t0, WRK_RUA
    la $t7, COPY002A_RUA
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)
    lw $t0, WRK_CIDADE
    la $t7, COPY002A_CIDADE
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)
    lw $t0, WRK_ESTADO
    la $t7, COPY002A_ESTADO
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)
    lw $t0, WRK_CEP
    la $t7, COPY002A_CEP
    lw $t8, WRK_IND1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)

L_0002_END:
    jr $ra

L_0011_VALIDAR_NOME:
    li $t0, 0
    sw $t0, WRK_CONTADOR
    la $a0, WRK_NOME
    li $a1, 31
    li $v0, 8
    syscall
    la $a0, WRK_NOME
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strip_nl
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    li $t0, 1
    sw $t0, WRK_IND2
_LOOP_8:
    lw $t0, WRK_IND2
    li $t1, 0
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _END_LOOP_8
    la $a0, WRK_CHAR_ATUAL
    la $a1, WRK_NOME
    lw $t8, WRK_IND2
    addi $t8, $t8, -1
    li $t9, 31
    mul $t8, $t8, $t9
    addu $a1, $a1, $t8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $t2, WRK_CHAR_ATUAL
    lb $t0, 0($t2)
    sge $t1, $t0, 48
    sle $t2, $t0, 57
    and $t0, $t1, $t2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_9
    li $t0, 0
    li $t2, 1
    add $t0, $t0, $t2
    lw $t1, WRK_CONTADOR
    add $t1, $t1, $t0
    sw $t1, WRK_CONTADOR
_ELSE_9:
_ENDIF_9:
    lw $t0, WRK_IND2
    li $t1, 1
    add $t0, $t0, $t1
    sw $t0, WRK_IND2
    j _LOOP_8
_END_LOOP_8:
    lw $t0, WRK_CONTADOR
    li $t1, 0
    seq $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_10
    la $a0, WRK_NOME_VALIDO
    la $a1, _STR_28
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_10
_ELSE_10:
    la $a0, WRK_NOME_VALIDO
    la $a1, _STR_29
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, _STR_30
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_ENDIF_10:

L_0011_END:
    jr $ra

L_0012_VALIDAR_IDADE:
    li $v0, 5
    syscall
    sw $v0, WRK_IDADE
    lw $t0, WRK_IDADE
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    li $t1, 0
    bne $t0, $t1, _EVAL_11_W0
    la $a0, _STR_31
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_IDADE_VALIDA
    la $a1, _STR_32
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _EVAL_11_END
_EVAL_11_W0:
    lw $t0, 0($sp)
    li $t1, 18
    bge $t0, $t1, _EVAL_11_W1
    la $a0, _STR_33
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_IDADE_VALIDA
    la $a1, _STR_34
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _EVAL_11_END
_EVAL_11_W1:
    la $a0, WRK_IDADE_VALIDA
    la $a1, _STR_35
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _EVAL_11_END
_EVAL_11_W2:
_EVAL_11_END:
    addiu $sp, $sp, 4

L_0012_END:
    jr $ra

L_0014_VALIDAR_DATA_NASC:
    la $a0, WRK_DATA_NASC_AUX
    li $a1, 64
    li $v0, 8
    syscall
    la $a0, WRK_DATA_NASC_AUX
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strip_nl
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, WRK_DATA_NASC_DD
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    li $t1, 0
    bne $t0, $t1, _EVAL_12_W0
    la $a0, _STR_36
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_DATA_NASC_VALIDA
    la $a1, _STR_37
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j L_0014_END
    j _EVAL_12_END
_EVAL_12_W0:
    lw $t0, 0($sp)
    li $t1, 31
    ble $t0, $t1, _EVAL_12_W1
    la $a0, _STR_38
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_DATA_NASC_VALIDA
    la $a1, _STR_39
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j L_0014_END
    j _EVAL_12_END
_EVAL_12_W1:
    j _EVAL_12_W2
    la $a0, _STR_40
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_DATA_NASC_VALIDA
    la $a1, _STR_41
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j L_0014_END
    j _EVAL_12_END
_EVAL_12_W2:
    la $a0, WRK_DATA_NASC_VALIDA
    la $a1, _STR_42
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _EVAL_12_END
_EVAL_12_W3:
_EVAL_12_END:
    addiu $sp, $sp, 4
    lw $t0, WRK_DATA_NASC_MM
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    li $t1, 0
    bne $t0, $t1, _EVAL_13_W0
    la $a0, _STR_43
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_DATA_NASC_VALIDA
    la $a1, _STR_44
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j L_0014_END
    j _EVAL_13_END
_EVAL_13_W0:
    lw $t0, 0($sp)
    li $t1, 12
    ble $t0, $t1, _EVAL_13_W1
    la $a0, _STR_45
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_DATA_NASC_VALIDA
    la $a1, _STR_46
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j L_0014_END
    j _EVAL_13_END
_EVAL_13_W1:
    lw $t0, 0($sp)
    li $t1, 2
    bne $t0, $t1, _EVAL_13_W2
    lw $t0, WRK_DATA_NASC_DD
    li $t1, 28
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_14
    la $a0, _STR_47
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_DATA_NASC_VALIDA
    la $a1, _STR_48
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j L_0014_END
    j _ENDIF_14
_ELSE_14:
    la $a0, WRK_DATA_NASC_VALIDA
    la $a1, _STR_49
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_14:
    j _EVAL_13_END
_EVAL_13_W2:
    j _EVAL_13_W3
    la $a0, _STR_50
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_DATA_NASC_VALIDA
    la $a1, _STR_51
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j L_0014_END
    j _EVAL_13_END
_EVAL_13_W3:
    la $a0, WRK_DATA_NASC_VALIDA
    la $a1, _STR_52
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _EVAL_13_END
_EVAL_13_W4:
_EVAL_13_END:
    addiu $sp, $sp, 4
    lw $t0, WRK_DATA_NASC_AAAA
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    li $t1, 0
    bne $t0, $t1, _EVAL_15_W0
    la $a0, _STR_53
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_DATA_NASC_VALIDA
    la $a1, _STR_54
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j L_0014_END
    j _EVAL_15_END
_EVAL_15_W0:
    j _EVAL_15_W1
    la $a0, _STR_55
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_DATA_NASC_VALIDA
    la $a1, _STR_56
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j L_0014_END
    j _EVAL_15_END
_EVAL_15_W1:
    la $a0, WRK_DATA_NASC_VALIDA
    la $a1, _STR_57
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _EVAL_15_END
_EVAL_15_W2:
_EVAL_15_END:
    addiu $sp, $sp, 4
    lw $t0, WRK_DATA_NASC_DD
    la $t7, WRK_DATA_NASC
    li $t8, 1
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)
    lw $t0, WRK_DATA_NASC_MM
    la $t7, WRK_DATA_NASC
    li $t8, 3
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)
    lw $t0, WRK_DATA_NASC_AAAA
    la $t7, WRK_DATA_NASC
    li $t8, 5
    addi $t8, $t8, -1
    li $t9, 4
    mul $t8, $t8, $t9
    addu $t7, $t7, $t8
    sw $t0, 0($t7)

L_0014_END:
    jr $ra

L_0015_VALIDAR_CARGO:
    la $a0, WRK_CARGO
    la $a1, _SPACE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    li $t0, 0
    sw $t0, WRK_TAMANHO
    la $a0, WRK_CARGO
    li $a1, 21
    li $v0, 8
    syscall
    la $a0, WRK_CARGO
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strip_nl
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    li $t0, 0
    li $t2, 0
    add $t0, $t0, $t2
    lw $t1, WRK_TAMANHO
    sub $t1, $t1, $t0
    sw $t1, WRK_TAMANHO
    lw $t0, WRK_TAMANHO
    li $t1, 20
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_16
    la $a0, _STR_58
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j L_0015_VALIDAR_CARGO
_ELSE_16:
_ENDIF_16:

L_0015_END:
    jr $ra

L_0016_VALIDAR_EMAIL:
    la $a0, WRK_EMAIL
    la $a1, _SPACE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    li $t0, 0
    sw $t0, WRK_TAMANHO
    la $a0, WRK_EMAIL
    li $a1, 51
    li $v0, 8
    syscall
    la $a0, WRK_EMAIL
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strip_nl
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_EMAIL
    la $a1, _SPACE
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    sne $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_17
    lw $t0, WRK_TAMANHO
    li $t1, 0
    seq $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_18
    la $a0, _STR_59
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j L_0016_VALIDAR_EMAIL
_ELSE_18:
_ENDIF_18:
    li $t0, 0
    sw $t0, WRK_TAMANHO
    lw $t0, WRK_TAMANHO
    li $t1, 0
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_19
    la $a0, _STR_60
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j L_0016_VALIDAR_EMAIL
_ELSE_19:
_ENDIF_19:
    li $t0, 0
    sw $t0, WRK_TAMANHO
    lw $t0, WRK_TAMANHO
    li $t1, 0
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_20
    la $a0, _STR_61
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j L_0016_VALIDAR_EMAIL
_ELSE_20:
_ENDIF_20:
    li $t0, 0
    sw $t0, WRK_TAMANHO
    lw $t0, WRK_TAMANHO
    li $t1, 0
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_21
    la $a0, _STR_62
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j L_0016_VALIDAR_EMAIL
_ELSE_21:
_ENDIF_21:
_ELSE_17:
_ENDIF_17:

L_0016_END:
    jr $ra

L_9999_FINALIZAR:
    lw $t0, COPY002A_QUANT_REG
    li $t1, 0
    sne $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_22
    la $a0, _STR_63
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_ELSE_22:
_ENDIF_22:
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
