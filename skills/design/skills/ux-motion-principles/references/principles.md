# Os 29 princípios de UX e animação

Referência detalhada da skill `ux-motion-principles`. Cada princípio tem: o que é, como aplicar em sites, como aplicar em slides, valores de partida e o erro mais comum. Os números são pontos de partida para testar, não leis: quando as fontes divergem, isso está indicado.

Os princípios 1 a 12 vêm dos 12 princípios de animação da Disney (Ollie Johnston e Frank Thomas, _The Illusion of Life_, 1981), adaptados para interfaces. Os 13 a 19 são leis de UX da psicologia e da engenharia. O 20 é um critério de produto para decidir quanto animar. Os 21 a 23 completam o movimento (origem, limite e interrupção) e os 24 a 29 são leis de UX sobre esforço, memória e motivação.

## Sumário

| #   | Princípio                                  | Pergunta que ele responde                                  |
| --- | ------------------------------------------ | ---------------------------------------------------------- |
| 1   | Squash & stretch (comprime e estica)       | O elemento parece físico e responde ao toque?              |
| 2   | Anticipation (antecipação)                 | A pessoa sabe o que vai acontecer antes de agir?           |
| 3   | Staging (encenação e foco)                 | Para onde o olho vai primeiro?                             |
| 4   | Pose to pose (pose a pose)                 | Os estados inicial e final estão bem definidos?            |
| 5   | Follow through (continuidade)              | As partes relacionadas chegam em ordem e com hierarquia?   |
| 6   | Slow in & slow out (acelera e desacelera)  | A curva de easing é natural e responsiva?                  |
| 7   | Moving in arcs (movimento em arco)         | O caminho do movimento parece orgânico e tem origem clara? |
| 8   | Secondary action (ação secundária)         | Há um detalhe que reforça a ação principal sem competir?   |
| 9   | Snappy timing (tempo curto)                | A duração é a menor possível sem ficar abrupta?            |
| 10  | Exaggerated feedback (exagero no feedback) | O resultado da ação é impossível de não perceber?          |
| 11  | Solid drawing in 3D (volume em 3D)         | Luz, sombra, profundidade e perspectiva são coerentes?     |
| 12  | Overall appeal (apelo visual)              | O conjunto tem personalidade e consistência?               |
| 13  | Fitts's law (lei de Fitts)                 | O alvo está perto e grande o bastante?                     |
| 14  | Bigger hit areas (área de clique maior)    | A área clicável é maior que o ícone visível?               |
| 15  | Hick's law (lei de Hick)                   | Há opções demais para decidir rápido?                      |
| 16  | Miller's law (lei de Miller)               | A informação está agrupada em blocos que cabem na memória? |
| 17  | Doherty threshold (limite de Doherty)      | O sistema responde em menos de 400 ms?                     |
| 18  | Postel's law (lei de Postel)               | A entrada aceita as variações que as pessoas digitam?      |
| 19  | Jakob's law (lei de Jakob)                 | Funciona como os sites que a pessoa já conhece?            |
| 20  | Frequency of use (frequência de uso)       | Quantas vezes por dia a pessoa vê essa animação?           |
| 21  | Origem do toque                            | O elemento cresce a partir de quem o chamou?               |
| 22  | Efeito elástico                            | O limite do arraste é sentido sem parecer travado?         |
| 23  | Movimento interrompível                    | Dá para mudar de ideia no meio da animação?                |
| 24  | Tesler's law (lei de Tesler)               | Quem carrega a complexidade: a pessoa ou o sistema?        |
| 25  | Peak-end rule (regra do pico e fim)        | O momento de valor e o final estão caprichados?            |
| 26  | Serial position (posição serial)           | O mais importante está no início ou no fim?                |
| 27  | Goal gradient (gradiente de meta)          | A pessoa vê quanto falta para terminar?                    |
| 28  | Pareto principle (princípio de Pareto)     | As ações mais usadas estão em destaque?                    |
| 29  | Occam's razor (navalha de Occam)           | Tem algo aqui que poderia sair sem perda?                  |

## 1. Squash & stretch (comprime e estica)

**O que é.** Deformar um objeto ao bater, apertar ou acelerar comunica peso, massa e flexibilidade. Na Disney, o volume se mantém: o que estica afina, o que achata alarga.

**Em sites.** O uso principal é o feedback de pressão: um botão que encolhe levemente no `:active` parece físico. Também vale para um ícone que "pula" ao receber uma notificação.

**Em slides.** Raramente se aplica. No máximo, um ícone ou número que pulsa uma vez para marcar o dado principal.

**Valores de partida.** `transform: scale(0.97)` a `scale(0.98)` no `:active`, 100 a 160 ms. Deformações não uniformes (só no eixo X ou Y) ficam entre 2% e 5%.

```css
:root {
  --duration-press: 120ms;
  --ease-out: cubic-bezier(0.2, 0, 0, 1);
}
.button {
  transition: transform var(--duration-press) var(--ease-out);
}
.button:active {
  transform: scale(0.97);
}
```

**Erro comum.** Bounce elástico em tudo (`cubic-bezier` com overshoot grande). Em UI, o exagero cansa e parece amador.

## 2. Anticipation (antecipação)

**O que é.** Um pequeno movimento preparatório avisa o que vem a seguir, como o personagem que recua antes de pular.

**Em sites.** Estados de hover e foco que mostram que algo é clicável, como um botão que muda de cor, uma seta que avança alguns pixels ou um card que se eleva. Mostrar o destino antes do clique (preview, tooltip) também é antecipação.

**Em slides.** Avisar o que vem: uma agenda no início, um título que anuncia a conclusão do slide ("Enterprise puxou o crescimento") antes do gráfico.

