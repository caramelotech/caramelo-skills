# Capítulo 2: Which Code Runs Next? (Conditionals and Loops)

## Core Idea

Controle de fluxo com `if` e `for`, tratamento de erro por valor de retorno e a regra de escopo por blocos. O capítulo constrói dois programas: um verificador de nota (aprovado ou reprovado) e um jogo de adivinhar número.

## Key Concepts

- **Métodos**: funções associadas a valores de um tipo, chamadas com ponto (`now.Year()`, `replacer.Replace(s)`). Detalhados no Cap 9.
- **Comentários**: `//` de linha e `/* */` de bloco; é convenção descrever o programa no topo.
- **Múltiplos retornos**: o uso mais comum é devolver o resultado e um `error`. Variável declarada e não usada não compila.
- **Identificador em branco `_`**: descarta um valor. Ignorar o erro com `_` é arriscado porque a falha passa em silêncio.
- **Tratar o erro**: `if err != nil { log.Fatal(err) }`. `nil` significa "nada ali", ou seja, sem erro. `log.Fatal` registra e encerra o programa.
- **Condicionais**: `if`, `else if`, `else`; sem parênteses ao redor da condição (o `go fmt` os remove). Operadores `!`, `&&`, `||`.
- **Sombreamento (shadowing)**: não nomeie variável como tipo, função ou pacote (`error`, `int`, `append`, `fmt`). Use `err` para erros.
- **Conversão de string para número**: `strings.TrimSpace` remove o `\n` da entrada; `strconv.ParseFloat(s, 64)` e `strconv.Atoi(s)` convertem e devolvem erro.
- **Blocos e escopo**: o escopo de uma variável é o bloco onde foi declarada e os blocos aninhados. Declarar `status` dentro do `if` a torna invisível depois dele; declare no bloco da função e use `=` (não `:=`) nos blocos internos.
- **Declaração curta com variável repetida**: basta uma variável nova na lista para `:=` ser válido; as existentes são atribuídas.
- **Import path x nome do pacote**: `"math/rand"` é o caminho, `rand` é o nome; por convenção o último segmento do caminho é o nome.
- **Loops**: só existe `for`. Forma com init, condição e post; init e post são opcionais; `++`, `--`, `+=`, `-=`. `break` sai do loop, `continue` pula para a próxima iteração. Variáveis do init e do bloco ficam no escopo do loop.
- **Aleatoriedade**: `rand.Intn(n)` devolve `0..n-1`; sem semente o resultado se repete. O livro usa `rand.Seed(time.Now().Unix())`.

## Mental Models

- **Erro é valor**: quem chama decide o que fazer; o compilador o obriga a olhar.
- **Declare no escopo mais externo que for necessário**: variável que precisa sobreviver ao `if` ou ao `for` sobe um bloco, como o `success` do jogo.
- **Requisitos como lista de tarefas**: o jogo é construído um requisito por vez (sortear, ler palpite, comparar, repetir, parar ao acertar, revelar o alvo).

## Anti-patterns

- `_` para ignorar erro de entrada.
- Declarar com `:=` dentro de um bloco quando a variável é usada fora dele.
- Comparar string com número sem converter.
- Loop sem condição de saída alcançável.
- Chamar a variável de `error`.

## Code Examples

```go
package main

import (
	"bufio"
	"fmt"
	"log"
	"os"
	"strconv"
	"strings"
)

func main() {
	fmt.Print("Enter a grade: ")
	reader := bufio.NewReader(os.Stdin)
	input, err := reader.ReadString('\n')
	if err != nil {
		log.Fatal(err)
	}
	grade, err := strconv.ParseFloat(strings.TrimSpace(input), 64)
	if err != nil {
		log.Fatal(err)
	}
	var status string // declared here so it stays in scope after the if
	if grade >= 60 {
		status = "passing"
	} else {
		status = "failing"
	}
	fmt.Println("A grade of", grade, "is", status)
}
```

Jogo de adivinhar: `for guesses := 10; guesses > 0; guesses-- { ... break ... }` com uma flag `success` declarada antes do loop (código completo em `chapter2/guess.go` do repositório de apoio).

## Notas de precisão

- `rand.Seed` está obsoleto desde o Go 1.20; o gerador global já vem com semente aleatória. Em código novo não é necessário chamar `Seed`.

## Key Takeaways

- Trate sempre o erro de funções que o devolvem; use `_` só quando ignorar for realmente seguro.
- Escopo é por bloco; declare a variável no bloco que a enxerga por inteiro.
- Um único `for` cobre todos os loops.

## Connects To

- Cap 1 (tipos e conversões), Cap 3 (funções e `error`), Cap 12 (falhas), Cap 14 (testes).
