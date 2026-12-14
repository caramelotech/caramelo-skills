# Capítulo 4: Bundles of Code (Packages)

## Core Idea

Reaproveitar código entre programas colocando-o em pacotes: como criar, importar, nomear, instalar, publicar e documentar. O exemplo move `getFloat` (ler um número do teclado) para um pacote `keyboard` compartilhado entre dois programas.

## Key Concepts

- **Pacote**: um diretório com um ou mais arquivos que começam com a mesma cláusula `package`. Exceto `main`, o nome do pacote deve ser o do diretório.
- **Nomes**: tudo em minúsculas, de preferência uma palavra só; evite nomes que conflitem com variáveis locais (por isso `keyboard`, não `input`). Chame com o qualificador: `keyboard.GetFloat()`.
- **Exportação**: só funções, tipos e variáveis com inicial maiúscula são visíveis fora do pacote.
- **Constantes**: `const Pi = 3.14` nomeia um valor que nunca muda.
- **Caminhos aninhados**: o import path reflete os diretórios (`"archive/zip"`, `"github.com/user/repo/keyboard"`); o nome usado no código é o último segmento.
- **`go install`**: compila e guarda o resultado (executáveis em `bin`, pacotes em `pkg`).
- **Publicar**: usar a URL de hospedagem como import path (`github.com/...`) permite que `go get` baixe e instale o pacote só com o caminho.
- **Documentação**: comentários imediatamente antes da cláusula `package` ou da função viram a doc exibida por `go doc` e pelo servidor HTML `godoc`. Descreva em prosa simples, sem pontuação extra.

## Notas de precisão

O livro (2019) usa o modelo **GOPATH** (workspace com `src`, `pkg`, `bin`; variável `GOPATH`; `go get` para instalar). Em Go moderno o padrão são **módulos**: `go mod init <caminho>` cria o `go.mod`, as dependências ficam registradas nele, `go get` altera dependências do módulo e `go install pacote@versão` instala binários. O servidor `godoc` foi substituído por `pkg.go.dev` e `go doc`. Os conceitos de pacote, exportação e import path continuam válidos.

## Mental Models

- **Pacote como caixa com etiqueta**: o diretório é a caixa, o nome é a etiqueta, a letra maiúscula decide o que sai da caixa.
- **Documentação junto do código**: o comentário acima da declaração é a documentação oficial.

## Anti-patterns

- Copiar a mesma função para vários programas em vez de criar um pacote.
- Nome de pacote com maiúsculas ou várias palavras.
- Nome de pacote igual a variável usada junto dele.

## Code Examples

```go
// Package keyboard reads values from keyboard input.
package keyboard

import (
	"bufio"
	"os"
	"strconv"
	"strings"
)

// GetFloat reads a floating-point number from the keyboard.
func GetFloat() (float64, error) {
	reader := bufio.NewReader(os.Stdin)
	input, err := reader.ReadString('\n')
	if err != nil {
		return 0, err
	}
	return strconv.ParseFloat(strings.TrimSpace(input), 64)
}
```

Uso: `import "example.com/hi/keyboard"` e `keyboard.GetFloat()`.

## Key Takeaways

- Um pacote por responsabilidade; inicial maiúscula para a API pública.
- Documente com comentários antes das declarações.
- Em projetos novos, use módulos (`go mod init`), não GOPATH.

## Connects To

- Cap 1 (exportação), Cap 3 (funções), Cap 10 (encapsulamento por pacote), Cap 14 (testes ficam no pacote).
