# Capítulo 6: Appending Issue (Slices)

## Core Idea

Slices são coleções que crescem. O capítulo resolve o limite dos arrays com `append`, explica a relação entre slice e array subjacente, usa `os.Args` para argumentos de linha de comando e introduz funções variádicas.

## Key Concepts

- **Tipo e literal**: `var s []int`, `[]int{1, 7, 10}` (sem tamanho). Acesso, `len`, zero values e `range` funcionam como nos arrays.
- **`make`/`append`**: `numbers = append(numbers, x)` devolve a slice (possivelmente nova); sempre atribua o resultado. Uma slice `nil` aceita `append` e é segura para `len` e `range`.
- **Operador de slice**: `s[i:j]` pega os elementos de `i` até `j-1`; `s[:j]`, `s[i:]` e o uso sobre outras slices também valem.
- **Array subjacente**: a slice é uma janela sobre um array. Alterar o array muda a slice e vice-versa; slices derivadas do mesmo array compartilham os dados. Quando falta espaço, `append` copia tudo para um array novo e maior e a slice passa a apontar para ele; a partir daí deixam de compartilhar (o livro diz que isso acontece por baixo dos panos).
- **`os.Args`**: slice de strings com os argumentos do programa; o primeiro é o nome do executável, então use `os.Args[1:]`.
- **Funções variádicas**: `func average(numbers ...float64) float64`; dentro, `numbers` é uma slice. Para passar uma slice existente, use reticências na chamada: `average(nums...)`.

## Mental Models

- **Slice como janela**: não guarda dados, aponta para um array. Duas janelas no mesmo array veem as mesmas mudanças.
- **`append` devolve uma nova visão**: trate como `s = append(s, x)`.

## Anti-patterns

- Chamar `append(s, x)` sem guardar o retorno.
- Assumir que cópias de slices são independentes.
- Dividir pela `len` sem checar se a slice está vazia (divisão por zero em média).

## Code Examples

```go
func average(numbers ...float64) float64 {
	var sum float64
	for _, n := range numbers {
		sum += n
	}
	return sum / float64(len(numbers))
}

func main() {
	var numbers []float64
	for _, arg := range os.Args[1:] {
		n, err := strconv.ParseFloat(arg, 64)
		if err != nil {
			log.Fatal(err)
		}
		numbers = append(numbers, n)
	}
	fmt.Printf("Average: %0.2f\n", average(numbers...))
}
```

Execução: `go run average.go 71.8 56.2 89.5`.

## Armadilha: sub-slice e `append`

Se sobrar capacidade, `append` em uma sub-slice escreve no array original e sobrescreve dados da slice de origem. Para isolar, copie:

```go
orig := []int{1, 2, 3, 4}
sub := orig[:2]
sub = append(sub, 99) // orig is now [1 2 99 4]

safe := make([]int, 2)
copy(safe, orig[:2])
safe = append(safe, 99) // orig unchanged
// or limit capacity: sub := orig[:2:2]
```

## Notas de precisão

O livro não detalha capacidade (`cap`) nem a função `copy`; o exemplo acima é complemento nosso.

## Key Takeaways

- Prefira slices a arrays; cresça com `append` e guarde o resultado.
- Slices compartilham memória: cuidado ao alterar uma derivada.
- Variádicas dão APIs flexíveis (`f(a, b, c)` ou `f(s...)`).

## Connects To

- Cap 5 (arrays), Cap 7 (maps), Cap 8 (slices de structs).
- Código de apoio: `chapter6/average.go`.
