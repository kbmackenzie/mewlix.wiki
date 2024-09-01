Mewlix's compiler comes with a helpful command-line interface, with the following commands available:
| Command   | Description                                                 |
|-----------|-------------------------------------------------------------|
| `new`     | Create a new Mewlix project in the current directory.       |
| `build`   | Build project.                                              |
| `run`     | Run project. Its behavior differs based on project mode.    |
| `package` | Package project's build output into a `.zip` file.          |
| `clean`   | Clean the project directory.                                |

Read the [documentation page for project files](https://github.com/kbmackenzie/mewlix/wiki/Packaging#project-file) to know more about each of these compiler options.

# Text Encoding
A Mewlix source file should be an **UTF-8** text file and should have the `.mews` extension.

The compiler will reject any files that aren't encoded in UTF-8.

# Getting Help
The Mewlix compiler includes a detailed `--help` message explaining its commands:
```
mewlix - a compiler for a cat-oriented programming language

Usage: mewlix COMMAND

Available options:
  -h,--help                Show this help text

Available commands:
  build                    Build project
  run                      Run project
  package                  Package project's build output into a .zip archive
  new                      Create a new project in the current directory
  clean                    Clean project directory, removing build folder
```

... And a detailed `--help` message for every command available, too:

## `new --help`
```
Usage: mewlix new [NAME] [(-c|--console) | (-g|--graphic) | (-n|--node)]

  Create a new project in the current directory

Available options:
  -c,--console             Console template
  -g,--graphic             Graphic template
  -n,--node                Node.js template
  -h,--help                Show this help text
```

## `build --help`
```
Usage: mewlix build [FILES] [-o|--name STRING] [-e|--entrypoint KEY] 
                    [(-c|--console) | (-g|--graphic) | (-n|--node)] 
                    [-a|--asset PATH] [-q|--quiet] [-p|--pretty] [--no-std] 
                    [--no-readme] [-s|--standalone]

  Build project

Available options:
  -o,--name STRING         Project name
  -e,--entrypoint KEY      Project entrypoint
  -c,--console             Console template
  -g,--graphic             Graphic template
  -n,--node                Node.js template
  -a,--asset PATH          Project asset
  -q,--quiet               Silence compiler messages
  -p,--pretty              Prettify compiler output
  --no-std                 Do not include std library binding when compiling
  --no-readme              Do not auto-generate a README file
  -s,--standalone          Ignore project file, use project defaults
  -h,--help                Show this help text
```

## `run --help`
```
Usage: mewlix run [FILES] [-o|--name STRING] [-e|--entrypoint KEY] 
                  [(-c|--console) | (-g|--graphic) | (-n|--node)] 
                  [-a|--asset PATH] [-q|--quiet] [-p|--pretty] [--no-std] 
                  [--no-readme] [-s|--standalone] [--port INT] [-r|--rebuild] 
                  [--no-browser]

  Run project

Available options:
  -o,--name STRING         Project name
  -e,--entrypoint KEY      Project entrypoint
  -c,--console             Console template
  -g,--graphic             Graphic template
  -n,--node                Node.js template
  -a,--asset PATH          Project asset
  -q,--quiet               Silence compiler messages
  -p,--pretty              Prettify compiler output
  --no-std                 Do not include std library binding when compiling
  --no-readme              Do not auto-generate a README file
  -s,--standalone          Ignore project file, use project defaults
  --port INT               Port number to use when running project
  -r,--rebuild             Rebuild project
  --no-browser             Don't launch web browser when running project
  -h,--help                Show this help text
```

## `package --help`
```
Usage: mewlix package [FILES] [-o|--name STRING] [-e|--entrypoint KEY] 
                      [(-c|--console) | (-g|--graphic) | (-n|--node)] 
                      [-a|--asset PATH] [-q|--quiet] [-p|--pretty] [--no-std] 
                      [--no-readme] [-s|--standalone]

  Package project's build output into a .zip archive

Available options:
  -o,--name STRING         Project name
  -e,--entrypoint KEY      Project entrypoint
  -c,--console             Console template
  -g,--graphic             Graphic template
  -n,--node                Node.js template
  -a,--asset PATH          Project asset
  -q,--quiet               Silence compiler messages
  -p,--pretty              Prettify compiler output
  --no-std                 Do not include std library binding when compiling
  --no-readme              Do not auto-generate a README file
  -s,--standalone          Ignore project file, use project defaults
  -h,--help                Show this help text
```

## `clean --help`
```
Usage: mewlix clean [-s|--standalone]

  Clean project directory, removing build folder

Available options:
  -s,--standalone          Ignore project file, use project defaults
  -h,--help                Show this help text
```

# Compiler Options
Mewlix's compiler accepts a number of options for the `build`, `run` and `package` commands:

## `-q` / `--quiet`
Silence log messages. The compiler won't log anything to `stdout` when you use this flag.

**Note:** Any error messages will still be logged to `stderr`!

## `-p` / `--pretty`
Prettify compilation output. This makes the generated `yarnballs.js` file more readable by adding indentation and linebreaks.

## `--no-std`
Tells the compiler not to implicitly import the `std` module when compiling yarn balls.

You can do this if you wish to manually import the `std` module with an alias to avoid possible name conflicts, as such:
```mewlix
takes std as _std
```

## `--no-readme`
Do not auto-generate a `README.md` file when building a project.

## `-s` / `--standalone`
Ignore the existence of a project file in the current directory and use project defaults instead.

This option is useful if you wish to build a single `.mews` file once, without creating a whole new project:
```bash
mewlix build -s "src/" --name "example project" --console
```

## `--no-browser`
Do not automatically launch web browser when running project (only valid if using `console` or `graphic` mode).

This flag is only valid for the `run` command!
