# Capítulo 8: Scalability, Availability and Other-ilities

## Core Idea
Os requisitos não funcionais (as "ilities") decidem se um serviço aguenta o uso real: disponibilidade, escalabilidade, confiabilidade, monitoramento, manutenibilidade e usabilidade. O capítulo lista as técnicas de cada uma e fecha com os recursos de Go que ajudam em cada uma, incluindo circuit breaker, retry com backoff exponencial e degradação graciosa.

## Frameworks Introduced
- **As ilities** (lista do autor): availability, scalability, reliability, maintainability, performance, security and compliance, usability, flexibility.
- **Disponibilidade**: redundância e distribuição geográfica, failover (standby hot, warm ou cold conforme o RTO), balanceamento com checagem de saúde, monitoramento e alertas, auto scaling, backup e plano de recuperação de desastre, arquitetura de microsserviços (menor raio de impacto), retries para erros transitórios, patches.
- **Escalabilidade**: escala horizontal e vertical, balanceador, cache (Redis, Memcached, CDN), processamento assíncrono com filas (RabbitMQ, Kafka), microsserviços, elasticidade, e no banco: read replicas, particionamento de escrita e sharding.
- **Monitoramento em camadas**: desempenho (SO, aplicação, banco), saúde (health check, heartbeat, utilização, previsão), segurança, rede, alertas (limiar, detecção de anomalia, canais), visualização, logs centralizados e tracing de requisições.
- **Manutenibilidade**: projeto modular com responsabilidade única, qualidade de código com guias de estilo e análise estática, documentação em três tipos (projeto, comentários sobre o porquê, API), testes automatizados (meta do autor: 100% de cobertura de funções e cerca de 95% de linhas), versionamento e configuração externa, CI/CD, compartilhamento de conhecimento.

## Key Concepts
- **Cinco noves**: 99,999% de disponibilidade.
- **Confiabilidade x disponibilidade**: confiabilidade conta falhas e impacto; disponibilidade mede por quanto tempo o sistema fica indisponível.
- **RTO**: meta de tempo de recuperação; define o tipo de standby.
- **Degradação graciosa**: continuar com funcionalidade reduzida em vez de colapsar.
- **Read replica, sharding**: espalham leitura e dados.
- **Integridade de dados**: checksums e hashes, verificações de consistência, backups e DR testados.
- **Circuit breaker, retry com backoff exponencial**: padrões de resiliência.

## Mental Models
- Use escala vertical para monólito de baixo tráfego e setup rápido; use horizontal para escala e tolerância a falha em larga escala, aceitando mais complexidade.
- Use processamento assíncrono para tirar trabalho longo do caminho do usuário, aceitando consistência mais fraca e depuração mais difícil.
- Retry melhora a resiliência ao custo de mais latência.

## Anti-patterns
- **Retry sem backoff nem limite**: aumenta a carga durante a falha.
- **Backup nunca restaurado**: o plano de DR precisa de teste periódico.
- **Alertas sem limiar claro nem canal**: ninguém age a tempo.
- **Depender de uma pessoa para conhecer o sistema**: documentação e compartilhamento evitam ponto único de falha humano.
- **Teste de carga só no final**: gargalos aparecem tarde.

## Reference Tables
| Dimensão | Escala horizontal | Escala vertical |
|---|---|---|
| Custo | Eficiente em escala, setup inicial maior | Hardware de ponta caro |
| Limite | Praticamente ilimitado | Limitado pelo hardware |
| Complexidade | Alta (distribuído) | Baixa |
| Tolerância a falha | Alta | Baixa (ponto único) |
| Desempenho | Tráfego entre nós adiciona latência | Sem rede |
| Downtime | Sem parada com balanceador | Provável em upgrades |
| Consistência | Difícil | Simples |

| Ility | Apoio de Go (segundo o livro) |
|---|---|
| Disponibilidade | Binário único e partida rápida; `defer`, `panic`, `recover` |
| Escalabilidade | Goroutines e channels leves |
| Confiabilidade | Tipagem estática, biblioteca padrão, `gofmt`, `go vet`; go-kit e go-micro |
| Manutenibilidade | Simplicidade, `gofmt`, `go.mod` |
| Eficiência | Código nativo, compilação rápida, GC de baixa latência |
| Segurança | Sem aritmética de ponteiro livre nem overflow de buffer comuns, criptografia na stdlib |
| Resiliência | Erros explícitos; circuit breaker (`go-resiliency`), retry, degradação graciosa |

## Key Takeaways
1. Fixe SLAs e metas (por exemplo, nove noves de disponibilidade) antes de escolher a arquitetura.
2. Elimine pontos únicos de falha com redundância, failover e distribuição geográfica.
3. Exponha endpoint de health check por serviço e monitore as quatro métricas: tráfego, erros, latência e saturação de recursos (SO, app, banco).
4. Use cache, filas e read replicas antes de partir para sharding.
5. Faça logs centralizados e tracing para localizar a causa raiz entre serviços.
6. Padronize `gofmt`, `go vet` e testes no CI para manter o código mantível.

## Connects To
- **Ch 5**: replicação, failover e balanceamento.
- **Ch 7**: sharding e modelos de dados.
- **Ch 9**: Kubernetes e auto scaling.
- **Ch 10**: monitoramento e CI/CD.
