# Console (template)

The **console** project mode is the default project mode for Mewlix. It creates an interactive virtual console where a user can send input either by writing in the input box or uploading an UTF-8-encoded text file:

## `meow` and `listen`
When using the `console` project mode, the `meow` and `listen` expressions gain special definitions:

- The `meow` expression writes a new line to the console.
- The `listen` expression prompts the user for input in the console, and returns that input.

# The `std.console` Yarn Ball
The `std.console` yarn ball is an extension of the standard library that's included when you build your project with the `console` project mode. When imported without an alias, its default name is `console`.

It includes a number of functions for writing to the console and otherwise manipulating the console window. The documentation below uses [type descriptions](https://github.com/KBMackenzie/mewlix/wiki/Type-Descriptions) for clarity!

----

### console.clear
**type:** `() -> nothing`

Clear the console.

----

### console.name
**type:** `(string) -> nothing`

Change the name displayed at the top of the console.

----

### console.background
**type:** `(string) -> nothing`

Change the background image behind the virtual console.

This function expects a valid relative path to an image file __inside the project folder__.

----

### console.opacity
**type:** `(number) -> nothing`

Set the opacity of the virtual console window.

This function expects a percentage value between 0 and 100.

----

### console.highlight
**type:** `(boolean) -> nothing`

Toggle the **highlight** option in the virtual console on and off.

The **highlight** option makes the input box change color when focused on. This is an [accessibility feature](https://stackoverflow.com/a/9274994/19764270).

----

### console.prompt_color
**type:** `(string) -> nothing`

Set the color of the virtual console's prompt message.

This function expects a valid hex code as argument.

----

### console.see_prompt
**type:** `(boolean) -> nothing`

Sets whether or not to show the virtual console's prompt message.

This function's effects only apply to lines added *after* it was called.

----

### console.accepted_files
**type:** `([string]) -> nothing`

Defines what file extensions should be accepted by the console's paperclip button.

This function expects a shelf of strings as argument. Each string should be a file extension.

```mewlix
-- Accept only *.txt and *.md files:
console.accepted_files([".txt", ".md"])
```
