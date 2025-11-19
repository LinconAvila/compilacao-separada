# Compilação Separada em C

Projeto demonstrando modularização e compilação separada em C, com múltiplos módulos, headers com protótipos, Makefile com dependências e execução via `make`.

## Requisitos do trabalho (checklist)

- [x] Pelo menos 4 novos módulos além de `soma` e `subtrai`: `fatorial`, `maximo`, `minimo`, `potencia`
- [x] Cada módulo com separação correta: `.h` com protótipos e `.c` com implementação
- [x] Include guards corretos em todos os `.h` (por exemplo, `#ifndef FATORIAL_H` … `#endif`)
- [x] `main.c` modificado para usar todas as funções e imprimir todos os resultados
- [x] `main.c` inclui apenas headers (`.h`), nunca arquivos `.c`
- [x] Makefile atualizado: `SRCS` completo e regras de dependência para todos os `.o`
- [x] Compilação bem-sucedida sem erros
- [x] Compilação sem warnings (flags `-Wall -Wextra -pedantic -std=c11` habilitadas)
- [x] Executável funciona corretamente e imprime todos os resultados
- [x] Repositório público no GitHub com estrutura limpa e README claro

## Operações implementadas

- Soma: adição de dois inteiros (`soma`)
- Subtração: subtração de dois inteiros (`subtrai`)
- Fatorial: fatorial de inteiro não-negativo (`fatorial`)
- Máximo: maior entre dois valores (`maximo`)
- Mínimo: menor entre dois valores (`minimo`)
- Potência: exponenciação inteira (`potencia`)

Cada `.h` expõe os protótipos e possui include guard; cada `.c` implementa as funções e inclui apenas seu respectivo `.h`.

## Estrutura do projeto

```
compilacao-separada/
├── Makefile
├── main.c
├── soma.c / soma.h
├── subtrai.c / subtrai.h
├── fatorial.c / fatorial.h
├── maximo.c / maximo.h
├── minimo.c / minimo.h
├── potencia.c / potencia.h
└── README.md
```

## Como compilar e executar

Pré-requisitos: `gcc` e `make`.

- Windows (recomendado usar Git Bash, MSYS2 ou WSL para suportar `make` e `rm`):
  ```
  make
  make run
  ```
- Linux/macOS:
  ```
  make
  make run
  ```

Limpar artefatos:
```
make clean
```

Flags usadas no Makefile:
```
-Wall -Wextra -pedantic -std=c11
```

## Exemplo de saída

A saída depende dos valores testados em `main.c`. Exemplo ilustrativo:
```
soma(3, 5) = 8
subtrai(10, 3) = 7
fatorial(5) = 120
maximo(7, 9) = 9
minimo(7, 9) = 7
potencia(2, 10) = 1024
```


## Licença
MIT License