# Acabamento visual: 10 ajustes

Referência do Passo 2b da skill `ux-motion-principles`. São ajustes pequenos de CSS que deixam uma interface com cara de polida. Cada um tem: o problema, a regra, o código de antes e depois, como aplicar em slides e o cuidado principal.

Suporte de navegador: OKLCH, interpolação `in oklch`, `dvh`, `mask-image` sem prefixo e `mix-blend-mode` funcionam em Chrome, Edge, Safari e Firefox atuais (Baseline desde 2023, `mask-image` sem prefixo desde o fim de 2023). Se o projeto precisa de navegadores mais antigos, use os fallbacks indicados.

## Sumário

| #   | Ajuste                 | Pergunta que ele responde                                       |
| --- | ---------------------- | --------------------------------------------------------------- |
| A1  | Raio concêntrico       | Os cantos aninhados parecem paralelos?                          |
| A2  | Borda transparente     | A borda funciona sobre qualquer fundo?                          |
| A3  | Paleta em OKLCH        | Os tons da escala têm saltos iguais de claridade?               |
| A4  | Degradê em OKLCH       | O meio do degradê continua vivo?                                |
| A5  | Ícone no peso do texto | O ícone parece da mesma família da fonte ao lado?               |
| A6  | Carrossel com máscara  | A rolagem horizontal mostra que continua, sem corte seco?       |
| A7  | Desfoque na troca      | A troca de conteúdo é suave, sem os dois textos sobrepostos?    |
| A8  | Profundidade no escuro | Dá para ver o que está mais "alto" no modo escuro?              |
| A9  | Altura dinâmica        | A tela cheia cabe de verdade na tela do celular?                |
| A10 | Fundo com multiply     | A imagem de fundo branco se integra ao fundo colorido?          |

## A1. Raio concêntrico

**Problema.** Um botão com `border-radius: 16px` dentro de um card com `border-radius: 16px` e `padding: 8px` parece errado: a curva interna fica mais aberta que a externa e o espaço entre elas não é constante.

**Regra.** Raio interno = raio externo - espaçamento entre eles. Se der zero ou negativo, use canto reto.

```css
/* Antes */
.card { border-radius: 16px; padding: 8px; }
.card > .inner { border-radius: 16px; }

/* Depois */
.card { --r: 16px; --pad: 8px; border-radius: var(--r); padding: var(--pad); }
.card > .inner { border-radius: max(0px, calc(var(--r) - var(--pad))); }
```

**Em slides.** Vale para caixas dentro de caixas e imagens dentro de molduras: ajuste o arredondamento da forma interna à mão.

**Cuidado.** A regra vale quando o elemento interno encosta no padding. Se houver muito espaço (mais que o raio), os raios deixam de ser percebidos como aninhados e podem ser independentes.

## A2. Borda transparente

**Problema.** Bordas em cinza sólido (`#E5E5E5`) só ficam certas sobre branco. Sobre um fundo creme, colorido ou uma foto, viram uma linha suja e "flutuante".

**Regra.** Borda e divisor com preto ou branco translúcido: o tom se adapta ao fundo, como uma sombra.

```css
/* Antes */
.card { border: 1px solid #e5e5e5; }

/* Depois */
.card { border: 1px solid rgb(0 0 0 / .1); }
@media (prefers-color-scheme: dark) {
  .card { border-color: rgb(255 255 255 / .1); }
}

/* Contorno interno em imagens: separa a foto clara do fundo claro */
.thumb { outline: 1px solid rgb(0 0 0 / .1); outline-offset: -1px; }
```

**Em slides.** Linha com 85 a 90% de transparência no lugar de cinza claro.

**Cuidado.** Borda translúcida não serve para indicar estado (erro, foco): essas precisam de contraste de pelo menos 3:1 (WCAG 1.4.11).

## A3. Paleta em OKLCH

**Problema.** Em HSL, `hsl(60 100% 50%)` (amarelo) e `hsl(240 100% 50%)` (azul) têm a mesma "luminosidade" no número, mas o amarelo parece muito mais claro. Escalas feitas assim têm passos desiguais e contraste imprevisível.

**Regra.** Defina as cores em `oklch(L C H)`: L é a claridade percebida (0% a 100%), C é a intensidade (0 a cerca de 0.37) e H é o matiz (0 a 360). Para uma escala, fixe C e H e varie L em passos iguais. Duas cores com o mesmo L têm claridade parecida de verdade.

```css
/* Antes */
:root { --blue-300: #7fb2f0; --blue-500: #2f80ed; --blue-700: #1a4f99; }

/* Depois */
:root {
  --blue-300: oklch(80% 0.10 250);
  --blue-500: oklch(65% 0.15 250);
  --blue-700: oklch(45% 0.13 250);
}

/* Fallback para navegadores antigos: hex primeiro, OKLCH depois */
.btn { background: #2f80ed; background: oklch(65% 0.15 250); }
```

