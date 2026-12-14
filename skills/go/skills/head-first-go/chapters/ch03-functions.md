# Capítulo 3: Call Me (Functions)

## Core Idea

Declarar funções próprias com parâmetros e retornos, devolver erro como segundo valor e entender que Go passa tudo por valor, o que leva aos ponteiros. O exemplo condutor é uma calculadora de tinta (`paintNeeded`) que começa repetitiva e termina limpa e com tratamento de erro.

## Key Concepts

- **Formatação com `Printf` e `Sprintf`**: `Sprintf` devolve a string em vez de imprimir. Verbos: `%f` ponto flutuante, `%d` inteiro, `%s` string, `%t` bool, `%v` qualquer valor, `%#v` como apareceria no código Go (revela string vazia, tab e newline), `%T` tipo, `%%` porcentagem literal. `Printf` não adiciona `\n`.
- **Largura**: `%12s` preenche até 12 caracteres; `%.2f` arredonda para 2 casas sem preenchimento; `%6.2f` define largura total e casas. Aritmética de ponto flutuante é ligeiramente imprecisa em qualquer linguagem, então arredonde só na exibição.
- **Declaração**: `func nome(param tipo, ...) tipoRetorno { ... }`. Dentro do mesmo pacote chama-se sem prefixo de pacote. Mesmas regras de nome das variáveis (inicial maiúscula exporta).
- **Parâmetros são cópias** (pass-by-value). Variáveis declaradas dentro da função só existem nela; variáveis de pacote são visíveis em todas as funções.
- **Retorno**: o tipo vem depois dos parâmetros; `return` encerra a função; função com retorno deve terminar com `return`; o tipo retornado precisa bater com o declarado.
- **Erros**: valor `error` é qualquer coisa com método `Error() string`. Crie com `errors.New("msg")` ou `fmt.Errorf("fmt %v", x)`. Múltiplos retornos: `func f(...) (float64, error)`; parênteses obrigatórios com mais de um retorno; retornos nomeados servem como documentação.
- **Convenção de erro**: valida os argumentos no começo e faz `return 0, err` cedo; em sucesso `return valor, nil`. Os outros valores devolvidos junto de um erro são não confiáveis e devem ser ignorados. Sempre teste `err != nil`.
- **Ponteiros**: `&x` é o endereço, tipo `*int` lê-se "ponteiro para int", `*p` lê-se o valor em `p` e também atribui (`*p = 8`). Funções podem devolver ponteiro para variável local com segurança. Para alterar o original, o parâmetro vira ponteiro e o chamador passa `&amount`.

## Mental Models

- **Endereço da casa**: um ponteiro é o endereço de uma variável; quem tem o endereço consegue chegar ao valor e alterá-lo.
- **Fail early**: guardas no início da função, depois o caminho feliz.
- **Retorno em vez de efeito**: a função devolve o valor (`paintNeeded` retorna litros) e quem chama decide imprimir, somar ou descartar.

## Anti-patterns

- Funções que imprimem o resultado em vez de devolvê-lo.
- Usar o primeiro valor de retorno quando `err != nil`.
- Esperar que alterar o parâmetro altere a variável do chamador.
- Passar valor onde a função espera ponteiro (erro de compilação).

## Code Examples

```go
func paintNeeded(width, height float64) (float64, error) {
	if width < 0 {
		return 0, fmt.Errorf("a width of %0.2f is invalid", width)
	}
	if height < 0 {
		return 0, fmt.Errorf("a height of %0.2f is invalid", height)
	}
	area := width * height
	return area / 10.0, nil
}

func double(number *int) {
	*number *= 2 // changes the caller's variable
}

func main() {
	amount, err := paintNeeded(4.2, -3.0)
	if err != nil {
		fmt.Println(err)
		return
	}
	fmt.Printf("%0.2f liters needed\n", amount)

	n := 4
	double(&n)
	fmt.Println(n) // 8
}
```

## Key Takeaways

- Retorne valores e erros; deixe o chamador decidir o que fazer.
- Cada parâmetro é uma cópia; use ponteiro para mudar o original.
- `%v` e `%#v` são ótimos para depurar.

## Connects To

- Cap 2 (erros e escopo), Cap 4 (organizar funções em pacotes), Cap 8 (ponteiros com structs), Cap 9 (métodos com receptor ponteiro), Cap 12 (`panic` e `recover`).
- Código de apoio: `chapter3/paint.go` e `chapter3/exercise_pointers.go`.
