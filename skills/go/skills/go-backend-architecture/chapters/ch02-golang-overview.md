# Capítulo 2: Golang Overview

## Core Idea
Go entrega estruturas simples, interfaces implícitas e concorrência embutida (goroutines, channels, `sync`), e traz testes, módulos e build cruzado como ferramentas nativas. O capítulo cobre o essencial de linguagem e a esteira build, test, container, deploy.

## Frameworks Introduced
- **Interfaces implícitas**: um tipo implementa a interface só por ter os métodos com a assinatura exata; não há `implements`.
  - When to use: para desacoplar e permitir mocks.
  - How: defina `type Shape interface { Area() float64; Perimeter() float64 }` e passe qualquer tipo que tenha os dois métodos.
- **Testes em tabela (table-driven)**: casos como slice de structs, percorridos num único `Test...`.
- **Escolha de primitiva de sincronização**: `Mutex` para exclusão, `RWMutex` para cargas de muita leitura (exemplo do livro: 80% leitura e 20% escrita), `WaitGroup` para esperar goroutines, `Cond` para sinalizar.
- **Entrega de software em Go**: `go build` (com `GOOS`/`GOARCH` para build cruzado), `go test ./...`, `go test -cover ./...`, `go vet ./...`, Docker multi-stage, push para registry.

## Key Concepts
- **Array**: tamanho fixo, raro em código geral.
- **Slice**: visão dinâmica sobre um array; é a estrutura padrão no dia a dia.
- **Map**: coleção não ordenada chave-valor com custo constante para inserção e busca; não há tipo `set`, emula-se com map.
- **Valor zero**: não há construtores; numéricos valem 0, bool `false`, string `""`, slice vazio pronto para `append`.
- **Goroutine**: função leve disparada com `go f()`, sem criar thread de SO manualmente.
- **Channel**: canal tipado de comunicação entre goroutines; sem buffer sincroniza, com buffer desacopla.
- **`select`**: espera vários canais ou timeouts ao mesmo tempo.
- **`defer`**: garante limpeza (ex.: `mu.Unlock()`) em qualquer ponto de saída da função.
- **`go.mod` / `go.sum`**: dependências do módulo / checksums para build reproduzível.
- **Type assertion e type switch**: `v, ok := x.(int)` e `switch v := x.(type)`.

## Mental Models
- Use channel quando uma goroutine precisa entregar dados a outra; use mutex quando várias protegem o mesmo estado compartilhado.
- Use buffered channel quando emissor e receptor podem ficar frouxamente acoplados e sem ordem estrita por envio.
- Trate o código de teste como código de primeira classe, cobrindo caminhos normais e de erro.

## Anti-patterns
- **`time.Sleep` para esperar goroutines**: não garante conclusão nem ordem; use `sync.WaitGroup`.
- **Unlock manual em vários pontos de saída**: use `defer mu.Unlock()`.
- **ORM em tudo**: o livro lista quatro custos: sobrecarga de desempenho, perda do poder do SQL, manutenção mais difícil, lock-in no ORM. Em consultas complexas, caia para SQL puro.
- **Tratar teste unitário como opcional**: aumenta falhas e reversões em produção.
- **Mock escrito à mão que precisa de manutenção constante**: prefira gerar mocks com `gomock` ou `testify/mock`.

## Code Examples
```go
// Mutex + defer + WaitGroup: contador seguro entre três goroutines.
var count int
var mu sync.Mutex

func increment() {
	mu.Lock()
	defer mu.Unlock()
	count++
}

func main() {
	var wg sync.WaitGroup
	wg.Add(3)
	for i := 0; i < 3; i++ {
		go func() { defer wg.Done(); increment() }()
	}
	wg.Wait()
	fmt.Println("Final count:", count) // 3
}
```
- **What it demonstrates**: exclusão mútua com `defer` e espera correta por goroutines, sem `Sleep`.

```go
// Table-driven test.
func TestAdd(t *testing.T) {
	tests := []struct{ a, b, want int }{{2, 3, 5}, {4, 5, 9}, {10, 20, 30}}
	for _, tt := range tests {
		if got := Add(tt.a, tt.b); got != tt.want {
			t.Errorf("Add(%d, %d) = %d; want %d", tt.a, tt.b, got, tt.want)
		}
	}
}
```
- **What it demonstrates**: vários cenários em uma função de teste só.

## Reference Tables
| Primitiva | Uso | Chamadas |
|---|---|---|
| `sync.Mutex` | Seção crítica exclusiva | `Lock`, `Unlock` |
| `sync.RWMutex` | Muitas leituras, poucas escritas | `RLock`/`RUnlock`, `Lock`/`Unlock` |
| `sync.WaitGroup` | Esperar N goroutines | `Add`, `Done`, `Wait` |
| `sync.Cond` | Sinalizar uma condição | `Wait`, `Signal`, `Broadcast` |

| ORM | Característica |
|---|---|
| GORM | Mais usado; API de alto nível com `AutoMigrate`, `Create`, `First`, `Update`, `Delete` |
| SQLBoiler | Gera código a partir do esquema do banco |
| Ent | Esquema definido em Go e código gerado |

## Worked Example
Dockerfile multi-stage do capítulo para um serviço Go:
```dockerfile
FROM golang:latest as builder
WORKDIR /app
COPY . .
RUN go build -o myapp

FROM alpine:latest
WORKDIR /app
COPY --from=builder /app/myapp /app/
CMD ["/app/myapp"]
```
O estágio `builder` compila; a imagem final só carrega o binário sobre Alpine. Depois: `docker build -t myapp:latest .`, `docker tag` para o registry e `docker push`.

Nota de precisão: o livro sugere `golint` e fixar versão com `replace`, e usa `golang:latest`. Na prática, `golint` está descontinuado (use `go vet` e `staticcheck`/`golangci-lint`), `replace` serve para substituir módulos e a fixação normal é `go get mod@vX.Y.Z`, e `latest` torna o build não reproduzível.

## Key Takeaways
1. Use slices e maps no dia a dia; arrays só para dados pequenos e fixos.
2. Defina interfaces pequenas no consumidor e gere mocks para isolar dependências.
3. Rode `go test ./...`, `go test -cover ./...` e `go vet ./...` em todo commit via CI.
4. Use `GOOS=linux GOARCH=amd64 go build` para gerar o binário do servidor de destino.
5. Rode `go mod tidy` para limpar dependências e `go mod vendor` quando precisar de build offline.
6. Versione com SemVer: major para quebra de API, minor para novidade compatível, patch para correção.

## Connects To
- **Ch 3**: frameworks web sobre `net/http`.
- **Ch 9**: containers e Kubernetes.
- **Ch 10**: pipelines de CI/CD.
