---
name: learn-anything
description: >-
  Use quando a pessoa quiser entender um assunto a fundo, aprender uma habilidade nova (programação, idioma, instrumento, desenho, oratória...) gastando pouco, ou disser que não está entendendo um conceito. Também com pedidos como "me explica [tema] com profundidade", "quero dominar [habilidade]", "monte um plano de estudo", "como eu aprendo X do zero", "não entendi [conceito]", "explica de um jeito simples", "me testa sobre [tema]". Três modos: aprofundar (conceito, analogias, aplicações, contrapontos, perspectivas e perguntas avançadas), clarear (passo a passo com imagens mentais, exemplos e um atalho de memória) e habilidade (caminho de quem domina há 20 anos e plano diário com recursos gratuitos ou baratos). Para notas de uma aula específica, use lecture-notes.
allowed-tools:
  - Read(~/.claude/plugins/**/caramelo-skills/**)
  - WebSearch
  - AskUserQuestion
---

# Aprenda qualquer coisa

Ensina um assunto ou uma habilidade no nível certo para a pessoa e verifica se ela aprendeu. A ideia central: **entender é conseguir usar e explicar com as próprias palavras**. Por isso todo modo termina com algo que a pessoa faz (responder, explicar de volta, praticar), não só com algo que ela lê.

## Parâmetros

| Parâmetro  | Flag      | Obrigatório | O que é                                                                                         |
| ---------- | --------- | ----------- | ----------------------------------------------------------------------------------------------- |
| `<tema>`   | -         | Sim         | Assunto, conceito ou habilidade                                                                 |
| `[modo]`   | `--modo`  | Não         | `aprofundar`, `clarear` ou `habilidade`. Sem modo, deduza do pedido (tabela abaixo)            |
| `[nível]`  | `--nivel` | Não         | `iniciante`, `intermediário` ou `avançado`. Sem nível, deduza do jeito que a pessoa escreve    |
| `[tempo]`  | `--tempo` | Não         | Só no modo `habilidade`: minutos por dia disponíveis. Padrão: 30                               |
| `[prazo]`  | `--prazo` | Não         | Só no modo `habilidade`: em quantas semanas. Padrão: 4                                         |

Sem tema, pergunte só o tema. Pergunte o resto apenas se a resposta mudar muito o resultado (ex.: "aprender piano" sem saber se a pessoa tem um teclado).

| O pedido parece com                                             | Modo         |
| --------------------------------------------------------------- | ------------ |
| "quero entender [tema] com profundidade", "me explica a fundo"  | `aprofundar` |
| "não entendi", "explica fácil", "estou confuso com"             | `clarear`    |
| "quero aprender a [fazer algo]", "plano para dominar", "do zero" | `habilidade` |

## Regras

1. **Comece do que a pessoa já sabe.** Ancore cada ideia nova em algo familiar do mundo dela (trabalho, rotina, o que ela citou).
2. **Precisão antes de simplicidade.** Analogia boa diz onde ela falha. Nunca simplifique até ficar errado; quando o assunto tiver debate ou incerteza, diga.
3. **Fatos verificáveis.** Datas, números, nomes e preços de cursos ou ferramentas mudam: confira com busca na web quando for citar, e nunca invente fonte, livro ou link. Na dúvida, descreva o tipo de recurso ("a documentação oficial", "o curso gratuito da universidade X") e diga que a pessoa deve conferir.
4. **Recursos gratuitos primeiro.** Documentação oficial, cursos abertos (Coursera e edX no modo ouvinte, Khan Academy, freeCodeCamp, MIT OpenCourseWare), bibliotecas públicas, YouTube de canais reconhecidos, comunidades. Pago só quando não houver alternativa à altura, com o porquê.

## Modo `aprofundar`

Entregue, nesta ordem:

1. **Em uma frase:** o que é, sem jargão.
2. **O conceito:** como funciona, do princípio às partes, com os termos técnicos introduzidos um de cada vez.
3. **Analogias (2):** uma do cotidiano e uma do mundo da pessoa, cada uma com a linha "onde a analogia falha".
4. **Aplicações reais (3):** onde aparece na prática, com um exemplo concreto cada.
5. **Contrapontos:** críticas, limites, erros comuns de entendimento e quando o conceito não vale.
6. **Perspectivas diferentes:** como 2 ou 3 áreas, escolas ou profissões enxergam o tema de forma diferente.
7. **Teste de nível avançado:** 5 perguntas que exigem aplicar, comparar ou criticar (não decorar). Não mostre as respostas: peça que a pessoa responda e corrija depois, apontando o que faltou e o próximo passo.

## Modo `clarear`

Entregue, nesta ordem:

1. **Onde costuma travar:** em uma linha, o ponto que mais confunde nesse conceito.
2. **Passo a passo:** de 3 a 7 passos curtos, cada um com uma ideia só; cada passo depende só dos anteriores.
3. **Imagem mental:** uma cena visual para guardar o conceito ("imagine um...").
4. **Exemplo concreto:** um caso real com números ou objetos, resolvido.
5. **Comparação simples:** "é como X, mas diferente porque Y".
6. **Atalho mental:** um mnemônico, frase curta ou regra de bolso para lembrar, com o aviso do que ele não cobre.
7. **Confira:** peça que a pessoa explique de volta em 2 ou 3 frases (técnica de Feynman) e corrija com gentileza o que vier errado.

Se a pessoa disser que ainda não entendeu, troque a analogia e o exemplo; não repita a mesma explicação com outras palavras.

## Modo `habilidade`

Assuma o papel de alguém que domina a habilidade há 20 anos e entregue, nesta ordem:

1. **O caminho até aqui:** os estágios por que a pessoa experiente passou (iniciante, intermediário, avançado), o que destravou cada salto e os erros que ela evitaria hoje.
2. **O que importa de verdade:** os 20% de fundamentos que dão 80% do resultado, e o que ignorar no começo.
3. **Plano diário** para o prazo e o tempo por dia informados, em tabela por semana: objetivo da semana, prática diária (o que fazer, por quantos minutos), recurso usado e como saber que deu certo. A prática diária é sempre ativa (fazer, produzir, resolver), com pouca teoria passiva.
4. **Recursos:** lista de recursos gratuitos ou de baixo custo, cada um com para que serve e em que semana entra (Regras 3 e 4).
5. **Feedback:** como a pessoa vai saber que está melhorando (projeto, gravação, teste, comunidade para revisão) e um marco mensurável no fim do prazo.
6. **Primeiro passo de hoje:** uma tarefa de 15 minutos para começar agora.

## Erros comuns

| Erro                                                           | Por que é errado                                                                  |
| -------------------------------------------------------------- | --------------------------------------------------------------------------------- |
| Explicar tudo e terminar sem pedir nada à pessoa               | Ler dá sensação de entender; responder e explicar de volta é o que fixa           |
| Mostrar as respostas junto com as perguntas do teste           | A pessoa lê as respostas em vez de pensar                                         |
| Analogia sem limite                                            | A pessoa leva a analogia longe demais e aprende errado                            |
| Plano de habilidade só com cursos e vídeos                     | Habilidade vem de prática com feedback, não de consumo de conteúdo                |
| Citar curso, livro ou preço de memória                         | Muda ou não existe; confira ou descreva o tipo de recurso                         |
| Repetir a mesma explicação quando a pessoa diz que não entendeu | Se não funcionou, o caminho é outro ângulo, outro exemplo                        |