**Em slides.** PowerPoint e Keynote não aceitam OKLCH. Gere a escala em OKLCH (ex.: oklch.com) e converta para hex.

**Cuidado.** C alto demais sai da gama da tela e o navegador corta a cor. Em tons muito claros ou muito escuros, reduza o C.

## A4. Degradê em OKLCH

**Problema.** Por padrão o degradê é interpolado em sRGB. Entre cores distantes (azul e amarelo, rosa e verde) o meio passa por um cinza lamacento.

**Regra.** Interpole em OKLCH (ou OKLab) com a sintaxe `in`.

```css
/* Antes */
.hero { background: linear-gradient(90deg, #2f80ed, #f2c94c); }

/* Depois */
.hero { background: linear-gradient(90deg in oklch, #2f80ed, #f2c94c); }

/* Fallback */
.hero {
  background: linear-gradient(90deg, #2f80ed, #f2c94c);
  background: linear-gradient(90deg in oklch, #2f80ed, #f2c94c);
}
```

**Em slides.** Em decks HTML, igual a sites. No PowerPoint e no Keynote, adicione uma parada intermediária com a cor viva que o meio deveria ter.

**Cuidado.** Em OKLCH o matiz dá a volta pelo caminho mais curto e pode passar por cores inesperadas entre complementares. Se isso acontecer, teste `in oklab`, que vai em linha reta e mantém o meio limpo.

## A5. Ícone no peso do texto

**Problema.** Ícones de traço com `stroke-width` fixo (geralmente 2) ao lado de textos de pesos diferentes: finos demais no título em negrito, grossos demais no texto leve.

**Regra.** O traço acompanha o peso da fonte e o ícone acompanha o tamanho da letra.

| Peso da fonte | `stroke-width` (ícone de 24 px) |
| ------------- | ------------------------------- |
| 300 (light)   | 1.5                             |
| 400 (regular) | 1.75 a 2                        |
| 500 e 600     | 2 a 2.25                        |
| 700 (bold)    | 2.5                             |

```css
/* Antes */
.btn svg { width: 24px; height: 24px; stroke-width: 2; }

/* Depois */
.btn svg {
  width: 1.25em; height: 1.25em;   /* acompanha o tamanho da fonte */
  stroke: currentColor;            /* acompanha a cor do texto */
  stroke-width: 2;
  vertical-align: -0.2em;
  flex-shrink: 0;
}
.btn--bold svg { stroke-width: 2.5; }
```

**Em slides.** Use ícones da mesma família e do mesmo peso em todo o deck, e ajuste a espessura da linha ao peso do título ou do texto ao lado.

**Cuidado.** Em ícones preenchidos (fill), o equivalente é escolher a variante do peso certo da biblioteca (ex.: Phosphor regular, bold, fill), não engrossar o contorno.

## A6. Carrossel com máscara

**Problema.** Lista com rolagem horizontal (chips, cards, logos) cortada seco na borda não mostra que continua. A correção comum, um degradê da cor do fundo por cima, quebra quando o fundo muda (tema escuro, imagem, seção colorida).

**Regra.** Esmaeça as bordas do próprio conteúdo com `mask-image`. O que some é o conteúdo, não um retângulo pintado por cima.

```css
/* Antes */
.carousel { overflow-x: auto; position: relative; }
.carousel::after {
  content: ""; position: absolute; right: 0; top: 0; bottom: 0; width: 48px;
  background: linear-gradient(to right, transparent, #fff); /* quebra no escuro */
}

/* Depois */
.carousel {
  overflow-x: auto;
  mask-image: linear-gradient(to right, transparent, #000 24px, #000 calc(100% - 48px), transparent);
}
```

**Em slides.** Só em decks HTML. Nos outros, marque `não se aplica`.

**Cuidado.** A máscara também esmaece o primeiro item na posição inicial. Comece com `padding-inline` igual à largura do esmaecimento, ou aplique o lado esquerdo só depois que a lista rolar.

## A7. Desfoque na troca

**Problema.** Quando um texto, número ou ícone troca de conteúdo (contador, preço por período, botão "Copiar" que vira "Copiado"), a troca seca parece um salto, e o crossfade comum mostra os dois conteúdos sobrepostos.

**Regra.** Ao sair, o conteúdo some com opacity e um desfoque leve; o novo entra fazendo o inverso. O desfoque disfarça a sobreposição.

