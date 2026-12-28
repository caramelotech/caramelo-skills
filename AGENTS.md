# AGENTS.md

Orientações para agentes de código (Claude Code, Cursor, Grok Build e outros) que trabalham neste repositório.

Este repositório reúne **skills** e **agents** em Markdown, instaláveis como plugins. O passo a passo para criar skill, categoria, agent ou integração está em [`.github/CONTRIBUTING.md`](.github/CONTRIBUTING.md): leia antes de criar um item e parta do modelo em `templates/`.

## O que a estrutura não mostra

- Cada pasta `skills/<categoria>/` é um plugin independente, com versão própria. A subpasta `skills/` dentro dela é exigida pelo escaneamento das ferramentas: não renomeie nem mova.
- As skills leem `skills/<categoria>/shared/` pelo caminho relativo `../../shared/`. Mover uma skill, ou copiar só a pasta dela, quebra essa leitura.
- Os manifestos são cópias mantidas à mão, e nenhuma automação confere se batem:
  - `plugin.json` de cada categoria: `.claude-plugin/` e `.cursor-plugin/` têm o mesmo conteúdo.
  - `marketplace.json` da raiz: `.claude-plugin/`, `.cursor-plugin/` e `.grok-plugin/` listam as mesmas categorias, com a mesma versão. No do Cursor, `source` não leva `./`, a versão fica em `metadata` e a versão de cada categoria não se repete.
- `plugins/` ainda não existe. O nome está reservado para integrações com ferramentas externas (VS Code, MCP), que não são os plugins de `skills/`.

## Convenções

- Pastas e arquivos em `kebab-case` e em inglês. Conteúdo em pt-BR, com exemplos de código em inglês.
- No frontmatter do `SKILL.md`, `name` é igual ao nome da pasta e `description` é em português. A `description` decide quando a skill dispara: diga o que ela faz e em que pedidos deve ser usada.
- `allowed-tools` pré-aprova ferramentas, não restringe. Siga a seção "Menor privilégio" do guia de contribuição e nunca libere `Bash`, `Write`, `Edit`, `Read` ou `WebFetch` sem escopo.
- Ao renomear, mover ou remover uma skill, procure o nome em `agents/`, nas outras skills e no `README.md`: agents e skills chamam umas às outras pelo nome.

## Ao terminar uma mudança

1. **Mudou uma skill:** suba a versão da categoria (SemVer) nos dois `plugin.json` e registre no `CHANGELOG.md`.
2. **Mudou o que a categoria cobre:** atualize também `description` e `keywords` nos dois `plugin.json`, a `description` nos três `marketplace.json` e a tabela de categorias do `README.md`. A tabela não lista skills: não mexa nela a cada skill nova.
3. **Mudança estrutural** (caminho novo, categoria criada, renomeada ou removida): suba também a versão dos três `marketplace.json`.
4. Valide com `claude plugin validate .` e `claude plugin validate ./skills/<categoria>`. Esses comandos não conferem os arquivos do Cursor e do Grok Build.
