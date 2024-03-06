A Mewlix project is a collection of yarn balls, resource files and compiler flags + options, all of which are specified in a `.mewlix` project file in the root of the project's directory.

![Looping animation of a cartoon cat playing with a ball of yarn.](https://github.com/KBMackenzie/mewlix/wiki/imgs/cat-shelf.webp)

## Project File
A `.mewlix` project file is a [YAML](https://yaml.org/) file that holds information about your project.

You can **create a new project** in your current directory with the `mewlix new` command, passing in the name for your new project:
```bash
mewlix new example-project
```
To know more, read the [documentation page for the command-line interface](https://github.com/KBMackenzie/mewlix/wiki/CLI).

When you create a new project, a `.mewlix` project file will be added to your current directory. The project file will have the same name as your project, and the `.mewlix` extension.

The default structure of a `.mewlix` project file looks like this:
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

### Name
The name of your project. This field is optional. The name is used in log messages and in the auto-generated `README.md` file in your project's `output` folder.

### Description
A description for your project. This field is entirely optional; the description will only ever be used inside of the auto-generated `README.md` file in your project's `output` folder.

### Mode
Your project's `mode` determines what frontend template the compiler will use when compiling it.

There are **three** available project modes:
| Mode    | Description                                                  |
|---------|--------------------------------------------------------------|
| console | The console frontend template will be used for your project. |
| graphic | The graphic frontend template will be used for your project. |
| library | No frontend template will be used for your project.          |

To learn more, read the documentation page for the [console](https://github.com/KBMackenzie/mewlix/wiki/Console) and [graphic](https://github.com/KBMackenzie/mewlix/wiki/Graphic) templates!

### Entrypoint
The string key for your project's main yarn ball: the yarn ball that will be evaluated first at runtime. This field is optional, and its default key is `main`.

### Port
The port number to use when running your project in a local server through the `mewlix run` command. The number should be an integer. Setting it to `auto` tells the compiler to use the default port for Mewlix: `8143`.

This field is optional, and its default value is `auto`. You really shouldn't change this unless you know what you're doing. 

### Sources
A list of paths for your project's source files. Instead of listing individual files, you're **highly encouraged** to list a directory instead, like `src/`: When a directory is added to this list, the compiler will recursively look for `.mews` files in the specified directory and all of its sub-directories. The majority of the time, `src/` is the only directory you need in this list.

**Note:** All paths added to this list should be **relative to the project's folder**. Be sure to keep all your source files inside of your project folder. Paths to files outside of the project folder will lead to a compiler error.

### Assets
A list of paths for your project's 'assets': any file or directory you wish to include in the compiled project. When you build a project, all asset files are copied to the `output/` folder. If you include a directory in this list, the entire directory (and all of its subdirectories) are copied recursively.

**Note:** All paths added to this list should be **relative to the project's folder**. Be sure to keep all your asset files inside of your project folder. Paths to files outside of the project folder will lead to a compiler error.

### Special Imports
The `specialImports` field is a little unique: It can be used to safely import Javascript objects into Mewlix.

In this field you can associate string keys with Javascript expressions in a YAML object:
```yaml
specialImports:
  example: {}
```
When any such key is imported inside a Mewlix yarn ball with a `takes` statement, the import statement is compiled into a call to an API function, and the expression associated with the key is passed as argument to that function.

If the expression associated with the key *doesn't* result in an object, an exception will be thrown. If it does result in an object, that object will be wrapped in an instance of `Mewlix.BoxWrapper`, making it usable from inside a Mewlix yarn ball.

**Example:** Let's say I want to make Javascript's `Math` object available in Mewlix as a special import with the key `math`. All I would need to do is this:
```yaml
specialImports:
  math: globalThis.Math
```

And now, when I import the `math` yarn ball in a Mewlix project, the import statement gets compiled into the following Javascript statement:
```js
const math = Mewlix.wrap(globalThis.Math);
```

*This can be unsafe*, so use it carefully. You can absolutely break your project with this.

To learn more about special imports, read the [documentation on language extensions](#)!

### Flags
Additional flags you can pass to the Mewlix compiler. This list can contain the following values:
| String      | Description                                                            |
|-------------|------------------------------------------------------------------------|
| `quiet`     | Silence log messages. Error messages will still be logged to `stderr`. |
| `no-std`    | Tell the compiler not to implicitly import `std` in yarn balls.        |
| `no-readme` | Tell the compiler not to generate a `README.md` file.                  |

## Building a Project
You can build your project with the `mewlix build` command:
```bash
mewlix build
```
When you run this command, the compiler will look for a `.mewlix` project file in the current directory. This search is not recursive: the compiler will **not** look at sub-directories. If a project file is found. the compiler will read it and use the project data to build your project. The build output is always placed in the `output` folder.

## Running a Project
You can run your project in a local server with the `mewlix run` command:
```bash
mewlix run
```
When you run this command, the compiler will look for a project file, read it, build the project if it hasn't yet been built, and then run the built project in a simple local HTTP server. This simple server is meant purely for testing.

You can hit `Ctrl + C` on your terminal to stop the server when you're done.

> "Why do I need a local HTTP server? Can't I just run the project using the `file:///` scheme?"

No, you cannot. I explain why in the [FAQ](https://github.com/KBMackenzie/mewlix/wiki/FAQ). To simplify: Modern browsers heavily limit what code can be run when a page is using the `file:///` scheme.

## Packaging a Project
You can **package** your project into a neat `.zip` archive with the `mewlix package` command:
```bash
mewlix package
```
When you run this command, the compiler will look for a project file, read it, build the project if it hasn't yet been built, and then package the build output into a `.zip` archive with the same name as the project.

The `.zip` file produced by this command can be uploaded to [itch.io](https://itch.io/), and your project will most likely be playable in the browser if you've built your project in `console` or `graphic` mode.

## Cleaning a Project
You can clean the build output in your project's directory with the `mewlix clean` command:
```bash
mewlix clean
```
This command is rather simple: It looks for a `.mewlix` project file to ensure there's a Mewlix project in the current directory, and it removes the `output` folder from the current directory, if any is found.

## Building Without a Project File
To make the compiler ignore the existence of a project file when building, you can pass in the `-s` or `--standalone` flag. The compiler will use the built-in defaults for a project when you do so.

You can still pass in additional compiler flags to configure your project:
```bash
mewlix build -s 'src/' --name example --console --entrypoint example
```
