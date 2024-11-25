#include <fcntl.h>
#include <stdio.h>
#include <unistd.h>

// This is a comment
#define B(x) int main(void) {\
    int fd = open("Grace_kid.c", O_WRONLY | O_CREAT | O_TRUNC, S_IRUSR | S_IWUSR | S_IRGRP | S_IROTH);\
    if (fd < 0) return 1;\
    dprintf(fd, "#include <fcntl.h>\n#include <stdio.h>\n#include <unistd.h>\n\n// This is a comment\n#define "x" \n#define X(s) S(s)\n#define S(s) #s\n\nB(X(B(x)))\n");\
	 close(fd);\
	 return 0;\
 }

#define X(s) S(s)
#define S(s) #s

B(X(B(x)))
