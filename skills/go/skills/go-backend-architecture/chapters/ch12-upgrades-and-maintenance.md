# Capítulo 12: Upgrades and Maintenance

## Core Idea
Atualizar é rotina. Escolha o modelo de upgrade (monolítico, rolling, phased, canary, blue-green, feature flags, hotfix) por complexidade do sistema, tolerância a risco e a downtime e infraestrutura, e use em Go o desligamento gracioso, migrações de banco versionadas e módulos com SemVer.

## Frameworks Introduced
- **Tipos de manutenção** (Tabela 12.1): corretiva, perfectiva, preventiva, emergencial, de segurança, dívida técnica, suporte ao usuário, monitoramento e logs, gestão de configuração, conformidade.
- **Motivos de upgrade**: correção de bugs, segurança, desempenho, novas funcionalidades (código, UI/UX, compatibilidade com hardware ou software, novos padrões, regulação como GDPR), mudanças de infraestrutura, migração de dados, fim de vida de dependências.
- **Oito modelos de upgrade**, com quando usar e trade-off (ver tabela).
- **Critérios de escolha**: complexidade do sistema (grandes pedem phased ou rolling), tolerância a risco (crítico pede canary ou blue-green), tolerância a downtime (rolling ou feature toggles), infraestrutura (nuvem e microsserviços combinam com rolling e blue-green; on-premises com incremental ou big-bang).

## Key Concepts
- **Rolling upgrade**: troca gradual de instâncias sem derrubar o sistema; exige compatibilidade de dados entre versão velha e nova durante a transição.
- **Phased rollout**: libera para subconjuntos de usuários em fases.
- **Canary**: nova versão em poucos servidores com tráfego real; **dark canary** (shadow testing) roda a versão nova sem expô-la aos usuários.
- **Blue-green**: dois ambientes idênticos; o tráfego troca de um para o outro e o antigo vira fallback.
- **Feature flag (toggle)**: código novo em produção desligado até ativar por condição; permite A/B e rollout gradual.
- **Hotfix**: patch pequeno e isolado aplicado ao sistema em execução.
- **Desligamento gracioso**: concluir as requisições em andamento e liberar recursos antes de encerrar.

## Mental Models
- Use rolling quando downtime importa e os componentes são independentes; use blue-green quando precisa de rollback imediato e aceita dobrar a infraestrutura durante o deploy.
- Use feature flags para separar deploy de release; limpe os toggles antigos para não acumular dívida técnica.
- Use canary mais métricas por versão em sistemas críticos; o custo é um processo mais longo e a necessidade de analisar versões em paralelo.

## Anti-patterns
- **Upgrade monolítico em sistema distribuído grande**: downtime longo e rollback complicado; serve a sistemas pequenos ou não críticos.
- **Rolling sem compatibilidade reversa dos dados**: versões coexistem durante a transição.
- **Matar o processo sem tratar o sinal**: quebra requisições em andamento.
- **Flags que ninguém remove**: complexidade e dívida técnica.
- **Hotfix grande**: só mudanças pequenas, isoladas e testadas.
- **Imagem `latest` no Deployment**: o rollout e o rollback perdem rastreabilidade.

## Code Examples
```go
// Desligamento gracioso: sinal de término e Shutdown com timeout.
srv := &http.Server{Addr: ":8080"}
go func() {
	if err := srv.ListenAndServe(); err != nil && err != http.ErrServerClosed {
		log.Fatalf("listen: %s\n", err)
	}
}()

stop := make(chan os.Signal, 1)
signal.Notify(stop, os.Interrupt, syscall.SIGTERM)
<-stop

ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
defer cancel()
if err := srv.Shutdown(ctx); err != nil {
	log.Fatal("Server forced to shutdown:", err)
}
log.Println("Server exiting")
```
- **What it demonstrates**: `srv.Shutdown(ctx)` espera as requisições ativas até o timeout. O livro captura só `os.Interrupt`; no Kubernetes o sinal de parada é `SIGTERM`, por isso foi incluído aqui.

```yaml
strategy:
  type: RollingUpdate
  rollingUpdate:
    maxSurge: 1
    maxUnavailable: 0
```
- **What it demonstrates**: sobe uma réplica nova por vez e só remove uma antiga depois que a nova está pronta; sem queda de capacidade.

## Reference Tables
| Modelo | Melhor para | Vantagem | Custo |
|---|---|---|---|
| Monolítico | Sistemas pequenos ou não críticos | Simples de planejar | Downtime e rollback difícil |
| Rolling | Nuvem e microsserviços | Downtime zero ou mínimo, rollback isolado | Complexo; exige compatibilidade |
| Phased rollout | Base grande de usuários | Menor risco, feedback real | Longo; múltiplas versões |
| Canary | Missão crítica | Risco baixo, detecção precoce | Demorado; analisar versões em paralelo |
| Blue-green | Alta disponibilidade e rollback rápido | Troca sem downtime | Infraestrutura em dobro |
| Feature flags | Entrega contínua | Liga e desliga sem redeploy, A/B | Complexidade e dívida de toggles |
| Hotfix | Correção crítica pequena | Sem reinício | Só mudança isolada e testada |

| Ferramenta Go | Uso |
|---|---|
| `http.Server.Shutdown`, `os/signal` | Desligamento gracioso |
| `air` (air-verse), `goreload` | Hot reload em desenvolvimento |
| `golang-migrate`, `pressly/goose` | Migrações de banco |
| `go-feature-flag`, `flagd`, Unleash | Feature flags |
| Istio ou Envoy | Canary na camada de infraestrutura |

## Worked Example
Migração de banco: com `golang-migrate`, o comando `migrate -database postgres://user:password@localhost:5432/dbname -path ./migrations-file up` aplica o arquivo SQL que cria a tabela `users (id SERIAL PRIMARY KEY, name VARCHAR(100), email VARCHAR(100))`. Para dependências, `go mod tidy` e `go get example.com/newlib@v2.0.0` atualizam o módulo, respeitando SemVer.

Nota de precisão: o `air` é para desenvolvimento, não para trocar binário em produção (lá se usa rolling update ou blue-green). A caminho de módulo com major v2 ou superior exige o sufixo `/v2` no path do módulo. O trecho de feature flag do livro omite o import de `ffcontext` e usa `BoolVariationDetails`, que devolve struct; confirme a API da versão atual do `go-feature-flag`.

## Key Takeaways
1. Escolha o modelo de upgrade pelas quatro variáveis: complexidade, risco, downtime e infraestrutura.
2. Implemente `Shutdown` com timeout e trate `SIGTERM` em todo serviço Go.
3. Com rolling update, use `maxUnavailable: 0` quando a capacidade não pode cair e mantenha compatibilidade de dados e API entre versões.
4. Versione as migrações de banco e rode-as como parte do pipeline, de forma compatível com a versão anterior.
5. Use feature flags para separar deploy de release e remova as flags concluídas.
6. Planeje a manutenção de forma explícita: corretiva, preventiva, de segurança, dívida técnica e conformidade.

## Connects To
- **Ch 8**: confiabilidade e manutenibilidade.
- **Ch 9**: rolling updates, canary e `kubectl rollout`.
- **Ch 10**: CI/CD e Day 2 operations.
- **Ch 11**: patches de segurança.
