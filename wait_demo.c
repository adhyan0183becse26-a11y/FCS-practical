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
        printf("Child : working for 2 seconds...\n");
        sleep(2);
        printf("Child : done, exiting with status 7\n");
        exit(7);
    } else {
        int status;
        printf("Parent: waiting for child %d\n", pid);
        wait(&status);
        if (WIFEXITED(status))
            printf("Parent: child exited with status %d\n", WEXITSTATUS(status));
    }
    return 0;
}