**Valores de partida.** Hover em 100 a 150 ms. Tooltips e previews com atraso inicial de cerca de 400 ms (300 a 500) para não dispararem quando o cursor só passa por cima, e sem atraso para fechar. Comportamento de grupo: depois que um tooltip abre, os vizinhos (os da mesma toolbar) abrem na hora, sem o atraso, até a pessoa sair do grupo. Foco por teclado sempre visível, com contorno de pelo menos 2 px.

```css
.tooltip {
  opacity: 0;
  transition: opacity 150ms var(--ease-out); /* closing: no delay */
}
.has-tooltip:is(:hover, :focus-visible) .tooltip {
  opacity: 1;
  transition-delay: 400ms; /* opening: wait for intent */
}
/* group: set by JS while any tooltip in the toolbar is open */
.toolbar[data-tooltip-open] .has-tooltip:hover .tooltip {
  transition-delay: 0ms;
}
:focus-visible {
  outline: 2px solid var(--color-focus);
  outline-offset: 2px;
}
```

**Erro comum.** Não ter `:focus-visible`. Quem navega por teclado não recebe nenhuma antecipação.

## 3. Staging (encenação e foco)

**O que é.** Apresentar uma ideia de cada vez, de forma que ela seja inequívoca. O movimento é o estímulo visual mais forte que existe, então ele decide para onde o olho vai.

**Em sites.** Numa mesma view, só um elemento se move de cada vez; o resto espera ou já está no lugar. A ação principal da tela é a mais visível. Animações de entrada em massa (todos os blocos do hero quicando) dispersam a atenção e atrasam a leitura.

**Em slides.** Uma ideia por slide. Revelar os itens por clique quando a fala acompanha, destacar o dado principal do gráfico (cor de destaque só nele, o resto em cinza) e usar o título como a conclusão.

**Valores de partida.** No máximo um elemento em movimento por vez. Escalonamento (stagger) de 30 a 50 ms por item, no máximo 6 a 8 itens animados (o resto aparece junto), total até cerca de 300 ms. Para dar foco sem mover nada, escureça o secundário: fundo de modal com 30 a 50% de preto, dados secundários de um gráfico com opacity de 0.3 a 0.5.

```css
.backdrop {
  background: rgb(0 0 0 / 0.4);
  transition: opacity 200ms var(--ease-out);
}
.chart .bar:not(.is-highlight) {
  opacity: 0.35; /* dim secondary data, keep the highlight */
}
```

**Erro comum.** Animar tudo na carga da página. Se tudo se mexe, nada se destaca.

## 4. Pose to pose (pose a pose)

**O que é.** Definir as poses-chave e deixar o intervalo ser preenchido, em vez de animar quadro a quadro.

**Em sites.** Projetar os estados (fechado, abrindo, aberto, erro, carregando) antes da transição entre eles. Em CSS, são `transition` entre estados bem definidos ou `@keyframes` com poucos quadros. Morphing entre estados (botão que vira spinner, ícone de menu que vira X) é pose to pose.

**Em slides.** Transições "morph" ou "magic move" entre dois slides com o mesmo objeto em posições diferentes mostram a mudança de estado, como um número antes e depois.

**Valores de partida.** Duas a três poses por transição. Se precisar de mais, provavelmente é ilustração, não UI. Entrada com escala de 0.95 a 1 e deslocamento de 6 a 12 px (até 24 px em painéis grandes).

**Morph de botão para carregando.** O rótulo e o spinner ocupam a mesma célula do grid, então o botão mantém a largura e nada ao redor pula:

```css
.btn { display: inline-grid; }
.btn > * {
  grid-area: 1 / 1;
  place-self: center;
  transition: opacity 150ms var(--ease-out);
}
.btn-spinner { opacity: 0; }
.btn[aria-busy="true"] .btn-label { opacity: 0; }
.btn[aria-busy="true"] .btn-spinner { opacity: 1; }
```

**Mudança de layout.** Para animar um elemento que muda de lugar ou de tamanho sem animar `width`, `height` ou `top`, use a View Transitions API (`document.startViewTransition`), que captura o antes e o depois e anima entre eles, ou a técnica FLIP (First, Last, Invert, Play), que mede as duas posições e anima só `transform`:

```js
function updateView(changeDom) {
  if (!document.startViewTransition) return changeDom(); // fallback: no animation
  document.startViewTransition(changeDom);
}

// FLIP
const first = el.getBoundingClientRect();
moveElement(el); // the layout change
const last = el.getBoundingClientRect();
el.animate(
  [{ transform: `translate(${first.left - last.left}px, ${first.top - last.top}px)` }, { transform: "none" }],
  { duration: 250, easing: "cubic-bezier(0.2, 0, 0, 1)" },
);
```

**Desfoque na troca.** Quando um texto, número ou ícone troca de conteúdo (contador, preço por período, "Copiar" que vira "Copiado"), a troca seca parece um salto e o crossfade comum mostra os dois conteúdos sobrepostos. O conteúdo que sai some com opacity e desfoque de 2 a 6 px; o novo entra fazendo o inverso, em cerca de 150 a 200 ms. Nunca em ação disparada pelo teclado ou repetida dezenas de vezes; com `prefers-reduced-motion`, só opacity; e, como `filter` custa mais que `transform` e `opacity`, só em elementos pequenos.

```css
.swap {
  transition: opacity 0.2s var(--ease-out), filter 0.2s var(--ease-out);
}
.swap.is-leaving { opacity: 0; filter: blur(4px); }

@media (prefers-reduced-motion: reduce) {
  .swap { transition: opacity 0.15s; }
  .swap.is-leaving { filter: none; }
}
```

```js
function swapText(el, text) {
  el.classList.add("is-leaving");
  setTimeout(() => {
    el.textContent = text;
    el.classList.remove("is-leaving");
  }, 200);
}
```

**Erro comum.** Estados intermediários sem sentido, como `scale(0) rotate(-180deg)`, onde o objeto passa por poses que não existem na interface.

## 5. Follow through & overlapping action (continuidade)

