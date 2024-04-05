Type descriptions are used throughout the standard library documentation for clarity. Type descriptions aren't part of the language syntax, and exist only in the documentation.

They're extremely simple:

1. [Type names](https://github.com/kbmackenzie/mewlix/wiki/Types) are used for all basic types.

2. When a specific clowder is expected, the clowder's name is used.

3. Shelf type descriptions are written as `[<type-of-items>]`. For example, a shelf of numbers would have the type description `[number]`.

4. Function type descriptions are written as `(<parameters>) -> <return value>`. For example, a function that takes a number as argument and returns a number would have the type description `(number) -> number`.

5. When a variable's type is **irrelevant**, it can be described as '`any`'.

6. Type variables, written as either lower case letters or a cat emoji (🐱), can be used to represent [parametric polymorphism](https://en.wikipedia.org/wiki/Polymorphism_(computer_science)#Parametric_polymorphism). Type constraints can be specified in set-like notation. As a practical example, a function that accepts a value of type `a` and returns a value of type `a`, where `a` can be either a `number` or a `string`, should have the type description `(a) -> a | where a ∈ { number, string }`; or, more fittingly, `(🐱) -> 🐱 | where 🐱 ∈ { number, string }`.

7. Alternatively, functions that have *completely different return types* depending on the type of their input can simply have more than one type description.

8. An optional function parameter should have a `?` as a postfix. Additionally, when a function's return value may be `nothing` under given circumstances, it should have the `?` postfix appended to it.
