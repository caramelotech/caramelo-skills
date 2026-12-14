# Capítulo 14: Code Quality Control (Automated Testing)

## Core Idea

Testes automatizados rodam o código com entradas conhecidas e comparam com o resultado esperado. O exemplo é `JoinWithCommas`, que junta uma lista em prosa ("maçã, laranja, and pera"), com bugs que os testes revelam e ajudam a corrigir.

## Key Concepts

- **Por que testar**: ao mexer no código, é fácil introduzir bugs sem perceber; testes automáticos detectam regressões rápido.
- **`go test`**: procura arquivos terminados em `_test.go` no pacote. Colocar o teste no **mesmo pacote** dá acesso a tipos e funções não exportados.
- **Funções de teste**: nome começa com `Test` e recebem um único parâmetro `*testing.T`. Importe o pacote `testing`.
- **Reportar falha**: `t.Error(msg)` e `t.Errorf(format, ...)` marcam falha e seguem; o teste passa se nenhum método de falha for chamado.
- **Funções auxiliares**: funções num `_test.go` que não começam com `Test` não são executadas pelo `go test`, servem de helpers (por exemplo, montar a mensagem de erro).
- **Mensagem útil**: mostre a entrada com `%#v`, o valor obtido (`got`) e o esperado (`want`).
- **Rodar um subconjunto**: `go test -run Elements` executa só os testes cujo nome casa; `-v` lista cada teste.
- **TDD (test-driven development)**: escrever o teste antes do código; o teste falha, você corrige, ele passa.
- **Testes dirigidos por tabela (table-driven)**: uma slice de structs com entradas e saídas esperadas percorrida em um loop, o que evita funções repetidas.
- **Bug por teste**: a entrada com slice vazia causava panic; um novo caso na tabela reproduz o problema e confirma a correção.

## Mental Models

- **Rede de segurança**: cada teste é uma garantia permanente sobre um comportamento.
- **Tabela como especificação**: as linhas da tabela documentam os casos suportados.

## Anti-patterns

- Testes com mensagem de falha vaga (`"failed"`).
- Copiar uma função de teste por caso em vez de usar tabela.
- Testar só o caminho feliz e esquecer vazio, um elemento e limites.
- Corrigir bug sem escrever o teste que o reproduz.

## Code Examples

```go
package prose

import (
	"fmt"
	"testing"
)

type testData struct {
	list []string
	want string
}

func TestJoinWithCommas(t *testing.T) {
	tests := []testData{
		{list: []string{}, want: ""},
		{list: []string{"apple"}, want: "apple"},
		{list: []string{"apple", "orange"}, want: "apple and orange"},
		{list: []string{"apple", "orange", "pear"}, want: "apple, orange, and pear"},
	}
	for _, test := range tests {
		got := JoinWithCommas(test.list)
		if got != test.want {
			t.Error(errorString(test.list, got, test.want))
		}
	}
}

func errorString(list []string, got, want string) string {
	return fmt.Sprintf("JoinWithCommas(%#v) = %q, want %q", list, got, want)
}
```

Execução: `go test` (pacote atual), `go test -v`, `go test ./...`.

## Notas de precisão

`t.Run(nome, func(t *testing.T){...})` cria subtestes por linha da tabela e é o padrão atual; o livro não o apresenta. Para comparar structs e slices use `reflect.DeepEqual` ou `cmp.Diff`.

## Key Takeaways

- Teste no mesmo pacote, nomeie `TestXxx`, receba `*testing.T`.
- Tabelas de casos, com `got` e `want` na mensagem.
- Todo bug encontrado ganha um teste.

## Connects To

- Cap 2 e 3 (erros), Cap 4 (testes ficam junto do pacote), Cap 11 (interfaces facilitam isolar dependências nos testes).
- Código de apoio: `chapter14/join.go` e `chapter14/join_test.go` (o código do repositório preserva o bug do exemplo, com `", and"` sem espaço, que o capítulo corrige).
