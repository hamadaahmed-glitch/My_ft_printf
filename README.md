*This project has been created as part of the 42 curriculum by hait-h-m.*

# ft_printf

## About the Project

For this project, I had to recreate the behavior of the C function `printf()`.

The main goal was to understand how variadic functions work and how to use `va_list`, `va_start`, `va_arg`, and `va_end` from the `<stdarg.h>` library.

I also had to learn how to read a format string, recognize conversion specifiers, and print different types of data with the correct formatting.

I divided the project into two parts: Mandatory and Bonus.

## Supported Conversions

### Mandatory Part

My `ft_printf()` handles the following conversions:

| Conversion | Description |
|---|---|
| `%c` | Prints a character. |
| `%s` | Prints a string. |
| `%p` | Prints a pointer address in hexadecimal. |
| `%d` | Prints a signed decimal number. |
| `%i` | Prints an integer in base 10. |
| `%u` | Prints an unsigned decimal number. |
| `%x` | Prints a hexadecimal number in lowercase. |
| `%X` | Prints a hexadecimal number in uppercase. |
| `%%` | Prints the `%` character. |

### Bonus Part

For the bonus part, I added support for the following flags:

| Flag | What it does |
|---|---|
| `-` | Aligns the output to the left. |
| `0` | Fills the empty space with zeros. |
| `.` | Sets the precision. |
| `#` | Adds `0x` or `0X` before non-zero hexadecimal numbers. |
| `+` | Adds a plus sign to positive decimal numbers. |
| Space | Adds a space before positive decimal numbers when there is no sign. |

I also implemented field width and precision.

- **Width:** Sets the minimum number of characters to print.
- **Precision for numbers:** Sets the minimum number of digits.
- **Precision for strings:** Sets the maximum number of characters to print.

I also handled some flag combinations. For example, `-` takes priority over `0`, `+` takes priority over the space flag, and numeric precision disables zero-padding.

The function returns the total number of characters printed, or a negative value if an output error occurs.

---

## Project Structure

I separated the mandatory and bonus files into two directories to keep the project organized.

text
My_ft_printf/
│
├── Makefile
├── README.md
│
├── printf/
│   ├── ft_printf.c
│   ├── ft_printf.h
│   ├── ft_print_char.c
│   ├── ft_print_str.c
│   ├── ft_print_ptr.c
│   ├── ft_print_nbr.c
│   ├── ft_print_unsigned.c
│   └── ft_print_hex.c
│
└── printf_bonus/
    ├── ft_printf_bonus.c
    ├── ft_printf_bonus.h
    ├── ft_parser_bonus.c
    ├── ft_utils_bonus.c
    ├── ft_print_char_bonus.c
    ├── ft_print_str_bonus.c
    ├── ft_print_ptr_bonus.c
    ├── ft_print_nbr_bonus.c
    ├── ft_print_unsigned_bonus.c
    └── ft_print_hex_bonus.c


---

## Compilation

I used a Makefile to compile the project with these flags:


-Wall -Wextra -Werror


Here are the available commands:

**Compile the mandatory part:**


make


**Compile the bonus part:**


make bonus


**Remove object files:**

make clean

**Remove object files and the library:**

make fclean

**Clean and compile again:**

make re

Both `make` and `make bonus` generate a static library named `libftprintf.a`. The library contains the object files for the selected part.

## How to Use It

To test my bonus implementation, I can create a `main.c` file:

#include "ft_printf_bonus.h"

int main(void)
{
    int count;

    count = ft_printf("|%-10.5d| |%#8x| |%+d| |% 10d|\n",
            42, 255, 42, 42);
    ft_printf("Characters printed: %d\n", count);
    return (0);
}

First, I compile the bonus part:

make bonus

Then I compile my test program:

cc -Wall -Wextra -Werror -Iprintf_bonus main.c libftprintf.a -o test_printf

Finally, I run it:

./test_printf

For the mandatory part, I use `ft_printf.h` from the `printf` directory and compile the mandatory library with `make`.

## How I Implemented It

### Variadic Functions

I used `va_list` to access the arguments passed to `ft_printf()`.

With `va_start`, I initialize the argument list. Then I use `va_arg` to get each argument depending on the conversion specifier. Finally, I use `va_end` to finish working with the list.

### Parsing the Format String

I read the format string character by character.

When I find a `%`, I check what comes after it to identify the conversion. In the bonus part, I also check the flags, width, and precision before deciding which function to call.

### Handling the Flags

For the bonus, I used a structure to keep the formatting information together, such as the width, precision, and flags.

This makes it easier to pass the information to the different printing functions instead of handling everything in one big function.

### Printing Numbers

I used different bases depending on the conversion:

- Base 10 for decimal numbers.
- Base 16 for hexadecimal numbers.
- The appropriate uppercase or lowercase characters for `%X` and `%x`.

I also had to take care of negative numbers, signs, prefixes, and padding.

### Keeping the Code Organized

I separated the printing functions into different files. This made the project easier to understand, test, and fix when something didn't work as expected.

## Resources

These are some of the resources I used while working on the project:

- `man 3 printf` — To understand how the original `printf()` works.
- `man 3 stdarg` — To understand variadic functions.
- `man 2 write` — To understand how to write characters to standard output.
- *The C Programming Language* by Brian W. Kernighan and Dennis M. Ritchie.

## AI Usage

I used AI as a support tool during the project, mainly to understand some concepts, check edge cases, and review parts of my Makefile.

I still had to work on the implementation, compile the project, and test the functions myself.