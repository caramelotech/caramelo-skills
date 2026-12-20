# Os 31 itens de performance web

Referência da skill `web-performance`. Cada item traz o porquê, como encontrar no código, a correção com exemplo e as armadilhas. Os valores são pontos de partida: meça no seu caso.

## Percepção

### 1. Skeleton de carregamento

**Por quê.** Uma tela que já mostra a forma do conteúdo parece mais rápida que um spinner, e reservar o espaço evita que o layout pule (CLS).

**Encontrar.** `if (loading) return <Spinner />` cobrindo a página; `isLoading` sem placeholder; containers sem altura mínima que crescem quando os dados chegam.

**Corrigir.** Skeleton com as mesmas dimensões do conteúdo final, por bloco (não a página inteira). Mostrar só depois de cerca de 300 ms de espera para não piscar em respostas rápidas. Em Next.js App Router, `loading.tsx` e `<Suspense fallback>` por seção.

```tsx
<Suspense fallback={<OrderListSkeleton rows={5} />}>
  <OrderList />
</Suspense>
```

**Armadilha.** Skeleton com tamanho diferente do conteúdo real troca um pulo por outro. Animação de brilho deve respeitar `prefers-reduced-motion`.

### 2. Lazy load de imagens fora da tela

**Por quê.** Imagens abaixo da dobra competem por banda com o que a pessoa vê primeiro.

**Encontrar.** `<img` sem `loading`; carrosséis e galerias carregando tudo; a imagem do hero com `loading="lazy"` (piora o LCP).

**Corrigir.**

```html
<!-- imagem principal (LCP): sem lazy, com prioridade -->
<img src="/hero.avif" width="1200" height="630" fetchpriority="high" alt="..." />
<!-- abaixo da dobra -->
<img src="/card.avif" width="400" height="300" loading="lazy" decoding="async" alt="..." />
```

`iframe` (vídeos, mapas) também aceita `loading="lazy"`. `width` e `height` sempre, ou `aspect-ratio` no CSS.

### 3. Debounce na busca e no autocompletar

**Por quê.** Uma requisição por tecla sobrecarrega a API e faz respostas chegarem fora de ordem.

**Encontrar.** `onChange` que chama `fetch` direto; `useEffect([query])` sem atraso nem cancelamento.

**Corrigir.** Debounce de 200 a 300 ms, mínimo de 2 a 3 caracteres e cancelamento da requisição anterior.

```ts
useEffect(() => {
  if (query.length < 2) return;
  const controller = new AbortController();
  const timer = setTimeout(() => {
    fetch(`/api/search?q=${encodeURIComponent(query)}`, { signal: controller.signal })
      .then((r) => r.json())
      .then(setResults)
      .catch((e) => { if (e.name !== "AbortError") setError(e); });
  }, 250);
  return () => { clearTimeout(timer); controller.abort(); };
}, [query]);
```

Com TanStack Query, debounce o valor (`useDebouncedValue`) e use-o na `queryKey`; a biblioteca cancela e descarta respostas antigas.

### 4. Atualizar a tela sem esperar o servidor (UI otimista)

**Por quê.** Ações pequenas e quase sempre bem-sucedidas (curtir, marcar tarefa, reordenar) parecem instantâneas.

**Encontrar.** Botão que fica em "carregando" até o servidor responder em ações reversíveis.

**Corrigir.** Atualize o estado local, envie, e em erro restaure o estado anterior e avise.

```ts
useMutation({
  mutationFn: toggleDone,
  onMutate: async (id) => {
    await queryClient.cancelQueries({ queryKey: ["tasks"] });
    const previous = queryClient.getQueryData(["tasks"]);
    queryClient.setQueryData(["tasks"], (old: Task[]) =>
      old.map((t) => (t.id === id ? { ...t, done: !t.done } : t)));
    return { previous };
  },
  onError: (_err, _id, ctx) => {
    queryClient.setQueryData(["tasks"], ctx?.previous);
    toast.error("Não foi possível salvar. Tente de novo.");
  },
  onSettled: () => queryClient.invalidateQueries({ queryKey: ["tasks"] }),
});
```

