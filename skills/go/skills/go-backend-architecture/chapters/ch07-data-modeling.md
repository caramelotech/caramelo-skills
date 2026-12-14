# Capítulo 7: Data Modeling

## Core Idea
Modele os dados a partir dos requisitos e dos padrões de acesso: relacional (ER, normalização) quando o formato é rígido, NoSQL desnormalizado quando escala e flexibilidade pesam mais, e streaming quando o dado é um fluxo contínuo de eventos. O capítulo mostra os conectores e bibliotecas de Go para cada caso.

## Frameworks Introduced
- **Processo de modelagem em 7 etapas**: análise de requisitos, modelo conceitual (ERD), lógico (normalização, chaves primárias e estrangeiras), físico (índices, particionamento, desnormalização, controle de acesso e criptografia), implementação (CRUD), testes e validação com documentação, manutenção e evolução.
- **Tipos de relacionamento no ER**: 1:1, 1:N, M:N, com cardinalidade no diagrama.
- **Modelagem NoSQL por tipo**:
  - Documento (MongoDB, CouchDB): agrupar o relacionado num documento, com maps e arrays para 1:N.
  - Chave-valor (Redis, DynamoDB, RocksDB): cache e sessão; chave tipo `session:user123`.
  - Famílias de colunas (Cassandra, HBase, DynamoDB): colunas agrupadas, LSM trees e WAL para escrita rápida; chave `PRIMARY KEY (device_id, send_time)`.
  - Grafo (Neo4j, Neptune): nós e arestas, ideal para redes sociais, recomendação e fraude (Cypher).
- **Modelagem de streams**: definir o esquema do evento, separar tempo do evento do tempo de processamento, planejar evolução de esquema, incluir metadados (`source`, `partition`, `offset`) e modelar agregações com estado.

## Key Concepts
- **Normalização**: elimina redundância e dependência no modelo lógico.
- **Desnormalização (NoSQL)**: aceita redundância para evitar joins na leitura.
- **Sharding e consistent hashing**: distribuir dados e carga no cluster.
- **Stream, evento, janela (window), estado**: vocabulário do processamento contínuo.
- **Event time x processing time**: use o tempo do evento em janelas para resultados corretos em sistemas distribuídos.
- **Compatibilidade para trás e para a frente**: consumidores novos leem dados antigos; consumidores antigos leem dados novos; schema registry (Confluent) versiona.
- **Connection pooling**: reuso de conexões, com tamanho ajustável.

## Mental Models
- Em relacional, modele as entidades; em NoSQL, modele as consultas.
- Use referências para dados acessados de forma independente ou que mudam muito; embuta o que é lido junto.
- Use CP/EC (NewSQL ou relacional) quando a integridade é crítica; use eventual quando latência e escala dominam (ver Cap 5).

## Anti-patterns
- **Modelo NoSQL sem conhecer as consultas**: o esquema nasce dos padrões de acesso.
- **Usar processing time em janelas**: gera resultados inconsistentes com atraso e reordenação.
- **Mudar o formato do evento sem compatibilidade**: quebra produtores ou consumidores.
- **Streaming sem controle de fluxo**: sem buffer, rate limit e backpressure, a carga variável derruba o sistema.
- **Esquecer do desligamento gracioso e de goroutines órfãs**: vazamento de memória e deadlock.

## Code Examples
```go
// Esquema de evento em Go com tags JSON.
type Event struct {
	EventID   string    `json:"event_id"`
	Timestamp time.Time `json:"timestamp"`
	Type      string    `json:"type"`
	Payload   Payload   `json:"payload"`
}

type Payload struct {
	UserID string  `json:"user_id"`
	Action string  `json:"action"`
	Value  float64 `json:"value"`
}
```
- **What it demonstrates**: contrato do evento como struct, com `Timestamp` para o event time.

```go
// sqlx: consulta com parâmetro posicional e mapeamento por tag db.
type User struct {
	ID        int    `db:"id"`
	Name      string `db:"name"`
	Email     string `db:"email"`
	BirthDate string `db:"birth_date"`
}

db, err := sqlx.Connect("postgres", "user=username dbname=mydb sslmode=disable")
if err != nil {
	log.Fatalln(err)
}
user := User{}
err = db.Get(&user, "SELECT * FROM users WHERE id=$1", 1)
```
- **What it demonstrates**: SQL explícito com mapeamento para struct, sem ORM completo.

## Reference Tables
| Banco | Conector Go citado |
|---|---|
| PostgreSQL | `github.com/jackc/pgx/v4` |
| MySQL | `github.com/go-sql-driver/mysql` com `database/sql` |
| MongoDB | `go.mongodb.org/mongo-driver/mongo` |
| Redis | `github.com/go-redis/redis/v8` |
| Neo4j | `github.com/neo4j/neo4j-go-driver/v4/neo4j` |

| Camada de dados | Ferramentas |
|---|---|
| ORM e modelos | GORM, Ent |
| SQL estendido | sqlx |
| GraphQL | gqlgen |

| Streaming | Cliente Go |
|---|---|
| Kafka | Sarama (`github.com/IBM/sarama`), também Confluent, Goka |
| Pulsar | `apache/pulsar-client-go` |
| Redis Streams | `XAdd` e `XRead` do go-redis |
| Flink | Sem SDK oficial em Go: use REST ou Kafka |

Critérios para escolher conector: concorrência e pool de conexões, compatibilidade de tipos e consultas, segurança (TLS, autenticação), facilidade de configuração por ambiente e qualidade da documentação.

## Worked Example
Modelo do ERD de hospital: entidades `Doctor (DoctorID, Name, Specialty, Salary)`, `Patient (PatientID, Name, DateOfBirth, Allergies, Medications)` e `Rooms (RoomID, Building, Floor)`; relação `Visits` entre paciente e médico (M:N) e `Manages` entre médico e salas (1:N). Na modelagem de documentos, o usuário carrega seus pedidos aninhados (`orders` com `items`); na chave-valor, a sessão fica em `session:user123` com `cart`.

Nota de precisão: os conectores `pgx/v4` e `go-redis/redis/v8` do livro têm sucessores (`pgx/v5` e `redis/go-redis/v9`). Verifique a versão atual antes de copiar.

## Key Takeaways
1. Siga o ciclo conceitual, lógico, físico antes de criar tabelas.
2. Em NoSQL, liste as consultas primeiro e desenhe o documento ou a chave a partir delas.
3. Use o pool de conexões do driver e ajuste o tamanho conforme a carga.
4. Em streaming, use event time, versione esquemas e leve metadados no evento.
5. Faça desligamento gracioso (sinais), trate erros transitórios e monitore vazão, latência e erros.
6. Prefira SQL explícito (sqlx) quando o ORM ficar limitante (ver Cap 2).

## Connects To
- **Ch 2**: ORMs em Go e seus custos.
- **Ch 5**: CAP e consistência dos armazenamentos.
- **Ch 8**: caches, particionamento e gargalos de dados.
- **Ch 11**: injeção de SQL e criptografia de dados.
