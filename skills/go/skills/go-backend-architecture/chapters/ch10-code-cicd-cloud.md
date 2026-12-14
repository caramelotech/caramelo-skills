# Capítulo 10: Code, CI/CD and Cloud

## Core Idea
Qualidade de código, DevOps e nuvem sustentam o serviço depois que ele funciona. O capítulo define código de qualidade e boas práticas em Go, as práticas de DevOps e os critérios para escolher uma ferramenta de CI/CD, as tarefas de Day 2 e como Go se integra com nuvens públicas.

## Frameworks Introduced
- **Cinco atributos de código de qualidade**: funcional, legível, eficiente, manutenível e testável.
- **Boas práticas de código em Go**: código legível e funções que fazem uma coisa, `gofmt` como padrão de formatação, convenções idiomáticas, tratamento explícito de erros com retorno antecipado e contexto via `fmt.Errorf`, comentários godoc sobre o porquê, biblioteca padrão antes de terceiros.
- **Roteiro de performance**: perfilar com `pprof` e `trace`, depois agir pelo tipo de gargalo (CPU, memória/heap, E/S, gestão de recursos, estruturas de dados).
- **Componentes de DevOps**: integração contínua, entrega contínua, infraestrutura como código, gestão de configuração, monitoramento contínuo, DevSecOps, colaboração, gestão de releases, observabilidade (logs, métricas, traces) e gestão de incidentes (SRE).
- **Day 2 operations**: monitoramento, escala, backup e DR, segurança, otimização, atualização de software, incidentes (causa raiz e post mortem), configuração, conformidade e auditoria, usuários e acessos.
- **Seis critérios para escolher CI/CD**: integração com as ferramentas existentes, escalabilidade, facilidade de uso, custo, suporte a plataformas, nuvem x on-premises.

## Key Concepts
- **CI**: merge frequente com build e testes automáticos a cada integração.
- **CD**: mantém o software sempre implantável, com deploy automático em staging ou produção.
- **IaC**: infraestrutura declarada em arquivos legíveis por máquina (por exemplo, Terraform).
- **DevSecOps**: segurança como responsabilidade compartilhada em todo o ciclo.
- **IaaS, PaaS, SaaS**: infraestrutura virtualizada, plataforma sem gerir infraestrutura, software hospedado por assinatura.
- **Multi-cloud, híbrida, serverless, edge**: tendências citadas para a nuvem.
- **Structured logging**: logs estruturados com `logrus` ou `zap`; tracing com OpenTelemetry ou Jaeger.
- **Provedores citados**: AWS, Azure, GCP, Oracle Cloud Infrastructure e Alibaba Cloud.

## Mental Models
- Use GitHub Actions se o código já está no GitHub (YAML em `.github/workflows/`), GitLab CI no GitLab, Azure DevOps com stack Microsoft e CodePipeline em AWS; use Jenkins quando precisa de máxima customização.
- Perfile antes de otimizar: o `pprof` aponta o gargalo, e só então se escolhe a correção.
- Separe refatoração cosmética de refatoração lógica em mudanças diferentes.

## Anti-patterns
- **Otimizar sem medir**: sem `pprof`, a correção tende a errar o alvo.
- **Misturar formatação e lógica no mesmo commit**: dificulta a revisão.
- **Muitas dependências**: ampliam risco de segurança e conflito; mantenha poucas, ativas e atualizadas.
- **Dependência de um único provedor**: lock-in; multi-cloud exige mudanças na aplicação.
- **Cloud sem controle de custo**: gasto pode escalar sem monitoramento.
- **Achar que o provedor cobre toda a segurança**: a responsabilidade pelos dados e aplicações continua sua.

## Code Examples
```go
// Erro explícito com contexto e retorno antecipado.
func createIdentity(id int) (string, error) {
	if id <= 0 {
		return "", fmt.Errorf("invalid input value for id: %d", id)
	}
	return "Name " + strconv.Itoa(id), nil
}

func main() {
	user, err := createIdentity(-1)
	if err != nil {
		fmt.Println("Error:", err)
		return
	}
	fmt.Println("User:", user)
}
```
- **What it demonstrates**: validação na entrada, erro devolvido (não exceção) e saída antecipada no chamador.

```go
// CPU profiling com runtime/pprof.
f, err := os.Create("cpu_pprof.txt")
if err != nil {
	log.Fatal(err)
}
defer f.Close()
pprof.StartCPUProfile(f)
defer pprof.StopCPUProfile()
// code under test runs here
```
- **What it demonstrates**: captura de perfil; análise offline com `go tool pprof cpu_pprof.txt` e os comandos `top` e `web`.

## Reference Tables
| Gargalo | Ações do livro |
|---|---|
| CPU | Algoritmo mais rápido, menos pontos de sincronização, goroutines e channels em vez de locks longos |
| Memória | Reusar alocações, pré-alocar slices, evitar referências longas e vazamentos |
| E/S | Otimizar consultas, mover trabalho para goroutine, comprimir dados (custo de CPU) |
| Estrutura de dados | Slice em vez de array para tamanho dinâmico; map para busca rápida |

| Ferramenta de CI/CD | Melhor quando |
|---|---|
| Jenkins | Customização e pipelines complexos |
| GitHub Actions | Equipe já no GitHub |
| GitLab CI/CD | Solução tudo-em-um no GitLab, nativa com Kubernetes e Docker |
| CircleCI | Nuvem, builds rápidos, bom suporte a Docker |
| Travis CI | Projetos open source simples |
| Azure DevOps | Stack Microsoft |
| AWS CodePipeline | Equipe investida em AWS |

Ferramentas de análise citadas: `go vet`, `golint`, `staticcheck`, `golangci-lint`, `gocyclo`, Snyk, OWASP dependency-check, SonarQube, Codacy, Code Climate.

## Key Takeaways
1. Rode `gofmt`, `go vet`, `staticcheck` e `golangci-lint` no CI antes do merge.
2. Cubra código novo com testes unitários, de borda e de integração, em formato de tabela.
3. Faça revisão por pares e use revisão automática (SonarQube, Codacy) como apoio.
4. Defina metas de Day 2 (monitoramento, backup testado, DR, patches, post mortem) antes do lançamento.
5. Use Terraform e IaC para ambientes reproduzíveis; Go também permite escrever providers do Terraform.
6. Em nuvem, use SDKs oficiais de Go (AWS, Azure, Google), serverless (Lambda, Azure Functions, Cloud Functions) e logs estruturados com tracing.

## Connects To
- **Ch 2**: testes, go vet e CI/CD básicos.
- **Ch 8**: manutenibilidade e monitoramento.
- **Ch 9**: containers e Kubernetes como destino do pipeline.
- **Ch 11**: DevSecOps e segurança.