React 19 tem `useOptimistic`. **Nunca** em pagamento, envio de pedido ou ação irreversível.

## JavaScript e renderização

### 5. Remover dependências não usadas

**Encontrar.** `npx knip` (arquivos, exports e dependências sem uso) ou `npx depcheck`; `npx vite-bundle-visualizer`, `@next/bundle-analyzer` ou `source-map-explorer` para ver o peso de cada pacote no bundle.

**Corrigir.** Remover o que não tem uso; trocar pacotes pesados por nativos (`Intl.DateTimeFormat` ou `date-fns` no lugar de `moment`; `structuredClone` no lugar de `lodash.clonedeep`; import por função, `lodash-es/debounce`).

**Armadilha.** Ferramentas dão falso positivo para pacotes usados só em config (`tailwind.config`, `postcss`, plugins de build), scripts do `package.json` ou `import()` dinâmico. Confirme com busca e build.

### 6. Dividir o JavaScript por página

**Encontrar.** SPA com todas as rotas importadas estaticamente no roteador; bibliotecas pesadas (editor de texto, gráficos, mapas, PDF) importadas no topo de um componente que nem sempre as mostra.

**Corrigir.**

```tsx
const Reports = lazy(() => import("./pages/Reports"));
// Next.js: componente pesado só no cliente e sob demanda
const Chart = dynamic(() => import("./Chart"), { ssr: false, loading: () => <ChartSkeleton /> });
```

Next.js, Nuxt, SvelteKit e Remix já dividem por rota; o ganho está nos componentes pesados dentro da rota.

### 7. Scripts de terceiros depois da página

**Por quê.** Analytics, chat, pixels de anúncio e tag managers são a causa mais comum de INP ruim e de bloqueio na carga.

**Corrigir.** `defer` (ou `async` quando a ordem não importa); carregar depois do evento `load`, em `requestIdleCallback` ou na primeira interação; fachada para widgets pesados (uma imagem do player do YouTube ou do botão de chat que carrega o real ao clicar). Next.js: `<Script strategy="afterInteractive">` ou `"lazyOnload"`. Partytown move scripts para um Web Worker.

### 8. Virtualizar listas longas

**Encontrar.** `.map` renderizando centenas ou milhares de linhas; tabelas de admin sem paginação.

**Corrigir.** Acima de cerca de 100 a 200 itens com conteúdo não trivial, virtualize (renderiza só o que está visível).

```tsx
const virtualizer = useVirtualizer({
  count: rows.length,
  getScrollElement: () => parentRef.current,
  estimateSize: () => 48,
});
```

Alternativas: paginação, "carregar mais", ou `content-visibility: auto` no CSS para listas de tamanho médio.

**Armadilha.** Virtualização quebra a busca do navegador (Ctrl+F) e precisa de cuidado com acessibilidade (`aria-rowcount`, foco).

### 9. Evitar re-render desnecessário

**Encontrar.** React DevTools Profiler com "Highlight updates"; contexto com valor objeto recriado a cada render; estado de input no topo da árvore; listas sem `key` estável (ou com índice como chave em listas que mudam).

**Corrigir.** Mover estado para perto de onde é usado; dividir contexto por frequência de mudança; `useMemo` no valor do contexto; `memo` em itens de lista caros; seletores em stores (Zustand, Redux) em vez de assinar o estado inteiro. O React Compiler faz parte da memoização automaticamente.

## Entrega de arquivos

### 10. Hospedar as fontes e limitar os pesos

**Corrigir.** WOFF2 no próprio domínio (evita conexão extra com outro host), 2 a 3 pesos ou uma fonte variável, subset para os idiomas usados (`latin` e `latin-ext` para pt-BR), `font-display: swap` e preload só da fonte do texto principal.

```html
<link rel="preload" href="/fonts/inter-var.woff2" as="font" type="font/woff2" crossorigin />
```

`next/font` e `@fontsource` fazem isso automaticamente. Ajuste `size-adjust` no fallback para reduzir o pulo quando a fonte chega.

### 11. Imagens em WebP ou AVIF

