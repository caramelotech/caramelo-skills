# Padrões e técnicas

Idiomas de Go ensinados no livro, na ordem em que aparecem. Cada um aponta o capítulo.

## Erros e limpeza

- **Retorno `(valor, error)` com guarda no começo** (Cap 3): valida entrada, `return 0, fmt.Errorf(...)` cedo, `return v, nil` no sucesso. O chamador testa `err != nil` antes de usar o valor.
- **`check(err)` auxiliar** (Cap 16): `if err != nil { log.Fatal(err) }` em programas pequenos; em serviços, devolva o erro.
- **`defer` logo após abrir** (Cap 12): `file, err := os.Open(...)`, depois `defer file.Close()`.
- **`defer` + `recover` perto do `main`** (Cap 12): transforma panic em mensagem controlada; reinstaure com `panic(p)` se o tipo for inesperado.

## Dados

- **`for _, v := range coleção`** (Cap 5 a 7): iteração segura sobre arrays, slices, maps.
- **`s = append(s, x)`** (Cap 6): sempre guarde o retorno.
- **Contagem com map** (Cap 7): `counts[key]++` aproveitando o zero value.
- **Existência com `comma ok`** (Cap 7): `_, ok := m[key]`.
- **Literais com nome de campo** (Cap 8): `T{Campo: valor}`.
- **Struct por ponteiro** (Cap 8): `func f(s *T)` quando altera ou é grande.
- **Tipo definido por unidade** (Cap 9): `type Liters float64` com método `ToGallons()`.

## Estrutura

- **Pacote por responsabilidade** (Cap 4): diretório, nome curto em minúsculas, API exportada com doc.
- **Setter validando + getter sem `Get`** (Cap 10): `SetMonth(m int) error` e `Month() int`.
- **Embedding para reuso** (Cap 10): métodos exportados do tipo interno são promovidos.
- **Interface pequena no consumidor** (Cap 11): `Player` com `Play` e `Stop`; `v, ok := x.(T)` quando precisa do concreto.
- **Variádica** (Cap 6): `f(nums ...float64)` e `f(s...)`.

## Concorrência

- **Fan-out / fan-in com channel** (Cap 13): uma goroutine por tarefa, `chan Resultado` único, ler `len(tarefas)` mensagens.
- **Channel como sincronização** (Cap 13): o envio bloqueia até haver recebimento; um buffer folga a espera (Apêndice B).

## Testes

- **Teste dirigido por tabela** (Cap 14): `[]struct{ in; want }` percorrido em loop com mensagem `got`/`want` usando `%#v`.
- **Rodar subconjunto**: `go test -run Nome`; todos: `go test ./...`.
- **TDD**: teste que falha, correção, teste que passa; todo bug ganha caso na tabela.

## Web

- **`HandleFunc` antes de `ListenAndServe`** (Cap 15).
- **Template + struct de dados + `Execute(writer, data)`** (Cap 16) com `html/template`.
- **Post/Redirect/Get**: formulário em POST, `http.Redirect` para a listagem (Cap 16).

## Padrões de projeto em Go (repositório complementar)

Veja `design-patterns.md` para a tradução dos padrões do livro Head First Design Patterns para Go.
