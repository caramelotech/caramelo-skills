# Sinais de interface genérica

Checklist da auditoria rápida (Passo 1 da skill `ui-design-principles`). Cada sinal sozinho pode ser uma escolha legítima; o problema é quando aparecem juntos e sem motivo, o que indica ausência de decisões. Sobre a origem: estes sinais vêm de escritos de designers e da skill unslop, não de pesquisa formal (a NN/g só trata de um deles, o glassmorphism). Use como heurística, sempre perguntando "isso veio de uma decisão sobre este produto?".

Para cada sinal encontrado, registre onde aparece e o que foi feito.

## Cor e efeitos

| Sinal                                                        | Como aparece no código                                          | Troca por                                                       |
| ------------------------------------------------------------ | --------------------------------------------------------------- | --------------------------------------------------------------- |
| Degradê roxo-azul ou índigo-violeta                          | `from-purple-500 to-blue-500`, `#667eea` para `#764ba2`          | Cor vinda do mundo do produto; fundo neutro                     |
| Texto com degradê                                            | `bg-clip-text text-transparent`                                  | Texto sólido; destaque por tamanho ou peso                      |
| Glow, sombra colorida, borda neon                            | `shadow-[0_0_40px_rgba(139,92,246,.5)]`, `ring-purple-500/50`    | Sombra neutra curta ou nenhuma; hairline translúcida            |
| Blobs, orbes, washes radiais no fundo                        | `blur-3xl` em `div` absoluto, `radial-gradient` decorativo       | Fundo neutro; riqueza num momento de conteúdo                   |
| Vidro em tudo                                                | `backdrop-blur` espalhado                                        | Superfícies sólidas; vidro só se houver conteúdo real atrás     |
| Vários tons de lavanda ou cinza azulado no texto             | cinco cores de texto diferentes                                  | Três papéis de texto                                            |
| Tudo destacado                                               | cor de acento em ícones, bordas, fundos e botões                 | Acento só no que importa                                        |
| Gráfico arco-íris                                            | uma cor por série sem necessidade                                | Neutros mais um acento na série principal                       |

## Tipografia e texto

| Sinal                                              | Como aparece                                           | Troca por                                                      |
| -------------------------------------------------- | ------------------------------------------------------ | -------------------------------------------------------------- |
| Fonte padrão sem decisão                           | Inter ou fonte de sistema em tudo, sem outras escolhas | Família escolhida pelo caráter, com escala definida            |
| Títulos pesadíssimos                               | `font-extrabold`, `font-black`                         | Peso 500 a 600 e tamanho para a hierarquia                     |
| Rótulos em caixa alta com tracking largo em todo lugar | `uppercase tracking-widest`                        | Sentence case; caixa alta só em rótulo curto e raro            |
| Tracking negativo em texto pequeno                 | `tracking-tight` no corpo                              | Tracking 0 abaixo de ~20 px                                    |
| Formatos de número misturados                      | `1.2k`, `1,200`, `1200` na mesma tela                  | Um formato só, `tabular-nums`                                  |
| Saudação e exclamação                              | "Bem-vindo de volta! 👋", "Tudo pronto!!"              | Nome da página ou do período                                   |
| Copy genérica                                      | "Desbloqueie seu potencial", "Eleve sua produtividade" | O que o produto faz e para quem, com fatos da página           |
| Placeholder vago                                   | "Pesquise qualquer coisa..."                           | O que pode ser buscado: "Buscar pedidos por número ou cliente" |
| Dados falsos óbvios                                | `R$ 123.456`, "Lorem ipsum", "John Doe"                | Dados de exemplo plausíveis e marcados                        |
| Prova social sem fonte                             | "Usado por 10.000+ empresas"                           | Confirmar com a pessoa ou remover                              |

## Ícones e selos

| Sinal                                 | Como aparece                           | Troca por                                     |
| ------------------------------------- | -------------------------------------- | --------------------------------------------- |
| Emoji como ícone                      | 🚀 ⚡ 🎯 em cards e títulos             | Ícone de linha de um único conjunto           |
| ✨ para tudo que é IA                  | "✨ Gerar com IA"                       | Verbo claro: "Gerar resumo"                   |
| Selos "Novo ✨", "PRO", "Beta" em excesso | pílulas brilhantes ao lado de itens | Só onde há informação real, em estilo discreto |
| Logo em quadrado com degradê          | tile colorido com inicial              | Nome na fonte principal ou o logo real        |

## Layout e componentes

| Sinal                                         | Como aparece                                          | Troca por                                                |
| --------------------------------------------- | ----------------------------------------------------- | -------------------------------------------------------- |
| Hero empilhado e centralizado                 | selo, título, subtítulo, dois botões, tudo `text-center` | Composição assimétrica ou cena com o produto            |
| Selo "Introducing" acima do título            | pílula com ✨ antes do `h1`                            | Remover                                                  |
| Três ou mais botões no hero                   | primário, secundário, "Assistir demo", "Saiba mais"   | 1 primário mais 1 secundário                             |
| Três cards iguais com ícone, título e frase   | `grid-cols-3` repetido em várias seções               | Conteúdo real com larguras e formatos variados           |
| Tudo em pílula                                | `rounded-full` em botões, inputs, cards               | Raio por tipo de elemento                                |
| Espaçamento arbitrário                        | `mt-[13px]`, `gap-[18px]`                              | Escala de 4/8                                            |
| Sparkline em todo card de métrica             | mini gráfico em cada KPI                              | Número, rótulo e variação; um gráfico principal          |
| Seções com o mesmo ritmo e nenhum ponto focal | blocos de altura e espaçamento iguais                 | Um momento de riqueza; o resto quieto                    |

## Movimento

| Sinal                                         | Como aparece                        | Troca por                                     |
| --------------------------------------------- | ----------------------------------- | --------------------------------------------- |
| Pulso em coisas que não estão ao vivo         | `animate-pulse` em badges e botões  | Estático; pulso só para "ao vivo" real        |
| Escala no hover de cards                      | `hover:scale-105`                   | Mudança de superfície ou borda                |
| `transition-all` e springs elásticos          | `transition-all duration-500`       | Ver `ux-motion-principles`                    |

## A aparência de template

Sem nenhum dos sinais acima, uma tela ainda pode parecer template: cinza com a fonte padrão, a cor da marca num único botão e nenhuma decisão de direção. Não é feia, mas serve para qualquer produto. A correção é o Passo 2 (direção) e o teste do template.

## Fontes

- Damir Sokolovsky, skill unslop, `signs.md` (CC BY 4.0): https://github.com/heydamir/unslop
- NN/g, Glassmorphism: https://www.nngroup.com/articles/glassmorphism/
- Escritos de designers sobre a "cara de IA" (heurísticos, não pesquisa): https://dev.to/alanwest/why-every-ai-built-website-looks-the-same-blame-tailwinds-indigo-500-3h2p ; https://www.saasui.design/blog/saas-ui-looks-ai-generated ; https://builtin.com/articles/ai-design-slop-era
