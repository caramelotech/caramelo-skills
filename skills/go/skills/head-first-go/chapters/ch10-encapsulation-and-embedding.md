# Capítulo 10: Keep It to Yourself (Encapsulation and Embedding)

## Core Idea

Proteger dados contra valores inválidos escondendo campos e expondo setters e getters, e reaproveitar comportamento incorporando um tipo dentro de outro. O exemplo é um pacote `calendar` com `Date` (ano, mês, dia validados) e `Event` (título e data).

## Key Concepts

- **O problema**: campos exportados podem receber qualquer valor (mês 14, dia 0). Chamar `date.Month = 14` é aceito.
- **Setters**: métodos `SetX` que validam e devolvem `error` (`SetMonth` rejeita fora de 1 a 12). Precisam de receptor ponteiro porque alteram o struct.
- **Encapsulamento**: tornar os campos não exportados (inicial minúscula) para que só o código do mesmo pacote os acesse. Em Go o encapsulamento é por **pacote**, não por classe.
- **Getters**: nomeados só com o nome do campo (`Month()`), sem prefixo `Get` (convenção de Go).
- **Embedding**: colocar `Date` como campo anônimo em `Event`. Os métodos exportados de `Date` são promovidos e chamados como `event.Year()`.
- **Limite da promoção**: campos e métodos não exportados do tipo incorporado não são promovidos a outros pacotes.
- **Encapsular também o título**: `Event` usa `title` privado com `Title()` e `SetTitle()` (com validação do tamanho do título, contado com `utf8.RuneCountInString`, pois o livro nota que antes não havia limite).

## Mental Models

- **Portaria do pacote**: quem está fora só entra pelos métodos exportados, que fazem a checagem.
- **Composição no lugar de herança**: Go incorpora tipos e promove métodos; não há herança de classes.

## Anti-patterns

- Campos exportados em tipos com regras de validade.
- Getters com prefixo `Get` (`GetName`).
- Setter com receptor por valor (altera uma cópia e não faz nada).
- Esperar que o embedding exponha o que o tipo interno escondeu.

## Code Examples

```go
package calendar

import "errors"

type Date struct {
	year, month, day int
}

func (d *Date) SetMonth(month int) error {
	if month < 1 || month > 12 {
		return errors.New("invalid month")
	}
	d.month = month
	return nil
}

func (d *Date) Month() int { return d.month }

type Event struct {
	title string
	Date // embedded: its exported methods are promoted
}
```

Uso: `e := calendar.Event{}; e.SetMonth(5); fmt.Println(e.Month())`.

## Key Takeaways

- Esconda campos que precisam de regra e exponha métodos validados.
- Setter com ponteiro e erro; getter sem `Get`.
- Embedding promove os métodos exportados do tipo interno.

## Connects To

- Cap 4 (exportação por pacote), Cap 8 (embedding), Cap 9 (receptor ponteiro), Cap 11 (interfaces sobre métodos promovidos).
