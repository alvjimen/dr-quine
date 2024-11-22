# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: alvjimen <alvjimen@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2022/06/20 17:19:14 by alvjimen          #+#    #+#              #
#    Updated: 2024/11/18 18:22:47 by alvjimen         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

MAKEFLAGS				:=	--no-print-directory
## ANSI
CSI						:=	\033[
FOREGROUND				:=	3
BACKGROUND				:=	4
BLINK					:=	5
UNBLINK					:=	25
FOREGROUND_BRIGHT		:=	9
BACKGROUND_BRIGHT		:=	10
FORE/BACKGROUND_SET		:=	8
						#red_number 0-255;green_number 0-255; blue_number 0-255;
RGB						:=	;2;#255;0;0
3-4BITS					:=	:5:#nm
BLACK					:=	0
RED						:=	1
GREEN					:=	2
YELLOW					:=	3
BLUE					:=	4
MAGENTA					:=	5
LIGHT_BLUE				:=	6
END						:=	m
#END ANSI
SHELL					:=	/bin/sh
LIB-PREFIX				:=	lib
#RULES NAME BEGING
NAME					:=	$(LIB-PREFIX)asm.a
# ALL RULES NAME FOR 
SRCS-DIR				:=	./srcs/
MANDATORY-DIR			:=	mandatory/
BONUS-DIR				:=	bonus/
BUILD-DIR				:=	./.build/

MANDATORY-TEST			:=	mandatory_main_test
BONUS-TEST				:=	bonus_main_test

MANDATORY-SRC			:=	ft_strlen\
							ft_strcmp\
							ft_strcpy\
							ft_write\
							ft_read\
							ft_strdup\

BONUS-SRC				:=	ft_atoi_base\
							ft_list_push_front\
							ft_list_size\
							ft_list_sort\
							ft_list_remove_if\

MANDATORY-SRC			:=	$(MANDATORY-SRC:%=$(MANDATORY-DIR)%)
BONUS-SRC				:=	$(BONUS-SRC:%=$(BONUS-DIR)%)

SRC						:=	$(MANDATORY-SRC)

BUILD					:=	$(addsuffix .o, $(addprefix $(BUILD-DIR), $(SRC)))

#DEPS					:=	$(BUILD:.o=.d)
# FLAGS
ASMFLAGS				:= -f elf64 -g -w+x
ASMC					:= nasm

AR						:=	ar
ARFLAGS					:=	-rcs
RM						:=	rm -rf

CC						:= gcc
CFLAGS					:= -Wall -Werror -Wextra

PROGRAMS				:= test_mandatory.out \
						   test_bonus.out

#INCLUDE					:=	-I $(INC-DIR
# For create directory and print
DIR_DUP					=	mkdir -p $(@D)
END-RULE				=	@echo "$(CSI)$(BLINK)$(END)🎉🎊$(CSI)$(UNBLINK)$(END)$(CSI)$(FOREGROUND)$(GREEN)$(END) $@ $(CSI)$(END)$(CSI)$(BLINK)$(END)🎊$(CSI)$(UNBLINK)$(END)"
# RULES

all:
	@$(MAKE) $(NAME)

bonus:
	@$(MAKE) MANDATORY-SRC="$(BONUS-SRC)" $(NAME)
	

$(NAME): $(BUILD)
	@$(AR) $(ARFLAGS) $(NAME) $^

$(BUILD-DIR)%.o:        $(SRCS-DIR)%.s
	@$(DIR_DUP)
	@$(ASMC) $(ASMFLAGS) $< -o $@

clean:
	@$(RM) $(BUILD-DIR) $(PROGRAMS)

fclean: clean
	@$(RM) $(NAMES)

re:
	@$(MAKE) fclean
	@$(MAKE) all

test: $(NAME)
	gcc -c tests/main_mandatory.c -o .build/mandatory/main_mandatory.o
	gcc .build/mandatory/main_mandatory.o -o test_mandatory.out -L . -l asm

test_bonus: bonus
	gcc -c tests/main_bonus.c -o .build/bonus/main_bonus.o
	gcc .build/bonus/main_bonus.o -o test_bonus.out -L . -l asm

info-%:
	@$(MAKE) --dry-run --always-make $* | grep -v "info"

print-%:
	@$(info '$*'='$($*)')

.PHONY: all clean fclean re info-% print-% test_bonus test
