The `library` project mode is designed to make it easy to use Mewlix with custom HTML/CSS/JavaScript.

It includes *no template of its own*. Instead, it includes a JavaScript module, `mewlib-lib.js`, which can be used to create the Mewlix namespace, run the entrypoint yarnball, and optionally clean up afterward.

Running Mewlix in a custom HTML file is as easy as writing a single `<script>` tag:
```html
<script type="module">
  import run from './mewlix-lib.js';
  run({ cleanUp: true });
</script>
```

The async function exported by `mewlix-lib.js` accepts an object as argument, where you can define a number of useful properties:

- **before**: A callback function that'll be run after creating the Mewlix namespace, but before running any yarn balls. The Mewlix namespace will be passed as argument to this function. This function can be `async`.

- **cleanUp**: A boolean property. If true, the Mewlix namespace will be deleted after the entrypoint yarn ball is done running.

- **meow**: A callback function defining the behavior of the `meow` expression. It will always receive a string as argument, and it's expected to display this string on the screen in some way. This function can be `async`.

- **listen**: A callback function defining the behavior of the `listen` expression. It will either receive a string or `null` as argument, and it's expected to listen for user input in some way and return that input as a **string**. This function can be `async`.

## Including HTML When Building
To include a custom HTML file in the build output for your project, simply list that HTML file as an asset file in the project configuration's `assets` field:

```yaml
assets:
- index.html
```

## Custom Meow
As a simple example of a custom HTML file being interacted with through Mewlix, let us define an empty page with a `<p>` tag. We can define custom behavior for the `meow` expression in a `<script>` tag.

Whenever the `meow` expression is used, the text in the `<p>` tag will change:

```html
<!DOCTYPE html>
<html>
  <head>
    <meta charset="utf-8">
    <title>Custom Meow</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <script type="module">
      import run from './mewlib-lib.js';
      run({
        meow: text => {
          document.getElementById('meow-target').innerText = text;
        },
        cleanUp: true,
      });
    </script>
  </head>

  <body>
    <p id="meow-target"></p>
  </body>
</html> 
```

## Injecting Yarn Ball
As another simple example, let us define an empty page with an `<input type="checkbox">` element and a `<label>`.

We can define a new yarn ball, `page.checkbox`, through the [Mewlix API](https://github.com/kbmackenzie/mewlix/wiki/API), and we can export functions for interacting with the checkbox:
```html
<!DOCTYPE html>
<html>
  <head>
    <meta charset="utf-8">
    <title>Checkbox Example</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <script type="module">
      import run from './mewlib-lib.js';
      run({
        before: mewlix => {
          mewlix.API.inject('page.checkbox', {
            is_checked: () => document.getElementById('example-checkbox').checked,
            set_state: checked => { document.getElementById('example-checkbox').checked = checked; },
            change_message: message => { document.getElementById('example-message').innerText = message; },
          });
        },
        cleanUp: true,
      });
    </script>
  </head>

  <body>
    <label id="example-message" for="example-checkbox">Claws ready:</label>
    <input id="example-checkbox" type="checkbox" name="example-checkbox">
  </body>
</html> 
```

And we can then use it inside Mewlix:
```mewlix
from page.checkbox takes is_checked, set_state, change_message

meow is_checked()

do set_state <- true
assert is_checked()

do change_message <- "It's my box now!"
```
