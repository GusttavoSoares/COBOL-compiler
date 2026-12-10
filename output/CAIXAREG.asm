.data
_NL: .asciiz "\n"
_SPACE: .asciiz " "
.align 2
_RETURN_CODE: .word 0
_READ_STATUS: .word 0
_IO_BUF: .space 256
.align 2
WRK_VALOR_ITEM1: .word 0
.align 2
WRK_VALOR_ITEM2: .word 0
.align 2
WRK_VALOR_ITEM3: .word 0
.align 2
WRK_DESCONTO: .word 0
.align 2
WRK_TOTAL_COMPRA: .word 0
.align 2
WRK_TOTAL_FINAL: .word 0
WRK_VALIDA_DESC: .asciiz "N"
WRK_VALIDA_ITEM: .asciiz "N"
WRK_VALIDA_VALDESC: .asciiz "N"
.align 2
WRK_MASCARA: .word 0
_STR_0: .asciiz "S"
_STR_1: .asciiz "N"
_STR_2: .asciiz "S"
_STR_3: .asciiz "N"
_STR_4: .asciiz "S"
_STR_5: .asciiz "DIGITE O VALOR DO ITEM 1"
_STR_6: .asciiz "VALOR DO ITEM 1 ZERADO"
_STR_7: .asciiz "N"
_STR_8: .asciiz "S"
_STR_9: .asciiz "DIGITE O VALOR DO ITEM 2"
_STR_10: .asciiz "VALOR DO ITEM 2 ZERADO"
_STR_11: .asciiz "N"
_STR_12: .asciiz "S"
_STR_13: .asciiz "DIGITE O VALOR DO ITEM 3"
_STR_14: .asciiz "VALOR DO ITEM 3 ZERADO"
_STR_15: .asciiz "N"
_STR_16: .asciiz "S"
_STR_17: .asciiz "VALOR TOTAL DA COMPRA: "
_STR_18: .asciiz "DESEJA DAR DESCONTO (S)SIM OU (N)NAO"
_STR_19: .asciiz "S"
_STR_20: .asciiz "S"
_STR_21: .asciiz "DIGITE O VALOR DO DESCONTO"
_STR_22: .asciiz "S"
_STR_23: .asciiz "N"
_STR_24: .asciiz "**----------------------------------**"
_STR_25: .asciiz "** VALOR DO ITEM 1.......: "
_STR_26: .asciiz "** VALOR DO ITEM 2.......: "
_STR_27: .asciiz "** VALOR DO ITEM 3.......: "
_STR_28: .asciiz "**-------------------------"
_STR_29: .asciiz "** VALOR TOTAL DA COMPRA.: "
_STR_30: .asciiz "** VALOR DO DESCONTO.....:-"
_STR_31: .asciiz "**-------------------------"
_STR_32: .asciiz "** VALOR TOTAL FINAL.....: "
_STR_33: .asciiz "**----------------------------------**"
_STR_34: .asciiz "FIM DE PROGRAMA"

.text
.globl main
main:

L_0000_PROCESSAR:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0001_INSERIR_VALOR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0002_CALCULA_COMPRA
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0003_CALCULA_DESCONTO
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0004_TOTALIZADOR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_9999_FINALIZAR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4

L_0000_END:
    jr $ra

L_0001_INSERIR_VALOR:
_LOOP_0:
    la $a0, WRK_VALIDA_ITEM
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
    bnez $t0, _END_LOOP_0
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0011_INSERIR_VALOR1
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_0
_END_LOOP_0:
    la $a0, WRK_VALIDA_ITEM
    la $a1, _STR_1
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_LOOP_1:
    la $a0, WRK_VALIDA_ITEM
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
    bnez $t0, _END_LOOP_1
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0021_INSERIR_VALOR2
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_1
_END_LOOP_1:
    la $a0, WRK_VALIDA_ITEM
    la $a1, _STR_3
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_LOOP_2:
    la $a0, WRK_VALIDA_ITEM
    la $a1, _STR_4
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
    bnez $t0, _END_LOOP_2
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0031_INSERIR_VALOR3
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_2
_END_LOOP_2:

L_0001_END:
    jr $ra

L_0011_INSERIR_VALOR1:
    la $a0, _STR_5
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    sw $v0, WRK_VALOR_ITEM1
    lw $t0, WRK_VALOR_ITEM1
    li $t1, 0
    seq $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_3
    la $a0, _STR_6
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_VALIDA_ITEM
    la $a1, _STR_7
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_3
_ELSE_3:
    la $a0, WRK_VALIDA_ITEM
    la $a1, _STR_8
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_3:

L_0011_END:
    jr $ra

