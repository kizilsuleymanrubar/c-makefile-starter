# C Test Environment

A simple Makefile template for writing and trying out test code in pure C.

## Project Structure

```
.
├── inc/        # Header files (.h)
├── src/        # Source files (.c)
├── Makefile
└── README.md
```

Build output is generated in the `build/` directory.

## Requirements

- GCC
- GNU Make
- GDB (only for `make debug`)

## Usage

| Command | Description |
|---|---|
| `make` | Builds the project |
| `make run` | Builds and runs the program |
| `make debug` | Builds and opens the program in GDB |
| `make clean` | Removes the `build/` directory |

## Notes

- Code is compiled with `-Wall -Wextra -Werror`, so warnings are treated as errors.
- Changing any `.h` file rebuilds all source files.
- After deleting a `.c` file or editing the Makefile, run `make clean` and build again.
