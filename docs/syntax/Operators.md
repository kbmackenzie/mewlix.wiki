All of Mewlix's operators are explained in this simple table:

| Operator          | Type    | Description                                                                    |
|-------------------|---------|--------------------------------------------------------------------------------|
| look closely at   | prefix  | Asks for the type of its operand. See [this section](#look-closely-at).        |
| is                | infix   | Asks if a box is an instance of a clowder. See [this section](#is).            |
| claw at           | prefix  | Asks all key-value pairs in a box as a shelf. See [this section](#claw-at).    |
| ...?              | postfix | Asks length of shelf or string. **O(1)**. See [this section](#length-).        |
| paw at            | prefix  | Looks at the item at the top of a shelf. **O(1)**.                             |
| push              | infix   | Pushes an item to the top of a shelf. **O(1)**.                                |
| knock over        | prefix  | Removes an item from the top of a shelf. **O(1)**.                             |
| ..                | infix   | Concatenate strings. Always converts its operands to strings. **O(n)**.        |
| in                | infix   | Asks if a value is contained in another. See [this section](#in).              |
| ^                 | infix   | Power operator.                                                                |
| - (unary)         | prefix  | Unary minus operator; negates a numeric value.                                 |
| + (unary)         | prefix  | Unary plus operator; [does nothing, but type-checks its operand](#unary-plus). |
| not               | prefix  | Boolean negation operator. Always converts its operand to a boolean.           |
| \*                | infix   | Multiplication operator.                                                       |
| /                 | infix   | Division operator.                                                             |
| //                | infix   | Floor division operator.                                                       |
| %                 | infix   | Modulo operator. See [this section](#modulo-).                                 |
| +                 | infix   | Addition operator.                                                             |
| -                 | infix   | Subtraction operator.                                                          |
| <=, >=, <, >      | infix   | Comparison operators. See [this section](#comparison) to learn more.           |
| ==                | infix   | Equality operator. Always performs strict comparisons.                         |
| !=                | infix   | Inverse equality operator.                                                     |
| and               | infix   | Boolean 'and' operator. Short-circuits.                                        |
| or                | infix   | Boolean 'or' operator. Short-circuits.                                         |
| nand              | infix   | Boolean 'nand' operator. Short-circuits. See [this section](#nand-and-nor).    |
| nor               | infix   | Boolean 'nor' operator. Short-circuits. See [this section](#nand-and-nor).     |
| if/else           | ternary | Ternary operator. See [this section](#ternary-operator).                       |
| \|>               | infix   | Function pipe operator. See [this section](#function-pipes-).                  |
| :>                | infix   | Function composition operator. See [this section](#function-composition-).     |

### Operator Precedence
A list of operators in order of precedence, from highest to lowest, can be found below.
**Note:** Operators with the same precedence are separated with a vertical bar (`|`).
```
. | [] | ()
look closely at | is | claw at | ...?
paw at | push | knock over
.. | in
^
+ (unary) | - (unary) | not
* | / | // | %
+ | -
<= | >= | < | >
== | !=
and
or
nand
nor
if/else
|>
:>
```

## Function Composition (`:>`)
The left-to-right function composition operator (`:>`) creates a new function by composing two functions.

The expression `f :> g` is equivalent to `=^oxo^= (x) -> g(f(x))`.

It's similar to Haskell's [>>>](https://hackage.haskell.org/package/base-4.19.1.0/docs/Control-Arrow.html#v:-62--62--62-) function.

## Function Pipes (`|>`)
The left-associative function application operator (`|>`), also known as the *piping* operator, applies a function to a value. It's best explained by example:
```mewlix
x |> f
```
In this example, the function `f` is applied to the value `x`. It's equivalent to `f(x)`.

That example is too simple, however. Function pipes really shine on longer chains of function calls: The confusing expression `h(g(f(x)))` is better represented with pipes: `x |> f |> g |> h`. Both expressions are equivalent.

It's simular to Haskell's [&](https://hackage.haskell.org/package/base-4.19.1.0/docs/Data-Function.html#v:-38-) function and F#'s [|>](https://learn.microsoft.com/en-us/dotnet/fsharp/language-reference/symbol-and-operator-reference/#function-symbols-and-operators) operator.

**Note:** Function pipes are more easily written with curried functions. To learn about currying in Mewlix, read the documentation page on [kitty trains](https://github.com/kbmackenzie/mewlix/wiki/Kitty-Train)!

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

## Length (`...?`)
The postfix operator `...?` returns the **length** of a shelf or a string. It has **O(1)** time complexity for both.

```mewlix
mew shelf = ["banana", "guava", "apple"]

meow shelf...?
-- prints: 3
```

If its operand isn't a shelf nor a string, an exception is thrown.

## `in`
The `in` operator asks if its left operand is contained in its right operand. It always returns a boolean.

It behaves differently based on the **type** of its right operand:
| Type   | Behavior of `in`                                                                                       |
|--------|--------------------------------------------------------------------------------------------------------|
| shelf  | Asks whether the shelf contains the value in the left operand.                                         |
| string | Given the left operand is a string, asks whether the left operand is a substring of the right operand. |
| box    | Given the left operand is a string, asks whether the string in the left operand is a key in the box.   |
| ...    | Throws an exception for any other type.                                                                |

## `is`
The `is` operator asks whether its left operand is an instance of the clowder in the right operand. It always returns a boolean.
```mewlix
meow (bird is Cat)
-- prints: false
```
It always returns a boolean value.

## Unary Plus
The unary plus (`+`) operator expects a number as operand. It does nothing by default other than **type-check** its operand to ensure it's a number.

It can, thus, be used as a simple way to **assert** a value is a number:
```mewlix
+x  -- Throws an exception if 'x' isn't a number.

-- It has a similar effect to this assertion:
assert look closely at x == "number"
```
The one advantage of unary plus over `assert` is a more helpful error code—as `assert` errors will always have the type `CatOnComputer` regardless of the condition.

**Note:** The unary plus operator does not perform any type conversion of any form. To convert a value to number, use the standard library function [`std.slap`](https://github.com/kbmackenzie/mewlix/wiki/std#stdslap).

## Modulo (`%`)
The modulo (`%`) operator performs, as you might imagine, a [modulo](https://en.wikipedia.org/wiki/Modulo) operation.

It's slightly different from the module operator found in languages like C and JavaScript: While C's modulo operator's result always has the same sign as the *dividend*, an accurate modulo operation's result always has the same sign as the divisor. You can read more about the topic [here](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Operators/Remainder#description)!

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

## `look closely at`
The `look closely at` operator allows you to inspect the **type** of a value at runtime:
```mewlix
look closely at ":3" |> std.meowf
-- prints: string
```
It returns a string representation of the type.

The string returned for each type can be found in the table below:
| Type     | String           |
|----------|------------------|
| number   | `"number"`       |
| string   | `"string"`       |
| boolean  | `"boolean"`      |
| shelf    | `"shelf"`        |
| box      | `"box"`          |
| function | `"function"`     |
| nothing  | `"nothing"`      |
| ...      | `"unrecognized"` |

## `claw at`
The `claw at` expression retrieves the key-value pairs of a box and returns them as a shelf of tuple-like boxes:
```mewlix
mew fruits = =^-x-^= [ banana: "yellow", apple: "red" ]

claw at fruits |> std.meowf
-- prints: [ =^-x-^= [ key: "banana", value: "yellow" ], =^-x-^= [ key: "apple", value: "red" ] ]
```
The operation is **O(n)**, and can be a little costly for big objects due to how many boxes are created.

When `claw at` is used with any value that isn't a box, it throws an exception.
