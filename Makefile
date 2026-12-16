# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: hait-h-m <marvin@42.fr>                    +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/11/21 17:38:21 by hait-h-m          #+#    #+#              #
#    Updated: 2026/12/16 15:14:41 by hait-h-m         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME        = libftprintf.a

CC          = cc
CFLAGS      = -Wall -Wextra -Werror
AR          = ar rcs
RM          = rm -f

SRCS = printf/ft_printf.c \
       printf/ft_print_char.c \
       printf/ft_print_str.c \
       printf/ft_print_ptr.c \
       printf/ft_print_nbr.c \
       printf/ft_print_unsigned.c \
       printf/ft_print_hex.c

SRCS_BONUS = printf_bonus/ft_printf_bonus.c \
             printf_bonus/ft_parser_bonus.c \
             printf_bonus/ft_utils_bonus.c \
             printf_bonus/ft_print_char_bonus.c \
             printf_bonus/ft_print_str_bonus.c \
             printf_bonus/ft_print_nbr_bonus.c \
             printf_bonus/ft_print_unsigned_bonus.c \
             printf_bonus/ft_print_hex_bonus.c \
             printf_bonus/ft_print_ptr_bonus.c

OBJS        = $(SRCS:.c=.o)
OBJS_BONUS  = $(SRCS_BONUS:.c=.o)

all: $(NAME)

$(NAME): $(OBJS)
	$(AR) $(NAME) $(OBJS)

bonus: .bonus

.bonus: $(OBJS_BONUS)
	$(RM) $(NAME)
	$(AR) $(NAME) $(OBJS_BONUS)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	$(RM) $(OBJS) $(OBJS_BONUS) .bonus

fclean: clean
	$(RM) $(NAME)

re: fclean all

.PHONY: all clean fclean re bonus
