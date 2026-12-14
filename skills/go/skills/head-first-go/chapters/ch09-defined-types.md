# Capítulo 9: You're My Type (Defined Types)

## Core Idea

Tipos definidos dão significado e segurança a valores básicos (litros, galões, milílitros) e permitem anexar métodos. O livro parte de uma história de confusão de unidades (Steve abastece 10 galões, mas a bomba vende litros e o carro para no meio do caminho) para mostrar como o sistema de tipos evita misturar unidades por engano.

## Key Concepts

- **Tipo definido**: `type Liters float64`. Converter exige `Liters(1.5)`; um valor de outro tipo não pode ser atribuído a uma variável `Liters`, mesmo com o mesmo tipo subjacente.
- **Operadores**: o tipo herda os operadores do tipo subjacente (`+ - * / == < >`); também funciona com literais (`Gallons(10.0) + 2.3`), mas não com outro tipo definido (`Gallons + Liters` é erro).
- **Conversão errada silenciosa**: `Gallons(liters)` apenas reinterpreta o número; é preciso converter a unidade de verdade (multiplicar pelo fator).
- **Funções de conversão**: funcionam, mas os nomes viram `LitersToGallons`, `MillilitersToGallons` etc.
- **Métodos**: `func (m Milliliters) ToGallons() Gallons`; o **receptor** vem entre parênteses antes do nome. Chamada: `Milliliters(500).ToGallons()`.
- **Mesmo nome em tipos diferentes**: duas funções com o mesmo nome no pacote são proibidas, mas métodos de mesmo nome em tipos diferentes são permitidos.
- **Só no próprio pacote**: métodos só podem ser definidos em tipos declarados no mesmo pacote.
- **Receptor é cópia**: para que o método altere o valor, use receptor ponteiro (`func (m *Number) Double()`).

## Mental Models

- **Etiqueta de unidade**: o tipo marca de que grandeza é o número, e o compilador impede somar maçã com laranja.
- **Método como função com dono**: o receptor é só o primeiro parâmetro com sintaxe especial.

## Anti-patterns

- Usar `float64` puro para grandezas com unidades diferentes.
- Converter entre unidades apenas com `Tipo(valor)`.
- Receptor por valor em método que deveria alterar o estado.
- Misturar receptores por valor e ponteiro no mesmo tipo.

## Code Examples

```go
type Liters float64
type Gallons float64

func (l Liters) ToGallons() Gallons {
	return Gallons(l * 0.264)
}

// pointer receiver: modifies the original
type Number int

func (n *Number) Double() { *n *= 2 }

func main() {
	fmt.Printf("%0.1f gallons\n", Liters(40).ToGallons())
	n := Number(4)
	n.Double() // Go takes &n automatically
	fmt.Println(n)
}
```

## Key Takeaways

- Tipos definidos tornam o código autoexplicativo e seguro.
- Converta unidades com métodos, não com casts.
- Receptor ponteiro para modificar, valor para só ler.

## Connects To

- Cap 3 (ponteiros), Cap 8 (struct como tipo definido), Cap 10 (encapsulamento), Cap 11 (interfaces são conjuntos de métodos).
