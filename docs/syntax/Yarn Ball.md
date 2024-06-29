In Mewlix, a module is called a **yarn ball**. 

![Looping animation of a cartoon cat playing with a ball of yarn.](https://github.com/kbmackenzie/mewlix/wiki/imgs/cat-yarnball.webp)

Yarn balls have **string keys**, which you can use to identify them. To set the **string key** for a given yarn ball, include the `yarn ball` declaration at the top of your file:
```mewlix
yarn ball tutorial.yarn
```
When a script doesn't have a `yarn ball` declaration, its string key defaults to 'main'.

Dots in string keys are optional. They matter when deciding a default name for an import, however, so it's good to use them instead of dashes or any similar character if all you want to do is separate the names in a namespace-like notation.

A few things you should understand about yarnballs are:
1. A yarn ball is evaluated once when first imported, and is then cached for future imports.
2. Circular imports are **not allowed**. See [this section](#circular-imports) for more info.

## Importing
To import ('take') a yarn ball, you use the `takes` statement. You can give it an alias when you import this way:
```mewlix
takes tutorial.yarn as tutorial
```
The `takes` statement in the example above creates a new binding in the current scope, named 'tutorial', holding the yarn ball it has taken.

When you *don't* assign a yarn ball any alias, the compiler uses its default name; typically the last part of its string key after a dot:
```mewlix
takes tutorial.yarn     -- Default name: yarn
takes std.graphic       -- Default name: graphic
takes very_long_name    -- Default name: very_long_name
```

### Import Lists
To import ('take') only a few fields from a yarn ball, you can use the `from/takes` statement:
```mewlix
from tutorial.yarn takes foo, bar, baz
```
When you do so, a new binding is created in the current scope for each field you've imported.

### Note: Imports Are Read-Only
When you import a yarn ball, all of its fields are **read-only**. This is by design.

You cannot do something like this by default: 
```mewlix
takes tutorial.yarn as tutorial
tutorial.foo = ':3' -- MewlixError: [TypeMismatch] Yarn ball fields are read-only
```
You're still free to export setters for fields in a yarn ball. Those will work fine.

## Exporting Values
A yarn ball always exports all of its top-level bindings. No explicit 'export'-like statement is required.

**All** top-level bindings are exported—except those with names beginning with an underscore (`_`):
```mewlix
-- Public field (exported):
mew pub = "This is a public variable!"

-- Private field (not exported):
mew _priv = "This is a private variable!"
```

## Implicit Imports
The compiler implicit imports the `std` yarn ball on every module when it compiles them. There's a reason why: the `std` yarn ball contains functions that cover for Mewlix's limitations, such as string manipulation. [Read the documentation for the `std` yarn ball](https://github.com/kbmackenzie/mewlix/wiki/std) for more information.

To keep this from happening, you can pass in the `--no-std` flag to the compiler. You can read the [documentation page for the command-line interface](https://github.com/kbmackenzie/mewlix/wiki/CLI) to learn more.

## Circular Imports
Mewlix does not allow circular imports. Two yarn balls cannot recursively import each other: This will lead to a stack overflow error.

As an example, given two yarn balls `foo.mews` and `bar.mews`:
```mewlix
-------------
-- foo.mews
yarn ball foo
takes bar
-------------
-- bar.mews
yarn ball bar
takes foo
-------------
```
Trying to import either of these yarn balls will lead to a stack overflow, as they recursively import each other, without end.

![Looping animation of a cartoon cat falling through a portal.](https://github.com/kbmackenzie/mewlix/wiki/imgs/cat-portal.webp)

A workaround for this issue is to use **nested imports**:
```mewlix
-------------
-- foo.mews
yarn ball foo
takes bar
-------------
-- bar.mews
yarn ball bar

🐱 with_foo(key)
  takes foo
  bring foo[key]
~meow
-------------
```
This is safe to do, and because yarn balls are cached, it's also not going to have a noticeable effect on performance.
