# Fundamentos de design de interface

Referência das passadas da skill `ui-design-principles`. Cada seção traz regras com valores, o sinal de problema no código ou no design, e as fontes. Os números são pontos de partida; quando as fontes divergem, isso está indicado.

## 1. Espaçamento

- **Escala:** grade de 4 px com passos de 8 para o layout. Escala sugerida: 4, 8, 12, 16, 20, 24, 32, 40, 48, 64, 80, 96, 128. Tudo sai dela, nada de `margin-top: 13px`.
- **Agrupamento (Gestalt, proximidade):** o espaço dentro de um grupo é sempre menor que o espaço entre grupos. Referências: entre itens relacionados 4 a 8; dentro de controles 8 a 12; entre grupos 16 a 24; entre seções 32 a 64 em apps e 80 a 128 em landing pages.
- **Semelhança (Gestalt):** elementos com a mesma aparência (cor, forma, tamanho, peso) são lidos como do mesmo tipo. Todo link tem o mesmo estilo; o que é clicável não se parece com o que não é; um item diferente só quando for de fato diferente.
- **Região comum (Gestalt):** um fundo, borda ou card em volta de itens os agrupa com mais força que a proximidade. Use quando o espaço sozinho não basta, e sem caixa dentro de caixa.
- **Continuidade (Gestalt):** o olho segue linhas e alinhamentos. Itens numa mesma linha ou eixo são lidos como sequência (passos de um fluxo, linha do tempo, carrossel com o próximo card cortado na borda indicando que há mais).
- **Fechamento (Gestalt):** o cérebro completa formas incompletas. Permite ícones e logos com poucos traços, e o card cortado na borda da tela que sugere rolagem; não dependa disso para informação essencial.
- **Título cola no que introduz:** o espaço abaixo de um título é menor que o espaço acima dele (ex.: 24 acima, 8 abaixo para rótulo de seção).
- **Ordem de preferência:** padding (dentro do elemento), depois gap (entre irmãos), por último margin.
- **Densidade:** painéis com padding de ~16, cards de 20 a 24, borda da página de 24 a 32 no desktop e 16 no celular. Linhas de lista e navegação com 32 a 40 de altura (44 em toque).
- **Alinhamento:** tudo alinha a colunas. Itens equivalentes têm o mesmo tamanho. Quando o espaço não basta para mostrar um grupo, use região comum (fundo ou borda) com moderação.
- **Comprimento de linha:** 50 a 75 caracteres para texto corrido (`max-width: 65ch` a `70ch`). Butterick aceita 45 a 90; o WCAG 1.4.8 (AAA) pede no máximo 80.

**Sinal de problema:** valores arbitrários misturados, o mesmo `gap` em todo lugar, parágrafos de ponta a ponta da tela, título equidistante do bloco anterior e do seu conteúdo.

**Fontes:** Material Design 3, Spacing (m3.material.io/styles/spacing); IxDF, Gestalt Principles (ixdf.org/literature/topics/gestalt-principles); Baymard, Line Length Readability (baymard.com/blog/line-length-readability); Laws of UX (lawsofux.com).

## 2. Hierarquia

- **Uma ação primária por tela,** com fundo sólido de alto contraste. Secundária com contorno ou fundo suave; terciária com cara de link. Em landing pages, no máximo 1 primário mais 1 secundário por bloco.
- **Atenuar em vez de aumentar:** para destacar algo, primeiro diminua o contraste, o peso ou o tamanho do que compete com ele.
- **Poucos tamanhos:** no máximo 3 tamanhos de fonte por bloco e 2 elementos grandes por tela; o mais importante é o maior.
- **Valor e saturação antes de matiz:** o que importa recebe contraste e saturação; o resto fica em neutros. Vermelho só para erro e ação destrutiva.
- **Efeito Von Restorff (isolamento):** o item que difere dos demais é o lembrado e o clicado. Reserve a diferença para uma coisa só (o plano recomendado, a ação primária, o dado que prova o título). Se tudo se destaca, nada se destaca; e não dependa só de cor (daltonismo e WCAG 1.4.1): some forma, posição ou rótulo.
- **Lei de Weber (diferença perceptível):** uma diferença só é notada se for proporcional ao todo. Níveis de hierarquia precisam de saltos claros (escala de tipo com razão de 1.2 a 1.333 entre passos; 14 e 15 px não são dois níveis). No sentido inverso, em redesenhos de produto usado todo dia, mude aos poucos para não quebrar o hábito (veja lei de Jakob em `ux-motion-principles`).
- **Estética-usabilidade:** interfaces bonitas são percebidas como mais fáceis de usar e as pessoas toleram melhor pequenos problemas nelas (Kurosu e Kashimura, 1995). Por isso acabamento importa; mas ele também mascara problemas em testes de usabilidade: observe o que a pessoa faz, não só o que ela diz.
- **Teste do desfoque:** borre a tela (5, 10 e 20 px) ou aperte os olhos. Os grupos e o ponto focal devem continuar claros. Faça com conteúdo real.

