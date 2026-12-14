# Cheatsheet

## Qual estrutura de dados?

| Preciso de | Use | Cap |
|---|---|---|
| Lista de tamanho fixo e conhecido | Array `[N]T` | 5 |
| Lista que cresce | Slice `[]T` + `append` | 6 |
| Buscar por rótulo, contar | Map `map[K]V` | 7 |
| Vários campos de tipos diferentes | Struct | 8 |
| Grandeza com unidade, métodos próprios | Tipo definido | 9 |
| Aceitar vários tipos com os mesmos métodos | Interface | 11 |

## Valor ou ponteiro?

| Situação | Escolha |
|---|---|
| Função/método só lê um valor pequeno | Valor |
| Precisa alterar o original | Ponteiro (`*T`, receptor ponteiro) |
| Struct grande, chamadas frequentes | Ponteiro |
| Setter | Sempre receptor ponteiro |
| Tipo mistura os dois receptores | Evite; escolha um |

## Erro, panic ou log.Fatal?

| Caso | Faça |
|---|---|
| Falha prevista (arquivo ausente, entrada inválida) | Devolva `error` |
| Programa pequeno, sem como seguir | `log.Fatal(err)` |
| Estado impossível, bug de programação | `panic` |
| Quer limpar e seguir após panic | `defer` + `recover` |
| Recurso aberto | `defer x.Close()` logo após abrir |

## Zero values

| Tipo | Zero value |
|---|---|
| int, float64 | `0` |
| string | `""` |
| bool | `false` |
| slice, map, ponteiro, interface, error | `nil` |
| struct | cada campo no seu zero value |

## Verbos do `Printf`

| Verbo | Saída |
|---|---|
| `%v` / `%#v` | Valor / como no código Go |
| `%T` | Tipo |
| `%d` `%f` `%s` `%t` | Inteiro, float, string, bool |
| `%.2f` | Duas casas decimais |
| `%12s` | String com largura mínima 12 |
| `%q` | String entre aspas |

## Comandos `go`

| Comando | Faz |
|---|---|
| `go fmt` | Formata |
| `go run arquivo.go` | Compila e roda |
| `go build` | Gera o executável |
| `go install` | Compila e instala |
| `go test` / `go test -v` / `go test -run Nome` | Testes |
| `go doc pacote` | Documentação |
| `go mod init caminho` | Cria módulo (Go moderno) |

## Regras que o compilador impõe

- Import não usado e variável não usada não compilam.
- Tipos diferentes não se misturam sem conversão.
- Função com retorno deve terminar em `return`.
- Sem parênteses em `if` e `for`; sem ponto e vírgula.
- Inicial maiúscula = exportado.

## Smells

- `_` ignorando um `error`.
- `:=` dentro de bloco quando a variável é usada fora.
- `append` sem guardar o resultado.
- Atribuir em map `nil`.
- `time.Sleep` para sincronizar goroutines.
- Campos exportados em tipo com regras de validade.
- `text/template` em HTML.
