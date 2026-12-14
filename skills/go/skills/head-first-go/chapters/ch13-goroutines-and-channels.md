# Capítulo 13: Sharing Work (Goroutines and Channels)

## Core Idea

Fazer várias coisas ao mesmo tempo com **goroutines** e coordená-las com **channels**. O exemplo é medir o tamanho de várias páginas web: sequencialmente o tempo soma, com goroutines as requisições se sobrepõem.

## Key Concepts

- **Concorrência**: pausar uma tarefa enquanto espera (rede, disco) e avançar outra. Uma **goroutine** é uma tarefa concorrente; todo programa tem ao menos a que roda `main`.
- **`go` statement**: `go responseSize(url)` inicia a função em outra goroutine sem esperar.
- **O programa termina quando `main` termina**, mesmo com goroutines pendentes. `time.Sleep` mantém `main` vivo só como demonstração.
- **Sem garantia de ordem**: Go não promete quando alterna entre goroutines nem por quanto tempo executa cada uma.
- **Sem valor de retorno**: o retorno de uma função chamada com `go` é descartado; para obter resultados use um channel.
- **Channels**: `ch := make(chan string)` carrega valores de um único tipo. Enviar: `ch <- "a"`. Receber: `v := <-ch`. Mesmo operador `<-` para as duas direções.
- **Sincronização**: enviar bloqueia até haver um receptor e receber bloqueia até haver um valor, então o channel também faz uma goroutine esperar a outra.
- **Channel de struct**: para devolver mais de um dado, use `chan Page` com `type Page struct { URL string; Size int }`.
- **Padrão fan-out/fan-in**: lance uma goroutine por tarefa e leia exatamente `len(tarefas)` mensagens do channel.

## Mental Models

- **Cozinheiros e balcão**: cada goroutine trabalha por conta própria e entrega o resultado no balcão (channel); quem recebe espera o prato chegar.
- **Channel como ponto de encontro**: sincroniza e transfere dados de uma só vez.

## Anti-patterns

- `time.Sleep` para esperar goroutines.
- Ler menos (ou mais) valores do que as goroutines enviam, o que deixa goroutine presa ou trava o programa.
- Depender da ordem de execução.
- Compartilhar variáveis entre goroutines sem sincronização (o livro não cobre mutex; veja a nota).

## Code Examples

```go
type Page struct {
	URL  string
	Size int
}

func responseSize(url string, channel chan Page) {
	response, err := http.Get(url)
	if err != nil {
		log.Fatal(err)
	}
	defer response.Body.Close()
	body, err := io.ReadAll(response.Body)
	if err != nil {
		log.Fatal(err)
	}
	channel <- Page{URL: url, Size: len(body)}
}

func main() {
	pages := make(chan Page)
	urls := []string{"https://example.com", "https://go.dev"}
	for _, url := range urls {
		go responseSize(url, pages)
	}
	for range urls {
		page := <-pages
		fmt.Printf("%s: %d\n", page.URL, page.Size)
	}
}
```

## Notas de precisão

O livro não aborda `sync.WaitGroup`, `sync.Mutex`, `select` nem `context`. Em código real use esses recursos para esperar grupos de goroutines, proteger estado compartilhado e cancelar trabalho. `ioutil.ReadAll` virou `io.ReadAll`.

## Key Takeaways

- `go f()` inicia; channel devolve o resultado e sincroniza.
- Cada envio precisa de um recebimento correspondente.
- Nunca assuma ordem entre goroutines.

## Connects To

- Cap 3 (funções e retornos), Cap 8 (struct no channel), Cap 12 (`defer` fecha recursos), Cap 15 (servidor HTTP já atende cada requisição em goroutine própria).
- Código de apoio: `chapter13/goroutine_synchro.go`, `chapter13/web_page.go`.
