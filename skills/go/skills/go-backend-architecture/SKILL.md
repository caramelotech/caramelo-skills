---
name: go-backend-architecture
description: "Base de conhecimento do livro \"Backend Software Architecture using Golang\" de Bharat Chandra Baddepudi (BPB, 2025). Use ao projetar ou revisar backends em Go: frameworks web (Gin, Echo), REST, gRPC e GraphQL, microsserviços, sistemas distribuídos (CAP, consistência, tolerância a falhas), modelagem de dados e streaming, escalabilidade e disponibilidade, Docker e Kubernetes, CI/CD, segurança (OWASP, TLS) e estratégias de upgrade (rolling, canary, blue-green)."
allowed-tools:
  - Read(~/.claude/plugins/**/caramelo-skills/**)
---

<!-- argument-hint: [tópico, padrão ou número do capítulo] -->

# Backend Software Architecture using Golang
**Autor**: Bharat Chandra Baddepudi | **Capítulos**: 13 | **Gerada em**: 2026-12-14

## Como usar

- **Sem argumento**: use os frameworks e as regras de decisão abaixo.
- **Com tópico** (`gRPC`, `CAP`, `probes`, `rolling update`): consulte o índice de tópicos e leia o capítulo indicado antes de responder.
- **Com capítulo** (`ch09`): leia `chapters/ch09-*.md`.
- **Navegar**: peça "quais capítulos existem?" para ver o índice.

Para um tema fora do núcleo abaixo, leia o capítulo antes de responder. Os capítulos trazem "Notas de precisão" onde o livro está desatualizado (por exemplo `golint`, `grpc.Dial`, `helm install --name`): confira antes de copiar código.

## Núcleo: frameworks e regras de decisão

**Os 8 componentes de um backend (Ch 1)**: linguagem, controle de versão, modelagem de dados, segurança, APIs, testes, deploy e monitoramento, nuvem. Use como checklist de arquitetura.

**Go no dia a dia (Ch 2)**
- Interfaces são implícitas: defina interfaces pequenas no consumidor e gere mocks (`mockgen`).
- Concorrência: channel para passar dados, `Mutex` com `defer Unlock` para estado compartilhado, `RWMutex` quando as leituras dominam, `WaitGroup` em vez de `time.Sleep`.
- Entrega: `go test ./...`, `-cover`, `go vet`, `GOOS/GOARCH` para build cruzado, Dockerfile multi-stage, `go mod tidy`, SemVer.
- ORMs (GORM, SQLBoiler, Ent) custam desempenho, poder do SQL, manutenção e lock-in: use SQL explícito (sqlx) quando limitarem.

**Framework web (Ch 3)**: Gin ou Echo para APIs e microsserviços; Beego ou Revel para full-stack; FastHTTP só com métrica que justifique. Auth, log e erros entram como middleware.

**Teste de ouro dos microsserviços (Ch 4, citando Sam Newman)**: dá para mudar e implantar um serviço sozinho? Cada serviço com seu banco. Monólito continua válido para escopo e time pequenos. Boas práticas: API Gateway, service discovery, circuit breaker, eventos, containers orquestrados.

**Sistemas distribuídos (Ch 5)**
- Oito falácias (rede confiável, latência zero, banda infinita, rede segura, topologia fixa, administrador único, custo de transporte zero, rede homogênea) mais relógios consistentes, poder infinito e mudança instantânea.
- CAP: sob partição, escolha C ou A. PACELC: sem partição, escolha latência ou consistência.
- Consistência: forte (dinheiro, estoque), eventual (feed, DNS), causal (chat), read-your-writes, linearizável.
- Falhas: replicação síncrona x assíncrona, failover active-passive ou active-active, consenso (Raft, Paxos), heartbeat.

**API entre serviços (Ch 6)**: REST para público e geral (substantivos na URI, status corretos, JSON, versão, 429, CORS, idempotência); gRPC para interno e streaming (`.proto`, `protoc`, timeout via `context`); GraphQL para dados relacionados e clientes variados (limite a complexidade).

**Dados (Ch 7)**: relacional (conceitual, lógico, físico) para esquema rígido; NoSQL modelado pelas consultas (documento, chave-valor, colunas, grafo); streaming com event time, evolução de esquema e metadados (Kafka com Sarama, Pulsar, Redis Streams).

**Ilities (Ch 8)**: disponibilidade (redundância, failover hot/warm/cold por RTO), escala (horizontal x vertical, cache, filas, read replicas, sharding), confiabilidade (retry com backoff, circuit breaker, degradação graciosa), monitoramento (SO, app, banco, health, logs, tracing).

**Kubernetes (Ch 9)**: Deployment com `RollingUpdate`, liveness `/healthz`, readiness `/ready`, startup para inicialização lenta, requests e limits, HPA; segurança com usuário sem privilégio, `readOnlyRootFilesystem`, NetworkPolicy, RBAC, Secrets criptografados, scan e assinatura de imagem.

**Qualidade e CI/CD (Ch 10)**: `gofmt`, `go vet`, `staticcheck`, `golangci-lint`, erros com contexto e retorno antecipado, `pprof` antes de otimizar; escolha a ferramenta de CI pela integração com o repositório.

**Segurança (Ch 11)**: OWASP Top 10 (2021) como checklist; MFA, tokens curtos, privilégio mínimo, TLS 1.3, mTLS entre serviços; `govulncheck`, `gosec`, `go test -race`; valide toda entrada; backup isolado.

**Upgrades (Ch 12)**: rolling (downtime zero, exige compatibilidade), blue-green (rollback imediato, infraestrutura em dobro), canary (missão crítica), phased, feature flags (limpe os toggles), hotfix só pequeno; `srv.Shutdown(ctx)` com `SIGTERM` e migrações versionadas.

**Equipe e carreira (Ch 13)**: MVP, estimativa por faixa, postmortem sem culpados, 21 lições, documentação e compartilhamento de conhecimento.

## Índice de capítulos

| Cap | Título | Principais frameworks |
|---|---|---|
| [ch01](chapters/ch01-backend-systems-components.md) | Backend Systems Components | 8 componentes, escolha de linguagem, tipos de teste |
| [ch02](chapters/ch02-golang-overview.md) | Golang Overview | Interfaces implícitas, sync, testes em tabela, módulos, entrega |
| [ch03](chapters/ch03-web-frameworks.md) | Web Frameworks | Gin, Echo, Beego, Revel, FastHTTP, middleware |
| [ch04](chapters/ch04-microservices.md) | Microservices | Monólito x SOA x microsserviços, VM x container, Kubernetes |
| [ch05](chapters/ch05-distributed-systems-overview.md) | Distributed Systems Overview | Falácias, CAP e PACELC, consistência, balanceamento |
| [ch06](chapters/ch06-cross-service-apis.md) | Cross Service APIs | REST, gRPC, GraphQL e comparação |
| [ch07](chapters/ch07-data-modeling.md) | Data Modeling | ERD, NoSQL, conectores Go, streaming |
| [ch08](chapters/ch08-scalability-availability-ilities.md) | Scalability, Availability and Other-ilities | Ilities, escala, monitoramento, resiliência em Go |
| [ch09](chapters/ch09-containerization.md) | Containerization | Docker, Kubernetes, probes, segurança, client-go |
| [ch10](chapters/ch10-code-cicd-cloud.md) | Code, CI/CD and Cloud | Qualidade, pprof, DevOps, Day 2, nuvem |
| [ch11](chapters/ch11-securing-your-server.md) | Securing Your Server | OWASP Top 10, autenticação, autorização, TLS, ferramentas |
| [ch12](chapters/ch12-upgrades-and-maintenance.md) | Upgrades and Maintenance | Modelos de upgrade, shutdown gracioso, migrações |
| [ch13](chapters/ch13-summary-and-conclusion.md) | Summary and Conclusion | Time, 21 lições, soft skills, planejamento |

## Índice de tópicos

- **API Gateway** → ch04
- **Autenticação, autorização, RBAC, ABAC** → ch11
- **Balanceamento de carga** → ch05, ch08
- **Blue-green, canary, rolling, feature flags** → ch09, ch12
- **CAP, PACELC** → ch05
- **Channels, goroutines, sync** → ch02
- **Circuit breaker, retry** → ch04, ch08
- **CI/CD, DevOps, Day 2** → ch10, ch12
- **Consistência** → ch05
- **Containers, Docker** → ch02, ch04, ch09
- **Echo, Gin, Beego, Revel, FastHTTP** → ch03
- **Falácias da computação distribuída** → ch05
- **gRPC, REST, GraphQL** → ch06
- **Helm, Kustomize, HPA** → ch09
- **Kafka, Pulsar, Redis Streams** → ch07
- **Kubernetes** → ch04, ch09
- **Migrações de banco** → ch12
- **Modelagem de dados, NoSQL, ERD** → ch07
- **Monolito x microsserviços x SOA** → ch04
- **OWASP, TLS, mTLS** → ch11
- **pprof, qualidade de código** → ch10
- **Probes (liveness, readiness, startup)** → ch09
- **Shutdown gracioso** → ch12
- **Testes, mocks, table-driven** → ch02, ch10
- **Time, carreira, soft skills** → ch13

## Arquivos de apoio

- [glossary.md](glossary.md) - termos-chave com definição
- [patterns.md](patterns.md) - padrões e técnicas
- [cheatsheet.md](cheatsheet.md) - tabelas de decisão e limiares

## Escopo e limites

Cobre o conteúdo do livro, que é um panorama amplo e introdutório. Onde o livro está desatualizado ou impreciso, os capítulos trazem uma "Nota de precisão" com a ressalva; para implementação no seu código, confirme versões e APIs na documentação oficial. Doze imagens do EPUB (figuras e diagramas) não foram lidas na extração.
