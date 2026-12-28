# AGENTS.md

This file provides guidance to Claude Code (claude.ai/code) and other coding agents when working with code in this repository.

## O que é este repositório

Coleção de **skills** e **agents** reutilizáveis para desenvolvimento de software. As skills seguem o padrão do repositório [anthropics/skills](https://github.com/anthropics/skills) e podem ser registradas como plugins no Claude Code, no Cursor e no Grok Build.

## Estrutura

- `skills/` - Skills agrupadas por categoria (`development`, `writing`, `devops`, `design`, `study`, `go`, `career`). Cada categoria é um plugin independente: `skills/<categoria>/.claude-plugin/plugin.json` e `skills/<categoria>/.cursor-plugin/plugin.json` (manifestos com nome, versão, descrição, autor) + `skills/<categoria>/skills/<nome>/SKILL.md` (a subpasta `skills/` dentro da categoria é a convenção de escaneamento padrão).
- `skills/<categoria>/shared/` - Arquivos usados por várias skills da categoria, como preferências e perfil. Só existe em algumas.
- `agents/` - Orquestradores que combinam múltiplas skills. Cada agente tem seu próprio `README.md` descrevendo fluxo de execução, inputs e outputs.
- `plugins/` - Ainda não existe. É o lugar reservado para integrações com ferramentas externas (VS Code, MCP), que não são os plugins do Claude Code em `skills/`. A primeira integração cria a pasta a partir de `templates/plugin.md`.
- `templates/` - Templates base para criar novos itens (`skill.md`, `agent.md`, `plugin.md`).
- `.claude-plugin/marketplace.json` - Registro das categorias como plugins instaláveis no Claude Code (`/plugin marketplace add` + `/plugin install <categoria>@caramelo-skills`).
- `.cursor-plugin/marketplace.json` - Registro das categorias como plugins instaláveis no Cursor (Customize → From GitHub Repository, ou Dashboard → Plugins & MCPs em times).
- `.grok-plugin/marketplace.json` - Registro das categorias como plugins instaláveis no Grok Build (`grok plugin marketplace add` + `grok plugin install <categoria>`).
- `CHANGELOG.md` - Histórico de versões do marketplace e das categorias, no formato Keep a Changelog.
- `.github/CONTRIBUTING.md` - Guia de contribuição (como adicionar skill, categoria, agent ou integração externa).

## Convenções

- Nomes de pastas e arquivos em `kebab-case` e em inglês; o conteúdo (corpo dos arquivos) é em português.
- Toda nova skill fica em `skills/<categoria>/skills/<nome-da-skill>/SKILL.md`. Se a categoria não existir, crie-a com `.claude-plugin/plugin.json` e `.cursor-plugin/plugin.json` próprios e registre-a em `.claude-plugin/marketplace.json`, `.cursor-plugin/marketplace.json` e `.grok-plugin/marketplace.json`.
- O frontmatter de cada `SKILL.md` deve ter `name` (kebab-case em inglês) e `description` (em português; é o texto usado pelo Claude para decidir quando a skill deve disparar).
- O corpo do `SKILL.md` é em pt-BR; exemplos de código devem estar em inglês.
- Agents devem declarar: tipo (autônomo ou assistido), skills utilizadas (caminho completo `skills/<categoria>/skills/<nome>/SKILL.md`), ferramentas necessárias, fluxo de execução e tabela de inputs/outputs.
- Plugins de integração externa (`plugins/`) devem declarar: plataforma, versão mínima, dependências, instalação e configuração.
- Cada categoria encontra as próprias skills, sem registro manual. Só edite a descrição e as keywords do `plugin.json` se a skill nova mudar o que a categoria cobre.
- Toda mudança em skill sobe a versão da categoria (SemVer, nos dois `plugin.json`), entra no `CHANGELOG.md` e atualiza a tabela do `README.md`. Mudança estrutural (caminho novo, categoria renomeada ou removida) também sobe a versão dos três marketplaces.

## Relação entre itens

Agents orquestram skills - ao criar ou modificar um agent, verifique quais skills ele referencia em `skills/`. O agent `code-reviewer` combina `skills/development/skills/code-review` com `skills/development/skills/owasp-check` como exemplo de composição.
