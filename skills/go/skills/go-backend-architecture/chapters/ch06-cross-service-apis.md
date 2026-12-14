# Capítulo 6: Cross Service APIs

## Core Idea
Serviços precisam trocar dados por um contrato bem definido. O capítulo ensina os padrões de REST, gRPC e GraphQL, mostra como implementar cada um em Go e termina com heurísticas para escolher: REST para APIs públicas simples, gRPC para comunicação interna de alto desempenho, GraphQL para consulta flexível sobre dados relacionados.

## Frameworks Introduced
- **Padrões REST do autor** (checklist): identificação de recurso, métodos HTTP, códigos de status, formato JSON, statelessness, versionamento, segurança, documentação, HATEOAS.
  - How: URIs com substantivos (`/users/123`, não `/getUser?id=123`), aninhamento para relações (`/users/123/orders/456`), versão no caminho (`/v2/users/123`), HTTPS com OAuth 2.0 ou JWT, documentação com OpenAPI (Swagger).
- **Fluxo gRPC em Go**: definir `.proto`, gerar código com `protoc --go_out=. --go-grpc_out=.`, implementar o servidor embutindo `pb.UnimplementedGreeterServer`, chamar pelo cliente com `context.WithTimeout`.
- **GraphQL em Go**: esquema (Query, Mutation, input, type), resolvers como métodos em Go, `relay.Handler` em `/graphql` (biblioteca `graph-gophers/graphql-go`).
- **Heurística de escolha** (resumo do autor): REST = simples, compatível e fácil de depurar; gRPC = desempenho e eficiência entre microsserviços, tempo real e baixa latência; GraphQL = consulta flexível e busca eficiente com relações complexas.

## Key Concepts
- **Idempotência**: PUT e DELETE devem ter o mesmo efeito se repetidos; POST pode ser idempotente com identificador único.
- **HATEOAS**: respostas trazem links (`self`, `orders`, `next`) para as ações e recursos relacionados.
- **Rate limiting**: devolve `429 Too Many Requests`.
- **CORS**: controla quais domínios chamam a API a partir do navegador.
- **Protocol Buffers**: serialização binária compacta; contrato de mensagens e serviços.
- **HTTP/2**: base do gRPC; multiplexação, controle de fluxo, compressão de cabeçalho, bidirecional.
- **Padrões de chamada gRPC**: unário, server streaming, client streaming e bidirecional.
- **gRPC-Web e gRPC-Gateway**: gRPC no navegador e geração de API REST a partir do serviço gRPC.
- **Over-fetching e under-fetching**: problema do REST em mobile que motivou o GraphQL (Facebook, 2012).
- **Subscriptions**: atualização em tempo real no GraphQL, normalmente sobre WebSocket.

## Mental Models
- Use REST quando legibilidade, depuração e consumo por navegador pesam mais que desempenho.
- Use gRPC para tráfego leste-oeste entre serviços internos; exponha REST na borda, via gRPC-Gateway se preciso.
- Use GraphQL quando clientes distintos precisam de recortes diferentes dos mesmos dados.
- Combine as três em sistemas muito grandes.

## Anti-patterns
- **Verbos na URI** (`/getUser`): o método HTTP já é o verbo.
- **Estado de sessão no servidor** em API REST: cada requisição deve levar tudo.
- **Devolver 200 com erro no corpo em REST**: use o código de status adequado mais um corpo com `code`, `message` e `details`.
- **GraphQL exposto sem limites**: consultas complexas e introspecção exigem proteção extra.
- **gRPC direto no navegador sem gRPC-Web**: o suporte nativo é menor que o do REST.

## Code Examples
```go
// REST com gorilla/mux: rota com método e parâmetro de caminho.
r := mux.NewRouter()
r.HandleFunc("/books", getBooks).Methods("GET")
r.HandleFunc("/books/{id}", getBook).Methods("GET")
r.HandleFunc("/books", createBook).Methods("POST")
r.HandleFunc("/books/{id}", updateBook).Methods("PUT")
r.HandleFunc("/books/{id}", deleteBook).Methods("DELETE")
log.Fatal(http.ListenAndServe(":8000", r))

func getBook(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "application/json")
	id := mux.Vars(r)["id"]
	for _, item := range books {
		if item.ID == id {
			json.NewEncoder(w).Encode(item)
			return
		}
	}
	http.Error(w, "Book not found", http.StatusNotFound)
}
```
- **What it demonstrates**: CRUD sobre `net/http` com roteador; 404 explícito quando o recurso não existe.

```proto
syntax = "proto3";
option go_package = "example.com/helloworld";
package helloworld;

service Greeter {
  rpc SayHello (HelloRequest) returns (HelloReply);
}
message HelloRequest { string name = 1; }
message HelloReply   { string message = 1; }
```
- **What it demonstrates**: contrato gRPC; o `protoc` gera `helloworld.pb.go` e `helloworld_grpc.pb.go`.

## Reference Tables
| Dimensão | REST | gRPC | GraphQL |
|---|---|---|---|
| Transporte | HTTP/1.1 | HTTP/2 | HTTP (em geral 1.1) |
| Formato | JSON | Protobuf (binário) | JSON |
| Desempenho | Mais lento | Mais rápido | Pode ser mais lento em consultas simples |
| Streaming | Exige WebSocket ou SSE | Nativo (3 modos) | Subscriptions (WebSocket) |
| Erros | Códigos HTTP e corpo | Códigos próprios do gRPC | Campo `errors`, respostas parciais |
| Navegador | Excelente | Precisa de gRPC-Web | Excelente |
| Melhor uso | APIs públicas | Microsserviços internos | Dados relacionados e clientes variados |

| Código | Significado |
|---|---|
| 200 / 201 / 204 | Sucesso / criado / sem conteúdo |
| 400 / 401 / 403 / 404 | Requisição inválida / não autenticado / proibido / não encontrado |
| 500 | Erro do servidor |

## Worked Example
Evolução do GraphQL em Go no capítulo: começa com `type Query { hello: String! }` e resolver `Hello()`. Depois acrescenta `type Mutation { createMessage(input: MessageInput!): Message! }`, `input MessageInput { text, user }` e `type Message { id, text, user }`, com um resolver que guarda as mensagens num slice protegido por `sync.Mutex`. A consulta `{ hello }` devolve só o campo pedido.

Nota de precisão: o exemplo REST usa uma variável global sem lock e ignora o erro do `Decode`; o `curl` de DELETE usa `/book/1` em vez de `/books/1`; o cliente gRPC usa `grpc.Dial` com `WithInsecure`, que está obsoleto (hoje `grpc.NewClient` com `insecure.NewCredentials()`, e TLS em produção); o `.proto` do livro omite os `;`. Corrija ao reutilizar.

## Key Takeaways
1. Modele recursos como substantivos, versione na URI e devolva corpo de erro estruturado.
2. Aplique rate limiting, CORS e idempotência antes de abrir a API ao público.
3. Para serviço interno com muito tráfego, defina o `.proto` primeiro e gere o código.
4. Sempre passe `context` com timeout nas chamadas gRPC.
5. Em GraphQL, limite a complexidade das consultas e controle a introspecção.
6. Documente com OpenAPI e dê exemplos de requisição, resposta e erro.

## Connects To
- **Ch 3**: frameworks (Gin, Echo) para servir REST.
- **Ch 5**: RPC e mensageria entre nós distribuídos.
- **Ch 11**: OAuth, JWT e TLS nas APIs.
- **Ch 12**: versionamento e evolução de APIs.
