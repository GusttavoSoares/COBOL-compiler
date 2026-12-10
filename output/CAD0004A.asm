.data
_NL: .asciiz "\n"
_SPACE: .asciiz " "
.align 2
_RETURN_CODE: .word 0
_READ_STATUS: .word 0
_IO_BUF: .space 256
_FPATH_ARQUIVO_CADASTRO: .asciiz "CADASTRO.dat"
.align 2
_FD_ARQUIVO_CADASTRO: .word -1
.align 2
REGISTRO_CADASTRO: .space 128
NOME: .space 31
.align 2
IDADE: .word 0
CPF: .space 15
WRK_CONTINUAR: .asciiz "S"
WRK_NOME: .space 31
.align 2
WRK_IDADE: .word 0
WRK_CPF: .space 15
_STR_0: .asciiz "N"
_STR_1: .asciiz "DIGITE O NOME: "
_STR_2: .asciiz "DIGITE A IDADE: "
_STR_3: .asciiz "DIGITE O CPF (FORMATO 000.000.000-00): "
_STR_4: .asciiz "DESEJA CADASTRAR OUTRA PESSOA? (S/N)"

.text
.globl main
main:

L_0001_PROCESSAR:
    la $a0, _FPATH_ARQUIVO_CADASTRO
    li $a1, 1
    li $a2, 0
    li $v0, 13
    syscall
    sw $v0, _FD_ARQUIVO_CADASTRO
_LOOP_0:
    la $a0, WRK_CONTINUAR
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
    jal L_0002_CADASTRAR_REG
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_0
_END_LOOP_0:
    lw $a0, _FD_ARQUIVO_CADASTRO
    li $v0, 16
    syscall
    li $v0, 10
    syscall

L_0001_END:
    jr $ra

L_0002_CADASTRAR_REG:
    la $a0, _STR_1
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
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
    la $a0, _STR_2
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    sw $v0, WRK_IDADE
    la $a0, _STR_3
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_CPF
    li $a1, 15
    li $v0, 8
    syscall
    la $a0, WRK_CPF
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strip_nl
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, NOME
    la $a1, WRK_NOME
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, WRK_IDADE
    sw $t0, IDADE
    la $a0, CPF
    la $a1, WRK_CPF
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a1, REGISTRO_CADASTRO
    li $a0, 1
    li $a2, 128
    li $v0, 15
    syscall
    la $a0, _STR_4
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_CONTINUAR
    li $a1, 2
    li $v0, 8
    syscall
    la $a0, WRK_CONTINUAR
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strip_nl
    lw $ra, 0($sp)
    addiu $sp, $sp, 4

L_0002_END:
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
