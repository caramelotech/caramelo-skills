# Capítulo 5: On the List (Arrays)

## Core Idea

Arrays guardam uma coleção de valores de um mesmo tipo, com tamanho fixo. O capítulo os usa para calcular soma e média e para ler números de um arquivo texto, e termina mostrando o limite do tamanho fixo (que motiva as slices do capítulo 6).

## Key Concepts

- **Declaração**: `var notes [3]int`; o tamanho faz parte do tipo (`[3]int` e `[4]int` são tipos diferentes).
- **Acesso**: índice entre colchetes, começando em 0 (`notes[0]`). Índice inválido em tempo de execução causa `panic`.
- **Zero values**: cada elemento começa com o zero value do seu tipo.
- **Literais**: `[3]int{4, 9, 6}`. (Fora do livro: `[...]string{"a", "b"}` deixa o compilador contar os elementos.)
- **`len(arr)`** devolve o tamanho.
- **`for i, v := range arr`**: forma segura de percorrer; troque índice ou valor por `_` quando não precisar.
- **Soma e média**: acumule em `float64` e divida por `float64(len(arr))` (conversão necessária).
- **Ler arquivo**: `os.Open` devolve `*os.File`; `bufio.NewScanner(file)` com `Scan()` (avança uma linha, devolve bool) e `Text()` (a linha como string); chame `file.Close()` e confira `scanner.Err()`.
- **Limite**: um array de tamanho fixo só processa a quantidade que foi declarada.

## Mental Models

- **Gaveteiro de tamanho fixo**: cada gaveta tem um número; você não adiciona gavetas.
- **`range` em vez de contador manual**: evita erros de limite (off-by-one).

## Anti-patterns

- Percorrer com `for i := 0; i <= len(arr); i++` (erro de limite).
- Esquecer de fechar o arquivo ou de checar `scanner.Err()`.
- Dividir inteiro por inteiro quando se quer média decimal.

## Code Examples

```go
func main() {
	file, err := os.Open("data.txt")
	if err != nil {
		log.Fatal(err)
	}
	var numbers [3]float64
	i := 0
	scanner := bufio.NewScanner(file)
	for scanner.Scan() {
		numbers[i], err = strconv.ParseFloat(scanner.Text(), 64)
		if err != nil {
			log.Fatal(err)
		}
		i++ // panics if the file has more than 3 lines
	}
	if err = file.Close(); err != nil {
		log.Fatal(err)
	}
	var sum float64
	for _, n := range numbers {
		sum += n
	}
	fmt.Printf("Average: %0.2f\n", sum/float64(len(numbers)))
}
```

## Key Takeaways

- Arrays têm tamanho fixo e fazem parte do tipo; na prática use slices (Cap 6).
- `for...range` é o jeito idiomático de iterar.
- Todo recurso aberto (arquivo) deve ser fechado e todo erro conferido.

## Connects To

- Cap 6 (slices resolvem o tamanho fixo), Cap 7 (maps), Cap 12 (`defer` para fechar arquivos).
- Código de apoio: `chapter5/readfile.go`, `chapter5/average.go`.
