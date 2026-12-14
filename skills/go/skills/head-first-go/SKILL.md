---
name: head-first-go
description: "Base de conhecimento do livro \"Head First Go\" de Jay McGavren (O'Reilly, 2019), com código de apoio dos repositórios head-first-go e head-first-design-patterns-in-golang. Use para aprender ou ensinar Go desde o início e revisar fundamentos: sintaxe, tipos, condicionais e loops, funções, ponteiros, pacotes, arrays, slices, maps, structs, tipos definidos e métodos, encapsulamento e embedding, interfaces, erros, defer, panic e recover, goroutines e channels, testes automatizados, servidor web com net/http e templates HTML, além de padrões de projeto em Go."
allowed-tools:
  - Read(~/.claude/plugins/**/caramelo-skills/**)
---

<!-- argument-hint: [tópico, conceito ou número do capítulo] -->

# Head First Go
**Autor**: Jay McGavren | **Capítulos**: 16 + 2 apêndices | **Gerada em**: 2026-12-14

## Como usar

- **Sem argumento**: use as regras e os frameworks abaixo.
- **Com tópico** (`slices`, `interfaces`, `defer`, `goroutine`): consulte o índice de tópicos e leia o capítulo indicado antes de responder.
- **Com capítulo** (`ch11`): leia `chapters/ch11-*.md`.
- **Com padrões de projeto** (Strategy, Observer, Decorator, Factory, Command, Adapter, Facade): leia `design-patterns.md`.

Os capítulos trazem "Notas de precisão" onde o livro (2019) está desatualizado: modelo GOPATH, `rand.Seed`, `ioutil`, ausência de `sync` e `select`. Confira antes de copiar código para projetos novos.

## Núcleo: regras de Go segundo o livro

**Anatomia e rigor (Cap 1, 2)**
- Todo arquivo: `package`, `import`, código; o programa começa em `main`. Import ou variável sem uso não compila.
- Tipagem estática: converta explicitamente (`float64(x)`), `:=` para declarar, zero values (`0`, `""`, `false`, `nil`).
- Inicial maiúscula exporta; `go fmt` em tudo que for compartilhado.
- Só existe `for`; escopo é por bloco, então declare no bloco que enxerga todo o uso.

**Funções, erros e ponteiros (Cap 3, 12)**
- Retorne `(valor, error)`; valide no começo e saia cedo; nunca use o valor se `err != nil`.
- Argumentos são copiados: use ponteiro (`*T`, `&x`) para alterar o original.
- `defer` limpa recursos em qualquer saída; `panic` só para o inesperado; `recover` dentro de `defer`.

**Coleções e tipos (Cap 5 a 10)**
- Prefira slice a array; guarde o retorno de `append`; slices compartilham o array subjacente.
- Map: `make` antes de escrever, `v, ok := m[k]` para existência, sem ordem garantida.
- Struct agrupa campos; tipo definido dá unidade e métodos; receptor ponteiro para alterar.
- Encapsule com campos minúsculos, `SetX` validando e `X()` sem `Get`; embedding promove métodos.

**Interfaces (Cap 11)**
- Descrevem o que o valor faz, satisfação implícita, interface pequena onde é consumida; `v, ok := x.(T)`. `error` e `Stringer` são as principais.

**Concorrência (Cap 13)**
- `go f()` inicia; channel entrega o resultado e sincroniza; nunca conte com a ordem; `main` terminando encerra tudo.

**Qualidade e web (Cap 14 a 16)**
- Testes `_test.go` com `TestXxx(t *testing.T)`, tabelas de casos, mensagem `got`/`want`.
- `HandleFunc` antes de `ListenAndServe`; `html/template` (escape automático); POST, depois redirect.

## Índice de capítulos

| Cap | Título | Principais conceitos |
|---|---|---|
| [ch01](chapters/ch01-syntax-basics.md) | Syntax Basics | Pacote e import, tipos, variáveis, `go` tools |
| [ch02](chapters/ch02-conditionals-and-loops.md) | Conditionals and Loops | `if`, `for`, erros, escopo |
| [ch03](chapters/ch03-functions.md) | Functions | Parâmetros, retornos, `error`, ponteiros, `Printf` |
| [ch04](chapters/ch04-packages.md) | Packages | Pacotes, exportação, import path, doc |
| [ch05](chapters/ch05-arrays.md) | Arrays | Arrays, `range`, ler arquivo |
| [ch06](chapters/ch06-slices.md) | Slices | `append`, array subjacente, `os.Args`, variádicas |
| [ch07](chapters/ch07-maps.md) | Maps | `make`, comma ok, `delete`, contagem |
| [ch08](chapters/ch08-structs.md) | Structs | Campos, ponteiros, literais, embedding |
| [ch09](chapters/ch09-defined-types.md) | Defined Types | Tipos definidos, métodos, receptores |
| [ch10](chapters/ch10-encapsulation-and-embedding.md) | Encapsulation and Embedding | Setters, getters, validação, promoção |
| [ch11](chapters/ch11-interfaces.md) | Interfaces | Satisfação implícita, type assertion, `error`, `Stringer` |
| [ch12](chapters/ch12-recovering-from-failure.md) | Recovering from Failure | `defer`, recursão, `panic`, `recover` |
| [ch13](chapters/ch13-goroutines-and-channels.md) | Goroutines and Channels | `go`, channels, sincronização |
| [ch14](chapters/ch14-automated-testing.md) | Automated Testing | `go test`, tabelas, TDD |
| [ch15](chapters/ch15-web-apps.md) | Web Apps | `net/http`, handlers, funções como valores |
| [ch16](chapters/ch16-html-templates.md) | HTML Templates | Templates, formulários, GET e POST, redirect |
| [apêndices](chapters/ch17-appendices.md) | Appendices A e B | `os.OpenFile`, bits, `switch`, runes, canais com buffer |

## Índice de tópicos

- **Aleatoriedade** → ch02
- **Arrays, slices, maps** → ch05, ch06, ch07
- **Buffered channels** → apêndices
- **Channels, goroutines** → ch13
- **Constantes** → ch04
- **Conversões de tipo** → ch01, ch09
- **`defer`, `panic`, `recover`** → ch12
- **Embedding** → ch08, ch10
- **Erros (`error`)** → ch02, ch03, ch11, ch12
- **Formatação (`Printf`, `%v`, `%#v`)** → ch03
- **Funções variádicas** → ch06
- **Handlers HTTP** → ch15
- **Interfaces, type assertion** → ch11
- **Métodos, receptores** → ch09
- **Padrões de projeto** → design-patterns.md
- **Ponteiros** → ch03, ch08, ch09
- **Runes, UTF-8** → ch01, apêndices
- **`switch`** → apêndices
- **Templates, formulários** → ch16
- **Testes** → ch14

## Arquivos de apoio

- [glossary.md](glossary.md) - termos com definição e capítulo
- [patterns.md](patterns.md) - idiomas e técnicas
- [cheatsheet.md](cheatsheet.md) - tabelas de decisão e smells
- [design-patterns.md](design-patterns.md) - padrões do repositório head-first-design-patterns-in-golang

## Escopo e limites

Livro introdutório de 2019; não cobre módulos Go, `context`, `sync`, `select`, generics nem `slog`, e o capítulo 4 usa GOPATH. O texto foi extraído do PDF (829 páginas) em modo rápido, por isso trechos de código e figuras do livro não foram lidos; o código vem dos repositórios `codexpointer/head-first-go` (exercícios do livro) e `pi-sin/head-first-design-patterns-in-golang` (porte de outro livro, usado só em `design-patterns.md`). Os capítulos foram resumidos a partir de títulos de seção, resumos "Your Go Toolbox" e do código dos repositórios.
