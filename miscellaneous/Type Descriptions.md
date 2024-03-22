Type descriptions are used throughout the standard library documentation to make it easier to read. Type descriptions aren't part of the language syntax, and exist only in the documentation.

They're extremely simple:
1. [Type names](https://github.com/KBMackenzie/mewlix/wiki/Types) are used for all basic types.
2. When a specific clowder is expected, the clowder's name is used.
3. Function type descriptions are written as `(<parameters>) -> <return value>`. For example, a function that takes a number as argument and returns another number would have a `(number) -> number` type description.
4. When a variable can be more than one type, its type description should be a list of possible types separated by a `|` character and wrapped in parenthesis. For example, a variable that can be either a `string` or a `shelf` should have the type description `(string | shelf)`.
5. For brevity, shelves never have the type of their items specified. A shelf that's expected to hold only numbers is still described just as a `shelf`.
