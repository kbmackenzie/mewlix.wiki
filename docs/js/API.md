# The Mewlix Namespace
All of Mewlix—its base library, state, and *all* yarn balls—live in a single object inside of JavaScript's global object: **the Mewlix namespace**.

The Mewlix namespace is the beating heart of the language. **All** of Mewlix lives inside it. Mewlix avoids making changes to anything outside of it—except the DOM in the [console](https://github.com/kbmackenzie/mewlix/wiki/console-template) and [graphic](https://github.com/kbmackenzie/mewlix/wiki/graphic-template) templates, of course.

> "Why a globally available object?"

The Mewlix namespace is a global object purely for convenience. It's inspired by [TypeScript namespaces](https://www.typescriptlang.org/docs/handbook/namespaces.html#namespacing).

If you wish to tamper with the Mewlix namespace—injecting new yarn balls, destroying curtains, whichever feline urges arise—you should use [the API functions found in the `Mewlix.API` sub-namespace](#the-mewlix-api).

### Note: Library Mode
The `library` project mode is designed to make it easy to use custom HTML/CSS/JavaScript in Mewlix *and* to make it easy to modify the Mewlix namespace **after** it's loaded but **before** any yarn balls are run.

You should read the documentation page for the [`library` project mode](https://github.com/kbmackenzie/mewlix/wiki/Library-Mode) before continuing if you haven't already!

## The Mewlix API

### Mewlix.API.inject(key, object)
Injects an object into Mewlix's internal yarnball import map directly, associating it with a key. This is the most aggressive way of adding special imports—no project file required.

It expects the following arguments:
1. A non-empty string key.
2. A JavaScript object, which *will* be wrapped behind the scenes.

After injecting an object into the import list, it can be imported as normal inside Mewlix.

As an example, let's inject the Math object into Mewlix:
```js
Mewlix.API.inject("math", globalThis.Math);
```
And import it:
```mewlix
takes math

meow math.PI
-- prints: 3.141592653589793
```

### Mewlix.API.shelf(...items)
A variadic function, allowing you to create a new shelf and initialize it with items:
```js
const shelf = Mewlix.API.shelf(1, 2, 3);
console.log(shelf.toString());  // prints: [1, 2, 3]
```

### Mewlix.API.createBox(object)
Creates a new box from the string-keyed enumerable properties of an object.
```js
const box = Mewlix.API.createBox({ name: 'bob' });
console.log(box.toString());    // prints: =^-x-^= [ name: "bob" ]
```

### Mewlix.API.arrayToShelf(array)
Creates a new shelf from an array.
```js
const shelf = Mewlix.API.arrayToShelf([1, 2, 3]);
console.log(shelf.toString());  // prints: [1, 2, 3]
```
