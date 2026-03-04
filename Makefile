NAME     = lib/libft.a
CC       = cc
CFLAGS   = -Wall -Werror -Wextra -I include
OBJ_DIR  = obj
LIB_DIR  = lib
SRC_DIR  = src
INC_DIR  = include
RM       = rm -rf
MAIN_EXE = program

SRCS_NAMES =	ft_isalpha.c	\
				ft_isdigit.c	\
				ft_isalnum.c	\
				ft_isascii.c	\
				ft_isprint.c	\
				ft_strlen.c		\
				ft_memset.c		\
				ft_bzero.c		\
				ft_memcpy.c		\
				ft_memmove.c	\
				ft_strlcpy.c	\
				ft_strlcat.c	\
				ft_toupper.c	\
				ft_tolower.c	\
				ft_strchr.c		\
				ft_strrchr.c	\
				ft_strncmp.c	\
				ft_memchr.c		\
				ft_memcmp.c		\
				ft_strnstr.c	\
				ft_atoi.c		\
				ft_calloc.c		\
				ft_strdup.c		\
				ft_substr.c		\
				ft_strjoin.c	\
				ft_strtrim.c	\
				ft_split.c		\
				ft_itoa.c		\
				ft_strmapi.c	\
				ft_striteri.c	\
				ft_putchar_fd.c	\
				ft_putstr_fd.c	\
				ft_putendl_fd.c	\
				ft_putnbr_fd.c

BONUS_NAMES =	ft_lstnew.c			\
				ft_lstadd_front.c	\
				ft_lstsize.c		\
				ft_lstlast.c		\
				ft_lstadd_back.c	\
				ft_lstdelone.c		\
				ft_lstclear.c		\
				ft_lstiter.c		\
				ft_lstmap.c

OBJS       = $(addprefix $(OBJ_DIR)/, $(SRCS_NAMES:.c=.o))
OBJS_BONUS = $(addprefix $(OBJ_DIR)/, $(SRCS_NAMES:.c=.o) $(BONUS_NAMES:.c=.o))

# Colors
GREEN  := \033[1;32m
BLUE   := \033[1;34m
YELLOW := \033[1;33m
RED    := \033[1;31m
CYAN   := \033[1;36m
RESET  := \033[0m

all: $(NAME)
	@echo "$(GREEN)✓ Build complete: $(NAME)$(RESET)"

$(NAME): $(OBJS) | $(LIB_DIR)
	@echo "$(BLUE)... Creating archive $(NAME)...$(RESET)"
	@ar -cr $(NAME) $(OBJS)

bonus: $(OBJS_BONUS) | $(LIB_DIR)
	@echo "$(BLUE)... Creating archive $(NAME) with bonus...$(RESET)"
	@ar -cr $(NAME) $(OBJS_BONUS)

run: $(NAME)
	@echo "$(CYAN)▶ Compiling main.c...$(RESET)"
	@$(CC) $(CFLAGS) main.c -L $(LIB_DIR) -lft -o $(MAIN_EXE)
	@echo "$(CYAN)▶ Running $(MAIN_EXE)...$(RESET)"
	@./$(MAIN_EXE)

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c $(INC_DIR)/libft.h | $(OBJ_DIR)
	@echo "$(YELLOW)... Compiling $<...$(RESET)"
	@$(CC) $(CFLAGS) -c $< -o $@

$(OBJ_DIR):
	@echo "$(BLUE)... Creating $(OBJ_DIR) directory...$(RESET)"
	@mkdir -p $(OBJ_DIR)

$(LIB_DIR):
	@echo "$(BLUE)... Creating $(LIB_DIR) directory...$(RESET)"
	@mkdir -p $(LIB_DIR)

clean:
	@echo "$(RED)... Cleaning object files...$(RESET)"
	@$(RM) $(OBJ_DIR)
	@echo "$(GREEN)✓ Clean complete$(RESET)"

fclean: clean
	@echo "$(RED)... Removing $(LIB_DIR) and $(MAIN_EXE)...$(RESET)"
	@$(RM) $(LIB_DIR) $(MAIN_EXE)

re: fclean all

.PHONY: all bonus run clean fclean re
