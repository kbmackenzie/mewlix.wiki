Mewlix's compiler provides a way to easily inject JavaScript expressions into Mewlix through *'special imports'*. This feature is primarily intended for easily importing JavaScript modules and objects into Mewlix in a simple, template-agnostic manner.

This is the simplest way to extend the language's capabilities. For more complex extensions—such as using custom HTML/CSS and heavily mutating the Mewlix namespace—see the [library project mode](https://github.com/kbmackenzie/mewlix/wiki/Library-Mode).

## Table of Contents
1. [Special Imports](#special-imports)
2. [Importing a JavaScript Modules](#importing-a-javascript-module).

## Special Imports
The `specialImports` field in a project file can be used to associate yarn ball keys with JavaScript expressions, as key-value pairs in a YAML object:
```yaml
specialImports:
    empty: {}
```
When any such key is used in a `takes` statement inside Mewlix, the compiler will compile that statement down to a call to `Mewlix.wrap()` with the associated expression passed as argument.

As an example, let's import the `Math` global object from JavaScript into Mewlix. In our project file, we add a new key-value pair to the `specialImports` object:
```yaml
specialImports:
    math: globalThis.Math
```
And now, when we import it inside Mewlix...
```mewlix
takes math 
```
That `takes` statement compiles down to this: 
```js
const math = Mewlix.wrap(globalThis.Math);
```
And it's now fully accessible from inside Mewlix. The original object is **not mutated** in any way—it's simply wrapped in an instance of the `Mewlix.BoxWrapper` class.

> "Why wrap?"
A JavaScript object needs to meet a few requirements to be considered a valid Mewlix object. The `Mewlix.wrap` function helps a normal JavaScript object meet such requirements.

**Note:** `Mewlix.wrap`'s wrapping is 'shallow': objects nested inside of the wrapped object are not wrapped.

## Importing a JavaScript Module
You can import JavaScript modules into Mewlix in a simple way with the `specialImports` field in a Mewlix project by using JavaScript's ***dynamic import*** expression:
```yaml
specialImports:
  example: await import('/example.js')
```
The *'await'* operator is necessary because the `import()` expression imports modules *asynchronously*, returning a *Promise*. We should wait until that Promise is fulfilled.

After that, it can be imported inside Mewlix with a `takes` statement:
```mewlix
takes example
```
And that `takes` statement is compiled down to this:
```js
const example = Mewlix.wrap(await import('/example.js'));
```