**Sinal de problema:** vários `bg-primary` lado a lado, tudo em negrito, ícones coloridos em toda linha, vermelho como decoração.

**Fontes:** NN/g, Visual Hierarchy in UX (nngroup.com/articles/visual-hierarchy-ux-definition/); NN/g, The Aesthetic-Usability Effect (nngroup.com/articles/aesthetic-usability-effect/); Laws of UX, Von Restorff Effect, Aesthetic-Usability Effect, Law of Similarity, Law of Common Region (lawsofux.com); Refactoring UI (Wathan e Schoger).

## 3. Cor

- **Neutros:** 8 a 10 tons, do quase preto ao quase branco, levemente tingidos pelo mundo do produto (frio para técnico, quente para papel e comida). Nunca `#000` e `#FFF` puros em grandes áreas.
- **Papéis de texto:** primário, secundário e apagado, sempre com contraste suficiente.
- **Acento:** uma cor primária (no máximo duas) com rampa de 5 a 10 tons definida em tokens, não gerada na hora com `lighten()` ou `opacity`. Usada em poucos % da tela.
- **Semânticas:** vermelho (erro, destrutivo), amarelo ou laranja (aviso), verde (sucesso), só onde há significado, em versão suavizada para fundos.
- **Contraste (WCAG 2.2):** texto 4.5:1 (1.4.3), texto grande 3:1 (24 px, ou 18.5 px em negrito); bordas de controles, foco, estados e partes essenciais de gráficos 3:1 (1.4.11, sem arredondar: 2.99 reprova). Nada comunicado só por cor (1.4.1).
- **Sem efeitos de cor no chrome:** degradê entre matizes, texto com degradê, glow, sombra colorida, bordas neon. Degradê só como variação sutil dentro de um mesmo tom.
- **Bordas:** hairline translúcida, cor do texto a 6 a 12% (ver `visual-polish.md`, A2).
- **Modo escuro:** fundo cinza escuro (referência `#121212` a `#1C1C1F`), elevação por superfícies mais claras, cores do acento dessaturadas, sem grandes áreas de cor viva. O botão primário pode ser claro com texto escuro.
- **Criar a paleta:** use a skill `color-mood-palette`; aqui o foco é aplicar a paleta com papéis e contraste.

**Sinal de problema:** dezenas de hex soltos, cinza claro sobre branco em texto, status só por cor, `opacity` para gerar tons, `bg-gradient-to-r from-purple-500 to-blue-500`.

**Fontes:** Refactoring UI, Building Your Color Palette (refactoringui.com/previews/building-your-color-palette); W3C, Understanding 1.4.3 e 1.4.11 (w3.org/WAI/WCAG22/Understanding/contrast-minimum.html, non-text-contrast.html); Material Design 2, Dark theme (m2.material.io/design/color/dark-theme).

## 4. Tipografia

