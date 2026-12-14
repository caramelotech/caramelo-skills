# Cheatsheet de decisão

## Escolha de API entre serviços (Ch 6)
| Situação | Escolha |
|---|---|
| API pública, navegador, depuração fácil | REST (JSON, HTTP) |
| Microsserviços internos, baixa latência, streaming | gRPC (protobuf, HTTP/2) |
| Clientes com necessidades de dados variadas e relacionais | GraphQL |
| gRPC que precisa falar com navegador | gRPC-Web ou gRPC-Gateway |

## Framework web em Go (Ch 3)
- API pequena ou média, curva curta: Gin.
- REST e microsserviços com handler centralizado de erros: Echo.
- Tudo embutido (ORM, sessão, cache, template): Beego ou Revel.
- Latência e memória críticas, aceita mais código: FastHTTP.
- Muito simples ou controle total: `net/http` puro.

## Arquitetura e implantação (Ch 4, 9)
- Time pequeno, escopo limitado: monólito. Dor de escala, de deploy ou de time grande: microsserviços.
- Isolamento forte, multi-inquilino, legado: VM. Densidade, portabilidade, partida em segundos: container.
- Regra de ouro: mudar e implantar um serviço sozinho.

## Consistência e disponibilidade (Ch 5)
| Necessidade | Escolha |
|---|---|
| Dinheiro, estoque | Consistência forte (CP, PC/EC) |
| Feed, DNS, contadores aproximados | Eventual (AP, PA/EL) |
| Chat e edição colaborativa | Causal |
| Usuário vê a própria escrita | Read-your-writes |
| Replicação síncrona | Consistência forte, mais latência |
| Replicação assíncrona | Vazão, divergência temporária |

## Balanceamento (Ch 5)
Round-robin (simples) → weighted (capacidades diferentes) → least connections (tempos variados) → least response time (reflete desempenho) → IP hash (sessão).

## Escala e disponibilidade (Ch 8)
- Baixo tráfego e simples: vertical. Escala, tolerância a falha: horizontal.
- Leitura pesada: cache e read replicas antes de sharding.
- Trabalho longo: fila e workers.
- Standby: hot para RTO curto, cold para custo baixo.
- Metas: cinco noves = 99,999%.

## Dados (Ch 7)
- Esquema rígido e integridade: relacional (ERD, normalização).
- Documento aninhado: MongoDB. Cache e sessão: Redis. Escrita alta de eventos: Cassandra. Relações: Neo4j.
- Streaming: use event time, versione esquemas, metadados no evento.
- ORM limita (desempenho, SQL avançado, lock-in): sqlx ou SQL puro.

## Estratégia de upgrade (Ch 12)
| Restrição | Modelo |
|---|---|
| Sistema pequeno, downtime barato | Monolítico |
| Microsserviços, downtime zero | Rolling (`maxUnavailable: 0`) |
| Rollback instantâneo, aceita infraestrutura em dobro | Blue-green |
| Missão crítica | Canary (ou dark canary) |
| Muitos usuários | Phased rollout |
| Deploy contínuo com ativação flexível | Feature flags |
| Correção crítica pequena | Hotfix |

## Probes (Ch 9)
Liveness = travou, reinicie. Readiness = pronto para tráfego. Startup = inicialização lenta.

## Limiares e padrões citados no livro
| Item | Valor |
|---|---|
| Cobertura de testes | 95% de linhas e 100% de funções (Ch 8); 95%+ (Ch 2) |
| CPU para HPA no exemplo | 50% |
| Rolling update do exemplo | `maxSurge: 2`, `maxUnavailable: 1` (3 réplicas, teto de 5 Pods) |
| TLS | 1.3; RSA 2048 bits ou ECDSA 256 bits |
| Shutdown no exemplo | Timeout de 5 s |
| Rate limit | 429 |

## Tells e smells
- `time.Sleep` esperando goroutine: use `WaitGroup`.
- `latest` na imagem ou no Deployment: fixe a versão.
- Verbos na URI: modele substantivos.
- Banco compartilhado entre serviços: acoplamento de SOA.
- Retry sem backoff: tempestade de requisições.
- Secret em base64 achando que é seguro: ative criptografia em repouso.
- Container rodando como root: `securityContext`.
- Flags antigas no código: dívida técnica.