**O que é.** Partes diferentes de um objeto param em tempos diferentes. O cabelo continua se movendo depois que o personagem para.

**Em sites.** Quando um card abre, a imagem chega primeiro e o título e a descrição chegam logo depois. Num modal, o fundo escurece e o conteúdo entra com um pequeno atraso. Isso estabelece hierarquia.

**Em slides.** Num slide com título e gráfico, o título aparece primeiro e o gráfico em seguida, sem que cada barra tenha a própria animação longa.

**Valores de partida.** Atraso de 30 a 50 ms por item, no máximo 6 a 8 itens animados (o resto aparece junto), total até cerca de 300 ms. O conjunto continua cabendo no orçamento de duração do princípio 9.

```html
<li style="--i: 0">...</li>
<li style="--i: 1">...</li>
```

```css
.list > li {
  animation: enter 200ms var(--ease-out) both;
  /* cap: from the 8th item on, everything appears together */
  animation-delay: calc(min(var(--i), 7) * 40ms);
}
@keyframes enter {
  from { opacity: 0; transform: translateY(8px); }
}
```

**Erro comum.** Escalonamento longo (100 ms ou mais por item) ou aplicado a todos os itens de uma lista grande, em que a pessoa espera a lista inteira terminar de entrar para ler.

## 6. Slow in & slow out (acelera e desacelera)

**O que é.** Objetos reais aceleram e desaceleram. Movimento linear parece mecânico.

**Em sites.**

- Entradas e qualquer resposta a uma ação: **ease-out** (começa rápido e desacelera). Parece responsivo, porque o movimento começa na hora.
- Saídas: ease-in ou ease-out mais curto. O elemento sai do caminho e ninguém espera por ele.
- Movimento de algo que já está na tela de um ponto a outro: ease-in-out.
- Linear só para rotação contínua (spinner) e barras de progresso.

**Em slides.** As mesmas curvas. As transições padrão do PowerPoint e do Keynote, como "Fade" e "Push", já usam easing; evite "Bounce", "Spin" e "Swivel".

**Valores de partida (CSS).**

```css
:root {
  --ease-out: cubic-bezier(0.2, 0, 0, 1); /* entering, responding */
  --ease-in: cubic-bezier(0.3, 0, 1, 1); /* leaving */
  --ease-in-out: cubic-bezier(0.65, 0, 0.35, 1); /* moving on screen */
}
```

O CSS tem a função `linear()`, que aproxima curvas de mola (spring) com vários pontos, como `linear(0, 0.55 15%, 0.85 35%, 0.97 60%, 1)`. Ela serve para desacelerações mais naturais, mas evite molas com overshoot (passar do alvo e voltar) em UI: o efeito elástico cansa. Os três tokens acima continuam sendo o padrão.

**Erro comum.** Ease-in em entradas. Um dropdown de 300 ms com ease-in parece mais lento que um de 300 ms com ease-out, porque nos primeiros quadros quase nada acontece.

## 7. Moving in arcs (movimento em arco)

**O que é.** Movimentos naturais seguem arcos, não linhas retas.

**Em sites.** Um item que voa até o carrinho ou a lixeira em curva parece orgânico e mostra a origem e o destino. Em CSS, use `offset-path` ou anime X e Y com curvas de easing diferentes. Mais importante que o arco é a **coerência espacial**: o que entra pela direita sai pela direita, e um toast que entra por baixo é dispensado com gesto para baixo.

**Em slides.** Raro. Útil para mostrar fluxo (um item que se move de uma etapa para outra num diagrama).

**Valores de partida.** Só em movimentos com distância perceptível (mais de cerca de 100 px). Em movimentos curtos, o arco é imperceptível e não vale o código. Na UI do dia a dia, o que importa é a coerência de direção, como num drawer que entra e sai pelo mesmo lado:

```css
.drawer {
  transform: translateX(100%); /* closed: off-screen, right side */
  transition: transform 240ms var(--ease-in); /* leaving, to the right */
}
.drawer.is-open {
  transform: none;
  transition: transform 300ms var(--ease-out); /* entering, from the right */
}
```

Arco de verdade, só em movimento longo (item que voa até o carrinho):

```css
.fly-to-cart {
  offset-path: path("M 0 0 Q 150 -120 300 0");
  animation: fly 400ms var(--ease-in-out) forwards;
}
@keyframes fly { to { offset-distance: 100%; } }
```

**Erro comum.** Elementos que surgem de direções aleatórias, sem relação com o lugar de onde vieram ou para onde vão.

## 8. Secondary action (ação secundária)

**O que é.** Uma ação secundária que reforça a principal sem competir com ela, como o personagem que assobia enquanto anda.

**Em sites.** O check que aparece dentro do botão depois de salvar, o contador que incrementa ao adicionar ao carrinho, o confete depois de concluir um formulário longo (uma vez só).

**Em slides.** Um ícone pequeno ao lado do número principal, um sublinhado que se desenha sob a palavra-chave.

**Valores de partida.** Começa logo depois da ação principal ou se sobrepõe ao final dela, e dura no máximo cerca de 60 a 70% da ação principal (ação de 200 ms, efeito secundário de até 120 a 140 ms). Estados de confirmação, como o check de "copiado", ficam visíveis por cerca de 1,5 a 2 s e voltam ao normal.

```js
copyButton.addEventListener("click", async () => {
  await navigator.clipboard.writeText(code.textContent);
  copyButton.dataset.state = "copied"; // CSS swaps the copy icon for a check
  copyButton.setAttribute("aria-label", "Copied");
  clearTimeout(copyButton.resetTimer);
  copyButton.resetTimer = setTimeout(() => {
    copyButton.dataset.state = "idle";
    copyButton.setAttribute("aria-label", "Copy");
  }, 1800);
});
```

**Erro comum.** A ação secundária ficar maior que a principal (confete toda vez que algo é salvo).

## 9. Snappy timing (tempo curto)

