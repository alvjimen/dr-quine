#include <fcntl.h>
#include <stdio.h>
#include <unistd.h>

/*
	This is a comment
*/

#define OPEN(file) open(file, O_WRONLY | O_CREAT | O_TRUNC, 0644)
#define GRACE "#include <fcntl.h>%2$c#include <stdio.h>%2$c#include <unistd.h>%2$c%2$c/*%2$c	This is a comment%2$c*/%2$c%2$c#define OPEN(file) open(file, O_WRONLY | O_CREAT | O_TRUNC, 0644)%2$c#define GRACE %1$c%3$s%1$c%2$c#define FT(x) int main() { int fd = OPEN(%1$cGrace_kid.c%1$c); if (fd < 0) return 1; dprintf(fd, x, 34, 10, x); close(fd); return 0; }%2$c%2$cFT(GRACE)%2$c"
#define FT(x) int main() { int fd = OPEN("Grace_kid.c"); if (fd < 0) return 1; dprintf(fd, x, 34, 10, x); close(fd); return 0; }

FT(GRACE)
