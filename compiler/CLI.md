Mewlix's compiler comes with a helpful command-line interface, with the following commands available:
| Command   | Description                                                 |
|-----------|-------------------------------------------------------------|
| `new`     | Create a new Mewlix project in the current directory.       |
| `build`   | Build a Mewlix project.                                     |
| `run`     | Run a Mewlix project in a simple HTTP server.               |
| `package` | Package a Mewlix project's build output into a `.zip` file. |
| `clean`   | Clean the project directory.                                |

Read the [documentation page for project files](https://github.com/KBMackenzie/mewlix/wiki/Project#project-file) to know more about each of these compiler options.

## Text Encoding
A Mewlix source file should be an **UTF-8** text file and should have the `.mews` extension.

The compiler will reject any files that aren't encoded in UTF-8.

## Getting Help
The Mewlix compiler includes a detailed `--help` message explaining its commands:
```
mewlix - a compiler for a cat-oriented programming language

Usage: mewlix COMMAND

Available options:
  -h,--help                Show this help text

Available commands:
  build                    Build project
  run                      Run project in a local HTTP server
  package                  Package project's build output into a .zip archive
  new                      Create a new project in the current directory
  clean                    Clean project directory, removing 'output' folder
```

... And a detailed `--help` message for every command available, too:

### `new --help`
```
Usage: mewlix new [NAME] [(-c|--console) | (-g|--graphic) | (-l|--library)]

  Create a new project in the current directory

Available options:
  -c,--console             Console template
  -g,--graphic             Graphic template
  -l,--library             No template
  -h,--help                Show this help text
```

### `build --help`
```
Usage: mewlix build [FILES] [-n|--name STRING] [-e|--entrypoint KEY] 
                    [(-c|--console) | (-g|--graphic) | (-l|--library)] 
                    [-a|--asset PATH] [-q|--quiet] [--no-std] [--no-readme] 
                    [-s|--standalone]

  Build project

Available options:
  -n,--name STRING         Project name
  -e,--entrypoint KEY      Project entrypoint
  -c,--console             Console template
  -g,--graphic             Graphic template
  -l,--library             No template
  -a,--asset PATH          Project asset
  -q,--quiet               Silence compiler messages
  --no-std                 Do not include std library binding when compiling
  --no-readme              Do not auto-generate a README file
  -s,--standalone          Ignore project file, use project defaults
  -h,--help                Show this help text
```

### `run --help`
```
Usage: mewlix run [FILES] [-n|--name STRING] [-e|--entrypoint KEY] 
                  [(-c|--console) | (-g|--graphic) | (-l|--library)] 
                  [-a|--asset PATH] [-q|--quiet] [--no-std] [--no-readme] 
                  [-s|--standalone] [-p|--port INT]

  Run project in a local HTTP server

Available options:
  -n,--name STRING         Project name
  -e,--entrypoint KEY      Project entrypoint
  -c,--console             Console template
  -g,--graphic             Graphic template
  -l,--library             No template
  -a,--asset PATH          Project asset
  -q,--quiet               Silence compiler messages
  --no-std                 Do not include std library binding when compiling
  --no-readme              Do not auto-generate a README file
  -s,--standalone          Ignore project file, use project defaults
  -p,--port INT            Port number to use when running the project
  -h,--help                Show this help text
```

### `package --help`
```
Usage: mewlix package [FILES] [-n|--name STRING] [-e|--entrypoint KEY] 
                      [(-c|--console) | (-g|--graphic) | (-l|--library)] 
                      [-a|--asset PATH] [-q|--quiet] [--no-std] [--no-readme] 
                      [-s|--standalone]

  Package project's build output into a .zip archive

Available options:
  -n,--name STRING         Project name
  -e,--entrypoint KEY      Project entrypoint
  -c,--console             Console template
  -g,--graphic             Graphic template
  -l,--library             No template
  -a,--asset PATH          Project asset
  -q,--quiet               Silence compiler messages
  --no-std                 Do not include std library binding when compiling
  --no-readme              Do not auto-generate a README file
  -s,--standalone          Ignore project file, use project defaults
  -h,--help                Show this help text
```

### `clean --help`
```
Usage: mewlix clean [-s|--standalone]

  Clean project directory, removing 'output' folder

Available options:
  -s,--standalone          Ignore project file, use project defaults
  -h,--help                Show this help text
```

## Compilation Options
Mewlix's compiler accepts a number of options for the `build`, `run` and `package` commands:

### `-q` / `--quiet`
Silence log messages. The compiler won't log anything to `stdout` when you use this flag.

**Note:** Any error messages will still be logged to `stderr`!

----

### `--no-std`
Tells the compiler not to implicitly import the `std` module when compiling yarn balls.

You can do this if you wish to manually import the `std` module with an alias to avoid possible name conflicts, as such:
```mewlix
takes std as _std
```

----

### `--no-readme`
Tells the compiler not to generate a `README.md` file when building a project.

----

### `-s` / `--standalone`
Ignore the existence of a project file in the current directory and use project defaults instead.

This option is useful if you wish to build a single `.mews` file once, without creating a whole new project:
```bash
mewlix build -s 'src/' --name example --console --entrypoint example
```