**O que é.** O número de quadros define a velocidade, e a velocidade define a personalidade. Em interfaces, rápido significa responsivo.

**Em sites.** Procure a menor duração que não fique abrupta. Animações longas demais são muito mais comuns que curtas demais. Pequenas diferenças (250 contra 300 ms) já são perceptíveis.

| Elemento                                   | Duração                               |
| ------------------------------------------ | ------------------------------------- |
| Feedback simples (checkbox, toggle, press) | cerca de 100 ms (100 a 160)           |
| Hover, tooltip, popover pequeno            | 125 a 200 ms                          |
| Dropdown, select, menu                     | 150 a 250 ms                          |
| Modal, mudança grande de tela              | 200 a 300 ms                          |
| Movimento grande em telas grandes, drawer  | até 400 ms (500 é o teto)             |
| Saída                                      | cerca de 20% mais curta que a entrada |

Fora de sites de marketing, UI fica abaixo de 300 ms.

**Em slides.** Transições entre slides de 200 a 300 ms. Revelação de itens de 150 a 300 ms. A plateia espera a animação terminar para olhar para quem fala, então cada segundo de animação é um segundo de atenção perdida.

**Erro comum.** Durações de 600 ms a 1,5 s "para ficar suave". Ficam lentas, não suaves.

## 10. Exaggerated feedback (exagero no feedback)

**O que é.** Exagerar um pouco o movimento para que a ação fique clara. Na UI, o exagero está no feedback: o resultado de cada ação precisa ser impossível de não perceber.

**Em sites.** Todo clique tem resposta visível: estado pressionado, carregando, sucesso e erro. Erros com texto que diz o que fazer, perto do campo, e não só com uma borda vermelha (cor sozinha não basta para daltônicos). Um campo inválido pode tremer uma vez (cerca de 300 ms) para chamar atenção.

**Em slides.** Exagero de contraste, não de movimento: o número principal grande, a palavra-chave em cor de destaque.

**Valores de partida.** O feedback aparece em até 100 ms depois da ação. Tremor de erro com deslocamento de 4 a 8 px, uma vez, em cerca de 300 ms.

```css
@keyframes shake {
  0%, 100% { transform: translateX(0); }
  25% { transform: translateX(-6px); }
  75% { transform: translateX(6px); }
}
.field.is-invalid { animation: shake 300ms var(--ease-out) 1; }
@media (prefers-reduced-motion: reduce) {
  .field.is-invalid { animation: none; }
}
```

**Acessibilidade do feedback.** O campo inválido recebe `aria-invalid="true"` e aponta para o texto do erro com `aria-describedby`, para que o leitor de tela leia o erro junto do campo. Mensagens de sucesso vão numa região `role="status"` (equivale a `aria-live="polite"`: é lida sem interromper). Erros que bloqueiam a tarefa usam `role="alert"`, lido na hora. A região precisa existir na página antes de o texto mudar.

```html
<label for="email">Email</label>
<input id="email" type="email" aria-invalid="true" aria-describedby="email-error" />
<p id="email-error">Enter an email like name@example.com.</p>

<div role="status">Changes saved.</div>
<div role="alert">Payment failed. Check the card number.</div>
```

**Erro comum.** Confundir exagero com efeito chamativo. O exagero que distrai irrita; uma boa animação costuma passar despercebida.

## 11. Solid drawing in 3D (volume em 3D)

**O que é.** Desenhar com volume, peso e perspectiva consistentes.

**Em sites.** Uma única fonte de luz para todas as sombras (normalmente de cima, então a sombra cai para baixo). Elevação coerente: o que está mais alto (modal, menu) tem sombra maior. Transformações 3D com `perspective` definida no pai e rotações pequenas. Ícones e ilustrações no mesmo estilo de traço e de perspectiva.

**Em slides.** Mesma fonte de luz e mesmo estilo de sombra em todas as formas. Gráficos 3D distorcem a leitura dos valores e devem ser evitados.

**Valores de partida.**

```css
:root {
  --shadow-1: 0 1px 2px rgb(0 0 0 / 0.12); /* card */
  --shadow-2: 0 4px 12px rgb(0 0 0 / 0.14); /* hover, dropdown */
  --shadow-3: 0 12px 32px rgb(0 0 0 / 0.18); /* modal */
}
```

Se a interface usar 3D: `perspective` de 800 a 1200 px no elemento pai e rotações pequenas, de no máximo cerca de 5 a 10 graus.

```css
.card-stage { perspective: 1000px; }
.card { transition: transform 200ms var(--ease-out); }
.card:hover { transform: rotateY(6deg); }
```

A elevação no modo escuro (superfícies mais claras no lugar de sombras) está na skill `ui-design-principles`.

**Erro comum.** Sombras com direções diferentes na mesma tela, o que faz a interface parecer quebrada.

## 12. Overall appeal (apelo visual)

**O que é.** Personalidade e carisma. Não tem fórmula: vem da consistência dos outros onze princípios e de testar com pessoas.

**Em sites.** Um sistema de movimento único (as mesmas curvas e durações em tokens), coerente com o tom da marca. Um banco é sóbrio; um app para crianças pode ter mais elasticidade.

**Personalidade.** Escolha uma vez o caráter do movimento, de acordo com a marca, e aplique em tudo:

- **Calmo:** durações no alto da faixa, só fade e deslocamentos curtos.
- **Preciso:** durações curtas, ease-out firme, sem overshoot.
- **Lúdico:** pode ter uma leve elasticidade em momentos raros (conclusão, onboarding), nunca em controles usados o tempo todo.

```css
:root {
  /* motion character: precise */
  --duration-fast: 120ms;
  --duration-base: 200ms;
  --duration-slow: 300ms;
  --ease-out: cubic-bezier(0.2, 0, 0, 1);
}
```

**Em slides.** No máximo um ou dois tipos de transição no deck inteiro e o mesmo estilo de revelação em todos os slides.

