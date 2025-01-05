# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: alvjimen <alvjimen@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2022/06/20 17:19:14 by alvjimen          #+#    #+#              #
#    Updated: 2024/12/12 15:07:51 by alvjimen         ###   ########.fr        #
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
#RULES NAME BEGING
NAME_C					:=	Colleen
NAME_G					:=	Grace
NAME_S					:=	Sully
NAMES					:=	$(NAME_C) $(NAME_G) ${NAME_S}
PROGRAMS				:=	Grace_kid.s Sully_5.o Sully_4.o Sully_3.o Sully_2.o Sully_1.o Sully_5.s Sully_5 Sully_4.s Sully_4 Sully_3.s Sully_3 Sully_2.s Sully_2 Sully_1.s Sully_1




# ALL RULES NAME FOR 
LINKING					:= ld
SRCS-DIR				:=	./
BUILD-DIR				:=	./.build/

BUILD_C					:=	$(addsuffix .o, $(addprefix $(BUILD-DIR), $(NAME_C)))
BUILD_G					:=	$(addsuffix .o, $(addprefix $(BUILD-DIR), $(NAME_G)))
BUILD_S					:=	$(addsuffix .o, $(addprefix $(BUILD-DIR), $(NAME_S)))

# FLAGS
ASMFLAGS				:= -f elf64 -g -w+all
ASMC					:= nasm

RM						:=	rm -rf

# For create directory and print
DIR_DUP					=	mkdir -p $(@D)
END-RULE				=	@echo "$(CSI)$(BLINK)$(END)🎉🎊$(CSI)$(UNBLINK)$(END)$(CSI)$(FOREGROUND)$(GREEN)$(END) $@ $(CSI)$(END)$(CSI)$(BLINK)$(END)🎊$(CSI)$(UNBLINK)$(END)"
# RULES

all: $(NAME_C) $(NAME_G) $(NAME_S)

$(NAME_C): $(BUILD_C)
	$(LINKING) -o $@ $<

$(NAME_G): $(BUILD_G)
	$(LINKING) -o $@ $<

$(NAME_S): $(BUILD_S)
	$(LINKING) -o $@ $<


$(BUILD-DIR)%.o:        $(SRCS-DIR)%.s
	@$(DIR_DUP)
	$(ASMC) $(ASMFLAGS) $< -o $@

clean:
	@$(RM) $(BUILD-DIR) $(PROGRAMS)

fclean: clean
	@$(RM) $(NAMES)

re:
	@$(MAKE) fclean
	@$(MAKE) all

info-%:
	@$(MAKE) --dry-run --always-make $* | grep -v "info"

print-%:
	@$(info '$*'='$($*)')

.PHONY: all clean fclean re info-% print-%
