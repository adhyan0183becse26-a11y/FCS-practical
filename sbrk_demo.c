#include <stdio.h>
#include <unistd.h>

int main(void)
{
    setvbuf(stdout, NULL, _IONBF, 0);      /* no stdio buffer, so printf does not touch the heap */

    void *before = sbrk(0);               /* current program break */
    printf("Program break before: %p\n", before);

    void *p = sbrk(4096);                 /* grow the heap by 4096 bytes */
    printf("sbrk(4096) returned : %p\n", p);

    void *after = sbrk(0);
    printf("Program break after : %p\n", after);
    printf("Difference          : %ld bytes\n", (long)((char *)after - (char *)before));
    return 0;
}