O apelo visual estático (direção visual, cor, tipografia) está na skill `ui-design-principles`.

**Erro comum.** Cada componente com a própria curva e duração, porque cada pessoa escolheu a sua.

## 13. Fitts's law (lei de Fitts)

**O que é.** O tempo para atingir um alvo depende da distância até ele e do tamanho dele. Alvos grandes e próximos são mais rápidos e geram menos erros.

**Em sites.**

- A ação seguinte fica perto da anterior: o botão de enviar logo abaixo do último campo, não no topo do formulário.
- Ícone mais rótulo forma um alvo maior que só o ícone, e a área inteira deve ser clicável.
- Com mouse, as bordas da tela funcionam como paredes (alvos infinitos em um eixo). No toque isso não vale.
- Não amontoe alvos: deixe pelo menos 8 px entre alvos vizinhos. Pela exceção de espaçamento da WCAG 2.5.8, um alvo menor que 24 px passa se um círculo de 24 px de diâmetro centrado nele não cruzar outro alvo nem o círculo de outro alvo pequeno.
- Ações destrutivas ficam longe das frequentes e com estilo diferente, de preferência com confirmação ou desfazer.

```css
.toolbar { display: flex; gap: 8px; }
.toolbar button { min-inline-size: 24px; min-block-size: 24px; }
.form-actions { display: flex; gap: 8px; }
.form-actions .danger { margin-inline-end: auto; } /* destructive action away from submit */
```

**Em slides.** Os controles de navegação de um deck em HTML (anterior, próximo) precisam ser grandes ou ocupar as laterais da tela. Também é bom aceitar teclado (setas, espaço, Page Up e Page Down, que os passadores de slide usam).

**Erro comum.** Botões pequenos com texto de 11 px, e o botão de excluir colado no de salvar.

## 14. Bigger hit areas (área de clique maior)

**O que é.** A área clicável pode e deve ser maior que o elemento visível.

**Em sites.**

| Referência                   | Tamanho mínimo                                                                  |
| ---------------------------- | ------------------------------------------------------------------------------- |
| WCAG 2.2, 2.5.8 (AA)         | 24 x 24 px CSS, ou espaçamento que garanta um círculo de 24 px sem sobreposição |
| WCAG 2.5.5 (AAA)             | 44 x 44 px CSS                                                                  |
| Apple HIG                    | 44 x 44 pt                                                                      |
| Material Design              | 48 x 48 dp                                                                      |
| Nielsen Norman Group (toque) | cerca de 1 cm                                                                   |

Use 44 px como padrão para controles importantes e nunca menos de 24 px. Aumente a área com `padding` ou com um pseudo-elemento, sem mudar o tamanho do ícone:

```css
.icon-button {
  position: relative;
  inline-size: 24px;
  block-size: 24px;
}
.icon-button::after {
  content: "";
  position: absolute;
  inset: -10px; /* 24 + 2 * 10 = 44px hit area */
}
```

Uma área estendida invisível ainda faz a pessoa mirar na borda visível. Quando der, deixe a área perceptível (fundo no hover, padding visível).

**Erro comum.** Ícones de 16 a 18 px clicáveis só no glifo.

## 15. Hick's law (lei de Hick)

**O que é.** O tempo de decisão cresce com o número e a complexidade das opções (Hick e Hyman, 1952).

**Em sites.** Reduza as opções quando o tempo de resposta importa. Destaque uma opção recomendada, divida tarefas complexas em etapas e use revelação progressiva (mostrar o avançado só quando pedido). Uma tabela de planos funciona melhor com três ou quatro opções e uma marcada como recomendada.

**Em slides.** Uma pergunta ou decisão por slide. Opções comparadas lado a lado, com a recomendada em destaque.

**Limite.** Não simplifique até perder o sentido. Para listas que a pessoa já conhece e ordena (países, nomes), o tempo cresce pouco, e busca ou ordenação ajudam mais que cortar itens.

**Erro comum.** Esconder opções importantes para "limpar" a tela, o que troca tempo de decisão por tempo de procura.

## 16. Miller's law (lei de Miller)

**O que é.** A memória de trabalho guarda poucos itens por vez. Miller (1956) falou em 7 mais ou menos 2; pesquisas posteriores (Cowan, 2001) indicam cerca de 4 blocos (chunks).

**Em sites.** Agrupe (chunking): códigos e números longos em grupos de 3 ou 4 caracteres, passos em lista numerada, formulários longos em seções com título. Não use "7" como limite arbitrário de itens de menu: menus são reconhecimento, não memorização.

**Em slides.** Três a cinco itens por slide. Mais que isso vira dois slides ou um agrupamento com subtítulos.

**Erro comum.** Parágrafo único com dez instruções em sequência, ou um código de 16 caracteres sem separação.

## 17. Doherty threshold (limite de Doherty)

**O que é.** A produtividade dispara quando sistema e pessoa interagem num ritmo (abaixo de 400 ms) em que nenhum espera pelo outro (Doherty e Thadani, IBM, 1982).

**Limites de tempo de resposta (Nielsen):** até 0,1 s parece instantâneo; até 1 s mantém o fluxo de pensamento; acima de 10 s a atenção se perde.

**Em sites.**

- Feedback de que a ação foi recebida em até 100 ms (estado pressionado, botão desabilitado com "Enviando...").
- Se a resposta passar de cerca de 400 ms, mostre progresso: spinner para esperas curtas, skeleton para conteúdo que está carregando e barra de progresso com tempo estimado para esperas longas.
- Não mostre o spinner antes de cerca de 300 ms (resposta rápida não pisca na tela) e, se ele aparecer, mantenha-o por pelo menos cerca de 500 ms.
- Durante a requisição, o botão fica desabilitado e com `aria-busy="true"`.
- UI otimista: mostre o resultado na hora e reverta se o servidor falhar.
- Animações rápidas ajudam a percepção de desempenho; animações lentas fazem tudo parecer lento.

