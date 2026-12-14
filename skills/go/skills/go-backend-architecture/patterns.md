# Patterns

## Teste em tabela (table-driven)
**When to use**: várias entradas e saídas para a mesma função (Ch 2, 10).
**How**: defina `tests := []struct{...}{...}` e percorra com `for` dentro de um único `TestXxx`.
**Trade-offs**: compacto e fácil de estender; casos com preparação muito diferente pedem testes separados.

## Mock gerado a partir de interface
**When to use**: isolar banco, API ou outro serviço no teste unitário (Ch 2).
**How**: defina a dependência como interface e gere o mock (`mockgen`, `gomock`, `testify/mock`).
**Trade-offs**: evita manutenção manual; o `gomock` do livro (`golang/mock`) foi arquivado, hoje se usa o fork `go.uber.org/mock`.

## Exclusão mútua com `defer Unlock`
**When to use**: estado compartilhado entre goroutines (Ch 2).
**How**: `mu.Lock(); defer mu.Unlock()`; use `RWMutex` quando as leituras dominam (exemplo de 80% leitura).
**Trade-offs**: simples e seguro; lock longo vira gargalo, prefira channels para entregar dados.

## Espera de goroutines com `WaitGroup`
**When to use**: aguardar N tarefas concluírem (Ch 2).
**How**: `wg.Add(n)`, `defer wg.Done()` na goroutine, `wg.Wait()` no chamador.
**Trade-offs**: não propaga erros; substitui `time.Sleep`.

## Middleware
**When to use**: autenticação, log e recuperação de erros comuns a várias rotas (Ch 3).
**How**: Gin `r.Use(fn)` com `c.Next()`; Echo `e.Use(fn)` devolvendo `next(c)`; aplique global, por grupo ou por rota.
**Trade-offs**: reduz repetição; ordem dos middlewares importa.

## REST orientado a recurso
**When to use**: API pública ou de uso geral (Ch 6).
**How**: URIs com substantivos, métodos HTTP corretos, códigos de status, corpo de erro `{error:{code,message,details}}`, versão na URI, paginação e HATEOAS opcionais, rate limit (429), CORS, idempotência.
**Trade-offs**: simples e compatível; pode causar over-fetching e under-fetching.

## Contrato gRPC primeiro
**When to use**: comunicação interna de alto desempenho e streaming (Ch 6).
**How**: escreva o `.proto`, gere com `protoc`, implemente o servidor embutindo `Unimplemented...Server`, use `context` com timeout no cliente.
**Trade-offs**: eficiente e fortemente tipado; menos amigável ao navegador e à depuração.

## Resolvers GraphQL
**When to use**: clientes que pedem recortes diferentes de dados relacionados (Ch 6).
**How**: esquema com Query, Mutation, input e type; resolvers em Go; proteja contra consultas complexas.
**Trade-offs**: flexível; mais caro em consultas simples e exige limite de complexidade.

## Teste de ouro dos microsserviços
**When to use**: decidir se uma fronteira de serviço está correta (Ch 4).
**How**: pergunte se dá para alterar e implantar o serviço sozinho; caso contrário, reveja.
**Trade-offs**: heurística rápida; não substitui modelagem de domínio.

## Circuit breaker, retry com backoff e degradação graciosa
**When to use**: dependências remotas instáveis (Ch 4, 8).
**How**: abra o circuito após falhas seguidas; repita erros transitórios com backoff exponencial e limite; mantenha funcionalidade reduzida em falha parcial (`go-resiliency`).
**Trade-offs**: protege contra cascata; retry aumenta a latência.

## Processamento assíncrono com filas
**When to use**: trabalho longo ou intensivo fora do caminho do usuário (Ch 8).
**How**: publique em RabbitMQ ou Kafka e processe em workers (pool de goroutines).
**Trade-offs**: ganha vazão e desacoplamento; perde consistência forte e fica mais difícil de depurar.

## Modelagem NoSQL por consulta
**When to use**: bancos de documento, chave-valor, colunas e grafo (Ch 7).
**How**: liste os padrões de acesso, desnormalize, embuta o que é lido junto, referencie o que muda sozinho, defina chaves de partição.
**Trade-offs**: leitura rápida e escala; redundância e consistência para tratar.

## Evento de streaming com esquema evolutivo
**When to use**: pipelines em Kafka, Pulsar ou Redis Streams (Ch 7).
**How**: struct do evento com `event_id`, `timestamp`, `type`, `payload`; janelas por event time; metadados (`source`, `partition`, `offset`); schema registry e compatibilidade nas duas direções.
**Trade-offs**: robusto a mudança; exige governança de esquema.

## Build multi-stage e imagem mínima
**When to use**: empacotar um serviço Go (Ch 2, 9).
**How**: estágio `golang` compila, estágio final copia só o binário (Alpine); usuário sem privilégio; scan e assinatura da imagem.
**Trade-offs**: imagem pequena e segura; depuração dentro do container fica mais difícil.

## Deployment com probes e rolling update
**When to use**: toda carga de produção no Kubernetes (Ch 9).
**How**: réplicas, `RollingUpdate` com `maxSurge` e `maxUnavailable`, liveness `/healthz`, readiness `/ready`, startup para inicialização lenta, requests e limits, HPA.
**Trade-offs**: disponibilidade e autocura; mais YAML para manter (Helm ou Kustomize).

## Desligamento gracioso
**When to use**: todo serviço HTTP em Go antes de qualquer upgrade (Ch 12).
**How**: `signal.Notify` para `os.Interrupt` e `SIGTERM`, depois `srv.Shutdown(ctx)` com timeout.
**Trade-offs**: sem perda de requisições; defina um timeout coerente com o orquestrador.

## Migração de banco versionada
**When to use**: mudança de esquema durante upgrades (Ch 12).
**How**: arquivos SQL versionados com `golang-migrate` ou `goose`, aplicados no pipeline, compatíveis com a versão anterior.
**Trade-offs**: reprodutível e auditável; exige disciplina de compatibilidade reversa.

## Feature flag
**When to use**: separar deploy de release e fazer A/B (Ch 12).
**How**: `go-feature-flag`, `flagd` ou Unleash com regras de segmentação e percentual.
**Trade-offs**: rollout controlado; flags esquecidas viram dívida técnica.

## Pipeline de segurança em Go
**When to use**: todo commit (Ch 10, 11).
**How**: `gofmt`, `go vet`, `staticcheck`, `gosec`, `govulncheck`, `go test -race` e SCA no CI; TLS 1.3 e mTLS entre serviços.
**Trade-offs**: pega falhas cedo; aumenta o tempo do pipeline.
