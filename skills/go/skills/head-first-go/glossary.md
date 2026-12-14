# Glossário

Termos do livro "Head First Go" (Jay McGavren, O'Reilly, 2019), com o capítulo de origem.

| Termo | Definição | Cap |
|---|---|---|
| Argumento | Valor passado numa chamada de função, copiado para o parâmetro | 3 |
| Array | Coleção de tamanho fixo de valores de um tipo; o tamanho faz parte do tipo | 5 |
| Bloco | Trecho de código entre `{}` (função, if, for) ou o de arquivo e pacote; define escopo | 2 |
| Canal (channel) | Conduto tipado entre goroutines (`make(chan T)`), enviar e receber com `<-` | 13 |
| Comma ok | Idioma `v, ok := m[k]` ou `x.(T)` em que o segundo valor indica sucesso | 7, 11 |
| Constante | Nome para um valor que nunca muda (`const`) | 4 |
| Conversão | `Tipo(valor)`; muda o tipo do valor, não a unidade | 1, 9 |
| `defer` | Agenda uma chamada para quando a função atual terminar | 12 |
| Defined type | Tipo novo baseado em um subjacente (`type Liters float64`) | 8, 9 |
| Embedding | Campo anônimo de struct cujos campos e métodos são promovidos | 8, 10 |
| Encapsulamento | Esconder dados em campos não exportados e expor só métodos validados | 10 |
| `error` | Interface com `Error() string`; `nil` indica ausência de erro | 3, 11 |
| Exportado | Nome com inicial maiúscula, visível fora do pacote | 1, 4 |
| Função variádica | Último parâmetro `...T`, recebe slice; chamada com `s...` | 6 |
| Funções de primeira classe | Funções como valores (variáveis, argumentos) | 15 |
| `go` statement | Inicia uma goroutine | 13 |
| Goroutine | Tarefa concorrente leve; a do `main` encerra o programa | 13 |
| Handler | Função `(http.ResponseWriter, *http.Request)` que trata um caminho | 15 |
| Import path | Texto único que identifica o pacote no `import` | 2, 4 |
| Interface | Conjunto de métodos que um valor deve ter; satisfação implícita | 11 |
| Map | Coleção chave-valor; zero value `nil`, criar com `make` | 7 |
| Método | Função com receptor associada a um tipo | 2, 9 |
| `nil` | "Nada ali": erro ausente, map ou slice não inicializados, ponteiro vazio | 2 |
| Panic | Falha em tempo de execução com stack trace; interrompida por `recover` | 12 |
| Pass-by-value | Parâmetros recebem cópia do argumento | 3 |
| Ponteiro | Endereço de uma variável (`&x`, tipo `*T`, valor em `*p`) | 3 |
| Receptor | Parâmetro antes do nome do método; ponteiro quando altera o valor | 9 |
| Rune | Um caractere Unicode, literal com aspas simples | 1 |
| Escopo | Região do código onde um nome é visível (bloco e blocos internos) | 2 |
| Setter / Getter | Métodos que alteram (`SetX`, validando) e leem (`X`) um campo encapsulado | 10 |
| Shadowing | Nome local que oculta um tipo, função ou pacote existente | 2 |
| Slice | Visão dinâmica sobre um array subjacente; cresce com `append` | 6 |
| Stack trace | Lista de chamadas ativas no momento de um panic | 12 |
| Struct | Agrupa campos de tipos diferentes | 8 |
| Table-driven test | Teste que percorre uma tabela de entradas e saídas esperadas | 14 |
| Template | Texto com actions `{{ }}` para gerar saída com dados | 16 |
| Type assertion | `x.(T)` recupera o tipo concreto de uma interface | 11 |
| Zero value | Valor inicial padrão do tipo (`0`, `""`, `false`, `nil`) | 1 |
