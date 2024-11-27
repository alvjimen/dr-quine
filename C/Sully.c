#include <fcntl.h>
#include <stdio.h>
#include <unistd.h>
#include <stdlib.h>
#include <strings.h>
#define TAB 9
#define NL 10
#define DQUOTE 34

int		main() {
	char	*s = "#include <fcntl.h>%2$c#include <stdio.h>%2$c#include <unistd.h>%2$c#include <stdlib.h>%2$c#include <strings.h>%2$c#define TAB 9%2$c#define NL 10%2$c#define DQUOTE 34%2$c%2$cint%1$c%1$cmain() {%2$c%1$cchar%1$c*s = %3$c%5$s%3$c;%2$c%1$cint%1$cfd;%2$c%1$cint%1$c%1$ci = %4$d;%2$c%1$cchar%1$cpath[30];%2$c%1$cchar%1$cfilename[30];%2$c%1$cchar%1$cexecute[100];%2$c%2$c%1$cif (i < 0)%2$c%1$c%1$creturn(0);%2$c%1$c#ifdef CHILD%2$c%1$c%1$ci--;%2$c%1$c#endif%2$c%1$csprintf(filename, %3$cSully_%%d%3$c, i);%2$c%1$csprintf(path, %3$cSully_%%d.c%3$c, i);%2$c%1$cfd = open(path, O_WRONLY | O_CREAT | O_TRUNC, 0644);%2$c%1$cif (fd > 0)%2$c%1$c{%2$c%1$c%1$cdprintf(fd, s, TAB, NL, DQUOTE, i, s);%2$c%1$c%1$cclose(fd);%2$c%1$c%1$cif (i >= 0)%2$c%1$c%1$c{%2$c%1$c%1$c%1$csprintf(execute, %3$cgcc -D CHILD %%s -o %%s%3$c, path, filename);%2$c%1$c%1$c%1$cif (system(execute))%2$c%1$c%1$c%1$c%1$creturn (-1);%2$c%1$c%1$c%1$cbzero(execute, 100);%2$c%1$c%1$c%1$cif (i > 0)%2$c%1$c%1$c%1$c{%2$c%1$c%1$c%1$c%1$csprintf(execute, %3$c./%%s%3$c,filename);%2$c%1$c%1$c%1$c%1$cif (system(execute))%2$c%1$c%1$c%1$c%1$c%1$creturn (-1);%2$c%1$c%1$c%1$c}%2$c%1$c%1$c}%2$c%1$c}%2$c%1$creturn(0);%2$c}%2$c";
	int	fd;
	int		i = 5;
	char	path[30];
	char	filename[30];
	char	execute[100];

	if (i < 0)
		return(0);
	#ifdef CHILD
		i--;
	#endif
	sprintf(filename, "Sully_%d", i);
	sprintf(path, "Sully_%d.c", i);
	fd = open(path, O_WRONLY | O_CREAT | O_TRUNC, 0644);
	if (fd > 0)
	{
		dprintf(fd, s, TAB, NL, DQUOTE, i, s);
		close(fd);
		if (i >= 0)
		{
			sprintf(execute, "gcc -D CHILD %s -o %s", path, filename);
			if (system(execute))
				return (-1);
			bzero(execute, 100);
			if (i > 0)
			{
				sprintf(execute, "./%s",filename);
				if (system(execute))
					return (-1);
			}
		}
	}
	return(0);
}
