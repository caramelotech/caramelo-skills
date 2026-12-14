# Capítulo 12: Back on Your Feet (Recovering from Failure)

## Core Idea

Garantir limpeza de recursos mesmo quando algo falha (`defer`) e lidar com falhas inesperadas (`panic` e `recover`). O capítulo revisita a leitura de números de um arquivo e constrói `scanDirectory`, uma função recursiva que lista o conteúdo de um diretório.

## Key Concepts

- **Problema do retorno antecipado**: sair da função com um `error` pode pular o código de limpeza (fechar o arquivo).
- **`defer`**: agenda uma chamada para rodar quando a função atual termina, com ou sem erro. Coloque-a logo depois do código que exige a limpeza (`defer file.Close()`).
- **Recursão**: uma função que chama a si mesma; `scanDirectory` percorre subdiretórios usando `ioutil.ReadDir` (hoje `os.ReadDir`), `filepath.Join` e `file.IsDir()`.
- **`panic`**: encerra o programa com mensagem de log e **stack trace** (lista das chamadas ativas). Aceita qualquer valor, convertido em texto. As chamadas adiadas ainda rodam antes da queda.
- **Quando usar `panic`**: só para erros imprevistos. Falhas esperadas (arquivo ausente, dado malformado) devem virar valores `error`.
- **`recover`**: chamado dentro de uma função adiada, interrompe o panic e devolve o valor passado a `panic`; sem panic em curso, devolve `nil`. Use `defer` + `recover` perto de `main` para tratar com elegância.
- **Reinstaurar o panic**: se o valor recuperado não for do tipo esperado, chame `panic(p)` de novo.

## Mental Models

- **Defer como "arrumar a mesa antes de sair"**: não importa por onde a função sai.
- **Erro versus panic**: erro é situação previsível que o chamador trata; panic é "isso não deveria acontecer".

## Anti-patterns

- Fechar recursos manualmente em cada caminho de retorno.
- `panic` para fluxo normal do programa.
- `recover` engolindo tudo sem registrar nem reinstaurar.
- Esquecer que `defer` em loops só roda ao fim da função.

## Code Examples

```go
func reportPanic() {
	p := recover()
	if p == nil {
		return
	}
	if err, ok := p.(error); ok {
		fmt.Println(err)
	} else {
		panic(p) // not an error value: re-panic
	}
}

func scanDirectory(path string) {
	fmt.Println(path)
	files, err := os.ReadDir(path)
	if err != nil {
		panic(err)
	}
	for _, file := range files {
		filePath := filepath.Join(path, file.Name())
		if file.IsDir() {
			scanDirectory(filePath)
		} else {
			fmt.Println(filePath)
		}
	}
}

func main() {
	defer reportPanic()
	scanDirectory("a")
}
```

## Key Takeaways

- `defer` logo após abrir um recurso.
- `panic` só para o inesperado; `recover` num `defer`.
- Fluxo de erro normal continua sendo `error`.

## Connects To

- Cap 3 (erros), Cap 5 (fechar arquivos), Cap 11 (`error` é interface), Cap 13 (panic em goroutine derruba o programa).
- Código de apoio: `chapter12/example.go`.
