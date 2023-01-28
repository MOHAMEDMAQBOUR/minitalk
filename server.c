/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   server.c                                           :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: mmaqbour <mmaqbour@student.42.fr>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2023/01/28 11:20:00 by mmaqbour          #+#    #+#             */
/*   Updated: 2023/01/28 11:20:00 by mmaqbour         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "minitalk.h"

void	handler(int sig, siginfo_t *info, void *ptr)
{
	(void)ptr;
	(void)sig;
	(void)info;
}

int	main(int ac, char **av)
{
	int					pid;
	struct sigaction	server;

	server.sa_flags = SA_SIGINFO;
	server.sa_sigaction = handler;
	if (ac == 1 && av[0])
	{
		sigaction(SIGUSR1, &server, 0);
		sigaction(SIGUSR2, &server, 0);
		pid = getpid();
		write(1, "Server started - pid ", 22);
		ft_putnbr_fd(pid, 1);
		write(1, ". \n", 4);
		while (1)
			pause();
	}
	else
		write(1, "Error : Format ./server\n", 24);
	return (0);
}
