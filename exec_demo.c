#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main(void)
{
    pid_t pid = fork();

    if (pid < 0) {
        perror("fork failed");
        exit(1);
    } else if (pid == 0) {
        printf("Child : replacing myself with 'ls -l'\n");
        execlp("ls", "ls", "-l", (char *)NULL);
        perror("exec failed");          /* reached only if exec fails */
        exit(1);
    } else {
        wait(NULL);
        printf("Parent: child finished\n");
    }
    return 0;
}
