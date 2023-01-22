# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: mmaqbour <mmaqbour@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2023/01/22 09:14:00 by mmaqbour          #+#    #+#              #
#    Updated: 2023/01/22 09:14:00 by mmaqbour         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

CLIENT = client.c utils.c
CLIENT_NAME = client
OBJ_CLI = $(CLIENT:.c=.o)

SERVER = server.c utils.c
SERVER_NAME = server
OBJ_SER = $(SERVER:.c=.o)

HEADERS = minitalk.h

CC = cc
FLAGS = -Wall -Wextra -Werror
RM = rm -rf

%.o: %.c
	$(CC) $(FLAGS) -c $< -o $@

all: $(CLIENT_NAME) $(SERVER_NAME)

$(SERVER_NAME): $(OBJ_SER) $(HEADERS)
	$(CC) $(FLAGS) $(OBJ_SER) -o $(SERVER_NAME)

$(CLIENT_NAME): $(OBJ_CLI) $(HEADERS)
	$(CC) $(FLAGS) $(OBJ_CLI) -o $(CLIENT_NAME)

clean:
	$(RM) $(OBJ_CLI) $(OBJ_SER)

fclean: clean
	$(RM) $(SERVER_NAME) $(CLIENT_NAME)

re: fclean all

.PHONY: all clean fclean re