**Corrigir.** AVIF (menor) com WebP de fallback, gerados no build ou por um serviço de imagens; `srcset` e `sizes` para não mandar 2000 px para um celular de 400 px.

```html
<picture>
  <source srcset="/photo-800.avif 800w, /photo-1600.avif 1600w" type="image/avif" />
  <source srcset="/photo-800.webp 800w, /photo-1600.webp 1600w" type="image/webp" />
  <img src="/photo-800.jpg" sizes="(max-width: 768px) 100vw, 50vw" width="800" height="533" loading="lazy" alt="..." />
</picture>
```

Ícones e ilustrações simples em SVG. `next/image`, `astro:assets`, Cloudinary e imgix negociam o formato sozinhos.

### 12. Servir os estáticos por uma CDN

**Por quê.** Arquivos perto da pessoa e fora do servidor da aplicação. Vercel, Netlify e Cloudflare Pages já fazem isso; em servidor próprio, coloque Cloudflare ou CloudFront na frente, ou envie os estáticos para um bucket com CDN.

**Armadilha.** Regra 3 da skill: CDN não cacheia resposta autenticada.

### 13. Compressão Brotli ou Gzip

**Conferir.** `curl -sI -H "Accept-Encoding: br, gzip" <url>` e procurar `content-encoding`.

**Corrigir.** Brotli para texto (HTML, CSS, JS, JSON, SVG); nível alto (11) para estáticos pré-comprimidos no build e nível médio (4 a 6) para respostas dinâmicas. Nginx: `brotli on;` (módulo) ou `gzip on;` com `gzip_types`. Express: `compression()`. Imagens, vídeos e fontes WOFF2 já são comprimidos.

### 14. Cache dos estáticos no navegador

| Recurso                               | Cabeçalho                                                  |
| ------------------------------------- | ---------------------------------------------------------- |
| JS, CSS, fontes, imagens com hash no nome | `Cache-Control: public, max-age=31536000, immutable`   |
| HTML                                  | `Cache-Control: no-cache` (revalida a cada visita)        |
| Imagens sem hash                      | `max-age` curto (ex.: 1 dia) com `ETag`                   |
| API pública que muda pouco            | `public, s-maxage=60, stale-while-revalidate=300`         |
| Resposta com dado do usuário          | `private, no-store` (ou `private, max-age` curto)         |

## API

### 15. Evitar chamadas duplicadas

**Encontrar.** Aba Network com a mesma URL repetida na carga; vários componentes com `useEffect(fetch)` para o mesmo dado; `StrictMode` revelando efeitos que buscam duas vezes.

**Corrigir.** Cache de cliente com chave única (TanStack Query, SWR, RTK Query) deduplica requisições simultâneas e reaproveita resultados recentes (`staleTime`). Em React Server Components, `fetch` é deduplicado por requisição e `cache()` faz o mesmo para outras funções.

### 16. Paginar os resultados

**Corrigir.** Limite padrão (ex.: 20) e máximo (ex.: 100) aplicados no servidor, nunca só no cliente. Paginação por cursor (`WHERE id > :cursor ORDER BY id LIMIT 20`) em tabelas grandes ou listas infinitas; offset fica lento em páginas altas e pula itens quando há inserções.

```ts
const items = await prisma.order.findMany({
  take: limit + 1,
  ...(cursor && { cursor: { id: cursor }, skip: 1 }),
  orderBy: { id: "asc" },
});
const nextCursor = items.length > limit ? items.pop()!.id : null;
```

**Armadilha.** Paginar um endpoint já consumido muda o contrato: é proposta, com versão ou parâmetro opcional.

### 17. Requisições independentes em paralelo

```ts
// antes: ~ soma dos tempos
const user = await getUser(id);
const orders = await getOrders(id);
// depois: ~ o tempo da mais lenta
const [user, orders] = await Promise.all([getUser(id), getOrders(id)]);
```

`Promise.allSettled` quando uma falha não deve derrubar as outras. Em Go, `errgroup`; em Python, `asyncio.gather`. No front, evite cascata de componentes que só buscam depois que o pai buscou: suba as buscas para a rota ou faça prefetch.

### 18. Timeout nas APIs externas

