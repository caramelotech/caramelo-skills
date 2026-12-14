# Padrões de projeto em Go (referência complementar)

Fonte: repositório de código `pi-sin/head-first-design-patterns-in-golang`, que adapta para Go os exemplos do livro **Head First Design Patterns** (outro livro, não coberto por esta skill). Está aqui porque o usuário o indicou como referência de código e porque mostra como as ideias de interfaces, composição e embedding dos capítulos 8 a 11 de Head First Go viram padrões. Os trechos abaixo foram resumidos do repositório; confira lá o código completo.

Pacote do repositório: `module head-first-design-patterns-in-golang`, `go 1.20`. Cada padrão fica numa pasta (`package main`).

## Como Go troca herança por composição

- **Interface no lugar de classe abstrata**: o contrato é uma interface pequena.
- **Embedding no lugar de herança**: `MallardDuck` embute `Duck`, e os métodos de `Duck` são promovidos.
- **Construtor por função**: `NewMallardDuck()` devolve ponteiro com os comportamentos já definidos (Go não tem construtores).
- **Método como valor**: o `aPizzaStore` guarda a função `createPizza` num campo para imitar o método abstrato do Factory Method.

## Padrões do repositório

| Pasta | Padrão | Ideia em Go |
|---|---|---|
| `1_strategy` | Strategy | `Duck` guarda `FlyBehaviour` e `QuackBehaviour` (interfaces); `SetFlyBehaviour` troca o comportamento em tempo de execução |
| `2_observer` | Observer | `Subject` (`RegisterObserver`, `RemoveObserver`, `NotifyObservers`) e `Observer` (`Update(temp, humidity, pressure)`); `WeatherData` mantém a lista |
| `3_decorator` | Decorator | `Beverage` (`Cost`, `GetDescription`) é embrulhada por `Milk`, `Mocha`, `Soy`, cada uma somando custo e descrição da bebida interna |
| `4_1_simple_factory` | Simple Factory | `simplePizzaFactory.createPizza(tipo)` com `switch` devolvendo `(iPizza, error)`; erro para tipo inválido |
| `4_2_factory` | Factory Method | `iPizzaStore` com `orderPizza` (prepara, assa, corta, embala) e `createPizza` específico de cada loja |
| `5_command` | Command | `iCommand` com `execute()`; `lightOnCommand` guarda o receptor; `remoteControl.setCommand(slot, on, off)` |
| `6_1_adaptor` | Adapter | `turkeyAdapter` guarda um `turkey` e implementa `quack()` chamando `gobble()` |
| `6_2_facade` | Facade | `homeTheaterFacade` compõe amplificador, DVD, projetor, luzes, tela e pipoqueira atrás de métodos simples |

## Exemplo (Strategy)

```go
type FlyBehaviour interface{ Fly() }

type FlyWithWings struct{}

func (FlyWithWings) Fly() { fmt.Println("I'm flying!") }

type Duck struct {
	flyBehaviour FlyBehaviour
}

func (d Duck) PerformFly()                  { d.flyBehaviour.Fly() }
func (d *Duck) SetFlyBehaviour(fb FlyBehaviour) { d.flyBehaviour = fb }
```

## Exemplo (Decorator)

```go
type Beverage interface {
	Cost() float64
	GetDescription() string
}

type Mocha struct{ beverage Beverage }

func NewMocha(b Beverage) Beverage { return &Mocha{beverage: b} }
func (m *Mocha) Cost() float64      { return 0.2 + m.beverage.Cost() }
func (m *Mocha) GetDescription() string {
	return m.beverage.GetDescription() + ", Mocha"
}
```

Uso: `b := NewMocha(NewMocha(NewEspresso()))`.

## Notas

- O repositório é um porte da comunidade, não do livro original; alguns nomes mantêm a influência de Java (`GetDescription`, "classes"). Em Go idiomático prefira `Description()` (sem `Get`, veja Cap 10).
- Cobre apenas 8 padrões (Strategy, Observer, Decorator, Simple Factory, Factory Method, Command, Adapter, Facade). O livro original tem mais.
