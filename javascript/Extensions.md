Mewlix's compiler provides you with a way of extending the language's capabilities easily by [importing JavaScript modules and objects into Mewlix](#importing-a-javascript-module), and [Mewlix's JavaScript API](https://github.com/KBMackenzie/mewlix/wiki/API) provides you with a way of making any JavaScript object accessible inside Mewlix.

The simplest way to extend Mewlix is with **special imports**. Be sure to read the [project documentation](https://github.com/KBMackenzie/mewlix/wiki/Project) if you haven't already before continuing, as it explains the basics of project files.

If you're in a hurry and wish to skip to the explanation for **importing JavaScript modules**, [click here](#importing-a-javascript-module).

After reading this, if you still wish to have greater control and extend the language in a more complex way, you can read the [documentation for Mewlix's JavaScript API](https://github.com/KBMackenzie/mewlix/wiki/API).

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

To learn more about *why* objects need to be wrapped, continue reading.

### Wrapping
A JavaScript object needs to meet a few requirements to be considered a valid Mewlix object. The `Mewlix.wrap` function helps a normal JavaScript object meet such requirements.

There are two things you should keep in mind about `Mewlix.wrap`:
- **The original object is not mutated.** 
- The wrapping is 'shallow': objects nested inside of the wrapped object are not wrapped.

Additionally, `Mewlix.wrap` **only accepts objects**—that is, any JavaScript value for which the `typeof` operator returns the `"object"` string.

If a non-object value is passed to `Mewlix.wrap`, **an exception will be thrown.**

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
