Mewlix is a **whitespace-sensitive language**—*to an extent*.

To specify: it's **whitespace-sensitive**, but **not indentation-sensitive**.

While **line breaks** have great meaning in Mewlix when parsing statements, any and all indentation is completely ignored by the parser and is purely a matter of personal taste.

As an example, this:
```mewlix
=^.x.^= fib(n)
  peek if n == 0
    bring 0
  meowmeow

  peek if n == 1
    bring 1
  meowmeow

  bring fib(n - 1) + fib(n - 2)
meowmeow
```
... Will be parsed the same way as this:
```mewlix
=^.x.^= fib(n)
peek if n == 0
bring 0
meowmeow

peek if n == 1
bring 1
meowmeow

bring fib(n - 1) + fib(n - 2)
meowmeow
```

**Line breaks** have meaning—each statement in the body of that example function is terminated by a line break.

*Indentation*, however, has **no special meaning**.

## Semicolons
Wherever line breaks are required, you can instead use a **semicolon** to achieve the same effect. This is useful when too many linebreaks hurt readability.

As an example, let's rewrite `fib` with a few semicolons:
```
=^.x.^= fib(n)
  peek if n == 0; bring 0; meowmeow
  peek if n == 1; bring 1; meowmeow

  bring fib(n - 1) + fib(n - 2)
meowmeow
```
A lot cleaner and more concise!

## Escaping Newlines
You can escape a newline character—essentially making the parser ignore the line break altogether—by using a `\\` character before the linebreak.

```mewlix
chain()     \
  .call()   \
  .call()   \
  .call()
```
