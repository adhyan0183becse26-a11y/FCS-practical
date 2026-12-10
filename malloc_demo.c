#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int main(void)
{
    size_t size = 100 * 1024 * 1024;      /* 100 MB */
    printf("PID: %d\n", getpid());

    char *buf = malloc(size);
    if (buf == NULL) {
        perror("malloc failed");
        return 1;
    }
    printf("Allocated 100 MB at %p (virtual memory only)\n", (void *)buf);
    sleep(3);                             /* check VSZ/RSS with ps now */

    memset(buf, 1, size / 2);             /* touch half of it -> becomes resident */
    printf("Touched 50 MB (now resident in RAM)\n");
    sleep(3);

    free(buf);
    printf("Memory freed\n");
    return 0;
}
