# GLC — General Language Compiler

**A lightweight, multi-language compiler and interpreter wrapper for Linux.**

GLC is a command-line tool designed to simplify compiling and executing programs across multiple programming languages. Instead of remembering different compiler commands, GLC provides one unified interface for interacting with your installed compilers and interpreters.

## Features

- Unified command-line interface.
- Multiple language and backend support.
- Automatic language detection by file extension.
- Custom backend selection.
- Direct execution of interpreted languages.
- Optional automatic execution of compiled programs.
- Debug and release configuration options.
- Verbose command output.
- Safe backend invocation without `eval`.

## Supported Languages

| Language | Default Backend | Type |
|---|---|---|
| C | GCC | Compiled |
| C++ | G++ | Compiled |
| C# | .NET SDK | Compiled |
| JavaScript | Node.js | Interpreted |
| Python | Python 3 | Interpreted |
| Rust | rustc | Compiled |
| FASM | FASM | Assembler |
| Ruby | Ruby | Interpreted |

GLC relies on the corresponding compiler or interpreter being installed separately.

## Installation

### Clone the Repository

```bash
git clone https://github.com/iz4c810/glc
cd glc
```

### Run the Installer

```bash
chmod +x install.sh
./install.sh
```

The installer places GLC in:

```text
~/.local/bin/glc
```

Make sure `~/.local/bin` is included in your `PATH`.

### Manual Installation

Alternatively, install GLC manually:

```bash
mkdir -p ~/.local/bin
install -m 755 ./glc ~/.local/bin/glc
```

## Usage

General syntax:

```bash
glc -l=<language> [options] <files...> [backend-flags...]
```

You can also omit the language argument when GLC can identify it from the file extension.

### Language Selection

```bash
glc -l=c hello.c
glc -l=cpp hello.cpp
glc -l=cs hello.cs
glc -l=javascript app.js
glc -l=python main.py
glc -l=rust main.rs
glc -l=fasm boot.asm
glc -l=ruby main.rb
```

### Automatic Language Detection

```bash
glc hello.c
glc main.rs
glc app.js
glc main.rb
```

### Running Compiled Programs

Use `-r` to execute the compiled output after successful compilation:

```bash
glc -l=c hello.c -r
glc -l=cpp hello.cpp -r
glc -l=rust main.rs -r
glc -l=fasm boot.asm -r
```

Interpreted languages execute directly:

```bash
glc -l=python main.py
glc -l=ruby main.rb
glc -l=javascript app.js
```

### Custom Backends

Use `-u` to override the default backend:

```bash
glc -l=c -u=clang hello.c
glc -l=cs -u=mcs hello.cs
```

### Debug and Release Modes

Debug builds:

```bash
glc -l=c hello.c -d
```

Release builds:

```bash
glc -l=cpp hello.cpp -R
```

### Verbose Output

Use `-v` to display the commands GLC executes:

```bash
glc -l=rust main.rs -v
```

## Options

| Option | Description |
|---|---|
| `-l`, `--language` | Select programming language |
| `-u`, `--use` | Override compiler or interpreter |
| `-r`, `--run` | Run compiled output |
| `-d`, `--debug` | Enable
