# Caramelo Skills 🐶

Skills e agents para usar no Claude Code, no Cursor e no Grok Build no dia a dia de quem desenvolve software. Uma skill é um pacote de instruções que ensina o agente a fazer uma tarefa, como revisar código ou planejar commits.

As skills são divididas em **categorias**. Você instala só as que for usar.

## Estrutura

- `skills/` - skills agrupadas por categoria. Cada categoria é um plugin independente
- `agents/` - roteiros que combinam várias skills
- `templates/` - ponto de partida para criar uma skill, um agent ou uma integração
- `.claude-plugin/marketplace.json` - registro das categorias no marketplace do Claude Code
- `.cursor-plugin/marketplace.json` - registro das categorias no marketplace do Cursor
- `.grok-plugin/marketplace.json` - registro das categorias no marketplace do Grok Build

## Categorias disponíveis

| Categoria                           | Descrição                                                                   |
| ----------------------------------- | --------------------------------------------------------------------------- |
| [`development`](skills/development) | Qualidade, revisão, segurança e ataques web, testes, commits, collections do Bruno, documentos em Markdown e MVPs |
| [`writing`](skills/writing)         | Criação de textos, humanização e documentação                               |
| [`devops`](skills/devops)           | Infraestrutura e containerização                                            |
| [`design`](skills/design)           | Design systems, UX e animação, design de interface e paletas de cores        |
| [`study`](skills/study)             | Estudos e produtividade: notas de aula para revisão                         |
| [`go`](skills/go)                   | Go (Golang): fundamentos da linguagem e arquitetura de backend, frameworks web, APIs, sistemas distribuídos, containers, segurança e upgrades |
| [`career`](skills/career)           | Carreira: cartas, textos de candidatura e entrevistas                       |

## Como instalar

### Via marketplace do Claude Code (recomendado)

1. Registre este repositório como marketplace. De dentro de uma sessão do Claude Code:

   ```
   /plugin marketplace add caramelotech/caramelo-skills
   ```

   Ou direto do terminal, com a CLI:

   ```bash
   claude plugin marketplace add caramelotech/caramelo-skills
   ```

   Outras formas de apontar para o mesmo repositório, com qualquer um dos dois comandos acima:

   ```
   # via SSH
   git@github.com:caramelotech/caramelo-skills.git

   # caminho local
   /caminho/para/caramelo-skills
   ```

2. Instale a categoria que você precisa:

   ```
   /plugin install development@caramelo-skills
   /plugin install writing@caramelo-skills
   /plugin install devops@caramelo-skills
   /plugin install design@caramelo-skills
   /plugin install study@caramelo-skills
   /plugin install go@caramelo-skills
   /plugin install career@caramelo-skills
   ```

   As skills de uma categoria ficam disponíveis com o prefixo dela, por exemplo `/development:code-review`.

3. Para validar antes de publicar alterações:

   ```bash
   claude plugin validate .
   claude plugin validate ./skills/<categoria>
   ```

### Via marketplace do Cursor

O Cursor importa skills de um repositório GitHub quando ele está empacotado como marketplace de plugins. Este repositório já traz esse catálogo em `.cursor-plugin/marketplace.json`.

1. Abra **Customize** na barra lateral.
2. Escolha **From GitHub Repository** e informe:

   ```
   https://github.com/caramelotech/caramelo-skills
   ```

3. Instale a categoria que você precisa (`development`, `writing`, `devops`, `design`, `study`, `go` ou `career`) e escolha o escopo de usuário ou de projeto.

A documentação do Cursor só descreve a importação de repositório para times (veja abaixo). Se a opção **From GitHub Repository** não aparecer na sua conta, use a cópia local.

As skills instaladas aparecem em **Customize → Skills** e no menu `/` do chat, pelo nome da skill, por exemplo `/code-review`.

Para instalar a partir de um clone local, copie a pasta da categoria para os plugins locais do Cursor e recarregue a janela. O `rm -rf` apaga a cópia anterior, para que a atualização não caia dentro dela:

```bash
mkdir -p ~/.cursor/plugins/local
rm -rf ~/.cursor/plugins/local/development
cp -R skills/development ~/.cursor/plugins/local/development
```

Copie a pasta inteira da categoria. Skills como `code-review` leem arquivos em `shared/` ao lado de `skills/`; copiar só a pasta de uma skill quebra esse caminho.

Em um time (planos Teams e Enterprise), o mesmo repositório pode ser importado como marketplace em **Dashboard → Plugins & MCPs**.

### Via marketplace do Grok Build

