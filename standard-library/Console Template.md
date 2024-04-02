# The `console` Project Mode

The **console** project mode is the default project mode for Mewlix. It creates an interactive virtual console where a user can send input either by writing in the input box or uploading an UTF-8-encoded text file:

The text box at the bottom is where input should be written when the virtual console requests it. You can press the `Enter` key to send your input to the console. To insert a linebreak, press `Shift + Enter`.

The paperclip button at the bottom left corner can be used to upload a text file as input to the console instead.

The console includes a settings menu located in the upper right corner. The settings menu has options for changing:
- The color of the console's prompt (`>>`) string.
- The color of the console's error messages.
- Whether or not the input box should be highlighted when focused, for [accessibility reasons](https://stackoverflow.com/a/9274994/19764270). You can set this to always be on by default through the `std.console` yarn ball's `highlight` function.

## `meow` and `listen`
When using the `console` project mode, the `meow` and `listen` expressions gain special definitions:

- The `meow` expression writes a new line to the console.
- The `listen` expression prompts the user for input in the console, and returns that input.

# The `std.console` Yarn Ball
The `std.console` yarn ball is an extension of the standard library that's included when you build your project with the `console` project mode. When imported without an alias, its default name is `console`.

It includes a number of functions for writing to the console and otherwise manipulating the console window.

A [curried](https://en.wikipedia.org/wiki/Currying) variant of the `std.console` yarn ball is available, as explained [here](https://github.com/kbmackenzie/mewlix/wiki/curried-variants#stdconsole).

The documentation below uses [type descriptions](https://github.com/kbmackenzie/mewlix/wiki/Type-Descriptions) for clarity!

## console.clear
**type:** `() -> nothing`

Clear the console.

## console.name
**type:** `(string) -> nothing`

Change the project name displayed at the top of the console.

## console.highlight
**type:** `(boolean) -> nothing`

Toggle the **highlight** option in the virtual console on and off.

The **highlight** option makes the input box change color when focused on. This is an [accessibility feature](https://stackoverflow.com/a/9274994/19764270).

**Note:** A user can always enable or disable this in the settings menu, located in the upper right corner.

## console.set_color
**type:** `(string) -> nothing`

Set the color of the virtual console's prompt (`>>`) symbol.

This function expects a valid hex code as argument.

**Note:** A user can still change this color through the settings menu, located in the upper right corner.

## console.set_error_color
**type:** `(string) -> nothing`

Set the color of the virtual console's error messages.

This function expects a valid hex code as argument.

**Note:** A user can still change this color through the settings menu, located in the upper right corner.

## console.accepted_files
**type:** `([string]) -> nothing`

Defines what file extensions should be accepted by the console's paperclip button.

This function expects a shelf of strings as argument. Each string should be a file extension.

```mewlix
-- Accept only *.txt and *.md files:
[".txt", ".md"] |> console.accepted_files
```

## console.write_file
**type:** `(string?, string) -> nothing`

Creates a text file from a string, and adds a download button for it in the console.

This function expects the following arguments:
1. The filename.
2. The contents for the file.

The first argument is optional; you can pass `nothing` to let the virtual console auto-generate a name.
