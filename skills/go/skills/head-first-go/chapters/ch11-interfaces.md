# Capítulo 11: What Can You Do? (Interfaces)

## Core Idea

Interfaces descrevem o que um valor sabe fazer (seus métodos), não o que ele é. Permitem escrever uma função que aceita vários tipos concretos, desde que tenham os métodos necessários. O satisfazer é automático.

## Key Concepts

- **Problema**: tipos diferentes com os mesmos métodos (por exemplo `Whistle` e `Horn` com `MakeSound`) não podem ser passados à mesma função tipada.
- **Definição**: `type NoiseMaker interface { MakeSound() }`, listando nomes, parâmetros e retornos esperados.
- **Tipo concreto x interface**: o concreto diz o que o valor é e onde seus dados vivem; a interface é um tipo abstrato que só diz o que ele pode fazer.
- **Satisfação implícita**: basta ter todos os métodos com assinaturas exatas, sem palavra `implements`. Um tipo pode ter métodos extras e satisfazer várias interfaces.
- **Restrição**: numa variável de tipo interface só se chamam os métodos da interface.
- **Type assertion**: `robot, ok := noiseMaker.(Robot)` recupera o tipo concreto. Sem o `ok`, falha com panic; com `ok`, devolve zero value e `false`.
- **`error`**: é uma interface com o método `Error() string`; qualquer tipo com esse método (por exemplo `OverheatError`) serve como erro.
- **`fmt.Stringer`**: interface com `String() string`; `fmt.Println` a usa para exibir valores do tipo.
- **Interface vazia** (`interface{}`, hoje `any`): satisfeita por qualquer tipo.

## Mental Models

- **Contrato de capacidade**: "preciso de algo que `Play()` e `Stop()`", sem me importar com a marca.
- **Duck typing verificado em compilação**: se anda e grasna como pato, serve, mas o compilador confere.

## Anti-patterns

- Interfaces grandes demais, com métodos que o consumidor não usa.
- Type assertion sem o `ok`.
- Usar `interface{}` quando uma interface pequena resolve.
- Esperar que um tipo com receptor ponteiro satisfaça a interface como valor (apenas `*T` tem o método).

## Code Examples

```go
type Player interface {
	Play(song string)
	Stop()
}

type TapePlayer struct{ Batteries string }

func (t TapePlayer) Play(song string) { fmt.Println("Playing", song) }
func (t TapePlayer) Stop()            { fmt.Println("Stopped!") }

func playList(device Player, songs []string) {
	for _, song := range songs {
		device.Play(song)
	}
	device.Stop()
	if tp, ok := device.(TapePlayer); ok { // type assertion
		tp.Batteries = "AA"
	}
}
```

## Key Takeaways

- Defina a interface onde ela é consumida, com poucos métodos.
- Sempre `v, ok := x.(T)`.
- `error` e `Stringer` são as interfaces mais usadas.

## Connects To

- Cap 9 (métodos), Cap 10 (métodos promovidos contam), Cap 12 (erros como valores), Cap 14 (interfaces ajudam a testar).
