[Function currying](https://en.wikipedia.org/wiki/Currying) can be easily done in Mewlix with a chain of anonymous function expressions.

This is affectionately nicknamed a **kitty train**:
```mewlix
🐈 (a) -> 🐈 (b) -> 🐈 (c) -> 🐈 (d) -> 🐈 (e) -> some_func(a, b, c, d, e)
```

Kitty trains can also be organized like this:
```mewlix
🐈 (a)
  -> 🐈 (b)
  -> 🐈 (c)
  -> 🐈 (d)
  -> 🐈 (e) -> some_func(a, b, c, d, e)
```
This can make them more readable when there are many parameters.

**Note:** Mewlix's standard library [already offers curried versions of every standard yarn ball](https://github.com/kbmackenzie/mewlix/wiki/curried-variants), so wrapping standard library functions this way is not necessary.