```js
async function submit(button, request) {
  button.disabled = true;
  button.setAttribute("aria-busy", "true");
  let shownAt = 0;
  const timer = setTimeout(() => { button.classList.add("is-loading"); shownAt = Date.now(); }, 300);
  try {
    return await request();
  } finally {
    clearTimeout(timer);
    if (shownAt) await new Promise((r) => setTimeout(r, 500 - (Date.now() - shownAt)));
    button.classList.remove("is-loading");
    button.disabled = false;
    button.removeAttribute("aria-busy");
  }
}
```

```js
// Optimistic UI: update now, revert on error
async function toggleLike(post) {
  const previous = post.liked;
  post.liked = !previous;
  render(post);
  try {
    await api.setLike(post.id, post.liked);
  } catch {
    post.liked = previous;
    render(post);
    showError("Could not save your like. Try again.");
  }
}
```

**Em slides.** A fala não espera a animação. Se uma revelação demora mais que cerca de 400 ms, quem apresenta fica parado esperando.

**Erro comum.** Botão de enviar que não muda nada por 2 segundos, fazendo a pessoa clicar de novo.

## 18. Postel's law (lei de Postel)

**O que é.** "Seja liberal no que aceita e conservador no que envia" (Jon Postel, TCP). Também chamado de princípio da robustez.

**Em sites.** Aceite as variações que as pessoas digitam e normalize: telefone com ou sem parênteses, espaços e hífens; CEP com ou sem hífen; datas com seletor nativo ou parse tolerante; e-mail com espaços nas pontas. Valide depois de normalizar, mostre o valor interpretado e, quando não der para entender, diga exatamente o formato esperado. Use `type`, `inputmode` e `autocomplete` corretos para ajudar o teclado e o preenchimento automático.

```js
const digitsOnly = (value) => value.replace(/\D/g, "");
const phone = digitsOnly(input.value); // "(81) 99999-0000" -> "81999990000"
```

| Campo      | `type`  | `inputmode`    | `autocomplete`                                                            |
| ---------- | ------- | -------------- | ------------------------------------------------------------------------- |
| E-mail     | `email` | (já implícito) | `email`                                                                   |
| Telefone   | `tel`   | (já implícito) | `tel`                                                                     |
| CEP        | `text`  | `numeric`      | `postal-code`                                                             |
| CPF        | `text`  | `numeric`      | sem token padrão (omita)                                                  |
| Cartão     | `text`  | `numeric`      | `cc-number` (e `cc-name`, `cc-exp`, `cc-csc`)                             |
| Código OTP | `text`  | `numeric`      | `one-time-code`                                                           |
| Nome       | `text`  | -              | `name` (ou `given-name` e `family-name`)                                  |
| Endereço   | `text`  | -              | `street-address` (ou `address-line1`, `address-level2`, `address-level1`) |

Não use `type="number"` em CEP, CPF, cartão ou código: ele descarta zeros à esquerda e mostra setas de incremento.

**Em slides.** Aceite os comandos que os passadores enviam (setas, espaço, Page Up e Page Down, clique) e funcione bem em telas de tamanhos diferentes.

**Erro comum.** `pattern="\d{11}"` com mensagem "somente números", rejeitando o que a pessoa digitou de forma perfeitamente compreensível.

## 19. Jakob's law (lei de Jakob)

**O que é.** As pessoas passam a maior parte do tempo em outros sites e esperam que o seu funcione como eles (Jakob Nielsen).

**Em sites.** Siga as convenções: logo no canto superior esquerdo levando para a página inicial, busca visível no topo, carrinho e conta no canto superior direito, links com aparência de link, X para fechar no canto superior direito do modal, Esc fecha modais e menus. Em redesenhos, mude aos poucos e, se possível, deixe a pessoa voltar à versão antiga por um tempo.

**Em slides.** Convenções de apresentação: título no topo, numeração no canto, setas e espaço avançam, Esc sai da tela cheia.

**Erro comum.** Inventar navegação "criativa" (carrinho à esquerda, busca escondida no menu hambúrguer no desktop).

## 20. Frequency of use (frequência de uso)

**O que é.** Quanto mais vezes alguém vê uma animação, menos ela deve animar. O encanto some com a repetição e a demora fica.

**Como decidir.**

| Frequência                                           | Exemplo                                                            | Animação                                |
| ---------------------------------------------------- | ------------------------------------------------------------------ | --------------------------------------- |
| Centenas de vezes por dia, ou disparada pelo teclado | Paleta de comandos, atalhos, navegação por setas, itens de toolbar | Nenhuma (instantânea)                   |
| Dezenas de vezes por dia                             | Hover, menus, abas, dropdowns                                      | Mínima, 100 a 200 ms, ou nenhuma        |
| Ocasional                                            | Modais, toasts, popovers                                           | Curta, 150 a 250 ms, ease-out           |
| Rara ou única                                        | Onboarding, conclusão de cadastro, marketing                       | Pode ter personalidade e ser mais longa |

**Regra para teclado.** Ações disparadas pelo teclado nunca são animadas: o destaque numa lista acompanha a seta na hora.

**Em slides.** O deck é visto uma vez, mas cada revelação se repete dezenas de vezes na mesma apresentação. Uma animação que diverte no primeiro slide cansa no décimo.

**Erro comum.** Animar com bounce a paleta de comandos que a pessoa abre o dia inteiro.

## 21. Origem do toque

**O que é.** O que aparece deve crescer a partir de onde foi chamado. Um menu que nasce do botão mostra a relação de causa e efeito; um menu que cresce do próprio centro parece surgir do nada.

**Em sites.** Ajuste `transform-origin` para o lado do gatilho: um dropdown abaixo de um botão alinhado à esquerda cresce de `top left`; um menu de contexto cresce do ponto do clique. Bibliotecas de posicionamento expõem a origem calculada (Radix: `--radix-popover-content-transform-origin`; Floating UI: o lado em `placement`). Modais centralizados são exceção: crescem do centro, com escala de 0.95 a 1.

