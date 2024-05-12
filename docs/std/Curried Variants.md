Mewlix's standard yarn balls do not include [curried functions](https://en.wikipedia.org/wiki/Currying). This is purely a design choice, as Mewlix is primarily an imperative language, and curried functions can be a little confusing for those who aren't familiar with [functional programming](https://en.wikipedia.org/wiki/Functional_programming).

All standard yarn balls have **curried variants** one can import at any time, however.

A curried variant of a yarn ball includes **all** constants and functions from the original yarn ball, and curries every function that has an argument count greater than 1. Constants and single-argument functions remain unchanged.

As such, the curried version can replace the original with no downsides.

## `std.curry`

The curried variant of the `std` yarn ball:
```mewlix
takes std.curry as std_

[1, 2, 3] |> (do std_.map <- =^oxo^= (x) -> x * x) |> std_.meowf
-- prints: [1, 4, 9]
```
As the `std` yarn ball is always implicitly imported in every yarn ball, you can't import `std.curry` as `std`, as that will generate a name conflict.

To get around that, you should build your project with the [`--no-std` compiler flag](https://github.com/kbmackenzie/mewlix/wiki/CLI#compiler-options), or add `no-std` to the ['flags' field in your project file](https://github.com/kbmackenzie/mewlix/wiki/Packaging#project-file).

After that, you're free to define your own `std`:
```mewlix
takes std.curry as std
```

## `std.console.curry`

The curried variant of the `std.console` yarn ball, available in the `console` project mode:
```mewlix
takes std.console.curry as console
```

## `std.graphic.curry`

The curried variant of the `std.graphic` yarn ball, available in the `graphic` project mode:
```mewlix
takes std.graphic.curry as graphic
```
**Note:** There may be a performance difference with curried functions in a game loop. More benchmarking is needed.