- **Famílias:** 1 família mais 1 parceira no máximo (ex.: uma sans para interface e uma serifa de display só em títulos). Monoespaçada só para código, atalhos e contadores.
- **Escolha pelo caráter,** não por hábito: técnico e preciso (Geist, IBM Plex Sans, Inter), caloroso e humano (DM Sans, Instrument Sans, Source Sans), editorial (serifas de display nos títulos). Inter sozinha, sem outras decisões, é um dos sinais de interface padrão.
- **Escala:** poucos tamanhos com razão fixa (1.2 a 1.25 em apps, 1.25 a 1.333 em páginas editoriais). Referência para apps: meta 12, corpo 14 a 16, subtítulo 18 a 20, título 24 a 32, hero 48 a 72 (36 a 44 no celular).
- **Corpo:** 16 px em sites de leitura, 14 a 15 em apps densos, nunca abaixo de 14 (as fontes divergem: NN/g 14 a 16, Butterick 15 a 25, Apple 17 pt no iOS).
- **Entrelinha:** 1.4 a 1.6 no corpo, 1.1 a 1.25 em títulos. O layout precisa aguentar o espaçamento do WCAG 1.4.12 (entrelinha 1.5, letras 0.12em, palavras 0.16em) sem cortar texto.
- **Peso:** hierarquia vem primeiro de tamanho e cor. Use 2 ou 3 pesos (400, 500 ou 600); 700 só com motivo; 800 e 900 quase nunca.
- **Tracking:** 0 no corpo; levemente negativo em títulos grandes (-0.01em a partir de ~32 px, -0.02em a partir de ~48 px); positivo (5 a 12%) só em caixa alta curta.
- **Caixa:** sentence case em botões, rótulos e títulos. Caixa alta com tracking largo só em rótulos curtos e raros, nunca em todo cabeçalho.
- **Números:** `font-variant-numeric: tabular-nums` em tabelas, preços e valores que mudam; um único formato de número, moeda e data na interface.
- **Detalhes:** aspas curvas, reticências como caractere (…), sem negrito e itálico juntos, sublinhado só em link, texto centralizado só em blocos curtos.

**Sinal de problema:** mais de 2 famílias, `font-black` em títulos, `uppercase tracking-widest` em todo rótulo, corpo de 12 a 13 px, `line-height: 1` em parágrafos, números desalinhados em tabelas.

**Fontes:** Butterick, Practical Typography, Summary of Key Rules (practicaltypography.com/summary-of-key-rules.html); W3C, Understanding 1.4.12 Text Spacing (w3.org/WAI/WCAG22/Understanding/text-spacing.html); Smashing Magazine, CSS Techniques for Legibility (smashingmagazine.com/2020/07/css-techniques-legibility/); Apple HIG, Typography.

## 5. Ícones e imagens

- **Um conjunto só** (o do projeto, ou um como Lucide ou Phosphor), um tamanho por contexto (16 a 20 px em interface) e um traço consistente que combine com o peso do texto (ver `visual-polish.md`, A5).
- **Cor do texto ao lado** (`currentColor`), não cores próprias por ícone.
- **Rótulo visível:** poucos ícones são universais (casa, busca, imprimir). Hambúrguer, coração, estrela e engrenagem são ambíguos fora de contexto. Regra dos 5 segundos: se você demora mais que isso para pensar num ícone, ele não vai comunicar.
- **Ícone que não acrescenta sai.** Emoji nunca é ícone de interface.
- **Área de toque e contraste:** ícone clicável com alvo de 24 px no mínimo (44 nos importantes) e contraste de 3:1.
- **Imagens:** mostram algo verdadeiro (o produto, o mundo, as pessoas reais). Sem blobs, orbes, robôs, cérebros e ilustrações genéricas de "tecnologia". Sem texto embutido na imagem. Bordas integradas ao fundo (máscara ou `multiply`, ver `visual-polish.md`).

**Sinal de problema:** emoji como ícone, outline misturado com filled, ícones sem `aria-label` nem texto, imagens esticadas ou pixeladas.

**Fontes:** NN/g, Icon Usability (nngroup.com/articles/icon-usability/).

## 6. Copy de interface

- **Títulos dizem o que é:** o nome da página ou o que o produto faz e para quem. Sem saudação ("Bem-vindo de volta! 👋") e sem exclamação.
- **Botões dizem o que fazem:** "Salvar rascunho", "Criar conta", não "OK", "Enviar" ou "Clique aqui".
- **Sentence case** e sem ponto final em rótulos e botões.
- **Sem hype:** fora "desbloqueie", "turbine", "revolucione", "mágico", "com IA" como enfeite.
- **Números com referência:** "+12% vs. mês passado", não "+12%".
- **Mensagens de erro:** perto do campo, em linguagem humana, dizem o que houve e como resolver, sem culpar e sem humor, preservando o que a pessoa digitou. Não aparecem antes da hora.
- **Estado vazio:** explica para que serve a área, oferece a ação principal e, se útil, um link de ajuda. Não mostrar "nenhum resultado" enquanto ainda carrega.
- **Afirmações verificáveis:** "usado por 10 mil empresas" sem fonte é proposta para a pessoa confirmar, não texto para manter.

