# Caramelo Skills 🐶

Skills e agents para usar no Claude Code, Cursor e/ou Grok Build no dia a dia de quem desenvolve software.
Uma skill é um pacote de instruções que ensina o agente a fazer uma tarefa, como revisar código ou planejar commits.

As skills são divididas em **categorias**, e cada categoria é um plugin. Você instala só as que for usar.

## Comece aqui

No Claude Code, registre o repositório e instale uma categoria:

```
/plugin marketplace add caramelotech/caramelo-skills
/plugin install development@caramelo-skills
```

Depois, chame uma skill pelo nome:

```
/development:code-review
```

Você também pode pedir com suas palavras, como "revise este código". O agente escolhe a skill pela descrição.

Usa outra ferramenta? Veja como instalar no [Cursor](#cursor), no [Grok Build](#grok-build) ou [sem instalar nada](#sem-instalar).

## Categorias

Abra a pasta da categoria para ver as skills dela.

| Categoria | Para que serve |
| --- | --- |
| [`development`](skills/development/skills) | Revisar, testar, proteger e acelerar código, organizar commits e documentar APIs |
| [`writing`](skills/writing/skills) | Escrever textos para cada plataforma e tirar marcas de escrita de IA |
| [`devops`](skills/devops/skills) | Revisar a infraestrutura e os containers de um projeto |
| [`design`](skills/design/skills) | Melhorar interfaces, animações e cores, e criar apresentações e sites |
| [`study`](skills/study/skills) | Aprender um assunto, revisar aulas e criar hábitos de estudo |
| [`go`](skills/go/skills) | Consultar os fundamentos de Go e a arquitetura de backend na linguagem |
| [`career`](skills/career/skills) | Preparar candidaturas, entrevistas e o perfil do LinkedIn |

## Agents

Os agents combinam várias skills em uma tarefa maior. O `README.md` de cada um explica como usar:

- [`code-reviewer`](agents/code-reviewer/README.md) - Revisão completa: qualidade + segurança
- [`test-generator`](agents/test-generator/README.md) - Geração de suite de testes para um módulo
- [`doc-writer`](agents/doc-writer/README.md) - Geração de documentação técnica
- [`frontend-builder`](agents/frontend-builder/README.md) - Construção de páginas e componentes de frontend com lint automático, revisão e teste no navegador

No Cursor e no Grok Build, instale as categorias citadas pelo agent e siga o fluxo do `README.md` dele. A definição pronta de subagent e o hook em `frontend-builder` são do Claude Code.

## Outras formas de instalar

Nos comandos abaixo, troque `<categoria>` por `development`, `writing`, `devops`, `design`, `study`, `go` ou `career`.

### Claude Code pelo terminal

```bash
claude plugin marketplace add caramelotech/caramelo-skills
claude plugin install <categoria>@caramelo-skills
```

No lugar de `caramelotech/caramelo-skills`, também valem o endereço SSH (`git@github.com:caramelotech/caramelo-skills.git`) e o caminho de um clone local.

### Cursor

1. Abra **Customize** na barra lateral.
2. Escolha **From GitHub Repository** e informe `https://github.com/caramelotech/caramelo-skills`.
3. Instale a categoria e escolha o escopo de usuário ou de projeto.

As skills aparecem em **Customize → Skills** e no menu `/` do chat, por exemplo `/code-review`.

A documentação do Cursor só descreve a importação de repositório para times. Se a opção **From GitHub Repository** não aparecer na sua conta, clone o repositório, copie a pasta da categoria e recarregue a janela:

```bash
mkdir -p ~/.cursor/plugins/local
rm -rf ~/.cursor/plugins/local/<categoria>
cp -R skills/<categoria> ~/.cursor/plugins/local/<categoria>
```

O `rm -rf` apaga a cópia anterior da categoria. Copie a pasta inteira: algumas skills leem arquivos em `shared/`, ao lado de `skills/`.

Em um time (planos Teams e Enterprise), importe o repositório em **Dashboard → Plugins & MCPs**.

### Grok Build

```bash
grok plugin marketplace add caramelotech/caramelo-skills
grok plugin install <categoria>
```

Se o Grok Build exigir a flag `--trust`, confira antes em `grok plugin install --help` o que ela autoriza e revise o conteúdo da categoria.

Para ver o que carregou, rode `grok plugin list` ou `grok inspect`. As skills entram no menu `/` pelo nome, por exemplo `/commit-plan`.

Para usar um clone sem marketplace, aponte para as pastas de skills em `~/.grok/config.toml`:

```toml
[skills]
paths = [
  "~/caminho/para/caramelo-skills/skills/development/skills",
  "~/caminho/para/caramelo-skills/skills/writing/skills"
]
```

### Sem instalar

Copie o conteúdo de um `SKILL.md` e cole como contexto em qualquer LLM. Skills que dependem de outros arquivos, como `shared/`, `references/` ou `scripts/`, funcionam só em parte desse jeito.

## Preferências

Algumas categorias lembram as preferências de cada pessoa entre sessões, para não perguntar tudo de novo a cada uso. As preferências ficam em arquivos na pasta do usuário, nunca neste repositório:

| Categoria     | Arquivo                                  | O que guarda                                                                                         |
| ------------- | ---------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| `development` | `~/.claude/development/preferences.json` | Modo de autonomia, comportamento de cada skill (commits, push, correções, testes) e ajustes por repositório |
| `career`      | `~/.claude/career/profile.json`          | Trajetória profissional, pasta de destino, idioma, formatos e objetivo de carreira                   |
| `study`       | `~/.claude/lecture-notes/courses.json`   | Cursos e pastas onde ficam as notas de cada um                                                       |

Esses caminhos valem também no Cursor e no Grok Build: as skills leem e gravam os mesmos arquivos.

Para mudar uma preferência, use `--reconfigurar` na skill, `--preferencias` para ver as atuais (em `development`) ou peça em linguagem natural.

## Como contribuir

Para criar ou alterar uma skill, um agent ou uma categoria, siga o [guia deste repositório](.github/CONTRIBUTING.md). Os modelos estão em [`templates/`](templates). O marketplace e cada categoria têm versão própria, e o histórico fica no [`CHANGELOG.md`](CHANGELOG.md).

## Licença

[MIT](LICENSE)

Um projeto [Caramelo Tech](https://caramelotech.com.br).
