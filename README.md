*This project has been created as part of the 42 curriculum by
oaletham.*

# 42-libft

## Description

Libft is a custom C library developed as part of the 42 curriculum.\
The goal of this project is to reimplement a set of standard C library
(libc) functions, as well as create additional utility functions and a
linked list API.

This project helps build strong foundations in: - Memory management -
String manipulation - Pointer handling - Data structures (linked lists)

The library is compiled into a static archive (`libft.a`) that can be
reused in future projects.

------------------------------------------------------------------------

## Instructions

### Build the library

``` bash
make
```

### Clean object files

``` bash
make clean
```

### Remove everything

``` bash
make fclean
```

### Rebuild

``` bash
make re
```

### Bonus (linked list)

``` bash
make bonus
```

------------------------------------------------------------------------

## Library Content

### Part 1 - Libc functions

Reimplementation of standard libc functions with `ft_` prefix: -
Character checks: isalpha, isdigit, isalnum, isascii, isprint - Memory:
memset, bzero, memcpy, memmove, memchr, memcmp - Strings: strlen,
strlcpy, strlcat, strchr, strrchr, strncmp, strnstr - Conversion: atoi -
Allocation: calloc, strdup - Case: toupper, tolower

------------------------------------------------------------------------

### Part 2 - Additional functions

Custom utility functions: - ft_substr - ft_strjoin - ft_strtrim -
ft_split - ft_itoa - ft_strmapi - ft_striteri - ft_putchar_fd -
ft_putstr_fd - ft_putendl_fd - ft_putnbr_fd

------------------------------------------------------------------------

### Part 3 - Linked List (Bonus)

Implementation of a generic linked list: - ft_lstnew - ft_lstadd_front -
ft_lstsize - ft_lstlast - ft_lstadd_back - ft_lstdelone - ft_lstclear -
ft_lstiter - ft_lstmap

------------------------------------------------------------------------

## Technical Details

-   Written in C
-   Compiled with: `-Wall -Wextra -Werror`
-   No memory leaks allowed
-   Static library created using `ar`

------------------------------------------------------------------------

## Resources

-   man pages (Linux manual)
-   42 subject PDF
-   C standard library documentation

### AI Usage

AI was used only for: - Structuring the repository - Writing
documentation (README) - Understanding concepts when stuck

All implementations were written manually to ensure full understanding.

------------------------------------------------------------------------

## Notes

This project is a foundational step in the 42 curriculum, focusing on
building strong programming fundamentals without relying on external
libraries.