**Sinal de problema:** "Submit", "OK", "Error 500" para o usuário final, Title Case Em Tudo, `<div>` vazio quando a lista não tem itens, frases genéricas que serviriam para qualquer produto.

**Fontes:** NN/g, Error-Message Guidelines (nngroup.com/articles/error-message-guidelines/); NN/g, Designing Empty States (nngroup.com/articles/empty-state-interface-design/); Material Design 3, Content design style guide.

## 7. Layout

- **Apps e dashboards:** proporções reais (sidebar de 240 a 280 px, header de 56 a 64, conteúdo fluido limitado a ~1440 a 1600). Um gráfico principal ocupando 2/3 da largura ou mais; o resto em lista ou tabela.
- **Landing pages:** o hero é uma composição pensada (cena com imagem real, ou divisão assimétrica texto e produto), não título, subtítulo e botão empilhados e centralizados. Título longo alinhado à esquerda. A primeira tela forma um todo, sem faixa vazia.
- **Variar com propósito:** cards de larguras diferentes conforme a importância; não 3 cards iguais com ícone, título e frase.
- **Navegação quieta:** links de texto, um CTA no máximo; login como link.
- **Celular:** empilha na ordem de leitura, borda de 16 px, nada de texto abaixo de 12 px, preview do produto simplificado.

**Sinal de problema:** `text-center` em todas as seções, grade de 3 colunas de cards com emoji, `max-w-md` encolhendo um app inteiro, seções com o mesmo espaçamento e nenhum ponto focal.

## 8. Estados e consistência

- **Estados obrigatórios** de todo componente interativo: padrão, hover, `:focus-visible`, ativo, desabilitado, carregando; e das áreas de dados: vazio, erro, carregando (skeleton ou spinner, ver `ux-motion-principles`, princípio 17).
- **Contraste dos estados:** selecionado e focado precisam de 3:1 em relação ao estado vizinho.
- **Consistência:** o mesmo ícone, cor ou estilo significa sempre a mesma coisa; componentes equivalentes têm o mesmo raio, sombra e padding.
- **Raio por tipo de elemento:** tags 4 a 6, controles 8 a 10, cards 12 a 16, painéis e modais 14 a 20. Aninhado = externo menos o espaçamento (A1). Nem tudo é pílula: pílula só para tags e chips.
- **Detalhes que mostram cuidado:** atalhos como keycaps, contadores em texto apagado, estado ativo da navegação como superfície levemente mais clara mais borda fina.

**Sinal de problema:** botões sem `:hover`, `:focus-visible` ou `:disabled`, lista sem estado vazio, `rounded-full` em tudo, componentes iguais com sombras diferentes.

**Fontes:** W3C, Understanding 1.4.11 Non-text Contrast; NN/g, OK-Cancel or Cancel-OK? (nngroup.com/articles/ok-cancel-or-cancel-ok/).

## 9. Acessibilidade (transversal)

- **Foco visível (2.4.7):** nunca `outline: none` sem substituto; use `:focus-visible` com anel de 2 px e contraste de 3:1.
- **Foco não encoberto (2.4.11, AA):** header fixo e banners não escondem o elemento focado; use `scroll-padding-top`.
- **Área de toque (2.5.8, AA):** mínimo 24 x 24 px ou espaçamento equivalente; 44 x 44 nos controles importantes (2.5.5, AAA; Apple HIG 44 pt).
- **Espaçamento de texto (1.4.12):** blocos de texto sem altura fixa em px.
- **Estrutura:** títulos em ordem (`h1` a `h3`), landmarks (`header`, `nav`, `main`, `footer`), rótulos em todo campo e botão de ícone.

**Fontes:** web.dev, Style focus (web.dev/articles/style-focus); W3C, Understanding 2.4.11 e 2.5.8 (w3.org/WAI/WCAG22/Understanding/focus-not-obscured-minimum.html, target-size-minimum.html).

## 10. Slides

