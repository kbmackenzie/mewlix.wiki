# Packaging

A Mewlix project is a collection of yarn balls, resource files and compiler flags + options, all of should be in a `mewlix.yaml` project file in the root of the project's directory.

![Looping animation of a cartoon cat playing with a ball of yarn.](https://github.com/kbmackenzie/mewlix/wiki/imgs/cat-shelf.webp)

# Project File
A `mewlix.yaml` project file is, as the extension implies, a [YAML](https://yaml.org/) file. It's meant to hold core information about your project, such as where to look for source files, what project template to use when building, and so on.

You can **create a new project** in your current directory with the `mewlix new` command, passing in the name for your new project:
```bash
mewlix new "example project"
```
To know more, read the [documentation page for the command-line interface](https://github.com/kbmackenzie/mewlix/wiki/CLI).

When you create a new project with `mewlix new`, a `mewlix.yaml` project file is added to your current directory, with the 'name' field already set to the chosen name.

The default structure of a `mewlix.yaml` project file looks like this:
```yaml
name: your-name-here
description: ''
mode: console
entrypoint: main
port: auto
sources: []
assets: []
specialImports: {}
flags: []
```

You can freely tweak all of the fields in your project file to your taste. An explanation of what every field does (and what their default values are + whether or not they're optional) can be found below.

## Name
The name of your project. The name is used in log messages and in the auto-generated `README.md` file in your project's `output` folder.

Additionally, when using the **console** and **graphic** project templates, the page title is set to the project name. 

## Description
A description for your project. This field is entirely optional; the description will only ever be used inside of the auto-generated `README.md` file in your project's `output` folder.

## Mode
Your project's `mode` determines what template the compiler will use when building it.

There are **three** available project modes:
| Mode    | Description                                                  |
|---------|--------------------------------------------------------------|
| console | Runs a virtual console UI.                                   |
| graphic | Runs a small game engine, meant for HTML5 games.             |
| library | No custom HTML/CSS; bundle scripts for use in Node.js.       |

To learn more, read the documentation page for each project mode:
- [Console template](https://github.com/kbmackenzie/mewlix/wiki/console-template)
- [Graphic template](https://github.com/kbmackenzie/mewlix/wiki/graphic-template)
- [Library template](https://github.com/kbmackenzie/mewlix/wiki/library-template)

## Entrypoint
The string key for your project's main yarn ball: the yarn ball that will be evaluated first at runtime. This field is optional, and its default key is `main`.

## Port
The port number to use when running your project in a local server through the `mewlix run` command. The number should be an integer. Setting it to `auto` tells the compiler to use the default port for Mewlix: `8143`.

This field is optional, and its default value is `auto`. You really shouldn't change this unless you know what you're doing. 

## Sources
A list of paths for your project's source files. Instead of listing individual files, you're **highly encouraged** to list a directory instead, like `src/`: When a directory is added to this list, the compiler will recursively look for `.mews` files in the specified directory and all of its sub-directories. The majority of the time, `src/` is the only directory you need in this list.

## Assets
A list of paths for your project's 'assets': any files you wish to include in the build output. When you build a project, all asset files are copied to the `output/` folder. If you include a directory in this list, the entire directory and all of its subdirectories are copied recursively.

**Note:** All paths added to this list should be **relative to the project's root folder**; that is, the folder where your project's `mewlix.yaml` file is. Be sure to keep all your asset files inside of your project folder. Paths to files outside of the project folder will lead to a compiler error.

## Special Imports
The `specialImports` field is a little unique: It can be used to safely extend the language by injecting custom JavaScript expressions *at compile time*. Each expression is bound to a key, and can be imported like a normal yarn ball.

Read the [documentation page on special imports](https://github.com/kbmackenzie/mewlix/wiki/Special-Imports) to learn more!

## Flags
Additional flags you can pass to the Mewlix compiler. This list can contain the following values:
| String       | Description                                                            |
|--------------|------------------------------------------------------------------------|
| `quiet`      | Silence log messages. Error messages will still be logged to `stderr`. |
| `pretty`     | Prettify compilation output.                                           |
| `no-std`     | Tell the compiler not to implicitly import the `std` yarn ball.        |
| `no-readme`  | Tell the compiler not to generate a `README.md` file.                  |
| `no-browser` | Do not automatically launch web browser when running project.          |

To learn more about each flag, read the [command-line interface documentation](https://github.com/kbmackenzie/mewlix/wiki/CLI#compiler-options).

# Building a Project
You can build your project with the `mewlix build` command:
```bash
mewlix build
```
When you run this command, the compiler will look for a `mewlix.yaml` project file in the current directory. If a project file is found. the compiler will read it and use the project data to build your project. The build output is always placed in the `output` folder.

# Running a Project
You can run your project with the `mewlix run` command:
```bash
mewlix run
```
Its behavior differs based on project mode:
| Mode    | Description                                                  |
|---------|--------------------------------------------------------------|
| console | Runs the project in a local HTTP server.                     |
| graphic | Runs the project in a local HTTP server.                     |
| library | Runs the project using Node.js, if available.                |

When you run this command, the compiler will look for a project file, read it, build the project if it hasn't yet been built, and then run the built project.

### HTTP Server
When running projects using the `console` or `graphic` project mode, the compiler will start a local HTTP server. This server is very simple and meant purely for testing.

You can hit `Ctrl + C` on your terminal to stop the server when you're done.

> "Why do I need a local HTTP server? Can't I just run the project using the `file:///` scheme?"

No, you cannot. I explain why in the [FAQ](https://github.com/kbmackenzie/mewlix/wiki/FAQ). To simplify: Modern browsers heavily limit what code can be run when a page is using the `file:///` scheme.

# Packaging a Project
You can **package** your project into a neat `.zip` archive with the `mewlix package` command:
```bash
mewlix package
```
When you run this command, the compiler will look for a project file, read it, build the project if it hasn't yet been built, and then package the build output into a `.zip` archive with the same name as the project.

When using the `console` or `graphic` project mode, the `.zip` file produced by this command should be compatible with websites like [itch.io](https://itch.io/) and should be fully playable when uploaded.

# Cleaning
You can clean the build output in your project's directory with the `mewlix clean` command:
```bash
mewlix clean
```
This command is rather simple: It looks for a `mewlix.yaml` project file to ensure there's a Mewlix project in the current directory, and it removes the `output` folder from the current directory, if any is found.

# Building Without a Project File
To make the compiler ignore the existence of a project file when building, you can pass in the `-s` or `--standalone` flag. The compiler will use the built-in defaults for a project when you do so.

You can still pass in additional compiler flags to configure your project:
```bash
mewlix build -s "src/" --name "example project" --console
```
