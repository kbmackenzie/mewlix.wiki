Mewlix operators, listed in order of precedence, from highest to lowest:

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
| *            | infix   | Multiplication operator.                                                       |
| /            | infix   | Division operator.                                                             |
| %            | infix   | Modulo operator.                                                               |
| +            | infix   | Addition operator.                                                             |
| -            | infix   | Subtraction operator.                                                          |
| <=, >=, <, > | infix   | Comparison operators. See [this section](#comparison) to learn more.           |
| ==           | infix   | Equality operator. Always performs strict comparisons.                         |
| !=           | infix   | Inverse equality operator.                                                     |
| and          | infix   | Boolean 'and' operator. Short-circuits.                                        |
| or           | infix   | Boolean 'or' operator. Short-circuits.                                         |
| ?/:          | ternary | Ternary operator. Equivalent to the one in C-family languages.                 |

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
