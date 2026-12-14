# Capítulo 8: Building Storage (Structs)

## Core Idea

Slices e maps guardam valores de UM tipo; structs agrupam valores de VÁRIOS tipos em uma unidade nomeada. O capítulo mostra como definir tipos baseados em struct, passá-los por ponteiro, criá-los com literais e compô-los uns dentro dos outros.

## Key Concepts

- **Struct**: `struct { campo1 string; campo2 int }`; campos acessados com o operador ponto (`sub.name`).
- **Defined type**: `type subscriber struct { name string; rate float64 }`. É melhor definir o tipo do que repetir o struct anônimo em variáveis, parâmetros e retornos.
- **Passar por ponteiro**: funções que precisam alterar um struct, ou que recebem structs grandes, devem usar `*subscriber`. O acesso ao campo por ponteiro é o mesmo (`s.rate = 5`), sem desreferência explícita. Parâmetro por valor altera só a cópia.
- **Exportação**: o tipo só sai do pacote se o nome for maiúsculo, e o mesmo vale para cada campo.
- **Literais de struct**: `subscriber{name: "Ana", rate: 4.99}` cria e preenche de uma vez; campos omitidos recebem zero value.
- **Struct dentro de struct**: um campo pode ser outro struct (`Address` em `Employee`), preenchido com literal aninhado.
- **Campos anônimos e embedding**: um campo só com tipo (`Address`) incorpora o struct; os campos do interno são acessados como se fossem do externo (`e.Street`).

## Mental Models

- **Ficha cadastral**: cada campo tem nome e tipo, e a ficha inteira circula como um valor só.
- **Cópia versus original**: por valor passa uma fotocópia; por ponteiro passa o endereço do original.

## Anti-patterns

- Passar struct por valor esperando que a função o modifique.
- Passar struct muito grande por valor em chamadas frequentes.
- Campos com inicial minúscula esperando acesso de outro pacote.

## Code Examples

```go
type Address struct {
	Street, City, State, PostalCode string
}

type Employee struct {
	Name   string
	Salary float64
	Address // anonymous field: embedded
}

func applyRaise(e *Employee, pct float64) {
	e.Salary *= 1 + pct/100
}

func main() {
	e := Employee{Name: "Ana", Salary: 4000, Address: Address{City: "Recife"}}
	applyRaise(&e, 10)
	fmt.Println(e.Name, e.Salary, e.City) // City promoted from Address
}
```

## Key Takeaways

- Use `type X struct {...}` e literais com nomes de campo.
- Ponteiro para mudar ou para evitar cópias grandes.
- Embedding promove campos; para compor comportamento, veja o Cap 10.

## Connects To

- Cap 3 (ponteiros), Cap 9 (métodos em tipos definidos), Cap 10 (encapsulamento), Cap 16 (structs em JSON/arquivos).
- Código de apoio: `chapter8/exercise_struct_pointers1.go`.
