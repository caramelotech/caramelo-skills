---
name: clean-code
description: >-
  Use quando for pedido revisar, refatorar ou escrever código com princípios de código limpo (clean code), deixar um código mais legível ou fácil de manter, ou preparar um repositório para ser trabalhado por agentes de IA (Claude Code, Cursor, Codex). Também quando aparecerem funções ou arquivos gigantes, classes que fazem tudo, nomes genéricos (utils, helper, data, handle), código duplicado, `any` ou tipos implícitos, ifs aninhados em vários níveis, erros engolidos ou sem contexto, comentários óbvios ou desatualizados, dependências criadas dentro das classes, testes que precisam de passos manuais ou pastas sem padrão. Serve como checklist ao implementar e como lente de manutenibilidade dentro de um code review (combina com a skill code-review).
allowed-tools:
  - Read(~/.claude/plugins/**/caramelo-skills/**)
  - Bash(git status --short)
  - Bash(git diff --no-ext-diff *)
  - Bash(git ls-files *)
  - Bash(git rev-parse --show-toplevel)
  - AskUserQuestion
---

# Código limpo

Aplica 13 princípios de código limpo, pensados para código que pessoas **e agentes** leem, buscam com grep e alteram. A ideia central: **o próximo leitor não tem o seu contexto**. Ele encontra o código por busca textual, lê um trecho curto, roda os testes e muda o mínimo. Tudo abaixo serve para que isso funcione.

Dois modos:

- **Revisão:** passe pelos 13 princípios no código pedido (diff, arquivo ou pasta) e entregue a tabela do Passo 3. Funciona sozinha ou como a parte de manutenibilidade de um `code-review`.
- **Implementação:** use a tabela como checklist enquanto escreve e confira o Passo 2 antes de entregar.

## Passo 1 - Contexto

Antes de julgar, leia as convenções que já existem e siga-as, mesmo que difiram daqui: `AGENTS.md`/`CLAUDE.md`, config de lint e formatação (ESLint, Prettier, Biome, Ruff, gofmt, rustfmt), `tsconfig` (`strict`), estrutura de pastas e testes vizinhos. **A convenção do projeto vence a preferência genérica.** Registre a linguagem e o que já é automatizado (formatação, lint, tipos, testes), porque o que a ferramenta garante não precisa de comentário na revisão.

## Passo 2 - Os 13 princípios

| #   | Princípio                              | Sinal a procurar                                                                                                         | Correção                                                                                                                                            |
| --- | -------------------------------------- | ------------------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| 1   | Funções e arquivos pequenos            | Função com mais de cerca de 40 linhas ou que precisa de rolagem; arquivo com mais de cerca de 300 a 400 linhas misturando assuntos | Extrair blocos com nome próprio (o nome substitui o comentário do bloco); dividir o arquivo por assunto. O número é alerta, não regra: switch exaustivo e tabelas podem ser longos |
| 2   | Uma responsabilidade por classe (SRP)  | Classe ou módulo com "e" na descrição (valida **e** salva **e** envia e-mail); vários motivos diferentes para mudar o mesmo arquivo | Separar por motivo de mudança: regra de negócio, acesso a dados, I/O e apresentação em unidades distintas                                         |
| 3   | Nomes únicos, fáceis de achar no grep  | `utils.ts`, `helpers`, `data`, `handle()`, `process()`, `Manager`; o mesmo conceito com dois nomes (`client`/`customer`); abreviações (`usrCfg`) | Nome específico do domínio e do que faz (`calculateShippingFee`, `invoice-pdf.ts`); um nome por conceito no projeto inteiro; buscar o nome antes de criar para não colidir |
| 4   | Comentários com contexto e proveniência | Regra estranha sem explicação; número mágico; workaround sem origem; `TODO` sem dono                                     | Comentar o **porquê** e de **onde veio**: decisão, ticket, link da issue ou da doc, limite externo (`// Stripe limita a 100 por página: docs.stripe.com/...`) |
| 5   | Tipos explícitos                       | `any`, `as` forçado, `// @ts-ignore`, `dict`/`object` genéricos, retorno inferido em função exportada, strings soltas para estados | Tipos nas fronteiras (parâmetros e retorno de funções exportadas, contratos de API); uniões e enums para estados; `unknown` + validação (Zod, Pydantic) na entrada externa; `strict` ligado |
| 6   | DRY: não se repita                     | A mesma regra de negócio copiada em dois ou mais lugares; constante repetida; correção que precisa ser feita em vários arquivos | Extrair a **regra** para um lugar só e reusar. Duplicação acidental (código parecido com motivos diferentes) pode ficar: só abstraia na terceira repetição real |
| 7   | Testes que o agente roda sozinho       | Teste que depende de banco manual, `.env` real, ordem de execução, rede externa ou passos do README; comando de teste não documentado | Um comando só (`npm test`, `pytest`, `go test ./...`) documentado no `AGENTS.md`; dependências externas falsas ou em contêiner; testes determinísticos e rápidos |
| 8   | Pastas previsíveis                     | Arquivos do mesmo tipo em lugares diferentes; pasta `misc`/`common` crescendo; teste longe do código sem padrão           | Uma convenção e segui-la em todo o projeto (por feature ou por camada); teste ao lado do código ou espelhando a árvore; o caminho de um arquivo novo é óbvio |
| 9   | Injeção de dependência                 | `new Database()`, `fetch` ou `Date.now()` direto dentro da regra de negócio; singleton global importado em toda parte     | Receber dependências por parâmetro ou construtor (interface ou função); criar as concretas num ponto de composição; o teste passa uma versão falsa |
| 10  | Sem aninhamento profundo               | Mais de 2 ou 3 níveis de `if`/`for`/`try`; `else` depois de `return`; pirâmide de callbacks                                | Retorno antecipado (guard clauses); extrair o corpo do loop; `async/await` no lugar de callbacks; tabela de lookup no lugar de `if` em cascata        |
| 11  | Erro com contexto                      | `catch {}` vazio; `catch (e) { console.log(e) }` e segue; `throw new Error("erro")`; erro relançado sem a causa             | Mensagem com o que falhou e com quais dados não sensíveis (`Falha ao gerar fatura ${invoiceId}`); preservar a causa (`{ cause: err }`, `%w` em Go, `raise ... from`); tratar onde dá para agir, senão propagar |
| 12  | Formatação automática                  | Estilo discutido em review; diffs com mudança de espaço; projeto sem formatter                                            | Formatter do ecossistema configurado e rodando no editor, no pre-commit ou no CI; nunca formatar à mão nem misturar reformatação com mudança de lógica |
| 13  | Nada de comentário óbvio               | `// incrementa o contador` acima de `count++`; JSDoc que repete o nome; código comentado; comentário que contradiz o código | Apagar. Se o código precisa de comentário para dizer **o que** faz, renomeie ou extraia; código morto sai (o git guarda o histórico)              |

**Segurança é transversal:** mensagens de erro e comentários nunca trazem segredos, tokens ou dados pessoais (princípios 4 e 11).

### Exemplo curto (princípios 3, 9, 10 e 11)

```ts
// antes
async function handle(data: any) {
  if (data) {
    if (data.items.length > 0) {
      try {
        const db = new Database();
        await db.save(data);
      } catch (e) {
        console.log(e);
      }
    }
  }
}

// depois
async function saveOrder(order: Order, repository: OrderRepository): Promise<void> {
  if (order.items.length === 0) return;
  try {
    await repository.save(order);
  } catch (err) {
    throw new Error(`Failed to save order ${order.id}`, { cause: err });
  }
}
```

## Passo 3 - Revisão: o que entregar

1. **Contexto:** linguagem, convenções encontradas e o que já é automatizado.
2. **Tabela dos 13 princípios**, todas as linhas presentes:

   | #   | Princípio                   | Status                                    | Onde (arquivo:linha) | O que mudar                     |
   | --- | --------------------------- | ----------------------------------------- | -------------------- | ------------------------------- |
   | 1   | Funções e arquivos pequenos | ok / atenção / problema / não se aplica   | `src/order.ts:42`    | Extrair `validateItems`         |

3. **As 3 mudanças de maior retorno**, em ordem, com o trecho de antes e depois.

Severidade: `problema` quando atrapalha mudar o código com segurança (regra duplicada que já divergiu, erro engolido, `any` em fronteira, teste que não roda sozinho); `atenção` para legibilidade. Dentro de um `code-review`, esses achados entram como `sugestão`, exceto os de `problema`, que entram como `importante`.

## Limites

- **Só o que foi pedido.** Numa revisão de diff, aponte o que o diff introduz ou piora; débito antigo vai numa seção separada e curta, sem refatorar fora do escopo.
- **Refatoração não muda comportamento.** Aplique só com testes passando antes e depois; sem testes, proponha em vez de aplicar.
- **Não renomeie API pública** (exports de biblioteca, rotas, colunas de banco, eventos) sem dizer o impacto: é proposta, não edição.
- **Sem abstração especulativa.** Interface com uma implementação só, factory para um caso e camada "para o futuro" violam o princípio que dizem seguir.

## Erros comuns

| Erro                                                                 | Por que é errado                                                                              |
| -------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- |
| Quebrar uma função de 50 linhas em dez de 5 que só se chamam em sequência | O leitor pula entre dez lugares para entender um fluxo; extraia blocos com significado próprio |
| Aplicar DRY em código que só se parece                               | Acopla regras que mudam por motivos diferentes; a abstração errada custa mais que a duplicação |
| Trocar todo comentário por "código autoexplicativo"                  | O porquê, a origem e os limites externos não cabem num nome; só o comentário óbvio sai        |
| Criar `utils.ts` para juntar funções sem dono                        | Vira o arquivo que ninguém acha no grep; cada função vai para o módulo do seu domínio         |
| Injetar dependência em tudo, com container e interfaces para cada classe | Complexidade sem ganho; injete o que tem efeito externo (banco, rede, relógio, aleatório)   |
| Reformatar o arquivo inteiro junto com a correção                    | O diff esconde a mudança real; formatação vai num commit separado ou fica com o formatter    |
| Ignorar a convenção do projeto em nome do "certo"                    | Duas convenções num projeto são piores que uma imperfeita                                     |
