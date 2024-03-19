# The Mewlix Namespace
All of Mewlix's runtime dependencies—its base library, state, and *all* yarn balls—live in a single object inside of JavaScript's global object: **the Mewlix namespace**.

The Mewlix namespace is the beating heart of the language. **All** of Mewlix lives inside it, and Mewlix avoids making changes to anything outside of it—except the DOM in the [console](https://github.com/KBMackenzie/mewlix/wiki/Console) and [graphic](https://github.com/KBMackenzie/mewlix/wiki/Graphic) templates, of course.

**You shouldn't tamper with it.** You can and *will* break the language if you tamper with the Mewlix namespace too much.

If you wish to extend the language's functionality in some way, there are better ways to do it, such as **special imports**. Read the [documentation page on language extensions](https://github.com/KBMackenzie/mewlix/wiki/Extensions) to learn more!

If that isn't enough, though, you're free to use a few of [the API functions offered by the Mewlix namespace](#the-mewlix-api).

### Why a globally available object?
A question I'm sure some might have—I certainly would—is *why* make the Mewlix namespace a globally-available object instead of, for example, an ES6 module. After all, Mewlix [offers a way to interact with ES6 modules](https://github.com/KBMackenzie/mewlix/wiki/Extensions#importing-a-javascript-module), so why not make the Mewlix object a module altogether?

The answer is... convenience. It was simpler to think about when I was designing the language. It's a silly cat-themed esoteric language, it's not that deep!

Think of [TypeScript namespaces](https://www.typescriptlang.org/docs/handbook/namespaces.html#namespacing). They're a very big part of the reason why I went with this approach. Maybe I could change it in the future—*but that's very unlikely*.

# The Mewlix API

### Mewlix.API.inject(key, object)
Injects an object into Mewlix's internal yarnball import map directly, associating it with a key. This is the most aggressive way of adding special imports--no project file required.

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
