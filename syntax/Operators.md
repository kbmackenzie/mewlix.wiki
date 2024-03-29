All of Mewlix's operators are explained in this simple table:

| Operator     | Type    | Description                                                                    |
|--------------|---------|--------------------------------------------------------------------------------|
| paw at       | prefix  | Asks for the type of its operand.                                              |
| claw at      | prefix  | Asks for the pairs of keys and values in a box.                                |
| ...?         | postfix | Asks the length of its operand. Works on shelves, strings and boxes. **O(n)**. |
| peek         | prefix  | Looks at the item at the top of a shelf. **O(1)**.                             |
| push         | infix   | Pushes an item to the top of a shelf. **O(1)**.                                |
| pop          | prefix  | Removes an item from the top of a shelf. **O(1)**.                             |
| ..           | infix   | Concatenate strings. Always converts its operands to strings. **O(n)**.        |
| ^            | infix   | Power operator.                                                                |
| -            | prefix  | Unary negation operator.                                                       |
| not          | prefix  | Boolean negation operator. Always converts its operand to a boolean.           |
| \*           | infix   | Multiplication operator.                                                       |
| /            | infix   | Division operator.                                                             |
| %            | infix   | Modulo operator.                                                               |
| +            | infix   | Addition operator.                                                             |
| -            | infix   | Subtraction operator.                                                          |
| <=, >=, <, > | infix   | Comparison operators. See [this section](#comparison) to learn more.           |
| ==           | infix   | Equality operator. Always performs strict comparisons.                         |
| !=           | infix   | Inverse equality operator.                                                     |
| and          | infix   | Boolean 'and' operator. Short-circuits.                                        |
| or           | infix   | Boolean 'or' operator. Short-circuits.                                         |
| nand         | infix   | Boolean 'nand' operator. Short-circuits. See [this section](#nand-and-nor).    |
| nor          | infix   | Boolean 'nor' operator. Short-circuits. See [this section](#nand-and-nor).     |
| if/else      | ternary | Ternary operator. See [this section](#ternary-operator).                       |
| \|>          | infix   | Function pipe operator. See [this section](#function-pipes).                   |
| :>           | infix   | Function composition operator. See [this section](#function-composition).      |

And operator precedence is as follows:

## Function Composition (`:>`)
The left-associative function composition operator (`:>`) creates a new function by composing two functions.

The expression `f :> g` is equivalent to `=^oxo^= (x) => g(f(x))`.

It's similar to Haskell's [>>>](https://hackage.haskell.org/package/base-4.19.1.0/docs/Control-Arrow.html#v:-62--62--62-) function.

## Function Pipes (`|>`)
The left-associative function application operator (`|>`), also known as the *piping* operator, applies a function to a value. It's best explained by example:
```mewlix
x |> f
```
In this example, the function `f` is applied to the value `x`. It's equivalent to `f(x)`.

That example is too simple, however. Function pipes really shine on longer chains of function calls: The confusing expression `h(g(f(x)))` is better represented with pipes: `x |> f |> g |> h`. Both expressions are equivalent.

It's simular to Haskell's [&](https://hackage.haskell.org/package/base-4.19.1.0/docs/Data-Function.html#v:-38-) function and F#'s [|>](https://learn.microsoft.com/en-us/dotnet/fsharp/language-reference/symbol-and-operator-reference/#function-symbols-and-operators) operator.

**Note:** Function pipes are more easily written with curried functions. To learn about currying in Mewlix, read the documentation page on [kitty trains](https://github.com/KBMackenzie/mewlix/wiki/Kitty-Train)!

## Comparison
In Mewlix, the comparison operators `<`, `>`, `<=` and `>=` **only work** on **strings, numbers and booleans**. You cannot compare values of any other type with these operators.

Additionally, comparison can only happen between two values of **the same type**!

Any attempt to compare two values of different types and/or values of non-comparable types (`shelf` values) will lead to an exception being thrown.

```mewlix
2 > 1           -- true
8 < 4           -- false

"ab" > "aa"     -- true
"cd" < "ab"     -- false

true  > false   -- true
false > true    -- false
```

## Ternary Operator
The conditional operator, also known as the *ternary operator*, is better understood by example:
```mewlix
x if condition else y
```
In that example, `condition` is evaluated first, and if its value is *truthy*, `x` is evaluated and returned; otherwise, `y` is evaluated and returned.

The conditional operator **short-circuits**: In the example given, when `condition` is truthy, `y` is never evaluated, and when `condition` is *falsey*, `x` is never evaluated.

It works similarly to the ternary operator `?/:` in C-family languages.

## `nand` and `nor`
In addition to the usual `and` and `or` boolean operators, Mewlix includes a `nand` and a `nor` operator. They have lower precedence than the `and` and `or` operators.

As the [NAND](https://en.wikipedia.org/wiki/Sheffer_stroke) and [NOR](https://en.wikipedia.org/wiki/Logical_NOR) operators have the property of [functional completeness](https://en.wikipedia.org/wiki/Functional_completeness), any boolean expression can be rewritten with only `NAND` / only `NOR` operations.

... You *shouldn't.*

... But you *can*:

```mewlix
meow (x and y) == ((x nand y) nand (x nand y))
-- prints: true
```