```css
.dropdown {
  transform-origin: var(--radix-dropdown-menu-content-transform-origin, top left);
  transition: transform 150ms var(--ease-out), opacity 150ms var(--ease-out);
}
.dropdown[data-state="closed"] { transform: scale(0.95); opacity: 0; }
```

**Em slides.** Um detalhe ampliado (zoom num trecho de gráfico) cresce a partir do ponto que ele detalha.

**Erro comum.** Popover com `transform-origin: center` (o padrão), que parece flutuar sem vínculo com o botão.

## 22. Efeito elástico

**O que é.** No limite de algo arrastável (fim da lista, bottom sheet, carrossel), o elemento resiste em vez de parar seco, e volta ao soltar. Mostra que existe um limite sem parecer travado.

**Em sites.** O scroll nativo do iOS e do macOS já faz isso; não o desative com `overscroll-behavior: none` sem motivo (use `contain` só para impedir que o scroll vaze para a página). Em componentes arrastáveis próprios, faça o elemento andar uma fração do dedo além do limite (ex.: `distância * 0.3`, ou uma curva que diminui com a distância) e voltar com ease-out em 200 a 300 ms.

```js
// além do limite, o elemento anda cada vez menos que o dedo
const rubberBand = (overshoot, max = 120) => max * (1 - 1 / (overshoot / max + 1));
```

**Em slides.** Não se aplica, exceto em decks HTML com navegação por swipe.

**Erro comum.** Bounce elástico em clique de botão ou em abertura de modal. O efeito é para gestos de arrastar no limite, não para animação de entrada.

## 23. Movimento interrompível

**O que é.** A pessoa pode mudar de ideia no meio da animação: clicar de novo, fechar o que está abrindo, arrastar de volta. A interface responde na hora, a partir do ponto em que está, sem esperar terminar.

**Em sites.** Use `transition` para estados que vão e voltam (abrir e fechar, expandir e recolher): a transição reverte do ponto atual. `@keyframes` reiniciam do zero e devem ficar para entradas únicas. Nunca bloqueie cliques com `pointer-events: none` ou flags de "animando" durante a animação. Em JS, a Web Animations API (`animation.reverse()`) e bibliotecas com física (Motion, React Spring) já são interrompíveis.

**Em slides.** Avançar durante uma revelação mostra o estado final na hora, sem esperar.

**Erro comum.** Accordion que ignora o segundo clique enquanto abre, ou menu que termina de abrir antes de fechar.

## 24. Tesler's law (lei de Tesler)

**O que é.** Toda tarefa tem uma complexidade que não pode ser eliminada, só deslocada. A pergunta é quem fica com ela: a pessoa ou o sistema (Larry Tesler, conservação da complexidade).

**Em sites.** O sistema absorve o que puder: endereço preenchido pelo CEP, bandeira do cartão detectada pelos dígitos, fuso e idioma do navegador, valores padrão sensatos, configuração avançada opcional e depois do primeiro uso.

**Em slides.** Quem apresenta faz a síntese: o slide traz a conclusão, não a planilha para a plateia interpretar.

**Limite.** Simplificar demais esconde controle de quem precisa. Ofereça o avançado como opção, não remova.

**Erro comum.** Formulário que pede cidade e estado depois do CEP.

## 25. Peak-end rule (regra do pico e fim)

**O que é.** As pessoas julgam uma experiência pelo momento mais intenso (o pico) e pelo final, não pela média (Kahneman e colegas, 1993).

**Em sites.** Identifique o pico (o momento em que a pessoa recebe valor) e o fim (conclusão de compra, envio, cadastro) e capriche neles: confirmação clara, resumo do que aconteceu, próximo passo, um detalhe de celebração rara (veja frequência de uso). Erros no fim do fluxo são os mais caros: mensagem humana e saída clara.

**Em slides.** O último slide é o que fica: conclusão e pedido, não "Obrigado" ou "Perguntas?". O pico é o dado ou a demonstração mais forte.

**Erro comum.** Fluxo de compra caprichado que termina numa página genérica "Pedido recebido" sem número, prazo nem próximo passo.

## 26. Serial position (posição serial)

**O que é.** Lembramos melhor os primeiros e os últimos itens de uma sequência (efeitos de primazia e recência, Ebbinghaus).

**Em sites.** Os itens mais importantes vão no início e no fim da navegação (por isso a home fica à esquerda e a conta ou o carrinho à direita). Em listas longas de benefícios, o mais forte primeiro e o segundo mais forte por último.

**Em slides.** Abertura e fechamento carregam a mensagem principal; o meio traz a evidência. Repita a conclusão no fim.

**Erro comum.** Esconder a ação mais usada no meio de um menu de oito itens.

## 27. Goal gradient (gradiente de meta)

**O que é.** A motivação aumenta conforme a meta fica mais próxima (Clark Hull, 1932; Kivetz e colegas, 2006, com cartões de fidelidade).

**Em sites.** Mostre o progresso em fluxos de várias etapas ("Etapa 2 de 4", barra de progresso). Conte o que já foi feito: um cadastro iniciado pode começar com a primeira etapa marcada. Deixe as etapas finais curtas. Em perfis e onboarding, "Perfil 80% completo" com o item que falta.

**Em slides.** Uma agenda discreta ou numeração ("3 de 5") em apresentações longas mostra quanto falta.

**Limite.** Progresso falso (barra que avança sem relação com o trabalho real) quebra a confiança.

**Erro comum.** Checkout de cinco etapas sem nenhuma indicação de quantas faltam.

## 28. Pareto principle (princípio de Pareto)

**O que é.** Em muitos sistemas, cerca de 80% dos efeitos vêm de 20% das causas. Em interfaces: poucas funcionalidades concentram quase todo o uso.