**Por quê.** Sem timeout, um serviço de terceiro lento prende conexões e threads até derrubar sua API.

```ts
const res = await fetch(url, { signal: AbortSignal.timeout(5000) });
```

Axios: `timeout`. Go: `http.Client{Timeout: 5 * time.Second}` ou `context.WithTimeout`. Python `httpx`/`requests`: `timeout=5`. Valores comuns: 2 a 5 s para APIs rápidas, até 10 a 30 s para geração de IA (que deve ter streaming). Retry com backoff exponencial e jitter, poucas tentativas, só em operações idempotentes ou com chave de idempotência; circuit breaker para serviços que caem com frequência.

### 19. Transmitir a resposta de IA token por token

**Por quê.** Uma resposta de LLM leva segundos; com streaming, a primeira palavra aparece em centenas de milissegundos.

```ts
// servidor (Anthropic SDK), repassando como stream de texto
const stream = client.messages.stream({ model, max_tokens: 1024, messages });
return new Response(
  new ReadableStream({
    async start(controller) {
      for await (const event of stream) {
        if (event.type === "content_block_delta" && event.delta.type === "text_delta") {
          controller.enqueue(new TextEncoder().encode(event.delta.text));
        }
      }
      controller.close();
    },
  }),
  { headers: { "Content-Type": "text/plain; charset=utf-8" } },
);
```

No cliente, leia com `response.body.getReader()` ou use o Vercel AI SDK (`useChat`). Proxies e CDNs podem bufferizar: desative o buffer na rota (`X-Accel-Buffering: no` no Nginx).

## Servidor e infraestrutura

### 20. Mandar as tarefas lentas para uma fila

**Encontrar.** Envio de e-mail, geração de PDF, redimensionamento de imagem, webhooks de saída ou chamadas lentas dentro do handler da requisição.

**Corrigir.** Enfileirar e responder na hora (`202 Accepted` com id para acompanhar, ou só confirmar). BullMQ (Node + Redis), SQS, Cloud Tasks, Celery, Sidekiq. Jobs idempotentes, com retry e fila de falhas (dead-letter).

### 21. Cache no Redis dos dados mais consultados

```ts
async function getProduct(id: string) {
  const key = `product:${id}`;
  const cached = await redis.get(key);
  if (cached) return JSON.parse(cached);
  const product = await db.product.findUnique({ where: { id } });
  await redis.set(key, JSON.stringify(product), "EX", 300);
  return product;
}
// na escrita: await redis.del(`product:${id}`);
```

**Armadilhas.** Sem TTL, o dado envelhece para sempre; sem invalidação, a pessoa edita e não vê a mudança; dado de usuário sem o id do usuário na chave vaza entre contas; muitas requisições ao mesmo tempo num item que expirou (stampede) pedem lock ou `stale-while-revalidate`.

### 22. Renderizar no servidor ou no build

| Estratégia | Quando                                             |
| ---------- | -------------------------------------------------- |
| SSG        | Conteúdo que muda no deploy (landing, blog, docs)  |
| ISR        | Conteúdo que muda pouco (catálogo, perfis públicos) |
| SSR        | Dado por requisição que precisa ir para busca ou chegar pronto |
| CSR (SPA)  | Área logada muito interativa                       |

Migrar uma SPA para SSR é proposta, não edição.

### 23. Servidor perto do banco de dados

**Por quê.** Cada consulta paga a ida e volta da rede. Com 10 consultas e 120 ms entre regiões, são mais de 1 s só de latência.

**Encontrar.** Região das funções na hospedagem (Vercel, Netlify, AWS Lambda) diferente da do banco (Supabase, Neon, RDS, PlanetScale). Edge functions que consultam um banco central.

**Corrigir.** Mesma região. Edge só para o que não consulta o banco (redirecionamentos, A/B, cabeçalhos) ou usa dados replicados.

### 24. Distribuir o tráfego entre várias instâncias

**Pré-requisito.** Aplicação sem estado local: sessão em Redis ou token, uploads em storage (S3, R2), jobs na fila, nada de `setInterval` que só pode rodar em uma instância.

