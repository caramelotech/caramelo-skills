---
name: ui-design-principles
description: >-
  Use quando for pedido para melhorar, revisar, polir ou redesenhar o visual de um site, app, dashboard, landing page ou apresentação de slides, ou como referência ao criar uma interface nova. Também quando a tela parecer amadora, genérica, "feita por IA" ou "quase lá": hierarquia confusa, espaçamento irregular, tipografia sem padrão, cores demais, degradê roxo, glow, emoji como ícone, texto genérico, tudo centralizado, cards iguais, botões disputando atenção, modo escuro sem profundidade ou slides poluídos. Cobre direção visual a partir do produto, hierarquia (Von Restorff, lei de Weber, estética-usabilidade), agrupamento pela Gestalt (proximidade, semelhança, região comum, continuidade, fechamento), espaçamento, cor, tipografia, ícones, copy de interface, layout, estados, acabamento (raio, borda, OKLCH, dvh, multiply), visuais, acessibilidade e slides. Para animação, transições e leis de UX, use ux-motion-principles; para criar paletas, color-mood-palette.
allowed-tools:
  - Read(~/.claude/plugins/**/caramelo-skills/**)
  - AskUserQuestion
---

# Princípios de design de interface

Audita e melhora o design visual de sites, apps e slides, ou serve de checklist ao criar um design novo. A ideia central: **uma interface boa é feita de decisões**. A cara genérica vem da ausência delas (fonte padrão, cor padrão, tudo centralizado, efeito em tudo). Cada passada abaixo troca um padrão automático por uma decisão justificada pelo produto.

Arquivos de apoio, relativos à pasta desta skill:

- `references/fundamentals.md` - regras com valores e fontes para cada passada (hierarquia, espaçamento, cor, tipografia, ícones, copy, layout, estados, acessibilidade, slides).
- `references/slop-signs.md` - sinais de interface genérica ou "com cara de IA", para a auditoria rápida.
- `references/visual-polish.md` - detalhes de acabamento com código de antes e depois (raio concêntrico, borda translúcida, OKLCH, peso de ícone, máscara, profundidade no escuro, `dvh`, `multiply`).

Skills vizinhas: `ux-motion-principles` cuida de movimento, feedback e leis de UX (Fitts, Hick, área de toque); `color-mood-palette` cria a paleta a partir de um sentimento. Numa revisão completa, rode as três.

## Passo 1 - Contexto e intensidade

Anote no relatório:

- **Meio:** site de leitura, landing page, app ou dashboard, ou slides (HTML, Marp, PowerPoint, Keynote, Google Slides).
- **Produto:** o que faz e para quem, tirado do próprio conteúdo.
- **O que já é decisão:** marca, logo, paleta e fonte oficiais ficam. Degradê roxo-azul, brilho e sparkles não contam como marca.

Depois, olhe a tela (renderize e tire screenshot se houver navegador; senão, leia o código) e passe pelos sinais de `references/slop-signs.md`. Decida a intensidade:

| Intensidade | Quando                                         | O que fazer                                                                                             |
| ----------- | ---------------------------------------------- | ------------------------------------------------------------------------------------------------------- |
| Redesenho   | Muitos sinais, sem direção visível             | Passo 2 completo, para e pede aprovação da direção, depois todas as passadas                          |
| Polimento   | Poucos sinais, direção existe                  | Mantém marca, paleta e layout; corrige só o que foi achado; ideias maiores viram sugestões             |
| Nenhum      | Tela já consistente                            | Diga isso e sugira no máximo 3 refinamentos com valores exatos. Não mude uma tela boa só para mudar   |

## Passo 2 - Direção

Só no redesenho, ou ao criar do zero. Defina em cinco linhas, sempre a partir do produto, nunca da moda:

- **Produto:** o que faz e para quem.
- **Caráter:** 2 ou 3 palavras concretas (ex.: "preciso, calmo, técnico"; "caseiro, generoso"). Proibidas: clean, moderno, sleek, minimalista, premium. Elas descrevem qualquer coisa.
- **Mundo:** o material ou lugar a que o produto pertence (papel e tinta, cozinha de restaurante, painel de instrumentos). Define o tom dos neutros, o acento e as imagens.
- **Momentos:** 1 ou 2 lugares onde a riqueza visual se concentra (um gráfico, uma foto do produto, um número grande). O resto da interface fica quieto.
- **Assinatura:** um detalhe só desta interface, usado com consistência.

**Teste do template:** se trocar o nome do produto e a tela continuar servindo para outro, a direção ainda não é forte o bastante.

No modo assistido, mostre a direção e espere aprovação antes de editar.

## Passo 3 - As passadas, nesta ordem

Faça cada passada na tela inteira antes da próxima. A ordem importa: espaçamento muda a leitura de todo o resto; a copy vem antes da tipografia porque o tamanho do título depende do texto; visuais vêm por último porque devem caber numa tela que já funciona sem eles. Valores e exemplos em `references/fundamentals.md`.

| #   | Passada          | Sinal a procurar                                                                                                     | Correção (resumo)                                                                                                                       |
| --- | ---------------- | -------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------- |
| 1   | Espaçamento      | Valores avulsos (13, 18, 22 px); título equidistante do bloco de cima e do próprio conteúdo; tudo com o mesmo gap   | Escala de 4/8 px; espaço dentro do grupo menor que entre grupos; título colado no que introduz; alinhamento em colunas; Gestalt (proximidade, semelhança, região comum, continuidade, fechamento) |
| 2   | Hierarquia       | Vários botões primários; tudo em negrito; mais de 3 tamanhos de fonte num bloco; nada se destaca no teste do desfoque | Uma ação primária por tela; atenuar o que compete em vez de aumentar o principal; no máximo 2 elementos grandes; um único item isolado (Von Restorff); saltos de tamanho perceptíveis (Weber) |
| 3   | Cor              | Preto e branco puros; dezenas de hex soltos; cor como decoração; degradê entre matizes; status só por cor          | Rampa neutra tingida pelo mundo; 3 papéis de texto; um acento em poucos % da tela; semânticas só com significado; contraste WCAG       |
| 4   | Ícones           | Emoji como ícone; bibliotecas misturadas; traços diferentes; ícone sem rótulo                                       | Um conjunto só, um tamanho e um traço, cor do texto, rótulo visível; ícone que não acrescenta sai                                     |
| 5   | Copy             | "Bem-vindo de volta! 👋", "Desbloqueie seu potencial", "OK", "Enviar", erro técnico, estado vazio em branco        | Título diz o que é; botão diz o que faz; sem hype nem exclamação; erro diz o que houve e como resolver; estado vazio explica e oferece ação |
| 6   | Tipografia       | Mais de 2 famílias; pesos 800/900; caixa alta com tracking largo em todo rótulo; corpo abaixo de 14 px; números desalinhados | 1 família mais 1 parceira; escala com poucos tamanhos; hierarquia por tamanho e cor; sentence case; `tabular-nums` em dados          |
| 7   | Layout           | Hero empilhado e centralizado; 3 cards iguais lado a lado; linha de texto sem `max-width`; faixa vazia na primeira tela | Composição assimétrica ou cena; 1 CTA primário mais 1 secundário; linhas de 50 a 75 caracteres; larguras e tamanhos que variam com propósito |
| 8   | Estados e detalhes | Sem hover, foco, desabilitado, carregando, vazio ou erro; tudo em pílula; raios aninhados iguais; bordas cinza sólidas | Todos os estados; raio por tipo de elemento; acabamento de `references/visual-polish.md`                                            |
| 9   | Visuais          | Blobs, orbes, robôs, cérebros, ilustração genérica; imagem com borda dura; gráfico arco-íris                       | Mostrar algo verdadeiro (produto, mundo, dado); um acento por gráfico; imagem integrada ao fundo                                      |

**Acessibilidade é transversal** e entra em todas as passadas: contraste de texto 4.5:1 (3:1 para texto grande), 3:1 para bordas de controles, foco e partes de gráfico, foco sempre visível e não encoberto, alvos de pelo menos 24 px, nada comunicado só por cor, layout que aguenta aumento de espaçamento de texto.

**Movimento** não é desta skill: depois das passadas, se houver animação, rode `ux-motion-principles`.

## Passo 4 - Slides

Em decks, as passadas valem com estas regras específicas (detalhes em `references/fundamentals.md`, seção "Slides"):

- Título é uma afirmação (a conclusão do slide), alinhado à esquerda, até 2 linhas, nunca uma palavra solta como "Resultados".
- Uma ideia por slide; evidência visual (gráfico, foto, diagrama) em vez de lista; listas com 2 a 4 itens.
- Corpo de 18 a 24 pt no mínimo, títulos de 28 pt ou mais, o mesmo tamanho base em todos os slides.
- Gráficos sem 3D, grade pesada ou decoração; a cor de destaque só no dado que prova o título.

## Passo 5 - Decisões e limites

- **Mantém o produto:** funcionalidades, conteúdo, ordem das seções e dados ficam. Reorganizar, reescrever rótulos curtos e trocar estilos pode ser aplicado.
- **Vira proposta, não edição:** remover seções, reescrever textos longos de marketing, trocar a marca ou afirmações que precisam de confirmação (números, depoimentos, "usado por 10 mil empresas" sem fonte).
- **Não troca uma tendência por outra:** sair do degradê roxo para glassmorphism, grain ou bento só muda a moda. Cada escolha precisa vir da direção.
- **Não inventa:** sem dados, logos de clientes ou depoimentos fictícios apresentados como reais; dados de exemplo plausíveis e marcados como exemplo.

## Passo 6 - Verificação

Antes de entregar, confira no arquivo final:

1. Todo espaçamento, cor, raio e tamanho de fonte vem de tokens; nenhum valor avulso.
2. Uma única ação primária por tela ou slide.
3. No máximo 2 famílias de fonte e a escala de tamanhos documentada.
4. Contraste medido nos pares de texto e de controles.
5. Todos os componentes interativos têm hover, `:focus-visible`, ativo e desabilitado; listas têm estado vazio; ações demoradas têm estado de carregamento.
6. Nenhum sinal de `references/slop-signs.md` sobrou sem justificativa.
7. Se houver navegador: screenshot em desktop e em 375 px de largura, tema claro e escuro (se existir), e o teste do desfoque (a hierarquia continua clara com a tela borrada). Se não houver, diga que a verificação foi só pelo código.

## Passo 7 - Relatório

Entregue, nesta ordem:

1. **Contexto e intensidade** (Passo 1) e a **direção** (Passo 2), se houve.
2. **Tabela das 9 passadas**, todas as linhas presentes: `#`, passada, status (`corrigido` / `ok` / `proposta` / `não se aplica`), o que foi feito ou proposto.
3. **Sinais de interface genérica** encontrados e o que foi feito com cada um.
4. **Acessibilidade:** pares de contraste medidos e itens corrigidos.
5. **Decisões para a pessoa:** as propostas do Passo 5, em lista curta.
6. **Como foi verificado.**

## Erros comuns

| Erro                                                                   | Por que é errado                                                                              |
| ---------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- |
| Destacar a ação principal aumentando tamanho, cor e sombra ao mesmo tempo | O certo é atenuar o que compete; tudo grande é igual a nada grande                         |
| Trocar a fonte e chamar de redesenho                                   | Sem espaçamento, hierarquia e copy, a tela continua genérica                                 |
| Usar a cor de destaque em ícones, bordas, fundos e botões              | O acento perde a força; ele existe para o que importa e ocupa poucos % da tela               |
| Escrever "moderno e clean" como direção                                | Não decide nada; caráter precisa de palavras que excluam alternativas                        |
| Tirar o degradê roxo e colocar glassmorphism                           | É só outra tendência; a escolha precisa vir do mundo do produto                              |
| Ícone sem rótulo para "economizar espaço"                              | Poucos ícones são universais; o rótulo visível evita adivinhação                             |
| Aplicar o acabamento (raio, borda, OKLCH) antes de resolver espaçamento e hierarquia | Detalhe não salva uma tela sem estrutura; a ordem das passadas existe para isso |

## Créditos

A direção em cinco linhas, a ordem das passadas, a triagem de intensidade e parte dos sinais de interface genérica foram adaptados da skill [unslop](https://github.com/heydamir/unslop) de Damir Sokolovsky (@heydamir), licenciada sob CC BY 4.0. As regras de hierarquia, espaçamento, cor, tipografia, copy, acessibilidade e slides vêm das fontes listadas em `references/fundamentals.md`.
