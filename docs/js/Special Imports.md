Mewlix compiles down to asynchronous vanilla JavaScript. The language can, thus, be extended rather easily with nothing but vanilla JavaScript injected at runtime.

Mewlix's compiler provides a way to easily inject JavaScript expressions into Mewlix through **special imports**.

This feature is primarily intended for easily importing **JavaScript modules** into Mewlix in a simple, template-agnostic manner. It can also be used to import any JavaScript object, however.

If you're in a hurry, you can skip to the section on importing modules by clicking [here](#importing-a-javascript-module).

For more complex language extensions—such as using custom HTML/CSS and heavily mutating the Mewlix namespace—see the [`library` project mode](https://github.com/kbmackenzie/mewlix/wiki/Library-Mode).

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

**The expression should generate an object**. Any other type of value will result in an error.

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
And it's now fully accessible from inside Mewlix.

Something to note: `Mewlix.wrap` does **not** mutate the object. Rather, it *'wraps'* it in another object, with the necessary boilerplate for it to work inside Mewlix.

Do note that wrapping is 'shallow': objects nested inside of the wrapped object are not wrapped.

## Importing a JavaScript Module
You can import JavaScript modules into Mewlix in a simple way with the `specialImports` field in a Mewlix project by using JavaScript's ***dynamic import*** expression:
```yaml
specialImports:
  example: await import('./js/example.js')
```
The `await` operator can be used here because all yarn balls are compiled to `async` JavaScript functions; thus, using `await` inside of them is perfectly fine.

After that, 'example' can be imported inside Mewlix with a `takes` statement:
```mewlix
takes example
```
And that `takes` statement is compiled down to this:
```js
const example = Mewlix.wrap(await import('./js/example.js'));
```
When including JavaScript files in a Mewlix project, we also need to list them as assets in the project file; this way, they'll be copied to the **output** folder when the project is built.

The simplest way to do this is to put all JavaScript files in a `js/` directory in the project root and list that directory and all its contents as assets:
```yaml
assets:
- js/
```

## Using the Mewlix API
When writing JavaScript scripts to extend Mewlix's functionality, the [Mewlix API](https://github.com/kbmackenzie/mewlix/wiki/API) can be used for creating shelves, boxes, injecting yarn balls at runtime, and more!

**However**, the Mewlix namespace is only available **after Mewlix has been initialized**.

Because of this, if you do wish to use the Mewlix API, it's recommended you either:
1. Use the `library` project mode for greater control.
2. Wrap your code in a function that can be called *inside* the entrypoing yarn ball.

The second approach is template-agnostic and the simplest approach.

We can write our own script, which we'll save in `./js/colors.js`:
```js
export function colors() {
  return Mewlix.API.shelf("pink", "purple", "magenta");
}
```
And then we add the necesary lines in our `mewlix.yaml` file:
```yaml
assets:
- js/
specialImports:
  colors: await import('./js/colors.js')
```
And we take it and call it from within our entrypoint yarn ball:
```mewlix 
takes colors
meow colors.colors()
```