**Corrigir.** Balanceador com health check (`/health` que confere banco e dependências), pelo menos 2 instâncias, autoscaling por CPU ou latência. Plataformas serverless fazem isso sozinhas, e aí o item 28 (pool) fica crítico.

## Banco de dados

### 25. Corrigir as consultas N+1

```ts
// N+1: 1 consulta de pedidos + 1 por pedido
const orders = await prisma.order.findMany();
for (const o of orders) o.customer = await prisma.customer.findUnique({ where: { id: o.customerId } });

// 1 ou 2 consultas
const orders = await prisma.order.findMany({ include: { customer: { select: { id: true, name: true } } } });
```

Django: `select_related` (FK) e `prefetch_related` (muitos). Laravel: `with()`, e `Model::preventLazyLoading()` em desenvolvimento. TypeORM: `relations` ou `leftJoinAndSelect`. GraphQL: DataLoader. Detectar: log de queries em desenvolvimento, ou um trace com dezenas de spans de banco iguais.

### 26. Índices para as consultas mais comuns

**Encontrar.** `EXPLAIN ANALYZE` com `Seq Scan` em tabela grande; `pg_stat_statements` para as consultas que mais somam tempo; chaves estrangeiras sem índice (o Postgres não cria sozinho).

**Corrigir.** Índice nas colunas de `WHERE`, `JOIN` e `ORDER BY` das consultas frequentes; compostos com a coluna de igualdade antes da de intervalo (`(user_id, created_at)` para "pedidos do usuário por data").

```sql
CREATE INDEX CONCURRENTLY idx_orders_user_created ON orders (user_id, created_at DESC);
```

**Armadilha.** `CREATE INDEX` sem `CONCURRENTLY` trava escritas na tabela durante a criação. Índice demais deixa a escrita mais lenta. Funções na coluna (`LOWER(email)`) precisam de índice de expressão.

### 27. Pedir só as colunas necessárias

**Por quê.** Menos dados lidos, trafegados e serializados, e chance de usar índice de cobertura. Também evita vazar campos (hash de senha, dados internos) na resposta.

```ts
prisma.user.findMany({ select: { id: true, name: true, avatarUrl: true } });
```

### 28. Pool de conexões

**Por quê.** Abrir conexão com o banco custa dezenas de milissegundos, e o banco tem um limite de conexões.

**Corrigir.** Um pool por processo (`new Pool({ max: 10 })` no `pg`, `connection_limit` na URL do Prisma, `SetMaxOpenConns` em Go), criado uma vez e reaproveitado. Em serverless, cada instância abre o próprio pool e o banco esgota: use um pooler externo (PgBouncer em modo transaction, Supabase Supavisor, Neon pooler, Prisma Accelerate, RDS Proxy) e um pool pequeno por instância. Em Next.js em dev, guarde o cliente em `globalThis` para não recriar a cada hot reload.

## Medição

### 29. Rastrear as requisições lentas com OpenTelemetry

**Corrigir.** SDK do OpenTelemetry com auto-instrumentação (HTTP, Express/Fastify/Nest, Prisma/pg, Redis, filas) exportando por OTLP para o backend de observabilidade (Grafana Tempo, Jaeger, Honeycomb, Datadog, New Relic, Sentry). Propague o contexto (`traceparent`) entre serviços e para os jobs da fila. Alertas e painéis por p95 e p99 das rotas, não pela média.

```ts
// instrumentation.ts, carregado antes da aplicação
import { NodeSDK } from "@opentelemetry/sdk-node";
import { getNodeAutoInstrumentations } from "@opentelemetry/auto-instrumentations-node";
import { OTLPTraceExporter } from "@opentelemetry/exporter-trace-otlp-http";

new NodeSDK({
  traceExporter: new OTLPTraceExporter(),
  instrumentations: [getNodeAutoInstrumentations()],
}).start();
```

**Armadilha.** Regra 4: não registre corpo de requisição, tokens nem dados pessoais nos atributos dos spans.

### 30. Monitorar a velocidade dos usuários reais (RUM)

**Por quê.** O Lighthouse mede uma carga simulada; o Google e seus usuários sentem o p75 do campo.

