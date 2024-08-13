Mewlix is a **whitespace-sensitive language**—*to an extent*.

To specify: it's **whitespace-sensitive**, but **not indentation-sensitive**.

While **line breaks** have great meaning in Mewlix when parsing statements, any and all indentation is completely ignored by the parser and is purely a matter of personal taste.

As an example, this:
```mewlix
🐱 fib(n)
  pounce when n == 0
    bring 0
  ~meow

  pounce when n == 1
    bring 1
  ~meow

  bring fib(n - 1) + fib(n - 2)
~meow
```
... Will be parsed the same way as this:
```mewlix
🐱 fib(n)
pounce when n == 0
bring 0
~meow

pounce when n == 1
bring 1
~meow

bring fib(n - 1) + fib(n - 2)
~meow
```

**Line breaks** have meaning—each statement in the body of that example function is terminated by a line break.

*Indentation*, however, has **no special meaning**.

## Semicolons
Wherever line breaks are required, you can instead use a **semicolon** to achieve the same effect. This is useful when too many line breaks hurt readability.

As an example, let's rewrite `fib` with a few semicolons:
```
🐱 fib(n)
  pounce when n == 0; bring 0; ~meow
  pounce when n == 1; bring 1; ~meow

  bring fib(n - 1) + fib(n - 2)
~meow
```
A lot cleaner and more concise!

## Escaping Newlines
You can escape a newline character—essentially making the parser ignore the line break altogether—by using a `\` character before the newline.

```mewlix
chain()     \
  .call()   \
  .call()   \
  .call()
```
