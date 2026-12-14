# Capítulo 4: Microservices

## Core Idea
Microsserviços, containers e Kubernetes são o resultado da evolução do deploy. O capítulo compara monólito, SOA e microsserviços, VMs e containers, e apresenta a arquitetura do Kubernetes. Teste de ouro do autor (citando Sam Newman): dá para mudar um serviço e fazê-lo entrar em produção sozinho, sem mexer em mais nada?

## Frameworks Introduced
- **A regra de ouro dos microsserviços**: um serviço deve poder ser alterado e implantado isoladamente.
  - When to use: como teste de fronteira ao desenhar ou cortar serviços.
  - How: se mudar um serviço obriga a mudar ou implantar outro junto, a fronteira está errada.
- **Trilha da evolução do deploy**: instalação manual, scripts e gerenciadores de pacote (APT, YUM), cliente-servidor, SaaS web, virtualização (VMware, Xen, KVM), containers (Docker, Kubernetes), CI/CD, infraestrutura como código (Terraform, Ansible, Chef), serverless (AWS Lambda, Azure Functions), microsserviços e edge computing.
- **Boas práticas de microsserviços** (5): API Gateway, service discovery com balanceador de carga, circuit breaker, comunicação orientada a eventos, containers com orquestração.

## Key Concepts
- **Monólito**: uma unidade, um repositório, em geral uma linguagem; simples, mas escala e implanta tudo junto.
- **SOA**: serviços fracamente acoplados e reutilizáveis, com protocolos pesados (SOAP, ESB) e banco compartilhado.
- **Microsserviço**: serviço pequeno e autônomo, modelado em torno de um domínio de negócio, com dados próprios.
- **Circuit breaker**: corta chamadas a um serviço que falha por um tempo, evitando falha em cascata.
- **VM**: emula a máquina inteira com SO convidado; isolamento forte, custo e partida lentos.
- **Container**: virtualiza no nível do processo e compartilha o kernel do host; leve, portátil, parte em segundos.
- **Pod**: menor unidade implantável do Kubernetes (um ou mais containers com rede e armazenamento compartilhados).
- **Plano de controle (master)**: API server, scheduler, controller manager e etcd.
- **Nós de trabalho (worker)**: kubelet, container runtime, kube-proxy e pods.
- **Service, Ingress, CNI**: acesso e balanceamento entre pods, roteamento L7 externo, plugins de rede.
- **PV, PVC, StorageClass**: volume persistente, pedido de armazenamento por pod e política de provisionamento dinâmico.
- **CRD e custom controller**: extensões da API do Kubernetes para recursos próprios.

## Mental Models
- Use monólito quando o projeto é de pequeno a médio porte, com escala limitada e time pequeno; migre quando escala, ritmo de deploy ou tamanho dos times travarem.
- Pense em microsserviços como trocar complexidade de código por complexidade operacional.
- Use containers quando importa densidade, portabilidade e partida rápida; use VMs quando importa isolamento forte (multi-inquilino, segurança) ou legado.

## Anti-patterns
- **Microsserviços sem plataforma de operação**: exigem orquestração, descoberta, balanceamento, tracing distribuído, log e tolerância a falhas.
- **Dados compartilhados entre serviços**: é o acoplamento da SOA; no microsserviço cada serviço tem seu banco.
- **Dependências escondidas entre serviços**: mudanças que quebram outros serviços e cascata de falhas; exigem versionamento e compatibilidade reversa.
- **Adotar sem alinhar a organização**: cobra times multifuncionais, propriedade do serviço e governança.

## Reference Tables
| Característica | SOA | Microsserviços |
|---|---|---|
| Granularidade | Grossa, processos de negócio inteiros | Fina, uma capacidade de negócio |
| Comunicação | SOAP e ESB | HTTP/REST ou filas (RabbitMQ, Kafka), ponto a ponto |
| Dados | Banco ou modelo comum | Um banco por serviço |
| Governança | Centralizada | Descentralizada, autonomia dos times |
| Tecnologia | Corporativa tradicional | Diversa e flexível |

| Aspecto | VM | Container |
|---|---|---|
| Virtualiza | Hardware | SO no nível do processo |
| Isolamento | Forte | Leve, por namespace |
| Overhead | Alto (SO convidado) | Baixo |
| Portabilidade | Menor | Alta |
| Partida | Lenta | Segundos |

## Key Takeaways
1. Aplique o teste de ouro antes de criar um serviço novo.
2. Dê a cada serviço seu banco; aceite consistência eventual e desenhe para ela.
3. Ponha API Gateway na frente, service discovery e circuit breaker entre os serviços.
4. Instrumente log e tracing já no desenvolvimento, para depurar chamadas entre serviços.
5. Padronize em containers orquestrados pelo Kubernetes; entenda plano de controle e nós antes de operar.
6. Monólito continua válido para escopo e time pequenos: não migre sem dor concreta.

## Connects To
- **Ch 5**: consistência, particionamento e falhas dos sistemas distribuídos.
- **Ch 6**: REST, gRPC e GraphQL entre serviços.
- **Ch 9**: Docker e Kubernetes na prática para serviços Go.
- **Ch 12**: estratégias de atualização.
