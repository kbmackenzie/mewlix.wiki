[Function currying](https://en.wikipedia.org/wiki/Currying) can be easily done in Mewlix with a chain of anonymous function expressions.

This is affectionately nicknamed a **kitty train**:
```mewlix
=^oxo^= (a) => =^oxo^= (b) => =^oxo^= (c) => some_func(a, b, c)
```

Mewlix's standard library functions aren't curried. This is by design, as Mewlix is primarily an imperative language.