L_0021_INSERIR_VALOR2:
    la $a0, _STR_9
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    sw $v0, WRK_VALOR_ITEM2
    lw $t0, WRK_VALOR_ITEM2
    li $t1, 0
    seq $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_4
    la $a0, _STR_10
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_VALIDA_ITEM
    la $a1, _STR_11
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_4
_ELSE_4:
    la $a0, WRK_VALIDA_ITEM
    la $a1, _STR_12
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_4:

L_0021_END:
    jr $ra

L_0031_INSERIR_VALOR3:
    la $a0, _STR_13
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    sw $v0, WRK_VALOR_ITEM3
    lw $t0, WRK_VALOR_ITEM3
    li $t1, 0
    seq $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_5
    la $a0, _STR_14
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_VALIDA_ITEM
    la $a1, _STR_15
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_5
_ELSE_5:
    la $a0, WRK_VALIDA_ITEM
    la $a1, _STR_16
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_5:

L_0031_END:
    jr $ra

L_0002_CALCULA_COMPRA:
    li $t0, 0
    lw $t2, WRK_VALOR_ITEM1
    add $t0, $t0, $t2
    lw $t1, WRK_TOTAL_COMPRA
    add $t1, $t1, $t0
    sw $t1, WRK_TOTAL_COMPRA
    li $t0, 0
    lw $t2, WRK_VALOR_ITEM2
    add $t0, $t0, $t2
    lw $t1, WRK_TOTAL_COMPRA
    add $t1, $t1, $t0
    sw $t1, WRK_TOTAL_COMPRA
    li $t0, 0
    lw $t2, WRK_VALOR_ITEM3
    add $t0, $t0, $t2
    lw $t1, WRK_TOTAL_COMPRA
    add $t1, $t1, $t0
    sw $t1, WRK_TOTAL_COMPRA
    la $a0, _STR_17
    li $v0, 4
    syscall
    lw $a0, WRK_TOTAL_COMPRA
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall

L_0002_END:
    jr $ra

L_0003_CALCULA_DESCONTO:
    la $a0, _STR_18
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_VALIDA_DESC
    li $a1, 2
    li $v0, 8
    syscall
    la $a0, WRK_VALIDA_DESC
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strip_nl
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, WRK_VALIDA_DESC
    la $a1, _STR_19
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
    beqz $t0, _ELSE_6
_LOOP_7:
    la $a0, WRK_VALIDA_VALDESC
    la $a1, _STR_20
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
    jal L_0033_VALIDA_DESCONTO
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_7
_END_LOOP_7:
    lw $t0, WRK_TOTAL_COMPRA
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, WRK_DESCONTO
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    sub $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    sw $t0, WRK_TOTAL_FINAL
    j _ENDIF_6
_ELSE_6:
    lw $t0, WRK_TOTAL_COMPRA
    sw $t0, WRK_TOTAL_FINAL
_ENDIF_6:

L_0003_END:
    jr $ra

L_0033_VALIDA_DESCONTO:
    la $a0, _STR_21
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    sw $v0, WRK_DESCONTO
    lw $t0, WRK_DESCONTO
    li $t1, 0
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_8
    la $a0, WRK_VALIDA_VALDESC
    la $a1, _STR_22
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_8
_ELSE_8:
    la $a0, WRK_VALIDA_VALDESC
    la $a1, _STR_23
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_8:

L_0033_END:
    jr $ra

L_0004_TOTALIZADOR:
    la $a0, _STR_24
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    lw $t0, WRK_VALOR_ITEM1
    sw $t0, WRK_MASCARA
    la $a0, _STR_25
    li $v0, 4
    syscall
    lw $a0, WRK_MASCARA
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    lw $t0, WRK_VALOR_ITEM2
    sw $t0, WRK_MASCARA
    la $a0, _STR_26
    li $v0, 4
    syscall
    lw $a0, WRK_MASCARA
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    lw $t0, WRK_VALOR_ITEM3
    sw $t0, WRK_MASCARA
    la $a0, _STR_27
    li $v0, 4
    syscall
    lw $a0, WRK_MASCARA
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_28
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    lw $t0, WRK_TOTAL_COMPRA
    sw $t0, WRK_MASCARA
    la $a0, _STR_29
    li $v0, 4
    syscall
    lw $a0, WRK_MASCARA
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    lw $t0, WRK_DESCONTO
    sw $t0, WRK_MASCARA
    la $a0, _STR_30
    li $v0, 4
    syscall
    lw $a0, WRK_MASCARA
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_31
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    lw $t0, WRK_TOTAL_FINAL
    sw $t0, WRK_MASCARA
    la $a0, _STR_32
    li $v0, 4
    syscall
    lw $a0, WRK_MASCARA
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_33
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall

L_0004_END:
    jr $ra

L_9999_FINALIZAR:
    la $a0, _STR_34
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
