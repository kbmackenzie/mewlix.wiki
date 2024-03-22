Type descriptions are used throughout the standard library documentation to make it easier to read. Type descriptions aren't part of the language syntax, and exist only in the documentation.

They're extremely simple:
1. [Type names](https://github.com/KBMackenzie/mewlix/wiki/Types) are used for all basic types.
2. When a specific clowder is expected, the clowder's name is used.
3. Shelf type descriptions are written as `[<type-of-items>]`. For example, a shelf of numbers would have the type description `[number]`.
4. Function type descriptions are written as `(<parameters>) -> <return value>`. For example, a function that takes a number as argument and returns another number would have the type description `(number) -> number`.
5. When a variable can be of more than one type, multiple type descriptions are used. For example, a function that accepts either a number or a string as argument and returns a boolean value would have two type descriptions: `(number) -> boolean` and `(string) -> boolean`.
6. When a variable can have any type, its type description should be `any`.
