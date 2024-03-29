Mewlix has a lot of expressions, most of which are composed of other expressions. This document explains the most important ones in depth.

Reading the [operator table](https://github.com/KBMackenzie/mewlix/wiki/Operators) is highly recommended before reading this document!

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

## Shelf Expressions
A shelf expression can be used to create a new shelf and initialize it with values:
```mewlix
mew shelf = [1, 2, 3]
```
The values are added **in order** to the shelf, from left to right.

Remember that shelves are a **LIFO** *(last in, first out)* data structure. In the example above, the value `3` is the last one added; thus, `peek shelf` would give us the value `3`.

To learn more, read the [documentation page on shelves](https://github.com/KBMackenzie/mewlix/wiki/Shelf)!

## Box Expressions (`=^-x-^=`)
A box expression can be used to create a new box and initialize it with values:
```mewlix
mew cat = =^-x-^= [
  name: "charlie",
  coat: "tabby",
  hobbies: ["eating", "sleeping"]
]
```
A box is a collection of key-value pairs. Boxes are **reference types**. Mewlix also supports class-like boxes, called **clowders**. To learn more, read the [documentation page on clowders](https://github.com/KBMackenzie/mewlix/wiki/Clowders)!

## Function Expressions (`=^oxo^=`)
An anonymous function can be created with the `=^oxo^=` expression:
```
mew sum = =^oxo^= (a, b) => a + b
```
**Note:** The `=^oxo^=` expression is very useful for [kitty trains](https://github.com/KBMackenzie/mewlix/wiki/Kitty-Train)!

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

To learn more, read the [documentation page on clowders](https://github.com/KBMackenzie/mewlix/wiki/Clowders)

## Yarn Strings
A yarn string is a special string literal that can contain expressions within it. Expressions should be between square brackets:
```mewlix
meow :3"Cats have [10 - 1] lives!"
-- prints: "Cats have 9 lives!"
```
The expressions between square brackets are evaluated at runtime, and their results become part of the string.

## Is Expression
The `is` expression tells you whether the left operand is a clowder instance of the right operand:
```mewlix
meow ":3" is Cat
-- prints: false
```
It returns a boolean value. It's Mewlix's equivalent of the `instanceof` operator in JavaScript.

## Length Expression (`...?`)
The postfix operator `...?` is used to ask the 'length' of a value. It's useful for shelves, boxes and strings:
```mewlix
meow "meow meow!"...?
-- prints: 9
```
It has an unique behavior depending on the type, as detailed in the table below:

| Type   | Behavior of `...?`                             |
|--------|------------------------------------------------|
| shelf  | Counts the number of items in the shelf. O(n). |
| string | Gets the length of a string. O(1).             |
| box    | Counts the number of keys in the box. O(n).    |
| ...    | Throws an error for any other value.           |

## Paw Expression
The `paw at` expression allows you to inspect the **type** of a value at runtime:
```mewlix
meow paw at ":3"
-- prints: string
```
It returns a string representation of the type, as you can see.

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

## Claw Expression
The `claw at` expression retrieves the key-value pairs of a box and returns them as a shelf of tuple-like boxes:
```mewlix
mew pairs = claw at =^-x-^= [ banana: "yellow", apple: "red" ]
meow pairs
-- prints: [ =^-x-^= [ key: "banana", value: "yellow" ], =^-x-^= [ key: "apple", value: "red" ] ]
```
The operation is O(n), and can be a little costly for big objects due to how many boxes are created.

When `claw at` is used with any value that isn't a box, it throws an error.

## Meow Expression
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

## Listen Expression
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

## Throw Expression
The `throw` expression is used to throw an error anywhere in your program:
```mewlix
throw "My error!"
```
The value passed to the `throw` expression is always converted to a string.
The `throw` expression always returns `nothing`.

When you throw an error with the `throw` expression, the name of the `.mews` file and line number are remembered by the compiler and included in the error message for convenience.

A `throw` expression always throws errors with the `CatOnComputer` error code. To learn more about error codes, read the [documentation page on error handling](https://github.com/KBMackenzie/mewlix/wiki/Statements#error-handling)!
