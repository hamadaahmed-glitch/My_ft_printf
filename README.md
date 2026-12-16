*This project has been created as part of the 42 curriculum by hait-h-m.*

# ft_printf

## Description

The goal of this project is to recreate the C function `printf()`, using variadic functions from `<stdarg.h>` and handling different format specifiers.

The project contains a mandatory part and a bonus part.

### Mandatory Conversions

| Conversion | Description |
|---|---|
| `%c` | Prints a character. |
| `%s` | Prints a string. |
| `%p` | Prints a pointer in hexadecimal. |
| `%d` | Prints a signed decimal number. |
| `%i` | Prints an integer in base 10. |
| `%u` | Prints an unsigned decimal number. |
| `%x` | Prints a lowercase hexadecimal number. |
| `%X` | Prints an uppercase hexadecimal number. |
| `%%` | Prints a percent sign. |

### Bonus Flags

| Flag | Description |
|---|---|
| `-` | Left-aligns the output. |
| `0` | Pads the output with zeros. |
| `.` | Sets the precision. |
| `#` | Adds `0x` or `0X` to non-zero hexadecimal numbers. |
| `+` | Adds a sign to positive decimal numbers. |
| Space | Adds a space before positive decimal numbers. |

The bonus also supports field width and precision for numbers and strings.

## Instructions

The project is compiled using a Makefile with `-Wall -Wextra -Werror`.

### Compilation


make

Compiles the mandatory part.


make bonus

Compiles the bonus part.

### Cleaning


make clean
make fclean
make re


- `clean`: Removes object files.
- `fclean`: Removes object files and `libftprintf.a`.
- `re`: Rebuilds the mandatory library.

Both mandatory and bonus builds generate `libftprintf.a`.

### Usage

To test the bonus version, create a `main.c` file:


#include "ft_printf_bonus.h"

int main(void)
{
    int count;

    count = ft_printf("|%-10.5d| |%#8x| |%+d| |% 10d|\n",
            42, 255, 42, 42);
    ft_printf("Characters printed: %d\n", count);
    return (0);
}


Compile and run:


make bonus
cc -Wall -Wextra -Werror -Iprintf_bonus main.c libftprintf.a -o test_printf
./test_printf


For the mandatory version, use `ft_printf.h` and compile with `make`.

## Algorithm and Data Structures

### Variadic Functions

I used `va_list` to access the arguments passed to `ft_printf()`.

- `va_start` initializes the argument list.
- `va_arg` retrieves the next argument.
- `va_end` finishes the argument-list processing.

This allows the function to handle different numbers and types of arguments.

### Format String Parsing

I read the format string character by character. When I encounter `%`, I start parsing the conversion.

For the bonus part, I check the flags, field width, precision, and conversion specifier before calling the corresponding printing function.

The parsing process goes through the format string once, making its complexity O(n), where n is the length of the format string, excluding the time needed to print the output.

### Data Structure

For the bonus part, I use a structure called `t_flags` to store the formatting information:


typedef struct s_flags
{
    int     minus;
    int     zero;
    int     dot;
    int     hash;
    int     space;
    int     plus;
    int     width;
    int     precision;
    char    spec;
}   t_flags;


I chose a structure because it keeps all the information about a conversion together. It also makes it easier to pass formatting options between the parser and printing functions.

### Flag Handling

After parsing, I handle the combinations between flags:

- `-` takes priority over `0`.
- `+` takes priority over the space flag.
- Numeric precision disables zero-padding.

This ensures that the output follows the expected formatting rules.

### Number Conversion and Printing

I use base 10 for decimal conversions and base 16 for hexadecimal conversions.

The printing functions calculate the required padding and handle signs, prefixes, and precision before writing the output.

For number conversion, I use recursive helpers to print digits in the correct order without needing an additional reverse buffer.

I separated the printing functions into different files so each function handles a specific conversion.

## Resources

- `man 3 printf` — printf documentation.
- `man 3 stdarg` — Variadic functions.
- `man 2 write` — The write system call.
- *The C Programming Language* by Brian W. Kernighan and Dennis M. Ritchie.

### AI Usage

I used AI as a support tool during the project for the following tasks:

- Understanding variadic functions and how to use `va_list`.
- Checking formatting rules and flag precedence in the parsing part.
- Reviewing edge cases for numeric precision, pointer conversions, and string formatting.
- Reviewing the Makefile, especially the mandatory and bonus compilation paths.

I used these explanations and suggestions to help me understand and review the project. The final implementation and testing were part of my own work.
