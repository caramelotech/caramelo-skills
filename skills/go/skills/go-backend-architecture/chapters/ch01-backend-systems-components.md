# Capítulo 1: Backend Systems Components

## Core Idea
Um backend robusto é a soma de oito componentes que precisam ser pensados juntos: linguagem, controle de versão, modelagem de dados, segurança, APIs, testes, deploy/monitoramento e nuvem. O capítulo é um mapa; os detalhes vêm nos capítulos seguintes.

## Frameworks Introduced
- **Os 8 componentes de um backend**: server-side programming, source code version control, data modeling, security, application programming interfaces, system testing, deployment and monitoring, cloud services.
  - When to use: como checklist de arquitetura ao iniciar ou auditar um serviço.
  - How: para cada componente, registrar a decisão tomada e o trade-off aceito.
- **Trade-offs na escolha de linguagem** (5 eixos): desempenho x produtividade, concorrência e escalabilidade, ecossistema, integração com infraestrutura, manutenção de longo prazo.
  - How: Go, Rust e C++ ganham em desempenho; Python e Ruby em ciclo de desenvolvimento; Java e Go têm concorrência como projeto; Java e C# integram melhor com legado corporativo; linguagens estáticas (Java, Go, Rust) envelhecem melhor que as dinâmicas.
- **Pirâmide de tipos de teste** (lista do autor): unitário, integração, aceitação (UAT), regressão, desempenho, segurança, compatibilidade.
- **Ciclo de deploy**: build e integração, deploy, verificação, tarefas pós-deploy, monitoramento, escala.

## Key Concepts
- **CI/CD**: integração = merge de feature mais geração de versão; deploy = colocar a versão desejada nos servidores sem janela especial de parada.
- **Canary deployment**: nova versão roda em paralelo à antiga com tráfego real antes de assumir o serviço todo.
- **Escala vertical (scale-up)**: mais CPU/memória na mesma máquina.
- **Escala horizontal (scale-out)**: mais servidores atendendo o tráfego.
- **REST**: API sem estado sobre HTTP (GET, POST, PUT, DELETE); é o modo padrão do livro.
- **GraphQL**: um único endpoint em que o cliente declara os campos que quer.
- **gRPC**: RPC do Google com protocol buffers para request e response.
- **Autenticação x autorização**: quem você é (JWT, OAuth, sessão) x o que você pode fazer.
- **Solução híbrida**: serviços espalhados entre nuvens e datacenters próprios, usada por exigências geográficas ou de segurança.

## Mental Models
- Use REST para APIs simples orientadas a recurso; use GraphQL quando os clientes têm necessidades de dados muito variadas e mutáveis.
- Pense no deploy como um trem que sai sempre da estação: a versão pronta embarca, sem janela especial.
- Pense nos serviços de nuvem como componentes para montar eletrodomésticos: cabe ao arquiteto encaixá-los para formar uma TV ou um carro.

## Anti-patterns
- **Escolher linguagem só por moda ou familiaridade**: ignora os cinco eixos de trade-off e o tamanho do mercado de talentos.
- **Deixar a validação de entrada para depois**: SQL injection, XSS e DDoS são citados como ameaças básicas que exigem validação e sanitização desde o início.
- **Lançar sem monitoramento e métricas**: gargalos e regressões só aparecem com gráficos e alertas.

## Reference Tables
| Eixo | Favorece | Custo |
|---|---|---|
| Desempenho | C++, Rust, Go | Curva de aprendizado e mais código repetitivo |
| Produtividade | Python, Ruby | Menos tipagem e desempenho bruto |
| Concorrência | Java, Go | Python e Ruby exigem bibliotecas ou modelos assíncronos mais complexos |
| Ecossistema | JavaScript, Python (geral); Java, C# (corporativo) | Python e JS mais fracos que Java/C# em segurança corporativa madura |
| Manutenção | Java, Go, Rust (estáticas) | Dinâmicas acumulam dívida técnica em bases grandes |

## Worked Example
Modelo de e-commerce do capítulo: entidades `Product`, `Customer`, `Order` e a tabela de junção `OrderDetails (OrderID, ProductID, Quantity)`.
- Produto x pedido é muitos-para-muitos, resolvido pela junção `OrderDetails`.
- Cliente x pedido é um-para-muitos, resolvido pela chave `CustomerID` na tabela `Order`.
- Dados do exemplo: o pedido 101 do cliente 1 contém 1 Laptop e 2 Headphones; o pedido 102 do cliente 2 contém 2 Smartphones.

## Key Takeaways
1. Cubra os oito componentes antes de dizer que a arquitetura está pronta.
2. Documente APIs, código, configuração e processo de deploy: isso facilita onboarding e manutenção.
3. Monitore métricas e logs desde o primeiro deploy; automatize alertas.
4. Prefira estática e concorrente (Go) quando o foco é I/O de rede e escala.
5. Escolha entre escala vertical e horizontal a partir das métricas, não por palpite.

## Connects To
- **Ch 2**: apresenta o Go como linguagem de implementação.
- **Ch 7**: aprofunda modelagem de dados.
- **Ch 10**: aprofunda CI/CD e nuvem.
- **Ch 11**: aprofunda segurança.
