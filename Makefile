NAME		= libft.a

CC			= cc
CFLAGS		= -Wall -Wextra -Werror
AR			= ar rcs
RM			= rm -f

INC_DIR		= include
SRC_DIR		= src
LIBC_DIR	= $(SRC_DIR)/libc
ADD_DIR		= $(SRC_DIR)/additional
BONUS_DIR	= $(SRC_DIR)/bonus

INCLUDES	= -I$(INC_DIR)

SRC			= $(LIBC_DIR)/ft_isalpha.c \
			  $(LIBC_DIR)/ft_isdigit.c \
			  $(LIBC_DIR)/ft_isalnum.c \
			  $(LIBC_DIR)/ft_isascii.c \
			  $(LIBC_DIR)/ft_isprint.c \
			  $(LIBC_DIR)/ft_strlen.c \
			  $(LIBC_DIR)/ft_memset.c \
			  $(LIBC_DIR)/ft_bzero.c \
			  $(LIBC_DIR)/ft_memcpy.c \
			  $(LIBC_DIR)/ft_memmove.c \
			  $(LIBC_DIR)/ft_strlcpy.c \
			  $(LIBC_DIR)/ft_strlcat.c \
			  $(ADD_DIR)/ft_calloc.c \
			  $(LIBC_DIR)/ft_strdup.c \
			  $(LIBC_DIR)/ft_toupper.c \
			  $(LIBC_DIR)/ft_tolower.c \
			  $(LIBC_DIR)/ft_strchr.c \
			  $(LIBC_DIR)/ft_strncmp.c \
			  $(LIBC_DIR)/ft_memchr.c \
			  $(LIBC_DIR)/ft_memcmp.c \
			  $(LIBC_DIR)/ft_strnstr.c \
			  $(LIBC_DIR)/ft_atoi.c \
			  $(LIBC_DIR)/ft_strrchr.c \
			  $(ADD_DIR)/ft_substr.c \
			  $(ADD_DIR)/ft_strjoin.c \
			  $(ADD_DIR)/ft_strtrim.c \
			  $(ADD_DIR)/ft_split.c \
			  $(ADD_DIR)/ft_itoa.c \
			  $(ADD_DIR)/ft_strmapi.c \
			  $(ADD_DIR)/ft_striteri.c \
			  $(ADD_DIR)/ft_putchar_fd.c \
			  $(ADD_DIR)/ft_putstr_fd.c \
			  $(ADD_DIR)/ft_putendl_fd.c \
			  $(ADD_DIR)/ft_putnbr_fd.c

SRC_BONUS	= $(BONUS_DIR)/ft_lstnew_bonus.c \
			  $(BONUS_DIR)/ft_lstadd_front_bonus.c \
			  $(BONUS_DIR)/ft_lstsize_bonus.c \
			  $(BONUS_DIR)/ft_lstlast_bonus.c \
			  $(BONUS_DIR)/ft_lstadd_back_bonus.c \
			  $(BONUS_DIR)/ft_lstdelone_bonus.c \
			  $(BONUS_DIR)/ft_lstclear_bonus.c \
			  $(BONUS_DIR)/ft_lstiter_bonus.c \
			  $(BONUS_DIR)/ft_lstmap_bonus.c

OBJ			= $(SRC:.c=.o)
OBJ_BONUS	= $(SRC_BONUS:.c=.o)

all: $(NAME)

$(NAME): $(OBJ)
	$(AR) $(NAME) $(OBJ)

bonus: $(OBJ) $(OBJ_BONUS)
	$(AR) $(NAME) $(OBJ) $(OBJ_BONUS)

%.o: %.c $(INC_DIR)/libft.h
	$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

clean:
	$(RM) $(OBJ) $(OBJ_BONUS)

fclean: clean
	$(RM) $(NAME)

re: fclean all

.PHONY: all bonus clean fclean re