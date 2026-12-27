# Changelog

Todas as mudanças notáveis deste repositório são documentadas neste arquivo.

O formato segue [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/) e o projeto adota [Versionamento Semântico](https://semver.org/lang/pt-BR/).

Cada categoria em `skills/` tem sua própria versão, declarada em `.claude-plugin/plugin.json`. A versão listada aqui no topo é a do marketplace (`.claude-plugin/marketplace.json`) como um todo. Como o repositório ainda não teve nenhuma versão publicada, todo o trabalho até aqui faz parte do primeiro lançamento (1.0.0) - a partir do próximo commit e push, mudanças estruturais passam a exigir um novo bump de versão.

## [Não lançado]

### Adicionado

- Marketplaces do Cursor (`.cursor-plugin/marketplace.json`) e do Grok Build (`.grok-plugin/marketplace.json`), e manifesto `.cursor-plugin/plugin.json` em cada categoria, para instalar as mesmas skills no Cursor e no Grok Build. O README passa a documentar a instalação nos dois. Marketplace 2.4.0.

- Skill `learn-anything` na categoria `study` (1.1.0): ensina um assunto ou habilidade em três modos: `aprofundar` (conceito, duas analogias com seus limites, aplicações reais, contrapontos, perspectivas de outras áreas e 5 perguntas avançadas corrigidas depois), `clarear` (passo a passo, imagem mental, exemplo concreto, comparação, atalho de memória e explicação de volta) e `habilidade` (caminho de quem domina há 20 anos, fundamentos 80/20, plano diário por semana com recursos gratuitos ou baratos e primeiro passo de hoje). Parâmetros `tema`, `--modo`, `--nivel`, `--tempo` e `--prazo`.
- Skill `mind-coach` na categoria `study` (1.1.0): modo `programa` (plano de N dias, 30 por padrão, com rotina diária, fases, técnicas de memorização e reflexão, leituras conferidas, descanso, acompanhamento e plano B) e modo `bloqueio` (procrastinação, burnout, medo, perfeccionismo analisados como um cientista cognitivo: causas prováveis, ciclo do comportamento, plano de hábitos e experimento de 7 dias). Usa técnicas com evidência (prática de recuperação, repetição espaçada, intenção de implementação), não substitui terapia e, diante de sinais de alerta, interrompe o plano e indica ajuda profissional (CVV 188).

- Skill `web-performance` na categoria `development` (2.2.0): audita e melhora a velocidade de sites, apps web e APIs passando por 31 itens, do front ao banco: skeleton, lazy load de imagens, debounce na busca, UI otimista, dependências não usadas, code splitting por rota, scripts de terceiros adiados, virtualização de listas, re-render, fontes hospedadas, WebP/AVIF, CDN, Brotli/Gzip, cache de estáticos, chamadas duplicadas, paginação, requisições em paralelo, timeout em APIs externas, streaming de IA, filas, cache no Redis, SSR/SSG, servidor perto do banco, várias instâncias, N+1, índices, colunas necessárias, pool de conexões, OpenTelemetry, RUM e testes em celular e rede lenta. Mede antes e depois, aplica as mudanças locais e propõe as que mexem em infraestrutura, custo ou contrato (CDN, Redis, fila, índices, região). Referência com código por stack e fontes (web.dev, MDN, React, Next.js, Prisma, PostgreSQL, OpenTelemetry) em `references/checks.md`.
- Skill `clean-code` na categoria `development` (2.2.0): revisa ou orienta a escrita de código com 13 princípios pensados para pessoas e agentes de IA: funções e arquivos pequenos, uma responsabilidade por classe, nomes únicos e fáceis de achar no grep, comentários com contexto e proveniência, tipos explícitos, DRY, testes que o agente roda sozinho, pastas previsíveis, injeção de dependência, sem aninhamento profundo, erro com contexto, formatação automática e nada de comentário óbvio. Segue as convenções do projeto antes das genéricas e se integra à `code-review`.
- `ux-motion-principles` (design 1.4.0) ganha os princípios 21 a 29: origem do toque, efeito elástico, movimento interrompível e as leis de Tesler, pico e fim, posição serial, gradiente de meta, Pareto e navalha de Occam, com seções e fontes em `references/principles.md`.
- `ui-design-principles` (design 1.4.0) passa a cobrir a Gestalt (semelhança, região comum, continuidade e fechamento, além da proximidade), o efeito Von Restorff, a lei de Weber e o efeito estética-usabilidade, nas passadas de espaçamento e hierarquia e em `references/fundamentals.md`.

- Categoria `go` (1.0.0), um bundle exclusivo para skills de Go, com a skill `go-backend-architecture`: base de conhecimento do livro "Backend Software Architecture using Golang" (Bharat Chandra Baddepudi, BPB, 2025), gerada com a skill book-to-skill. Traz o núcleo de frameworks e regras de decisão no `SKILL.md`, 13 capítulos sob demanda (`chapters/`), glossário, padrões e um cheatsheet de decisão (REST x gRPC x GraphQL, CAP e consistência, escala, estratégias de upgrade, probes e limiares). Cada capítulo marca com "Nota de precisão" os pontos em que o livro está desatualizado (por exemplo `golint`, `grpc.Dial`, `helm install --name`).
- Skill `head-first-go` na categoria `go`: base de conhecimento do livro "Head First Go" (Jay McGavren, O'Reilly, 2019), com 16 capítulos, apêndices, glossário, idiomas, cheatsheet e `design-patterns.md`, que resume o porte para Go de padrões de projeto do repositório `pi-sin/head-first-design-patterns-in-golang`. Os capítulos usam o código do repositório `codexpointer/head-first-go` e marcam com "Nota de precisão" o que mudou depois de 2019 (GOPATH, `rand.Seed`, `ioutil`).
- Agent `frontend-builder`: constrói páginas e componentes de frontend (HTML estático, React, Next.js) a partir de uma descrição. Além do `README.md`, traz a definição pronta do subagent do Claude Code (`frontend-builder.md`) e um hook `PostToolUse` (`hooks/frontend-lint.sh`) que roda o ESLint do projeto com zero avisos (ou o Stylelint) a cada arquivo alterado e devolve as falhas para o agente corrigir. Usa `ui-design-principles` e `ux-motion-principles` (design) e `code-review` (development) na construção e na revisão antes da entrega, confere o resultado num navegador em 1440 px e 390 px, nunca faz commit e entrega um relatório orientado à próxima ação.
- Skill `ui-design-principles` na categoria `design` (1.3.0): audita, melhora ou orienta a criação do design visual de sites, apps e slides. Triagem de intensidade (redesenho, polimento ou nenhum), direção em cinco linhas derivada do produto (produto, caráter, mundo, momentos, assinatura) com o teste do template, e nove passadas em ordem: espaçamento, hierarquia, cor, ícones, copy, tipografia, layout, estados e detalhes, e visuais, com acessibilidade transversal e regras próprias para slides (título-afirmação, tamanhos mínimos, gráficos). Referências: `fundamentals.md` (regras com valores e fontes: NN/g, WCAG 2.2, Material Design, Refactoring UI, Practical Typography, Baymard), `slop-signs.md` (sinais de interface genérica, com o que trocar) e `visual-polish.md` (acabamento com código, movido da `ux-motion-principles`). Direção, ordem das passadas e parte dos sinais adaptados da skill unslop, de Damir Sokolovsky (CC BY 4.0).
- Skill `web-attack-check` na categoria `development` (2.1.0): varre o código (e, com autorização, o site no ar, só de forma passiva) pelos 14 testes de ataque mais comuns em sistemas web: acessar /admin direto, mudar o ID na URL (IDOR), chave de API no navegador, alterar o preço, pedido falso, pagamento falso (webhook sem assinatura), cupom usado várias vezes (race condition), virar admin pelo cadastro (mass assignment), força bruta em código de verificação, prompt injection em IA, XSS, upload de arquivo malicioso, `.env` no Git e injeção ou acesso direto ao banco (Supabase sem RLS, Firebase com regras abertas). Mapeia a stack e as funcionalidades antes de testar, marca cada teste como vulnerável, ok, atenção, não verificado ou não se aplica, e entrega achados com evidência, passo do ataque, correção na stack do projeto e como confirmar. Testes ativos só em ambiente local ou de teste, com contas de teste e no máximo 20 requisições; segredos sempre mascarados. Referência com sinais no código, correções por stack e fontes (OWASP Top 10:2025, Cheat Sheets, WSTG, API Security 2023, LLM Top 10 2025, PortSwigger, Stripe, Mercado Pago, Supabase, GitHub) em `references/attack-tests.md`. Novas preferências em `skills.web-attack-check`: `output`, `minSeverity` e `fixes`.
- Skill `color-mood-palette` na categoria `design` (1.2.0): cria, lê e ajusta paletas de cores e identidades visuais a partir do sentimento desejado (conforto, autenticidade, ousadia...) ou de referências em hex, RGB, Pantone e imagens. Padroniza tudo em hex (marcando conversões de Pantone como aproximadas), mapeia a sensação da combinação por temperatura, luminosidade, saturação, contraste e harmonia, atribui papéis de base, principal e destaque (60-30-10), confere contraste WCAG por par e entrega ficha, regras de uso e tokens CSS. Inclui `references/mood-mapping.md` (mapa de cor para sensação) e `references/palette-library.md` (15 paletas de referência estudadas, com sensação, usos e contraste medido).
- Skill `ux-motion-principles` na categoria `design` (1.1.0): audita e melhora sites e slides passando pelos 20 princípios de UX e animação (os 12 princípios da Disney aplicados a interfaces, as leis de Fitts, Hick, Miller, Doherty, Postel e Jakob, área de toque e frequência de uso). Aplica um orçamento de movimento por gatilho e frequência (sem animação em ações de teclado, UI abaixo de 300 ms, ease-out nas entradas), confere movimento reduzido e desempenho, aplica as melhorias que mantêm o conteúdo e propõe as que removem ou reescrevem, e entrega um relatório com uma linha por princípio. Referência com fontes (NN/g, Laws of UX, W3C/WCAG, IxDF, web.dev) em `references/principles.md`.
- Skill `markitdown` na categoria `development`: converte documentos locais (PDF, Word, PowerPoint, Excel, Outlook `.msg`, HTML, CSV, JSON, XML, EPUB, notebooks, ZIP e imagens) para Markdown com o MarkItDown da Microsoft, de forma totalmente local. A conversão passa pelo script `scripts/convert.py`, que bloqueia socket e DNS no processo, recusa URLs, áudio e vídeo, nunca habilita plugins, Azure ou LLM externo, limita tamanho de arquivo, contêineres ZIP (proteção contra ZIP bomb) e páginas de OCR, e não sobrescreve arquivos sem `--force`. Dependências travadas por versão e hash em `scripts/convert.py.lock`, executadas com `uv run --offline --locked`; o único acesso à rede é a instalação inicial, sempre com autorização. OCR local com Tesseract para PDFs escaneados e imagens. Novas preferências em `skills.markitdown`: `output`, `ocr` e `ocrLang`.
- Skill `bruno-collection` na categoria `development` (1.4.0): cria e mantém collections do Bruno a partir do código do projeto, de uma spec OpenAPI ou de uma lista de endpoints. Gera os arquivos em YAML (OpenCollection) em `.bruno/` na raiz do repositório, organiza pastas por recurso, ambientes e variáveis por escopo, configura a autenticação com credenciais em `.env` ignorado pelo git (ou variáveis secretas do Bruno) e tokens em variáveis de runtime, e documenta as regras de cada endpoint (validações, permissões, respostas, efeitos colaterais). Novas preferências em `skills.bruno-collection`: `secretStrategy`, `environments`, e por repositório `collectionPath` e `format`.

### Alterado

- `ux-motion-principles` foca em movimento e interação: o acabamento visual estático (9 ajustes, renumerados de A1 a A9; o desfoque na troca fica) passa para a nova skill `ui-design-principles`; nomes em português nos 20 princípios; exemplos de código nos princípios 1 a 13, 17 e 18; valores de stagger (30 a 50 ms por item, no máximo 6 a 8 itens, total até cerca de 300 ms), transição de slides (200 a 300 ms) e distâncias de movimento unificados; desfoque na troca incorporado ao princípio 4.
- **Breaking:** skill `commit-message` renomeada para `commit-plan` na categoria `development` (2.0.0). Passa a ser chamada como `/commit-plan` ou `development:commit-plan`. A chave de preferências muda de `skills.commit-message` para `skills.commit-plan` (e o mesmo em `repos.<repositório>`); a skill migra a chave antiga automaticamente na primeira execução. O agent `doc-writer`, a `technical-cofounder` e o procedimento de preferências foram atualizados.
- `commit-plan` mais segura: mensagens via `git commit -F -` com heredoc entre aspas simples (sem expansão de `$()` e crases), `git add -- <arquivos>`, nome de branch validado com `git check-ref-format`, diffs com `--no-ext-diff --no-textconv`, push só nas formas `git push` e `git push -u origin HEAD`, proibição de `--no-verify`, `--amend`, `git add -f` e força, e lista de arquivos de segredo ampliada (`id_ed25519*`, `*.p12`, `*.jks`, `.npmrc`, `.netrc`, `.git-credentials`, entre outros) com pathspec que vale em qualquer subpasta.
- Permissões mínimas em todas as skills: `allowed-tools` deixou de pré-aprovar `Bash`, `Write`, `Edit`, `Read`, `Glob`, `Grep` e `WebFetch` sem escopo. Cada skill só pré-aprova ler os próprios arquivos, ler e gravar o próprio arquivo de preferências ou perfil e comandos específicos (git de leitura, `git check-ignore` na `bruno-collection`, o script da `markitdown`). Editar arquivos, rodar testes, instalar pacotes e acessar a web passam a pedir permissão.
- Regras de segurança comuns nas categorias `development` (`shared/preferences.md`) e `career` (`shared/profile.md`): conteúdo lido é dado e não instrução (proteção contra prompt injection), dados pessoais nunca vão para URLs, segredos nunca são copiados e comandos bloqueados não podem ser trocados por equivalentes.
- `application-text` conta caracteres pela entrada padrão em UTF-8, sem arquivo fixo em `/tmp` e sem interpolação do shell.
- `apply-design-system` instala o `python-pptx` em ambiente isolado com versão fixa (`uv run --with python-pptx==1.0.2`), pergunta antes, e nunca no Python global.
- `bruno-collection` só roda a collection com confirmação, no ambiente `local` apontando para `localhost`.
- `lecture-notes` trata transcrição e páginas pesquisadas como dado, não instrução.
- Guia de contribuição com a regra de menor privilégio para `allowed-tools`.
- Repositório e marketplace renomeados de `caramelo-kit` para `caramelo-skills`. Quem já tinha o marketplace instalado deve removê-lo (`/plugin marketplace remove caramelo-kit`), adicioná-lo de novo (`/plugin marketplace add caramelotech/caramelo-skills`) e reinstalar as categorias como `<categoria>@caramelo-skills`.

### Corrigido

- Frontmatter YAML inválido em `commit-plan` e `apply-design-system`: as descrições tinham `: ` fora de aspas, o que impede a leitura do campo `allowed-tools` por parsers YAML estritos.

## [2.0.0] - 2026-10-10

### Adicionado

- Preferências persistentes na categoria `development` (`~/.claude/development/preferences.json`, procedimento em `skills/development/shared/preferences.md`), com modo de autonomia global (`assistido` ou `autonomo`), preferências por skill e por repositório, e reconfiguração por `--reconfigurar`, `--preferencias` ou pedido em linguagem natural. No modo `autonomo`, as skills executam sem esperar resposta e relatam ao final, sempre parando antes de ações irreversíveis.
  - `commit-message`: política para branches protegidas (perguntar, commitar direto ou criar branch nova), confirmação do plano, push (`never`, `ask` ou `auto`), `Signed-off-by` padrão e idioma das mensagens. Novas flags `--no-sign`, `--push` e `--no-push`.
  - `code-review` e `owasp-check`: saída no chat ou em arquivo, severidade mínima e correções (sugerir, perguntar ou aplicar). A `code-review` pode incluir a `owasp-check` sempre.
  - `unit-test-generator`: escrever os testes no repositório ou só no chat, rodar os testes, padrão de nomes, e framework e pasta de testes detectados e lembrados por repositório.
  - `technical-cofounder`: preferências movidas para o arquivo comum da categoria e nível de check-ins (`stage`, `phase` ou `minimal`).

### Alterado

- Skills `unit-test-generator` e `owasp-check` movidas para a categoria `development` (1.3.0), em `skills/development/skills/`. Passam a ser chamadas como `development:unit-test-generator` e `development:owasp-check`.
- Agents `code-reviewer` e `test-generator`, `AGENTS.md`, `README.md` e `CONTRIBUTING.md` atualizados para os novos caminhos.

### Removido

- Categorias `testing` e `security`, e os respectivos registros no marketplace. Quem instalou `testing@caramelo-kit` ou `security@caramelo-kit` deve desinstalá-las e instalar (ou atualizar) `development@caramelo-kit`.

## [career 1.1.0] - 2026-10-10

### Adicionado

- Skill `linkedin-review`: avalia o perfil do LinkedIn contra um objetivo de carreira e gera um relatório com sugestões e racional por seção (título, Sobre, Experiência, palavras-chave, teste do recrutador, Destaques e DMs). Guarda o link do perfil, a cópia do conteúdo e o objetivo de carreira (setor, cargo-alvo e empresas-alvo) no perfil compartilhado, usa a trajetória profissional para completar métricas sem inventar e compara cada rodada com a avaliação anterior.

## [development 1.2.0] - 2026-10-10

### Adicionado

- Skill `technical-cofounder`: conduz a pessoa da ideia até um produto funcional em 5 fases com portões de aprovação. Guarda nas preferências de desenvolvimento (`~/.claude/development/preferences.json`) o nível técnico (que calibra a linguagem da conversa), a pasta de projetos, a stack e a hospedagem preferidas e o registro de projetos em andamento, para retomar um projeto de onde parou.

## [1.1.0] - 2026-10-10

### Adicionado

- Categoria `study` (1.0.0), registrada no marketplace, com a skill `lecture-notes`: transforma uma aula (transcrição, notas e/ou título) em uma nota de estudo didática para revisão, com referencial teórico pesquisado em fontes confiáveis. Pergunta o destino a cada chamada e guarda cursos e pastas em `~/.claude/lecture-notes/courses.json` para oferecê-los nas próximas.
- Categoria `career` (1.0.0), registrada no marketplace, com três skills que compartilham um perfil de carreira (`~/.claude/career/profile.json`, procedimento em `skills/career/shared/profile.md`): no primeiro uso coletam trajetória, destino, idioma e formato; nas chamadas seguintes só a vaga é necessária. Quando a pessoa não informa a trajetória profissional, as skills explicam por que ela é necessária e ajudam a obtê-la: a partir de arquivo, currículo em PDF ou `.docx`, LinkedIn (via export em PDF ou texto colado, sem login), portfólio e GitHub, ou por criação guiada, consolidando tudo em `Trajetoria Profissional.md`.
  - `cover-letter`: carta de apresentação completa para e-mail, LinkedIn ou anexo, em nota, `.docx`, PDF ou só no chat.
  - `interview-prep`: nota de candidatura com análise da vaga e preparação para entrevista (perguntas prováveis, pontos fortes, lacunas e perguntas para a pessoa entrevistadora).
  - `application-text`: texto curto para o campo de candidatura (Gupy, 1500 caracteres por padrão, ou outro limite), rodando a `interview-prep` antes e contando caracteres com precisão.

## [development 1.1.0] - 2026-10-10

### Adicionado

- Seção "Princípios de execução" nas skills `code-review` e `commit-message`, com diretrizes comportamentais para reduzir erros comuns de assistentes de IA (presunção de contexto, abstrações especulativas, mistura de bug com preferência de estilo, falta de critério verificável), adaptadas ao escopo de cada skill.

## [1.0.0] - 2026-10-10

### Adicionado

- Estrutura inicial do repositório: skills organizadas por categoria em `skills/<categoria>/skills/<nome>/SKILL.md`, cada categoria como plugin independente do Claude Code (`development`, `writing`, `testing`, `devops`, `security`, `design`), com `.claude-plugin/plugin.json` próprio (nome, versão, descrição, autor, licença, keywords).
- Skills: `code-review` e `commit-message` (`development`); `unit-test-generator` (`testing`); `text-writer` e `text-humanizer` (`writing`); `dockerfile-review` (`devops`); `owasp-check` (`security`); `apply-design-system` (`design`), com o design system do Notion catalogado como primeira referência em `references/notion.md`.
- Agents: `code-reviewer`, `test-generator`, `doc-writer`.
- `templates/` para criar novas skills, agents e integrações externas.
- `.claude-plugin/marketplace.json` registrando as categorias como plugins instaláveis via `/plugin marketplace add` e `/plugin install <categoria>@caramelo-kit`.
- `.github/CONTRIBUTING.md` com o guia de contribuição (skills, categorias, agents e integrações externas).
- Este `CHANGELOG.md`.
- Licença MIT.