```ts
import { onLCP, onINP, onCLS } from "web-vitals";
const send = (metric) => navigator.sendBeacon("/api/vitals", JSON.stringify(metric));
onLCP(send); onINP(send); onCLS(send);
```

Alternativas prontas: Vercel Speed Insights, Cloudflare Web Analytics, Sentry Performance, relatório do CrUX (PageSpeed Insights e Search Console). Metas no p75: LCP até 2,5 s, INP até 200 ms, CLS até 0,1.

### 31. Testar no celular e em rede lenta

**Como.** Lighthouse no modo mobile (já simula CPU lenta e rede 4G lenta); Chrome DevTools com throttling de rede "Slow 4G" e CPU 4x ou 6x mais lenta; WebPageTest com um Moto G em 4G; e, quando possível, um Android de entrada real. Teste também a perda de rede no meio de uma ação (UI otimista, formulários).

## Fontes

- web.dev: [Web Vitals](https://web.dev/articles/vitals), [Optimize LCP](https://web.dev/articles/optimize-lcp), [Optimize INP](https://web.dev/articles/optimize-inp), [Optimize CLS](https://web.dev/articles/optimize-cls), [Browser-level image lazy loading](https://web.dev/articles/browser-level-image-lazy-loading), [Efficiently load third-party JavaScript](https://web.dev/articles/efficiently-load-third-party-javascript), [Virtualize large lists](https://web.dev/articles/virtualize-long-lists-react-window), [Best practices for fonts](https://web.dev/articles/font-best-practices), [HTTP cache](https://web.dev/articles/http-cache), [Rendering on the Web](https://web.dev/articles/rendering-on-the-web)
- MDN: [Cache-Control](https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Cache-Control), [AbortSignal.timeout()](https://developer.mozilla.org/en-US/docs/Web/API/AbortSignal/timeout_static), [Lazy loading](https://developer.mozilla.org/en-US/docs/Web/Performance/Lazy_loading), [fetchpriority](https://developer.mozilla.org/en-US/docs/Web/HTML/Element/img#fetchpriority)
- React: [useOptimistic](https://react.dev/reference/react/useOptimistic), [memo](https://react.dev/reference/react/memo), [lazy](https://react.dev/reference/react/lazy); TanStack: [Optimistic Updates](https://tanstack.com/query/latest/docs/framework/react/guides/optimistic-updates), [Virtual](https://tanstack.com/virtual/latest)
- Next.js: [Script](https://nextjs.org/docs/app/api-reference/components/script), [Fonts](https://nextjs.org/docs/app/getting-started/fonts), [Lazy loading](https://nextjs.org/docs/app/guides/lazy-loading)
- Prisma: [Query optimization](https://www.prisma.io/docs/orm/prisma-client/queries/query-optimization-performance), [Connection pool](https://www.prisma.io/docs/orm/prisma-client/setup-and-configuration/databases-connections/connection-pool), [Pagination](https://www.prisma.io/docs/orm/prisma-client/queries/pagination)
- PostgreSQL: [Using EXPLAIN](https://www.postgresql.org/docs/current/using-explain.html), [CREATE INDEX CONCURRENTLY](https://www.postgresql.org/docs/current/sql-createindex.html#SQL-CREATEINDEX-CONCURRENTLY), [Multicolumn indexes](https://www.postgresql.org/docs/current/indexes-multicolumn.html)
- Redis: [Caching patterns](https://redis.io/docs/latest/develop/use/patterns/) ; BullMQ: [docs](https://docs.bullmq.io/)
- OpenTelemetry: [JavaScript getting started](https://opentelemetry.io/docs/languages/js/getting-started/nodejs/), [Zero-code instrumentation](https://opentelemetry.io/docs/zero-code/js/)
- Anthropic: [Streaming messages](https://docs.claude.com/en/docs/build-with-claude/streaming)
- Google Chrome: [web-vitals library](https://github.com/GoogleChrome/web-vitals), [Lighthouse](https://developer.chrome.com/docs/lighthouse/overview), [Chrome UX Report](https://developer.chrome.com/docs/crux)
- knip: [knip.dev](https://knip.dev/)
