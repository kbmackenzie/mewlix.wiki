Mewlix doesn't have arrays nor lists. Instead, it has a stack-like, LIFO [persistent data structure](https://en.wikipedia.org/wiki/Persistent_data_structure)—affectionately nicknamed a *'shelf'*—with O(1) appending and O(1) deletion operations.

Due to its nature as a **persistent data structure**, a shelf behaves like a *'value type'*:
- Shelves are **immutable**.
- Any operations on a shelf will create a new shelf, preserving its previous version.

![Looping animation of a cat resting on a shelf.](https://github.com/kbmackenzie/mewlix/wiki/imgs/cat-shelf.webp)

> "A new shelf is created every time? Wouldn't that make the operation O(n)?"

No, thankfully! Mewlix's shelves are implemented as singly-linked lists with immutable nodes behind the scenes, and all of the basic shelf operations (`push`, `knock over` and `peek`) operate only on the 'top' of the list. Shelves will share nodes, which is perfectly fine to do, as nodes are immutable.

Thus, the time complexity of these three basic operations is O(1). 

The compiler ensures no in-place mutation is allowed in shelves, including property assignment. You cannot assign properties to a shelf.

## Basic Operations
There are three basic operations you can perform on shelves:

### push
Pushes the left operand to the top of a shelf. The right operand is expected to be a shelf.
```mewlix
mew fruits = ["banana", "guava"]

fruits = "apple" push fruits
meow fruits
-- prints: ["banana", "guava", "apple"]
```

### peek
Peeks the value at the top of a shelf. *(Remember: Shelves are a LIFO (last in, first out) data structure.)*
```mewlix
mew fruits = ["banana", "guava", "apple"]
mew top = peek fruits

meow top
-- prints: apple
```
When the `peek` operator is used on an empty shelf, it returns `nothing`.

### knock over
Knocks over the value at the top of the shelf. *(Remember: Shelves are immutable. This doesn't mutate the original shelf.)*
```mewlix
mew fruits = ["banana", "guava", "apple"]
fruits = knock over fruits

meow fruits
-- prints: ["banana", "guava"]
```
When the `knock over` operator is used on an empty shelf, it returns an empty shelf.

## Additional Operations
An explanation for additional operations one might want to perform on shelves, and their peculiarities:

### Length (`...?`):
The length operator (`...?`) can be used to get the length of a shelf. The operation is O(n), as the entire shelf must be traversed. The result is not cached, so you should cache it yourself!

As getting the length of a shelf is an O(n) operation, you should not perform it inside of a loop.
If you wish to iterate over a shelf, use the `it's raining/catch` statement. To learn more, read the [documentation for loop statements](https://github.com/kbmackenzie/mewlix/wiki/Statements#loops).

### Indexing / Lookup
As shelves are a *last in, first out* data structure, performing an indexed lookup in a shelf requires traversing it in order: an **O(n)** operation.

The `std` yarn ball provides a few functions for indexing into shelves and inserting/removing items:
1. [std.poke](https://github.com/KBMackenzie/mewlix/wiki/std#stdpoke)
1. [std.insert](https://github.com/KBMackenzie/mewlix/wiki/std#stdinsert)
1. [std.remove](https://github.com/KBMackenzie/mewlix/wiki/std#stdremove)

**All** of these functions have an O(n) time complexity, however, and they should be used **very sparingly**! Too much shelf-poking will surely get you in trouble. Imagine if you broke a vase!

### Higher Order Functions: `map()`, `filter()`, `fold()`
The base library includes a few higher order functions for working with shelves in a simple and concise way; namely [map](https://github.com/kbmackenzie/mewlix/wiki/std#stdmap), [filter](https://github.com/kbmackenzie/mewlix/wiki/std#stdfilter) and [fold](https://github.com/kbmackenzie/mewlix/wiki/std#stdfold).
