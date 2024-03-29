[Function currying](https://en.wikipedia.org/wiki/Currying) can be easily done in Mewlix with a chain of anonymous function expressions.

This is affectionately nicknamed a **kitty train**:
```mewlix
=^oxo^= (a) => =^oxo^= (b) => =^oxo^= (c) => some_func(a, b, c)
```

Mewlix's standard library functions aren't curried. This is by design, as Mewlix is primarily an imperative language. A kitty train can help curry standard library functions:

```mewlix
-- A curried map function:
mew map = =^oxo^= (xs) => =^oxo^= (fn) => std.map(xs, fn)

-- A more useful alternative:
mew map_ = =^oxo^= (fn) => =^oxo^= (xs) => std.map(xs, fn)

-- And it's a lot more useful in pipes:
[1, 2, 3] |> map_(=^oxo^= x => x * x)
```