```css
.swap {
  transition: opacity .2s cubic-bezier(0.2, 0, 0, 1), filter .2s cubic-bezier(0.2, 0, 0, 1);
}
.swap.is-leaving { opacity: 0; filter: blur(4px); }

@media (prefers-reduced-motion: reduce) {
  .swap { transition: opacity .15s; }
  .swap.is-leaving { filter: none; }
}
```

**Em slides.** Só em decks HTML, em revelações por clique dentro do orçamento do Passo 3.

**Cuidado.** Segue o orçamento de movimento: nada de desfoque em ação disparada pelo teclado ou repetida dezenas de vezes. `filter` é mais caro que `transform` e `opacity`; use em elementos pequenos, nunca na página inteira, e mantenha o blur entre 2 e 6 px.

## A8. Profundidade no escuro

**Problema.** No modo escuro, sombras quase não aparecem. Com fundo `#000` puro e cards só com sombra, tudo fica no mesmo plano. O preto puro também aumenta o contraste com texto branco a ponto de cansar.

**Regra.** No escuro, o que está mais "alto" é mais claro. Use uma escala de superfícies e uma borda clara bem sutil.

```css
/* Antes */
:root[data-theme="dark"] { --bg: #000; --surface: #000; }
.card { box-shadow: 0 8px 24px rgb(0 0 0 / .2); }

/* Depois */
:root[data-theme="dark"] {
  --bg: #1C1C1F;          /* fundo */
  --surface: #2A2A2F;     /* card, menu */
  --surface-2: #34343A;   /* modal, popover */
}
.card {
  background: var(--surface);
  border: 1px solid rgb(255 255 255 / .06);
}
```

**Em slides.** Decks com fundo escuro: caixas e cartões um ou dois tons mais claros que o fundo, em vez de sombra.

**Cuidado.** Confira o contraste do texto em cada superfície (4.5:1). Evite também o texto `#FFF` puro sobre o escuro; um branco levemente acinzentado cansa menos.

## A9. Altura dinâmica

**Problema.** No celular, `100vh` considera a tela sem a barra de endereço. O conteúdo de baixo do hero ou do modal fica escondido atrás da barra, e o layout pula quando ela aparece ou some.

**Regra.** Use as unidades de viewport dinâmicas.

| Unidade | Altura considerada                      | Use em                                   |
| ------- | --------------------------------------- | ---------------------------------------- |
| `dvh`   | A visível agora (muda com a barra)      | Modal, tela cheia, app em tela única     |
| `svh`   | A menor (barra sempre visível)          | Hero, para não pular durante a rolagem   |
| `lvh`   | A maior (barra escondida)               | Raramente; fundos decorativos            |

```css
/* Antes */
.hero { height: 100vh; }

/* Depois */
.hero {
  min-height: 100vh;    /* fallback */
  min-height: 100svh;   /* não pula ao rolar */
}
.modal { height: 100vh; height: 100dvh; }
```

**Em slides.** Decks HTML de tela cheia (Reveal.js e similares) devem usar `dvh` para caber no celular. Nos outros, `não se aplica`.

**Cuidado.** Prefira `min-height` a `height` em seções com texto: com fonte maior ou tela pequena, `height` fixo corta o conteúdo.

## A10. Fundo com multiply

**Problema.** Foto de produto ou ilustração digitalizada com fundo branco forma um retângulo branco sobre um fundo creme ou colorido.

**Regra.** `mix-blend-mode: multiply` faz o branco da imagem assumir a cor do fundo, como tinta em papel.

```css
/* Antes */
.product img { background: #fff; }

/* Depois */
.product { background: #F3E9D7; }
.product img { mix-blend-mode: multiply; }

@media (prefers-color-scheme: dark) {
  .product img { mix-blend-mode: normal; } /* multiply some no escuro */
}
```

**Em slides.** PowerPoint, Keynote e Google Slides não têm blend: remova o fundo (PNG transparente) ou use a ferramenta de cor transparente do PowerPoint.

**Cuidado.** Só funciona em fundos claros: multiply escurece todas as cores da imagem. Sombras e áreas claras da foto também tingem; confira se o produto não mudou de cor. A melhor solução, quando possível, é a imagem com transparência.

## Fontes

- Evil Martians, "OKLCH in CSS: why we moved from RGB and HSL" (evilmartians.com/chronicles/oklch-in-css-why-quit-rgb-hsl).
- MDN Web Docs: `oklch()`, `<color-interpolation-method>`, `mask-image`, `mix-blend-mode`, unidades de viewport (`dvh`, `svh`, `lvh`).
- web.dev, "The large, small, and dynamic viewport units".
- Material Design 3, "Elevation" e "Dark theme" (superfícies mais claras indicam elevação no escuro).
- W3C, WCAG 2.2: 1.4.3 (contraste de texto), 1.4.11 (contraste de componentes), 2.3.3 (animação por interação).