**Em sites.** Use dados (analytics, pesquisa) para descobrir as ações mais usadas e dê a elas destaque e acesso em um clique. O resto vai para menus, "Mais" ou configurações. Priorize correções e melhorias pelos fluxos que mais pessoas usam.

**Em slides.** Os poucos pontos que sustentam a conclusão ganham slide próprio; o resto vai para o apêndice.

**Erro comum.** Toolbar com vinte botões do mesmo tamanho, metade deles usados uma vez por mês.

## 29. Occam's razor (navalha de Occam)

**O que é.** Entre soluções que resolvem igualmente bem, a mais simples é a melhor. Cada elemento a mais precisa se justificar.

**Em sites.** Para cada elemento, campo ou etapa, pergunte: se sair, a pessoa perde algo? Se não, ele é candidato a sair. Remover texto ou funcionalidade é decisão de produto (vira proposta no relatório); remover decoração duplicada pode ser aplicado.

**Em slides.** Tudo que não sustenta o título do slide sai: logos repetidos, rodapés carregados, ícones decorativos.

**Erro comum.** Somar uma explicação, um tooltip e um modal de ajuda para um campo que ficaria claro com um rótulo melhor.

## Acessibilidade e desempenho (valem para todos)

- **Movimento reduzido.** Respeite `prefers-reduced-motion: reduce` (técnica C39 do W3C; a WCAG 2.3.3 é AAA). Troque deslocamentos, zoom e parallax por fade curto ou nenhuma animação. Não desligue indicadores funcionais (spinner, barra de progresso): reduza-os.
- **Nada pisca** mais de três vezes por segundo (WCAG 2.3.1).
- **Movimento automático** que dura mais de 5 segundos (carrossel, vídeo de fundo) precisa de pausa (WCAG 2.2.2).
- **Desempenho.** Anime só `transform` e `opacity`, que o navegador compõe sem refazer layout. Evite animar `top`, `left`, `width`, `height`, `margin` e `transition: all`. Use `will-change` com moderação.

```css
@media (prefers-reduced-motion: reduce) {
  *,
  *::before,
  *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
    scroll-behavior: auto !important;
  }
}
```

## Fontes

- Nielsen Norman Group: [Executing UX Animations: Duration and Motion Characteristics](https://www.nngroup.com/articles/animation-duration/), [Fitts's Law and Its Applications in UX](https://www.nngroup.com/articles/fitts-law/), [Response Times: The 3 Important Limits](https://www.nngroup.com/articles/response-times-3-important-limits/)
- Laws of UX (Jon Yablonski): [Doherty Threshold](https://lawsofux.com/doherty-threshold/), [Hick's Law](https://lawsofux.com/hicks-law/), [Miller's Law](https://lawsofux.com/millers-law/), [Postel's Law](https://lawsofux.com/postels-law/), [Jakob's Law](https://lawsofux.com/jakobs-law/)
- W3C: [Understanding SC 2.5.8 Target Size (Minimum)](https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html), [Understanding SC 2.3.3 Animation from Interactions](https://www.w3.org/WAI/WCAG21/Understanding/animation-from-interactions), [Técnica C39: prefers-reduced-motion](https://www.w3.org/WAI/WCAG22/Techniques/css/C39)
- Interaction Design Foundation: [UI Animation: How to Apply Disney's 12 Principles of Animation to UI Design](https://ixdf.org/literature/article/ui-animation-how-to-apply-disney-s-12-principles-of-animation-to-ui-design)
- Emil Kowalski: [You Don't Need Animations](https://emilkowal.ski/ui/you-dont-need-animations)
- web.dev: [How to create high-performance CSS animations](https://web.dev/articles/animations-guide), [Animations and performance](https://web.dev/articles/animations-and-performance)
- Cowan, N. (2001). [The magical number 4 in short-term memory](https://pmc.ncbi.nlm.nih.gov/articles/PMC2864034/)
- MDN: [prefers-reduced-motion](https://developer.mozilla.org/en-US/docs/Web/CSS/@media/prefers-reduced-motion), [View Transition API](https://developer.mozilla.org/en-US/docs/Web/API/View_Transition_API), [linear() easing function](https://developer.mozilla.org/en-US/docs/Web/CSS/easing-function/linear), [offset-path](https://developer.mozilla.org/en-US/docs/Web/CSS/offset-path), [aria-live](https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Attributes/aria-live), [HTML autocomplete](https://developer.mozilla.org/en-US/docs/Web/HTML/Attributes/autocomplete)
- Paul Lewis: [FLIP Your Animations](https://aerotwist.com/blog/flip-your-animations/)
- Laws of UX (Jon Yablonski): [Tesler's Law](https://lawsofux.com/teslers-law/), [Peak-End Rule](https://lawsofux.com/peak-end-rule/), [Serial Position Effect](https://lawsofux.com/serial-position-effect/), [Goal-Gradient Effect](https://lawsofux.com/goal-gradient-effect/), [Pareto Principle](https://lawsofux.com/pareto-principle/), [Occam's Razor](https://lawsofux.com/occams-razor/)
- Nielsen Norman Group: [The Peak-End Rule](https://www.nngroup.com/articles/peak-end-rule/), [Serial Position Effect](https://www.nngroup.com/articles/serial-position-effect/)
- Kivetz, Urminsky e Zheng (2006). [The Goal-Gradient Hypothesis Resurrected](https://doi.org/10.1509/jmkr.43.1.39)
- Radix UI: [Popover, transform origin](https://www.radix-ui.com/primitives/docs/components/popover) ; MDN: [transform-origin](https://developer.mozilla.org/en-US/docs/Web/CSS/transform-origin), [overscroll-behavior](https://developer.mozilla.org/en-US/docs/Web/CSS/overscroll-behavior), [Web Animations API](https://developer.mozilla.org/en-US/docs/Web/API/Web_Animations_API)