- **Título-afirmação:** cada slide abre com a conclusão em frase (ex.: "A conversão dobrou depois do checkout em uma etapa"), alinhada à esquerda, até 2 linhas, 28 pt ou mais, sentence case, sem ponto final.
- **Evidência visual:** gráfico, foto ou diagrama que prova o título, em vez de lista. Listas com 2 a 4 itens.
- **Tamanhos:** corpo de 18 a 24 pt, referências de 12 a 14 pt, o mesmo tamanho base em todos os slides. Pelo menos ~1,3 cm de espaço abaixo do título.
- **Gráficos:** sem 3D, sem grade pesada, sem decoração; destaque só no dado que importa (a versão estrita do data-ink de Tufte é contestada, então não remova eixos e rótulos que ajudam a ler).
- **Consistência:** uma única transição no deck (ver `ux-motion-principles`), mesma grade e mesmas margens em todos os slides.
- **Fundo:** não há consenso (Butterick defende fundo escuro; o checklist de assertion-evidence não define). Escolha pela sala e pelo projetor e mantenha o contraste de 4.5:1.

**Sinal de problema:** título de uma palavra ("Resultados"), mais de 4 bullets, tamanho que muda entre slides, texto abaixo de 18 pt, gráfico 3D.

**Fontes:** UNM, Checklist for Assertion-Evidence Slides (cpl.health.unm.edu/AssetListing/Using-PowerPoint-Effectively-4223/Checklist-for-Assertion-Evidence-Slides-11213); Butterick, Presentations (practicaltypography.com/presentations.html); NN/g, Clutter in charts (nngroup.com/articles/clutter-charts/); data.europa.eu, Chart junk and data-ink.

## Onde as fontes divergem

| Tema                 | Divergência                                                                 | Decisão desta skill                                    |
| -------------------- | --------------------------------------------------------------------------- | ------------------------------------------------------ |
| Corpo de texto       | NN/g 14 a 16 px, Butterick 15 a 25, Apple 17 pt                              | 16 em leitura, 14 a 15 em apps densos, nunca abaixo de 14 |
| Comprimento de linha | Baymard 50 a 75, Butterick 45 a 90, WCAG AAA até 80                         | 50 a 75 (`65ch` a `70ch`)                              |
| Peso para hierarquia | Refactoring UI usa peso e cor; unslop restringe a 400 e 500                 | Tamanho e cor primeiro; 2 ou 3 pesos; 700 só com motivo |
| Traço de ícone       | unslop fixa 1.5; `visual-polish.md` acompanha o peso da fonte               | Um traço por conjunto, escolhido pelo peso do texto principal |
| Caixa de texto       | Material 3 exige sentence case; NN/g pede só consistência                   | Sentence case                                           |

## Links

- NN/g: https://www.nngroup.com/articles/visual-hierarchy-ux-definition/ ; https://www.nngroup.com/articles/error-message-guidelines/ ; https://www.nngroup.com/articles/empty-state-interface-design/ ; https://www.nngroup.com/articles/icon-usability/ ; https://www.nngroup.com/articles/ok-cancel-or-cancel-ok/ ; https://www.nngroup.com/articles/glassmorphism/ ; https://www.nngroup.com/articles/clutter-charts/
- W3C WCAG 2.2: https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html ; https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast.html ; https://www.w3.org/WAI/WCAG22/Understanding/text-spacing.html ; https://www.w3.org/WAI/WCAG22/Understanding/focus-not-obscured-minimum.html ; https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html
- Material Design: https://m3.material.io/styles/spacing ; https://m3.material.io/foundations/content-design/style-guide ; https://m2.material.io/design/color/dark-theme
- Tipografia: https://practicaltypography.com/summary-of-key-rules.html ; https://practicaltypography.com/presentations.html ; https://www.smashingmagazine.com/2020/07/css-techniques-legibility/
- Outros: https://www.refactoringui.com/previews/building-your-color-palette ; https://ixdf.org/literature/topics/gestalt-principles ; https://baymard.com/blog/line-length-readability ; https://lawsofux.com/ ; https://web.dev/articles/style-focus ; https://cpl.health.unm.edu/AssetListing/Using-PowerPoint-Effectively-4223/Checklist-for-Assertion-Evidence-Slides-11213
- unslop (Damir Sokolovsky, CC BY 4.0): https://github.com/heydamir/unslop
