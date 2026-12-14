# Capítulo 3: Web Frameworks

## Core Idea
Frameworks web aceleram o desenvolvimento com roteamento, middleware e renderização prontos. A escolha entre Gin, Echo, Beego, Revel e FastHTTP é um trade-off entre produtividade, recursos embutidos e desempenho bruto.

## Frameworks Introduced
- **Critérios para adotar um framework** (lista do autor): desenvolvimento mais rápido, consistência e estrutura, recursos embutidos, comunidade, middleware e extensibilidade, desempenho e escala, segurança, suporte multiplataforma.
  - When to use: ao decidir entre framework e `net/http` puro.
  - How: pese prazo de entrega, complexidade da aplicação e custo de manutenção. Dispense o framework em aplicações muito simples, com controle fino ou limite de desempenho, ou quando quiser evitar dependências de terceiros.
- **Padrão middleware**: função que roda antes ou depois do handler (autenticação, log, erros), aplicada globalmente, por grupo ou por rota.

## Key Concepts
- **Gin**: API simples, roteador rápido, middleware, JSON/XML, recovery de panics, grupos de rotas; indicado para APIs pequenas e médias.
- **Echo**: minimalista, bom para microsserviços; middleware global, por grupo ou por rota; `HTTPErrorHandler` centralizado; serve arquivos estáticos.
- **Beego**: full-stack com ORM, template, cache (memória, arquivo, Redis), sessão e log embutidos.
- **Revel**: full-stack opinativo; rotas em `conf/routes`, controllers como structs, CLI `revel new` e `revel run`.
- **FastHTTP**: servidor de baixo nível, muito rápido e com pouca memória; handler recebe `*fasthttp.RequestCtx`; sem middleware de alto nível.
- **`gin.H`**: atalho para `map[string]any` ao renderizar JSON.

## Mental Models
- Use Gin ou Echo para APIs REST e microsserviços; use Beego ou Revel quando quiser tudo num pacote (ORM, sessão, template).
- Use FastHTTP só quando latência e memória justificam abrir mão de ergonomia, e espere escrever mais código.
- Gin tende a parecer familiar para quem vem de Django.

## Anti-patterns
- **Adotar framework full-stack para um microsserviço pequeno**: traz ORM, sessão e template que você não usa.
- **Escolher por estrelas no GitHub**: o livro mostra os números (Gin 75.8K, Beego 30.9K, Echo 28.6K, FastHTTP 21.1K, Revel 13.1K, em maio de 2024), mas eles medem popularidade, não adequação.
- **Esquecer que framework é dependência**: é preciso acompanhar as versões.

## Code Examples
```go
// Gin: servidor, rota e middleware global.
func loggingMiddleware(c *gin.Context) {
	// log here
	c.Next()
}

func main() {
	r := gin.Default()
	r.Use(loggingMiddleware)
	r.GET("/hello", func(c *gin.Context) {
		c.String(http.StatusOK, "Hello, Gin World!")
	})
	r.Run() // :8080
}
```
- **What it demonstrates**: `c.Next()` passa o controle ao próximo handler.

```go
// Echo: middleware encadeado e handler que devolve error.
func loggingMiddleware(next echo.HandlerFunc) echo.HandlerFunc {
	return func(c echo.Context) error {
		// log here
		return next(c)
	}
}

e := echo.New()
e.Use(loggingMiddleware)
e.GET("/hello", func(c echo.Context) error {
	return c.String(http.StatusOK, "Hello, World!")
})
e.Start(":8080")
```
- **What it demonstrates**: no Echo o handler retorna `error`, o que centraliza o tratamento de erros.

## Reference Tables
| Critério | Gin | Echo | Beego | Revel | FastHTTP |
|---|---|---|---|---|---|
| Uso principal | APIs e web de alto desempenho | APIs REST | Full-stack | Full-stack | Servidor HTTP de alto desempenho |
| Desempenho | Alto | Alto | Médio | Médio | Muito alto |
| Facilidade | API simples | API intuitiva | Completo, mais complexo | Opinativo e estruturado | Baixo nível, mais setup |
| ORM embutido | Não | Não | Sim | Não | Não |
| Middleware | Handlers | Flexível | Filtros | Filtros | Limitado (bibliotecas externas) |
| Erros | Básico | Handler centralizado | Páginas customizadas | Customizado | Manual |
| Melhor para | APIs leves | REST, tempo real, microsserviços | Apps full-stack | Full-stack opinativo | Servidores de baixo nível |

Todos têm licença MIT.

## Key Takeaways
1. Comece por Gin ou Echo em serviços REST novos.
2. Aplique autenticação, log e recuperação de erros como middleware, não em cada handler.
3. Agrupe rotas por prefixo e versão para manter modularidade.
4. Escolha FastHTTP só com métrica que mostre o ganho.
5. Revalide recursos de cada framework na documentação oficial: o livro descreve-os de forma geral e alguns trechos (por exemplo, o pacote `websocket` dentro de `fasthttp` e a ideia de FastHTTP como base do Revel) não refletem as APIs reais.

## Connects To
- **Ch 2**: interfaces, `net/http` e testes.
- **Ch 4**: o handler vira um microsserviço.
- **Ch 6**: REST, gRPC e GraphQL em cima desses servidores.
- **Ch 11**: segurança e middleware de autenticação.
