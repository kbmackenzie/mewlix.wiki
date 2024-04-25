Mewlix has a lot of expressions, most of which are composed of other expressions. This document explains the most important ones in depth.

Reading the [operator table](https://github.com/kbmackenzie/mewlix/wiki/Operators) is highly recommended before reading this document!

## Comments
Mewlix's line comments start with two dashes (`--`) and span the rest of the line:

```mewlix
-- This is a line comment!
meow "hello" -- Line comments can come after expressions!
```

Mewlix's block comments are opened with a `~( ^.x.^)>` and closed with a `<(^.x.^ )~`, and can span multiple lines:
```mewlix
~( ^.x.^)>
This is a block comment.
It can span multiple lines.
<(^.x.^ )~
```

## Property Lookup
To look up a key in a box, use the dot (`.`) expression:
```mewlix
mew cat = =^-x-^= [
  name: "charlie",
  coat: "tabby",
]

meow cat.name
-- prints: charlie
```
Alternatively, you can use square brackets (`[]`) for property lookup:
```mewlix
meow cat["coat"]
-- prints: tabby
```
Any expression can go between the square brackets. If the expression results in a value of any type other than a string, the value is **converted to a string**.

When a key isn't found in a box, `nothing` is returned:
```mewlix
mew empty = =^-x-^= []

meow empty.something
-- prints: nothing
```
To check for the existence of a key in a box, use the [`in` operator](https://github.com/kbmackenzie/mewlix/wiki/Operators#in).

## Function Calls
The preferred way to call functions in Mewlix is using a `do` expression, like such:
```mewlix
do f <- x, y, z
```
However, Mewlix also supports calling functions with the function call operator `()`, like such:
```mewlix
f(x, y, z)
```
Explanations for both types of calls can be found below.

### The `do` Expression

A function `sum` that accepts two arguments can be called like this with a `do` expression:
```mewlix
do sum <- a, b
```
In this example, `x` and `y` are arguments passed to the function. Arguments in `do` expressions must appear after the arrow (`<-`), and must be separated by comma.

When calling functions that don't accept any arguments, the arrow can be omitted:
```mewlix
do something
```

The `do` expression is the preferred way to call functions in Mewlix. It shines when chaining function calls and when piping functions with the `|>` operator.

Function chaining becomes more readable:
```mewlix
do h <- c, do g <- b, do f <- a     -- This is equivalent to: h(c,g(b,f(a)))
```
Function pipes with higher order functions also become more readable:
```mewlix
takes std.curry as c

collection |> do c.map <- =^oxo^= (x) -> do action <- x
```

Do keep in mind, however, that the `do` expression treats *everything* to its right as a function argument. 

Thus, to include `do` expressions **between** other expressions, you must wrap it in **parenthesis**:
```mewlix
meow (do sum <- x, y) * z
```
When including multiple function calls in an expression, **using the `()` operator** may be best.

### The `()` Operator

The `()` operator is another way to call functions. It closely resembles what you'd find in C-family languages; in fact, it tries to match the behavior of C's `()` operator.

The syntax is simple: an identifier followed by parenthesis. Arguments go between the parenthesis, separated by a comma:
```mewlix
sum(a, b)
```
When calling functions this way, arguments can be spread across multiple lines:
```mewlix
cat.hunt(
  "bird",
  "bug",
  "tv remote"
)
```
This way of calling functions is best for functions that take many arguments, as you can easily spread them across multiple lines without needing to [escape line ends](https://github.com/kbmackenzie/mewlix/wiki/Whitespace).

## Shelf Expressions
A shelf expression can be used to create a new shelf and initialize it with values:
```mewlix
mew shelf = [1, 2, 3]
```
The values are added **in order** to the shelf, from left to right.

Remember that shelves are a **LIFO** *(last in, first out)* data structure. In the example above, the value `3` is the last one added; thus, `paw at shelf` would give us the value `3`.

To learn more, read the [documentation page on shelves](https://github.com/kbmackenzie/mewlix/wiki/Shelf)!

## Box Expressions (`=^-x-^=`)
A box expression can be used to create a new box and initialize it with values:
```mewlix
mew cat = =^-x-^= [
  name: "charlie",
  coat: "tabby",
  hobbies: ["eating", "sleeping"]
]
```
A box is a collection of key-value pairs. Boxes are **reference types**. Mewlix also supports class-like boxes, called **clowders**. To learn more, read the [documentation page on clowders](https://github.com/kbmackenzie/mewlix/wiki/Clowders)!

## Function Expressions (`=^oxo^=`)
An anonymous function can be created with the `=^oxo^=` expression:
```
mew sum = =^oxo^= (a, b) -> a + b
```
**Note:** The `=^oxo^=` expression is very useful for [kitty trains](https://github.com/kbmackenzie/mewlix/wiki/Kitty-Train)!

## Clowder Instantiation
You can create instances of a clowder with the `new` expression:
```mewlix
mew cat = new Cat()
```
The example above creates a new instance of the clowder `Cat` and implicitly calls its constructor method!

You can pass arguments to a `new` expression when instantiating a clowder:
```mewlix
mew garden = new Garden("cattails", "petunias", "buttercups")
```

To learn more, read the [documentation page on clowders](https://github.com/kbmackenzie/mewlix/wiki/Clowders)

## Yarn Strings
A yarn string is a special string literal that can contain expressions within it. Expressions should be between square brackets:
```mewlix
meow :3"Cats have [10 - 1] lives!"
-- prints: "Cats have 9 lives!"
```
The expressions between square brackets are evaluated at runtime, and their results become part of the string.

## `meow`
The `meow` expression is used to display text on the screen:
```mewlix
meow "Hello world!"
```
The value passed to the `meow` expression is always converted to a string.
The `meow` expression returns the value that was passed to it.

### Implementation
The `meow` expression is special: It behaves differently depending on the **project mode**, as it relies on the template to implement it.

This is how it works across for each project mode:
| Mode     | Description                                             |
|----------|---------------------------------------------------------|
| console  | The `meow` expression writes a new line to the console. |
| graphic  | The `meow` expression writes text to the canvas.        |
| liibrary | No implementation. An exception will be thrown.         |

## `listen`
The `listen` expression is used to read input from the user:
```mewlix
mew input = listen "Enter a number:"
```
The value passed to the `listen` expression is optional. If a value is passed, it's converted to a string and displayed on the screen before asking for input.
The `listen` expression returns the input it reads receives, which will always be a string.

### Implementation
The `listen` expression is special: It behaves differently depending on the **project mode**, as it relies on the template to implement it.

This is how it works across for each project mode:
| Mode     | Description                                                        |
|----------|--------------------------------------------------------------------|
| console  | The `listen` expression prompts the user for input in the console. |
| graphic  | No implementation. An exception will be thrown.                    |
| liibrary | No implementation. An exception will be thrown.                    |
