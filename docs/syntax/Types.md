Mewlix has five primitive types and two reference types, along with the `nothing` type, which represents the absence of any value.

| Type      | Behavior       | Description                              |
|-----------|----------------|------------------------------------------|
| number    | value type     | Integers and floating point numbers.     |
| string    | value type     | Self-explanatory.                        |
| boolean   | value type     | Self-explanatory.                        |
| shelf     | value type     | A stack-like persistent data structure.  |
| box       | reference type | A collection of key-value pairs.         |
| function  | value type     | Self-explanatory.                        |
| yarn ball | reference type | An imported yarn ball.                   |
| nothing   | value type     | The absence of value.                    |

Numbers, booleans, strings and functions operate very similarly to how they do in JavaScript.

Mewlix's clowders, the cat-oriented equivalent of classes, create boxes when instantiated. 

```
2 + 2       -- type: "number"
"hello"     -- type: "string"
true        -- type: "boolean"
nothing     -- type: "nothing"
```

## Type Conversions
Mewlix is a **strongly typed** language. It avoids performing implicit type conversions **as much** as it can. The author believes implicit type conversions are pure evil.

*... Even in a very silly cat-themed esoteric language.*

As an example, most operators and expressions will throw exceptions if they receive values of unexpected types. Basic arithmetic operators like the addition (`+`) and multiplication (`*`) operators will only accept **numbers**, throwing an exception on any other value.

As a rather harsh example, the `+` operator works only on numbers; it cannot do string concatenation. If `a + b` can't yield a number, an exception is thrown.

To perform string concatenation, [use the `..` operator instead](#string-concatenation-).

The **only places** where implicit type conversion occurs in Mewlix are as follows:

- Condition expressions, where values must be interpreted as *'truthy'* or *'falsey'*—though this hardly counts, as **the only 'falsey' values** in Mewlix are `false` and `null`. See [this section](#truthy-values) for more information.
- String interpolation with [yarn-strings](https://github.com/kbmackenzie/mewlix/wiki/Expressions#yarn-strings).
- The `..` operator, which always stringifies its operands before concatenating them. See [this section](#string-concatenation-) for more information.
- The `not` operator, which always converts its operand to a boolean value before negating it.
- The `meow` and `listen` expressions, which must always convert values to strings before displaying them.
- The `throw` expression, which converts its operand to a string to include it in the error message.
- [Property lookup with the `[]` operator](https://github.com/kbmackenzie/mewlix/wiki/Expressions#property-lookup), as boxes can only have string keys.

## Truthy Values
In Mewlix, a *truthy* value is any value that's considered 'true' in a condition expression and that, when converted to a boolean with `std.nuzzle`, returns `true`. 

Similarly, a *falsey* vale is any value that's considered 'false' in a condition expression and that, when converted to a boolean with `std.nuzzle`, returns `false`.

**All** values in Mewlix are *truthy* **except** for `false` and `nothing`, which are *falsey* values.

## String Concatenation (`..`)
The `+` operator cannot be used for concatenating strings, unlike most popular C-family languages. This is __by design__. You should instead use the `..` operator:
```mewlix
"hello" + "world"  -- Bad!

"Hello" .. "world" -- Good!
```
The `..` operator **always** converts its operands to strings before concatenating them. It's assumed that if you're using the `..` operator you **always want a string** as a result. This avoids ambiguity: `..` will **always** generate a string regardless of its operands' types.

... Not that this matters much in a cat-themed esoteric language, *but* it was fun to do!

You should prefer to use [yarn-strings](https://github.com/kbmackenzie/mewlix/wiki/Expressions#yarn-strings) for building strings either way.

The `..` operator is heavily inspired by Lua's `..` operator. You can read about Lua's `..` operator [here](https://www.lua.org/pil/3.4.html).

A few additional examples of how the `..` operator works:
```mewlix
"hello" .. 2         -- "hello2"
2 .. 2               -- "22"
true .. false        -- "truefalse"
nothing .. []        -- "nothing[]"
```

## The 'unrecognized' type
At first glance, Mewlix may appear to have an additional type, the *'unrecognized'* type.

Say we were importing a foreign object through a [language extension](https://github.com/kbmackenzie/mewlix/wiki/Special-Imports):
```mewlix
takes foreign_object

meow (look closely at foreign_object)
-- prints: unrecognized
```
The *'unrecognized'* type isn't really a type of its own, however.

When the `look closely at` operator encounters a value that doesn't belong in Mewlix, it returns `'unrecognized'`. There are requirements that must be met for a value—for example, a JavaScript object—to be considered as a valid Mewlix value. If such requirements aren't met, that value is considered *'unrecognized'* by the `look closely at` operator.

It'd thus be wrong to call *'unrecognized'* a Mewlix type: *'unrecognized'* represents any value that **isn't** a valid Mewlix type.
