.data
_NL: .asciiz "\n"
_SPACE: .asciiz " "
.align 2
_RETURN_CODE: .word 0
_READ_STATUS: .word 0
_IO_BUF: .space 256
.align 2
SQLCODE: .word 0
WS_NOME: .space 51
.align 2
WS_IDADE: .word 0
_STR_0: .asciiz "Conectando ao banco..."
_STR_1: .asciiz "Erro ao conectar: "
_STR_2: .asciiz "Conectado. Lendo dados..."
_STR_3: .asciiz "Nome: "
_STR_4: .asciiz "Idade: "

.text
.globl main
main:
    la $a0, _STR_0
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    lw $t0, SQLCODE
    li $t1, 0
    sne $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_0
    la $a0, _STR_1
    li $v0, 4
    syscall
    lw $a0, SQLCODE
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 10
    syscall
_ELSE_0:
_ENDIF_0:
    la $a0, _STR_2
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_3
    li $v0, 4
    syscall
    la $a0, WS_NOME
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_4
    li $v0, 4
    syscall
    lw $a0, WS_IDADE
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 10
    syscall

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
