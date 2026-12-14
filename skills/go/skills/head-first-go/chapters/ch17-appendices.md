# Apêndices A e B

## Apêndice A: `os.OpenFile` e operadores bit a bit

### Core Idea

O guestbook (Cap 16) abre o arquivo com `os.OpenFile(nome, flags, permissão)`. O apêndice explica por que as flags são combinadas com `|`.

### Key Concepts

- **Argumentos de `os.OpenFile`**: nome do arquivo, **flags** que definem o comportamento e um `os.FileMode` com as permissões usadas se o arquivo for criado.
- **Flags** (constantes do pacote `os`): `os.O_RDONLY`, `os.O_WRONLY`, `os.O_RDWR` (modo de acesso), `os.O_APPEND` (acrescentar em vez de sobrescrever), `os.O_CREATE` (criar se não existir), entre outras. Por baixo são apenas inteiros em que cada flag liga um bit diferente.
- **Notação binária**: números como sequências de bits (0 e 1).
- **Operadores bit a bit**: `&` (AND, cada bit do resultado é 1 só se ambos forem 1) e `|` (OR, 1 se qualquer um for 1). `|` combina as flags: `os.O_WRONLY | os.O_APPEND | os.O_CREATE`.
- **Permissão `0600`**: notação octal do `os.FileMode(0600)`, dono lê e escreve, ninguém mais acessa.
- **Escrever**: `file.WriteString(texto)` ou `file.Write([]byte)`; sem `O_APPEND` o conteúdo antigo é sobrescrito.

### Code Examples

```go
options := os.O_WRONLY | os.O_APPEND | os.O_CREATE
file, err := os.OpenFile("signatures.txt", options, os.FileMode(0600))
if err != nil {
	log.Fatal(err)
}
defer file.Close()
_, err = file.WriteString("new line\n")
```

### Notas de precisão

Para ler ou gravar um arquivo inteiro de uma vez, hoje existem `os.ReadFile` e `os.WriteFile`, mais simples quando não é preciso abrir com flags específicas.

## Apêndice B: Seis coisas que o livro não cobriu

1. **Instruções de inicialização no `if`**: `if err := saveString(...); err != nil { ... }`. Declara a variável só dentro do `if`, evitando conflito de `:=` com `=` no restante da função.
2. **`switch`**: `switch expressão { case valor: ... default: ... }`. Executa o primeiro `case` que casa e **sai sozinho** ao final (sem `break`); `fallthrough` força o `case` seguinte. `default` roda quando nada casa.
3. **Mais tipos básicos**: `int8/16/32/64`, `uint`, `uint8/16/32/64`, `float32`. Use `int` e `float64` salvo motivo específico (tamanho de memória, formato de arquivo, biblioteca que exige).
4. **Mais sobre runes**: Unicode (um conjunto de códigos para todos os alfabetos) e UTF-8 (1 a 4 bytes por caractere, com ASCII em 1 byte). `len(string)` conta **bytes**, não caracteres; para contar runes use `utf8.RuneCountInString`. Percorrer com `for range` itera por runes.
5. **Canais com buffer**: `make(chan string, 3)`. O envio só bloqueia quando o buffer enche e o recebimento tira o valor mais antigo. Um buffer pequeno pode reduzir esperas, mas não é substituto de sincronização correta.
6. **Leituras adicionais**: site do livro (headfirstgo.com), A Tour of Go, Effective Go, o blog do Go, a documentação dos pacotes (`encoding/json`, `image`) e o livro *The Go Programming Language*.

### Key Takeaways

- Flags combinadas com `|` são bits ligados num inteiro.
- `switch` de Go não cai no próximo caso.
- `len` de string é em bytes.
