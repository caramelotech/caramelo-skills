# Capítulo 15: Responding to Requests (Web Apps)

## Core Idea

Escrever um servidor web com a biblioteca padrão `net/http`. O capítulo mostra como funciona o ciclo navegador, requisição, servidor e resposta, registra funções tratadoras por caminho e introduz funções como valores (first-class functions), base do `HandleFunc`.

## Key Concepts

- **Requisição e resposta**: o navegador envia uma requisição HTTP com um **caminho de recurso** (`/hello`); o servidor devolve uma resposta.
- **`http.ListenAndServe("localhost:8080", nil)`**: sobe o servidor na porta; bloqueia, então vem **depois** dos `HandleFunc`. `localhost` significa o próprio computador. Devolve um erro se não conseguir iniciar (trate com `log.Fatal`).
- **`http.HandleFunc(path, handler)`**: associa um caminho a uma função; pode ser chamado várias vezes.
- **Função tratadora (handler)**: assinatura `func(writer http.ResponseWriter, request *http.Request)`. `writer.Write([]byte("..."))` adiciona dados à resposta.
- **Funções de primeira classe**: funções podem ser passadas como argumento e guardadas em variáveis. Um **tipo função** inclui os tipos de parâmetros e retornos; chama-se a variável com parênteses.
- **Passando funções a funções**: `HandleFunc` recebe o handler como valor, e o nome da função é passado sem parênteses.

## Mental Models

- **Garçom e cardápio**: cada caminho é um prato; o handler é o cozinheiro que o prepara quando o pedido chega.
- **Função como dado**: registrar um handler é entregar uma função para o servidor chamar depois.

## Anti-patterns

- Chamar `ListenAndServe` antes dos `HandleFunc` (nunca chega a registrá-los).
- Passar `hello()` (resultado da chamada) em vez de `hello` (a função) ao `HandleFunc`.
- Ignorar o erro devolvido por `ListenAndServe`.

## Code Examples

```go
package main

import (
	"log"
	"net/http"
)

func viewHandler(writer http.ResponseWriter, request *http.Request) {
	message := []byte("Hello, web!")
	_, err := writer.Write(message)
	if err != nil {
		log.Fatal(err)
	}
}

func main() {
	http.HandleFunc("/hello", viewHandler) // function value, no parentheses
	err := http.ListenAndServe("localhost:8080", nil)
	log.Fatal(err)
}
```

Teste em `http://localhost:8080/hello`. `fmt.Fprintf(writer, "...")` também funciona, porque `ResponseWriter` é um `io.Writer`.

## Key Takeaways

- `HandleFunc` por caminho, `ListenAndServe` por último.
- Handler tem sempre `(http.ResponseWriter, *http.Request)`.
- Funções são valores, o que permite registrá-las.

## Connects To

- Cap 11 (`io.Writer` é interface), Cap 13 (cada requisição roda em sua goroutine), Cap 16 (templates e formulários).
- Código de apoio: `chapter15/hello.go`.
