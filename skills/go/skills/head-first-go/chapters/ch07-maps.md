# Capítulo 7: Labeling Data (Maps)

## Core Idea

Maps associam chaves a valores. O exemplo é a contagem de votos de uma eleição: ler nomes de um arquivo e contar quantas vezes cada nome aparece, primeiro do jeito difícil com slices e depois com um map.

## Key Concepts

- **Declaração**: `var m map[string]int` informa os tipos de chave e valor. O zero value de um map é `nil`; é preciso criar com `make(map[string]int)` antes de atribuir.
- **Literal**: `map[string]int{"a": 2, "b": 3}`.
- **Atribuir e ler**: `m["chave"] = 12`; `m["chave"]`. Chave ausente devolve o zero value do tipo do valor.
- **Idioma "comma ok"**: `value, ok := m["c"]`; `ok` diz se a chave foi atribuída. Para só testar existência: `_, ok := m["c"]`.
- **Remover**: `delete(m, "b")`.
- **Iterar**: `for key, value := range m`. A ordem não é garantida (varia a cada execução).
- **Contar**: `counts[name]++` funciona porque a chave ausente começa no zero value.
- **Maps e zero values**: distinguir "valor zero guardado" de "chave inexistente" exige o `ok`.

## Mental Models

- **Dicionário**: busca por rótulo em vez de posição.
- **Zero value como contador inicial**: tira a necessidade de inicializar cada chave.

## Anti-patterns

- Atribuir em um map `nil` (causa panic).
- Depender da ordem de iteração.
- Tratar o zero value como "não existe" sem usar o `ok`.
- Contar com duas slices paralelas (nomes e contagens) quando um map resolve.

## Code Examples

```go
func main() {
	counts := make(map[string]int)
	file, err := os.Open("votes.txt")
	if err != nil {
		log.Fatal(err)
	}
	defer file.Close()
	scanner := bufio.NewScanner(file)
	for scanner.Scan() {
		counts[scanner.Text()]++
	}
	for name, count := range counts {
		fmt.Printf("Votes for %s: %d\n", name, count)
	}
	if _, ok := counts["Ana"]; !ok {
		fmt.Println("Ana has no votes")
	}
}
```

## Notas de precisão

Para saída determinística, extraia as chaves para uma slice e ordene com `sort.Strings`. Maps não são seguros para escrita concorrente (veja Cap 13).

## Key Takeaways

- `make` antes de usar; `comma ok` para saber se a chave existe.
- `m[k]++` é o jeito curto de contar.
- Não conte com a ordem do `range`.

## Connects To

- Cap 6 (slices), Cap 8 (structs como valores de map), Cap 12 (`defer`).
