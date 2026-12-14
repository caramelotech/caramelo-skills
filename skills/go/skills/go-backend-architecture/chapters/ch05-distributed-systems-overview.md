# Capítulo 5: Distributed Systems Overview

## Core Idea
Sistemas distribuídos trocam um limite de máquina por problemas de rede, consistência e falha parcial. O capítulo reúne os componentes, as falácias da computação distribuída, as opções de consistência, tolerância a falhas e balanceamento, o teorema CAP (com PACELC) e por que Go se encaixa.

## Frameworks Introduced
- **As 8 falácias da computação distribuída** (Deutsch e outros na Sun nos anos 1990): a rede é confiável, a latência é zero, a banda é infinita, a rede é segura, a topologia não muda, há um administrador único, o custo de transporte é zero, a rede é homogênea.
  - Extras citados pelo autor: relógios são consistentes, o poder de processamento é infinito, mudança é instantânea.
  - How: para cada falácia, projete a contramedida (retry, ack e timeout; compressão; criptografia; descoberta de serviços; rolling updates).
- **CAP (Brewer 2000, prova de Gilbert e Lynch 2002)**: sob partição de rede, escolha entre consistência (C) e disponibilidade (A); a tolerância a partição (P) é assumida.
- **PACELC (Abadi)**: se há partição (P), escolha A ou C; senão (E), escolha entre latência (L) e consistência (C).
- **Seis boas práticas que corrigem as falácias**: redundância, otimizar transferência de dados, planejar para baixa latência (assíncrono e consistência eventual), segurança, monitorar e adaptar, algoritmos distribuídos (Raft).

## Key Concepts
- **Falha em ponto único (SPOF)**: o que a replicação e o failover devem eliminar.
- **Consenso (Paxos, Raft, Zab)**: maioria (quórum) concorda e um líder confirma a operação.
- **2PC e 3PC**: protocolos de commit atômico; o 3PC adiciona uma fase para reduzir bloqueios.
- **Consistência forte**: toda leitura vê a última escrita (finanças, estoque).
- **Consistência eventual**: réplicas convergem com o tempo (feed social, DNS); Cassandra e DynamoDB.
- **Consistência causal**: operações relacionadas são vistas na mesma ordem (chat, edição colaborativa); usa vector clocks.
- **Read-your-writes**: o mesmo cliente enxerga a própria escrita (perfil de usuário).
- **Linearizabilidade**: cada operação parece instantânea numa ordem única; combinada entre objetos vira serializabilidade.
- **Active-passive e active-active**: um standby assume; vários nós ativos dividem carga.
- **Erasure coding (Reed-Solomon)**: redundância com menos espaço que réplica completa.
- **Heartbeat**: sinal periódico para detectar falha rápido.

## Mental Models
- Use consistência forte quando o erro custa dinheiro; use eventual quando uma divergência breve é aceitável e latência importa.
- Use replicação síncrona para consistência forte (mais latência) e assíncrona para vazão (risco de inconsistência temporária).
- Pense em CAP como escolha feita no momento da falha, e em PACELC como o custo diário, mesmo sem falha.

## Anti-patterns
- **Assumir que a rede é confiável**: toda chamada remota precisa de timeout e plano para falha.
- **Relógios iguais entre nós**: deriva de relógio corrompe ordenação; NTP ajuda, mas não elimina.
- **Distribuir sem monitorar**: sem alertas, logs e checagens de saúde não há operação segura.
- **Round-robin ou DNS estático achando que balanceiam carga real**: não consideram a carga atual.

## Reference Tables
| Sistema | Classificação do livro | Observação |
|---|---|---|
| HBase, Spanner, YugabyteDB | CP | Podem recusar operações em partição |
| Cassandra, Couchbase, DynamoDB | AP | Podem devolver dado antigo |
| PostgreSQL ou MySQL isolados | CA | Só sem partição |
| DynamoDB, Cassandra | PA/EL | Disponibilidade e baixa latência |
| Spanner, YugabyteDB | PC/EC | Consistência com mais latência |

| Algoritmo de balanceamento | Vantagem | Limite |
|---|---|---|
| Round-robin | Simples | Ignora carga |
| Weighted round-robin | Respeita capacidade | Pesos manuais |
| Least connections | Bom com tempos variados | Custo de contar conexões |
| Least response time | Reflete desempenho atual | Exige medir |
| IP hash | Persistência de sessão | Distribuição desigual |
| Random | Trivial | Pode desequilibrar |

Estratégias: DNS, hardware (F5, Citrix), software (HAProxy, NGINX), no cliente (gRPC), na aplicação.

## Key Takeaways
1. Revise o projeto contra as falácias; cada uma vira um requisito (timeout, retry, criptografia, compressão).
2. Declare por serviço se ele é CP ou AP e a consistência que oferece.
3. Elimine SPOF com replicação, failover e orquestração (Kubernetes).
4. Use health checks e auto scaling junto do balanceador.
5. Gerencie configuração com versionamento e IaC, e segredos com Vault ou IAM.
6. Go serve bem: goroutines baratas, `net/http` e `net/rpc` na biblioteca padrão, binário estático, tipagem estática e suporte a JSON e protobuf.

## Connects To
- **Ch 4**: microsserviços criam o problema distribuído.
- **Ch 6**: como os serviços conversam (REST, gRPC, GraphQL).
- **Ch 7**: NewSQL e consistência dos dados.
- **Ch 8**: escalabilidade e disponibilidade.
