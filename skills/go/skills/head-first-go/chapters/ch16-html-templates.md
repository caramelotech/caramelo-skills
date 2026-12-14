# Capítulo 16: A Pattern to Follow (HTML Templates)

## Core Idea

Gerar HTML dinâmico com templates e receber dados por formulários. O projeto é um **guestbook**: lista de assinaturas, formulário para adicionar uma nova e gravação em arquivo, com handlers para ver, abrir o formulário e criar.

## Key Concepts

- **Template**: texto fixo com **actions** entre `{{ }}` avaliadas na execução. `{{.}}` ("dot") é o dado passado ao `Execute`.
- **`text/template` x `html/template`**: ambos têm a mesma API, mas `html/template` faz o **escape** automático do conteúdo (por exemplo, `<script>` vira texto inofensivo), o que protege contra injeção de HTML (XSS). Use `html/template` para páginas web.
- **`Execute(writer, data)`**: o primeiro parâmetro é um `io.Writer`, então serve `http.ResponseWriter` e `os.Stdout`. `template.ParseFiles("view.html")` carrega o template de um arquivo.
- **Actions**: `{{.Campo}}` (campo de struct), `{{if}}...{{end}}` (condicional), `{{range}}...{{end}}` (repete para cada item de slice, array, map ou channel; dentro dele o dot é o elemento atual).
- **GET x POST**: GET busca dados; POST envia novos dados ao servidor. Cada handler fica em seu caminho (`/guestbook`, `/guestbook/new`, `/guestbook/create`).
- **Formulário**: `<form action="/guestbook/create" method="POST">`; no handler leia com `request.FormValue("signature")`.
- **Gravar em arquivo**: `os.OpenFile` com `os.O_WRONLY | os.O_APPEND | os.O_CREATE` e permissão `os.FileMode(0600)`; `file.WriteString(...)`.
- **Redirecionar**: `http.Redirect(writer, request, "/guestbook", http.StatusFound)` evita reenvio do formulário ao recarregar.
- **Auxiliar `check(err)`**: pequena função que faz `log.Fatal` se `err != nil`, para reduzir repetição.
- **Arquivo ainda não existe**: `os.IsNotExist(err)` permite devolver lista vazia na primeira execução.

## Mental Models

- **Molde e dados**: o template é o molde, a struct é o material; o servidor une os dois a cada requisição.
- **Post/Redirect/Get**: depois de gravar, redirecione para uma página de leitura.

## Anti-patterns

- Montar HTML concatenando strings com dados do usuário.
- Usar `text/template` para páginas web.
- Responder ao POST diretamente com a página (reenvio no refresh).
- `log.Fatal` em handler em produção: derruba o servidor inteiro por uma requisição ruim (o livro usa para simplificar).

## Code Examples

```go
type Guestbook struct {
	SignatureCount int
	Signatures     []string
}

func viewHandler(writer http.ResponseWriter, request *http.Request) {
	signatures := getStrings("signatures.txt")
	html, err := template.ParseFiles("view.html")
	check(err)
	err = html.Execute(writer, Guestbook{len(signatures), signatures})
	check(err)
}

func createHandler(writer http.ResponseWriter, request *http.Request) {
	signature := request.FormValue("signature")
	options := os.O_WRONLY | os.O_APPEND | os.O_CREATE
	file, err := os.OpenFile("signatures.txt", options, os.FileMode(0600))
	check(err)
	_, err = file.WriteString(signature + "\n")
	check(err)
	check(file.Close())
	http.Redirect(writer, request, "/guestbook", http.StatusFound)
}
```

Template `view.html`: `{{.SignatureCount}} signatures` e `{{range .Signatures}}<div>{{.}}</div>{{end}}`.

## Notas de precisão

Gravar em arquivo a cada POST sem trava não é seguro com requisições simultâneas (Cap 13); em produção use mutex ou banco de dados. O repositório de apoio resolve o guestbook completo em `chapter16/guestbook.go`.

## Key Takeaways

- `html/template` com `{{.}}`, `{{if}}` e `{{range}}`.
- GET para ler, POST para gravar, redirect depois.
- Valide o erro de cada passo (parse, execute, escrita, fechamento).

## Connects To

- Cap 8 (struct de dados), Cap 11 (`io.Writer`), Cap 12 (`defer`), Cap 15 (handlers e `HandleFunc`).
- Fecha o livro: o app junta funções, structs, slices, arquivos, erros e web.
