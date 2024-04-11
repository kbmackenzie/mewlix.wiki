Mewlix has five primitive types and two reference types, along with the `nothing` type, which represents the absence of any value.

| Type      | Behavior       | Description                          |
|-----------|----------------|--------------------------------------|
| number    | value type     | Integers and floating point numbers. |
| string    | value type     | Self-explanatory.                    |
| boolean   | value type     | Self-explanatory.                    |
| shelf     | value type     | A stack-like LIFO data structure.    |
| box       | reference type | A collection of key-value pairs.     |
| function  | value type     | Self-explanatory.                    |
| yarn ball | reference type | An imported yarn ball.               |
| nothing   | value type     | The absence of value.                |

Numbers, booleans, strings and functions operate very similarly to how they do in JavaScript.
Mewlix's clowders, the cat-oriented equivalent of classes, create boxes when instantiated. 

```
2 + 2       -- type: "number"
"hello"     -- type: "string"
true        -- type: "boolean"
nothing     -- type: "nothing"
```

## Type Conversions
Mewlix avoids performing implicit type conversions as much as it can. The author believes implicit type conversions are pure evil.

*... Even in a very silly cat-themed esoteric language.*

As an example, most operators and expressions will throw exceptions if they receive values of unexpected types. Basic arithmetic operators like the addition (`+`) and multiplication (`*`) operators will only accept **numbers**, throwing an exception on any other value. You can't perform string concatenation with `+`; use the [`..` operator instead](#string-concatenation-).

The only places where type conversion occurs in Mewlix are as follows:
- Condition expressions, where values can be truthy or falsey. See [this section](#truthy-values) for more information.
- String interpolation with [yarn-strings](https://github.com/kbmackenzie/mewlix/wiki/Expressions#yarn-strings).
- The `..` operator. See [this section](#string-concatenation-) for more information.
- The `not` operator, which always converts its operand to a boolean value before negating it.
- The `meow` and `listen` expressions, which must always convert values to strings before displaying them.
- The `throw` expression, which converts its operand to a string to include it in the error message.
- [Property lookup](https://github.com/kbmackenzie/mewlix/wiki/Expressions#property-lookup), as boxes can only have string keys.

## Truthy Values
In Mewlix, a *truthy* value is any value that's considered 'true' in a condition expression and that, when converted to a boolean with `std.nuzzle`, returns `true`. 

Similarly, a *falsey* vale is any value that's considered 'false' in a condition expression and that, when converted to a boolean with `std.nuzzle`, returns `false`.

**All** values in Mewlix are *truthy* **except** for `false` and `nothing`, which are *falsey* values.

## String Concatenation (`..`)
As a side note, the `+` operator can't be used for concatenating strings like in other languages. This is __by design.__ You should instead use the `..` operator:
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
At first glance, Mewlix may appear to have an additional type, the *'unrecognized'* type:
```mewlix
takes tutorial
meow (look closely at tutorial.invalid)
-- prints: unrecognized
```
The *'unrecognized'* type isn't really a type of its own, however.

When the `look closely at` operator encounters an object that doesn't belong inside Mewlix, it returns `'unrecognized'`. There are requirements that must be met for a JavaScript object to be considered a valid Mewlix object, and if such requirements aren't met, that object is considered *'unrecognized'* by the `look closely at` operator.

It'd thus be wrong to call *'unrecognized'* a Mewlix type: *'unrecognized'* represents any value that **isn't** a valid Mewlix type.
