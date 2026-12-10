# Testes diferenciais (GnuCOBOL x MIPS)

`run_diff_tests.sh` verifica se o MIPS gerado se comporta como o programa COBOL
de verdade. Cada programa é compilado pelo GnuCOBOL (`cobc`, a referência) e pelo
`cobolc`. Os dois rodam com a mesma entrada (o MIPS roda no MARS) e as saídas
são comparadas.

```bash
./run_diff_tests.sh exemplos3                  # uma pasta
./run_diff_tests.sh --loose exemplos exemplos2 # ignora zeros à esquerda / sinal +
./run_diff_tests.sh tests/funcoes/FUNCTST.cbl  # um arquivo
```

Resultado por programa:

| Status    | Significado                                                       |
|-----------|-------------------------------------------------------------------|
| `OK`      | mesma saída nos dois                                              |
| `DIFF`    | saídas diferentes; veja `tests/diff_results/<PROGRAMA>.diff`       |
| `TIMEOUT` | o MIPS não terminou em 10 s (laço infinito ou esperando entrada)  |
| `FAIL`    | o `cobolc` não compilou                                           |
| `SKIP`    | nem o GnuCOBOL compila (não é COBOL puro, subprograma com USING…) |

No `.diff`, linhas com `-` são do GnuCOBOL (o esperado) e linhas com `+` são do MIPS.

## Entrada (ACCEPT)

Programas que leem do teclado precisam de `tests/inputs/<PROGRAMA>.in`, com uma
resposta por linha, na ordem dos `ACCEPT`. Sem esse arquivo a entrada fica vazia.
Nesse caso o MARS quebra com `NullPointerException ... SystemIO.read...`, e esse
`DIFF` não significa erro do compilador.

## Arquivos

Programas que abrem arquivos (`OPEN INPUT`) só são comparáveis quando o arquivo
de dados existe. Sem ele, o GnuCOBOL para com `status = 35`.