O Grok Build lê o catálogo nativo em `.grok-plugin/marketplace.json` e também o catálogo do Claude Code.

1. Registre este repositório como marketplace:

   ```bash
   grok plugin marketplace add caramelotech/caramelo-skills
   ```

   Também vale um clone local:

   ```bash
   grok plugin marketplace add /caminho/para/caramelo-skills
   ```

2. Instale a categoria que você precisa:

   ```bash
   grok plugin install development
   grok plugin install writing
   grok plugin install devops
   grok plugin install design
   grok plugin install study
   grok plugin install go
   grok plugin install career
   ```

   Se o Grok Build exigir a flag `--trust`, confira antes em `grok plugin install --help` o que ela autoriza e revise o conteúdo da categoria.

   Na interface do terminal, `/marketplace` abre o catálogo: `i` instala o plugin selecionado.

3. Confira o que carregou:

   ```bash
   grok plugin list
   grok inspect
   ```

As skills da categoria entram no menu `/` pelo nome, por exemplo `/commit-plan`. Se o nome coincidir com uma skill nativa do Grok Build, use o nome com o prefixo da categoria, por exemplo `/development:code-review`.

Para validar antes de publicar alterações:

```bash
grok plugin validate ./skills/<categoria>
```

Outra forma, sem marketplace: aponte o Grok Build para as pastas de skills do clone. Em `~/.grok/config.toml`:

```toml
[skills]
paths = [
  "~/caminho/para/caramelo-skills/skills/development/skills",
  "~/caminho/para/caramelo-skills/skills/writing/skills"
]
```

Inclua só as categorias que for usar. Esse caminho mantém a pasta da categoria no clone, então `shared/` continua acessível.

### Como contexto manual

Copie o conteúdo de um `SKILL.md` e use como contexto em qualquer LLM:

```bash
cat skills/<categoria>/skills/<nome-da-skill>/SKILL.md
```

### Agents

Os agents combinam várias skills em uma tarefa maior. O `README.md` de cada um explica como usar:

- [`code-reviewer`](agents/code-reviewer/README.md) - Revisão completa: qualidade + segurança
- [`test-generator`](agents/test-generator/README.md) - Geração de suite de testes para um módulo
- [`doc-writer`](agents/doc-writer/README.md) - Geração de documentação técnica
- [`frontend-builder`](agents/frontend-builder/README.md) - Construção de páginas e componentes de frontend com lint automático, revisão e teste no navegador

No Cursor e no Grok Build, instale as categorias citadas pelo agent e siga o fluxo do `README.md` dele. A definição pronta de subagent e o hook em `frontend-builder` são do Claude Code.

## Preferências

Algumas categorias lembram as preferências de cada pessoa entre sessões, para não perguntar tudo de novo a cada uso. As preferências ficam em arquivos na pasta do usuário, nunca neste repositório:

| Categoria     | Arquivo                                  | O que guarda                                                                                         |
| ------------- | ---------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| `development` | `~/.claude/development/preferences.json` | Modo de autonomia, comportamento de cada skill (commits, push, correções, testes) e ajustes por repositório |
| `career`      | `~/.claude/career/profile.json`          | Trajetória profissional, pasta de destino, idioma, formatos e objetivo de carreira                   |
| `study`       | `~/.claude/lecture-notes/courses.json`   | Cursos e pastas onde ficam as notas de cada um                                                       |

Esses caminhos valem também no Cursor e no Grok Build: as skills leem e gravam os mesmos arquivos.

Para mudar uma preferência, use `--reconfigurar` na skill, `--preferencias` para ver as atuais (em `development`) ou peça em linguagem natural.

## Versionamento

O repositório segue [Versionamento Semântico](https://semver.org/lang/pt-BR/) em dois níveis:

- **Marketplace** (`.claude-plugin/marketplace.json`, `.cursor-plugin/marketplace.json` e `.grok-plugin/marketplace.json`, campo `version`): versão geral do catálogo de categorias. Os três arquivos sobem juntos.
- **Categoria** (`skills/<categoria>/.claude-plugin/plugin.json` e `skills/<categoria>/.cursor-plugin/plugin.json`, campo `version`): versão própria de cada categoria, incrementada apenas quando ela muda.

Todas as mudanças notáveis são documentadas em [`CHANGELOG.md`](CHANGELOG.md), seguindo [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/).

## Como contribuir

Para criar uma skill, um agent ou uma categoria, siga o [guia deste repositório](.github/CONTRIBUTING.md).

## Licença

[MIT](LICENSE)

Um projeto [Caramelo Tech](https://caramelotech.com.br).
