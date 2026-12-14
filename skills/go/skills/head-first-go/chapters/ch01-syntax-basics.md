# Capítulo 1: Let's Get Going (Syntax Basics)

## Core Idea

Go nasceu no Google (2007, Griesemer, Pike e Thompson) para compilar rápido, ter código menos verboso, coleta de lixo, concorrência fácil e bom uso de múltiplos núcleos. O capítulo apresenta a anatomia de um arquivo Go, os tipos básicos, variáveis e as ferramentas do comando `go`.

## Key Concepts

- **Layout típico de um arquivo, nesta ordem**: cláusula `package`, declarações `import`, código (funções). `package main` é obrigatório para código executável, e o programa começa na função `main`.
- **Compilação estrita como ajuda**: importar pacote não usado ou declarar variável não usada é erro. O livro justifica isso como compilação mais rápida e detecção precoce de bugs.
- **Tipos básicos**: `int`, `float64`, `bool`, `string` (série de bytes, normalmente texto) e `rune` (um caractere Unicode, guardado como código numérico; literais com aspas simples).
- **Tipagem estática**: o compilador conhece os tipos antes da execução. Operações e comparações entre tipos diferentes não são permitidas; é preciso converter (`float64(x)`). Converter `float64` para `int` descarta a parte fracionária.
- **Variáveis**: `var nome tipo`, atribuição com `=`, declaração curta `:=` (a mais usada). Uma variável só guarda valores do tipo declarado.
- **Zero values**: `0` para numéricos, `""` para string, `false` para bool.
- **Nomes**: começam com letra; iniciais maiúsculas são exportadas (visíveis em outros pacotes), minúsculas são privadas ao pacote. Convenção camelCase.
- **Retorno de funções**: funções como `math.Floor` e `strings.Title` devolvem valor; é preciso usar o retorno (por exemplo passar para `fmt.Println`).
- **Ferramentas do comando `go`**: `go fmt` (formatação padrão), `go build` (gera executável), `go run` (compila e roda sem salvar binário), `go version`.

## Mental Models

- **O compilador como revisor**: as regras rígidas (sem import ou variável sem uso, sem ponto e vírgula, sem parênteses em `if`) existem para tirar discussão de estilo e pegar erro cedo.
- **Maiúscula é visibilidade**: não há `public` ou `private`; a capitalização do primeiro caractere decide.
- **"Breaking stuff is educational"**: quebrar o exemplo de propósito (apagar o `package`, renomear `main`, usar `fmt.println`) é a forma do livro de ensinar as regras.

## Anti-patterns

- Ignorar o retorno de funções que o produzem.
- Misturar tipos numéricos sem conversão explícita.
- Esquecer de rodar `go fmt` antes de compartilhar código.
- Reutilizar `:=` para a mesma variável no mesmo escopo (use `=`).

## Code Examples

```go
package main

import "fmt"

func main() {
	quantity := 4
	price := 2.75
	total := float64(quantity) * price // conversion needed: int * float64 is an error
	fmt.Println("Total:", total)
}
```

Comandos: `go fmt hello.go`, `go build hello.go` (gera `hello` ou `hello.exe`), `go run hello.go`.

## Key Takeaways

- Todo arquivo: `package`, `import`, código; execução começa em `main`.
- Estático e estrito: tipos não se misturam, o que não é usado não compila.
- Exportado = inicial maiúscula.
- Rode `go fmt` em todo código que for compartilhar.

## Connects To

- Cap 2 (condicionais, escopo), Cap 3 (funções próprias), Cap 4 (pacotes e exportação).
- Código de apoio: `chapter1/` do repositório head-first-go (hello, strings, runes, conversões).
