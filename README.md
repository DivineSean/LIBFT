# libft

This is my own implementation of some standard C library functions, built from scratch without using the originals. The goal was to understand how these functions actually work under the hood instead of just calling them blindly.

Built as part of the 42 curriculum. The output is a static library `libft.a` that lives in the `lib/` folder and can be linked into any future C project.

---

## Project structure

```
libft/
├── src/        all the .c source files
├── include/    libft.h header
├── lib/        libft.a ends up here after make
├── obj/        compiled object files, auto-created
├── main.c      starter file you can modify and run
├── Makefile
└── README.md
```

---

## How to build

```
make          builds lib/libft.a
make bonus    builds lib/libft.a including the linked list functions
make run      builds the library then compiles and runs main.c
make clean    removes obj/
make fclean   removes obj/ lib/ and the program binary
make re       fclean then build again
```

---

## Functions

### Character checks

| Function | What it does |
|---|---|
| `ft_isalpha` | returns 1 if the character is a letter |
| `ft_isdigit` | returns 1 if the character is a digit 0-9 |
| `ft_isalnum` | returns 1 if the character is a letter or digit |
| `ft_isascii` | returns 1 if the character is in the ASCII table |
| `ft_isprint` | returns 1 if the character is printable |
| `ft_toupper` | converts a lowercase letter to uppercase |
| `ft_tolower` | converts an uppercase letter to lowercase |

### Memory

| Function | What it does |
|---|---|
| `ft_memset` | fills a block of memory with a given byte value |
| `ft_bzero` | fills a block of memory with zeros |
| `ft_memcpy` | copies n bytes from src to dst, no overlap handling |
| `ft_memmove` | copies n bytes from src to dst, handles overlap safely |
| `ft_memchr` | searches for a byte in a memory block |
| `ft_memcmp` | compares two memory blocks byte by byte |
| `ft_calloc` | allocates memory and zeroes it out |

### Strings

| Function | What it does |
|---|---|
| `ft_strlen` | returns the length of a string |
| `ft_strlcpy` | copies a string into a buffer with a size limit |
| `ft_strlcat` | appends a string to a buffer with a size limit |
| `ft_strchr` | finds the first occurrence of a character in a string |
| `ft_strrchr` | finds the last occurrence of a character in a string |
| `ft_strncmp` | compares two strings up to n characters |
| `ft_strnstr` | finds a substring inside a string within a length limit |
| `ft_strdup` | duplicates a string by allocating new memory |
| `ft_substr` | extracts a substring from a string |
| `ft_strjoin` | joins two strings into a new allocated string |
| `ft_strtrim` | removes characters from the start and end of a string |
| `ft_split` | splits a string by a delimiter into an array of strings |
| `ft_strmapi` | applies a function to each character and returns a new string |
| `ft_striteri` | applies a function to each character in place |

### Conversion

| Function | What it does |
|---|---|
| `ft_atoi` | converts a string to an integer |
| `ft_itoa` | converts an integer to a string |

### Output

| Function | What it does |
|---|---|
| `ft_putchar_fd` | writes a character to a file descriptor |
| `ft_putstr_fd` | writes a string to a file descriptor |
| `ft_putendl_fd` | writes a string followed by a newline to a file descriptor |
| `ft_putnbr_fd` | writes an integer to a file descriptor |

### Linked list (bonus)

The linked list uses this structure:

```c
typedef struct s_list
{
    void          *content;
    struct s_list *next;
} t_list;
```

| Function | What it does |
|---|---|
| `ft_lstnew` | creates a new list node with given content |
| `ft_lstadd_front` | adds a node at the beginning of the list |
| `ft_lstadd_back` | adds a node at the end of the list |
| `ft_lstsize` | returns the number of nodes in the list |
| `ft_lstlast` | returns the last node of the list |
| `ft_lstdelone` | frees one node using a given delete function |
| `ft_lstclear` | frees the entire list using a given delete function |
| `ft_lstiter` | applies a function to the content of each node |
| `ft_lstmap` | applies a function to each node and returns a new list |

---

## How to use it in another project

After running `make`, you get `lib/libft.a` and the header is in `include/libft.h`. Copy both into your project and link like this:

```
cc main.c -I include -L lib -lft -o program
```

`-I include` tells the compiler where to find the header, `-L lib` tells the linker where to find the archive, and `-lft` links it.
