# Agent: Frontend Builder

**Tipo:** autônomo  
**Skills utilizadas:** `skills/design/skills/ui-design-principles/SKILL.md`, `skills/design/skills/ux-motion-principles/SKILL.md`, `skills/development/skills/code-review/SKILL.md`  
**Ferramentas necessárias:** Claude Code (subagents com hooks no frontmatter), Node.js, Python 3 (só para ler a entrada do hook), ESLint do próprio projeto; opcionalmente um navegador automatizado (Playwright ou `agent-browser`)

## Objetivo

Constrói páginas e componentes de frontend (HTML estático, React, Next.js) a partir de uma descrição. Roda o lint a cada arquivo alterado, revisa o código com as skills de design e de revisão antes de entregar, confere o resultado num navegador real em desktop e celular e devolve um relatório curto, orientado à próxima ação.

## Fluxo de execução

```
1. Lê o projeto: framework, versões, componentes, estilos e tokens que já existem
2. Carrega as skills que servem para a tarefa
   2a. ui-design-principles para tela nova e revisão visual (em projeto com design system, só confere)
   2b. ux-motion-principles quando houver animação ou interação
   2c. code-review na revisão final
3. Constrói a menor coisa que resolve a tarefa inteira
4. A cada Edit/Write, o hook roda o lint no arquivo (ESLint com zero avisos); o agente corrige o que aparecer
5. Sobe o servidor de desenvolvimento em segundo plano e confere em 1440 px e 390 px, com screenshots
6. Revisa o diff com as skills, corrige os achados e roda o lint de novo
7. Derruba o servidor e entrega o relatório (sem commit)
```

## Instalação

O agente é um subagent do Claude Code. Copie a definição e o hook para a pasta do usuário:

```bash
mkdir -p ~/.claude/agents ~/.claude/hooks
cp agents/frontend-builder/frontend-builder.md ~/.claude/agents/
cp agents/frontend-builder/hooks/frontend-lint.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/frontend-lint.sh
```

Instale as categorias usadas pelo agente:

```text
/plugin marketplace add caramelotech/caramelo-skills
/plugin install design@caramelo-skills
/plugin install development@caramelo-skills
```

Reinicie o Claude Code para o agente aparecer. O hook de lint só roda enquanto o `frontend-builder` está ativo; as sessões normais não mudam.

**Opcional:** se as skills da Vercel para React (`vercel-react-best-practices`, `vercel-composition-patterns`, `web-design-guidelines`) e uma skill de teste em navegador (`webapp-testing` ou `next-dev-loop`) estiverem instaladas, o agente usa também.

## Como executar

```text
usa o frontend-builder para criar a página de preços em ~/projetos/loja/web, com 3 planos e um FAQ
```

## Inputs

| Parâmetro    | Obrigatório | Descrição                                                    |
| ------------ | ----------- | ------------------------------------------------------------ |
| `tarefa`     | Sim         | O que construir (página, tela ou componente) e o comportamento esperado |
| `pasta`      | Sim         | Pasta do projeto, ou "avulso" para um HTML sem build         |
| `referencia` | Recomendado | Screenshot, URL ou página existente para seguir              |

## Outputs

- Código alterado na pasta do projeto, sem commit
- Screenshots em 1440 px e 390 px
- Relatório com: como ver agora (comando ou URL), o que funciona, arquivos alterados (`caminho:linha`), resultado do lint e da revisão, o que foi e o que não foi verificado, e uma próxima ação

## Hook de lint

`hooks/frontend-lint.sh` recebe o JSON do `PostToolUse`, acha o `package.json` mais próximo do arquivo editado e roda o ESLint do projeto com `--max-warnings 0` (ou o Stylelint em CSS, se configurado; sem configuração de ESLint, `npm run lint`). Se falhar, sai com código 2 e manda a saída do lint para o agente corrigir. Arquivos sem linter por perto (HTML avulso) passam direto.

## Exemplo

```text
Para ver agora: cd web && npm run dev, depois abra http://localhost:3000/precos

O que funciona agora:
- Três planos lado a lado no desktop e empilhados no celular, com o plano do meio em destaque
- FAQ com 6 perguntas em <details>, navegável por teclado

Arquivos:
- web/app/precos/page.tsx:1
- web/components/plan-card.tsx:8

Verificado: ESLint sem avisos; code-review corrigiu um key faltando na lista de planos;
ui-design-principles trocou 4 tamanhos de fonte soltos pela escala do projeto;
navegador em 1440 e 390 px, sem erros no console (screenshots em web/screenshots/).
Não verificado: Safari e leitor de tela real.

Próximo passo: abra http://localhost:3000/precos no celular e toque numa pergunta do FAQ.
```
