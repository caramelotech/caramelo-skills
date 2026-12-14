# Capítulo 11: Securing Your Server

## Core Idea
Segurança entra em todas as fases do ciclo de vida: princípios (autenticação, autorização, criptografia, código seguro), o OWASP Top 10 como mapa de riscos, detecção e prevenção de vazamentos, TLS, uma bateria de ferramentas por tipo de teste e práticas específicas de Go (validação, erros, concorrência, `govulncheck`, `gosec`, mTLS).

## Frameworks Introduced
- **OWASP Top 10 (versão 2021, a vigente quando o livro foi escrito)**: Broken access control, Cryptographic failures, Injection, Insecure design, Security misconfiguration, Vulnerable and outdated components ("stale components"), Authentication failures, Software and data integrity failures, Logging and monitoring failures, SSRF.
- **Autenticação**: fator único (SFA), multifator (MFA: algo que sabe, tem, é), baseada em certificado, baseada em token (OAuth).
  - Prevenção: modelo zero trust, políticas de senha forte, MFA, tokens de vida curta com refresh, bloqueio de conta por tentativas, auditorias, RBAC.
- **Autorização**: RBAC, ABAC, DAC, controle de acesso mandatório (MAC), PBAC (por exemplo, XACML).
  - Prevenção: privilégio mínimo (PoLP), controles integrados em todos os sistemas, revisões periódicas de acesso, imposição automatizada de políticas, segregação de funções (SoD).
- **Detecção de vazamento de dados**: IDS/IPS, DLP, UBA, FIM, SIEM.
- **Mapa de ferramentas por tipo de teste**: SAST (SonarQube, Checkmarx, Fortify), DAST (OWASP ZAP, Burp Suite, Acunetix), SCA (Dependabot, Snyk, Black Duck), IAST, RASP, pentest (Metasploit, Kali, Nmap), rede (Wireshark, Snort, Suricata), gestão de vulnerabilidades (Nessus, QualysGuard, OpenVAS), SIEM (Splunk, QRadar, ArcSight), containers e nuvem (Aqua, Falco, Twistlock), backup e DR (Veeam, Acronis, Rubrik).

## Key Concepts
- **TLS**: criptografia, autenticação por certificado de CA, integridade por MAC e forward secrecy (Diffie-Hellman efêmero); duas fases, handshake e record protocol.
- **Vazamento x violação**: vazamento costuma vir de falha de prática ou erro humano; violação envolve intrusão deliberada.
- **Zero trust**: nenhuma entidade é confiável por padrão; verificação em cada etapa de acesso.
- **mTLS**: cliente e servidor se autenticam entre si (`crypto/tls`).
- **Backup isolado (air gap)**: cópia separada do armazenamento primário, defesa contra ransomware.
- **Ferramentas OWASP**: ZAP, Dependency-check, ASVS, SAMM, Testing Guide, Proactive Controls.

## Mental Models
- Use RBAC quando os papéis são bem definidos; use ABAC quando a decisão depende de atributos (departamento, sensibilidade, horário).
- Use MFA e tokens curtos para reduzir o dano de uma credencial roubada.
- Combine camadas de ferramentas (SAST, DAST, SCA, runtime), nenhuma cobre sozinha.

## Anti-patterns
- **Confiar na entrada do usuário**: valide tipo, tamanho, formato, borda e intervalo; sanitize.
- **Mensagens de erro e logs com dados sensíveis**: erros não devem vazar detalhes de implementação nem dados como número de conta.
- **Uso de `unsafe` e `reflect` sem necessidade**.
- **Hash antigo (MD5)**: prefira SHA-256.
- **Dependências desatualizadas**: use `govulncheck`, Dependabot e Snyk.
- **Backup acessível pelo ambiente comprometido**: precisa ficar fora do alcance do ambiente primário.
- **Segurança só no final do projeto**: integre ao CI/CD (DevSecOps).

## Code Examples
O capítulo é conceitual e não traz um trecho de código completo em Go; ele nomeia os pacotes e comandos da pilha de segurança. Padrão de uso:
```go
// mTLS: servidor exige certificado do cliente (crypto/tls).
cfg := &tls.Config{
	MinVersion: tls.VersionTLS13,
	ClientAuth: tls.RequireAndVerifyClientCert,
	ClientCAs:  caPool,
}
srv := &http.Server{Addr: ":8443", TLSConfig: cfg}
log.Fatal(srv.ListenAndServeTLS("server.crt", "server.key"))
```
- **What it demonstrates**: o que o autor descreve em texto (TLS 1.3 e autenticação mútua com `crypto/tls`), escrito como exemplo ilustrativo; `caPool` é um `*x509.CertPool` que você monta.

## Reference Tables
| Ferramenta Go | Para quê |
|---|---|
| `crypto/aes`, `crypto/sha256`, `crypto/rand` | Criptografia, hash seguro e números aleatórios seguros |
| `crypto/tls` | TLS e mTLS |
| `govulncheck` | Vulnerabilidades conhecidas em código e dependências |
| `gosec` | Credenciais fixas no código e algoritmos fracos |
| `staticcheck` | Bugs, code smells e problemas de segurança |
| `go run -race` | Detecta condições de corrida |
| `jwt-go` | JWT em APIs REST |

| Controle | Detalhe do livro |
|---|---|
| TLS | Use a versão mais recente (1.3); certificados de CAs confiáveis com RSA de 2048 bits ou ECDSA de 256 bits |
| Tokens | Curtos, com refresh, protegidos por criptografia |
| Senhas | Complexas, expiração, gerenciador de senhas |

## Key Takeaways
1. Trate o OWASP Top 10 como checklist de revisão de design e de código.
2. Valide e sanitize toda entrada na fronteira do serviço, e escape caracteres especiais.
3. Imponha TLS 1.3 em todo tráfego e mTLS entre microsserviços.
4. Rode `govulncheck`, `gosec`, `staticcheck` e `go test -race` no CI.
5. Aplique privilégio mínimo, MFA, revisão periódica de acessos e logs de auditoria com alertas.
6. Mantenha backups isolados, teste a restauração e tenha plano de resposta a incidentes com simulados.

## Connects To
- **Ch 6**: OAuth, JWT e HTTPS nas APIs.
- **Ch 9**: segurança de containers, RBAC do Kubernetes, secrets.
- **Ch 10**: DevSecOps no pipeline.
- **Ch 12**: atualizações e patches.
